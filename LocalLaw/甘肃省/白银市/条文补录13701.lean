import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第三十二条（节选）　违反本条例第十二条规定尚不构成犯罪的，由景泰县人民政府文物行政部门依照有关法律法规的规定予以处罚。
处罚条件及认定核对
-/
def check_375f46d7720c_32 : Rule :=
  ⟨"违反本条例第十二条规定尚不构成犯罪的", "由景泰县人民政府文物行政部门依照有关法律法规的规定予以处罚", .impose⟩
theorem rule_375f46d7720c_32 (e : Evidence) :
    inspectCase check_375f46d7720c_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_375f46d7720c_32.situation = .yes ∧ e.responseScope check_375f46d7720c_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_375f46d7720c_32.branch e = .yes ∧
    e.record check_375f46d7720c_32.branch check_375f46d7720c_32.response = .yes :=
  documented_iff check_375f46d7720c_32 e
example : tests check_375f46d7720c_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五十四条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_4f6fbe856662_54 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_4f6fbe856662_54 (e : Evidence) :
    inspectCase check_4f6fbe856662_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f6fbe856662_54.situation = .yes ∧ e.responseScope check_4f6fbe856662_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f6fbe856662_54.branch e = .yes ∧
    e.record check_4f6fbe856662_54.branch check_4f6fbe856662_54.response = .yes :=
  documented_iff check_4f6fbe856662_54 e
example : tests check_4f6fbe856662_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
