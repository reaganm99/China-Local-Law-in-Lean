import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第三条（节选）　市、县（市）、区教育行政部门按照各自职责主管校园校舍的建设、管理、指导和监督工作。
职责分工事项
-/
def check_ee55bc2ed5d7_3 : Rule := ⟨.allocated, "市、县（市）、区教育行政部门", "主管校园校舍的建设、管理、指导和监督工作"⟩
theorem rule_ee55bc2ed5d7_3 (x : Record) :
    assess check_ee55bc2ed5d7_3 x = .missing ↔
      x.inScope check_ee55bc2ed5d7_3.office check_ee55bc2ed5d7_3.matter = .yes ∧
      allocation check_ee55bc2ed5d7_3 x = .yes ∧ x.performed check_ee55bc2ed5d7_3.office check_ee55bc2ed5d7_3.matter = .no :=
  missing_iff _ _
example : tests check_ee55bc2ed5d7_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三条（节选）　市、县（市、区）人民政府物业主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_8b1d0031dabf_3 : Rule := ⟨.direct, "市、县（市、区）人民政府物业主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_8b1d0031dabf_3 (x : Record) :
    assess check_8b1d0031dabf_3 x = .missing ↔
      x.inScope check_8b1d0031dabf_3.office check_8b1d0031dabf_3.matter = .yes ∧
      allocation check_8b1d0031dabf_3 x = .yes ∧ x.performed check_8b1d0031dabf_3.office check_8b1d0031dabf_3.matter = .no :=
  missing_iff _ _
example : tests check_8b1d0031dabf_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第四条（节选）　市人民政府负责对住房公积金工作的组织和领导。
直接负责事项
-/
def check_47b0e6591889_4 : Rule := ⟨.direct, "市人民政府", "对住房公积金工作的组织和领导"⟩
theorem rule_47b0e6591889_4 (x : Record) :
    assess check_47b0e6591889_4 x = .missing ↔
      x.inScope check_47b0e6591889_4.office check_47b0e6591889_4.matter = .yes ∧
      allocation check_47b0e6591889_4 x = .yes ∧ x.performed check_47b0e6591889_4.office check_47b0e6591889_4.matter = .no :=
  missing_iff _ _
example : tests check_47b0e6591889_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三条（节选）　县级人民政府负责本行政区域的房屋征收与补偿工作；
直接负责事项
-/
def check_8504fb5c92d5_3 : Rule := ⟨.direct, "县级人民政府", "本行政区域的房屋征收与补偿工作"⟩
theorem rule_8504fb5c92d5_3 (x : Record) :
    assess check_8504fb5c92d5_3 x = .missing ↔
      x.inScope check_8504fb5c92d5_3.office check_8504fb5c92d5_3.matter = .yes ∧
      allocation check_8504fb5c92d5_3 x = .yes ∧ x.performed check_8504fb5c92d5_3.office check_8504fb5c92d5_3.matter = .no :=
  missing_iff _ _
example : tests check_8504fb5c92d5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十三条（节选）　有关的专门委员会、常务委员会工作机构应当根据各自职责范围，组织对地方性法规进行清理。
职责分工事项
-/
def check_e18200e5f990_63 : Rule := ⟨.allocated, "有关的专门委员会、常务委员会工作机构", "组织对地方性法规进行清理"⟩
theorem rule_e18200e5f990_63 (x : Record) :
    assess check_e18200e5f990_63 x = .missing ↔
      x.inScope check_e18200e5f990_63.office check_e18200e5f990_63.matter = .yes ∧
      allocation check_e18200e5f990_63 x = .yes ∧ x.performed check_e18200e5f990_63.office check_e18200e5f990_63.matter = .no :=
  missing_iff _ _
example : tests check_e18200e5f990_63 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四条（节选）　市供热主管部门负责本市城市建成区供热的管理工作。
直接负责事项
-/
def check_2e87e7ba3a0c_4 : Rule := ⟨.direct, "市供热主管部门", "本市城市建成区供热的管理工作"⟩
theorem rule_2e87e7ba3a0c_4 (x : Record) :
    assess check_2e87e7ba3a0c_4 x = .missing ↔
      x.inScope check_2e87e7ba3a0c_4.office check_2e87e7ba3a0c_4.matter = .yes ∧
      allocation check_2e87e7ba3a0c_4 x = .yes ∧ x.performed check_2e87e7ba3a0c_4.office check_2e87e7ba3a0c_4.matter = .no :=
  missing_iff _ _
example : tests check_2e87e7ba3a0c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第十三条（节选）　城市园林绿化行政主管部门负责组织监督与检查。
直接负责事项
-/
def check_64316005f936_13 : Rule := ⟨.direct, "城市园林绿化行政主管部门", "组织监督与检查"⟩
theorem rule_64316005f936_13 (x : Record) :
    assess check_64316005f936_13 x = .missing ↔
      x.inScope check_64316005f936_13.office check_64316005f936_13.matter = .yes ∧
      allocation check_64316005f936_13 x = .yes ∧ x.performed check_64316005f936_13.office check_64316005f936_13.matter = .no :=
  missing_iff _ _
example : tests check_64316005f936_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第四条（节选）　公安行政管理部门负责本市城区客运出租汽车的治安管理。
直接负责事项
-/
def check_0c7313950453_4 : Rule := ⟨.direct, "公安行政管理部门", "本市城区客运出租汽车的治安管理"⟩
theorem rule_0c7313950453_4 (x : Record) :
    assess check_0c7313950453_4 x = .missing ↔
      x.inScope check_0c7313950453_4.office check_0c7313950453_4.matter = .yes ∧
      allocation check_0c7313950453_4 x = .yes ∧ x.performed check_0c7313950453_4.office check_0c7313950453_4.matter = .no :=
  missing_iff _ _
example : tests check_0c7313950453_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第五条（节选）　市房地产监察机构负责房屋安全监察工作。
直接负责事项
-/
def check_2b4bde82e44b_5 : Rule := ⟨.direct, "市房地产监察机构", "房屋安全监察工作"⟩
theorem rule_2b4bde82e44b_5 (x : Record) :
    assess check_2b4bde82e44b_5 x = .missing ↔
      x.inScope check_2b4bde82e44b_5.office check_2b4bde82e44b_5.matter = .yes ∧
      allocation check_2b4bde82e44b_5 x = .yes ∧ x.performed check_2b4bde82e44b_5.office check_2b4bde82e44b_5.matter = .no :=
  missing_iff _ _
example : tests check_2b4bde82e44b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第六条（节选）　县（市、区）人民政府工业和信息化主管部门负责本行政区域内工业遗产的申请、保护、利用、监督管理工作。
直接负责事项
-/
def check_a215fae0fbd1_6 : Rule := ⟨.direct, "县（市、区）人民政府工业和信息化主管部门", "本行政区域内工业遗产的申请、保护、利用、监督管理工作"⟩
theorem rule_a215fae0fbd1_6 (x : Record) :
    assess check_a215fae0fbd1_6 x = .missing ↔
      x.inScope check_a215fae0fbd1_6.office check_a215fae0fbd1_6.matter = .yes ∧
      allocation check_a215fae0fbd1_6 x = .yes ∧ x.performed check_a215fae0fbd1_6.office check_a215fae0fbd1_6.matter = .no :=
  missing_iff _ _
example : tests check_a215fae0fbd1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四条（节选）　市市政设施行政主管部门负责全市城市道路、桥涵、排水等市政设施的管理工作。
直接负责事项
-/
def check_0ecadfda04d0_4 : Rule := ⟨.direct, "市市政设施行政主管部门", "全市城市道路、桥涵、排水等市政设施的管理工作"⟩
theorem rule_0ecadfda04d0_4 (x : Record) :
    assess check_0ecadfda04d0_4 x = .missing ↔
      x.inScope check_0ecadfda04d0_4.office check_0ecadfda04d0_4.matter = .yes ∧
      allocation check_0ecadfda04d0_4 x = .yes ∧ x.performed check_0ecadfda04d0_4.office check_0ecadfda04d0_4.matter = .no :=
  missing_iff _ _
example : tests check_0ecadfda04d0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四条（节选）　市房地产行政主管部门负责本市城区范围内的房屋权属登记；
直接负责事项
-/
def check_eb81c31c59b4_4 : Rule := ⟨.direct, "市房地产行政主管部门", "本市城区范围内的房屋权属登记"⟩
theorem rule_eb81c31c59b4_4 (x : Record) :
    assess check_eb81c31c59b4_4 x = .missing ↔
      x.inScope check_eb81c31c59b4_4.office check_eb81c31c59b4_4.matter = .yes ∧
      allocation check_eb81c31c59b4_4 x = .yes ∧ x.performed check_eb81c31c59b4_4.office check_eb81c31c59b4_4.matter = .no :=
  missing_iff _ _
example : tests check_eb81c31c59b4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第五条（节选）　其他相关部门应当按照各自职责，配合做好旅游管理工作。
职责分工事项
-/
def check_ef06595ad1cd_5 : Rule := ⟨.allocated, "其他相关部门", "配合做好旅游管理工作"⟩
theorem rule_ef06595ad1cd_5 (x : Record) :
    assess check_ef06595ad1cd_5 x = .missing ↔
      x.inScope check_ef06595ad1cd_5.office check_ef06595ad1cd_5.matter = .yes ∧
      allocation check_ef06595ad1cd_5 x = .yes ∧ x.performed check_ef06595ad1cd_5.office check_ef06595ad1cd_5.matter = .no :=
  missing_iff _ _
example : tests check_ef06595ad1cd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第四条（节选）　市、县级档案行政主管部门负责本行政区域内档案的监督指导工作。
直接负责事项
-/
def check_b19f1ba95a1e_4 : Rule := ⟨.direct, "市、县级档案行政主管部门", "本行政区域内档案的监督指导工作"⟩
theorem rule_b19f1ba95a1e_4 (x : Record) :
    assess check_b19f1ba95a1e_4 x = .missing ↔
      x.inScope check_b19f1ba95a1e_4.office check_b19f1ba95a1e_4.matter = .yes ∧
      allocation check_b19f1ba95a1e_4 x = .yes ∧ x.performed check_b19f1ba95a1e_4.office check_b19f1ba95a1e_4.matter = .no :=
  missing_iff _ _
example : tests check_b19f1ba95a1e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十九条（节选）　市林业主管部门负责市属国有林业经营单位林木采伐许可证的审核发放。
直接负责事项
-/
def check_ccb04b3dc651_19 : Rule := ⟨.direct, "市林业主管部门", "市属国有林业经营单位林木采伐许可证的审核发放"⟩
theorem rule_ccb04b3dc651_19 (x : Record) :
    assess check_ccb04b3dc651_19 x = .missing ↔
      x.inScope check_ccb04b3dc651_19.office check_ccb04b3dc651_19.matter = .yes ∧
      allocation check_ccb04b3dc651_19 x = .yes ∧ x.performed check_ccb04b3dc651_19.office check_ccb04b3dc651_19.matter = .no :=
  missing_iff _ _
example : tests check_ccb04b3dc651_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第四条（节选）　各县级民政部门负责本辖区内的殡葬管理工作。
直接负责事项
-/
def check_2db5647f2741_4 : Rule := ⟨.direct, "各县级民政部门", "本辖区内的殡葬管理工作"⟩
theorem rule_2db5647f2741_4 (x : Record) :
    assess check_2db5647f2741_4 x = .missing ↔
      x.inScope check_2db5647f2741_4.office check_2db5647f2741_4.matter = .yes ∧
      allocation check_2db5647f2741_4 x = .yes ∧ x.performed check_2db5647f2741_4.office check_2db5647f2741_4.matter = .no :=
  missing_iff _ _
example : tests check_2db5647f2741_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第四条（节选）　市、县（市）劳动和社会保障部门负责以职业技能为主的职业资格培训、职业技能培训的民办教育机构的审批、管理等工作。
直接负责事项
-/
def check_a3f4c0a03ef0_4 : Rule := ⟨.direct, "市、县（市）劳动和社会保障部门", "以职业技能为主的职业资格培训、职业技能培训的民办教育机构的审批、管理等工作"⟩
theorem rule_a3f4c0a03ef0_4 (x : Record) :
    assess check_a3f4c0a03ef0_4 x = .missing ↔
      x.inScope check_a3f4c0a03ef0_4.office check_a3f4c0a03ef0_4.matter = .yes ∧
      allocation check_a3f4c0a03ef0_4 x = .yes ∧ x.performed check_a3f4c0a03ef0_4.office check_a3f4c0a03ef0_4.matter = .no :=
  missing_iff _ _
example : tests check_a3f4c0a03ef0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第四条（节选）　市、县（市）气象主管机构负责本行政区域内气象灾害的监测、预报、预警、气候可行性论证、雷电防护及人工影响天气管理工作。
直接负责事项
-/
def check_bc61d3ffe012_4 : Rule := ⟨.direct, "市、县（市）气象主管机构", "本行政区域内气象灾害的监测、预报、预警、气候可行性论证、雷电防护及人工影响天气管理工作"⟩
theorem rule_bc61d3ffe012_4 (x : Record) :
    assess check_bc61d3ffe012_4 x = .missing ↔
      x.inScope check_bc61d3ffe012_4.office check_bc61d3ffe012_4.matter = .yes ∧
      allocation check_bc61d3ffe012_4 x = .yes ∧ x.performed check_bc61d3ffe012_4.office check_bc61d3ffe012_4.matter = .no :=
  missing_iff _ _
example : tests check_bc61d3ffe012_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第四条（节选）　市和各县（市）、区人民政府民族事务主管部门负责清真食品生产、经营的监督管理工作。
直接负责事项
-/
def check_fb00f18dead6_4 : Rule := ⟨.direct, "市和各县（市）、区人民政府民族事务主管部门", "清真食品生产、经营的监督管理工作"⟩
theorem rule_fb00f18dead6_4 (x : Record) :
    assess check_fb00f18dead6_4 x = .missing ↔
      x.inScope check_fb00f18dead6_4.office check_fb00f18dead6_4.matter = .yes ∧
      allocation check_fb00f18dead6_4 x = .yes ∧ x.performed check_fb00f18dead6_4.office check_fb00f18dead6_4.matter = .no :=
  missing_iff _ _
example : tests check_fb00f18dead6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第四条（节选）　公安、工商、物价、质量技术监督、城管、交通、铁路、民航、海关、邮政等有关部门按照各自职责，做好烟草专卖行政管理工作。
职责分工事项
-/
def check_6625d9a90b9b_4 : Rule := ⟨.allocated, "公安、工商、物价、质量技术监督、城管、交通、铁路、民航、海关、邮政等有关部门", "做好烟草专卖行政管理工作"⟩
theorem rule_6625d9a90b9b_4 (x : Record) :
    assess check_6625d9a90b9b_4 x = .missing ↔
      x.inScope check_6625d9a90b9b_4.office check_6625d9a90b9b_4.matter = .yes ∧
      allocation check_6625d9a90b9b_4 x = .yes ∧ x.performed check_6625d9a90b9b_4.office check_6625d9a90b9b_4.matter = .no :=
  missing_iff _ _
example : tests check_6625d9a90b9b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第六条（节选）　市烟草专卖行政主管部门负责本市市区烟草专卖零售许可证的审核、发放与管理；
直接负责事项
-/
def check_6625d9a90b9b_6 : Rule := ⟨.direct, "市烟草专卖行政主管部门", "本市市区烟草专卖零售许可证的审核、发放与管理"⟩
theorem rule_6625d9a90b9b_6 (x : Record) :
    assess check_6625d9a90b9b_6 x = .missing ↔
      x.inScope check_6625d9a90b9b_6.office check_6625d9a90b9b_6.matter = .yes ∧
      allocation check_6625d9a90b9b_6 x = .yes ∧ x.performed check_6625d9a90b9b_6.office check_6625d9a90b9b_6.matter = .no :=
  missing_iff _ _
example : tests check_6625d9a90b9b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四条（节选）　市房地产行政主管部门负责全市物业管理活动的管理工作。
直接负责事项
-/
def check_eb7a7c354e0f_4 : Rule := ⟨.direct, "市房地产行政主管部门", "全市物业管理活动的管理工作"⟩
theorem rule_eb7a7c354e0f_4 (x : Record) :
    assess check_eb7a7c354e0f_4 x = .missing ↔
      x.inScope check_eb7a7c354e0f_4.office check_eb7a7c354e0f_4.matter = .yes ∧
      allocation check_eb7a7c354e0f_4 x = .yes ∧ x.performed check_eb7a7c354e0f_4.office check_eb7a7c354e0f_4.matter = .no :=
  missing_iff _ _
example : tests check_eb7a7c354e0f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六条（节选）　县（市）物业行政主管部门负责物业专项维修资金、物业维修保证金、物业服务保证金的监督管理工作。
直接负责事项
-/
def check_eb7a7c354e0f_6 : Rule := ⟨.direct, "县（市）物业行政主管部门", "物业专项维修资金、物业维修保证金、物业服务保证金的监督管理工作"⟩
theorem rule_eb7a7c354e0f_6 (x : Record) :
    assess check_eb7a7c354e0f_6 x = .missing ↔
      x.inScope check_eb7a7c354e0f_6.office check_eb7a7c354e0f_6.matter = .yes ∧
      allocation check_eb7a7c354e0f_6 x = .yes ∧ x.performed check_eb7a7c354e0f_6.office check_eb7a7c354e0f_6.matter = .no :=
  missing_iff _ _
example : tests check_eb7a7c354e0f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内的电梯安全监督管理工作。
直接负责事项
-/
def check_757531087719_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内的电梯安全监督管理工作"⟩
theorem rule_757531087719_5 (x : Record) :
    assess check_757531087719_5 x = .missing ↔
      x.inScope check_757531087719_5.office check_757531087719_5.matter = .yes ∧
      allocation check_757531087719_5 x = .yes ∧ x.performed check_757531087719_5.office check_757531087719_5.matter = .no :=
  missing_iff _ _
example : tests check_757531087719_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四条（节选）　市科学技术行政主管部门负责全市科学技术进步工作的管理、协调、指导服务和监督检查。
直接负责事项
-/
def check_86bf61c1e355_4 : Rule := ⟨.direct, "市科学技术行政主管部门", "全市科学技术进步工作的管理、协调、指导服务和监督检查"⟩
theorem rule_86bf61c1e355_4 (x : Record) :
    assess check_86bf61c1e355_4 x = .missing ↔
      x.inScope check_86bf61c1e355_4.office check_86bf61c1e355_4.matter = .yes ∧
      allocation check_86bf61c1e355_4 x = .yes ∧ x.performed check_86bf61c1e355_4.office check_86bf61c1e355_4.matter = .no :=
  missing_iff _ _
example : tests check_86bf61c1e355_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十九条（节选）　市绿化委员会负责组织市区内市属以上机关、企事业单位及驻军的义务植树；
直接负责事项
-/
def check_97a3e3e7b107_19 : Rule := ⟨.direct, "市绿化委员会", "组织市区内市属以上机关、企事业单位及驻军的义务植树"⟩
theorem rule_97a3e3e7b107_19 (x : Record) :
    assess check_97a3e3e7b107_19 x = .missing ↔
      x.inScope check_97a3e3e7b107_19.office check_97a3e3e7b107_19.matter = .yes ∧
      allocation check_97a3e3e7b107_19 x = .yes ∧ x.performed check_97a3e3e7b107_19.office check_97a3e3e7b107_19.matter = .no :=
  missing_iff _ _
example : tests check_97a3e3e7b107_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第四条（节选）　环境保护主管部门负责对餐厨垃圾排放单位和处置企业污染防治措施的监督管理。
直接负责事项
-/
def check_dd1d8ebdf679_4 : Rule := ⟨.direct, "环境保护主管部门", "对餐厨垃圾排放单位和处置企业污染防治措施的监督管理"⟩
theorem rule_dd1d8ebdf679_4 (x : Record) :
    assess check_dd1d8ebdf679_4 x = .missing ↔
      x.inScope check_dd1d8ebdf679_4.office check_dd1d8ebdf679_4.matter = .yes ∧
      allocation check_dd1d8ebdf679_4 x = .yes ∧ x.performed check_dd1d8ebdf679_4.office check_dd1d8ebdf679_4.matter = .no :=
  missing_iff _ _
example : tests check_dd1d8ebdf679_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第四条（节选）　市体育行政主管部门负责本市行政区域内高危体育经营活动的管理和监督工作。
直接负责事项
-/
def check_d67817f844a9_4 : Rule := ⟨.direct, "市体育行政主管部门", "本市行政区域内高危体育经营活动的管理和监督工作"⟩
theorem rule_d67817f844a9_4 (x : Record) :
    assess check_d67817f844a9_4 x = .missing ↔
      x.inScope check_d67817f844a9_4.office check_d67817f844a9_4.matter = .yes ∧
      allocation check_d67817f844a9_4 x = .yes ∧ x.performed check_d67817f844a9_4.office check_d67817f844a9_4.matter = .no :=
  missing_iff _ _
example : tests check_d67817f844a9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
