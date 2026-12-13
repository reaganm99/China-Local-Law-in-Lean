import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第三十一条（节选）　拒绝协助代表执行代表职务的，有关单位应当予以批评教育，直至给予行政处分。
处分对象及认定核对
-/
def check_a6ad4f9b4303_31 : Rule :=
  ⟨"拒绝协助代表执行代表职务的", "有关单位应当予以批评教育，直至给予行政处分", .discipline⟩
theorem rule_a6ad4f9b4303_31 (e : Evidence) :
    inspectCase check_a6ad4f9b4303_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6ad4f9b4303_31.situation = .yes ∧ e.responseScope check_a6ad4f9b4303_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6ad4f9b4303_31.branch e = .yes ∧
    e.record check_a6ad4f9b4303_31.branch check_a6ad4f9b4303_31.response = .yes :=
  documented_iff check_a6ad4f9b4303_31 e
example : tests check_a6ad4f9b4303_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
