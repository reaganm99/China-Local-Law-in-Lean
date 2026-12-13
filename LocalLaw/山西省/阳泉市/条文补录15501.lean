import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第三十八条（节选）　因交通或者生产等事故损坏城市树木花草及其绿化设施的，事故责任人依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_6b9dbf899700_38 : Rule :=
  ⟨"因交通或者生产等事故损坏城市树木花草及其绿化设施的", "事故责任人依法承担赔偿责任", .compensate⟩
theorem rule_6b9dbf899700_38 (e : Evidence) :
    inspectCase check_6b9dbf899700_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b9dbf899700_38.situation = .yes ∧ e.responseScope check_6b9dbf899700_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b9dbf899700_38.branch e = .yes ∧
    e.record check_6b9dbf899700_38.branch check_6b9dbf899700_38.response = .yes :=
  documented_iff check_6b9dbf899700_38 e
example : tests check_6b9dbf899700_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十四条（节选）　违反本条例规定，使用高音喇叭、音响器材等产生社会生活噪声，经劝阻、调解和处理未能制止，持续干扰他人正常生活、工作和学习，或者有其他扰乱公共秩序、妨害社会管理等违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4a9ba984cbda_34 : Rule :=
  ⟨"违反本条例规定，使用高音喇叭、音响器材等产生社会生活噪声，经劝阻、调解和处理未能制止，持续干扰他人正常生活、工作和学习，或者有其他扰乱公共秩序、妨害社会管理等违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_4a9ba984cbda_34 (e : Evidence) :
    inspectCase check_4a9ba984cbda_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a9ba984cbda_34.situation = .yes ∧ e.responseScope check_4a9ba984cbda_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a9ba984cbda_34.branch e = .yes ∧
    e.record check_4a9ba984cbda_34.branch check_4a9ba984cbda_34.response = .yes :=
  documented_iff check_4a9ba984cbda_34 e
example : tests check_4a9ba984cbda_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
