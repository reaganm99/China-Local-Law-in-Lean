import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第四十三条（节选）　任何单位或个人违反本条例第三十条第二款规定，以歪曲、贬损、丑化、低俗化等方式利用红色文化资源，扰乱公共秩序，损害公共利益的，依法承担法律责任。
追责前提及认定核对
-/
def check_c27a8ab3f674_43 : Rule :=
  ⟨"任何单位或个人违反本条例第三十条第二款规定，以歪曲、贬损、丑化、低俗化等方式利用红色文化资源，扰乱公共秩序，损害公共利益的", "依法承担法律责任", .liability⟩
theorem rule_c27a8ab3f674_43 (e : Evidence) :
    inspectCase check_c27a8ab3f674_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c27a8ab3f674_43.situation = .yes ∧ e.responseScope check_c27a8ab3f674_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c27a8ab3f674_43.branch e = .yes ∧
    e.record check_c27a8ab3f674_43.branch check_c27a8ab3f674_43.response = .yes :=
  documented_iff check_c27a8ab3f674_43 e
example : tests check_c27a8ab3f674_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
