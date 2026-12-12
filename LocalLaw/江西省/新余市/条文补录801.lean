import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第七条（节选）　市水行政主管部门负责仙女湖水功能区划编制、水资源保护、河道综合治理等监督管理工作。
直接负责事项
-/
def check_2b5c4e9dd3b9_7 : Rule := ⟨.direct, "市水行政主管部门", "仙女湖水功能区划编制、水资源保护、河道综合治理等监督管理工作"⟩
theorem rule_2b5c4e9dd3b9_7 (x : Record) :
    assess check_2b5c4e9dd3b9_7 x = .missing ↔
      x.inScope check_2b5c4e9dd3b9_7.office check_2b5c4e9dd3b9_7.matter = .yes ∧
      allocation check_2b5c4e9dd3b9_7 x = .yes ∧ x.performed check_2b5c4e9dd3b9_7.office check_2b5c4e9dd3b9_7.matter = .no :=
  missing_iff _ _
example : tests check_2b5c4e9dd3b9_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内农村房屋建设的有关规划和用地的监督管理工作。
直接负责事项
-/
def check_62e80ebdc2cd_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内农村房屋建设的有关规划和用地的监督管理工作"⟩
theorem rule_62e80ebdc2cd_4 (x : Record) :
    assess check_62e80ebdc2cd_4 x = .missing ↔
      x.inScope check_62e80ebdc2cd_4.office check_62e80ebdc2cd_4.matter = .yes ∧
      allocation check_62e80ebdc2cd_4 x = .yes ∧ x.performed check_62e80ebdc2cd_4.office check_62e80ebdc2cd_4.matter = .no :=
  missing_iff _ _
example : tests check_62e80ebdc2cd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第五条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内城乡供水监督管理工作。
直接负责事项
-/
def check_869dfc596e89_5 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内城乡供水监督管理工作"⟩
theorem rule_869dfc596e89_5 (x : Record) :
    assess check_869dfc596e89_5 x = .missing ↔
      x.inScope check_869dfc596e89_5.office check_869dfc596e89_5.matter = .yes ∧
      allocation check_869dfc596e89_5 x = .yes ∧ x.performed check_869dfc596e89_5.office check_869dfc596e89_5.matter = .no :=
  missing_iff _ _
example : tests check_869dfc596e89_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第六条（节选）　生态环境主管部门负责对孔目江水体污染防治实施统一监督管理。
直接负责事项
-/
def check_44f06a5d86ea_6 : Rule := ⟨.direct, "生态环境主管部门", "对孔目江水体污染防治实施统一监督管理"⟩
theorem rule_44f06a5d86ea_6 (x : Record) :
    assess check_44f06a5d86ea_6 x = .missing ↔
      x.inScope check_44f06a5d86ea_6.office check_44f06a5d86ea_6.matter = .yes ∧
      allocation check_44f06a5d86ea_6 x = .yes ∧ x.performed check_44f06a5d86ea_6.office check_44f06a5d86ea_6.matter = .no :=
  missing_iff _ _
example : tests check_44f06a5d86ea_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第四条（节选）　市、县（区）精神文明建设工作机构负责本行政区域内文明行为促进工作的组织协调、督促检查。
直接负责事项
-/
def check_67b52c40a270_4 : Rule := ⟨.direct, "市、县（区）精神文明建设工作机构", "本行政区域内文明行为促进工作的组织协调、督促检查"⟩
theorem rule_67b52c40a270_4 (x : Record) :
    assess check_67b52c40a270_4 x = .missing ↔
      x.inScope check_67b52c40a270_4.office check_67b52c40a270_4.matter = .yes ∧
      allocation check_67b52c40a270_4 x = .yes ∧ x.performed check_67b52c40a270_4.office check_67b52c40a270_4.matter = .no :=
  missing_iff _ _
example : tests check_67b52c40a270_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第五条（节选）　林业主管部门负责森林公园的监督管理工作。
直接负责事项
-/
def check_cc1afb0255c4_5 : Rule := ⟨.direct, "林业主管部门", "森林公园的监督管理工作"⟩
theorem rule_cc1afb0255c4_5 (x : Record) :
    assess check_cc1afb0255c4_5 x = .missing ↔
      x.inScope check_cc1afb0255c4_5.office check_cc1afb0255c4_5.matter = .yes ∧
      allocation check_cc1afb0255c4_5 x = .yes ∧ x.performed check_cc1afb0255c4_5.office check_cc1afb0255c4_5.matter = .no :=
  missing_iff _ _
example : tests check_cc1afb0255c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
