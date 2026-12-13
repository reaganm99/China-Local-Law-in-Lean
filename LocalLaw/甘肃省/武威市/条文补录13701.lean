import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第二十二条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_f9203c805ef7_22 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_f9203c805ef7_22 (e : Evidence) :
    inspectCase check_f9203c805ef7_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9203c805ef7_22.situation = .yes ∧ e.responseScope check_f9203c805ef7_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9203c805ef7_22.branch e = .yes ∧
    e.record check_f9203c805ef7_22.branch check_f9203c805ef7_22.response = .yes :=
  documented_iff check_f9203c805ef7_22 e
example : tests check_f9203c805ef7_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
