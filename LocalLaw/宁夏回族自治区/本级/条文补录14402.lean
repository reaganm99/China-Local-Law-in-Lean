import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_76a53ed93c63_53 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_76a53ed93c63_53 (e : Evidence) :
    inspectCase check_76a53ed93c63_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76a53ed93c63_53.situation = .yes ∧ e.responseScope check_76a53ed93c63_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76a53ed93c63_53.branch e = .yes ∧
    e.record check_76a53ed93c63_53.branch check_76a53ed93c63_53.response = .yes :=
  documented_iff check_76a53ed93c63_53 e
example : tests check_76a53ed93c63_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十四条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_26f009961dfc_24 : Rule :=
  ⟨"违反本条例规定的行为，有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_26f009961dfc_24 (e : Evidence) :
    inspectCase check_26f009961dfc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26f009961dfc_24.situation = .yes ∧ e.responseScope check_26f009961dfc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26f009961dfc_24.branch e = .yes ∧
    e.record check_26f009961dfc_24.branch check_26f009961dfc_24.response = .yes :=
  documented_iff check_26f009961dfc_24 e
example : tests check_26f009961dfc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第五十条（节选）　违反本条例规定的其他行为，依照相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_031f7a523a6c_50 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照相关法律、法规的规定处罚", .refer⟩
theorem rule_031f7a523a6c_50 (e : Evidence) :
    inspectCase check_031f7a523a6c_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031f7a523a6c_50.situation = .yes ∧ e.responseScope check_031f7a523a6c_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031f7a523a6c_50.branch e = .yes ∧
    e.record check_031f7a523a6c_50.branch check_031f7a523a6c_50.response = .yes :=
  documented_iff check_031f7a523a6c_50 e
example : tests check_031f7a523a6c_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
