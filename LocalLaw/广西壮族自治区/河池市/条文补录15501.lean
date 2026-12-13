import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十七条（节选）　违反本条例第十三条规定，使用时扰民、损害公民的合法权益和身心健康，构成违反治安管理的行为的，由公安机关依照治安管理处罚法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f16056c8603f_37 : Rule :=
  ⟨"违反本条例第十三条规定，使用时扰民、损害公民的合法权益和身心健康，构成违反治安管理的行为的", "由公安机关依照治安管理处罚法予以处罚", .impose⟩
theorem rule_f16056c8603f_37 (e : Evidence) :
    inspectCase check_f16056c8603f_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f16056c8603f_37.situation = .yes ∧ e.responseScope check_f16056c8603f_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f16056c8603f_37.branch e = .yes ∧
    e.record check_f16056c8603f_37.branch check_f16056c8603f_37.response = .yes :=
  documented_iff check_f16056c8603f_37 e
example : tests check_f16056c8603f_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
