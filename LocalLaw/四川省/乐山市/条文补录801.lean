import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第五条（节选）　市、夹江县人民政府水行政主管部门负责东风堰遗产保护利用工作的管理、监督和指导。
直接负责事项
-/
def check_62cc8d957b21_5 : Rule := ⟨.direct, "市、夹江县人民政府水行政主管部门", "东风堰遗产保护利用工作的管理、监督和指导"⟩
theorem rule_62cc8d957b21_5 (x : Record) :
    assess check_62cc8d957b21_5 x = .missing ↔
      x.inScope check_62cc8d957b21_5.office check_62cc8d957b21_5.matter = .yes ∧
      allocation check_62cc8d957b21_5 x = .yes ∧ x.performed check_62cc8d957b21_5.office check_62cc8d957b21_5.matter = .no :=
  missing_iff _ _
example : tests check_62cc8d957b21_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第五条（节选）　市人民政府负责绿心保护的统一领导、组织和协调工作。
直接负责事项
-/
def check_d878293bde03_5 : Rule := ⟨.direct, "市人民政府", "绿心保护的统一领导、组织和协调工作"⟩
theorem rule_d878293bde03_5 (x : Record) :
    assess check_d878293bde03_5 x = .missing ↔
      x.inScope check_d878293bde03_5.office check_d878293bde03_5.matter = .yes ∧
      allocation check_d878293bde03_5 x = .yes ∧ x.performed check_d878293bde03_5.office check_d878293bde03_5.matter = .no :=
  missing_iff _ _
example : tests check_d878293bde03_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第五条（节选）　市人民政府自然资源和规划主管部门负责主城区规划管理工作。
直接负责事项
-/
def check_df4e2491fc71_5 : Rule := ⟨.direct, "市人民政府自然资源和规划主管部门", "主城区规划管理工作"⟩
theorem rule_df4e2491fc71_5 (x : Record) :
    assess check_df4e2491fc71_5 x = .missing ↔
      x.inScope check_df4e2491fc71_5.office check_df4e2491fc71_5.matter = .yes ∧
      allocation check_df4e2491fc71_5 x = .yes ∧ x.performed check_df4e2491fc71_5.office check_df4e2491fc71_5.matter = .no :=
  missing_iff _ _
example : tests check_df4e2491fc71_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第七条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_30daabc5cd8f_7 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_30daabc5cd8f_7 (x : Record) :
    assess check_30daabc5cd8f_7 x = .missing ↔
      x.inScope check_30daabc5cd8f_7.office check_30daabc5cd8f_7.matter = .yes ∧
      allocation check_30daabc5cd8f_7 x = .yes ∧ x.performed check_30daabc5cd8f_7.office check_30daabc5cd8f_7.matter = .no :=
  missing_iff _ _
example : tests check_30daabc5cd8f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第四条（节选）　住房城乡建设主管部门负责海绵城市建设管理的统筹协调、规划实施、技术指导、监督管理、绩效评估等工作。
直接负责事项
-/
def check_0388459e1c40_4 : Rule := ⟨.direct, "住房城乡建设主管部门", "海绵城市建设管理的统筹协调、规划实施、技术指导、监督管理、绩效评估等工作"⟩
theorem rule_0388459e1c40_4 (x : Record) :
    assess check_0388459e1c40_4 x = .missing ↔
      x.inScope check_0388459e1c40_4.office check_0388459e1c40_4.matter = .yes ∧
      allocation check_0388459e1c40_4 x = .yes ∧ x.performed check_0388459e1c40_4.office check_0388459e1c40_4.matter = .no :=
  missing_iff _ _
example : tests check_0388459e1c40_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内畜禽、水产养殖污染防治工作的统一监督管理。
直接负责事项
-/
def check_5e7772b01814_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内畜禽、水产养殖污染防治工作的统一监督管理"⟩
theorem rule_5e7772b01814_5 (x : Record) :
    assess check_5e7772b01814_5 x = .missing ↔
      x.inScope check_5e7772b01814_5.office check_5e7772b01814_5.matter = .yes ∧
      allocation check_5e7772b01814_5 x = .yes ∧ x.performed check_5e7772b01814_5.office check_5e7772b01814_5.matter = .no :=
  missing_iff _ _
example : tests check_5e7772b01814_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第四条（节选）　市、县（市、区）人民政府环境保护主管部门负责本行政区域内集中式饮用水水源污染防治的统一监督管理。
直接负责事项
-/
def check_ee8a81935659_4 : Rule := ⟨.direct, "市、县（市、区）人民政府环境保护主管部门", "本行政区域内集中式饮用水水源污染防治的统一监督管理"⟩
theorem rule_ee8a81935659_4 (x : Record) :
    assess check_ee8a81935659_4 x = .missing ↔
      x.inScope check_ee8a81935659_4.office check_ee8a81935659_4.matter = .yes ∧
      allocation check_ee8a81935659_4 x = .yes ∧ x.performed check_ee8a81935659_4.office check_ee8a81935659_4.matter = .no :=
  missing_iff _ _
example : tests check_ee8a81935659_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二十七条（节选）　水行政主管部门负责水资源保护和合理配置、指导取水工程建设与管护、加强水土保持以及法律、法规规定的其他监督管理职责。
直接负责事项
-/
def check_ee8a81935659_27 : Rule := ⟨.direct, "水行政主管部门", "水资源保护和合理配置、指导取水工程建设与管护、加强水土保持以及法律、法规规定的其他监督管理职责"⟩
theorem rule_ee8a81935659_27 (x : Record) :
    assess check_ee8a81935659_27 x = .missing ↔
      x.inScope check_ee8a81935659_27.office check_ee8a81935659_27.matter = .yes ∧
      allocation check_ee8a81935659_27 x = .yes ∧ x.performed check_ee8a81935659_27.office check_ee8a81935659_27.matter = .no :=
  missing_iff _ _
example : tests check_ee8a81935659_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
