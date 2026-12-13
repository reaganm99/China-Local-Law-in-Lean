import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第二十九条（节选）　其他违反本规定的行为，本规定未作出处罚规定的，依照相关法律、法规、规章的规定执行。
处理依据转引核对
-/
def check_86ce3c6480e9_29 : Rule :=
  ⟨"其他违反本规定的行为，本规定未作出处罚规定的", "依照相关法律、法规、规章的规定执行", .refer⟩
theorem rule_86ce3c6480e9_29 (e : Evidence) :
    inspectCase check_86ce3c6480e9_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86ce3c6480e9_29.situation = .yes ∧ e.responseScope check_86ce3c6480e9_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86ce3c6480e9_29.branch e = .yes ∧
    e.record check_86ce3c6480e9_29.branch check_86ce3c6480e9_29.response = .yes :=
  documented_iff check_86ce3c6480e9_29 e
example : tests check_86ce3c6480e9_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第二十六条（节选）　其他违反本条例规定的行为，本条例未作出处罚规定的，依照相关法律、法规、规章的规定执行。
处理依据转引核对
-/
def check_0f20c2466ad0_26 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚规定的", "依照相关法律、法规、规章的规定执行", .refer⟩
theorem rule_0f20c2466ad0_26 (e : Evidence) :
    inspectCase check_0f20c2466ad0_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f20c2466ad0_26.situation = .yes ∧ e.responseScope check_0f20c2466ad0_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f20c2466ad0_26.branch e = .yes ∧
    e.record check_0f20c2466ad0_26.branch check_0f20c2466ad0_26.response = .yes :=
  documented_iff check_0f20c2466ad0_26 e
example : tests check_0f20c2466ad0_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第三十一条（节选）　其他违反本条例规定的行为，本条例未作出处罚规定的，依照相关法律、法规、规章的规定执行。
处理依据转引核对
-/
def check_bb1eab8ac1fa_31 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚规定的", "依照相关法律、法规、规章的规定执行", .refer⟩
theorem rule_bb1eab8ac1fa_31 (e : Evidence) :
    inspectCase check_bb1eab8ac1fa_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb1eab8ac1fa_31.situation = .yes ∧ e.responseScope check_bb1eab8ac1fa_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb1eab8ac1fa_31.branch e = .yes ∧
    e.record check_bb1eab8ac1fa_31.branch check_bb1eab8ac1fa_31.response = .yes :=
  documented_iff check_bb1eab8ac1fa_31 e
example : tests check_bb1eab8ac1fa_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
