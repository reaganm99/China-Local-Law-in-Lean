import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第五条（节选）　市、区自然资源部门负责中心城区山体保护工作。
直接负责事项
-/
def check_3672ba66ac04_5 : Rule := ⟨.direct, "市、区自然资源部门", "中心城区山体保护工作"⟩
theorem rule_3672ba66ac04_5 (x : Record) :
    assess check_3672ba66ac04_5 x = .missing ↔
      x.inScope check_3672ba66ac04_5.office check_3672ba66ac04_5.matter = .yes ∧
      allocation check_3672ba66ac04_5 x = .yes ∧ x.performed check_3672ba66ac04_5.office check_3672ba66ac04_5.matter = .no :=
  missing_iff _ _
example : tests check_3672ba66ac04_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第四条（节选）　市供水行政主管部门负责全市城市供水、用水管理工作。
直接负责事项
-/
def check_2e50890532d3_4 : Rule := ⟨.direct, "市供水行政主管部门", "全市城市供水、用水管理工作"⟩
theorem rule_2e50890532d3_4 (x : Record) :
    assess check_2e50890532d3_4 x = .missing ↔
      x.inScope check_2e50890532d3_4.office check_2e50890532d3_4.matter = .yes ∧
      allocation check_2e50890532d3_4 x = .yes ∧ x.performed check_2e50890532d3_4.office check_2e50890532d3_4.matter = .no :=
  missing_iff _ _
example : tests check_2e50890532d3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第四条（节选）　市城市市容和环境卫生工作主管部门负责本行政区域的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_706c2240a204_4 : Rule := ⟨.direct, "市城市市容和环境卫生工作主管部门", "本行政区域的城市市容和环境卫生管理工作"⟩
theorem rule_706c2240a204_4 (x : Record) :
    assess check_706c2240a204_4 x = .missing ↔
      x.inScope check_706c2240a204_4.office check_706c2240a204_4.matter = .yes ∧
      allocation check_706c2240a204_4 x = .yes ∧ x.performed check_706c2240a204_4.office check_706c2240a204_4.matter = .no :=
  missing_iff _ _
example : tests check_706c2240a204_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三条（节选）　自治县房产行政主管部门负责本行政区域内的房产管理工作。
直接负责事项
-/
def check_20d1ccc376ad_3 : Rule := ⟨.direct, "自治县房产行政主管部门", "本行政区域内的房产管理工作"⟩
theorem rule_20d1ccc376ad_3 (x : Record) :
    assess check_20d1ccc376ad_3 x = .missing ↔
      x.inScope check_20d1ccc376ad_3.office check_20d1ccc376ad_3.matter = .yes ∧
      allocation check_20d1ccc376ad_3 x = .yes ∧ x.performed check_20d1ccc376ad_3.office check_20d1ccc376ad_3.matter = .no :=
  missing_iff _ _
example : tests check_20d1ccc376ad_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第四条（节选）　市规划建设行政主管部门负责本市停车场的规划、建设工作。
直接负责事项
-/
def check_e342a16ff523_4 : Rule := ⟨.direct, "市规划建设行政主管部门", "本市停车场的规划、建设工作"⟩
theorem rule_e342a16ff523_4 (x : Record) :
    assess check_e342a16ff523_4 x = .missing ↔
      x.inScope check_e342a16ff523_4.office check_e342a16ff523_4.matter = .yes ∧
      allocation check_e342a16ff523_4 x = .yes ∧ x.performed check_e342a16ff523_4.office check_e342a16ff523_4.matter = .no :=
  missing_iff _ _
example : tests check_e342a16ff523_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第四条（节选）　区城市绿化行政主管部门负责本辖区内的城市绿化工作。
直接负责事项
-/
def check_ccc165c7283c_4 : Rule := ⟨.direct, "区城市绿化行政主管部门", "本辖区内的城市绿化工作"⟩
theorem rule_ccc165c7283c_4 (x : Record) :
    assess check_ccc165c7283c_4 x = .missing ↔
      x.inScope check_ccc165c7283c_4.office check_ccc165c7283c_4.matter = .yes ∧
      allocation check_ccc165c7283c_4 x = .yes ∧ x.performed check_ccc165c7283c_4.office check_ccc165c7283c_4.matter = .no :=
  missing_iff _ _
example : tests check_ccc165c7283c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第四条（节选）　市水务行政主管部门负责太子河景区规划建设、开发利用和保护等行政管理和监督工作。
直接负责事项
-/
def check_a96037fe70b4_4 : Rule := ⟨.direct, "市水务行政主管部门", "太子河景区规划建设、开发利用和保护等行政管理和监督工作"⟩
theorem rule_a96037fe70b4_4 (x : Record) :
    assess check_a96037fe70b4_4 x = .missing ↔
      x.inScope check_a96037fe70b4_4.office check_a96037fe70b4_4.matter = .yes ∧
      allocation check_a96037fe70b4_4 x = .yes ∧ x.performed check_a96037fe70b4_4.office check_a96037fe70b4_4.matter = .no :=
  missing_iff _ _
example : tests check_a96037fe70b4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第五条（节选）　发展改革、财政、规划建设、工商、税务等有关部门按照各自的职责分工，共同做好促进就业工作。
职责分工事项
-/
def check_95bc22e31300_5 : Rule := ⟨.allocated, "发展改革、财政、规划建设、工商、税务等有关部门", "共同做好促进就业工作"⟩
theorem rule_95bc22e31300_5 (x : Record) :
    assess check_95bc22e31300_5 x = .missing ↔
      x.inScope check_95bc22e31300_5.office check_95bc22e31300_5.matter = .yes ∧
      allocation check_95bc22e31300_5 x = .yes ∧ x.performed check_95bc22e31300_5.office check_95bc22e31300_5.matter = .no :=
  missing_iff _ _
example : tests check_95bc22e31300_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第四条（节选）　其所属的市政设施管理机构负责市政设施的日常管理工作。
直接负责事项
-/
def check_e302e78354fc_4 : Rule := ⟨.direct, "其所属的市政设施管理机构", "市政设施的日常管理工作"⟩
theorem rule_e302e78354fc_4 (x : Record) :
    assess check_e302e78354fc_4 x = .missing ↔
      x.inScope check_e302e78354fc_4.office check_e302e78354fc_4.matter = .yes ∧
      allocation check_e302e78354fc_4 x = .yes ∧ x.performed check_e302e78354fc_4.office check_e302e78354fc_4.matter = .no :=
  missing_iff _ _
example : tests check_e302e78354fc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第五条（节选）　文化旅游、发改、公安、财政、自然资源、生态环境、交通运输、住房建设、农业农村、水务等部门按照各自职责做好枫树保护的相关工作。
职责分工事项
-/
def check_3a9ad7149e42_5 : Rule := ⟨.allocated, "文化旅游、发改、公安、财政、自然资源、生态环境、交通运输、住房建设、农业农村、水务等部门", "做好枫树保护的相关工作"⟩
theorem rule_3a9ad7149e42_5 (x : Record) :
    assess check_3a9ad7149e42_5 x = .missing ↔
      x.inScope check_3a9ad7149e42_5.office check_3a9ad7149e42_5.matter = .yes ∧
      allocation check_3a9ad7149e42_5 x = .yes ∧ x.performed check_3a9ad7149e42_5.office check_3a9ad7149e42_5.matter = .no :=
  missing_iff _ _
example : tests check_3a9ad7149e42_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十九条（节选）　市、县（区）林业行政主管部门负责对森林资源流转进行监督管理。
直接负责事项
-/
def check_f68e13a011d1_19 : Rule := ⟨.direct, "市、县（区）林业行政主管部门", "对森林资源流转进行监督管理"⟩
theorem rule_f68e13a011d1_19 (x : Record) :
    assess check_f68e13a011d1_19 x = .missing ↔
      x.inScope check_f68e13a011d1_19.office check_f68e13a011d1_19.matter = .yes ∧
      allocation check_f68e13a011d1_19 x = .yes ∧ x.performed check_f68e13a011d1_19.office check_f68e13a011d1_19.matter = .no :=
  missing_iff _ _
example : tests check_f68e13a011d1_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第三条（节选）　市、县（区）林业主管部门负责统一管理和协调本行政区域内的森林采伐更新工作。
直接负责事项
-/
def check_fcf47e6b22a1_3 : Rule := ⟨.direct, "市、县（区）林业主管部门", "统一管理和协调本行政区域内的森林采伐更新工作"⟩
theorem rule_fcf47e6b22a1_3 (x : Record) :
    assess check_fcf47e6b22a1_3 x = .missing ↔
      x.inScope check_fcf47e6b22a1_3.office check_fcf47e6b22a1_3.matter = .yes ∧
      allocation check_fcf47e6b22a1_3 x = .yes ∧ x.performed check_fcf47e6b22a1_3.office check_fcf47e6b22a1_3.matter = .no :=
  missing_iff _ _
example : tests check_fcf47e6b22a1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第四条（节选）　有关行政部门按照各自职责做好残疾人事业的相关工作。
职责分工事项
-/
def check_c08150552c65_4 : Rule := ⟨.allocated, "有关行政部门", "做好残疾人事业的相关工作"⟩
theorem rule_c08150552c65_4 (x : Record) :
    assess check_c08150552c65_4 x = .missing ↔
      x.inScope check_c08150552c65_4.office check_c08150552c65_4.matter = .yes ∧
      allocation check_c08150552c65_4 x = .yes ∧ x.performed check_c08150552c65_4.office check_c08150552c65_4.matter = .no :=
  missing_iff _ _
example : tests check_c08150552c65_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十二条（节选）　县级以上气象主管机构负责气象灾害监测信息共享平台的管理工作。
直接负责事项
-/
def check_85c3ef75d930_22 : Rule := ⟨.direct, "县级以上气象主管机构", "气象灾害监测信息共享平台的管理工作"⟩
theorem rule_85c3ef75d930_22 (x : Record) :
    assess check_85c3ef75d930_22 x = .missing ↔
      x.inScope check_85c3ef75d930_22.office check_85c3ef75d930_22.matter = .yes ∧
      allocation check_85c3ef75d930_22 x = .yes ∧ x.performed check_85c3ef75d930_22.office check_85c3ef75d930_22.matter = .no :=
  missing_iff _ _
example : tests check_85c3ef75d930_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第四条（节选）　发展改革、财政、工业和信息化、自然资源、农业农村、生态环境、交通运输、住房城乡建设等主管部门按照各自职责，做好水利工程管理的相关工作。
职责分工事项
-/
def check_7c9f19a6f197_4 : Rule := ⟨.allocated, "发展改革、财政、工业和信息化、自然资源、农业农村、生态环境、交通运输、住房城乡建设等主管部门", "做好水利工程管理的相关工作"⟩
theorem rule_7c9f19a6f197_4 (x : Record) :
    assess check_7c9f19a6f197_4 x = .missing ↔
      x.inScope check_7c9f19a6f197_4.office check_7c9f19a6f197_4.matter = .yes ∧
      allocation check_7c9f19a6f197_4 x = .yes ∧ x.performed check_7c9f19a6f197_4.office check_7c9f19a6f197_4.matter = .no :=
  missing_iff _ _
example : tests check_7c9f19a6f197_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十九条（节选）　环境保护行政主管部门负责本行政区域内污水处理厂运行的监督管理。
直接负责事项
-/
def check_cc71a3922a2c_39 : Rule := ⟨.direct, "环境保护行政主管部门", "本行政区域内污水处理厂运行的监督管理"⟩
theorem rule_cc71a3922a2c_39 (x : Record) :
    assess check_cc71a3922a2c_39 x = .missing ↔
      x.inScope check_cc71a3922a2c_39.office check_cc71a3922a2c_39.matter = .yes ∧
      allocation check_cc71a3922a2c_39 x = .yes ∧ x.performed check_cc71a3922a2c_39.office check_cc71a3922a2c_39.matter = .no :=
  missing_iff _ _
example : tests check_cc71a3922a2c_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五条（节选）　自治县、区物业行政主管部门负责本辖区内物业管理活动的监督、管理工作。
直接负责事项
-/
def check_aebbb4524b01_5 : Rule := ⟨.direct, "自治县、区物业行政主管部门", "本辖区内物业管理活动的监督、管理工作"⟩
theorem rule_aebbb4524b01_5 (x : Record) :
    assess check_aebbb4524b01_5 x = .missing ↔
      x.inScope check_aebbb4524b01_5.office check_aebbb4524b01_5.matter = .yes ∧
      allocation check_aebbb4524b01_5 x = .yes ∧ x.performed check_aebbb4524b01_5.office check_aebbb4524b01_5.matter = .no :=
  missing_iff _ _
example : tests check_aebbb4524b01_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第八条（节选）　市人民政府负责全市生态立市工作的组织协调和监督检查。
直接负责事项
-/
def check_bc8565d3c73d_8 : Rule := ⟨.direct, "市人民政府", "全市生态立市工作的组织协调和监督检查"⟩
theorem rule_bc8565d3c73d_8 (x : Record) :
    assess check_bc8565d3c73d_8 x = .missing ↔
      x.inScope check_bc8565d3c73d_8.office check_bc8565d3c73d_8.matter = .yes ∧
      allocation check_bc8565d3c73d_8 x = .yes ∧ x.performed check_bc8565d3c73d_8.office check_bc8565d3c73d_8.matter = .no :=
  missing_iff _ _
example : tests check_bc8565d3c73d_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第六条（节选）　县（区）住房和城乡建设部门负责本行政区域内生活垃圾分类投放、收集、运输、处置的协调管理、监督检查等工作。
直接负责事项
-/
def check_b347e2929cd9_6 : Rule := ⟨.direct, "县（区）住房和城乡建设部门", "本行政区域内生活垃圾分类投放、收集、运输、处置的协调管理、监督检查等工作"⟩
theorem rule_b347e2929cd9_6 (x : Record) :
    assess check_b347e2929cd9_6 x = .missing ↔
      x.inScope check_b347e2929cd9_6.office check_b347e2929cd9_6.matter = .yes ∧
      allocation check_b347e2929cd9_6 x = .yes ∧ x.performed check_b347e2929cd9_6.office check_b347e2929cd9_6.matter = .no :=
  missing_iff _ _
example : tests check_b347e2929cd9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十条（节选）　市科学技术行政部门负责高新技术企业和高新技术产品的认定工作。
直接负责事项
-/
def check_01507dc4aa16_20 : Rule := ⟨.direct, "市科学技术行政部门", "高新技术企业和高新技术产品的认定工作"⟩
theorem rule_01507dc4aa16_20 (x : Record) :
    assess check_01507dc4aa16_20 x = .missing ↔
      x.inScope check_01507dc4aa16_20.office check_01507dc4aa16_20.matter = .yes ∧
      allocation check_01507dc4aa16_20 x = .yes ∧ x.performed check_01507dc4aa16_20.office check_01507dc4aa16_20.matter = .no :=
  missing_iff _ _
example : tests check_01507dc4aa16_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第七条（节选）　市、县（区）文化和旅游行政主管部门负责本行政区域内红色资源保护和传承的监督管理；
直接负责事项
-/
def check_1358dffe842e_7 : Rule := ⟨.direct, "市、县（区）文化和旅游行政主管部门", "本行政区域内红色资源保护和传承的监督管理"⟩
theorem rule_1358dffe842e_7 (x : Record) :
    assess check_1358dffe842e_7 x = .missing ↔
      x.inScope check_1358dffe842e_7.office check_1358dffe842e_7.matter = .yes ∧
      allocation check_1358dffe842e_7 x = .yes ∧ x.performed check_1358dffe842e_7.office check_1358dffe842e_7.matter = .no :=
  missing_iff _ _
example : tests check_1358dffe842e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第七条（节选）　生态环境、林业草原、应急管理、市场监督、财政、发展和改革、工业和信息化、公安、税务、银保监、水务等部门按照各自的职责，共同做好绿色矿山建设监督管理工作。
职责分工事项
-/
def check_04824f619835_7 : Rule := ⟨.allocated, "生态环境、林业草原、应急管理、市场监督、财政、发展和改革、工业和信息化、公安、税务、银保监、水务等部门", "共同做好绿色矿山建设监督管理工作"⟩
theorem rule_04824f619835_7 (x : Record) :
    assess check_04824f619835_7 x = .missing ↔
      x.inScope check_04824f619835_7.office check_04824f619835_7.matter = .yes ∧
      allocation check_04824f619835_7 x = .yes ∧ x.performed check_04824f619835_7.office check_04824f619835_7.matter = .no :=
  missing_iff _ _
example : tests check_04824f619835_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十九条（节选）　水行政主管部门负责水源保护区内的水土保持、河道岸线保护监督管理和小流域综合治理工作；
直接负责事项
-/
def check_ddc9b75de941_19 : Rule := ⟨.direct, "水行政主管部门", "水源保护区内的水土保持、河道岸线保护监督管理和小流域综合治理工作"⟩
theorem rule_ddc9b75de941_19 (x : Record) :
    assess check_ddc9b75de941_19 x = .missing ↔
      x.inScope check_ddc9b75de941_19.office check_ddc9b75de941_19.matter = .yes ∧
      allocation check_ddc9b75de941_19 x = .yes ∧ x.performed check_ddc9b75de941_19.office check_ddc9b75de941_19.matter = .no :=
  missing_iff _ _
example : tests check_ddc9b75de941_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十条（节选）　农业和农村主管部门负责监督管理渔业和规模化畜禽养殖活动；
直接负责事项
-/
def check_ddc9b75de941_20 : Rule := ⟨.direct, "农业和农村主管部门", "监督管理渔业和规模化畜禽养殖活动"⟩
theorem rule_ddc9b75de941_20 (x : Record) :
    assess check_ddc9b75de941_20 x = .missing ↔
      x.inScope check_ddc9b75de941_20.office check_ddc9b75de941_20.matter = .yes ∧
      allocation check_ddc9b75de941_20 x = .yes ∧ x.performed check_ddc9b75de941_20.office check_ddc9b75de941_20.matter = .no :=
  missing_iff _ _
example : tests check_ddc9b75de941_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十三条（节选）　自然资源主管部门负责将水源保护和建设项目纳入城乡规划、土地利用总体规划和矿产资源总体规划。
直接负责事项
-/
def check_ddc9b75de941_23 : Rule := ⟨.direct, "自然资源主管部门", "将水源保护和建设项目纳入城乡规划、土地利用总体规划和矿产资源总体规划"⟩
theorem rule_ddc9b75de941_23 (x : Record) :
    assess check_ddc9b75de941_23 x = .missing ↔
      x.inScope check_ddc9b75de941_23.office check_ddc9b75de941_23.matter = .yes ∧
      allocation check_ddc9b75de941_23 x = .yes ∧ x.performed check_ddc9b75de941_23.office check_ddc9b75de941_23.matter = .no :=
  missing_iff _ _
example : tests check_ddc9b75de941_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第四条（节选）　发展改革、公安、财政、自然资源、生态环境、交通运输、水利、市场监管等部门按照各自的职责，相互配合做好野生鱼类保护相关工作。
职责分工事项
-/
def check_cb6c914ff5f0_4 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源、生态环境、交通运输、水利、市场监管等部门", "相互配合做好野生鱼类保护相关工作"⟩
theorem rule_cb6c914ff5f0_4 (x : Record) :
    assess check_cb6c914ff5f0_4 x = .missing ↔
      x.inScope check_cb6c914ff5f0_4.office check_cb6c914ff5f0_4.matter = .yes ∧
      allocation check_cb6c914ff5f0_4 x = .yes ∧ x.performed check_cb6c914ff5f0_4.office check_cb6c914ff5f0_4.matter = .no :=
  missing_iff _ _
example : tests check_cb6c914ff5f0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第六条（节选）　市住建、工信、财政、公安、林草、交通、水务、科技等部门按照各自职能履行相关责任。
职责分工事项
-/
def check_316188302870_6 : Rule := ⟨.allocated, "市住建、工信、财政、公安、林草、交通、水务、科技等部门", "履行相关责任"⟩
theorem rule_316188302870_6 (x : Record) :
    assess check_316188302870_6 x = .missing ↔
      x.inScope check_316188302870_6.office check_316188302870_6.matter = .yes ∧
      allocation check_316188302870_6 x = .yes ∧ x.performed check_316188302870_6.office check_316188302870_6.matter = .no :=
  missing_iff _ _
example : tests check_316188302870_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第四条（节选）　市环城森林公园管理委员会负责环城森林公园规划、建设、管理和保护的组织协调工作。
直接负责事项
-/
def check_98ce71ba8d75_4 : Rule := ⟨.direct, "市环城森林公园管理委员会", "环城森林公园规划、建设、管理和保护的组织协调工作"⟩
theorem rule_98ce71ba8d75_4 (x : Record) :
    assess check_98ce71ba8d75_4 x = .missing ↔
      x.inScope check_98ce71ba8d75_4.office check_98ce71ba8d75_4.matter = .yes ∧
      allocation check_98ce71ba8d75_4 x = .yes ∧ x.performed check_98ce71ba8d75_4.office check_98ce71ba8d75_4.matter = .no :=
  missing_iff _ _
example : tests check_98ce71ba8d75_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十五条（节选）　市环城森林公园行政主管部门负责环城森林公园建设和管理的组织协调、指导服务和监督检查。
直接负责事项
-/
def check_98ce71ba8d75_15 : Rule := ⟨.direct, "市环城森林公园行政主管部门", "环城森林公园建设和管理的组织协调、指导服务和监督检查"⟩
theorem rule_98ce71ba8d75_15 (x : Record) :
    assess check_98ce71ba8d75_15 x = .missing ↔
      x.inScope check_98ce71ba8d75_15.office check_98ce71ba8d75_15.matter = .yes ∧
      allocation check_98ce71ba8d75_15 x = .yes ∧ x.performed check_98ce71ba8d75_15.office check_98ce71ba8d75_15.matter = .no :=
  missing_iff _ _
example : tests check_98ce71ba8d75_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
