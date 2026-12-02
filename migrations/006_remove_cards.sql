-- ============================================================================
-- MIGRATION: 006_remove_cards.sql
-- Projeto: MotoHelp (AppEntrega-TCC)
-- Descrição: remove o cadastro de cartões, retirado do escopo do app.
--   Bancos novos já não criam a tabela (migrations 001 a 004 atualizadas).
--   Em bancos que já tinham a tabela, este script apaga public.cards, suas
--   políticas, o trigger de auditoria e a cópia antiga legacy_cards.
-- ATENÇÃO: apaga os cartões gravados. Não tem como desfazer.
-- ============================================================================

DROP TABLE IF EXISTS public.cards CASCADE;
DROP TABLE IF EXISTS public.legacy_cards CASCADE;
