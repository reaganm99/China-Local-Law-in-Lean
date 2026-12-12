import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_c552c996af78_5 : Rule := ⟨.direct, "县级以上人民政府中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_c552c996af78_5 (x : Record) :
    assess check_c552c996af78_5 x = .missing ↔
      x.inScope check_c552c996af78_5.office check_c552c996af78_5.matter = .yes ∧
      allocation check_c552c996af78_5 x = .yes ∧ x.performed check_c552c996af78_5.office check_c552c996af78_5.matter = .no :=
  missing_iff _ _
example : tests check_c552c996af78_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第三条（节选）　县级以上农业农村行政主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_7d7d74c86e4d_3 : Rule := ⟨.direct, "县级以上农业农村行政主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_7d7d74c86e4d_3 (x : Record) :
    assess check_7d7d74c86e4d_3 x = .missing ↔
      x.inScope check_7d7d74c86e4d_3.office check_7d7d74c86e4d_3.matter = .yes ∧
      allocation check_7d7d74c86e4d_3 x = .yes ∧ x.performed check_7d7d74c86e4d_3.office check_7d7d74c86e4d_3.matter = .no :=
  missing_iff _ _
example : tests check_7d7d74c86e4d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四条（节选）　县级以上建设行政主管部门负责本行政区域内乡村规划和村民住宅建设的管理工作。
直接负责事项
-/
def check_8cf4d2f42fa4_4 : Rule := ⟨.direct, "县级以上建设行政主管部门", "本行政区域内乡村规划和村民住宅建设的管理工作"⟩
theorem rule_8cf4d2f42fa4_4 (x : Record) :
    assess check_8cf4d2f42fa4_4 x = .missing ↔
      x.inScope check_8cf4d2f42fa4_4.office check_8cf4d2f42fa4_4.matter = .yes ∧
      allocation check_8cf4d2f42fa4_4 x = .yes ∧ x.performed check_8cf4d2f42fa4_4.office check_8cf4d2f42fa4_4.matter = .no :=
  missing_iff _ _
example : tests check_8cf4d2f42fa4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第五条（节选）　县级以上人力资源社会保障行政部门负责本行政区域人力资源市场的管理工作。
直接负责事项
-/
def check_0d5e7ec4a0ea_5 : Rule := ⟨.direct, "县级以上人力资源社会保障行政部门", "本行政区域人力资源市场的管理工作"⟩
theorem rule_0d5e7ec4a0ea_5 (x : Record) :
    assess check_0d5e7ec4a0ea_5 x = .missing ↔
      x.inScope check_0d5e7ec4a0ea_5.office check_0d5e7ec4a0ea_5.matter = .yes ∧
      allocation check_0d5e7ec4a0ea_5 x = .yes ∧ x.performed check_0d5e7ec4a0ea_5.office check_0d5e7ec4a0ea_5.matter = .no :=
  missing_iff _ _
example : tests check_0d5e7ec4a0ea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第五条（节选）　县级以上有关部门按照各自的职责,协助人力资源和社会保障行政部门做好用人单位工资支付的监察工作。
职责分工事项
-/
def check_0abbfd823baa_5 : Rule := ⟨.allocated, "县级以上有关部门", ",协助人力资源和社会保障行政部门做好用人单位工资支付的监察工作"⟩
theorem rule_0abbfd823baa_5 (x : Record) :
    assess check_0abbfd823baa_5 x = .missing ↔
      x.inScope check_0abbfd823baa_5.office check_0abbfd823baa_5.matter = .yes ∧
      allocation check_0abbfd823baa_5 x = .yes ∧ x.performed check_0abbfd823baa_5.office check_0abbfd823baa_5.matter = .no :=
  missing_iff _ _
example : tests check_0abbfd823baa_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第四条（节选）　其他有关行政管理部门在各自职责范围内负责体育场馆的监督和管理工作。
职责分工事项
-/
def check_cbecf423e4da_4 : Rule := ⟨.allocated, "其他有关行政管理部门", "负责体育场馆的监督和管理工作"⟩
theorem rule_cbecf423e4da_4 (x : Record) :
    assess check_cbecf423e4da_4 x = .missing ↔
      x.inScope check_cbecf423e4da_4.office check_cbecf423e4da_4.matter = .yes ∧
      allocation check_cbecf423e4da_4 x = .yes ∧ x.performed check_cbecf423e4da_4.office check_cbecf423e4da_4.matter = .no :=
  missing_iff _ _
example : tests check_cbecf423e4da_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五条（节选）　工商行政管理、质量技术监督等有关部门在各自的职责范围内，负责做好保健用品相关的监督管理工作。
职责分工事项
-/
def check_96f5d98f296a_5 : Rule := ⟨.allocated, "工商行政管理、质量技术监督等有关部门", "负责做好保健用品相关的监督管理工作"⟩
theorem rule_96f5d98f296a_5 (x : Record) :
    assess check_96f5d98f296a_5 x = .missing ↔
      x.inScope check_96f5d98f296a_5.office check_96f5d98f296a_5.matter = .yes ∧
      allocation check_96f5d98f296a_5 x = .yes ∧ x.performed check_96f5d98f296a_5.office check_96f5d98f296a_5.matter = .no :=
  missing_iff _ _
example : tests check_96f5d98f296a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十六条（节选）　评审委员会负责对保健用品的组方、构造、生产工艺、质量要求、保健功效、安全性及科学性进行技术评审。
直接负责事项
-/
def check_96f5d98f296a_16 : Rule := ⟨.direct, "评审委员会", "对保健用品的组方、构造、生产工艺、质量要求、保健功效、安全性及科学性进行技术评审"⟩
theorem rule_96f5d98f296a_16 (x : Record) :
    assess check_96f5d98f296a_16 x = .missing ↔
      x.inScope check_96f5d98f296a_16.office check_96f5d98f296a_16.matter = .yes ∧
      allocation check_96f5d98f296a_16 x = .yes ∧ x.performed check_96f5d98f296a_16.office check_96f5d98f296a_16.matter = .no :=
  missing_iff _ _
example : tests check_96f5d98f296a_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十二条（节选）　设区的市、县（市、区）食品药品监督管理部门负责本行政区域内保健用品生产经营活动的日常监督检查。
直接负责事项
-/
def check_96f5d98f296a_32 : Rule := ⟨.direct, "设区的市、县（市、区）食品药品监督管理部门", "本行政区域内保健用品生产经营活动的日常监督检查"⟩
theorem rule_96f5d98f296a_32 (x : Record) :
    assess check_96f5d98f296a_32 x = .missing ↔
      x.inScope check_96f5d98f296a_32.office check_96f5d98f296a_32.matter = .yes ∧
      allocation check_96f5d98f296a_32 x = .yes ∧ x.performed check_96f5d98f296a_32.office check_96f5d98f296a_32.matter = .no :=
  missing_iff _ _
example : tests check_96f5d98f296a_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第五十五条（节选）　县（市、区）体育主管部门负责本行政区域内的经营高危险性体育项目的监督管理。
直接负责事项
-/
def check_754ec10b081f_55 : Rule := ⟨.direct, "县（市、区）体育主管部门", "本行政区域内的经营高危险性体育项目的监督管理"⟩
theorem rule_754ec10b081f_55 (x : Record) :
    assess check_754ec10b081f_55 x = .missing ↔
      x.inScope check_754ec10b081f_55.office check_754ec10b081f_55.matter = .yes ∧
      allocation check_754ec10b081f_55 x = .yes ∧ x.performed check_754ec10b081f_55.office check_754ec10b081f_55.matter = .no :=
  missing_iff _ _
example : tests check_754ec10b081f_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第六条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共文化服务工作。
直接负责事项
-/
def check_4856bd18d1e6_6 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内公共文化服务工作"⟩
theorem rule_4856bd18d1e6_6 (x : Record) :
    assess check_4856bd18d1e6_6 x = .missing ↔
      x.inScope check_4856bd18d1e6_6.office check_4856bd18d1e6_6.matter = .yes ∧
      allocation check_4856bd18d1e6_6 x = .yes ∧ x.performed check_4856bd18d1e6_6.office check_4856bd18d1e6_6.matter = .no :=
  missing_iff _ _
example : tests check_4856bd18d1e6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第六条（节选）　县级以上农业农村主管部门负责本行政区域内的农业机械管理和监督工作。
直接负责事项
-/
def check_711a5c838513_6 : Rule := ⟨.direct, "县级以上农业农村主管部门", "本行政区域内的农业机械管理和监督工作"⟩
theorem rule_711a5c838513_6 (x : Record) :
    assess check_711a5c838513_6 x = .missing ↔
      x.inScope check_711a5c838513_6.office check_711a5c838513_6.matter = .yes ∧
      allocation check_711a5c838513_6 x = .yes ∧ x.performed check_711a5c838513_6.office check_711a5c838513_6.matter = .no :=
  missing_iff _ _
example : tests check_711a5c838513_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第三十条（节选）　县级以上农业农村主管部门负责本行政区域内拖拉机、联合收割机驾驶培训管理工作。
直接负责事项
-/
def check_711a5c838513_30 : Rule := ⟨.direct, "县级以上农业农村主管部门", "本行政区域内拖拉机、联合收割机驾驶培训管理工作"⟩
theorem rule_711a5c838513_30 (x : Record) :
    assess check_711a5c838513_30 x = .missing ↔
      x.inScope check_711a5c838513_30.office check_711a5c838513_30.matter = .yes ∧
      allocation check_711a5c838513_30 x = .yes ∧ x.performed check_711a5c838513_30.office check_711a5c838513_30.matter = .no :=
  missing_iff _ _
example : tests check_711a5c838513_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第六条（节选）　省人民政府交通运输行政主管部门负责全省出租汽车客运监督管理工作。
直接负责事项
-/
def check_10a1aa0ae19d_6 : Rule := ⟨.direct, "省人民政府交通运输行政主管部门", "全省出租汽车客运监督管理工作"⟩
theorem rule_10a1aa0ae19d_6 (x : Record) :
    assess check_10a1aa0ae19d_6 x = .missing ↔
      x.inScope check_10a1aa0ae19d_6.office check_10a1aa0ae19d_6.matter = .yes ∧
      allocation check_10a1aa0ae19d_6 x = .yes ∧ x.performed check_10a1aa0ae19d_6.office check_10a1aa0ae19d_6.matter = .no :=
  missing_iff _ _
example : tests check_10a1aa0ae19d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十六条（节选）　省、市、县（区）劳动保障行政部门负责对在同级工商行政、机构编制、民政部门注册登记的用人单位实施劳动监察。
直接负责事项
-/
def check_f5b1dab6d0c9_16 : Rule := ⟨.direct, "省、市、县（区）劳动保障行政部门", "对在同级工商行政、机构编制、民政部门注册登记的用人单位实施劳动监察"⟩
theorem rule_f5b1dab6d0c9_16 (x : Record) :
    assess check_f5b1dab6d0c9_16 x = .missing ↔
      x.inScope check_f5b1dab6d0c9_16.office check_f5b1dab6d0c9_16.matter = .yes ∧
      allocation check_f5b1dab6d0c9_16 x = .yes ∧ x.performed check_f5b1dab6d0c9_16.office check_f5b1dab6d0c9_16.matter = .no :=
  missing_iff _ _
example : tests check_f5b1dab6d0c9_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第四条（节选）　省林业主管部门负责华山风景名胜区的监督管理工作。
直接负责事项
-/
def check_c4b4f35d218b_4 : Rule := ⟨.direct, "省林业主管部门", "华山风景名胜区的监督管理工作"⟩
theorem rule_c4b4f35d218b_4 (x : Record) :
    assess check_c4b4f35d218b_4 x = .missing ↔
      x.inScope check_c4b4f35d218b_4.office check_c4b4f35d218b_4.matter = .yes ∧
      allocation check_c4b4f35d218b_4 x = .yes ∧ x.performed check_c4b4f35d218b_4.office check_c4b4f35d218b_4.matter = .no :=
  missing_iff _ _
example : tests check_c4b4f35d218b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第六条（节选）　华阴市人民政府负责华山风景名胜区外围保护地带的建设和管理工作。
直接负责事项
-/
def check_c4b4f35d218b_6 : Rule := ⟨.direct, "华阴市人民政府", "华山风景名胜区外围保护地带的建设和管理工作"⟩
theorem rule_c4b4f35d218b_6 (x : Record) :
    assess check_c4b4f35d218b_6 x = .missing ↔
      x.inScope check_c4b4f35d218b_6.office check_c4b4f35d218b_6.matter = .yes ∧
      allocation check_c4b4f35d218b_6 x = .yes ∧ x.performed check_c4b4f35d218b_6.office check_c4b4f35d218b_6.matter = .no :=
  missing_iff _ _
example : tests check_c4b4f35d218b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五条（节选）　县级以上人民政府其他相关部门按照各自职责，共同做好历史文化名城、名镇、名村的保护利用与监督管理工作。
职责分工事项
-/
def check_d3e0ed22b841_5 : Rule := ⟨.allocated, "县级以上人民政府其他相关部门", "共同做好历史文化名城、名镇、名村的保护利用与监督管理工作"⟩
theorem rule_d3e0ed22b841_5 (x : Record) :
    assess check_d3e0ed22b841_5 x = .missing ↔
      x.inScope check_d3e0ed22b841_5.office check_d3e0ed22b841_5.matter = .yes ∧
      allocation check_d3e0ed22b841_5 x = .yes ∧ x.performed check_d3e0ed22b841_5.office check_d3e0ed22b841_5.matter = .no :=
  missing_iff _ _
example : tests check_d3e0ed22b841_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第六条（节选）　林业主管部门负责国土空间规划确定的城镇开发边界以外的古树名木保护管理工作；
直接负责事项
-/
def check_b81869629ec6_6 : Rule := ⟨.direct, "林业主管部门", "国土空间规划确定的城镇开发边界以外的古树名木保护管理工作"⟩
theorem rule_b81869629ec6_6 (x : Record) :
    assess check_b81869629ec6_6 x = .missing ↔
      x.inScope check_b81869629ec6_6.office check_b81869629ec6_6.matter = .yes ∧
      allocation check_b81869629ec6_6 x = .yes ∧ x.performed check_b81869629ec6_6.office check_b81869629ec6_6.matter = .no :=
  missing_iff _ _
example : tests check_b81869629ec6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第七条（节选）　设区的市人民政府司法行政部门负责本行政区域内司法鉴定机构、司法鉴定人及其执业活动的日常监督管理。
直接负责事项
-/
def check_081fce7e2528_7 : Rule := ⟨.direct, "设区的市人民政府司法行政部门", "本行政区域内司法鉴定机构、司法鉴定人及其执业活动的日常监督管理"⟩
theorem rule_081fce7e2528_7 (x : Record) :
    assess check_081fce7e2528_7 x = .missing ↔
      x.inScope check_081fce7e2528_7.office check_081fce7e2528_7.matter = .yes ∧
      allocation check_081fce7e2528_7 x = .yes ∧ x.performed check_081fce7e2528_7.office check_081fce7e2528_7.matter = .no :=
  missing_iff _ _
example : tests check_081fce7e2528_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十三条（节选）　县级以上人民政府财政部门负责国有资产管理情况综合报告、行政事业性国有资产管理情况专项报告、金融企业国有资产管理情况专项报告的起草和相关具体工作。
直接负责事项
-/
def check_b507347d699a_13 : Rule := ⟨.direct, "县级以上人民政府财政部门", "国有资产管理情况综合报告、行政事业性国有资产管理情况专项报告、金融企业国有资产管理情况专项报告的起草和相关具体工作"⟩
theorem rule_b507347d699a_13 (x : Record) :
    assess check_b507347d699a_13 x = .missing ↔
      x.inScope check_b507347d699a_13.office check_b507347d699a_13.matter = .yes ∧
      allocation check_b507347d699a_13 x = .yes ∧ x.performed check_b507347d699a_13.office check_b507347d699a_13.matter = .no :=
  missing_iff _ _
example : tests check_b507347d699a_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五条（节选）　县级以上人民政府有关主管部门按照各自职责分工，负责固体废物污染环境防治的相关监督管理工作。
职责分工事项
-/
def check_6f3bf14badb0_5 : Rule := ⟨.allocated, "县级以上人民政府有关主管部门", "负责固体废物污染环境防治的相关监督管理工作"⟩
theorem rule_6f3bf14badb0_5 (x : Record) :
    assess check_6f3bf14badb0_5 x = .missing ↔
      x.inScope check_6f3bf14badb0_5.office check_6f3bf14badb0_5.matter = .yes ∧
      allocation check_6f3bf14badb0_5 x = .yes ∧ x.performed check_6f3bf14badb0_5.office check_6f3bf14badb0_5.matter = .no :=
  missing_iff _ _
example : tests check_6f3bf14badb0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第六条（节选）　县级以上生态环境主管部门负责本行政区域内地下水污染防治监督管理工作。
直接负责事项
-/
def check_5cbe3c1717c0_6 : Rule := ⟨.direct, "县级以上生态环境主管部门", "本行政区域内地下水污染防治监督管理工作"⟩
theorem rule_5cbe3c1717c0_6 (x : Record) :
    assess check_5cbe3c1717c0_6 x = .missing ↔
      x.inScope check_5cbe3c1717c0_6.office check_5cbe3c1717c0_6.matter = .yes ∧
      allocation check_5cbe3c1717c0_6 x = .yes ∧ x.performed check_5cbe3c1717c0_6.office check_5cbe3c1717c0_6.matter = .no :=
  missing_iff _ _
example : tests check_5cbe3c1717c0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自职责做好地方金融相关工作。
职责分工事项
-/
def check_7c3dff007c0a_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好地方金融相关工作"⟩
theorem rule_7c3dff007c0a_5 (x : Record) :
    assess check_7c3dff007c0a_5 x = .missing ↔
      x.inScope check_7c3dff007c0a_5.office check_7c3dff007c0a_5.matter = .yes ∧
      allocation check_7c3dff007c0a_5 x = .yes ∧ x.performed check_7c3dff007c0a_5.office check_7c3dff007c0a_5.matter = .no :=
  missing_iff _ _
example : tests check_7c3dff007c0a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第五条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内地质灾害防治的组织、协调、指导和监督工作。
直接负责事项
-/
def check_370b732889c7_5 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内地质灾害防治的组织、协调、指导和监督工作"⟩
theorem rule_370b732889c7_5 (x : Record) :
    assess check_370b732889c7_5 x = .missing ↔
      x.inScope check_370b732889c7_5.office check_370b732889c7_5.matter = .yes ∧
      allocation check_370b732889c7_5 x = .yes ∧ x.performed check_370b732889c7_5.office check_370b732889c7_5.matter = .no :=
  missing_iff _ _
example : tests check_370b732889c7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第四条（节选）　发展和改革、卫生、环境保护、质量技术监督、价格等部门按照各自职责，做好供水用水的相关行政管理工作。
职责分工事项
-/
def check_d676c5667999_4 : Rule := ⟨.allocated, "发展和改革、卫生、环境保护、质量技术监督、价格等部门", "做好供水用水的相关行政管理工作"⟩
theorem rule_d676c5667999_4 (x : Record) :
    assess check_d676c5667999_4 x = .missing ↔
      x.inScope check_d676c5667999_4.office check_d676c5667999_4.matter = .yes ∧
      allocation check_d676c5667999_4 x = .yes ∧ x.performed check_d676c5667999_4.office check_d676c5667999_4.matter = .no :=
  missing_iff _ _
example : tests check_d676c5667999_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五条（节选）　县级以上人民政府城乡规划主管部门负责本行政区域内城乡规划管理工作。
直接负责事项
-/
def check_ec7ce2025d74_5 : Rule := ⟨.direct, "县级以上人民政府城乡规划主管部门", "本行政区域内城乡规划管理工作"⟩
theorem rule_ec7ce2025d74_5 (x : Record) :
    assess check_ec7ce2025d74_5 x = .missing ↔
      x.inScope check_ec7ce2025d74_5.office check_ec7ce2025d74_5.matter = .yes ∧
      allocation check_ec7ce2025d74_5 x = .yes ∧ x.performed check_ec7ce2025d74_5.office check_ec7ce2025d74_5.matter = .no :=
  missing_iff _ _
example : tests check_ec7ce2025d74_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第六条（节选）　城市人民政府公安、气象、自然资源、生态环境、市场监管等部门在各自职责范围内，共同做好城市公共空间管理工作。
职责分工事项
-/
def check_36bb073df22f_6 : Rule := ⟨.allocated, "城市人民政府公安、气象、自然资源、生态环境、市场监管等部门", "共同做好城市公共空间管理工作"⟩
theorem rule_36bb073df22f_6 (x : Record) :
    assess check_36bb073df22f_6 x = .missing ↔
      x.inScope check_36bb073df22f_6.office check_36bb073df22f_6.matter = .yes ∧
      allocation check_36bb073df22f_6 x = .yes ∧ x.performed check_36bb073df22f_6.office check_36bb073df22f_6.matter = .no :=
  missing_iff _ _
example : tests check_36bb073df22f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责全省城市地下管线专项规划、建设、维护和管理的指导监督工作。
直接负责事项
-/
def check_9243aba48f93_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省城市地下管线专项规划、建设、维护和管理的指导监督工作"⟩
theorem rule_9243aba48f93_5 (x : Record) :
    assess check_9243aba48f93_5 x = .missing ↔
      x.inScope check_9243aba48f93_5.office check_9243aba48f93_5.matter = .yes ∧
      allocation check_9243aba48f93_5 x = .yes ∧ x.performed check_9243aba48f93_5.office check_9243aba48f93_5.matter = .no :=
  missing_iff _ _
example : tests check_9243aba48f93_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十九条（节选）　住房城乡建设主管部门负责组织编制地下管线安全应急处置综合预案。
直接负责事项
-/
def check_9243aba48f93_39 : Rule := ⟨.direct, "住房城乡建设主管部门", "组织编制地下管线安全应急处置综合预案"⟩
theorem rule_9243aba48f93_39 (x : Record) :
    assess check_9243aba48f93_39 x = .missing ↔
      x.inScope check_9243aba48f93_39.office check_9243aba48f93_39.matter = .yes ∧
      allocation check_9243aba48f93_39 x = .yes ∧ x.performed check_9243aba48f93_39.office check_9243aba48f93_39.matter = .no :=
  missing_iff _ _
example : tests check_9243aba48f93_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第五条（节选）　市、县（区）人民政府市容环境卫生行政主管部门负责本行政区域内的城市市容环境卫生管理工作。
直接负责事项
-/
def check_2e08932e9c88_5 : Rule := ⟨.direct, "市、县（区）人民政府市容环境卫生行政主管部门", "本行政区域内的城市市容环境卫生管理工作"⟩
theorem rule_2e08932e9c88_5 (x : Record) :
    assess check_2e08932e9c88_5 x = .missing ↔
      x.inScope check_2e08932e9c88_5.office check_2e08932e9c88_5.matter = .yes ∧
      allocation check_2e08932e9c88_5 x = .yes ∧ x.performed check_2e08932e9c88_5.office check_2e08932e9c88_5.matter = .no :=
  missing_iff _ _
example : tests check_2e08932e9c88_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四条（节选）　设区的市、县（市、区）市政公用设施主管部门负责本行政区域内城市市政公用设施的管理和监督工作。
直接负责事项
-/
def check_791e915abcf8_4 : Rule := ⟨.direct, "设区的市、县（市、区）市政公用设施主管部门", "本行政区域内城市市政公用设施的管理和监督工作"⟩
theorem rule_791e915abcf8_4 (x : Record) :
    assess check_791e915abcf8_4 x = .missing ↔
      x.inScope check_791e915abcf8_4.office check_791e915abcf8_4.matter = .yes ∧
      allocation check_791e915abcf8_4 x = .yes ∧ x.performed check_791e915abcf8_4.office check_791e915abcf8_4.matter = .no :=
  missing_iff _ _
example : tests check_791e915abcf8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第六条（节选）　土地管理部门负责土地使用权的出让和土地使用权转让、抵押、出租的权属管理和监督检查。
直接负责事项
-/
def check_08a127f5685d_6 : Rule := ⟨.direct, "土地管理部门", "土地使用权的出让和土地使用权转让、抵押、出租的权属管理和监督检查"⟩
theorem rule_08a127f5685d_6 (x : Record) :
    assess check_08a127f5685d_6 x = .missing ↔
      x.inScope check_08a127f5685d_6.office check_08a127f5685d_6.matter = .yes ∧
      allocation check_08a127f5685d_6 x = .yes ∧ x.performed check_08a127f5685d_6.office check_08a127f5685d_6.matter = .no :=
  missing_iff _ _
example : tests check_08a127f5685d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第五条（节选）　省城市管理综合执法主管部门负责全省城市管理综合执法的业务指导、组织协调、监督检查、考核评价工作。
直接负责事项
-/
def check_472d861e4bd9_5 : Rule := ⟨.direct, "省城市管理综合执法主管部门", "全省城市管理综合执法的业务指导、组织协调、监督检查、考核评价工作"⟩
theorem rule_472d861e4bd9_5 (x : Record) :
    assess check_472d861e4bd9_5 x = .missing ↔
      x.inScope check_472d861e4bd9_5.office check_472d861e4bd9_5.matter = .yes ∧
      allocation check_472d861e4bd9_5 x = .yes ∧ x.performed check_472d861e4bd9_5.office check_472d861e4bd9_5.matter = .no :=
  missing_iff _ _
example : tests check_472d861e4bd9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门负责全省城镇绿化工作。
直接负责事项
-/
def check_71781dd3b785_4 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省城镇绿化工作"⟩
theorem rule_71781dd3b785_4 (x : Record) :
    assess check_71781dd3b785_4 x = .missing ↔
      x.inScope check_71781dd3b785_4.office check_71781dd3b785_4.matter = .yes ∧
      allocation check_71781dd3b785_4 x = .yes ∧ x.performed check_71781dd3b785_4.office check_71781dd3b785_4.matter = .no :=
  missing_iff _ _
example : tests check_71781dd3b785_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府大数据主管部门负责组织协调本行政区域政务数据目录工作。
直接负责事项
-/
def check_81c10b79a073_22 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府大数据主管部门", "组织协调本行政区域政务数据目录工作"⟩
theorem rule_81c10b79a073_22 (x : Record) :
    assess check_81c10b79a073_22 x = .missing ↔
      x.inScope check_81c10b79a073_22.office check_81c10b79a073_22.matter = .yes ∧
      allocation check_81c10b79a073_22 x = .yes ∧ x.performed check_81c10b79a073_22.office check_81c10b79a073_22.matter = .no :=
  missing_iff _ _
example : tests check_81c10b79a073_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第五条（节选）　县级以上林业行政主管部门负责本行政区域内天然林保护修复工作。
直接负责事项
-/
def check_06f6b2a2872b_5 : Rule := ⟨.direct, "县级以上林业行政主管部门", "本行政区域内天然林保护修复工作"⟩
theorem rule_06f6b2a2872b_5 (x : Record) :
    assess check_06f6b2a2872b_5 x = .missing ↔
      x.inScope check_06f6b2a2872b_5.office check_06f6b2a2872b_5.matter = .yes ∧
      allocation check_06f6b2a2872b_5 x = .yes ∧ x.performed check_06f6b2a2872b_5.office check_06f6b2a2872b_5.matter = .no :=
  missing_iff _ _
example : tests check_06f6b2a2872b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第七条（节选）　省、设区的市、县（市、区）人民政府宗教事务行政管理部门负责本行政区域内的宗教事务管理工作。
直接负责事项
-/
def check_c35710361adb_7 : Rule := ⟨.direct, "省、设区的市、县（市、区）人民政府宗教事务行政管理部门", "本行政区域内的宗教事务管理工作"⟩
theorem rule_c35710361adb_7 (x : Record) :
    assess check_c35710361adb_7 x = .missing ↔
      x.inScope check_c35710361adb_7.office check_c35710361adb_7.matter = .yes ∧
      allocation check_c35710361adb_7 x = .yes ∧ x.performed check_c35710361adb_7.office check_c35710361adb_7.matter = .no :=
  missing_iff _ _
example : tests check_c35710361adb_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第十条（节选）　县级以上发展改革、财政、税务等有关部门应当按照各自职责，向社会公布并落实国家和本省促进中小企业发展的行政事业性收费减免和税收优惠政策。
职责分工事项
-/
def check_4bdb5d66fb2b_10 : Rule := ⟨.allocated, "县级以上发展改革、财政、税务等有关部门", "向社会公布并落实国家和本省促进中小企业发展的行政事业性收费减免和税收优惠政策"⟩
theorem rule_4bdb5d66fb2b_10 (x : Record) :
    assess check_4bdb5d66fb2b_10 x = .missing ↔
      x.inScope check_4bdb5d66fb2b_10.office check_4bdb5d66fb2b_10.matter = .yes ∧
      allocation check_4bdb5d66fb2b_10 x = .yes ∧ x.performed check_4bdb5d66fb2b_10.office check_4bdb5d66fb2b_10.matter = .no :=
  missing_iff _ _
example : tests check_4bdb5d66fb2b_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第三条（节选）　县级以上人民政府自然资源行政主管部门负责土地承包经营权登记颁证工作。
直接负责事项
-/
def check_f9e96bf302b1_3 : Rule := ⟨.direct, "县级以上人民政府自然资源行政主管部门", "土地承包经营权登记颁证工作"⟩
theorem rule_f9e96bf302b1_3 (x : Record) :
    assess check_f9e96bf302b1_3 x = .missing ↔
      x.inScope check_f9e96bf302b1_3.office check_f9e96bf302b1_3.matter = .yes ∧
      allocation check_f9e96bf302b1_3 x = .yes ∧ x.performed check_f9e96bf302b1_3.office check_f9e96bf302b1_3.matter = .no :=
  missing_iff _ _
example : tests check_f9e96bf302b1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四条（节选）　县级以上人民政府自然资源行政主管部门负责本行政区域内土地的管理和监督工作。
直接负责事项
-/
def check_1882bff3fd14_4 : Rule := ⟨.direct, "县级以上人民政府自然资源行政主管部门", "本行政区域内土地的管理和监督工作"⟩
theorem rule_1882bff3fd14_4 (x : Record) :
    assess check_1882bff3fd14_4 x = .missing ↔
      x.inScope check_1882bff3fd14_4.office check_1882bff3fd14_4.matter = .yes ∧
      allocation check_1882bff3fd14_4 x = .yes ∧ x.performed check_1882bff3fd14_4.office check_1882bff3fd14_4.matter = .no :=
  missing_iff _ _
example : tests check_1882bff3fd14_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三十六条（节选）　县级以上卫生健康、民政等部门应当按照各自职责提供结婚登记前的免费医学检查或者健康体检服务。
职责分工事项
-/
def check_14f4b20b85f3_36 : Rule := ⟨.allocated, "县级以上卫生健康、民政等部门", "提供结婚登记前的免费医学检查或者健康体检服务"⟩
theorem rule_14f4b20b85f3_36 (x : Record) :
    assess check_14f4b20b85f3_36 x = .missing ↔
      x.inScope check_14f4b20b85f3_36.office check_14f4b20b85f3_36.matter = .yes ∧
      allocation check_14f4b20b85f3_36 x = .yes ∧ x.performed check_14f4b20b85f3_36.office check_14f4b20b85f3_36.matter = .no :=
  missing_iff _ _
example : tests check_14f4b20b85f3_36 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十条（节选）　教育、民政、卫生健康、市场监督管理等部门应当在各自职责范围内，依法对家庭教育服务机构及从业人员进行指导和监督。
职责分工事项
-/
def check_46d9e6c60d7d_20 : Rule := ⟨.allocated, "教育、民政、卫生健康、市场监督管理等部门", "依法对家庭教育服务机构及从业人员进行指导和监督"⟩
theorem rule_46d9e6c60d7d_20 (x : Record) :
    assess check_46d9e6c60d7d_20 x = .missing ↔
      x.inScope check_46d9e6c60d7d_20.office check_46d9e6c60d7d_20.matter = .yes ∧
      allocation check_46d9e6c60d7d_20 x = .yes ∧ x.performed check_46d9e6c60d7d_20.office check_46d9e6c60d7d_20.matter = .no :=
  missing_iff _ _
example : tests check_46d9e6c60d7d_20 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五条（节选）　设区的市、县（市、区）人民政府发展改革行政部门负责本行政区域内招标投标活动的指导协调工作。
直接负责事项
-/
def check_cea0dbc5abea_5 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府发展改革行政部门", "本行政区域内招标投标活动的指导协调工作"⟩
theorem rule_cea0dbc5abea_5 (x : Record) :
    assess check_cea0dbc5abea_5 x = .missing ↔
      x.inScope check_cea0dbc5abea_5.office check_cea0dbc5abea_5.matter = .yes ∧
      allocation check_cea0dbc5abea_5 x = .yes ∧ x.performed check_cea0dbc5abea_5.office check_cea0dbc5abea_5.matter = .no :=
  missing_iff _ _
example : tests check_cea0dbc5abea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六十条（节选）　铁路、民航、邮政等行业主管部门负责监督本行业和产业项目招标投标活动。
直接负责事项
-/
def check_cea0dbc5abea_60 : Rule := ⟨.direct, "铁路、民航、邮政等行业主管部门", "监督本行业和产业项目招标投标活动"⟩
theorem rule_cea0dbc5abea_60 (x : Record) :
    assess check_cea0dbc5abea_60 x = .missing ↔
      x.inScope check_cea0dbc5abea_60.office check_cea0dbc5abea_60.matter = .yes ∧
      allocation check_cea0dbc5abea_60 x = .yes ∧ x.performed check_cea0dbc5abea_60.office check_cea0dbc5abea_60.matter = .no :=
  missing_iff _ _
example : tests check_cea0dbc5abea_60 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第十条（节选）　村民委员会负责拟订的村民自治章程、村规民约提交村民会议讨论和通过后,报乡镇人民政府备案。
直接负责事项
-/
def check_30bb1f1dd100_10 : Rule := ⟨.direct, "村民委员会", "拟订的村民自治章程、村规民约提交村民会议讨论和通过后,报乡镇人民政府备案"⟩
theorem rule_30bb1f1dd100_10 (x : Record) :
    assess check_30bb1f1dd100_10 x = .missing ↔
      x.inScope check_30bb1f1dd100_10.office check_30bb1f1dd100_10.matter = .yes ∧
      allocation check_30bb1f1dd100_10 x = .yes ∧ x.performed check_30bb1f1dd100_10.office check_30bb1f1dd100_10.matter = .no :=
  missing_iff _ _
example : tests check_30bb1f1dd100_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十九条（节选）　村民监督委员会负责监督村民民主理财、村务公开和其他村务事项的决策、管理等制度的落实。
直接负责事项
-/
def check_30bb1f1dd100_29 : Rule := ⟨.direct, "村民监督委员会", "监督村民民主理财、村务公开和其他村务事项的决策、管理等制度的落实"⟩
theorem rule_30bb1f1dd100_29 (x : Record) :
    assess check_30bb1f1dd100_29 x = .missing ↔
      x.inScope check_30bb1f1dd100_29.office check_30bb1f1dd100_29.matter = .yes ∧
      allocation check_30bb1f1dd100_29 x = .yes ∧ x.performed check_30bb1f1dd100_29.office check_30bb1f1dd100_29.matter = .no :=
  missing_iff _ _
example : tests check_30bb1f1dd100_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十三条（节选）　县级人民政府及其民政部门和乡镇人民政府负责对村民委员会成员进行培训。
直接负责事项
-/
def check_30bb1f1dd100_43 : Rule := ⟨.direct, "县级人民政府及其民政部门和乡镇人民政府", "对村民委员会成员进行培训"⟩
theorem rule_30bb1f1dd100_43 (x : Record) :
    assess check_30bb1f1dd100_43 x = .missing ↔
      x.inScope check_30bb1f1dd100_43.office check_30bb1f1dd100_43.matter = .yes ∧
      allocation check_30bb1f1dd100_43 x = .yes ∧ x.performed check_30bb1f1dd100_43.office check_30bb1f1dd100_43.matter = .no :=
  missing_iff _ _
example : tests check_30bb1f1dd100_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第五条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的母婴保健工作。
直接负责事项
-/
def check_9bcc500c60e1_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的母婴保健工作"⟩
theorem rule_9bcc500c60e1_5 (x : Record) :
    assess check_9bcc500c60e1_5 x = .missing ↔
      x.inScope check_9bcc500c60e1_5.office check_9bcc500c60e1_5.matter = .yes ∧
      allocation check_9bcc500c60e1_5 x = .yes ∧ x.performed check_9bcc500c60e1_5.office check_9bcc500c60e1_5.matter = .no :=
  missing_iff _ _
example : tests check_9bcc500c60e1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十四条（节选）　有产科的母婴保健服务机构负责新生儿疾病筛查的取样和送检工作。
直接负责事项
-/
def check_9bcc500c60e1_24 : Rule := ⟨.direct, "有产科的母婴保健服务机构", "新生儿疾病筛查的取样和送检工作"⟩
theorem rule_9bcc500c60e1_24 (x : Record) :
    assess check_9bcc500c60e1_24 x = .missing ↔
      x.inScope check_9bcc500c60e1_24.office check_9bcc500c60e1_24.matter = .yes ∧
      allocation check_9bcc500c60e1_24 x = .yes ∧ x.performed check_9bcc500c60e1_24.office check_9bcc500c60e1_24.matter = .no :=
  missing_iff _ _
example : tests check_9bcc500c60e1_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第六条（节选）　省发展改革部门负责统筹、协调、指导全省促进民营经济发展工作。
直接负责事项
-/
def check_5824505e4a11_6 : Rule := ⟨.direct, "省发展改革部门", "统筹、协调、指导全省促进民营经济发展工作"⟩
theorem rule_5824505e4a11_6 (x : Record) :
    assess check_5824505e4a11_6 x = .missing ↔
      x.inScope check_5824505e4a11_6.office check_5824505e4a11_6.matter = .yes ∧
      allocation check_5824505e4a11_6 x = .yes ∧ x.performed check_5824505e4a11_6.office check_5824505e4a11_6.matter = .no :=
  missing_iff _ _
example : tests check_5824505e4a11_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十六条（节选）　省发展和改革行政主管部门和省水行政主管部门负责全省水资源的宏观调配。
直接负责事项
-/
def check_c8ac1cd755d4_26 : Rule := ⟨.direct, "省发展和改革行政主管部门和省水行政主管部门", "全省水资源的宏观调配"⟩
theorem rule_c8ac1cd755d4_26 (x : Record) :
    assess check_c8ac1cd755d4_26 x = .missing ↔
      x.inScope check_c8ac1cd755d4_26.office check_c8ac1cd755d4_26.matter = .yes ∧
      allocation check_c8ac1cd755d4_26 x = .yes ∧ x.performed check_c8ac1cd755d4_26.office check_c8ac1cd755d4_26.matter = .no :=
  missing_iff _ _
example : tests check_c8ac1cd755d4_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十七条（节选）　县级以上渔业行政主管部门负责水产品养殖环节质量监督工作。
直接负责事项
-/
def check_94e5dbdee1f6_17 : Rule := ⟨.direct, "县级以上渔业行政主管部门", "水产品养殖环节质量监督工作"⟩
theorem rule_94e5dbdee1f6_17 (x : Record) :
    assess check_94e5dbdee1f6_17 x = .missing ↔
      x.inScope check_94e5dbdee1f6_17.office check_94e5dbdee1f6_17.matter = .yes ∧
      allocation check_94e5dbdee1f6_17 x = .yes ∧ x.performed check_94e5dbdee1f6_17.office check_94e5dbdee1f6_17.matter = .no :=
  missing_iff _ _
example : tests check_94e5dbdee1f6_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第六条（节选）　县级以上财政、价格、教育、公安、劳动和社会保障、文化、建设等有关行政部门应当按照各自的职责共同做好献血工作。
职责分工事项
-/
def check_ab29e1352fde_6 : Rule := ⟨.allocated, "县级以上财政、价格、教育、公安、劳动和社会保障、文化、建设等有关行政部门", "共同做好献血工作"⟩
theorem rule_ab29e1352fde_6 (x : Record) :
    assess check_ab29e1352fde_6 x = .missing ↔
      x.inScope check_ab29e1352fde_6.office check_ab29e1352fde_6.matter = .yes ∧
      allocation check_ab29e1352fde_6 x = .yes ∧ x.performed check_ab29e1352fde_6.office check_ab29e1352fde_6.matter = .no :=
  missing_iff _ _
example : tests check_ab29e1352fde_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三条（节选）　县级以上人民政府发展和改革、财政、科技、公安、市场监督管理等有关部门按照各自职责，协同做好种子监督管理和服务工作。
职责分工事项
-/
def check_ca61f025824a_3 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、科技、公安、市场监督管理等有关部门", "协同做好种子监督管理和服务工作"⟩
theorem rule_ca61f025824a_3 (x : Record) :
    assess check_ca61f025824a_3 x = .missing ↔
      x.inScope check_ca61f025824a_3.office check_ca61f025824a_3.matter = .yes ∧
      allocation check_ca61f025824a_3 x = .yes ∧ x.performed check_ca61f025824a_3.office check_ca61f025824a_3.matter = .no :=
  missing_iff _ _
example : tests check_ca61f025824a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第七条（节选）　县级以上教育行政部门负责本行政区域内职业教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_732fcf0854bd_7 : Rule := ⟨.direct, "县级以上教育行政部门", "本行政区域内职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_732fcf0854bd_7 (x : Record) :
    assess check_732fcf0854bd_7 x = .missing ↔
      x.inScope check_732fcf0854bd_7.office check_732fcf0854bd_7.matter = .yes ∧
      allocation check_732fcf0854bd_7 x = .yes ∧ x.performed check_732fcf0854bd_7.office check_732fcf0854bd_7.matter = .no :=
  missing_iff _ _
example : tests check_732fcf0854bd_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第七条（节选）　省人民政府草原行政主管部门负责全省草原监督管理工作。
直接负责事项
-/
def check_f7d01ea47b07_7 : Rule := ⟨.direct, "省人民政府草原行政主管部门", "全省草原监督管理工作"⟩
theorem rule_f7d01ea47b07_7 (x : Record) :
    assess check_f7d01ea47b07_7 x = .missing ↔
      x.inScope check_f7d01ea47b07_7.office check_f7d01ea47b07_7.matter = .yes ∧
      allocation check_f7d01ea47b07_7 x = .yes ∧ x.performed check_f7d01ea47b07_7.office check_f7d01ea47b07_7.matter = .no :=
  missing_iff _ _
example : tests check_f7d01ea47b07_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_d4eb0b0ee6bd_4 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_d4eb0b0ee6bd_4 (x : Record) :
    assess check_d4eb0b0ee6bd_4 x = .missing ↔
      x.inScope check_d4eb0b0ee6bd_4.office check_d4eb0b0ee6bd_4.matter = .yes ∧
      allocation check_d4eb0b0ee6bd_4 x = .yes ∧ x.performed check_d4eb0b0ee6bd_4.office check_d4eb0b0ee6bd_4.matter = .no :=
  missing_iff _ _
example : tests check_d4eb0b0ee6bd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第五条（节选）　县级以上人民政府林业行政主管部门负责管理、指导、监督检查本行政区域内的封山禁牧工作。
直接负责事项
-/
def check_75cde207c4a6_5 : Rule := ⟨.direct, "县级以上人民政府林业行政主管部门", "管理、指导、监督检查本行政区域内的封山禁牧工作"⟩
theorem rule_75cde207c4a6_5 (x : Record) :
    assess check_75cde207c4a6_5 x = .missing ↔
      x.inScope check_75cde207c4a6_5.office check_75cde207c4a6_5.matter = .yes ∧
      allocation check_75cde207c4a6_5 x = .yes ∧ x.performed check_75cde207c4a6_5.office check_75cde207c4a6_5.matter = .no :=
  missing_iff _ _
example : tests check_75cde207c4a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第三十一条（节选）　县级以上人力资源和社会保障行政部门负责就业登记、失业登记及其统计工作。
直接负责事项
-/
def check_561be661a124_31 : Rule := ⟨.direct, "县级以上人力资源和社会保障行政部门", "就业登记、失业登记及其统计工作"⟩
theorem rule_561be661a124_31 (x : Record) :
    assess check_561be661a124_31 x = .missing ↔
      x.inScope check_561be661a124_31.office check_561be661a124_31.matter = .yes ∧
      allocation check_561be661a124_31 x = .yes ∧ x.performed check_561be661a124_31.office check_561be661a124_31.matter = .no :=
  missing_iff _ _
example : tests check_561be661a124_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第五条（节选）　延安市、县（市、区）人民政府负责本行政区域内革命旧址的保护、管理和利用工作。
直接负责事项
-/
def check_d3a5f625d69f_5 : Rule := ⟨.direct, "延安市、县（市、区）人民政府", "本行政区域内革命旧址的保护、管理和利用工作"⟩
theorem rule_d3a5f625d69f_5 (x : Record) :
    assess check_d3a5f625d69f_5 x = .missing ↔
      x.inScope check_d3a5f625d69f_5.office check_d3a5f625d69f_5.matter = .yes ∧
      allocation check_d3a5f625d69f_5 x = .yes ∧ x.performed check_d3a5f625d69f_5.office check_d3a5f625d69f_5.matter = .no :=
  missing_iff _ _
example : tests check_d3a5f625d69f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第七条（节选）　延安市、县（市、区）人民政府文物行政主管部门负责本行政区域内革命旧址保护、管理和利用的具体工作。
直接负责事项
-/
def check_d3a5f625d69f_7 : Rule := ⟨.direct, "延安市、县（市、区）人民政府文物行政主管部门", "本行政区域内革命旧址保护、管理和利用的具体工作"⟩
theorem rule_d3a5f625d69f_7 (x : Record) :
    assess check_d3a5f625d69f_7 x = .missing ↔
      x.inScope check_d3a5f625d69f_7.office check_d3a5f625d69f_7.matter = .yes ∧
      allocation check_d3a5f625d69f_7 x = .yes ∧ x.performed check_d3a5f625d69f_7.office check_d3a5f625d69f_7.matter = .no :=
  missing_iff _ _
example : tests check_d3a5f625d69f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十六条（节选）　延安市人民政府负责编制延安革命旧址保护利用总体规划并组织实施。
直接负责事项
-/
def check_d3a5f625d69f_16 : Rule := ⟨.direct, "延安市人民政府", "编制延安革命旧址保护利用总体规划并组织实施"⟩
theorem rule_d3a5f625d69f_16 (x : Record) :
    assess check_d3a5f625d69f_16 x = .missing ↔
      x.inScope check_d3a5f625d69f_16.office check_d3a5f625d69f_16.matter = .yes ∧
      allocation check_d3a5f625d69f_16 x = .yes ∧ x.performed check_d3a5f625d69f_16.office check_d3a5f625d69f_16.matter = .no :=
  missing_iff _ _
example : tests check_d3a5f625d69f_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责全省建筑保护的指导监督工作。
直接负责事项
-/
def check_08393770acca_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省建筑保护的指导监督工作"⟩
theorem rule_08393770acca_5 (x : Record) :
    assess check_08393770acca_5 x = .missing ↔
      x.inScope check_08393770acca_5.office check_08393770acca_5.matter = .yes ∧
      allocation check_08393770acca_5 x = .yes ∧ x.performed check_08393770acca_5.office check_08393770acca_5.matter = .no :=
  missing_iff _ _
example : tests check_08393770acca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第七条（节选）　省住房和城乡建设主管部门负责全省建筑市场的监督管理工作。
直接负责事项
-/
def check_7e62a9b07b49_7 : Rule := ⟨.direct, "省住房和城乡建设主管部门", "全省建筑市场的监督管理工作"⟩
theorem rule_7e62a9b07b49_7 (x : Record) :
    assess check_7e62a9b07b49_7 x = .missing ↔
      x.inScope check_7e62a9b07b49_7.office check_7e62a9b07b49_7.matter = .yes ∧
      allocation check_7e62a9b07b49_7 x = .yes ∧ x.performed check_7e62a9b07b49_7.office check_7e62a9b07b49_7.matter = .no :=
  missing_iff _ _
example : tests check_7e62a9b07b49_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五条（节选）　设区的市、县（市、区）人民政府司法行政部门按照各自职责依法做好对律师、律师事务所和律师协会的监督、指导和管理工作。
职责分工事项
-/
def check_90dd1051502b_5 : Rule := ⟨.allocated, "设区的市、县（市、区）人民政府司法行政部门", "依法做好对律师、律师事务所和律师协会的监督、指导和管理工作"⟩
theorem rule_90dd1051502b_5 (x : Record) :
    assess check_90dd1051502b_5 x = .missing ↔
      x.inScope check_90dd1051502b_5.office check_90dd1051502b_5.matter = .yes ∧
      allocation check_90dd1051502b_5 x = .yes ∧ x.performed check_90dd1051502b_5.office check_90dd1051502b_5.matter = .no :=
  missing_iff _ _
example : tests check_90dd1051502b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第六条（节选）　县级以上辐射环境监测机构负责对辖区内辐射环境质量状况实施监测。
直接负责事项
-/
def check_66410aa3f088_6 : Rule := ⟨.direct, "县级以上辐射环境监测机构", "对辖区内辐射环境质量状况实施监测"⟩
theorem rule_66410aa3f088_6 (x : Record) :
    assess check_66410aa3f088_6 x = .missing ↔
      x.inScope check_66410aa3f088_6.office check_66410aa3f088_6.matter = .yes ∧
      allocation check_66410aa3f088_6 x = .yes ∧ x.performed check_66410aa3f088_6.office check_66410aa3f088_6.matter = .no :=
  missing_iff _ _
example : tests check_66410aa3f088_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十二条（节选）　省无线电主管部门或者其派出机构负责本省行政区域内的无线电发射设备销售备案的实施及监督管理。
直接负责事项
-/
def check_7b73e7fdc556_22 : Rule := ⟨.direct, "省无线电主管部门或者其派出机构", "本省行政区域内的无线电发射设备销售备案的实施及监督管理"⟩
theorem rule_7b73e7fdc556_22 (x : Record) :
    assess check_7b73e7fdc556_22 x = .missing ↔
      x.inScope check_7b73e7fdc556_22.office check_7b73e7fdc556_22.matter = .yes ∧
      allocation check_7b73e7fdc556_22 x = .yes ∧ x.performed check_7b73e7fdc556_22.office check_7b73e7fdc556_22.matter = .no :=
  missing_iff _ _
example : tests check_7b73e7fdc556_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第五条（节选）　县级以上发展改革、财政、自然资源、住房城乡建设、应急管理等部门应当根据各自职责，依法做好机关运行保障相关工作。
职责分工事项
-/
def check_c400b3f14503_5 : Rule := ⟨.allocated, "县级以上发展改革、财政、自然资源、住房城乡建设、应急管理等部门", "依法做好机关运行保障相关工作"⟩
theorem rule_c400b3f14503_5 (x : Record) :
    assess check_c400b3f14503_5 x = .missing ↔
      x.inScope check_c400b3f14503_5.office check_c400b3f14503_5.matter = .yes ∧
      allocation check_c400b3f14503_5 x = .yes ∧ x.performed check_c400b3f14503_5.office check_c400b3f14503_5.matter = .no :=
  missing_iff _ _
example : tests check_c400b3f14503_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第九条（节选）　县级以上财政部门负责对机关资产实行综合管理、预算保障和监督检查。
直接负责事项
-/
def check_c400b3f14503_9 : Rule := ⟨.direct, "县级以上财政部门", "对机关资产实行综合管理、预算保障和监督检查"⟩
theorem rule_c400b3f14503_9 (x : Record) :
    assess check_c400b3f14503_9 x = .missing ↔
      x.inScope check_c400b3f14503_9.office check_c400b3f14503_9.matter = .yes ∧
      allocation check_c400b3f14503_9 x = .yes ∧ x.performed check_c400b3f14503_9.office check_c400b3f14503_9.matter = .no :=
  missing_iff _ _
example : tests check_c400b3f14503_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第六条（节选）　县级以上人民政府果业行政主管部门负责本行政区域内的果品生产、加工、贮藏、流通与出口的综合协调和监督管理工作。
直接负责事项
-/
def check_b0d0a0fc89a5_6 : Rule := ⟨.direct, "县级以上人民政府果业行政主管部门", "本行政区域内的果品生产、加工、贮藏、流通与出口的综合协调和监督管理工作"⟩
theorem rule_b0d0a0fc89a5_6 (x : Record) :
    assess check_b0d0a0fc89a5_6 x = .missing ↔
      x.inScope check_b0d0a0fc89a5_6.office check_b0d0a0fc89a5_6.matter = .yes ∧
      allocation check_b0d0a0fc89a5_6 x = .yes ∧ x.performed check_b0d0a0fc89a5_6.office check_b0d0a0fc89a5_6.matter = .no :=
  missing_iff _ _
example : tests check_b0d0a0fc89a5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第六条（节选）　设区的市和县级人民政府林业主管部门负责本行政区域内森林公园的监督管理工作。
直接负责事项
-/
def check_47c4715ba7f8_6 : Rule := ⟨.direct, "设区的市和县级人民政府林业主管部门", "本行政区域内森林公园的监督管理工作"⟩
theorem rule_47c4715ba7f8_6 (x : Record) :
    assess check_47c4715ba7f8_6 x = .missing ↔
      x.inScope check_47c4715ba7f8_6.office check_47c4715ba7f8_6.matter = .yes ∧
      allocation check_47c4715ba7f8_6 x = .yes ∧ x.performed check_47c4715ba7f8_6.office check_47c4715ba7f8_6.matter = .no :=
  missing_iff _ _
example : tests check_47c4715ba7f8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第六条（节选）　县级以上发展改革、财政、自然资源、生态环境、农业农村、水利、应急管理、公安等有关部门按照各自职责，共同做好林业有关工作。
职责分工事项
-/
def check_d5a3e04a9e1a_6 : Rule := ⟨.allocated, "县级以上发展改革、财政、自然资源、生态环境、农业农村、水利、应急管理、公安等有关部门", "共同做好林业有关工作"⟩
theorem rule_d5a3e04a9e1a_6 (x : Record) :
    assess check_d5a3e04a9e1a_6 x = .missing ↔
      x.inScope check_d5a3e04a9e1a_6.office check_d5a3e04a9e1a_6.matter = .yes ∧
      allocation check_d5a3e04a9e1a_6 x = .yes ∧ x.performed check_d5a3e04a9e1a_6.office check_d5a3e04a9e1a_6.matter = .no :=
  missing_iff _ _
example : tests check_d5a3e04a9e1a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十五条（节选）　森林公园的经营管理机构负责对公园内的森林、林木、林地、野生动植物、景点景物和设施统一经营和管理。
直接负责事项
-/
def check_d5a3e04a9e1a_35 : Rule := ⟨.direct, "森林公园的经营管理机构", "对公园内的森林、林木、林地、野生动植物、景点景物和设施统一经营和管理"⟩
theorem rule_d5a3e04a9e1a_35 (x : Record) :
    assess check_d5a3e04a9e1a_35 x = .missing ↔
      x.inScope check_d5a3e04a9e1a_35.office check_d5a3e04a9e1a_35.matter = .yes ∧
      allocation check_d5a3e04a9e1a_35 x = .yes ∧ x.performed check_d5a3e04a9e1a_35.office check_d5a3e04a9e1a_35.matter = .no :=
  missing_iff _ _
example : tests check_d5a3e04a9e1a_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责本省民用建筑节能与绿色发展的管理和监督工作。
直接负责事项
-/
def check_60dc079f50f2_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "本省民用建筑节能与绿色发展的管理和监督工作"⟩
theorem rule_60dc079f50f2_5 (x : Record) :
    assess check_60dc079f50f2_5 x = .missing ↔
      x.inScope check_60dc079f50f2_5.office check_60dc079f50f2_5.matter = .yes ∧
      allocation check_60dc079f50f2_5 x = .yes ∧ x.performed check_60dc079f50f2_5.office check_60dc079f50f2_5.matter = .no :=
  missing_iff _ _
example : tests check_60dc079f50f2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第五条（节选）　县级以上气象主管机构负责本行政区域内气候资源保护和利用的服务、指导和监督管理工作。
直接负责事项
-/
def check_d97334135891_5 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内气候资源保护和利用的服务、指导和监督管理工作"⟩
theorem rule_d97334135891_5 (x : Record) :
    assess check_d97334135891_5 x = .missing ↔
      x.inScope check_d97334135891_5.office check_d97334135891_5.matter = .yes ∧
      allocation check_d97334135891_5 x = .yes ∧ x.performed check_d97334135891_5.office check_d97334135891_5.matter = .no :=
  missing_iff _ _
example : tests check_d97334135891_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第四条（节选）　县级以上人民政府的有关部门和乡（镇）人民政府应当在各自的职责范围内，做好与气象事业有关的工作。
职责分工事项
-/
def check_b8f78d49542e_4 : Rule := ⟨.allocated, "县级以上人民政府的有关部门和乡（镇）人民政府", "做好与气象事业有关的工作"⟩
theorem rule_b8f78d49542e_4 (x : Record) :
    assess check_b8f78d49542e_4 x = .missing ↔
      x.inScope check_b8f78d49542e_4.office check_b8f78d49542e_4.matter = .yes ∧
      allocation check_b8f78d49542e_4 x = .yes ∧ x.performed check_b8f78d49542e_4.office check_b8f78d49542e_4.matter = .no :=
  missing_iff _ _
example : tests check_b8f78d49542e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第五条（节选）　县级以上人民政府发展改革、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、林业等部门按照各自职责，做好有关的水土流失预防和治理工作。
职责分工事项
-/
def check_882d21ad74e2_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、林业等部门", "做好有关的水土流失预防和治理工作"⟩
theorem rule_882d21ad74e2_5 (x : Record) :
    assess check_882d21ad74e2_5 x = .missing ↔
      x.inScope check_882d21ad74e2_5.office check_882d21ad74e2_5.matter = .yes ∧
      allocation check_882d21ad74e2_5 x = .yes ∧ x.performed check_882d21ad74e2_5.office check_882d21ad74e2_5.matter = .no :=
  missing_iff _ _
example : tests check_882d21ad74e2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十一条（节选）　省水行政主管部门负责组织本省水土流失调查。
直接负责事项
-/
def check_882d21ad74e2_11 : Rule := ⟨.direct, "省水行政主管部门", "组织本省水土流失调查"⟩
theorem rule_882d21ad74e2_11 (x : Record) :
    assess check_882d21ad74e2_11 x = .missing ↔
      x.inScope check_882d21ad74e2_11.office check_882d21ad74e2_11.matter = .yes ∧
      allocation check_882d21ad74e2_11 x = .yes ∧ x.performed check_882d21ad74e2_11.office check_882d21ad74e2_11.matter = .no :=
  missing_iff _ _
example : tests check_882d21ad74e2_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十四条（节选）　县级以上水行政主管部门所属的水土保持监督管理机构负责本行政区域内水土保持监督管理和行政执法工作。
直接负责事项
-/
def check_882d21ad74e2_44 : Rule := ⟨.direct, "县级以上水行政主管部门所属的水土保持监督管理机构", "本行政区域内水土保持监督管理和行政执法工作"⟩
theorem rule_882d21ad74e2_44 (x : Record) :
    assess check_882d21ad74e2_44 x = .missing ↔
      x.inScope check_882d21ad74e2_44.office check_882d21ad74e2_44.matter = .yes ∧
      allocation check_882d21ad74e2_44 x = .yes ∧ x.performed check_882d21ad74e2_44.office check_882d21ad74e2_44.matter = .no :=
  missing_iff _ _
example : tests check_882d21ad74e2_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第五条（节选）　省、设区的市、县（市、区）水行政主管部门负责本行政区域水工程的管理和保护工作。
直接负责事项
-/
def check_7b5cea3799a4_5 : Rule := ⟨.direct, "省、设区的市、县（市、区）水行政主管部门", "本行政区域水工程的管理和保护工作"⟩
theorem rule_7b5cea3799a4_5 (x : Record) :
    assess check_7b5cea3799a4_5 x = .missing ↔
      x.inScope check_7b5cea3799a4_5.office check_7b5cea3799a4_5.matter = .yes ∧
      allocation check_7b5cea3799a4_5 x = .yes ∧ x.performed check_7b5cea3799a4_5.office check_7b5cea3799a4_5.matter = .no :=
  missing_iff _ _
example : tests check_7b5cea3799a4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内水路交通的管理工作。
直接负责事项
-/
def check_6a6d80b280cc_5 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内水路交通的管理工作"⟩
theorem rule_6a6d80b280cc_5 (x : Record) :
    assess check_6a6d80b280cc_5 x = .missing ↔
      x.inScope check_6a6d80b280cc_5.office check_6a6d80b280cc_5.matter = .yes ∧
      allocation check_6a6d80b280cc_5 x = .yes ∧ x.performed check_6a6d80b280cc_5.office check_6a6d80b280cc_5.matter = .no :=
  missing_iff _ _
example : tests check_6a6d80b280cc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第六条（节选）　县级以上人民政府有关行政主管部门按照各自职责，做好水路交通相关的管理工作。
职责分工事项
-/
def check_6a6d80b280cc_6 : Rule := ⟨.allocated, "县级以上人民政府有关行政主管部门", "做好水路交通相关的管理工作"⟩
theorem rule_6a6d80b280cc_6 (x : Record) :
    assess check_6a6d80b280cc_6 x = .missing ↔
      x.inScope check_6a6d80b280cc_6.office check_6a6d80b280cc_6.matter = .yes ∧
      allocation check_6a6d80b280cc_6 x = .yes ∧ x.performed check_6a6d80b280cc_6.office check_6a6d80b280cc_6.matter = .no :=
  missing_iff _ _
example : tests check_6a6d80b280cc_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第四条（节选）　县级以上人民政府水行政主管部门负责本行政区域内河道的保护和监督管理工作。
直接负责事项
-/
def check_5ad3c0fecc48_4 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内河道的保护和监督管理工作"⟩
theorem rule_5ad3c0fecc48_4 (x : Record) :
    assess check_5ad3c0fecc48_4 x = .missing ↔
      x.inScope check_5ad3c0fecc48_4.office check_5ad3c0fecc48_4.matter = .yes ∧
      allocation check_5ad3c0fecc48_4 x = .yes ∧ x.performed check_5ad3c0fecc48_4.office check_5ad3c0fecc48_4.matter = .no :=
  missing_iff _ _
example : tests check_5ad3c0fecc48_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十条（节选）　省司法行政部门负责组织编写法制宣传教育材料。
直接负责事项
-/
def check_c5a4f7aee71e_10 : Rule := ⟨.direct, "省司法行政部门", "组织编写法制宣传教育材料"⟩
theorem rule_c5a4f7aee71e_10 (x : Record) :
    assess check_c5a4f7aee71e_10 x = .missing ↔
      x.inScope check_c5a4f7aee71e_10.office check_c5a4f7aee71e_10.matter = .yes ∧
      allocation check_c5a4f7aee71e_10 x = .yes ∧ x.performed check_c5a4f7aee71e_10.office check_c5a4f7aee71e_10.matter = .no :=
  missing_iff _ _
example : tests check_c5a4f7aee71e_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十七条（节选）　公安、劳动部门应当根据各自的职责，做好对流动人口和待业人员的法制宣传教育工作。
职责分工事项
-/
def check_c5a4f7aee71e_17 : Rule := ⟨.allocated, "公安、劳动部门", "做好对流动人口和待业人员的法制宣传教育工作"⟩
theorem rule_c5a4f7aee71e_17 (x : Record) :
    assess check_c5a4f7aee71e_17 x = .missing ↔
      x.inScope check_c5a4f7aee71e_17.office check_c5a4f7aee71e_17.matter = .yes ∧
      allocation check_c5a4f7aee71e_17 x = .yes ∧ x.performed check_c5a4f7aee71e_17.office check_c5a4f7aee71e_17.matter = .no :=
  missing_iff _ _
example : tests check_c5a4f7aee71e_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第六条（节选）　省测绘地理信息主管部门负责全省测绘成果的统一监督管理工作。
直接负责事项
-/
def check_089c427b2d2f_6 : Rule := ⟨.direct, "省测绘地理信息主管部门", "全省测绘成果的统一监督管理工作"⟩
theorem rule_089c427b2d2f_6 (x : Record) :
    assess check_089c427b2d2f_6 x = .missing ↔
      x.inScope check_089c427b2d2f_6.office check_089c427b2d2f_6.matter = .yes ∧
      allocation check_089c427b2d2f_6 x = .yes ∧ x.performed check_089c427b2d2f_6.office check_089c427b2d2f_6.matter = .no :=
  missing_iff _ _
example : tests check_089c427b2d2f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第九条（节选）　省测绘地理信息主管部门负责全省测绘成果资料的汇交工作。
直接负责事项
-/
def check_089c427b2d2f_9 : Rule := ⟨.direct, "省测绘地理信息主管部门", "全省测绘成果资料的汇交工作"⟩
theorem rule_089c427b2d2f_9 (x : Record) :
    assess check_089c427b2d2f_9 x = .missing ↔
      x.inScope check_089c427b2d2f_9.office check_089c427b2d2f_9.matter = .yes ∧
      allocation check_089c427b2d2f_9 x = .yes ∧ x.performed check_089c427b2d2f_9.office check_089c427b2d2f_9.matter = .no :=
  missing_iff _ _
example : tests check_089c427b2d2f_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案财物价格认定的监督管理工作。
直接负责事项
-/
def check_9667a1721f6c_5 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内涉案财物价格认定的监督管理工作"⟩
theorem rule_9667a1721f6c_5 (x : Record) :
    assess check_9667a1721f6c_5 x = .missing ↔
      x.inScope check_9667a1721f6c_5.office check_9667a1721f6c_5.matter = .yes ∧
      allocation check_9667a1721f6c_5 x = .yes ∧ x.performed check_9667a1721f6c_5.office check_9667a1721f6c_5.matter = .no :=
  missing_iff _ _
example : tests check_9667a1721f6c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五条（节选）　渭河流域设区的市、县（市、区）人民政府负责本行政区域内的渭河流域生态保护和高质量发展工作。
直接负责事项
-/
def check_872bf1468634_5 : Rule := ⟨.direct, "渭河流域设区的市、县（市、区）人民政府", "本行政区域内的渭河流域生态保护和高质量发展工作"⟩
theorem rule_872bf1468634_5 (x : Record) :
    assess check_872bf1468634_5 x = .missing ↔
      x.inScope check_872bf1468634_5.office check_872bf1468634_5.matter = .yes ∧
      allocation check_872bf1468634_5 x = .yes ∧ x.performed check_872bf1468634_5.office check_872bf1468634_5.matter = .no :=
  missing_iff _ _
example : tests check_872bf1468634_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六条（节选）　渭河流域县级以上水行政主管部门负责渭河干流及其支流水资源管理利用、水旱灾害防御、水域岸线管理保护、水生态修复治理等工作；
直接负责事项
-/
def check_872bf1468634_6 : Rule := ⟨.direct, "渭河流域县级以上水行政主管部门", "渭河干流及其支流水资源管理利用、水旱灾害防御、水域岸线管理保护、水生态修复治理等工作"⟩
theorem rule_872bf1468634_6 (x : Record) :
    assess check_872bf1468634_6 x = .missing ↔
      x.inScope check_872bf1468634_6.office check_872bf1468634_6.matter = .yes ∧
      allocation check_872bf1468634_6 x = .yes ∧ x.performed check_872bf1468634_6.office check_872bf1468634_6.matter = .no :=
  missing_iff _ _
example : tests check_872bf1468634_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五十一条（节选）　公安交通管理部门负责渭河堤顶道路交通安全管理；
直接负责事项
-/
def check_872bf1468634_51 : Rule := ⟨.direct, "公安交通管理部门", "渭河堤顶道路交通安全管理"⟩
theorem rule_872bf1468634_51 (x : Record) :
    assess check_872bf1468634_51 x = .missing ↔
      x.inScope check_872bf1468634_51.office check_872bf1468634_51.matter = .yes ∧
      allocation check_872bf1468634_51 x = .yes ∧ x.performed check_872bf1468634_51.office check_872bf1468634_51.matter = .no :=
  missing_iff _ _
example : tests check_872bf1468634_51 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十一条（节选）　省渭河生态区保护机构负责渭河生态区保护治理、监督管理的具体工作。
直接负责事项
-/
def check_872bf1468634_71 : Rule := ⟨.direct, "省渭河生态区保护机构", "渭河生态区保护治理、监督管理的具体工作"⟩
theorem rule_872bf1468634_71 (x : Record) :
    assess check_872bf1468634_71 x = .missing ↔
      x.inScope check_872bf1468634_71.office check_872bf1468634_71.matter = .yes ∧
      allocation check_872bf1468634_71 x = .yes ∧ x.performed check_872bf1468634_71.office check_872bf1468634_71.matter = .no :=
  missing_iff _ _
example : tests check_872bf1468634_71 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第五条（节选）　县级以上林业主管部门负责本行政区域内湿地资源及其开发利用的监督管理、湿地生态保护修复等工作。
直接负责事项
-/
def check_ec8e9484c4d5_5 : Rule := ⟨.direct, "县级以上林业主管部门", "本行政区域内湿地资源及其开发利用的监督管理、湿地生态保护修复等工作"⟩
theorem rule_ec8e9484c4d5_5 (x : Record) :
    assess check_ec8e9484c4d5_5 x = .missing ↔
      x.inScope check_ec8e9484c4d5_5.office check_ec8e9484c4d5_5.matter = .yes ∧
      allocation check_ec8e9484c4d5_5 x = .yes ∧ x.performed check_ec8e9484c4d5_5.office check_ec8e9484c4d5_5.matter = .no :=
  missing_iff _ _
example : tests check_ec8e9484c4d5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第六条（节选）　省人民政府住房城乡建设主管部门负责全省的燃气管理工作。
直接负责事项
-/
def check_5a07a741cbbe_6 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省的燃气管理工作"⟩
theorem rule_5a07a741cbbe_6 (x : Record) :
    assess check_5a07a741cbbe_6 x = .missing ↔
      x.inScope check_5a07a741cbbe_6.office check_5a07a741cbbe_6.matter = .yes ∧
      allocation check_5a07a741cbbe_6 x = .yes ∧ x.performed check_5a07a741cbbe_6.office check_5a07a741cbbe_6.matter = .no :=
  missing_iff _ _
example : tests check_5a07a741cbbe_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第五条（节选）　省人民政府特种设备安全监督管理部门负责全省特种设备的安全监察及高耗能特种设备节能监管工作。
直接负责事项
-/
def check_0d63188a0bfd_5 : Rule := ⟨.direct, "省人民政府特种设备安全监督管理部门", "全省特种设备的安全监察及高耗能特种设备节能监管工作"⟩
theorem rule_0d63188a0bfd_5 (x : Record) :
    assess check_0d63188a0bfd_5 x = .missing ↔
      x.inScope check_0d63188a0bfd_5.office check_0d63188a0bfd_5.matter = .yes ∧
      allocation check_0d63188a0bfd_5 x = .yes ∧ x.performed check_0d63188a0bfd_5.office check_0d63188a0bfd_5.matter = .no :=
  missing_iff _ _
example : tests check_0d63188a0bfd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第五条（节选）　设区的市、县（市、区）环境卫生主管部门负责本行政区域内城市生活垃圾分类管理工作。
直接负责事项
-/
def check_8c4495325ef9_5 : Rule := ⟨.direct, "设区的市、县（市、区）环境卫生主管部门", "本行政区域内城市生活垃圾分类管理工作"⟩
theorem rule_8c4495325ef9_5 (x : Record) :
    assess check_8c4495325ef9_5 x = .missing ↔
      x.inScope check_8c4495325ef9_5.office check_8c4495325ef9_5.matter = .yes ∧
      allocation check_8c4495325ef9_5 x = .yes ∧ x.performed check_8c4495325ef9_5.office check_8c4495325ef9_5.matter = .no :=
  missing_iff _ _
example : tests check_8c4495325ef9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第六条（节选）　省知识产权主管部门负责统筹协调全省知识产权保护和促进工作。
直接负责事项
-/
def check_4c67cd539f8b_6 : Rule := ⟨.direct, "省知识产权主管部门", "统筹协调全省知识产权保护和促进工作"⟩
theorem rule_4c67cd539f8b_6 (x : Record) :
    assess check_4c67cd539f8b_6 x = .missing ↔
      x.inScope check_4c67cd539f8b_6.office check_4c67cd539f8b_6.matter = .yes ∧
      allocation check_4c67cd539f8b_6 x = .yes ∧ x.performed check_4c67cd539f8b_6.office check_4c67cd539f8b_6.matter = .no :=
  missing_iff _ _
example : tests check_4c67cd539f8b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第五条（节选）　神木市人民政府负责石峁遗址保护、管理及利用工作。
直接负责事项
-/
def check_e26d9d33de57_5 : Rule := ⟨.direct, "神木市人民政府", "石峁遗址保护、管理及利用工作"⟩
theorem rule_e26d9d33de57_5 (x : Record) :
    assess check_e26d9d33de57_5 x = .missing ↔
      x.inScope check_e26d9d33de57_5.office check_e26d9d33de57_5.matter = .yes ∧
      allocation check_e26d9d33de57_5 x = .yes ∧ x.performed check_e26d9d33de57_5.office check_e26d9d33de57_5.matter = .no :=
  missing_iff _ _
example : tests check_e26d9d33de57_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第六条（节选）　其他有关部门在各自职责范围内，做好与石峁遗址保护、管理及利用有关的工作。
职责分工事项
-/
def check_e26d9d33de57_6 : Rule := ⟨.allocated, "其他有关部门", "做好与石峁遗址保护、管理及利用有关的工作"⟩
theorem rule_e26d9d33de57_6 (x : Record) :
    assess check_e26d9d33de57_6 x = .missing ↔
      x.inScope check_e26d9d33de57_6.office check_e26d9d33de57_6.matter = .yes ∧
      allocation check_e26d9d33de57_6 x = .yes ∧ x.performed check_e26d9d33de57_6.office check_e26d9d33de57_6.matter = .no :=
  missing_iff _ _
example : tests check_e26d9d33de57_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第九条（节选）　省人民政府有关部门按照各自职责协助省人民政府自然资源行政主管部门进行矿产资源勘查、开采的监督管理工作。
职责分工事项
-/
def check_eca64a133a9b_9 : Rule := ⟨.allocated, "省人民政府有关部门", "协助省人民政府自然资源行政主管部门进行矿产资源勘查、开采的监督管理工作"⟩
theorem rule_eca64a133a9b_9 (x : Record) :
    assess check_eca64a133a9b_9 x = .missing ↔
      x.inScope check_eca64a133a9b_9.office check_eca64a133a9b_9.matter = .yes ∧
      allocation check_eca64a133a9b_9 x = .yes ∧ x.performed check_eca64a133a9b_9.office check_eca64a133a9b_9.matter = .no :=
  missing_iff _ _
example : tests check_eca64a133a9b_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十三条（节选）　民政部门负责基层群众自治组织建设、民间组织登记管理、城市生活无着的流浪乞讨人员救助及对救助站进行指导监督、救灾救济、社会福利、优抚安置、婚姻登记等工作。
直接负责事项
-/
def check_ef23a25d815c_13 : Rule := ⟨.direct, "民政部门", "基层群众自治组织建设、民间组织登记管理、城市生活无着的流浪乞讨人员救助及对救助站进行指导监督、救灾救济、社会福利、优抚安置、婚姻登记等工作"⟩
theorem rule_ef23a25d815c_13 (x : Record) :
    assess check_ef23a25d815c_13 x = .missing ↔
      x.inScope check_ef23a25d815c_13.office check_ef23a25d815c_13.matter = .yes ∧
      allocation check_ef23a25d815c_13 x = .yes ∧ x.performed check_ef23a25d815c_13.office check_ef23a25d815c_13.matter = .no :=
  missing_iff _ _
example : tests check_ef23a25d815c_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第八条（节选）　县级以上人民政府科学技术行政主管部门负责本行政区域内的科普行政管理工作。
直接负责事项
-/
def check_e3264b2340ff_8 : Rule := ⟨.direct, "县级以上人民政府科学技术行政主管部门", "本行政区域内的科普行政管理工作"⟩
theorem rule_e3264b2340ff_8 (x : Record) :
    assess check_e3264b2340ff_8 x = .missing ↔
      x.inScope check_e3264b2340ff_8.office check_e3264b2340ff_8.matter = .yes ∧
      allocation check_e3264b2340ff_8 x = .yes ∧ x.performed check_e3264b2340ff_8.office check_e3264b2340ff_8.matter = .no :=
  missing_iff _ _
example : tests check_e3264b2340ff_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第五条（节选）　省人民政府科学技术主管部门负责全省科学技术进步统筹协调、服务保障和监督管理等工作；
直接负责事项
-/
def check_44af9bd304ee_5 : Rule := ⟨.direct, "省人民政府科学技术主管部门", "全省科学技术进步统筹协调、服务保障和监督管理等工作"⟩
theorem rule_44af9bd304ee_5 (x : Record) :
    assess check_44af9bd304ee_5 x = .missing ↔
      x.inScope check_44af9bd304ee_5.office check_44af9bd304ee_5.matter = .yes ∧
      allocation check_44af9bd304ee_5 x = .yes ∧ x.performed check_44af9bd304ee_5.office check_44af9bd304ee_5.matter = .no :=
  missing_iff _ _
example : tests check_44af9bd304ee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第六条（节选）　公安、文化和旅游、自然资源、住房和城乡建设、生态环境、农业农村、城市管理、市场监管、林业等其他有关部门在各自的职责范围内，做好与秦始皇陵保护有关的工作。
职责分工事项
-/
def check_b8971c3d0208_6 : Rule := ⟨.allocated, "公安、文化和旅游、自然资源、住房和城乡建设、生态环境、农业农村、城市管理、市场监管、林业等其他有关部门", "做好与秦始皇陵保护有关的工作"⟩
theorem rule_b8971c3d0208_6 (x : Record) :
    assess check_b8971c3d0208_6 x = .missing ↔
      x.inScope check_b8971c3d0208_6.office check_b8971c3d0208_6.matter = .yes ∧
      allocation check_b8971c3d0208_6 x = .yes ∧ x.performed check_b8971c3d0208_6.office check_b8971c3d0208_6.matter = .no :=
  missing_iff _ _
example : tests check_b8971c3d0208_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第六条（节选）　县级以上人民政府文化旅游行政主管部门负责本行政区域内秦腔艺术保护传承发展工作。
直接负责事项
-/
def check_e4bf013a2fbe_6 : Rule := ⟨.direct, "县级以上人民政府文化旅游行政主管部门", "本行政区域内秦腔艺术保护传承发展工作"⟩
theorem rule_e4bf013a2fbe_6 (x : Record) :
    assess check_e4bf013a2fbe_6 x = .missing ↔
      x.inScope check_e4bf013a2fbe_6.office check_e4bf013a2fbe_6.matter = .yes ∧
      allocation check_e4bf013a2fbe_6 x = .yes ∧ x.performed check_e4bf013a2fbe_6.office check_e4bf013a2fbe_6.matter = .no :=
  missing_iff _ _
example : tests check_e4bf013a2fbe_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第五条（节选）　县级以上住房和城乡建设主管部门或者其他承担城市节水工作的部门负责城市节水的有关工作。
直接负责事项
-/
def check_d0ebfe740a93_5 : Rule := ⟨.direct, "县级以上住房和城乡建设主管部门或者其他承担城市节水工作的部门", "城市节水的有关工作"⟩
theorem rule_d0ebfe740a93_5 (x : Record) :
    assess check_d0ebfe740a93_5 x = .missing ↔
      x.inScope check_d0ebfe740a93_5.office check_d0ebfe740a93_5.matter = .yes ∧
      allocation check_d0ebfe740a93_5 x = .yes ∧ x.performed check_d0ebfe740a93_5.office check_d0ebfe740a93_5.matter = .no :=
  missing_iff _ _
example : tests check_d0ebfe740a93_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第五条（节选）　省人民政府发展改革行政主管部门负责全省节能工作的监督管理。
直接负责事项
-/
def check_4c1341e9c87e_5 : Rule := ⟨.direct, "省人民政府发展改革行政主管部门", "全省节能工作的监督管理"⟩
theorem rule_4c1341e9c87e_5 (x : Record) :
    assess check_4c1341e9c87e_5 x = .missing ↔
      x.inScope check_4c1341e9c87e_5.office check_4c1341e9c87e_5.matter = .yes ∧
      allocation check_4c1341e9c87e_5 x = .yes ∧ x.performed check_4c1341e9c87e_5.office check_4c1341e9c87e_5.matter = .no :=
  missing_iff _ _
example : tests check_4c1341e9c87e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责本行政区域内质量检验的监督管理工作。
直接负责事项
-/
def check_de5a51cdc7f9_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "本行政区域内质量检验的监督管理工作"⟩
theorem rule_de5a51cdc7f9_5 (x : Record) :
    assess check_de5a51cdc7f9_5 x = .missing ↔
      x.inScope check_de5a51cdc7f9_5.office check_de5a51cdc7f9_5.matter = .yes ∧
      allocation check_de5a51cdc7f9_5 x = .yes ∧ x.performed check_de5a51cdc7f9_5.office check_de5a51cdc7f9_5.matter = .no :=
  missing_iff _ _
example : tests check_de5a51cdc7f9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第六条（节选）　省市场监督管理部门负责全省质量检验机构的计量认证工作。
直接负责事项
-/
def check_de5a51cdc7f9_6 : Rule := ⟨.direct, "省市场监督管理部门", "全省质量检验机构的计量认证工作"⟩
theorem rule_de5a51cdc7f9_6 (x : Record) :
    assess check_de5a51cdc7f9_6 x = .missing ↔
      x.inScope check_de5a51cdc7f9_6.office check_de5a51cdc7f9_6.matter = .yes ∧
      allocation check_de5a51cdc7f9_6 x = .yes ∧ x.performed check_de5a51cdc7f9_6.office check_de5a51cdc7f9_6.matter = .no :=
  missing_iff _ _
example : tests check_de5a51cdc7f9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四条（节选）　县级以上人民政府有关部门按照各自职责，做好邮政市场的相关监督工作。
职责分工事项
-/
def check_1dd78c77459d_4 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好邮政市场的相关监督工作"⟩
theorem rule_1dd78c77459d_4 (x : Record) :
    assess check_1dd78c77459d_4 x = .missing ↔
      x.inScope check_1dd78c77459d_4.office check_1dd78c77459d_4.matter = .yes ∧
      allocation check_1dd78c77459d_4 x = .yes ∧ x.performed check_1dd78c77459d_4.office check_1dd78c77459d_4.matter = .no :=
  missing_iff _ _
example : tests check_1dd78c77459d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第六条（节选）　县级以上林业、农业农村主管部门在各自职责范围内负责野生植物保护和监督管理工作。
职责分工事项
-/
def check_dfa9e110d150_6 : Rule := ⟨.allocated, "县级以上林业、农业农村主管部门", "负责野生植物保护和监督管理工作"⟩
theorem rule_dfa9e110d150_6 (x : Record) :
    assess check_dfa9e110d150_6 x = .missing ↔
      x.inScope check_dfa9e110d150_6.office check_dfa9e110d150_6.matter = .yes ∧
      allocation check_dfa9e110d150_6 x = .yes ∧ x.performed check_dfa9e110d150_6.office check_dfa9e110d150_6.matter = .no :=
  missing_iff _ _
example : tests check_dfa9e110d150_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第七条（节选）　县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产保护、保存工作。
直接负责事项
-/
def check_cd97ca87bbe7_7 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内非物质文化遗产保护、保存工作"⟩
theorem rule_cd97ca87bbe7_7 (x : Record) :
    assess check_cd97ca87bbe7_7 x = .missing ↔
      x.inScope check_cd97ca87bbe7_7.office check_cd97ca87bbe7_7.matter = .yes ∧
      allocation check_cd97ca87bbe7_7 x = .yes ∧ x.performed check_cd97ca87bbe7_7.office check_cd97ca87bbe7_7.matter = .no :=
  missing_iff _ _
example : tests check_cd97ca87bbe7_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第五条（节选）　县级以上林业主管部门负责本行政区域内风景名胜区的监督管理工作。
直接负责事项
-/
def check_d47ff023e80b_5 : Rule := ⟨.direct, "县级以上林业主管部门", "本行政区域内风景名胜区的监督管理工作"⟩
theorem rule_d47ff023e80b_5 (x : Record) :
    assess check_d47ff023e80b_5 x = .missing ↔
      x.inScope check_d47ff023e80b_5.office check_d47ff023e80b_5.matter = .yes ∧
      allocation check_d47ff023e80b_5 x = .yes ∧ x.performed check_d47ff023e80b_5.office check_d47ff023e80b_5.matter = .no :=
  missing_iff _ _
example : tests check_d47ff023e80b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五条（节选）　县级以上人民政府其他相关部门按照各自职责，负责本行政区域内食品小作坊、小餐饮和食品摊贩的监督管理与服务相关工作。
职责分工事项
-/
def check_24bcf4fbd2f5_5 : Rule := ⟨.allocated, "县级以上人民政府其他相关部门", "负责本行政区域内食品小作坊、小餐饮和食品摊贩的监督管理与服务相关工作"⟩
theorem rule_24bcf4fbd2f5_5 (x : Record) :
    assess check_24bcf4fbd2f5_5 x = .missing ↔
      x.inScope check_24bcf4fbd2f5_5.office check_24bcf4fbd2f5_5.matter = .yes ∧
      allocation check_24bcf4fbd2f5_5 x = .yes ∧ x.performed check_24bcf4fbd2f5_5.office check_24bcf4fbd2f5_5.matter = .no :=
  missing_iff _ _
example : tests check_24bcf4fbd2f5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第四条（节选）　设区的市、县（市、区）盐业主管部门负责本行政区域内食盐行业管理工作。
直接负责事项
-/
def check_3dbf31db2e1d_4 : Rule := ⟨.direct, "设区的市、县（市、区）盐业主管部门", "本行政区域内食盐行业管理工作"⟩
theorem rule_3dbf31db2e1d_4 (x : Record) :
    assess check_3dbf31db2e1d_4 x = .missing ↔
      x.inScope check_3dbf31db2e1d_4.office check_3dbf31db2e1d_4.matter = .yes ∧
      allocation check_3dbf31db2e1d_4 x = .yes ∧ x.performed check_3dbf31db2e1d_4.office check_3dbf31db2e1d_4.matter = .no :=
  missing_iff _ _
example : tests check_3dbf31db2e1d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第五条（节选）　设区的市、县（市、区）人民政府发展和改革行政主管部门负责本行政区域高新技术产业发展工作。
直接负责事项
-/
def check_28b65dc24aef_5 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府发展和改革行政主管部门", "本行政区域高新技术产业发展工作"⟩
theorem rule_28b65dc24aef_5 (x : Record) :
    assess check_28b65dc24aef_5 x = .missing ↔
      x.inScope check_28b65dc24aef_5.office check_28b65dc24aef_5.matter = .yes ∧
      allocation check_28b65dc24aef_5 x = .yes ∧ x.performed check_28b65dc24aef_5.office check_28b65dc24aef_5.matter = .no :=
  missing_iff _ _
example : tests check_28b65dc24aef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第六条（节选）　省文化和旅游行政部门负责黄帝陵非物质文化遗产的保护、传承、普及、弘扬和振兴。
直接负责事项
-/
def check_8a1329c7f4f4_6 : Rule := ⟨.direct, "省文化和旅游行政部门", "黄帝陵非物质文化遗产的保护、传承、普及、弘扬和振兴"⟩
theorem rule_8a1329c7f4f4_6 (x : Record) :
    assess check_8a1329c7f4f4_6 x = .missing ↔
      x.inScope check_8a1329c7f4f4_6.office check_8a1329c7f4f4_6.matter = .yes ∧
      allocation check_8a1329c7f4f4_6 x = .yes ∧ x.performed check_8a1329c7f4f4_6.office check_8a1329c7f4f4_6.matter = .no :=
  missing_iff _ _
example : tests check_8a1329c7f4f4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
