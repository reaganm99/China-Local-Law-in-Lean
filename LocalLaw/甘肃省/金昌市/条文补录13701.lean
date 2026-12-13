import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第二十七条（节选）　违反本条例第二十六条第一项规定侵占、损坏或者擅自拆除、停运乡村环卫设施、生活污水处理设施等乡村清洁设施的，按照相关法律法规进行处罚。
处理依据转引核对
-/
def check_5a0cacbf064b_27 : Rule :=
  ⟨"违反本条例第二十六条第一项规定侵占、损坏或者擅自拆除、停运乡村环卫设施、生活污水处理设施等乡村清洁设施的", "按照相关法律法规进行处罚", .refer⟩
theorem rule_5a0cacbf064b_27 (e : Evidence) :
    inspectCase check_5a0cacbf064b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a0cacbf064b_27.situation = .yes ∧ e.responseScope check_5a0cacbf064b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a0cacbf064b_27.branch e = .yes ∧
    e.record check_5a0cacbf064b_27.branch check_5a0cacbf064b_27.response = .yes :=
  documented_iff check_5a0cacbf064b_27 e
example : tests check_5a0cacbf064b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
