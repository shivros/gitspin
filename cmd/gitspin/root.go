package gitspin

import (
	"fmt"
	"os"

	"github.com/shivros/gitspin/internal/version"
	"github.com/spf13/cobra"
)

var rootCmd = &cobra.Command{
	Use:   "gitspin",
	Short: "Gitspin CLI",
	Long:  "Gitspin is a command line interface for working with Gitspin workflows.",
}

func Execute() {
	if err := rootCmd.Execute(); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}

func init() {
	rootCmd.Version = version.String()
	rootCmd.SetVersionTemplate("{{printf \"%s\\n\" .Version}}")
	rootCmd.AddCommand(newVersionCmd())
}
