from alembic import op

revision = "0003"
down_revision = "0002"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_index("ix_materials_name", "materials", ["name"])


def downgrade() -> None:
    op.drop_index("ix_materials_name", table_name="materials")
