import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第六条（节选）　市和区、县（市）人民政府应当按照国家营商环境评价体系的要求，发挥营商环境评价对优化营商环境的引领和督促作用，
依明示要求办理
-/
def check_1374f146715e_6 : Rule := ⟨"市和区、县（市）人民政府", .instruction, "按照国家营商环境评价体系的要求", "发挥营商环境评价对优化营商环境的引领和督促作用"⟩
theorem rule_1374f146715e_6 (e : Evidence) :
    review check_1374f146715e_6 e = .missing ↔ gap check_1374f146715e_6 e :=
  gap_iff check_1374f146715e_6 e
example : tests check_1374f146715e_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第七条（节选）　市和区、县（市）人民政府及其有关主管部门应当按照全面构建亲清统一的新型政商关系的要求，建立畅通有效的政企沟通机制，
依明示要求办理
-/
def check_1374f146715e_7 : Rule := ⟨"市和区、县（市）人民政府及其有关主管部门", .instruction, "按照全面构建亲清统一的新型政商关系的要求", "建立畅通有效的政企沟通机制"⟩
theorem rule_1374f146715e_7 (e : Evidence) :
    review check_1374f146715e_7 e = .missing ↔ gap check_1374f146715e_7 e :=
  gap_iff check_1374f146715e_7 e
example : tests check_1374f146715e_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第九条（节选）　市和区、县（市）人民政府在新建、改建、扩建广场、公园、公共绿地、沿河风光带等公共场所时，应当结合实际条件，配套建设全民健身路径、健身步道、登山道、自行车道等公共体育设施。
结合特定情况办理
-/
def check_e2642e249346_9 : Rule := ⟨"市和区、县（市）人民政府在新建、改建、扩建广场、公园、公共绿地、沿河风光带等公共场所时，", .consider, "结合实际条件", "配套建设全民健身路径、健身步道、登山道、自行车道等公共体育设施"⟩
theorem rule_e2642e249346_9 (e : Evidence) :
    review check_e2642e249346_9 e = .missing ↔ gap check_e2642e249346_9 e :=
  gap_iff check_e2642e249346_9 e
example : tests check_e2642e249346_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第十条（节选）　市和区、县（市）再生资源管理机构应当按照再生资源回收利用规划，统筹安排回收企业和网点布局，
依明示要求办理
-/
def check_66861cdfde92_10 : Rule := ⟨"市和区、县（市）再生资源管理机构", .instruction, "按照再生资源回收利用规划", "统筹安排回收企业和网点布局"⟩
theorem rule_66861cdfde92_10 (e : Evidence) :
    review check_66861cdfde92_10 e = .missing ↔ gap check_66861cdfde92_10 e :=
  gap_iff check_66861cdfde92_10 e
example : tests check_66861cdfde92_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第六条（节选）　市和区、县（市）人民政府应当根据农田水利规划，保障农田水利设施建设用地需求。
依明示要求办理
-/
def check_3bf5821a4a0a_6 : Rule := ⟨"市和区、县（市）人民政府", .instruction, "根据农田水利规划", "保障农田水利设施建设用地需求"⟩
theorem rule_3bf5821a4a0a_6 (e : Evidence) :
    review check_3bf5821a4a0a_6 e = .missing ↔ gap check_3bf5821a4a0a_6 e :=
  gap_iff check_3bf5821a4a0a_6 e
example : tests check_3bf5821a4a0a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四十五条（节选）　地铁建设、运营发生突发事件，市人民政府相关部门、所在地人民政府以及供电、供水、排水、通信等单位，应当按照地铁突发事件应急预案的规定，进行应急保障和抢险救援，
依明示要求办理
-/
def check_7cf88e5d32b3_45 : Rule := ⟨"地铁建设、运营发生突发事件，市人民政府相关部门、所在地人民政府以及供电、供水、排水、通信等单位，", .instruction, "按照地铁突发事件应急预案的规定", "进行应急保障和抢险救援"⟩
theorem rule_7cf88e5d32b3_45 (e : Evidence) :
    review check_7cf88e5d32b3_45 e = .missing ↔ gap check_7cf88e5d32b3_45 e :=
  gap_iff check_7cf88e5d32b3_45 e
example : tests check_7cf88e5d32b3_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十七条（节选）　城市、镇总体规划、乡规划的组织编制机关，应当根据社会经济发展的具体情况，组织有关部门和专家依法对规划实施情况进行评估，
根据实际情况办理
-/
def check_3b41a35a9a30_27 : Rule := ⟨"城市、镇总体规划、乡规划的组织编制机关，", .circumstance, "根据社会经济发展的具体情况", "组织有关部门和专家依法对规划实施情况进行评估"⟩
theorem rule_3b41a35a9a30_27 (e : Evidence) :
    review check_3b41a35a9a30_27 e = .missing ↔ gap check_3b41a35a9a30_27 e :=
  gap_iff check_3b41a35a9a30_27 e
example : tests check_3b41a35a9a30_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十五条（节选）　再生资源回收经营者应当按照市容管理要求，加强经营场所管理。
依明示要求办理
-/
def check_2f130a0cf90e_25 : Rule := ⟨"再生资源回收经营者", .instruction, "按照市容管理要求", "加强经营场所管理"⟩
theorem rule_2f130a0cf90e_25 (e : Evidence) :
    review check_2f130a0cf90e_25 e = .missing ↔ gap check_2f130a0cf90e_25 e :=
  gap_iff check_2f130a0cf90e_25 e
example : tests check_2f130a0cf90e_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十七条（节选）　市城建档案馆和区、县（市）城建档案馆（室）应当按照国家有关规定，定期公布开放城建档案的目录，
依明示要求办理
-/
def check_0567c9cbefc0_27 : Rule := ⟨"市城建档案馆和区、县（市）城建档案馆（室）", .instruction, "按照国家有关规定", "定期公布开放城建档案的目录"⟩
theorem rule_0567c9cbefc0_27 (e : Evidence) :
    review check_0567c9cbefc0_27 e = .missing ↔ gap check_0567c9cbefc0_27 e :=
  gap_iff check_0567c9cbefc0_27 e
example : tests check_0567c9cbefc0_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第四条（节选）　建设、规划、房产、环保、水利等有关部门，应当按照职责分工，做好城市排水的有关工作。
依明示要求办理
-/
def check_e391dbe112de_4 : Rule := ⟨"建设、规划、房产、环保、水利等有关部门，", .instruction, "按照职责分工", "做好城市排水的有关工作"⟩
theorem rule_e391dbe112de_4 (e : Evidence) :
    review check_e391dbe112de_4 e = .missing ↔ gap check_e391dbe112de_4 e :=
  gap_iff check_e391dbe112de_4 e
example : tests check_e391dbe112de_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十三条（节选）　市和区、县（市）人民政府应当结合人口规模和服务保障范围,围绕居民多元化需求，统筹推进城市社区商业、教育、医疗、养老、托幼、文化、体育、市政公用等服务设施的建设与改造，
结合特定情况办理
-/
def check_d4a0d6f40023_13 : Rule := ⟨"市和区、县（市）人民政府", .consider, "结合人口规模和服务保障范围,围绕居民多元化需求", "统筹推进城市社区商业、教育、医疗、养老、托幼、文化、体育、市政公用等服务设施的建设与改造"⟩
theorem rule_d4a0d6f40023_13 (e : Evidence) :
    review check_d4a0d6f40023_13 e = .missing ↔ gap check_d4a0d6f40023_13 e :=
  gap_iff check_d4a0d6f40023_13 e
example : tests check_d4a0d6f40023_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第五条（节选）　发展改革、自然资源、财政、生态环境、城乡建设、房产、市场监督管理、工业和信息化、交通、水务等有关主管部门，应当按照各自职责，依法做好城市绿化的相关工作。
依明示要求办理
-/
def check_a1efe5e31b9a_5 : Rule := ⟨"发展改革、自然资源、财政、生态环境、城乡建设、房产、市场监督管理、工业和信息化、交通、水务等有关主管部门，", .instruction, "按照各自职责", "依法做好城市绿化的相关工作"⟩
theorem rule_a1efe5e31b9a_5 (e : Evidence) :
    review check_a1efe5e31b9a_5 e = .missing ↔ gap check_a1efe5e31b9a_5 e :=
  gap_iff check_a1efe5e31b9a_5 e
example : tests check_a1efe5e31b9a_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第十条（节选）　市和区、县（市）人民政府应当根据国家、省大气污染防治要求，及时编制大气环境质量限期达标规划，
依明示要求办理
-/
def check_98dd6e7f29af_10 : Rule := ⟨"市和区、县（市）人民政府", .instruction, "根据国家、省大气污染防治要求", "及时编制大气环境质量限期达标规划"⟩
theorem rule_98dd6e7f29af_10 (e : Evidence) :
    review check_98dd6e7f29af_10 e = .missing ↔ gap check_98dd6e7f29af_10 e :=
  gap_iff check_98dd6e7f29af_10 e
example : tests check_98dd6e7f29af_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第六条（节选）　市和区、县（市）人民政府应当根据妇女工作的实际需要，依法安排妇女权益保障工作经费，
根据实际情况办理
-/
def check_6c9e04c59817_6 : Rule := ⟨"市和区、县（市）人民政府", .circumstance, "根据妇女工作的实际需要", "依法安排妇女权益保障工作经费"⟩
theorem rule_6c9e04c59817_6 (e : Evidence) :
    review check_6c9e04c59817_6 e = .missing ↔ gap check_6c9e04c59817_6 e :=
  gap_iff check_6c9e04c59817_6 e
example : tests check_6c9e04c59817_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十四条（节选）　用人单位应当根据女职工的需要，设立女职工更衣室，
根据实际情况办理
-/
def check_6c9e04c59817_14 : Rule := ⟨"用人单位", .circumstance, "根据女职工的需要", "设立女职工更衣室"⟩
theorem rule_6c9e04c59817_14 (e : Evidence) :
    review check_6c9e04c59817_14 e = .missing ↔ gap check_6c9e04c59817_14 e :=
  gap_iff check_6c9e04c59817_14 e
example : tests check_6c9e04c59817_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第八条（节选）　开发建设城镇住宅小区时，应当根据规划条件，安排幼儿园建设用地，
根据实际情况办理
-/
def check_7cc8d1f1f843_8 : Rule := ⟨"开发建设城镇住宅小区时，", .circumstance, "根据规划条件", "安排幼儿园建设用地"⟩
theorem rule_7cc8d1f1f843_8 (e : Evidence) :
    review check_7cc8d1f1f843_8 e = .missing ↔ gap check_7cc8d1f1f843_8 e :=
  gap_iff check_7cc8d1f1f843_8 e
example : tests check_7cc8d1f1f843_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四条（节选）　平台经济等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，
根据实际情况办理
-/
def check_0d54bd2d8dd6_4 : Rule := ⟨"平台经济等新兴行业、领域的生产经营单位", .circumstance, "根据本行业、领域的特点", "建立健全并落实全员安全生产责任制"⟩
theorem rule_0d54bd2d8dd6_4 (e : Evidence) :
    review check_0d54bd2d8dd6_4 e = .missing ↔ gap check_0d54bd2d8dd6_4 e :=
  gap_iff check_0d54bd2d8dd6_4 e
example : tests check_0d54bd2d8dd6_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十四条（节选）　已建成的居住区应当按照每百户建筑面积不低于二十五平方米的标准，配套建设居家养老服务设施；
依明示要求办理
-/
def check_cc39fc899056_14 : Rule := ⟨"已建成的居住区", .instruction, "按照每百户建筑面积不低于二十五平方米的标准", "配套建设居家养老服务设施"⟩
theorem rule_cc39fc899056_14 (e : Evidence) :
    review check_cc39fc899056_14 e = .missing ↔ gap check_cc39fc899056_14 e :=
  gap_iff check_cc39fc899056_14 e
example : tests check_cc39fc899056_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第六条（节选）　市和区、县（市）人民政府应当根据所管辖的教育事业的规模，确定教育督导机构的编制，
根据实际情况办理
-/
def check_93e1e9685eff_6 : Rule := ⟨"市和区、县（市）人民政府", .circumstance, "根据所管辖的教育事业的规模", "确定教育督导机构的编制"⟩
theorem rule_93e1e9685eff_6 (e : Evidence) :
    review check_93e1e9685eff_6 e = .missing ↔ gap check_93e1e9685eff_6 e :=
  gap_iff check_93e1e9685eff_6 e
example : tests check_93e1e9685eff_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第五条（节选）　数据、网信、教育、科技、公安、财政、税务、民政、营商、人力资源和社会保障、交通运输、农业农村、商务、文旅广电、卫生健康、金融发展、市场监督管理、邮政等有关主管部门应当按照职责分工，做好促进数字经济发展的相关工作。
依明示要求办理
-/
def check_290cf068bc0e_5 : Rule := ⟨"数据、网信、教育、科技、公安、财政、税务、民政、营商、人力资源和社会保障、交通运输、农业农村、商务、文旅广电、卫生健康、金融发展、市场监督管理、邮政等有关主管部门", .instruction, "按照职责分工", "做好促进数字经济发展的相关工作"⟩
theorem rule_290cf068bc0e_5 (e : Evidence) :
    review check_290cf068bc0e_5 e = .missing ↔ gap check_290cf068bc0e_5 e :=
  gap_iff check_290cf068bc0e_5 e
example : tests check_290cf068bc0e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第八条（节选）　机关、企业事业单位、社会组织和公民应当结合自身实际，积极支持和参与文明行为促进工作。
结合特定情况办理
-/
def check_4d4d502c67ce_8 : Rule := ⟨"机关、企业事业单位、社会组织和公民", .consider, "结合自身实际", "积极支持和参与文明行为促进工作"⟩
theorem rule_4d4d502c67ce_8 (e : Evidence) :
    review check_4d4d502c67ce_8 e = .missing ↔ gap check_4d4d502c67ce_8 e :=
  gap_iff check_4d4d502c67ce_8 e
example : tests check_4d4d502c67ce_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十一条（节选）　市和区、县（市）自然资源主管部门应当根据林地保护利用专项规划，组织开展公益林地建设和重点区域生态修复等工作。
依明示要求办理
-/
def check_ea5a2d1917e1_11 : Rule := ⟨"市和区、县（市）自然资源主管部门", .instruction, "根据林地保护利用专项规划", "组织开展公益林地建设和重点区域生态修复等工作"⟩
theorem rule_ea5a2d1917e1_11 (e : Evidence) :
    review check_ea5a2d1917e1_11 e = .missing ↔ gap check_ea5a2d1917e1_11 e :=
  gap_iff check_ea5a2d1917e1_11 e
example : tests check_ea5a2d1917e1_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第七条（节选）　市和区、县（市）供热用热主管部门应当按照供热专项规划，制定供热设施建设和改造的年度计划，
依明示要求办理
-/
def check_8bc4ec1029c8_7 : Rule := ⟨"市和区、县（市）供热用热主管部门", .instruction, "按照供热专项规划", "制定供热设施建设和改造的年度计划"⟩
theorem rule_8bc4ec1029c8_7 (e : Evidence) :
    review check_8bc4ec1029c8_7 e = .missing ↔ gap check_8bc4ec1029c8_7 e :=
  gap_iff check_8bc4ec1029c8_7 e
example : tests check_8bc4ec1029c8_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十一条（节选）　市和区、县（市）气象主管机构应当按照有关规定，组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
依明示要求办理
-/
def check_2fdd046dfc54_11 : Rule := ⟨"市和区、县（市）气象主管机构", .instruction, "按照有关规定", "组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_2fdd046dfc54_11 (e : Evidence) :
    review check_2fdd046dfc54_11 e = .missing ↔ gap check_2fdd046dfc54_11 e :=
  gap_iff check_2fdd046dfc54_11 e
example : tests check_2fdd046dfc54_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十七条（节选）　市和区、县（市）人民政府、有关部门应当根据本地气象灾害发生情况，加强农村地区气象灾害预防、监测、信息传播等基础设施建设，
根据实际情况办理
-/
def check_2fdd046dfc54_17 : Rule := ⟨"市和区、县（市）人民政府、有关部门", .circumstance, "根据本地气象灾害发生情况", "加强农村地区气象灾害预防、监测、信息传播等基础设施建设"⟩
theorem rule_2fdd046dfc54_17 (e : Evidence) :
    review check_2fdd046dfc54_17 e = .missing ↔ gap check_2fdd046dfc54_17 e :=
  gap_iff check_2fdd046dfc54_17 e
example : tests check_2fdd046dfc54_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十六条（节选）　市和区、县（市）人民政府应当根据气象灾害防御的需要，建设应急移动气象灾害监测设施，
根据实际情况办理
-/
def check_2fdd046dfc54_26 : Rule := ⟨"市和区、县（市）人民政府", .circumstance, "根据气象灾害防御的需要", "建设应急移动气象灾害监测设施"⟩
theorem rule_2fdd046dfc54_26 (e : Evidence) :
    review check_2fdd046dfc54_26 e = .missing ↔ gap check_2fdd046dfc54_26 e :=
  gap_iff check_2fdd046dfc54_26 e
example : tests check_2fdd046dfc54_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当根据气象主管机构所属气象台站提供的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况，及时作出启动相应级别应急预案的决定，
根据实际情况办理
-/
def check_2fdd046dfc54_32 : Rule := ⟨"市和区、县（市）人民政府", .circumstance, "根据气象主管机构所属气象台站提供的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况", "及时作出启动相应级别应急预案的决定"⟩
theorem rule_2fdd046dfc54_32 (e : Evidence) :
    review check_2fdd046dfc54_32 e = .missing ↔ gap check_2fdd046dfc54_32 e :=
  gap_iff check_2fdd046dfc54_32 e
example : tests check_2fdd046dfc54_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十二条（节选）　未设立湿地公园、湿地保护小区的湿地，区、县（市）人民政府应当根据湿地的实际情况，采取必要措施，
根据实际情况办理
-/
def check_72b2a6ac4a80_22 : Rule := ⟨"未设立湿地公园、湿地保护小区的湿地，区、县（市）人民政府", .circumstance, "根据湿地的实际情况", "采取必要措施"⟩
theorem rule_72b2a6ac4a80_22 (e : Evidence) :
    review check_72b2a6ac4a80_22 e = .missing ↔ gap check_72b2a6ac4a80_22 e :=
  gap_iff check_72b2a6ac4a80_22 e
example : tests check_72b2a6ac4a80_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第六条（节选）　城乡建设、房产、应急、公安、教育、卫生健康、文旅广电、交通、商务等有关主管部门，应当按照各自职责，依法做好电梯安全管理的相关工作。
依明示要求办理
-/
def check_14b30ad9922a_6 : Rule := ⟨"城乡建设、房产、应急、公安、教育、卫生健康、文旅广电、交通、商务等有关主管部门，", .instruction, "按照各自职责", "依法做好电梯安全管理的相关工作"⟩
theorem rule_14b30ad9922a_6 (e : Evidence) :
    review check_14b30ad9922a_6 e = .missing ↔ gap check_14b30ad9922a_6 e :=
  gap_iff check_14b30ad9922a_6 e
example : tests check_14b30ad9922a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十七条（节选）　医院、公园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的经营管理单位，应当根据各自特点，开展面向公众的科普宣传。
根据实际情况办理
-/
def check_8911e70accc4_27 : Rule := ⟨"医院、公园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的经营管理单位，", .circumstance, "根据各自特点", "开展面向公众的科普宣传"⟩
theorem rule_8911e70accc4_27 (e : Evidence) :
    review check_8911e70accc4_27 e = .missing ↔ gap check_8911e70accc4_27 e :=
  gap_iff check_8911e70accc4_27 e
example : tests check_8911e70accc4_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
