@if exist .vs (
    @rd /s /q .vs
)
@if exist out (
    @rd /s /q out
)
@if exist build (
    @rd /s /q build
)
@if exist artifact (
    @rd /s /q artifact
)