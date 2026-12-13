import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第四条（节选）　村（居）民委员会协助镇人民政府、街道办事处开展山体保护工作。
分工和事项分别核对
-/
def check_0970d1bafc92_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "镇人民政府、街道办事处开展山体保护工作"⟩
theorem rule_0970d1bafc92_4 (e : Evidence) :
    review check_0970d1bafc92_4 e = .matched ↔ confirmed check_0970d1bafc92_4 e :=
  matched_iff check_0970d1bafc92_4 e
example : tests check_0970d1bafc92_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十七条（节选）　国土资源部门负责监督、指导责任单位按照山体修复治理方案施工，
分工和事项分别核对
-/
def check_0970d1bafc92_27 : Rule :=
  ⟨"国土资源部门", "", .responsible, none, "监督、指导责任单位按照山体修复治理方案施工"⟩
theorem rule_0970d1bafc92_27 (e : Evidence) :
    review check_0970d1bafc92_27 e = .matched ↔ confirmed check_0970d1bafc92_27 e :=
  matched_iff check_0970d1bafc92_27 e
example : tests check_0970d1bafc92_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十七条（节选）　城市管理部门负责查处在山体保护范围内侵占、破坏山体进行违法建设，
分工和事项分别核对
-/
def check_0970d1bafc92_37 : Rule :=
  ⟨"城市管理部门", "", .responsible, none, "查处在山体保护范围内侵占、破坏山体进行违法建设"⟩
theorem rule_0970d1bafc92_37 (e : Evidence) :
    review check_0970d1bafc92_37 e = .matched ↔ confirmed check_0970d1bafc92_37 e :=
  matched_iff check_0970d1bafc92_37 e
example : tests check_0970d1bafc92_37 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第十四条（节选）　市林业和绿化主管部门负责在环城绿道的出入口、驿站等位置，
分工和事项分别核对
-/
def check_dfeeb3f234f6_14 : Rule :=
  ⟨"市林业和绿化主管部门", "", .responsible, none, "在环城绿道的出入口、驿站等位置"⟩
theorem rule_dfeeb3f234f6_14 (e : Evidence) :
    review check_dfeeb3f234f6_14 e = .matched ↔ confirmed check_dfeeb3f234f6_14 e :=
  matched_iff check_dfeeb3f234f6_14 e
example : tests check_dfeeb3f234f6_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二十八条（节选）　卫生计生部门负责城乡饮用水卫生监督监测，
分工和事项分别核对
-/
def check_c4070f56d359_28 : Rule :=
  ⟨"卫生计生部门", "", .responsible, none, "城乡饮用水卫生监督监测"⟩
theorem rule_c4070f56d359_28 (e : Evidence) :
    review check_c4070f56d359_28 e = .matched ↔ confirmed check_c4070f56d359_28 e :=
  matched_iff check_c4070f56d359_28 e
example : tests check_c4070f56d359_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二十九条（节选）　国土资源部门负责对饮用水水源保护区内取土、采石、挖砂等活动的监督管理，
分工和事项分别核对
-/
def check_c4070f56d359_29 : Rule :=
  ⟨"国土资源部门", "", .responsible, none, "对饮用水水源保护区内取土、采石、挖砂等活动的监督管理"⟩
theorem rule_c4070f56d359_29 (e : Evidence) :
    review check_c4070f56d359_29 e = .matched ↔ confirmed check_c4070f56d359_29 e :=
  matched_iff check_c4070f56d359_29 e
example : tests check_c4070f56d359_29 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
