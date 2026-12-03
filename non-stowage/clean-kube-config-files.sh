#!/usr/bin/env bash

# Delete kubeconfig files older than two weeks.

main() {
	printf "Starting clean-kube-config-files run at %s\n" "${ date --iso-8601-seconds; }"
	# print marker message to stderr as well since that's a separate file
	>&2 printf "Starting clean-kube-config-files run at %s\n" "${ date --iso-8601-seconds; }"

	local timestamp
	timestamp=${ date -d '2 weeks ago' '+%s'; }
	printf "Removing the following files:\n"
	prunejuice --include '\Aconfig_' --since-unix-time "$timestamp" --print-only "$HOME/.kube"
	prunejuice --include '\Aconfig_' --since-unix-time "$timestamp" --no-confirm "$HOME/.kube"
	printf '\n\n'
}

main
