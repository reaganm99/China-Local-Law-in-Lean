import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第五十三条（节选）　因轨道交通建设或者运营造成建筑物、构筑物损坏的，由轨道交通企业根据其损坏程度予以修复，或者给予相应的经济赔偿。
赔偿和致损归属核对
-/
def check_a0188ff8101d_53 : Rule :=
  ⟨"因轨道交通建设或者运营造成建筑物、构筑物损坏的", "由轨道交通企业根据其损坏程度予以修复，或者给予相应的经济赔偿", .compensate⟩
theorem rule_a0188ff8101d_53 (e : Evidence) :
    inspectCase check_a0188ff8101d_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0188ff8101d_53.situation = .yes ∧ e.responseScope check_a0188ff8101d_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0188ff8101d_53.branch e = .yes ∧
    e.record check_a0188ff8101d_53.branch check_a0188ff8101d_53.response = .yes :=
  documented_iff check_a0188ff8101d_53 e
example : tests check_a0188ff8101d_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
