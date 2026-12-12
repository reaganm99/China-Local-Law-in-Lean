import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第五条（节选）　市、县级市（区）物业管理主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_b8e68550ffb2_5 : Rule := ⟨.direct, "市、县级市（区）物业管理主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_b8e68550ffb2_5 (x : Record) :
    assess check_b8e68550ffb2_5 x = .missing ↔
      x.inScope check_b8e68550ffb2_5.office check_b8e68550ffb2_5.matter = .yes ∧
      allocation check_b8e68550ffb2_5 x = .yes ∧ x.performed check_b8e68550ffb2_5.office check_b8e68550ffb2_5.matter = .no :=
  missing_iff _ _
example : tests check_b8e68550ffb2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第六条（节选）　工业和信息化主管部门负责规划、实施、协调、推动智能制造发展工作。
直接负责事项
-/
def check_d736eb92c986_6 : Rule := ⟨.direct, "工业和信息化主管部门", "规划、实施、协调、推动智能制造发展工作"⟩
theorem rule_d736eb92c986_6 (x : Record) :
    assess check_d736eb92c986_6 x = .missing ↔
      x.inScope check_d736eb92c986_6.office check_d736eb92c986_6.matter = .yes ∧
      allocation check_d736eb92c986_6 x = .yes ∧ x.performed check_d736eb92c986_6.office check_d736eb92c986_6.matter = .no :=
  missing_iff _ _
example : tests check_d736eb92c986_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第六条（节选）　市、县级市（区）交通运输主管部门负责本行政区域内公共汽车客运的监督管理工作。
直接负责事项
-/
def check_f610e5a9c0ba_6 : Rule := ⟨.direct, "市、县级市（区）交通运输主管部门", "本行政区域内公共汽车客运的监督管理工作"⟩
theorem rule_f610e5a9c0ba_6 (x : Record) :
    assess check_f610e5a9c0ba_6 x = .missing ↔
      x.inScope check_f610e5a9c0ba_6.office check_f610e5a9c0ba_6.matter = .yes ∧
      allocation check_f610e5a9c0ba_6 x = .yes ∧ x.performed check_f610e5a9c0ba_6.office check_f610e5a9c0ba_6.matter = .no :=
  missing_iff _ _
example : tests check_f610e5a9c0ba_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十二条（节选）　常务委员会法制工作委员会负责组织编制立法规划和拟订年度立法计划。
直接负责事项
-/
def check_35f278c2ae71_12 : Rule := ⟨.direct, "常务委员会法制工作委员会", "组织编制立法规划和拟订年度立法计划"⟩
theorem rule_35f278c2ae71_12 (x : Record) :
    assess check_35f278c2ae71_12 x = .missing ↔
      x.inScope check_35f278c2ae71_12.office check_35f278c2ae71_12.matter = .yes ∧
      allocation check_35f278c2ae71_12 x = .yes ∧ x.performed check_35f278c2ae71_12.office check_35f278c2ae71_12.matter = .no :=
  missing_iff _ _
example : tests check_35f278c2ae71_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四条（节选）　市人民政府负责本市历史文化名城的保护和监督管理工作。
直接负责事项
-/
def check_b939f66f4944_4 : Rule := ⟨.direct, "市人民政府", "本市历史文化名城的保护和监督管理工作"⟩
theorem rule_b939f66f4944_4 (x : Record) :
    assess check_b939f66f4944_4 x = .missing ↔
      x.inScope check_b939f66f4944_4.office check_b939f66f4944_4.matter = .yes ∧
      allocation check_b939f66f4944_4 x = .yes ∧ x.performed check_b939f66f4944_4.office check_b939f66f4944_4.matter = .no :=
  missing_iff _ _
example : tests check_b939f66f4944_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五条（节选）　发改、经信、教育、科技、公安、民政、财政、国土、建设、交通、水利、文化、环保、房管、园林、城管、地方志、旅游、宗教、民防等有关部门按照各自职责，做好历史文化名城保护相关工作。
职责分工事项
-/
def check_b939f66f4944_5 : Rule := ⟨.allocated, "发改、经信、教育、科技、公安、民政、财政、国土、建设、交通、水利、文化、环保、房管、园林、城管、地方志、旅游、宗教、民防等有关部门", "做好历史文化名城保护相关工作"⟩
theorem rule_b939f66f4944_5 (x : Record) :
    assess check_b939f66f4944_5 x = .missing ↔
      x.inScope check_b939f66f4944_5.office check_b939f66f4944_5.matter = .yes ∧
      allocation check_b939f66f4944_5 x = .yes ∧ x.performed check_b939f66f4944_5.office check_b939f66f4944_5.matter = .no :=
  missing_iff _ _
example : tests check_b939f66f4944_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第五条（节选）　市城市绿化主管部门负责全市的城市绿化工作；
直接负责事项
-/
def check_262b98132db9_5 : Rule := ⟨.direct, "市城市绿化主管部门", "全市的城市绿化工作"⟩
theorem rule_262b98132db9_5 (x : Record) :
    assess check_262b98132db9_5 x = .missing ↔
      x.inScope check_262b98132db9_5.office check_262b98132db9_5.matter = .yes ∧
      allocation check_262b98132db9_5 x = .yes ∧ x.performed check_262b98132db9_5.office check_262b98132db9_5.matter = .no :=
  missing_iff _ _
example : tests check_262b98132db9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第五条（节选）　天目湖保护范围内的镇人民政府负责所辖区域内天目湖保护的具体工作。
直接负责事项
-/
def check_766cd8f4d8c7_5 : Rule := ⟨.direct, "天目湖保护范围内的镇人民政府", "所辖区域内天目湖保护的具体工作"⟩
theorem rule_766cd8f4d8c7_5 (x : Record) :
    assess check_766cd8f4d8c7_5 x = .missing ↔
      x.inScope check_766cd8f4d8c7_5.office check_766cd8f4d8c7_5.matter = .yes ∧
      allocation check_766cd8f4d8c7_5 x = .yes ∧ x.performed check_766cd8f4d8c7_5.office check_766cd8f4d8c7_5.matter = .no :=
  missing_iff _ _
example : tests check_766cd8f4d8c7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第六条（节选）　住房城乡建设主管部门负责指导和监督社区养老服务设施建设。
直接负责事项
-/
def check_6849e1409f67_6 : Rule := ⟨.direct, "住房城乡建设主管部门", "指导和监督社区养老服务设施建设"⟩
theorem rule_6849e1409f67_6 (x : Record) :
    assess check_6849e1409f67_6 x = .missing ↔
      x.inScope check_6849e1409f67_6.office check_6849e1409f67_6.matter = .yes ∧
      allocation check_6849e1409f67_6 x = .yes ∧ x.performed check_6849e1409f67_6.office check_6849e1409f67_6.matter = .no :=
  missing_iff _ _
example : tests check_6849e1409f67_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第五条（节选）　发展改革、民政、自然资源和规划、城市管理、水行政、应急管理、数据、市场监督管理等部门按照各自职责，做好居民住宅区消防安全相关工作。
职责分工事项
-/
def check_245a87d91a38_5 : Rule := ⟨.allocated, "发展改革、民政、自然资源和规划、城市管理、水行政、应急管理、数据、市场监督管理等部门", "做好居民住宅区消防安全相关工作"⟩
theorem rule_245a87d91a38_5 (x : Record) :
    assess check_245a87d91a38_5 x = .missing ↔
      x.inScope check_245a87d91a38_5.office check_245a87d91a38_5.matter = .yes ∧
      allocation check_245a87d91a38_5 x = .yes ∧ x.performed check_245a87d91a38_5.office check_245a87d91a38_5.matter = .no :=
  missing_iff _ _
example : tests check_245a87d91a38_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第五条（节选）　工业和信息化主管部门负责规划、实施、协调、推动新能源产业发展工作。
直接负责事项
-/
def check_5e1a84009411_5 : Rule := ⟨.direct, "工业和信息化主管部门", "规划、实施、协调、推动新能源产业发展工作"⟩
theorem rule_5e1a84009411_5 (x : Record) :
    assess check_5e1a84009411_5 x = .missing ↔
      x.inScope check_5e1a84009411_5.office check_5e1a84009411_5.matter = .yes ∧
      allocation check_5e1a84009411_5 x = .yes ∧ x.performed check_5e1a84009411_5.office check_5e1a84009411_5.matter = .no :=
  missing_iff _ _
example : tests check_5e1a84009411_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第五条（节选）　旅游主管部门负责本行政区域内旅游业的指导协调、公共服务、宣传推广和监督管理等工作。
直接负责事项
-/
def check_e3a47bcb1548_5 : Rule := ⟨.direct, "旅游主管部门", "本行政区域内旅游业的指导协调、公共服务、宣传推广和监督管理等工作"⟩
theorem rule_e3a47bcb1548_5 (x : Record) :
    assess check_e3a47bcb1548_5 x = .missing ↔
      x.inScope check_e3a47bcb1548_5.office check_e3a47bcb1548_5.matter = .yes ∧
      allocation check_e3a47bcb1548_5 x = .yes ∧ x.performed check_e3a47bcb1548_5.office check_e3a47bcb1548_5.matter = .no :=
  missing_iff _ _
example : tests check_e3a47bcb1548_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第五条（节选）　市、天宁区文化主管部门负责焦溪古镇文化遗产保护的监督管理工作。
直接负责事项
-/
def check_26eddc1a7457_5 : Rule := ⟨.direct, "市、天宁区文化主管部门", "焦溪古镇文化遗产保护的监督管理工作"⟩
theorem rule_26eddc1a7457_5 (x : Record) :
    assess check_26eddc1a7457_5 x = .missing ↔
      x.inScope check_26eddc1a7457_5.office check_26eddc1a7457_5.matter = .yes ∧
      allocation check_26eddc1a7457_5 x = .yes ∧ x.performed check_26eddc1a7457_5.office check_26eddc1a7457_5.matter = .no :=
  missing_iff _ _
example : tests check_26eddc1a7457_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第六条（节选）　物业管理主管部门负责督促指导物业服务企业开展生活垃圾分类工作。
直接负责事项
-/
def check_677d81819e91_6 : Rule := ⟨.direct, "物业管理主管部门", "督促指导物业服务企业开展生活垃圾分类工作"⟩
theorem rule_677d81819e91_6 (x : Record) :
    assess check_677d81819e91_6 x = .missing ↔
      x.inScope check_677d81819e91_6.office check_677d81819e91_6.matter = .yes ∧
      allocation check_677d81819e91_6 x = .yes ∧ x.performed check_677d81819e91_6.office check_677d81819e91_6.matter = .no :=
  missing_iff _ _
example : tests check_677d81819e91_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第五条（节选）　市、辖市（区）人民政府特种设备安全监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_31a59af7b458_5 : Rule := ⟨.direct, "市、辖市（区）人民政府特种设备安全监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_31a59af7b458_5 (x : Record) :
    assess check_31a59af7b458_5 x = .missing ↔
      x.inScope check_31a59af7b458_5.office check_31a59af7b458_5.matter = .yes ∧
      allocation check_31a59af7b458_5 x = .yes ∧ x.performed check_31a59af7b458_5.office check_31a59af7b458_5.matter = .no :=
  missing_iff _ _
example : tests check_31a59af7b458_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五条（节选）　科学技术主管部门负责科技创新工作的统筹协调、组织推进、服务保障和监督管理。
直接负责事项
-/
def check_b13862ed2e0b_5 : Rule := ⟨.direct, "科学技术主管部门", "科技创新工作的统筹协调、组织推进、服务保障和监督管理"⟩
theorem rule_b13862ed2e0b_5 (x : Record) :
    assess check_b13862ed2e0b_5 x = .missing ↔
      x.inScope check_b13862ed2e0b_5.office check_b13862ed2e0b_5.matter = .yes ∧
      allocation check_b13862ed2e0b_5 x = .yes ∧ x.performed check_b13862ed2e0b_5.office check_b13862ed2e0b_5.matter = .no :=
  missing_iff _ _
example : tests check_b13862ed2e0b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第六条（节选）　市应急管理部门负责组织实施本规定。
直接负责事项
-/
def check_ea3d823dac28_6 : Rule := ⟨.direct, "市应急管理部门", "组织实施本规定"⟩
theorem rule_ea3d823dac28_6 (x : Record) :
    assess check_ea3d823dac28_6 x = .missing ↔
      x.inScope check_ea3d823dac28_6.office check_ea3d823dac28_6.matter = .yes ∧
      allocation check_ea3d823dac28_6 x = .yes ∧ x.performed check_ea3d823dac28_6.office check_ea3d823dac28_6.matter = .no :=
  missing_iff _ _
example : tests check_ea3d823dac28_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第五条（节选）　市住房城乡建设主管部门负责轨道交通建设的监督管理工作。
直接负责事项
-/
def check_29712bb6cde3_5 : Rule := ⟨.direct, "市住房城乡建设主管部门", "轨道交通建设的监督管理工作"⟩
theorem rule_29712bb6cde3_5 (x : Record) :
    assess check_29712bb6cde3_5 x = .missing ↔
      x.inScope check_29712bb6cde3_5.office check_29712bb6cde3_5.matter = .yes ∧
      allocation check_29712bb6cde3_5 x = .yes ∧ x.performed check_29712bb6cde3_5.office check_29712bb6cde3_5.matter = .no :=
  missing_iff _ _
example : tests check_29712bb6cde3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五条（节选）　规划、建设、交通运输、发改、工信、教育、财政、卫健、生态环境、城市管理、农业农村、应急管理、市场监督管理等主管部门应当按照各自职责，做好道路交通安全管理相关工作。
职责分工事项
-/
def check_924585373bff_5 : Rule := ⟨.allocated, "规划、建设、交通运输、发改、工信、教育、财政、卫健、生态环境、城市管理、农业农村、应急管理、市场监督管理等主管部门", "做好道路交通安全管理相关工作"⟩
theorem rule_924585373bff_5 (x : Record) :
    assess check_924585373bff_5 x = .missing ↔
      x.inScope check_924585373bff_5.office check_924585373bff_5.matter = .yes ∧
      allocation check_924585373bff_5 x = .yes ∧ x.performed check_924585373bff_5.office check_924585373bff_5.matter = .no :=
  missing_iff _ _
example : tests check_924585373bff_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第六条（节选）　文化旅游主管部门负责锡剧保护、传承的组织协调、监督管理等工作。
直接负责事项
-/
def check_ed37d0668b9d_6 : Rule := ⟨.direct, "文化旅游主管部门", "锡剧保护、传承的组织协调、监督管理等工作"⟩
theorem rule_ed37d0668b9d_6 (x : Record) :
    assess check_ed37d0668b9d_6 x = .missing ↔
      x.inScope check_ed37d0668b9d_6.office check_ed37d0668b9d_6.matter = .yes ∧
      allocation check_ed37d0668b9d_6 x = .yes ∧ x.performed check_ed37d0668b9d_6.office check_ed37d0668b9d_6.matter = .no :=
  missing_iff _ _
example : tests check_ed37d0668b9d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
