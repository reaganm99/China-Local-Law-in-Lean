import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十五条（节选）　立法后评估可以根据需要，委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会或者单位进行。
明列依据与可选行为核对
-/
def check_344d81a25f43_65 : Rule :=
  ⟨"立法后评估", .option, .need, "根据需要", "委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会或者单位进行"⟩
theorem rule_344d81a25f43_65 (e : Evidence) :
    review check_344d81a25f43_65 e = .matched ↔ confirmed check_344d81a25f43_65 e :=
  matched_iff check_344d81a25f43_65 e
example : tests check_344d81a25f43_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十四条（节选）　停车场应当按照无障碍设施工程建设标准，依法为肢体残疾人驾驶或者乘坐的机动车设置无障碍专用停车泊位和设施。
明列依据与办理记录核对
-/
def check_0eab1c420efe_14 : Rule :=
  ⟨"停车场", .duty, .standard, "按照无障碍设施工程建设标准", "依法为肢体残疾人驾驶或者乘坐的机动车设置无障碍专用停车泊位和设施"⟩
theorem rule_0eab1c420efe_14 (e : Evidence) :
    review check_0eab1c420efe_14 e = .matched ↔ confirmed check_0eab1c420efe_14 e :=
  matched_iff check_0eab1c420efe_14 e
example : tests check_0eab1c420efe_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
