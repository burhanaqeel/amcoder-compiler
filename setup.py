from setuptools import setup, find_packages

setup(
    name="amcoder-compiler",
    version="1.0.0",
    description="A modular compiler implementation for the custom AMCoder programming language",
    author="AM Coder Team",
    packages=find_packages(),
    python_requires=">=3.7",
    install_requires=[],  # No external dependencies required
    classifiers=[
        "Development Status :: 4 - Beta",
        "Intended Audience :: Education",
        "Programming Language :: Python :: 3",
        "Topic :: Software Development :: Compilers",
        "License :: OSI Approved :: MIT License",
    ],
) 