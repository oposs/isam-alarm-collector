#!/usr/bin/env python3
# -*- mode: Python; encoding: utf-8; indent-offset: 4; autowrap: nil -*-

from cmk.gui.i18n import _
from cmk.gui.valuespec import (
    Dictionary,
    TextAscii,
)

from cmk.gui.plugins.wato import (
    rulespec_registry,
    HostRulespec,
)

from cmk.gui.plugins.wato.datasource_programs import (
    RulespecGroupDatasourcePrograms,
)

def _valuespec_isam_alarm_status():
    return Dictionary(
        elements=[
            ("collector", TextAscii(title=_("Collector URL"), allow_empty=False)),
        ],
        optional_keys=False,
        title=_("ISAM Collector Setup"),
    )

rulespec_registry.register(
    HostRulespec(
        group=RulespecGroupDatasourcePrograms,
        name="special_agents:isam_alarm_status",
        valuespec=_valuespec_isam_alarm_status,
    ))
