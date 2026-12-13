import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十三条（节选）　市人民代表大会常务委员会法制工作委员会负责地方性法规项目库选项和拟订年度地方性法规制定计划，
分工和事项分别核对
-/
def check_8dabf71afec6_13 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", "", .responsible, none, "地方性法规项目库选项和拟订年度地方性法规制定计划"⟩
theorem rule_8dabf71afec6_13 (e : Evidence) :
    review check_8dabf71afec6_13 e = .matched ↔ confirmed check_8dabf71afec6_13 e :=
  matched_iff check_8dabf71afec6_13 e
example : tests check_8dabf71afec6_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第五条（节选）　村（居）民委员会协助做好居民养老服务保障工作。
分工和事项分别核对
-/
def check_f9d788f9021c_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好居民养老服务保障工作"⟩
theorem rule_f9d788f9021c_5 (e : Evidence) :
    review check_f9d788f9021c_5 e = .matched ↔ confirmed check_f9d788f9021c_5 e :=
  matched_iff check_f9d788f9021c_5 e
example : tests check_f9d788f9021c_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
