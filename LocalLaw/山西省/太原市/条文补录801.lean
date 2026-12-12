import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第六条（节选）　政府有关部门在各自职责范围内，做好东西山绿化的相关工作。
职责分工事项
-/
def check_12753e8c963d_6 : Rule := ⟨.allocated, "政府有关部门", "做好东西山绿化的相关工作"⟩
theorem rule_12753e8c963d_6 (x : Record) :
    assess check_12753e8c963d_6 x = .missing ↔
      x.inScope check_12753e8c963d_6.office check_12753e8c963d_6.matter = .yes ∧
      allocation check_12753e8c963d_6 x = .yes ∧ x.performed check_12753e8c963d_6.office check_12753e8c963d_6.matter = .no :=
  missing_iff _ _
example : tests check_12753e8c963d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第五条（节选）　市、县（市、区）教育行政部门负责中小学校、幼儿园规划建设的组织实施工作。
直接负责事项
-/
def check_664e89766914_5 : Rule := ⟨.direct, "市、县（市、区）教育行政部门", "中小学校、幼儿园规划建设的组织实施工作"⟩
theorem rule_664e89766914_5 (x : Record) :
    assess check_664e89766914_5 x = .missing ↔
      x.inScope check_664e89766914_5.office check_664e89766914_5.matter = .yes ∧
      allocation check_664e89766914_5 x = .yes ∧ x.performed check_664e89766914_5.office check_664e89766914_5.matter = .no :=
  missing_iff _ _
example : tests check_664e89766914_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十八条（节选）　市人民政府有关部门负责城区范围内普通高中（含完全中学）和中等职业学校建设计划的组织实施工作。
直接负责事项
-/
def check_664e89766914_18 : Rule := ⟨.direct, "市人民政府有关部门", "城区范围内普通高中（含完全中学）和中等职业学校建设计划的组织实施工作"⟩
theorem rule_664e89766914_18 (x : Record) :
    assess check_664e89766914_18 x = .missing ↔
      x.inScope check_664e89766914_18.office check_664e89766914_18.matter = .yes ∧
      allocation check_664e89766914_18 x = .yes ∧ x.performed check_664e89766914_18.office check_664e89766914_18.matter = .no :=
  missing_iff _ _
example : tests check_664e89766914_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第三条（节选）　发改、经信、消防、财政、国土、环保、住建、城管、交通、规划、房产、园林、防震减灾、税务等部门依照各自职责做好人民防空工程的相关工作。
职责分工事项
-/
def check_3e9bd1489c3a_3 : Rule := ⟨.allocated, "发改、经信、消防、财政、国土、环保、住建、城管、交通、规划、房产、园林、防震减灾、税务等部门", "做好人民防空工程的相关工作"⟩
theorem rule_3e9bd1489c3a_3 (x : Record) :
    assess check_3e9bd1489c3a_3 x = .missing ↔
      x.inScope check_3e9bd1489c3a_3.office check_3e9bd1489c3a_3.matter = .yes ∧
      allocation check_3e9bd1489c3a_3 x = .yes ∧ x.performed check_3e9bd1489c3a_3.office check_3e9bd1489c3a_3.matter = .no :=
  missing_iff _ _
example : tests check_3e9bd1489c3a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第十六条（节选）　房产部门负责地下空间产权登记管理；
直接负责事项
-/
def check_3e9bd1489c3a_16 : Rule := ⟨.direct, "房产部门", "地下空间产权登记管理"⟩
theorem rule_3e9bd1489c3a_16 (x : Record) :
    assess check_3e9bd1489c3a_16 x = .missing ↔
      x.inScope check_3e9bd1489c3a_16.office check_3e9bd1489c3a_16.matter = .yes ∧
      allocation check_3e9bd1489c3a_16 x = .yes ∧ x.performed check_3e9bd1489c3a_16.office check_3e9bd1489c3a_16.matter = .no :=
  missing_iff _ _
example : tests check_3e9bd1489c3a_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五十条（节选）　市、县（市、区）人民政府公安、文化和旅游、卫生健康、应急管理、市场监督管理、体育、消防救援等部门和机构应当按照各自职责对本行政区域内的体育赛事、体育经营等活动进行联合监督管理。
职责分工事项
-/
def check_c7284fbcbe79_50 : Rule := ⟨.allocated, "市、县（市、区）人民政府公安、文化和旅游、卫生健康、应急管理、市场监督管理、体育、消防救援等部门和机构", "对本行政区域内的体育赛事、体育经营等活动进行联合监督管理"⟩
theorem rule_c7284fbcbe79_50 (x : Record) :
    assess check_c7284fbcbe79_50 x = .missing ↔
      x.inScope check_c7284fbcbe79_50.office check_c7284fbcbe79_50.matter = .yes ∧
      allocation check_c7284fbcbe79_50 x = .yes ∧ x.performed check_c7284fbcbe79_50.office check_c7284fbcbe79_50.matter = .no :=
  missing_iff _ _
example : tests check_c7284fbcbe79_50 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第五条（节选）　市、县（市、区）体育行政主管部门负责本行政区域内体育设施的监督和管理。
直接负责事项
-/
def check_4d6bf2d4a39f_5 : Rule := ⟨.direct, "市、县（市、区）体育行政主管部门", "本行政区域内体育设施的监督和管理"⟩
theorem rule_4d6bf2d4a39f_5 (x : Record) :
    assess check_4d6bf2d4a39f_5 x = .missing ↔
      x.inScope check_4d6bf2d4a39f_5.office check_4d6bf2d4a39f_5.matter = .yes ∧
      allocation check_4d6bf2d4a39f_5 x = .yes ∧ x.performed check_4d6bf2d4a39f_5.office check_4d6bf2d4a39f_5.matter = .no :=
  missing_iff _ _
example : tests check_4d6bf2d4a39f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第五条（节选）　市专利管理部门负责本市行政区域内专利转化工作的管理与监督。
直接负责事项
-/
def check_1a7ec86dc159_5 : Rule := ⟨.direct, "市专利管理部门", "本市行政区域内专利转化工作的管理与监督"⟩
theorem rule_1a7ec86dc159_5 (x : Record) :
    assess check_1a7ec86dc159_5 x = .missing ↔
      x.inScope check_1a7ec86dc159_5.office check_1a7ec86dc159_5.matter = .yes ∧
      allocation check_1a7ec86dc159_5 x = .yes ∧ x.performed check_1a7ec86dc159_5.office check_1a7ec86dc159_5.matter = .no :=
  missing_iff _ _
example : tests check_1a7ec86dc159_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第六条（节选）　市、县（市、区）文化行政部门负责本行政区域内促进文化产业发展的指导和监督管理工作。
直接负责事项
-/
def check_d51a232df57c_6 : Rule := ⟨.direct, "市、县（市、区）文化行政部门", "本行政区域内促进文化产业发展的指导和监督管理工作"⟩
theorem rule_d51a232df57c_6 (x : Record) :
    assess check_d51a232df57c_6 x = .missing ↔
      x.inScope check_d51a232df57c_6.office check_d51a232df57c_6.matter = .yes ∧
      allocation check_d51a232df57c_6 x = .yes ∧ x.performed check_d51a232df57c_6.office check_d51a232df57c_6.matter = .no :=
  missing_iff _ _
example : tests check_d51a232df57c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第五条（节选）　其他有关行政主管部门应当按照各自的职责，做好公园管理工作。
职责分工事项
-/
def check_22daefde6d10_5 : Rule := ⟨.allocated, "其他有关行政主管部门", "做好公园管理工作"⟩
theorem rule_22daefde6d10_5 (x : Record) :
    assess check_22daefde6d10_5 x = .missing ↔
      x.inScope check_22daefde6d10_5.office check_22daefde6d10_5.matter = .yes ∧
      allocation check_22daefde6d10_5 x = .yes ∧ x.performed check_22daefde6d10_5.office check_22daefde6d10_5.matter = .no :=
  missing_iff _ _
example : tests check_22daefde6d10_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第五条（节选）　迎泽区、杏花岭区、万柏林区、尖草坪区、古交市、阳曲县水行政主管部门负责本行政区域内兰村泉域水资源的保护和管理工作。
直接负责事项
-/
def check_d37420083469_5 : Rule := ⟨.direct, "迎泽区、杏花岭区、万柏林区、尖草坪区、古交市、阳曲县水行政主管部门", "本行政区域内兰村泉域水资源的保护和管理工作"⟩
theorem rule_d37420083469_5 (x : Record) :
    assess check_d37420083469_5 x = .missing ↔
      x.inScope check_d37420083469_5.office check_d37420083469_5.matter = .yes ∧
      allocation check_d37420083469_5 x = .yes ∧ x.performed check_d37420083469_5.office check_d37420083469_5.matter = .no :=
  missing_iff _ _
example : tests check_d37420083469_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五条（节选）　城乡管理、卫生健康、农业农村、市场监管等部门按照各自职责做好养犬管理工作。
职责分工事项
-/
def check_8d9d6755b5dc_5 : Rule := ⟨.allocated, "城乡管理、卫生健康、农业农村、市场监管等部门", "做好养犬管理工作"⟩
theorem rule_8d9d6755b5dc_5 (x : Record) :
    assess check_8d9d6755b5dc_5 x = .missing ↔
      x.inScope check_8d9d6755b5dc_5.office check_8d9d6755b5dc_5.matter = .yes ∧
      allocation check_8d9d6755b5dc_5 x = .yes ∧ x.performed check_8d9d6755b5dc_5.office check_8d9d6755b5dc_5.matter = .no :=
  missing_iff _ _
example : tests check_8d9d6755b5dc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十五条（节选）　市场监管部门负责养犬经营活动的监督管理。
直接负责事项
-/
def check_8d9d6755b5dc_45 : Rule := ⟨.direct, "市场监管部门", "养犬经营活动的监督管理"⟩
theorem rule_8d9d6755b5dc_45 (x : Record) :
    assess check_8d9d6755b5dc_45 x = .missing ↔
      x.inScope check_8d9d6755b5dc_45.office check_8d9d6755b5dc_45.matter = .yes ∧
      allocation check_8d9d6755b5dc_45 x = .yes ∧ x.performed check_8d9d6755b5dc_45.office check_8d9d6755b5dc_45.matter = .no :=
  missing_iff _ _
example : tests check_8d9d6755b5dc_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第六条（节选）　市、县（市、区）民政部门负责本行政区域内养老机构的指导、监督和管理。
直接负责事项
-/
def check_b05487710c02_6 : Rule := ⟨.direct, "市、县（市、区）民政部门", "本行政区域内养老机构的指导、监督和管理"⟩
theorem rule_b05487710c02_6 (x : Record) :
    assess check_b05487710c02_6 x = .missing ↔
      x.inScope check_b05487710c02_6.office check_b05487710c02_6.matter = .yes ∧
      allocation check_b05487710c02_6 x = .yes ∧ x.performed check_b05487710c02_6.office check_b05487710c02_6.matter = .no :=
  missing_iff _ _
example : tests check_b05487710c02_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第五条（节选）　市农业行政主管部门负责全市农业资源综合管理与保护工作。
直接负责事项
-/
def check_6b77e4da44fc_5 : Rule := ⟨.direct, "市农业行政主管部门", "全市农业资源综合管理与保护工作"⟩
theorem rule_6b77e4da44fc_5 (x : Record) :
    assess check_6b77e4da44fc_5 x = .missing ↔
      x.inScope check_6b77e4da44fc_5.office check_6b77e4da44fc_5.matter = .yes ∧
      allocation check_6b77e4da44fc_5 x = .yes ∧ x.performed check_6b77e4da44fc_5.office check_6b77e4da44fc_5.matter = .no :=
  missing_iff _ _
example : tests check_6b77e4da44fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四条（节选）　市人民政府规划和自然资源、农业农村、住房和城乡建设、市场监管等有关部门按照各自职责做好农村自建房相关业务指导和监督工作。
职责分工事项
-/
def check_76cfd516c917_4 : Rule := ⟨.allocated, "市人民政府规划和自然资源、农业农村、住房和城乡建设、市场监管等有关部门", "做好农村自建房相关业务指导和监督工作"⟩
theorem rule_76cfd516c917_4 (x : Record) :
    assess check_76cfd516c917_4 x = .missing ↔
      x.inScope check_76cfd516c917_4.office check_76cfd516c917_4.matter = .yes ∧
      allocation check_76cfd516c917_4 x = .yes ∧ x.performed check_76cfd516c917_4.office check_76cfd516c917_4.matter = .no :=
  missing_iff _ _
example : tests check_76cfd516c917_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五条（节选）　县（市、区）人民政府自然资源部门负责农村自建房规划管理等业务指导和服务工作。
直接负责事项
-/
def check_76cfd516c917_5 : Rule := ⟨.direct, "县（市、区）人民政府自然资源部门", "农村自建房规划管理等业务指导和服务工作"⟩
theorem rule_76cfd516c917_5 (x : Record) :
    assess check_76cfd516c917_5 x = .missing ↔
      x.inScope check_76cfd516c917_5.office check_76cfd516c917_5.matter = .yes ∧
      allocation check_76cfd516c917_5 x = .yes ∧ x.performed check_76cfd516c917_5.office check_76cfd516c917_5.matter = .no :=
  missing_iff _ _
example : tests check_76cfd516c917_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十六条（节选）　县（市、区）人民政府审批服务管理部门负责农村自建其他房屋的施工许可。
直接负责事项
-/
def check_76cfd516c917_36 : Rule := ⟨.direct, "县（市、区）人民政府审批服务管理部门", "农村自建其他房屋的施工许可"⟩
theorem rule_76cfd516c917_36 (x : Record) :
    assess check_76cfd516c917_36 x = .missing ↔
      x.inScope check_76cfd516c917_36.office check_76cfd516c917_36.matter = .yes ∧
      allocation check_76cfd516c917_36 x = .yes ∧ x.performed check_76cfd516c917_36.office check_76cfd516c917_36.matter = .no :=
  missing_iff _ _
example : tests check_76cfd516c917_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第五条（节选）　市、县（市、区）农业主管部门负责本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务工作。
直接负责事项
-/
def check_e843eefbe43f_5 : Rule := ⟨.direct, "市、县（市、区）农业主管部门", "本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务工作"⟩
theorem rule_e843eefbe43f_5 (x : Record) :
    assess check_e843eefbe43f_5 x = .missing ↔
      x.inScope check_e843eefbe43f_5.office check_e843eefbe43f_5.matter = .yes ∧
      allocation check_e843eefbe43f_5 x = .yes ∧ x.performed check_e843eefbe43f_5.office check_e843eefbe43f_5.matter = .no :=
  missing_iff _ _
example : tests check_e843eefbe43f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第五条（节选）　市、县（市、区）卫生健康主管部门负责本行政区域内的医疗急救服务工作。
直接负责事项
-/
def check_02613bc8e383_5 : Rule := ⟨.direct, "市、县（市、区）卫生健康主管部门", "本行政区域内的医疗急救服务工作"⟩
theorem rule_02613bc8e383_5 (x : Record) :
    assess check_02613bc8e383_5 x = .missing ↔
      x.inScope check_02613bc8e383_5.office check_02613bc8e383_5.matter = .yes ∧
      allocation check_02613bc8e383_5 x = .yes ∧ x.performed check_02613bc8e383_5.office check_02613bc8e383_5.matter = .no :=
  missing_iff _ _
example : tests check_02613bc8e383_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第五条（节选）　市、县（市、区）人民政府文物主管部门负责本行政区域内博物馆的监督管理工作。
直接负责事项
-/
def check_d61fdf7a08d0_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文物主管部门", "本行政区域内博物馆的监督管理工作"⟩
theorem rule_d61fdf7a08d0_5 (x : Record) :
    assess check_d61fdf7a08d0_5 x = .missing ↔
      x.inScope check_d61fdf7a08d0_5.office check_d61fdf7a08d0_5.matter = .yes ∧
      allocation check_d61fdf7a08d0_5 x = .yes ∧ x.performed check_d61fdf7a08d0_5.office check_d61fdf7a08d0_5.matter = .no :=
  missing_iff _ _
example : tests check_d61fdf7a08d0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第五条（节选）　市人民政府负责全市历史文化名城的保护工作。
直接负责事项
-/
def check_0484d56bea63_5 : Rule := ⟨.direct, "市人民政府", "全市历史文化名城的保护工作"⟩
theorem rule_0484d56bea63_5 (x : Record) :
    assess check_0484d56bea63_5 x = .missing ↔
      x.inScope check_0484d56bea63_5.office check_0484d56bea63_5.matter = .yes ∧
      allocation check_0484d56bea63_5 x = .yes ∧ x.performed check_0484d56bea63_5.office check_0484d56bea63_5.matter = .no :=
  missing_iff _ _
example : tests check_0484d56bea63_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第六条（节选）　市规划和自然资源、城乡管理、行政审批服务管理等主管部门按照各自职责做好历史文化名城保护规划管理、执法处罚、项目审批等相关工作。
职责分工事项
-/
def check_0484d56bea63_6 : Rule := ⟨.allocated, "市规划和自然资源、城乡管理、行政审批服务管理等主管部门", "做好历史文化名城保护规划管理、执法处罚、项目审批等相关工作"⟩
theorem rule_0484d56bea63_6 (x : Record) :
    assess check_0484d56bea63_6 x = .missing ↔
      x.inScope check_0484d56bea63_6.office check_0484d56bea63_6.matter = .yes ∧
      allocation check_0484d56bea63_6 x = .yes ∧ x.performed check_0484d56bea63_6.office check_0484d56bea63_6.matter = .no :=
  missing_iff _ _
example : tests check_0484d56bea63_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第七条（节选）　发展和改革、财政、规划和自然资源、生态环境、住房和城乡建设、市场监管、税务等部门按照各自职责，做好发展新型墙体材料的有关工作。
职责分工事项
-/
def check_fa05841297a5_7 : Rule := ⟨.allocated, "发展和改革、财政、规划和自然资源、生态环境、住房和城乡建设、市场监管、税务等部门", "做好发展新型墙体材料的有关工作"⟩
theorem rule_fa05841297a5_7 (x : Record) :
    assess check_fa05841297a5_7 x = .missing ↔
      x.inScope check_fa05841297a5_7.office check_fa05841297a5_7.matter = .yes ∧
      allocation check_fa05841297a5_7 x = .yes ∧ x.performed check_fa05841297a5_7.office check_fa05841297a5_7.matter = .no :=
  missing_iff _ _
example : tests check_fa05841297a5_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第五条（节选）　市、县（市、区）商业网点主管部门负责本行政区域内商业网点的管理工作。
直接负责事项
-/
def check_8a78364c442b_5 : Rule := ⟨.direct, "市、县（市、区）商业网点主管部门", "本行政区域内商业网点的管理工作"⟩
theorem rule_8a78364c442b_5 (x : Record) :
    assess check_8a78364c442b_5 x = .missing ↔
      x.inScope check_8a78364c442b_5.office check_8a78364c442b_5.matter = .yes ∧
      allocation check_8a78364c442b_5 x = .yes ∧ x.performed check_8a78364c442b_5.office check_8a78364c442b_5.matter = .no :=
  missing_iff _ _
example : tests check_8a78364c442b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第六条（节选）　市、县（市）人民政府有关部门应当在各自职责范围内做好城乡建设档案管理工作。
职责分工事项
-/
def check_3241ce50f9c9_6 : Rule := ⟨.allocated, "市、县（市）人民政府有关部门", "做好城乡建设档案管理工作"⟩
theorem rule_3241ce50f9c9_6 (x : Record) :
    assess check_3241ce50f9c9_6 x = .missing ↔
      x.inScope check_3241ce50f9c9_6.office check_3241ce50f9c9_6.matter = .yes ∧
      allocation check_3241ce50f9c9_6 x = .yes ∧ x.performed check_3241ce50f9c9_6.office check_3241ce50f9c9_6.matter = .no :=
  missing_iff _ _
example : tests check_3241ce50f9c9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第五条（节选）　市城市供水主管部门负责全市城市供水管理工作。
直接负责事项
-/
def check_ab59f7882512_5 : Rule := ⟨.direct, "市城市供水主管部门", "全市城市供水管理工作"⟩
theorem rule_ab59f7882512_5 (x : Record) :
    assess check_ab59f7882512_5 x = .missing ↔
      x.inScope check_ab59f7882512_5.office check_ab59f7882512_5.matter = .yes ∧
      allocation check_ab59f7882512_5 x = .yes ∧ x.performed check_ab59f7882512_5.office check_ab59f7882512_5.matter = .no :=
  missing_iff _ _
example : tests check_ab59f7882512_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六条（节选）　市城市管理主管部门负责地下管网的维护、运营、应急等综合协调和监督管理工作。
直接负责事项
-/
def check_95e8e9156565_6 : Rule := ⟨.direct, "市城市管理主管部门", "地下管网的维护、运营、应急等综合协调和监督管理工作"⟩
theorem rule_95e8e9156565_6 (x : Record) :
    assess check_95e8e9156565_6 x = .missing ↔
      x.inScope check_95e8e9156565_6.office check_95e8e9156565_6.matter = .yes ∧
      allocation check_95e8e9156565_6 x = .yes ∧ x.performed check_95e8e9156565_6.office check_95e8e9156565_6.matter = .no :=
  missing_iff _ _
example : tests check_95e8e9156565_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第七条（节选）　市城乡建设档案管理机构负责地下管网档案的收集、保管和利用。
直接负责事项
-/
def check_95e8e9156565_7 : Rule := ⟨.direct, "市城乡建设档案管理机构", "地下管网档案的收集、保管和利用"⟩
theorem rule_95e8e9156565_7 (x : Record) :
    assess check_95e8e9156565_7 x = .missing ↔
      x.inScope check_95e8e9156565_7.office check_95e8e9156565_7.matter = .yes ∧
      allocation check_95e8e9156565_7 x = .yes ∧ x.performed check_95e8e9156565_7.office check_95e8e9156565_7.matter = .no :=
  missing_iff _ _
example : tests check_95e8e9156565_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四条（节选）　政府有关部门应当按照各自职责，协同做好房地产交易的管理工作。
职责分工事项
-/
def check_e25811167d23_4 : Rule := ⟨.allocated, "政府有关部门", "协同做好房地产交易的管理工作"⟩
theorem rule_e25811167d23_4 (x : Record) :
    assess check_e25811167d23_4 x = .missing ↔
      x.inScope check_e25811167d23_4.office check_e25811167d23_4.matter = .yes ∧
      allocation check_e25811167d23_4 x = .yes ∧ x.performed check_e25811167d23_4.office check_e25811167d23_4.matter = .no :=
  missing_iff _ _
example : tests check_e25811167d23_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第四条（节选）　市城市排水主管部门负责本市城市规划区范围内的城市排水管理工作。
直接负责事项
-/
def check_67c417e9b154_4 : Rule := ⟨.direct, "市城市排水主管部门", "本市城市规划区范围内的城市排水管理工作"⟩
theorem rule_67c417e9b154_4 (x : Record) :
    assess check_67c417e9b154_4 x = .missing ↔
      x.inScope check_67c417e9b154_4.office check_67c417e9b154_4.matter = .yes ∧
      allocation check_67c417e9b154_4 x = .yes ∧ x.performed check_67c417e9b154_4.office check_67c417e9b154_4.matter = .no :=
  missing_iff _ _
example : tests check_67c417e9b154_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第五条（节选）　市城市桥梁管理机构负责其职责范围内城市桥梁的具体管理工作。
直接负责事项
-/
def check_51625aff058f_5 : Rule := ⟨.direct, "市城市桥梁管理机构", "其职责范围内城市桥梁的具体管理工作"⟩
theorem rule_51625aff058f_5 (x : Record) :
    assess check_51625aff058f_5 x = .missing ↔
      x.inScope check_51625aff058f_5.office check_51625aff058f_5.matter = .yes ∧
      allocation check_51625aff058f_5 x = .yes ∧ x.performed check_51625aff058f_5.office check_51625aff058f_5.matter = .no :=
  missing_iff _ _
example : tests check_51625aff058f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第六条（节选）　市人民政府城市绿化主管部门负责全市城市绿化的组织、检查、指导、协调和监督工作。
直接负责事项
-/
def check_c2ddfae5d921_6 : Rule := ⟨.direct, "市人民政府城市绿化主管部门", "全市城市绿化的组织、检查、指导、协调和监督工作"⟩
theorem rule_c2ddfae5d921_6 (x : Record) :
    assess check_c2ddfae5d921_6 x = .missing ↔
      x.inScope check_c2ddfae5d921_6.office check_c2ddfae5d921_6.matter = .yes ∧
      allocation check_c2ddfae5d921_6 x = .yes ∧ x.performed check_c2ddfae5d921_6.office check_c2ddfae5d921_6.matter = .no :=
  missing_iff _ _
example : tests check_c2ddfae5d921_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第三条（节选）　市供水节水机构负责城市节约用水的日常管理。
直接负责事项
-/
def check_eb9b05a7743c_3 : Rule := ⟨.direct, "市供水节水机构", "城市节约用水的日常管理"⟩
theorem rule_eb9b05a7743c_3 (x : Record) :
    assess check_eb9b05a7743c_3 x = .missing ↔
      x.inScope check_eb9b05a7743c_3.office check_eb9b05a7743c_3.matter = .yes ∧
      allocation check_eb9b05a7743c_3 x = .yes ∧ x.performed check_eb9b05a7743c_3.office check_eb9b05a7743c_3.matter = .no :=
  missing_iff _ _
example : tests check_eb9b05a7743c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三条（节选）　县（市）规划主管部门负责本县（市）行政区域内的城市规划工作。
直接负责事项
-/
def check_177735afc76c_3 : Rule := ⟨.direct, "县（市）规划主管部门", "本县（市）行政区域内的城市规划工作"⟩
theorem rule_177735afc76c_3 (x : Record) :
    assess check_177735afc76c_3 x = .missing ↔
      x.inScope check_177735afc76c_3.office check_177735afc76c_3.matter = .yes ∧
      allocation check_177735afc76c_3 x = .yes ∧ x.performed check_177735afc76c_3.office check_177735afc76c_3.matter = .no :=
  missing_iff _ _
example : tests check_177735afc76c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第三条（节选）　市城市道路主管部门负责本市城市规划区范围内的城市道路管理工作。
直接负责事项
-/
def check_4875b17260ec_3 : Rule := ⟨.direct, "市城市道路主管部门", "本市城市规划区范围内的城市道路管理工作"⟩
theorem rule_4875b17260ec_3 (x : Record) :
    assess check_4875b17260ec_3 x = .missing ↔
      x.inScope check_4875b17260ec_3.office check_4875b17260ec_3.matter = .yes ∧
      allocation check_4875b17260ec_3 x = .yes ∧ x.performed check_4875b17260ec_3.office check_4875b17260ec_3.matter = .no :=
  missing_iff _ _
example : tests check_4875b17260ec_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第五条（节选）　市大数据发展应用主管部门负责全市大数据发展促进的统筹推进、指导协调和监督管理等工作。
直接负责事项
-/
def check_6f42d9794473_5 : Rule := ⟨.direct, "市大数据发展应用主管部门", "全市大数据发展促进的统筹推进、指导协调和监督管理等工作"⟩
theorem rule_6f42d9794473_5 (x : Record) :
    assess check_6f42d9794473_5 x = .missing ↔
      x.inScope check_6f42d9794473_5.office check_6f42d9794473_5.matter = .yes ∧
      allocation check_6f42d9794473_5 x = .yes ∧ x.performed check_6f42d9794473_5.office check_6f42d9794473_5.matter = .no :=
  missing_iff _ _
example : tests check_6f42d9794473_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第五条（节选）　市、县（市、区）人民政府其他部门根据各自职责，对大气污染防治实施监督管理。
职责分工事项
-/
def check_a835eea91058_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他部门", "对大气污染防治实施监督管理"⟩
theorem rule_a835eea91058_5 (x : Record) :
    assess check_a835eea91058_5 x = .missing ↔
      x.inScope check_a835eea91058_5.office check_a835eea91058_5.matter = .yes ∧
      allocation check_a835eea91058_5 x = .yes ∧ x.performed check_a835eea91058_5.office check_a835eea91058_5.matter = .no :=
  missing_iff _ _
example : tests check_a835eea91058_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第五条（节选）　市、县（市、区）人民政府林业行政主管部门负责本行政区域内天然林保护管理、监督工作。
直接负责事项
-/
def check_66330a78c297_5 : Rule := ⟨.direct, "市、县（市、区）人民政府林业行政主管部门", "本行政区域内天然林保护管理、监督工作"⟩
theorem rule_66330a78c297_5 (x : Record) :
    assess check_66330a78c297_5 x = .missing ↔
      x.inScope check_66330a78c297_5.office check_66330a78c297_5.matter = .yes ∧
      allocation check_66330a78c297_5 x = .yes ∧ x.performed check_66330a78c297_5.office check_66330a78c297_5.matter = .no :=
  missing_iff _ _
example : tests check_66330a78c297_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第七条（节选）　政府有关部门应当按照各自的职责，协同做好学前教育工作。
职责分工事项
-/
def check_b700a3725558_7 : Rule := ⟨.allocated, "政府有关部门", "协同做好学前教育工作"⟩
theorem rule_b700a3725558_7 (x : Record) :
    assess check_b700a3725558_7 x = .missing ↔
      x.inScope check_b700a3725558_7.office check_b700a3725558_7.matter = .yes ∧
      allocation check_b700a3725558_7 x = .yes ∧ x.performed check_b700a3725558_7.office check_b700a3725558_7.matter = .no :=
  missing_iff _ _
example : tests check_b700a3725558_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五条（节选）　市人民政府民政、人力资源和社会保障等相关部门负责所管理学校的安全工作。
直接负责事项
-/
def check_be0e44880a10_5 : Rule := ⟨.direct, "市人民政府民政、人力资源和社会保障等相关部门", "所管理学校的安全工作"⟩
theorem rule_be0e44880a10_5 (x : Record) :
    assess check_be0e44880a10_5 x = .missing ↔
      x.inScope check_be0e44880a10_5.office check_be0e44880a10_5.matter = .yes ∧
      allocation check_be0e44880a10_5 x = .yes ∧ x.performed check_be0e44880a10_5.office check_be0e44880a10_5.matter = .no :=
  missing_iff _ _
example : tests check_be0e44880a10_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第六条（节选）　市交通运输行政主管部门负责本市行政区域内的客运出租汽车管理工作。
直接负责事项
-/
def check_3d90e3285a65_6 : Rule := ⟨.direct, "市交通运输行政主管部门", "本市行政区域内的客运出租汽车管理工作"⟩
theorem rule_3d90e3285a65_6 (x : Record) :
    assess check_3d90e3285a65_6 x = .missing ↔
      x.inScope check_3d90e3285a65_6.office check_3d90e3285a65_6.matter = .yes ∧
      allocation check_3d90e3285a65_6 x = .yes ∧ x.performed check_3d90e3285a65_6.office check_3d90e3285a65_6.matter = .no :=
  missing_iff _ _
example : tests check_3d90e3285a65_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三条（节选）　市人民政府市容环境卫生主管部门负责全市市容和环境卫生管理工作。
直接负责事项
-/
def check_978e1ca95937_3 : Rule := ⟨.direct, "市人民政府市容环境卫生主管部门", "全市市容和环境卫生管理工作"⟩
theorem rule_978e1ca95937_3 (x : Record) :
    assess check_978e1ca95937_3 x = .missing ↔
      x.inScope check_978e1ca95937_3.office check_978e1ca95937_3.matter = .yes ∧
      allocation check_978e1ca95937_3 x = .yes ∧ x.performed check_978e1ca95937_3.office check_978e1ca95937_3.matter = .no :=
  missing_iff _ _
example : tests check_978e1ca95937_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第八条（节选）　市规划行政部门负责本市行政区域内户外广告设施阵地的管理工作。
直接负责事项
-/
def check_ade98f2ce3fb_8 : Rule := ⟨.direct, "市规划行政部门", "本市行政区域内户外广告设施阵地的管理工作"⟩
theorem rule_ade98f2ce3fb_8 (x : Record) :
    assess check_ade98f2ce3fb_8 x = .missing ↔
      x.inScope check_ade98f2ce3fb_8.office check_ade98f2ce3fb_8.matter = .yes ∧
      allocation check_ade98f2ce3fb_8 x = .yes ∧ x.performed check_ade98f2ce3fb_8.office check_ade98f2ce3fb_8.matter = .no :=
  missing_iff _ _
example : tests check_ade98f2ce3fb_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第四条（节选）　市、县（市、区）退役军人工作主管部门负责协调和组织实施本行政区域内的拥军优属工作。
直接负责事项
-/
def check_7eeae4dcf4f9_4 : Rule := ⟨.direct, "市、县（市、区）退役军人工作主管部门", "协调和组织实施本行政区域内的拥军优属工作"⟩
theorem rule_7eeae4dcf4f9_4 (x : Record) :
    assess check_7eeae4dcf4f9_4 x = .missing ↔
      x.inScope check_7eeae4dcf4f9_4.office check_7eeae4dcf4f9_4.matter = .yes ∧
      allocation check_7eeae4dcf4f9_4 x = .yes ∧ x.performed check_7eeae4dcf4f9_4.office check_7eeae4dcf4f9_4.matter = .no :=
  missing_iff _ _
example : tests check_7eeae4dcf4f9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第六条（节选）　市、县(市、区)精神文明建设工作机构负责本行政区域内文明行为促进工作的统筹规划、协调指导、督促检查。
直接负责事项
-/
def check_d817394c7037_6 : Rule := ⟨.direct, "市、县(市、区)精神文明建设工作机构", "本行政区域内文明行为促进工作的统筹规划、协调指导、督促检查"⟩
theorem rule_d817394c7037_6 (x : Record) :
    assess check_d817394c7037_6 x = .missing ↔
      x.inScope check_d817394c7037_6.office check_d817394c7037_6.matter = .yes ∧
      allocation check_d817394c7037_6 x = .yes ∧ x.performed check_d817394c7037_6.office check_d817394c7037_6.matter = .no :=
  missing_iff _ _
example : tests check_d817394c7037_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第三条（节选）　市、县（市、区）人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_b305528cc6c1_3 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_b305528cc6c1_3 (x : Record) :
    assess check_b305528cc6c1_3 x = .missing ↔
      x.inScope check_b305528cc6c1_3.office check_b305528cc6c1_3.matter = .yes ∧
      allocation check_b305528cc6c1_3 x = .yes ∧ x.performed check_b305528cc6c1_3.office check_b305528cc6c1_3.matter = .no :=
  missing_iff _ _
example : tests check_b305528cc6c1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第五条（节选）　万柏林区、晋源区、古交市、清徐县、娄烦县水行政主管部门负责本行政区域内晋祠泉域水资源的保护和管理工作。
直接负责事项
-/
def check_5289593fbb88_5 : Rule := ⟨.direct, "万柏林区、晋源区、古交市、清徐县、娄烦县水行政主管部门", "本行政区域内晋祠泉域水资源的保护和管理工作"⟩
theorem rule_5289593fbb88_5 (x : Record) :
    assess check_5289593fbb88_5 x = .missing ↔
      x.inScope check_5289593fbb88_5.office check_5289593fbb88_5.matter = .yes ∧
      allocation check_5289593fbb88_5 x = .yes ∧ x.performed check_5289593fbb88_5.office check_5289593fbb88_5.matter = .no :=
  missing_iff _ _
example : tests check_5289593fbb88_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第五条（节选）　市人民政府有关部门按照各自职责做好晋阳古城遗址保护管理的相关工作。
职责分工事项
-/
def check_ce1786100d58_5 : Rule := ⟨.allocated, "市人民政府有关部门", "做好晋阳古城遗址保护管理的相关工作"⟩
theorem rule_ce1786100d58_5 (x : Record) :
    assess check_ce1786100d58_5 x = .missing ↔
      x.inScope check_ce1786100d58_5.office check_ce1786100d58_5.matter = .yes ∧
      allocation check_ce1786100d58_5 x = .yes ∧ x.performed check_ce1786100d58_5.office check_ce1786100d58_5.matter = .no :=
  missing_iff _ _
example : tests check_ce1786100d58_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第五条（节选）　市人民政府发展改革、财政、住建、城乡管理、交通运输、应急、文物等部门应当按照各自职责，做好晋阳湖生态保护与修复工作。
职责分工事项
-/
def check_d7d3b02e592c_5 : Rule := ⟨.allocated, "市人民政府发展改革、财政、住建、城乡管理、交通运输、应急、文物等部门", "做好晋阳湖生态保护与修复工作"⟩
theorem rule_d7d3b02e592c_5 (x : Record) :
    assess check_d7d3b02e592c_5 x = .missing ↔
      x.inScope check_d7d3b02e592c_5.office check_d7d3b02e592c_5.matter = .yes ∧
      allocation check_d7d3b02e592c_5 x = .yes ∧ x.performed check_d7d3b02e592c_5.office check_d7d3b02e592c_5.matter = .no :=
  missing_iff _ _
example : tests check_d7d3b02e592c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第五条（节选）　市生态环境主管部门负责本行政区域内机动车和非道路移动机械排气污染防治的统一监督管理。
直接负责事项
-/
def check_6ba9e0822b7a_5 : Rule := ⟨.direct, "市生态环境主管部门", "本行政区域内机动车和非道路移动机械排气污染防治的统一监督管理"⟩
theorem rule_6ba9e0822b7a_5 (x : Record) :
    assess check_6ba9e0822b7a_5 x = .missing ↔
      x.inScope check_6ba9e0822b7a_5.office check_6ba9e0822b7a_5.matter = .yes ∧
      allocation check_6ba9e0822b7a_5 x = .yes ∧ x.performed check_6ba9e0822b7a_5.office check_6ba9e0822b7a_5.matter = .no :=
  missing_iff _ _
example : tests check_6ba9e0822b7a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第五条（节选）　政府有关部门在各自职责范围内，做好森林防火的相关工作。
职责分工事项
-/
def check_79e935a19015_5 : Rule := ⟨.allocated, "政府有关部门", "做好森林防火的相关工作"⟩
theorem rule_79e935a19015_5 (x : Record) :
    assess check_79e935a19015_5 x = .missing ↔
      x.inScope check_79e935a19015_5.office check_79e935a19015_5.matter = .yes ∧
      allocation check_79e935a19015_5 x = .yes ∧ x.performed check_79e935a19015_5.office check_79e935a19015_5.matter = .no :=
  missing_iff _ _
example : tests check_79e935a19015_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第四条（节选）　县(市、区)民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_da2ff37411b1_4 : Rule := ⟨.direct, "县(市、区)民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_da2ff37411b1_4 (x : Record) :
    assess check_da2ff37411b1_4 x = .missing ↔
      x.inScope check_da2ff37411b1_4.office check_da2ff37411b1_4.matter = .yes ∧
      allocation check_da2ff37411b1_4 x = .yes ∧ x.performed check_da2ff37411b1_4.office check_da2ff37411b1_4.matter = .no :=
  missing_iff _ _
example : tests check_da2ff37411b1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第五条（节选）　市、县（市、区）人民政府负责流动人口服务管理工作。
直接负责事项
-/
def check_66864027d765_5 : Rule := ⟨.direct, "市、县（市、区）人民政府", "流动人口服务管理工作"⟩
theorem rule_66864027d765_5 (x : Record) :
    assess check_66864027d765_5 x = .missing ↔
      x.inScope check_66864027d765_5.office check_66864027d765_5.matter = .yes ∧
      allocation check_66864027d765_5 x = .yes ∧ x.performed check_66864027d765_5.office check_66864027d765_5.matter = .no :=
  missing_iff _ _
example : tests check_66864027d765_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第六条（节选）　公安机关负责流动人口居住登记、居住证制作和发放的服务管理工作。
直接负责事项
-/
def check_66864027d765_6 : Rule := ⟨.direct, "公安机关", "流动人口居住登记、居住证制作和发放的服务管理工作"⟩
theorem rule_66864027d765_6 (x : Record) :
    assess check_66864027d765_6 x = .missing ↔
      x.inScope check_66864027d765_6.office check_66864027d765_6.matter = .yes ∧
      allocation check_66864027d765_6 x = .yes ∧ x.performed check_66864027d765_6.office check_66864027d765_6.matter = .no :=
  missing_iff _ _
example : tests check_66864027d765_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第五条（节选）　发展和改革、财政、规划和自然资源、生态环境、城乡管理、交通运输、水务、房产管理、园林、气象等部门在各自职责范围内做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_1364724a2e98_5 : Rule := ⟨.allocated, "发展和改革、财政、规划和自然资源、生态环境、城乡管理、交通运输、水务、房产管理、园林、气象等部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_1364724a2e98_5 (x : Record) :
    assess check_1364724a2e98_5 x = .missing ↔
      x.inScope check_1364724a2e98_5.office check_1364724a2e98_5.matter = .yes ∧
      allocation check_1364724a2e98_5 x = .yes ∧ x.performed check_1364724a2e98_5.office check_1364724a2e98_5.matter = .no :=
  missing_iff _ _
example : tests check_1364724a2e98_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第四条（节选）　市房产主管部门负责本市物业管理活动的指导、监督和管理工作。
直接负责事项
-/
def check_a9475638fdb3_4 : Rule := ⟨.direct, "市房产主管部门", "本市物业管理活动的指导、监督和管理工作"⟩
theorem rule_a9475638fdb3_4 (x : Record) :
    assess check_a9475638fdb3_4 x = .missing ↔
      x.inScope check_a9475638fdb3_4.office check_a9475638fdb3_4.matter = .yes ∧
      allocation check_a9475638fdb3_4 x = .yes ∧ x.performed check_a9475638fdb3_4.office check_a9475638fdb3_4.matter = .no :=
  missing_iff _ _
example : tests check_a9475638fdb3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五条（节选）　街道办事处、乡（镇）人民政府负责组织、指导和监督辖区内物业管理活动的相关工作。
直接负责事项
-/
def check_a9475638fdb3_5 : Rule := ⟨.direct, "街道办事处、乡（镇）人民政府", "组织、指导和监督辖区内物业管理活动的相关工作"⟩
theorem rule_a9475638fdb3_5 (x : Record) :
    assess check_a9475638fdb3_5 x = .missing ↔
      x.inScope check_a9475638fdb3_5.office check_a9475638fdb3_5.matter = .yes ∧
      allocation check_a9475638fdb3_5 x = .yes ∧ x.performed check_a9475638fdb3_5.office check_a9475638fdb3_5.matter = .no :=
  missing_iff _ _
example : tests check_a9475638fdb3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第六条（节选）　规划、财政、人社、城管、教育、公安、交通、文广新、科技、司法行政、园林等有关部门应当在各自的职责范围内，配合做好献血工作。
职责分工事项
-/
def check_0d1e46b165a9_6 : Rule := ⟨.allocated, "规划、财政、人社、城管、教育、公安、交通、文广新、科技、司法行政、园林等有关部门", "配合做好献血工作"⟩
theorem rule_0d1e46b165a9_6 (x : Record) :
    assess check_0d1e46b165a9_6 x = .missing ↔
      x.inScope check_0d1e46b165a9_6.office check_0d1e46b165a9_6.matter = .yes ∧
      allocation check_0d1e46b165a9_6 x = .yes ∧ x.performed check_0d1e46b165a9_6.office check_0d1e46b165a9_6.matter = .no :=
  missing_iff _ _
example : tests check_0d1e46b165a9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第六条（节选）　县（市、区）市容环境卫生管理机构负责组织实施本行政区域内生活垃圾的减量与分类投放、收集、运输、利用、处置和监督管理等工作。
直接负责事项
-/
def check_785c70d9d9af_6 : Rule := ⟨.direct, "县（市、区）市容环境卫生管理机构", "组织实施本行政区域内生活垃圾的减量与分类投放、收集、运输、利用、处置和监督管理等工作"⟩
theorem rule_785c70d9d9af_6 (x : Record) :
    assess check_785c70d9d9af_6 x = .missing ↔
      x.inScope check_785c70d9d9af_6.office check_785c70d9d9af_6.matter = .yes ∧
      allocation check_785c70d9d9af_6 x = .yes ∧ x.performed check_785c70d9d9af_6.office check_785c70d9d9af_6.matter = .no :=
  missing_iff _ _
example : tests check_785c70d9d9af_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第五条（节选）　市、县（市、区）公安机关交通管理部门负责本行政区域内电动自行车的登记、道路通行等道路交通安全管理工作。
直接负责事项
-/
def check_034014c7c57e_5 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "本行政区域内电动自行车的登记、道路通行等道路交通安全管理工作"⟩
theorem rule_034014c7c57e_5 (x : Record) :
    assess check_034014c7c57e_5 x = .missing ↔
      x.inScope check_034014c7c57e_5.office check_034014c7c57e_5.matter = .yes ∧
      allocation check_034014c7c57e_5 x = .yes ∧ x.performed check_034014c7c57e_5.office check_034014c7c57e_5.matter = .no :=
  missing_iff _ _
example : tests check_034014c7c57e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第十四条（节选）　市公安机关交通管理部门负责对电动自行车号牌、行驶证的式样进行监制。
直接负责事项
-/
def check_034014c7c57e_14 : Rule := ⟨.direct, "市公安机关交通管理部门", "对电动自行车号牌、行驶证的式样进行监制"⟩
theorem rule_034014c7c57e_14 (x : Record) :
    assess check_034014c7c57e_14 x = .missing ↔
      x.inScope check_034014c7c57e_14.office check_034014c7c57e_14.matter = .yes ∧
      allocation check_034014c7c57e_14 x = .yes ∧ x.performed check_034014c7c57e_14.office check_034014c7c57e_14.matter = .no :=
  missing_iff _ _
example : tests check_034014c7c57e_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第四条（节选）　市、县（市、区）人民政府市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_efcbc5125ba5_4 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_efcbc5125ba5_4 (x : Record) :
    assess check_efcbc5125ba5_4 x = .missing ↔
      x.inScope check_efcbc5125ba5_4.office check_efcbc5125ba5_4.matter = .yes ∧
      allocation check_efcbc5125ba5_4 x = .yes ∧ x.performed check_efcbc5125ba5_4.office check_efcbc5125ba5_4.matter = .no :=
  missing_iff _ _
example : tests check_efcbc5125ba5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第二条（节选）　公安机关负责烟花爆竹的公共安全管理；
直接负责事项
-/
def check_0edf19583ac1_2 : Rule := ⟨.direct, "公安机关", "烟花爆竹的公共安全管理"⟩
theorem rule_0edf19583ac1_2 (x : Record) :
    assess check_0edf19583ac1_2 x = .missing ↔
      x.inScope check_0edf19583ac1_2.office check_0edf19583ac1_2.matter = .yes ∧
      allocation check_0edf19583ac1_2 x = .yes ∧ x.performed check_0edf19583ac1_2.office check_0edf19583ac1_2.matter = .no :=
  missing_iff _ _
example : tests check_0edf19583ac1_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第五条（节选）　市、县（市、区）人民政府科技行政部门负责本地区科技经费投入工作的宏观管理和综合协调。
直接负责事项
-/
def check_7aa0757f96b2_5 : Rule := ⟨.direct, "市、县（市、区）人民政府科技行政部门", "本地区科技经费投入工作的宏观管理和综合协调"⟩
theorem rule_7aa0757f96b2_5 (x : Record) :
    assess check_7aa0757f96b2_5 x = .missing ↔
      x.inScope check_7aa0757f96b2_5.office check_7aa0757f96b2_5.matter = .yes ∧
      allocation check_7aa0757f96b2_5 x = .yes ∧ x.performed check_7aa0757f96b2_5.office check_7aa0757f96b2_5.matter = .no :=
  missing_iff _ _
example : tests check_7aa0757f96b2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第五条（节选）　市、县（市、区）科技主管部门负责本行政区域内的科技资源开放共享工作。
直接负责事项
-/
def check_1e83094b3ac4_5 : Rule := ⟨.direct, "市、县（市、区）科技主管部门", "本行政区域内的科技资源开放共享工作"⟩
theorem rule_1e83094b3ac4_5 (x : Record) :
    assess check_1e83094b3ac4_5 x = .missing ↔
      x.inScope check_1e83094b3ac4_5.office check_1e83094b3ac4_5.matter = .yes ∧
      allocation check_1e83094b3ac4_5 x = .yes ∧ x.performed check_1e83094b3ac4_5.office check_1e83094b3ac4_5.matter = .no :=
  missing_iff _ _
example : tests check_1e83094b3ac4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第六条（节选）　市科技行政管理部门负责本市行政区域内科技风险投资的管理工作。
直接负责事项
-/
def check_4bca7d91571b_6 : Rule := ⟨.direct, "市科技行政管理部门", "本市行政区域内科技风险投资的管理工作"⟩
theorem rule_4bca7d91571b_6 (x : Record) :
    assess check_4bca7d91571b_6 x = .missing ↔
      x.inScope check_4bca7d91571b_6.office check_4bca7d91571b_6.matter = .yes ∧
      allocation check_4bca7d91571b_6 x = .yes ∧ x.performed check_4bca7d91571b_6.office check_4bca7d91571b_6.matter = .no :=
  missing_iff _ _
example : tests check_4bca7d91571b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第六十一条（节选）　市人民代表大会常务委员会办公室负责对备案规章进行登记、存档。
直接负责事项
-/
def check_ed9f88aacf0d_61 : Rule := ⟨.direct, "市人民代表大会常务委员会办公室", "对备案规章进行登记、存档"⟩
theorem rule_ed9f88aacf0d_61 (x : Record) :
    assess check_ed9f88aacf0d_61 x = .missing ↔
      x.inScope check_ed9f88aacf0d_61.office check_ed9f88aacf0d_61.matter = .yes ∧
      allocation check_ed9f88aacf0d_61 x = .yes ∧ x.performed check_ed9f88aacf0d_61.office check_ed9f88aacf0d_61.matter = .no :=
  missing_iff _ _
example : tests check_ed9f88aacf0d_61 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十三条（节选）　农业、科技、教育等部门负责组织开展农村成人教育工作。
直接负责事项
-/
def check_13ee6d05dd8e_13 : Rule := ⟨.direct, "农业、科技、教育等部门", "组织开展农村成人教育工作"⟩
theorem rule_13ee6d05dd8e_13 (x : Record) :
    assess check_13ee6d05dd8e_13 x = .missing ↔
      x.inScope check_13ee6d05dd8e_13.office check_13ee6d05dd8e_13.matter = .yes ∧
      allocation check_13ee6d05dd8e_13 x = .yes ∧ x.performed check_13ee6d05dd8e_13.office check_13ee6d05dd8e_13.matter = .no :=
  missing_iff _ _
example : tests check_13ee6d05dd8e_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十五条（节选）　人力资源和社会保障部门负责对失业人员、进城就业农村劳动者的就业培训。
直接负责事项
-/
def check_13ee6d05dd8e_15 : Rule := ⟨.direct, "人力资源和社会保障部门", "对失业人员、进城就业农村劳动者的就业培训"⟩
theorem rule_13ee6d05dd8e_15 (x : Record) :
    assess check_13ee6d05dd8e_15 x = .missing ↔
      x.inScope check_13ee6d05dd8e_15.office check_13ee6d05dd8e_15.matter = .yes ∧
      allocation check_13ee6d05dd8e_15 x = .yes ∧ x.performed check_13ee6d05dd8e_15.office check_13ee6d05dd8e_15.matter = .no :=
  missing_iff _ _
example : tests check_13ee6d05dd8e_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五条（节选）　发展改革、工业、农业、商贸、建设、环保、规划、国土、科技、教育、财政、质监等部门按照各自职责做好促进绿色转型工作。
职责分工事项
-/
def check_85861e3d6f3a_5 : Rule := ⟨.allocated, "发展改革、工业、农业、商贸、建设、环保、规划、国土、科技、教育、财政、质监等部门", "做好促进绿色转型工作"⟩
theorem rule_85861e3d6f3a_5 (x : Record) :
    assess check_85861e3d6f3a_5 x = .missing ↔
      x.inScope check_85861e3d6f3a_5.office check_85861e3d6f3a_5.matter = .yes ∧
      allocation check_85861e3d6f3a_5 x = .yes ∧ x.performed check_85861e3d6f3a_5.office check_85861e3d6f3a_5.matter = .no :=
  missing_iff _ _
example : tests check_85861e3d6f3a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十六条（节选）　开发区管理委员会、市人民政府有关部门负责职责范围内绿色标准的实施工作。
直接负责事项
-/
def check_85861e3d6f3a_16 : Rule := ⟨.direct, "开发区管理委员会、市人民政府有关部门", "职责范围内绿色标准的实施工作"⟩
theorem rule_85861e3d6f3a_16 (x : Record) :
    assess check_85861e3d6f3a_16 x = .missing ↔
      x.inScope check_85861e3d6f3a_16.office check_85861e3d6f3a_16.matter = .yes ∧
      allocation check_85861e3d6f3a_16 x = .yes ∧ x.performed check_85861e3d6f3a_16.office check_85861e3d6f3a_16.matter = .no :=
  missing_iff _ _
example : tests check_85861e3d6f3a_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第六条（节选）　市、县（市、区）人民政府其他部门在各自的职责范围内做好艾滋病、性病防治工作。
职责分工事项
-/
def check_dad72953b103_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他部门", "做好艾滋病、性病防治工作"⟩
theorem rule_dad72953b103_6 (x : Record) :
    assess check_dad72953b103_6 x = .missing ↔
      x.inScope check_dad72953b103_6.office check_dad72953b103_6.matter = .yes ∧
      allocation check_dad72953b103_6 x = .yes ∧ x.performed check_dad72953b103_6.office check_dad72953b103_6.matter = .no :=
  missing_iff _ _
example : tests check_dad72953b103_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四条（节选）　公安机关交通管理部门负责道路交通安全管理工作。
直接负责事项
-/
def check_58a46af76686_4 : Rule := ⟨.direct, "公安机关交通管理部门", "道路交通安全管理工作"⟩
theorem rule_58a46af76686_4 (x : Record) :
    assess check_58a46af76686_4 x = .missing ↔
      x.inScope check_58a46af76686_4.office check_58a46af76686_4.matter = .yes ∧
      allocation check_58a46af76686_4 x = .yes ∧ x.performed check_58a46af76686_4.office check_58a46af76686_4.matter = .no :=
  missing_iff _ _
example : tests check_58a46af76686_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第十一条（节选）　公安机关交通管理部门、住房和城乡建设部门、城乡管理部门、交通运输管理部门、城乡规划部门应当按照各自职责合理设置公交专用车道、非机动车车道、人行步道、公交站点、出租车停靠点、公共停车泊位和行人过街等公共交通设施。
职责分工事项
-/
def check_58a46af76686_11 : Rule := ⟨.allocated, "公安机关交通管理部门、住房和城乡建设部门、城乡管理部门、交通运输管理部门、城乡规划部门", "合理设置公交专用车道、非机动车车道、人行步道、公交站点、出租车停靠点、公共停车泊位和行人过街等公共交通设施"⟩
theorem rule_58a46af76686_11 (x : Record) :
    assess check_58a46af76686_11 x = .missing ↔
      x.inScope check_58a46af76686_11.office check_58a46af76686_11.matter = .yes ∧
      allocation check_58a46af76686_11 x = .yes ∧ x.performed check_58a46af76686_11.office check_58a46af76686_11.matter = .no :=
  missing_iff _ _
example : tests check_58a46af76686_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十三条（节选）　公安机关交通管理部门负责道路交通安全设备、设施的设置、使用、维护和管理。
直接负责事项
-/
def check_58a46af76686_23 : Rule := ⟨.direct, "公安机关交通管理部门", "道路交通安全设备、设施的设置、使用、维护和管理"⟩
theorem rule_58a46af76686_23 (x : Record) :
    assess check_58a46af76686_23 x = .missing ↔
      x.inScope check_58a46af76686_23.office check_58a46af76686_23.matter = .yes ∧
      allocation check_58a46af76686_23 x = .yes ∧ x.performed check_58a46af76686_23.office check_58a46af76686_23.matter = .no :=
  missing_iff _ _
example : tests check_58a46af76686_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十二条（节选）　道路交通事故社会救助基金管理机构负责依法筹集、使用、管理道路交通事故社会救助基金。
直接负责事项
-/
def check_58a46af76686_52 : Rule := ⟨.direct, "道路交通事故社会救助基金管理机构", "依法筹集、使用、管理道路交通事故社会救助基金"⟩
theorem rule_58a46af76686_52 (x : Record) :
    assess check_58a46af76686_52 x = .missing ↔
      x.inScope check_58a46af76686_52.office check_58a46af76686_52.matter = .yes ∧
      allocation check_58a46af76686_52 x = .yes ∧ x.performed check_58a46af76686_52.office check_58a46af76686_52.matter = .no :=
  missing_iff _ _
example : tests check_58a46af76686_52 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第五条（节选）　市、县（市、区）气象主管机构负责指导、组织和管理本行政区域内的雷电灾害防御工作。
直接负责事项
-/
def check_16545f4b3045_5 : Rule := ⟨.direct, "市、县（市、区）气象主管机构", "指导、组织和管理本行政区域内的雷电灾害防御工作"⟩
theorem rule_16545f4b3045_5 (x : Record) :
    assess check_16545f4b3045_5 x = .missing ↔
      x.inScope check_16545f4b3045_5.office check_16545f4b3045_5.matter = .yes ∧
      allocation check_16545f4b3045_5 x = .yes ∧ x.performed check_16545f4b3045_5.office check_16545f4b3045_5.matter = .no :=
  missing_iff _ _
example : tests check_16545f4b3045_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
