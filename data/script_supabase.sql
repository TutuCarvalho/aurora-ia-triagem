-- =============================================================
-- Script de criação do banco de dados para o Projeto Aurora
-- Supabase (PostgreSQL)
-- =============================================================

-- Habilita extensão pgcrypto para gen_random_uuid()
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- =============================================================
-- Tabela: triagens
-- =============================================================
CREATE TABLE public.triagens (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome TEXT NOT NULL,
    idade INTEGER DEFAULT 0,
    mensagem_original TEXT NOT NULL,
    contato TEXT,
    autorizacao BOOLEAN NOT NULL,
    data_criacao TIMESTAMPTZ,
    area_principal TEXT,
    prioridade TEXT,
    resumo_caso TEXT,
    resposta_inicial TEXT,
    proximos_passos TEXT,
    alerta_humano BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

-- =============================================================
-- Trigger para atualizar updated_at automaticamente
-- =============================================================
CREATE OR REPLACE FUNCTION trigger_set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER set_updated_at
    BEFORE UPDATE ON public.triagens
    FOR EACH ROW
    EXECUTE FUNCTION trigger_set_updated_at();

-- =============================================================
-- Row Level Security (RLS)
-- =============================================================
ALTER TABLE public.triagens ENABLE ROW LEVEL SECURITY;

-- Política de INSERT: permite que qualquer pessoa envie dados
-- (necessário para o formulário público do n8n)
CREATE POLICY "Insert anonimo" ON public.triagens
    FOR INSERT
    WITH CHECK (true);

-- Política de SELECT: apenas usuários autenticados podem visualizar
CREATE POLICY "Select autenticado" ON public.triagens
    FOR SELECT
    USING (auth.role() = 'authenticated');

-- =============================================================
-- Índices
-- =============================================================
CREATE INDEX idx_triagens_data_criacao ON public.triagens (data_criacao DESC);
CREATE INDEX idx_triagens_prioridade ON public.triagens (prioridade);
