import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三十二条（节选）　单位和个人应当遵守法律法规、公序良俗和文明行为规范，
规定要求核对
-/
def check_97f6520b1cbd_32 : Rule := ⟨.provisions, "单位和个人", "遵守", "法律法规、公序良俗和文明行为规范", []⟩
theorem rule_97f6520b1cbd_32 (e : Evidence) :
    review check_97f6520b1cbd_32 e = .unmet ↔ gap check_97f6520b1cbd_32 e :=
  gap_iff check_97f6520b1cbd_32 e
example : tests check_97f6520b1cbd_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十七条（节选）　三江岸线保护控制区内的建设项目应当符合岸线保护规划对用地性质、用途、容积率、建筑密度等管控要求，
规定要求核对
-/
def check_c5a493458b75_17 : Rule := ⟨.provisions, "三江岸线保护控制区内的建设项目", "符合", "岸线保护规划对用地性质、用途、容积率、建筑密度等管控要求", []⟩
theorem rule_c5a493458b75_17 (e : Evidence) :
    review check_c5a493458b75_17 e = .unmet ↔ gap check_c5a493458b75_17 e :=
  gap_iff check_c5a493458b75_17 e
example : tests check_c5a493458b75_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第四条（节选）　绿心保护应当遵循科学规划、生态优先、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_d878293bde03_4 : Rule := ⟨.principles, "绿心保护", "遵循", "科学规划", ["生态优先", "统一管理", "严格保护", "永续利用"]⟩
theorem rule_d878293bde03_4 (e : Evidence) :
    review check_d878293bde03_4 e = .unmet ↔ gap check_d878293bde03_4 e :=
  gap_iff check_d878293bde03_4 e
example : tests check_d878293bde03_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第七条（节选）　各类建设活动应当遵守国土空间总体规划、详细规划和相关专项规划，
规划方案核对
-/
def check_2aaf9b5d74ea_7 : Rule := ⟨.planning, "各类建设活动", "遵守", "国土空间总体规划、详细规划和相关专项规划", []⟩
theorem rule_2aaf9b5d74ea_7 (e : Evidence) :
    review check_2aaf9b5d74ea_7 e = .unmet ↔ gap check_2aaf9b5d74ea_7 e :=
  gap_iff check_2aaf9b5d74ea_7 e
example : tests check_2aaf9b5d74ea_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第三条（节选）　集中式饮用水水源保护和管理应当遵循保护优先、科学规划、系统防治、确保安全的原则，
并列原则核对
-/
def check_ee8a81935659_3 : Rule := ⟨.principles, "集中式饮用水水源保护和管理", "遵循", "保护优先", ["科学规划", "系统防治", "确保安全"]⟩
theorem rule_ee8a81935659_3 (e : Evidence) :
    review check_ee8a81935659_3 e = .unmet ↔ gap check_ee8a81935659_3 e :=
  gap_iff check_ee8a81935659_3 e
example : tests check_ee8a81935659_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十四条（节选）　驾驶人应当遵守相关管理规定，
规定要求核对
-/
def check_6ddf28d3f5e0_34 : Rule := ⟨.provisions, "驾驶人", "遵守", "相关管理规定", []⟩
theorem rule_6ddf28d3f5e0_34 (e : Evidence) :
    review check_6ddf28d3f5e0_34 e = .unmet ↔ gap check_6ddf28d3f5e0_34 e :=
  gap_iff check_6ddf28d3f5e0_34 e
example : tests check_6ddf28d3f5e0_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十八条（节选）　单位和个人应当遵守法律法规、公序良俗和文明行为规范，
规定要求核对
-/
def check_6ddf28d3f5e0_38 : Rule := ⟨.provisions, "单位和个人", "遵守", "法律法规、公序良俗和文明行为规范", []⟩
theorem rule_6ddf28d3f5e0_38 (e : Evidence) :
    review check_6ddf28d3f5e0_38 e = .unmet ↔ gap check_6ddf28d3f5e0_38 e :=
  gap_iff check_6ddf28d3f5e0_38 e
example : tests check_6ddf28d3f5e0_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
