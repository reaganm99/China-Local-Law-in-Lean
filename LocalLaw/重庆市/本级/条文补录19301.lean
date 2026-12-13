import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三十九条（节选）　对本办法未设定处罚的其他违法行为，分别依照《中华人民共和国渔业法》、《中华人民共和国野生动物保护法》、《中华人民共和国水污染防治法》等法律法规的有关规定处理。
本项后果与明列前提下的处理依据转引核对
-/
def check_d8770e9b5b00_39 : Rule :=
  ⟨"对本办法未设定处罚的其他违法行为", "分别依照《中华人民共和国渔业法》、《中华人民共和国野生动物保护法》、《中华人民共和国水污染防治法》等法律法规的有关规定处理", .refer⟩
theorem rule_d8770e9b5b00_39 (e : Evidence) :
    inspectCase check_d8770e9b5b00_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8770e9b5b00_39.situation = .yes ∧ e.responseScope check_d8770e9b5b00_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8770e9b5b00_39.branch e = .yes ∧
    e.record check_d8770e9b5b00_39.branch check_d8770e9b5b00_39.response = .yes :=
  documented_iff check_d8770e9b5b00_39 e
example : tests check_d8770e9b5b00_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第七十七条（节选）　中标人违反本条例规定，将中标项目转让给他人的，将中标项目肢解后分别转让给他人的，将中标项目的部分主体、关键性工作分包给他人的，或者分包人再次分包的，转让、分包无效，处转让、分包项目金额千分之五以上千分之十以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_52e643524797_77 : Rule :=
  ⟨"中标人违反本条例规定，将中标项目转让给他人的，将中标项目肢解后分别转让给他人的，将中标项目的部分主体、关键性工作分包给他人的，或者分包人再次分包的", "转让、分包无效，处转让、分包项目金额千分之五以上千分之十以下的罚款", .impose⟩
theorem rule_52e643524797_77 (e : Evidence) :
    inspectCase check_52e643524797_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_52e643524797_77.situation = .yes ∧ e.responseScope check_52e643524797_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_52e643524797_77.branch e = .yes ∧
    e.record check_52e643524797_77.branch check_52e643524797_77.response = .yes :=
  documented_iff check_52e643524797_77 e
example : tests check_52e643524797_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
