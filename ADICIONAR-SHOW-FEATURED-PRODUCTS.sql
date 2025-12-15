-- Adicionar coluna show_featured_products na tabela store_customizations
-- Esta coluna controla se a seção de produtos em destaque deve ser exibida na página inicial

DO $$ 
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns 
    WHERE table_name = 'store_customizations' AND column_name = 'show_featured_products'
  ) THEN
    ALTER TABLE store_customizations 
    ADD COLUMN show_featured_products BOOLEAN DEFAULT true;
    
    -- Atualizar registros existentes para true (exibir por padrão)
    UPDATE store_customizations 
    SET show_featured_products = true 
    WHERE show_featured_products IS NULL;
    
    RAISE NOTICE 'Coluna show_featured_products adicionada com sucesso!';
  ELSE
    RAISE NOTICE 'Coluna show_featured_products já existe.';
  END IF;
END $$;
