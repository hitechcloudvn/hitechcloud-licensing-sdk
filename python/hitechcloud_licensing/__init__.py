"""Official Python SDK for HiTechCloud Licensing (ELMS).

Docs: https://developers.hitechcloud.vn/sdk
"""

from ._runtime import (
    DEFAULT_BASE_URL,
    ENV_KEY,
    ENV_SECRET,
    ENV_URL,
    VERSION,
    ApiError,
    AuthenticationError,
    ConfigurationError,
    ConflictError,
    NetworkError,
    NotFoundError,
    PermissionDeniedError,
    RateLimitError,
    ServerError,
    TimeoutError,
    Transport,
    ValidationError,
    sign_request,
)
from .client import Licensing

__version__ = VERSION

__all__ = [
    "Licensing",
    "Transport",
    "ApiError",
    "AuthenticationError",
    "ConfigurationError",
    "ConflictError",
    "NetworkError",
    "NotFoundError",
    "PermissionDeniedError",
    "RateLimitError",
    "ServerError",
    "TimeoutError",
    "ValidationError",
    "DEFAULT_BASE_URL",
    "ENV_URL",
    "ENV_KEY",
    "ENV_SECRET",
    "VERSION",
    "sign_request",
]
