import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第五条（节选）　教育、自然资源和规划、住房和城乡建设主管部门应当按照各自职责，共同做好中小学校、幼儿园的规划编制、用地供应、建设管理等工作。
职责分工事项
-/
def check_b5a4d57e07a4_5 : Rule := ⟨.allocated, "教育、自然资源和规划、住房和城乡建设主管部门", "共同做好中小学校、幼儿园的规划编制、用地供应、建设管理等工作"⟩
theorem rule_b5a4d57e07a4_5 (x : Record) :
    assess check_b5a4d57e07a4_5 x = .missing ↔
      x.inScope check_b5a4d57e07a4_5.office check_b5a4d57e07a4_5.matter = .yes ∧
      allocation check_b5a4d57e07a4_5 x = .yes ∧ x.performed check_b5a4d57e07a4_5.office check_b5a4d57e07a4_5.matter = .no :=
  missing_iff _ _
example : tests check_b5a4d57e07a4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第六条（节选）　自然资源和规划主管部门负责对乡村民宿用地、规划等实施监督管理。
直接负责事项
-/
def check_c97512fdbe0e_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "对乡村民宿用地、规划等实施监督管理"⟩
theorem rule_c97512fdbe0e_6 (x : Record) :
    assess check_c97512fdbe0e_6 x = .missing ↔
      x.inScope check_c97512fdbe0e_6.office check_c97512fdbe0e_6.matter = .yes ∧
      allocation check_c97512fdbe0e_6 x = .yes ∧ x.performed check_c97512fdbe0e_6.office check_c97512fdbe0e_6.matter = .no :=
  missing_iff _ _
example : tests check_c97512fdbe0e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第六条（节选）　区园林绿化主管部门负责本行政区域内公园的监督管理工作。
直接负责事项
-/
def check_e0227a6c11db_6 : Rule := ⟨.direct, "区园林绿化主管部门", "本行政区域内公园的监督管理工作"⟩
theorem rule_e0227a6c11db_6 (x : Record) :
    assess check_e0227a6c11db_6 x = .missing ↔
      x.inScope check_e0227a6c11db_6.office check_e0227a6c11db_6.matter = .yes ∧
      allocation check_e0227a6c11db_6 x = .yes ∧ x.performed check_e0227a6c11db_6.office check_e0227a6c11db_6.matter = .no :=
  missing_iff _ _
example : tests check_e0227a6c11db_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第五条（节选）　旅游文化主管部门负责历史文化名镇、名村范围内文物、古迹遗址、非物质文化遗产等的保护、管理和历史文化资源的挖掘整理、宣传推介、开发利用及其监督管理等工作。
直接负责事项
-/
def check_f3a2a7d50f39_5 : Rule := ⟨.direct, "旅游文化主管部门", "历史文化名镇、名村范围内文物、古迹遗址、非物质文化遗产等的保护、管理和历史文化资源的挖掘整理、宣传推介、开发利用及其监督管理等工作"⟩
theorem rule_f3a2a7d50f39_5 (x : Record) :
    assess check_f3a2a7d50f39_5 x = .missing ↔
      x.inScope check_f3a2a7d50f39_5.office check_f3a2a7d50f39_5.matter = .yes ∧
      allocation check_f3a2a7d50f39_5 x = .yes ∧ x.performed check_f3a2a7d50f39_5.office check_f3a2a7d50f39_5.matter = .no :=
  missing_iff _ _
example : tests check_f3a2a7d50f39_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十八条（节选）　市自然资源和规划主管部门负责安置区房屋风貌管控；
直接负责事项
-/
def check_f3a2a7d50f39_18 : Rule := ⟨.direct, "市自然资源和规划主管部门", "安置区房屋风貌管控"⟩
theorem rule_f3a2a7d50f39_18 (x : Record) :
    assess check_f3a2a7d50f39_18 x = .missing ↔
      x.inScope check_f3a2a7d50f39_18.office check_f3a2a7d50f39_18.matter = .yes ∧
      allocation check_f3a2a7d50f39_18 x = .yes ∧ x.performed check_f3a2a7d50f39_18.office check_f3a2a7d50f39_18.matter = .no :=
  missing_iff _ _
example : tests check_f3a2a7d50f39_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第六条（节选）　住房和城乡建设主管部门负责房屋建筑工程、市政基础设施拆除工程、道路挖掘施工等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_b054d8ec9ad5_6 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑工程、市政基础设施拆除工程、道路挖掘施工等扬尘污染防治的监督管理工作"⟩
theorem rule_b054d8ec9ad5_6 (x : Record) :
    assess check_b054d8ec9ad5_6 x = .missing ↔
      x.inScope check_b054d8ec9ad5_6.office check_b054d8ec9ad5_6.matter = .yes ∧
      allocation check_b054d8ec9ad5_6 x = .yes ∧ x.performed check_b054d8ec9ad5_6.office check_b054d8ec9ad5_6.matter = .no :=
  missing_iff _ _
example : tests check_b054d8ec9ad5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第二十二条（节选）　生态环境、住房和城乡建设、公安、交通运输、自然资源和规划、水行政、综合行政执法等部门在各自职责范围内对扬尘污染防治工作进行现场检查。
职责分工事项
-/
def check_b054d8ec9ad5_22 : Rule := ⟨.allocated, "生态环境、住房和城乡建设、公安、交通运输、自然资源和规划、水行政、综合行政执法等部门", "对扬尘污染防治工作进行现场检查"⟩
theorem rule_b054d8ec9ad5_22 (x : Record) :
    assess check_b054d8ec9ad5_22 x = .missing ↔
      x.inScope check_b054d8ec9ad5_22.office check_b054d8ec9ad5_22.matter = .yes ∧
      allocation check_b054d8ec9ad5_22 x = .yes ∧ x.performed check_b054d8ec9ad5_22.office check_b054d8ec9ad5_22.matter = .no :=
  missing_iff _ _
example : tests check_b054d8ec9ad5_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第二条（节选）　社会信用主管部门负责旅游市场严重失信主体名单信息公示等工作。
直接负责事项
-/
def check_d585718991e0_2 : Rule := ⟨.direct, "社会信用主管部门", "旅游市场严重失信主体名单信息公示等工作"⟩
theorem rule_d585718991e0_2 (x : Record) :
    assess check_d585718991e0_2 x = .missing ↔
      x.inScope check_d585718991e0_2.office check_d585718991e0_2.matter = .yes ∧
      allocation check_d585718991e0_2 x = .yes ∧ x.performed check_d585718991e0_2.office check_d585718991e0_2.matter = .no :=
  missing_iff _ _
example : tests check_d585718991e0_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第六条（节选）　自然资源和规划主管部门负责建设项目停车泊位配建指标的制定、评估、调整和停车场建设项目规划的审批、核实等工作。
直接负责事项
-/
def check_1c2267857186_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "建设项目停车泊位配建指标的制定、评估、调整和停车场建设项目规划的审批、核实等工作"⟩
theorem rule_1c2267857186_6 (x : Record) :
    assess check_1c2267857186_6 x = .missing ↔
      x.inScope check_1c2267857186_6.office check_1c2267857186_6.matter = .yes ∧
      allocation check_1c2267857186_6 x = .yes ∧ x.performed check_1c2267857186_6.office check_1c2267857186_6.matter = .no :=
  missing_iff _ _
example : tests check_1c2267857186_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第五条（节选）　发展改革、财政、生态环境、自然资源和规划、住房和城乡建设、林业、农业农村、公安、综合行政执法、交通运输等部门和海事管理机构应当按照各自职责，做好河道管理的相关工作。
职责分工事项
-/
def check_6dc159cc91c3_5 : Rule := ⟨.allocated, "发展改革、财政、生态环境、自然资源和规划、住房和城乡建设、林业、农业农村、公安、综合行政执法、交通运输等部门和海事管理机构", "做好河道管理的相关工作"⟩
theorem rule_6dc159cc91c3_5 (x : Record) :
    assess check_6dc159cc91c3_5 x = .missing ↔
      x.inScope check_6dc159cc91c3_5.office check_6dc159cc91c3_5.matter = .yes ∧
      allocation check_6dc159cc91c3_5 x = .yes ∧ x.performed check_6dc159cc91c3_5.office check_6dc159cc91c3_5.matter = .no :=
  missing_iff _ _
example : tests check_6dc159cc91c3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文节选
第三条（节选）　公安机关负责烟花爆竹燃放的公共安全管理。
直接负责事项
-/
def check_138ff6dea0f9_3 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的公共安全管理"⟩
theorem rule_138ff6dea0f9_3 (x : Record) :
    assess check_138ff6dea0f9_3 x = .missing ↔
      x.inScope check_138ff6dea0f9_3.office check_138ff6dea0f9_3.matter = .yes ∧
      allocation check_138ff6dea0f9_3 x = .yes ∧ x.performed check_138ff6dea0f9_3.office check_138ff6dea0f9_3.matter = .no :=
  missing_iff _ _
example : tests check_138ff6dea0f9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第四条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_c81e1785719e_4 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_c81e1785719e_4 (x : Record) :
    assess check_c81e1785719e_4 x = .missing ↔
      x.inScope check_c81e1785719e_4.office check_c81e1785719e_4.matter = .yes ∧
      allocation check_c81e1785719e_4 x = .yes ∧ x.performed check_c81e1785719e_4.office check_c81e1785719e_4.matter = .no :=
  missing_iff _ _
example : tests check_c81e1785719e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第四条（节选）　市规划、土地、环境保护、林业、水务、工商、公安、综合行政执法等有关部门应当按照各自职责，共同做好白鹭公园的保护管理工作。
职责分工事项
-/
def check_0ceddbb4cf84_4 : Rule := ⟨.allocated, "市规划、土地、环境保护、林业、水务、工商、公安、综合行政执法等有关部门", "共同做好白鹭公园的保护管理工作"⟩
theorem rule_0ceddbb4cf84_4 (x : Record) :
    assess check_0ceddbb4cf84_4 x = .missing ↔
      x.inScope check_0ceddbb4cf84_4.office check_0ceddbb4cf84_4.matter = .yes ∧
      allocation check_0ceddbb4cf84_4 x = .yes ∧ x.performed check_0ceddbb4cf84_4.office check_0ceddbb4cf84_4.matter = .no :=
  missing_iff _ _
example : tests check_0ceddbb4cf84_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第五条（节选）　市环境卫生主管部门负责全市餐厨垃圾的监督管理工作。
直接负责事项
-/
def check_fcd175a53953_5 : Rule := ⟨.direct, "市环境卫生主管部门", "全市餐厨垃圾的监督管理工作"⟩
theorem rule_fcd175a53953_5 (x : Record) :
    assess check_fcd175a53953_5 x = .missing ↔
      x.inScope check_fcd175a53953_5.office check_fcd175a53953_5.matter = .yes ∧
      allocation check_fcd175a53953_5 x = .yes ∧ x.performed check_fcd175a53953_5.office check_fcd175a53953_5.matter = .no :=
  missing_iff _ _
example : tests check_fcd175a53953_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第六条（节选）　住房和城乡建设、综合行政执法、市场监督管理、自然资源和规划等部门在各自职责范围内，做好餐饮业油烟污染防治监督管理工作。
职责分工事项
-/
def check_314e030b4cd6_6 : Rule := ⟨.allocated, "住房和城乡建设、综合行政执法、市场监督管理、自然资源和规划等部门", "做好餐饮业油烟污染防治监督管理工作"⟩
theorem rule_314e030b4cd6_6 (x : Record) :
    assess check_314e030b4cd6_6 x = .missing ↔
      x.inScope check_314e030b4cd6_6.office check_314e030b4cd6_6.matter = .yes ∧
      allocation check_314e030b4cd6_6 x = .yes ∧ x.performed check_314e030b4cd6_6.office check_314e030b4cd6_6.matter = .no :=
  missing_iff _ _
example : tests check_314e030b4cd6_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
