import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第十三条（节选）　常务委员会法制工作机构负责编制立法规划和拟定年度立法计划草案，
分工和事项分别核对
-/
def check_5d22049e413e_13 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划和拟定年度立法计划草案"⟩
theorem rule_5d22049e413e_13 (e : Evidence) :
    review check_5d22049e413e_13 e = .matched ↔ confirmed check_5d22049e413e_13 e :=
  matched_iff check_5d22049e413e_13 e
example : tests check_5d22049e413e_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第六条（节选）　自然资源部门负责将海绵城市建设的指标要求纳入国土空间规划，
分工和事项分别核对
-/
def check_a7647e004743_6 : Rule :=
  ⟨"自然资源部门", "", .responsible, none, "将海绵城市建设的指标要求纳入国土空间规划"⟩
theorem rule_a7647e004743_6 (e : Evidence) :
    review check_a7647e004743_6 e = .matched ↔ confirmed check_a7647e004743_6 e :=
  matched_iff check_a7647e004743_6 e
example : tests check_a7647e004743_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
