import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第七条（节选）　市、南汀河流域县区水行政部门负责南汀河流域水资源保护、水土保持、河道管理、防洪等监督管理工作；
直接负责事项
-/
def check_48c4a5102875_7 : Rule := ⟨.direct, "市、南汀河流域县区水行政部门", "南汀河流域水资源保护、水土保持、河道管理、防洪等监督管理工作"⟩
theorem rule_48c4a5102875_7 (x : Record) :
    assess check_48c4a5102875_7 x = .missing ↔
      x.inScope check_48c4a5102875_7.office check_48c4a5102875_7.matter = .yes ∧
      allocation check_48c4a5102875_7 x = .yes ∧ x.performed check_48c4a5102875_7.office check_48c4a5102875_7.matter = .no :=
  missing_iff _ _
example : tests check_48c4a5102875_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第六条（节选）　市、县（区）林业行政部门负责本行政区域内野生茶树保护管理工作；
直接负责事项
-/
def check_b9e8f28ef4ae_6 : Rule := ⟨.direct, "市、县（区）林业行政部门", "本行政区域内野生茶树保护管理工作"⟩
theorem rule_b9e8f28ef4ae_6 (x : Record) :
    assess check_b9e8f28ef4ae_6 x = .missing ↔
      x.inScope check_b9e8f28ef4ae_6.office check_b9e8f28ef4ae_6.matter = .yes ∧
      allocation check_b9e8f28ef4ae_6 x = .yes ∧ x.performed check_b9e8f28ef4ae_6.office check_b9e8f28ef4ae_6.matter = .no :=
  missing_iff _ _
example : tests check_b9e8f28ef4ae_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第五条（节选）　市、县（区）城市绿化行政主管部门负责城市绿化工作。
直接负责事项
-/
def check_977cd93c1be2_5 : Rule := ⟨.direct, "市、县（区）城市绿化行政主管部门", "城市绿化工作"⟩
theorem rule_977cd93c1be2_5 (x : Record) :
    assess check_977cd93c1be2_5 x = .missing ↔
      x.inScope check_977cd93c1be2_5.office check_977cd93c1be2_5.matter = .yes ∧
      allocation check_977cd93c1be2_5 x = .yes ∧ x.performed check_977cd93c1be2_5.office check_977cd93c1be2_5.matter = .no :=
  missing_iff _ _
example : tests check_977cd93c1be2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第十四条（节选）　卫生健康主管部门、生态环境主管部门按照各自职责对医疗废物收集、运送、贮存、处置和医疗污水处理中的疾病防治、污染防治工作进行监督管理。
职责分工事项
-/
def check_4811a425e0f0_14 : Rule := ⟨.allocated, "卫生健康主管部门、生态环境主管部门", "对医疗废物收集、运送、贮存、处置和医疗污水处理中的疾病防治、污染防治工作进行监督管理"⟩
theorem rule_4811a425e0f0_14 (x : Record) :
    assess check_4811a425e0f0_14 x = .missing ↔
      x.inScope check_4811a425e0f0_14.office check_4811a425e0f0_14.matter = .yes ∧
      allocation check_4811a425e0f0_14 x = .yes ∧ x.performed check_4811a425e0f0_14.office check_4811a425e0f0_14.matter = .no :=
  missing_iff _ _
example : tests check_4811a425e0f0_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第三条（节选）　市、县（区）市场监督管理部门负责本行政区域内网络餐饮服务食品安全监督管理工作。
直接负责事项
-/
def check_15836e2851bd_3 : Rule := ⟨.direct, "市、县（区）市场监督管理部门", "本行政区域内网络餐饮服务食品安全监督管理工作"⟩
theorem rule_15836e2851bd_3 (x : Record) :
    assess check_15836e2851bd_3 x = .missing ↔
      x.inScope check_15836e2851bd_3.office check_15836e2851bd_3.matter = .yes ∧
      allocation check_15836e2851bd_3 x = .yes ∧ x.performed check_15836e2851bd_3.office check_15836e2851bd_3.matter = .no :=
  missing_iff _ _
example : tests check_15836e2851bd_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第五条（节选）　市、县有关部门应当按照各自职责，做好鲁史古镇保护管理的相关工作。
职责分工事项
-/
def check_eee20221e20c_5 : Rule := ⟨.allocated, "市、县有关部门", "做好鲁史古镇保护管理的相关工作"⟩
theorem rule_eee20221e20c_5 (x : Record) :
    assess check_eee20221e20c_5 x = .missing ↔
      x.inScope check_eee20221e20c_5.office check_eee20221e20c_5.matter = .yes ∧
      allocation check_eee20221e20c_5 x = .yes ∧ x.performed check_eee20221e20c_5.office check_eee20221e20c_5.matter = .no :=
  missing_iff _ _
example : tests check_eee20221e20c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
