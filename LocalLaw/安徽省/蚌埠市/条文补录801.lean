import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四条（节选）　蚌埠高新技术产业开发区、蚌埠经济开发区管理机构应当在各自职责范围内依法做好住宅物业管理相关工作。
职责分工事项
-/
def check_95f0f617c283_4 : Rule := ⟨.allocated, "蚌埠高新技术产业开发区、蚌埠经济开发区管理机构", "依法做好住宅物业管理相关工作"⟩
theorem rule_95f0f617c283_4 (x : Record) :
    assess check_95f0f617c283_4 x = .missing ↔
      x.inScope check_95f0f617c283_4.office check_95f0f617c283_4.matter = .yes ∧
      allocation check_95f0f617c283_4 x = .yes ∧ x.performed check_95f0f617c283_4.office check_95f0f617c283_4.matter = .no :=
  missing_iff _ _
example : tests check_95f0f617c283_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第五条（节选）　市科技部门负责智能传感产业发展的统筹、协调、推进和科技创新、成果转化等工作。
直接负责事项
-/
def check_7617de8bee8e_5 : Rule := ⟨.direct, "市科技部门", "智能传感产业发展的统筹、协调、推进和科技创新、成果转化等工作"⟩
theorem rule_7617de8bee8e_5 (x : Record) :
    assess check_7617de8bee8e_5 x = .missing ↔
      x.inScope check_7617de8bee8e_5.office check_7617de8bee8e_5.matter = .yes ∧
      allocation check_7617de8bee8e_5 x = .yes ∧ x.performed check_7617de8bee8e_5.office check_7617de8bee8e_5.matter = .no :=
  missing_iff _ _
example : tests check_7617de8bee8e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第六条（节选）　市、县、区人民政府住房和城乡建设管理部门负责建筑物配建停车设施和独立规划的公共停车设施建设的监督管理。
直接负责事项
-/
def check_ee42c72bc1f9_6 : Rule := ⟨.direct, "市、县、区人民政府住房和城乡建设管理部门", "建筑物配建停车设施和独立规划的公共停车设施建设的监督管理"⟩
theorem rule_ee42c72bc1f9_6 (x : Record) :
    assess check_ee42c72bc1f9_6 x = .missing ↔
      x.inScope check_ee42c72bc1f9_6.office check_ee42c72bc1f9_6.matter = .yes ∧
      allocation check_ee42c72bc1f9_6 x = .yes ∧ x.performed check_ee42c72bc1f9_6.office check_ee42c72bc1f9_6.matter = .no :=
  missing_iff _ _
example : tests check_ee42c72bc1f9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第六条（节选）　城市管理部门负责指导、监督公共场所设置犬只禁入标识；
直接负责事项
-/
def check_43cdc5e12ee2_6 : Rule := ⟨.direct, "城市管理部门", "指导、监督公共场所设置犬只禁入标识"⟩
theorem rule_43cdc5e12ee2_6 (x : Record) :
    assess check_43cdc5e12ee2_6 x = .missing ↔
      x.inScope check_43cdc5e12ee2_6.office check_43cdc5e12ee2_6.matter = .yes ∧
      allocation check_43cdc5e12ee2_6 x = .yes ∧ x.performed check_43cdc5e12ee2_6.office check_43cdc5e12ee2_6.matter = .no :=
  missing_iff _ _
example : tests check_43cdc5e12ee2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文节选
第五条（节选）　农业农村部门负责农药包装废弃物产生情况的调查监测和农药包装废弃物回收处置的监督管理。
直接负责事项
-/
def check_2746e1b58431_5 : Rule := ⟨.direct, "农业农村部门", "农药包装废弃物产生情况的调查监测和农药包装废弃物回收处置的监督管理"⟩
theorem rule_2746e1b58431_5 (x : Record) :
    assess check_2746e1b58431_5 x = .missing ↔
      x.inScope check_2746e1b58431_5.office check_2746e1b58431_5.matter = .yes ∧
      allocation check_2746e1b58431_5 x = .yes ∧ x.performed check_2746e1b58431_5.office check_2746e1b58431_5.matter = .no :=
  missing_iff _ _
example : tests check_2746e1b58431_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第五条（节选）　市、县、区人民政府卫生健康和生态环境部门按照各自职责对医疗废物收集、贮存、运输、处置活动中的疾病传播和环境污染防治工作实施统一监督管理。
职责分工事项
-/
def check_9a7985cd02ea_5 : Rule := ⟨.allocated, "市、县、区人民政府卫生健康和生态环境部门", "对医疗废物收集、贮存、运输、处置活动中的疾病传播和环境污染防治工作实施统一监督管理"⟩
theorem rule_9a7985cd02ea_5 (x : Record) :
    assess check_9a7985cd02ea_5 x = .missing ↔
      x.inScope check_9a7985cd02ea_5.office check_9a7985cd02ea_5.matter = .yes ∧
      allocation check_9a7985cd02ea_5 x = .yes ∧ x.performed check_9a7985cd02ea_5.office check_9a7985cd02ea_5.matter = .no :=
  missing_iff _ _
example : tests check_9a7985cd02ea_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第七条（节选）　发展改革部门负责生活垃圾处理设施建设项目的备案、核准和审批工作。
直接负责事项
-/
def check_d3ef94b8b963_7 : Rule := ⟨.direct, "发展改革部门", "生活垃圾处理设施建设项目的备案、核准和审批工作"⟩
theorem rule_d3ef94b8b963_7 (x : Record) :
    assess check_d3ef94b8b963_7 x = .missing ↔
      x.inScope check_d3ef94b8b963_7.office check_d3ef94b8b963_7.matter = .yes ∧
      allocation check_d3ef94b8b963_7 x = .yes ∧ x.performed check_d3ef94b8b963_7.office check_d3ef94b8b963_7.matter = .no :=
  missing_iff _ _
example : tests check_d3ef94b8b963_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第三条（节选）　县区城市管理行政执法部门负责本辖区城市管理综合行政执法工作。
直接负责事项
-/
def check_4f39c0c07268_3 : Rule := ⟨.direct, "县区城市管理行政执法部门", "本辖区城市管理综合行政执法工作"⟩
theorem rule_4f39c0c07268_3 (x : Record) :
    assess check_4f39c0c07268_3 x = .missing ↔
      x.inScope check_4f39c0c07268_3.office check_4f39c0c07268_3.matter = .yes ∧
      allocation check_4f39c0c07268_3 x = .yes ∧ x.performed check_4f39c0c07268_3.office check_4f39c0c07268_3.matter = .no :=
  missing_iff _ _
example : tests check_4f39c0c07268_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第十九条（节选）　县（区）人民政府负责摊点群的规划工作。
直接负责事项
-/
def check_06a49b6dc57f_19 : Rule := ⟨.direct, "县（区）人民政府", "摊点群的规划工作"⟩
theorem rule_06a49b6dc57f_19 (x : Record) :
    assess check_06a49b6dc57f_19 x = .missing ↔
      x.inScope check_06a49b6dc57f_19.office check_06a49b6dc57f_19.matter = .yes ∧
      allocation check_06a49b6dc57f_19 x = .yes ∧ x.performed check_06a49b6dc57f_19.office check_06a49b6dc57f_19.matter = .no :=
  missing_iff _ _
example : tests check_06a49b6dc57f_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第四条（节选）　城乡规划、住房和城乡建设、国土资源、财政、农林、环保、水利、交通运输、公安等部门按照各自的职责，做好城镇绿化的相关工作。
职责分工事项
-/
def check_28538618fb8a_4 : Rule := ⟨.allocated, "城乡规划、住房和城乡建设、国土资源、财政、农林、环保、水利、交通运输、公安等部门", "做好城镇绿化的相关工作"⟩
theorem rule_28538618fb8a_4 (x : Record) :
    assess check_28538618fb8a_4 x = .missing ↔
      x.inScope check_28538618fb8a_4.office check_28538618fb8a_4.matter = .yes ∧
      allocation check_28538618fb8a_4 x = .yes ∧ x.performed check_28538618fb8a_4.office check_28538618fb8a_4.matter = .no :=
  missing_iff _ _
example : tests check_28538618fb8a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第四条（节选）　市开发区管理机构负责其管辖范围内的文明行为促进工作。
直接负责事项
-/
def check_21fdee3ac3dc_4 : Rule := ⟨.direct, "市开发区管理机构", "其管辖范围内的文明行为促进工作"⟩
theorem rule_21fdee3ac3dc_4 (x : Record) :
    assess check_21fdee3ac3dc_4 x = .missing ↔
      x.inScope check_21fdee3ac3dc_4.office check_21fdee3ac3dc_4.matter = .yes ∧
      allocation check_21fdee3ac3dc_4 x = .yes ∧ x.performed check_21fdee3ac3dc_4.office check_21fdee3ac3dc_4.matter = .no :=
  missing_iff _ _
example : tests check_21fdee3ac3dc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第四条（节选）　公安机关交通管理部门负责电动自行车登记、道路范围内停放、通行等交通安全管理工作。
直接负责事项
-/
def check_e43c8de0c809_4 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车登记、道路范围内停放、通行等交通安全管理工作"⟩
theorem rule_e43c8de0c809_4 (x : Record) :
    assess check_e43c8de0c809_4 x = .missing ↔
      x.inScope check_e43c8de0c809_4.office check_e43c8de0c809_4.matter = .yes ∧
      allocation check_e43c8de0c809_4 x = .yes ∧ x.performed check_e43c8de0c809_4.office check_e43c8de0c809_4.matter = .no :=
  missing_iff _ _
example : tests check_e43c8de0c809_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第四条（节选）　坚持政府主导、部门负责、社会参与的原则；
直接负责事项
-/
def check_c1217b4f2188_4 : Rule := ⟨.direct, "坚持政府主导、部门", "、社会参与的原则"⟩
theorem rule_c1217b4f2188_4 (x : Record) :
    assess check_c1217b4f2188_4 x = .missing ↔
      x.inScope check_c1217b4f2188_4.office check_c1217b4f2188_4.matter = .yes ∧
      allocation check_c1217b4f2188_4 x = .yes ∧ x.performed check_c1217b4f2188_4.office check_c1217b4f2188_4.matter = .no :=
  missing_iff _ _
example : tests check_c1217b4f2188_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第五条（节选）　市场监督管理部门负责对本行政区域内电梯安全实施监督管理。
直接负责事项
-/
def check_ec22b26bd359_5 : Rule := ⟨.direct, "市场监督管理部门", "对本行政区域内电梯安全实施监督管理"⟩
theorem rule_ec22b26bd359_5 (x : Record) :
    assess check_ec22b26bd359_5 x = .missing ↔
      x.inScope check_ec22b26bd359_5.office check_ec22b26bd359_5.matter = .yes ∧
      allocation check_ec22b26bd359_5 x = .yes ∧ x.performed check_ec22b26bd359_5.office check_ec22b26bd359_5.matter = .no :=
  missing_iff _ _
example : tests check_ec22b26bd359_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
