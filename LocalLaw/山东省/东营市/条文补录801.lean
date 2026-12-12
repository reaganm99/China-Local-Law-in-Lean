import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第五条（节选）　发展改革、教育、科学技术、工业和信息化、公安、财政、自然资源和规划、住房和城乡建设管理、交通运输、农业农村、商务、卫生健康等部门在各自职责范围内对危险废物污染防治工作实施监督管理。
职责分工事项
-/
def check_5c5dc70739f4_5 : Rule := ⟨.allocated, "发展改革、教育、科学技术、工业和信息化、公安、财政、自然资源和规划、住房和城乡建设管理、交通运输、农业农村、商务、卫生健康等部门", "对危险废物污染防治工作实施监督管理"⟩
theorem rule_5c5dc70739f4_5 (x : Record) :
    assess check_5c5dc70739f4_5 x = .missing ↔
      x.inScope check_5c5dc70739f4_5.office check_5c5dc70739f4_5.matter = .yes ∧
      allocation check_5c5dc70739f4_5 x = .yes ∧ x.performed check_5c5dc70739f4_5.office check_5c5dc70739f4_5.matter = .no :=
  missing_iff _ _
example : tests check_5c5dc70739f4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第四条（节选）　城市供水行政主管部门负责本行政区域内城市供水的监督管理工作。
直接负责事项
-/
def check_b2664fadfd5f_4 : Rule := ⟨.direct, "城市供水行政主管部门", "本行政区域内城市供水的监督管理工作"⟩
theorem rule_b2664fadfd5f_4 (x : Record) :
    assess check_b2664fadfd5f_4 x = .missing ↔
      x.inScope check_b2664fadfd5f_4.office check_b2664fadfd5f_4.matter = .yes ∧
      allocation check_b2664fadfd5f_4 x = .yes ∧ x.performed check_b2664fadfd5f_4.office check_b2664fadfd5f_4.matter = .no :=
  missing_iff _ _
example : tests check_b2664fadfd5f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第五条（节选）　市城镇容貌和环境卫生主管部门负责本市城镇容貌和环境卫生管理工作的组织、协调、指导和监督。
直接负责事项
-/
def check_3d281de1720f_5 : Rule := ⟨.direct, "市城镇容貌和环境卫生主管部门", "本市城镇容貌和环境卫生管理工作的组织、协调、指导和监督"⟩
theorem rule_3d281de1720f_5 (x : Record) :
    assess check_3d281de1720f_5 x = .missing ↔
      x.inScope check_3d281de1720f_5.office check_3d281de1720f_5.matter = .yes ∧
      allocation check_3d281de1720f_5 x = .yes ∧ x.performed check_3d281de1720f_5.office check_3d281de1720f_5.matter = .no :=
  missing_iff _ _
example : tests check_3d281de1720f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第五条（节选）　市、县（区）其他有关部门在各自职责范围内对大气污染防治工作实施监督管理。
职责分工事项
-/
def check_68710c08cc61_5 : Rule := ⟨.allocated, "市、县（区）其他有关部门", "对大气污染防治工作实施监督管理"⟩
theorem rule_68710c08cc61_5 (x : Record) :
    assess check_68710c08cc61_5 x = .missing ↔
      x.inScope check_68710c08cc61_5.office check_68710c08cc61_5.matter = .yes ∧
      allocation check_68710c08cc61_5 x = .yes ∧ x.performed check_68710c08cc61_5.office check_68710c08cc61_5.matter = .no :=
  missing_iff _ _
example : tests check_68710c08cc61_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第八条（节选）　市场监督管理、海关等部门在各自职责范围内对生产、销售、进口的油品、生物质成型燃料等能源和机动车船、非道路移动机械的燃料、发动机油、氮氧化物还原剂以及其他添加剂的质量实施监督管理。
职责分工事项
-/
def check_68710c08cc61_8 : Rule := ⟨.allocated, "市场监督管理、海关等部门", "对生产、销售、进口的油品、生物质成型燃料等能源和机动车船、非道路移动机械的燃料、发动机油、氮氧化物还原剂以及其他添加剂的质量实施监督管理"⟩
theorem rule_68710c08cc61_8 (x : Record) :
    assess check_68710c08cc61_8 x = .missing ↔
      x.inScope check_68710c08cc61_8.office check_68710c08cc61_8.matter = .yes ∧
      allocation check_68710c08cc61_8 x = .yes ∧ x.performed check_68710c08cc61_8.office check_68710c08cc61_8.matter = .no :=
  missing_iff _ _
example : tests check_68710c08cc61_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第十七条（节选）　市场监督管理部门负责销售不符合质量标准煤炭的查处工作。
直接负责事项
-/
def check_68710c08cc61_17 : Rule := ⟨.direct, "市场监督管理部门", "销售不符合质量标准煤炭的查处工作"⟩
theorem rule_68710c08cc61_17 (x : Record) :
    assess check_68710c08cc61_17 x = .missing ↔
      x.inScope check_68710c08cc61_17.office check_68710c08cc61_17.matter = .yes ∧
      allocation check_68710c08cc61_17 x = .yes ∧ x.performed check_68710c08cc61_17.office check_68710c08cc61_17.matter = .no :=
  missing_iff _ _
example : tests check_68710c08cc61_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第三十一条（节选）　住房城建管理部门负责在城市绿道建设中配套建设相关停车区域。
直接负责事项
-/
def check_e77ecc27275b_31 : Rule := ⟨.direct, "住房城建管理部门", "在城市绿道建设中配套建设相关停车区域"⟩
theorem rule_e77ecc27275b_31 (x : Record) :
    assess check_e77ecc27275b_31 x = .missing ↔
      x.inScope check_e77ecc27275b_31.office check_e77ecc27275b_31.matter = .yes ∧
      allocation check_e77ecc27275b_31 x = .yes ∧ x.performed check_e77ecc27275b_31.office check_e77ecc27275b_31.matter = .no :=
  missing_iff _ _
example : tests check_e77ecc27275b_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第六条（节选）　交通运输主管部门负责职责范围内海上交通运输行业的安全管理工作。
直接负责事项
-/
def check_2e3bed6c48d0_6 : Rule := ⟨.direct, "交通运输主管部门", "职责范围内海上交通运输行业的安全管理工作"⟩
theorem rule_2e3bed6c48d0_6 (x : Record) :
    assess check_2e3bed6c48d0_6 x = .missing ↔
      x.inScope check_2e3bed6c48d0_6.office check_2e3bed6c48d0_6.matter = .yes ∧
      allocation check_2e3bed6c48d0_6 x = .yes ∧ x.performed check_2e3bed6c48d0_6.office check_2e3bed6c48d0_6.matter = .no :=
  missing_iff _ _
example : tests check_2e3bed6c48d0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十五条（节选）　渔业渔政主管部门负责对休闲船舶从事海上垂钓活动实施监督管理。
直接负责事项
-/
def check_2e3bed6c48d0_25 : Rule := ⟨.direct, "渔业渔政主管部门", "对休闲船舶从事海上垂钓活动实施监督管理"⟩
theorem rule_2e3bed6c48d0_25 (x : Record) :
    assess check_2e3bed6c48d0_25 x = .missing ↔
      x.inScope check_2e3bed6c48d0_25.office check_2e3bed6c48d0_25.matter = .yes ∧
      allocation check_2e3bed6c48d0_25 x = .yes ∧ x.performed check_2e3bed6c48d0_25.office check_2e3bed6c48d0_25.matter = .no :=
  missing_iff _ _
example : tests check_2e3bed6c48d0_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第六条（节选）　海洋主管部门负责海岸带范围内海洋产业发展布局、海洋资源高效利用、海域使用管理、海洋生态修复、海洋预警监测及海洋灾害防治等工作；
直接负责事项
-/
def check_1613ce2759a8_6 : Rule := ⟨.direct, "海洋主管部门", "海岸带范围内海洋产业发展布局、海洋资源高效利用、海域使用管理、海洋生态修复、海洋预警监测及海洋灾害防治等工作"⟩
theorem rule_1613ce2759a8_6 (x : Record) :
    assess check_1613ce2759a8_6 x = .missing ↔
      x.inScope check_1613ce2759a8_6.office check_1613ce2759a8_6.matter = .yes ∧
      allocation check_1613ce2759a8_6 x = .yes ∧ x.performed check_1613ce2759a8_6.office check_1613ce2759a8_6.matter = .no :=
  missing_iff _ _
example : tests check_1613ce2759a8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第五条（节选）　行政审批服务部门负责生活垃圾分类涉及的政府投资项目审批和企业投资项目核准工作。
直接负责事项
-/
def check_6c99f1471f73_5 : Rule := ⟨.direct, "行政审批服务部门", "生活垃圾分类涉及的政府投资项目审批和企业投资项目核准工作"⟩
theorem rule_6c99f1471f73_5 (x : Record) :
    assess check_6c99f1471f73_5 x = .missing ↔
      x.inScope check_6c99f1471f73_5.office check_6c99f1471f73_5.matter = .yes ∧
      allocation check_6c99f1471f73_5 x = .yes ∧ x.performed check_6c99f1471f73_5.office check_6c99f1471f73_5.matter = .no :=
  missing_iff _ _
example : tests check_6c99f1471f73_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十一条（节选）　市、县（区）市场监督管理和有关部门应当按照各自职责，加强对过度包装的监督管理。
职责分工事项
-/
def check_6c99f1471f73_11 : Rule := ⟨.allocated, "市、县（区）市场监督管理和有关部门", "加强对过度包装的监督管理"⟩
theorem rule_6c99f1471f73_11 (x : Record) :
    assess check_6c99f1471f73_11 x = .missing ↔
      x.inScope check_6c99f1471f73_11.office check_6c99f1471f73_11.matter = .yes ∧
      allocation check_6c99f1471f73_11 x = .yes ∧ x.performed check_6c99f1471f73_11.office check_6c99f1471f73_11.matter = .no :=
  missing_iff _ _
example : tests check_6c99f1471f73_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第六条（节选）　水行政主管部门负责本行政区域内节水控水统一管理和监督工作。
直接负责事项
-/
def check_106482520aac_6 : Rule := ⟨.direct, "水行政主管部门", "本行政区域内节水控水统一管理和监督工作"⟩
theorem rule_106482520aac_6 (x : Record) :
    assess check_106482520aac_6 x = .missing ↔
      x.inScope check_106482520aac_6.office check_106482520aac_6.matter = .yes ∧
      allocation check_106482520aac_6 x = .yes ∧ x.performed check_106482520aac_6.office check_106482520aac_6.matter = .no :=
  missing_iff _ _
example : tests check_106482520aac_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
