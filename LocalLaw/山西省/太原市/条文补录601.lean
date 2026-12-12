import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十二条（节选）　成活率未达到85%的，应当在规定期限内补植补种；
分句条件义务
-/
def check_12753e8c963d_12 : Branch := ⟨.d, "成活率未达到85%的", "", "在规定期限内补植补种", ""⟩
theorem rule_12753e8c963d_12 (e) :
    evaluate check_12753e8c963d_12 e = .opposed ↔ Violated check_12753e8c963d_12 e :=
  conflict_iff _ _
example : tests check_12753e8c963d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十三条（节选）　确需占用林地或者采伐林木的，应当依法办理征占用林地或者采伐林木手续。
分句条件义务
-/
def check_12753e8c963d_23 : Branch := ⟨.d, "确需占用林地或者采伐林木的", "", "依法办理征占用林地或者采伐林木手续", ""⟩
theorem rule_12753e8c963d_23 (e) :
    evaluate check_12753e8c963d_23 e = .opposed ↔ Violated check_12753e8c963d_23 e :=
  conflict_iff _ _
example : tests check_12753e8c963d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十三条（节选）　市、县（市、区）人民政府在城市拆迁、旧区改建时，应当根据中小学校布局专项规划和现有中小学校用地面积，做好中小学校的扩建或者增容工作。
分句条件义务
-/
def check_664e89766914_13 : Branch := ⟨.d, "市、县（市、区）人民政府在城市拆迁、旧区改建时", "", "根据中小学校布局专项规划和现有中小学校用地面积，做好中小学校的扩建或者增容工作", ""⟩
theorem rule_664e89766914_13 (e) :
    evaluate check_664e89766914_13 e = .opposed ↔ Violated check_664e89766914_13 e :=
  conflict_iff _ _
example : tests check_664e89766914_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二十七条（节选）　在核发建设工程规划许可证前，应当就中小学校、幼儿园的建设方案书面征求同级教育行政部门意见。
分句条件义务
-/
def check_664e89766914_27 : Branch := ⟨.d, "在核发建设工程规划许可证前", "", "就中小学校、幼儿园的建设方案书面征求同级教育行政部门意见", ""⟩
theorem rule_664e89766914_27 (e) :
    evaluate check_664e89766914_27 e = .opposed ↔ Violated check_664e89766914_27 e :=
  conflict_iff _ _
example : tests check_664e89766914_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第四条（节选）　未经依法批准，不得改变其权属和用途。
分句条件禁止
-/
def check_22dbd4157278_4 : Branch := ⟨.b, "未经依法批准", "", "改变其权属和用途", ""⟩
theorem rule_22dbd4157278_4 (e) :
    evaluate check_22dbd4157278_4 e = .opposed ↔ Violated check_22dbd4157278_4 e :=
  conflict_iff _ _
example : tests check_22dbd4157278_4 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第八条（节选）　城市旧区改造确需占用或者拆迁中小学校的，建设单位应当按照先建后拆的原则，就近补建或者重建；
分句条件义务
-/
def check_22dbd4157278_8 : Branch := ⟨.d, "城市旧区改造确需占用或者拆迁中小学校的", "建设单位", "按照先建后拆的原则，就近补建或者重建", ""⟩
theorem rule_22dbd4157278_8 (e) :
    evaluate check_22dbd4157278_8 e = .opposed ↔ Violated check_22dbd4157278_8 e :=
  conflict_iff _ _
example : tests check_22dbd4157278_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第十九条（节选）　在城乡规划区域内新建民用建筑时，建设单位应当按照防空警报布局网格图的要求，安装防空警报设施。
分句条件义务
-/
def check_3e9bd1489c3a_19 : Branch := ⟨.d, "在城乡规划区域内新建民用建筑时", "建设单位", "按照防空警报布局网格图的要求，安装防空警报设施", ""⟩
theorem rule_3e9bd1489c3a_19 (e) :
    evaluate check_3e9bd1489c3a_19 e = .opposed ↔ Violated check_3e9bd1489c3a_19 e :=
  conflict_iff _ _
example : tests check_3e9bd1489c3a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第二十三条（节选）　无法修建的，应当足额缴纳易地建设费；
分句条件义务
-/
def check_3e9bd1489c3a_23 : Branch := ⟨.d, "无法修建的", "", "足额缴纳易地建设费", ""⟩
theorem rule_3e9bd1489c3a_23 (e) :
    evaluate check_3e9bd1489c3a_23 e = .opposed ↔ Violated check_3e9bd1489c3a_23 e :=
  conflict_iff _ _
example : tests check_3e9bd1489c3a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五十一条（节选）　未中止的，市、县（市、区）人民政府应当责令其中止。
分句条件义务
-/
def check_c7284fbcbe79_51 : Branch := ⟨.d, "未中止的", "市、县（市、区）人民政府", "责令其中止", ""⟩
theorem rule_c7284fbcbe79_51 (e) :
    evaluate check_c7284fbcbe79_51 e = .opposed ↔ Violated check_c7284fbcbe79_51 e :=
  conflict_iff _ _
example : tests check_c7284fbcbe79_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十六条（节选）　现有学校体育设施未达到上述标准的，应当将体育设施的建设列入学校发展规划，并采取措施逐步达到规定的标准。
条件下的两项义务
-/
def check_4d6bf2d4a39f_16 : Branch := ⟨.dd, "现有学校体育设施未达到上述标准的", "", "将体育设施的建设列入学校发展规划", "采取措施逐步达到规定的标准"⟩
theorem rule_4d6bf2d4a39f_16 (e) :
    evaluate check_4d6bf2d4a39f_16 e = .opposed ↔ Violated check_4d6bf2d4a39f_16 e :=
  conflict_iff _ _
example : tests check_4d6bf2d4a39f_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十九条（节选）　对可能影响游人安全的，应当设置安全警示标志，并在工程险要处采取有效的安全保障措施。
条件下的两项义务
-/
def check_22daefde6d10_19 : Branch := ⟨.dd, "对可能影响游人安全的", "", "设置安全警示标志", "在工程险要处采取有效的安全保障措施"⟩
theorem rule_22daefde6d10_19 (e) :
    evaluate check_22daefde6d10_19 e = .opposed ↔ Violated check_22daefde6d10_19 e :=
  conflict_iff _ _
example : tests check_22daefde6d10_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十六条（节选）　因故不能开放或者变更开放时间的，应当向园林行政主管部门报告，并提前公告。
条件下的两项义务
-/
def check_22daefde6d10_36 : Branch := ⟨.dd, "因故不能开放或者变更开放时间的", "", "向园林行政主管部门报告", "提前公告"⟩
theorem rule_22daefde6d10_36 (e) :
    evaluate check_22daefde6d10_36 e = .opposed ↔ Violated check_22daefde6d10_36 e :=
  conflict_iff _ _
example : tests check_22daefde6d10_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第九条（节选）　开山采石后，应当在规定的限期内恢复植被，防治水土流失。
分句条件义务
-/
def check_d37420083469_9 : Branch := ⟨.d, "开山采石后", "", "在规定的限期内恢复植被，防治水土流失", ""⟩
theorem rule_d37420083469_9 (e) :
    evaluate check_d37420083469_9 e = .opposed ↔ Violated check_d37420083469_9 e :=
  conflict_iff _ _
example : tests check_d37420083469_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第七条（节选）　确因突然发生的事件临时要求举行集会、游行、示威的，必须立即报告主管机关，并按规定填写《集会、游行、示威申请表》。
条件下的两项义务
-/
def check_833d1365f39a_7 : Branch := ⟨.dd, "确因突然发生的事件临时要求举行集会、游行、示威的", "", "立即报告主管机关", "按规定填写《集会、游行、示威申请表》"⟩
theorem rule_833d1365f39a_7 (e) :
    evaluate check_833d1365f39a_7 e = .opposed ↔ Violated check_833d1365f39a_7 e :=
  conflict_iff _ _
example : tests check_833d1365f39a_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十三条（节选）　接到主管机关许可决定书后决定不举行的，应当及时告知主管机关；
分句条件义务
-/
def check_833d1365f39a_13 : Branch := ⟨.d, "接到主管机关许可决定书后决定不举行的", "", "及时告知主管机关", ""⟩
theorem rule_833d1365f39a_13 (e) :
    evaluate check_833d1365f39a_13 e = .opposed ↔ Violated check_833d1365f39a_13 e :=
  conflict_iff _ _
example : tests check_833d1365f39a_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十三条（节选）　临时禁入区域划定后，应当予以公布，并设置犬只禁入标识。
条件下的两项义务
-/
def check_8d9d6755b5dc_23 : Branch := ⟨.dd, "临时禁入区域划定后", "", "予以公布", "设置犬只禁入标识"⟩
theorem rule_8d9d6755b5dc_23 (e) :
    evaluate check_8d9d6755b5dc_23 e = .opposed ↔ Violated check_8d9d6755b5dc_23 e :=
  conflict_iff _ _
example : tests check_8d9d6755b5dc_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十五条（节选）　公安机关发现犬只伤害他人或者接到犬只伤害他人报告的，应当对伤人犬只实施暂扣，并送至公安机关犬只留检机构进行检测。
条件下的两项义务
-/
def check_8d9d6755b5dc_25 : Branch := ⟨.dd, "公安机关发现犬只伤害他人或者接到犬只伤害他人报告的", "", "对伤人犬只实施暂扣", "送至公安机关犬只留检机构进行检测"⟩
theorem rule_8d9d6755b5dc_25 (e) :
    evaluate check_8d9d6755b5dc_25 e = .opposed ↔ Violated check_8d9d6755b5dc_25 e :=
  conflict_iff _ _
example : tests check_8d9d6755b5dc_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第三十三条（节选）　从事犬只诊疗、美容等经营活动的，不得影响他人正常生活，不得影响环境卫生。
条件下的两项禁止
-/
def check_8d9d6755b5dc_33 : Branch := ⟨.bb, "从事犬只诊疗、美容等经营活动的", "", "影响他人正常生活", "影响环境卫生"⟩
theorem rule_8d9d6755b5dc_33 (e) :
    evaluate check_8d9d6755b5dc_33 e = .opposed ↔ Violated check_8d9d6755b5dc_33 e :=
  conflict_iff _ _
example : tests check_8d9d6755b5dc_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十四条（节选）　新建居住区按照养老服务设施布局专项规划需要建设养老机构的，建设单位应当按照建设要求和标准，同步建设、同步验收、同步交付使用养老机构用房。
分句条件义务
-/
def check_b05487710c02_14 : Branch := ⟨.d, "新建居住区按照养老服务设施布局专项规划需要建设养老机构的", "建设单位", "按照建设要求和标准，同步建设、同步验收、同步交付使用养老机构用房", ""⟩
theorem rule_b05487710c02_14 (e) :
    evaluate check_b05487710c02_14 e = .opposed ↔ Violated check_b05487710c02_14 e :=
  conflict_iff _ _
example : tests check_b05487710c02_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十七条（节选）　任何组织和个人不得擅自改变养老服务设施使用性质，不得侵占、破坏养老服务设施。
两项禁止
-/
def check_b05487710c02_17 : Branch := ⟨.bb, "", "任何组织和个人", "擅自改变养老服务设施使用性质", "侵占、破坏养老服务设施"⟩
theorem rule_b05487710c02_17 (e) :
    evaluate check_b05487710c02_17 e = .opposed ↔ Violated check_b05487710c02_17 e :=
  conflict_iff _ _
example : tests check_b05487710c02_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第四十九条（节选）　对患有可能影响入住老年人身体健康疾病的，应当及时调整工作岗位。
分句条件义务
-/
def check_b05487710c02_49 : Branch := ⟨.d, "对患有可能影响入住老年人身体健康疾病的", "", "及时调整工作岗位", ""⟩
theorem rule_b05487710c02_49 (e) :
    evaluate check_b05487710c02_49 e = .opposed ↔ Violated check_b05487710c02_49 e :=
  conflict_iff _ _
example : tests check_b05487710c02_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第五十六条（节选）　民政部门实施监督检查时，养老机构应当予以配合，并如实提供有关材料。
条件下的两项义务
-/
def check_b05487710c02_56 : Branch := ⟨.dd, "民政部门实施监督检查时", "养老机构", "予以配合", "如实提供有关材料"⟩
theorem rule_b05487710c02_56 (e) :
    evaluate check_b05487710c02_56 e = .opposed ↔ Violated check_b05487710c02_56 e :=
  conflict_iff _ _
example : tests check_b05487710c02_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第十条（节选）　县（市、区）人民政府按照规定程序批准村庄规划后，应当及时公布，并印发有关乡（镇）、村庄。
条件下的两项义务
-/
def check_76cfd516c917_10 : Branch := ⟨.dd, "县（市、区）人民政府按照规定程序批准村庄规划后", "", "及时公布", "印发有关乡（镇）、村庄"⟩
theorem rule_76cfd516c917_10 (e) :
    evaluate check_76cfd516c917_10 e = .opposed ↔ Violated check_76cfd516c917_10 e :=
  conflict_iff _ _
example : tests check_76cfd516c917_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十一条（节选）　在争取国家基本建设投资、技术转让、技术改造等重大项目时，应当按照国家和省、市有关规定，将具备申报条件的农民专业合作社与其他企业、事业单位同等对待。
分句条件义务
-/
def check_e843eefbe43f_31 : Branch := ⟨.d, "在争取国家基本建设投资、技术转让、技术改造等重大项目时", "", "按照国家和省、市有关规定，将具备申报条件的农民专业合作社与其他企业、事业单位同等对待", ""⟩
theorem rule_e843eefbe43f_31 (e) :
    evaluate check_e843eefbe43f_31 e = .opposed ↔ Violated check_e843eefbe43f_31 e :=
  conflict_iff _ _
example : tests check_e843eefbe43f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十三条（节选）　新型墙体材料生产企业应当遵守国家有关知识产权方面的法律、法规，不得假冒他人专利生产新型墙体材料。
义务与禁止
-/
def check_fa05841297a5_13 : Branch := ⟨.db, "", "新型墙体材料生产企业", "遵守国家有关知识产权方面的法律、法规", "假冒他人专利生产新型墙体材料"⟩
theorem rule_fa05841297a5_13 (e) :
    evaluate check_fa05841297a5_13 e = .opposed ↔ Violated check_fa05841297a5_13 e :=
  conflict_iff _ _
example : tests check_fa05841297a5_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其部门不得将各自职责范围内的事项转交给居（村）民委员会承担，不得直接给居（村）民委员会安排工作任务。
两项禁止
-/
def check_d8e921adfebe_23 : Branch := ⟨.bb, "", "市、县（市、区）人民政府及其部门", "将各自职责范围内的事项转交给居（村）民委员会承担", "直接给居（村）民委员会安排工作任务"⟩
theorem rule_d8e921adfebe_23 (e) :
    evaluate check_d8e921adfebe_23 e = .opposed ↔ Violated check_d8e921adfebe_23 e :=
  conflict_iff _ _
example : tests check_d8e921adfebe_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十五条（节选）　城市供水工程竣工后，应当按照国家规定组织验收；
分句条件义务
-/
def check_ab59f7882512_15 : Branch := ⟨.d, "城市供水工程竣工后", "", "按照国家规定组织验收", ""⟩
theorem rule_ab59f7882512_15 (e) :
    evaluate check_ab59f7882512_15 e = .opposed ↔ Violated check_ab59f7882512_15 e :=
  conflict_iff _ _
example : tests check_ab59f7882512_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第三十条（节选）　逾期不缴纳的，城市公共供水企业应当及时催缴，并通知用户。
条件下的两项义务
-/
def check_ab59f7882512_30 : Branch := ⟨.dd, "逾期不缴纳的", "城市公共供水企业", "及时催缴", "通知用户"⟩
theorem rule_ab59f7882512_30 (e) :
    evaluate check_ab59f7882512_30 e = .opposed ↔ Violated check_ab59f7882512_30 e :=
  conflict_iff _ _
example : tests check_ab59f7882512_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第三十八条（节选）　因建设确需改装、迁移或者拆除城市供水设施的，建设单位应当报经行政审批部门批准，并会同供水企业采取相应的补救措施。
条件下的两项义务
-/
def check_ab59f7882512_38 : Branch := ⟨.dd, "因建设确需改装、迁移或者拆除城市供水设施的", "建设单位", "报经行政审批部门批准", "会同供水企业采取相应的补救措施"⟩
theorem rule_ab59f7882512_38 (e) :
    evaluate check_ab59f7882512_38 e = .opposed ↔ Violated check_ab59f7882512_38 e :=
  conflict_iff _ _
example : tests check_ab59f7882512_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二十六条（节选）　热用户确需改动室内供热设施的，应当向供热单位提出申请，并按照供热单位提出的技术要求改动。
条件下的两项义务
-/
def check_0d7fe684ef23_26 : Branch := ⟨.dd, "热用户确需改动室内供热设施的", "", "向供热单位提出申请", "按照供热单位提出的技术要求改动"⟩
theorem rule_0d7fe684ef23_26 (e) :
    evaluate check_0d7fe684ef23_26 e = .opposed ↔ Violated check_0d7fe684ef23_26 e :=
  conflict_iff _ _
example : tests check_0d7fe684ef23_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十二条（节选）　对已交纳热费的，供热单位应当及时供热；
分句条件义务
-/
def check_0d7fe684ef23_32 : Branch := ⟨.d, "对已交纳热费的", "供热单位", "及时供热", ""⟩
theorem rule_0d7fe684ef23_32 (e) :
    evaluate check_0d7fe684ef23_32 e = .opposed ↔ Violated check_0d7fe684ef23_32 e :=
  conflict_iff _ _
example : tests check_0d7fe684ef23_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十八条（节选）　供热单位在采暖期内未供热的，应当在每年5月31日前，按照实际未供热天数向热用户退还热费。
分句条件义务
-/
def check_0d7fe684ef23_38 : Branch := ⟨.d, "供热单位在采暖期内未供热的", "", "在每年5月31日前，按照实际未供热天数向热用户退还热费", ""⟩
theorem rule_0d7fe684ef23_38 (e) :
    evaluate check_0d7fe684ef23_38 e = .opposed ↔ Violated check_0d7fe684ef23_38 e :=
  conflict_iff _ _
example : tests check_0d7fe684ef23_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十三条（节选）　地下管网工程开工前，建设单位应当向市规划主管部门申请放线；
分句条件义务
-/
def check_95e8e9156565_13 : Branch := ⟨.d, "地下管网工程开工前", "建设单位", "向市规划主管部门申请放线", ""⟩
theorem rule_95e8e9156565_13 (e) :
    evaluate check_95e8e9156565_13 e = .opposed ↔ Violated check_95e8e9156565_13 e :=
  conflict_iff _ _
example : tests check_95e8e9156565_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十四条（节选）　确需迁移、变更的，应当经市规划主管部门批准。
分句条件义务
-/
def check_95e8e9156565_24 : Branch := ⟨.d, "确需迁移、变更的", "", "经市规划主管部门批准", ""⟩
theorem rule_95e8e9156565_24 (e) :
    evaluate check_95e8e9156565_24 e = .opposed ↔ Violated check_95e8e9156565_24 e :=
  conflict_iff _ _
example : tests check_95e8e9156565_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第十二条（节选）　申请人办理房地产交易时，应当如实向房产管理部门提交有关材料，并对材料的真实性负责。
条件下的两项义务
-/
def check_e25811167d23_12 : Branch := ⟨.dd, "申请人办理房地产交易时", "", "如实向房产管理部门提交有关材料", "对材料的真实性负责"⟩
theorem rule_e25811167d23_12 (e) :
    evaluate check_e25811167d23_12 e = .opposed ↔ Violated check_e25811167d23_12 e :=
  conflict_iff _ _
example : tests check_e25811167d23_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四十六条（节选）　非本行政区域内的房地产中介服务机构在本市从业的，应当取得工商管理部门核发的营业执照，并到房产管理部门备案。
条件下的两项义务
-/
def check_e25811167d23_46 : Branch := ⟨.dd, "非本行政区域内的房地产中介服务机构在本市从业的", "", "取得工商管理部门核发的营业执照", "到房产管理部门备案"⟩
theorem rule_e25811167d23_46 (e) :
    evaluate check_e25811167d23_46 e = .opposed ↔ Violated check_e25811167d23_46 e :=
  conflict_iff _ _
example : tests check_e25811167d23_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三十一条（节选）　城市排水设施的维护机构和单位在抢修城市排水设施、进行特殊维护作业时，应当根据作业需要向沿线用户通告暂停使用相关设施的时间，并在限定的时间内恢复设施正常运行。
条件下的两项义务
-/
def check_67c417e9b154_31 : Branch := ⟨.dd, "城市排水设施的维护机构和单位在抢修城市排水设施、进行特殊维护作业时", "", "根据作业需要向沿线用户通告暂停使用相关设施的时间", "在限定的时间内恢复设施正常运行"⟩
theorem rule_67c417e9b154_31 (e) :
    evaluate check_67c417e9b154_31 e = .opposed ↔ Violated check_67c417e9b154_31 e :=
  conflict_iff _ _
example : tests check_67c417e9b154_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十六条（节选）　在城市桥梁上设置广告牌和其他挂浮物的，设置单位应当出具相应的风载、荷载实验报告以及桥梁原设计单位的技术安全意见，并报城市桥梁行政主管部门同意。
条件下的两项义务
-/
def check_51625aff058f_26 : Branch := ⟨.dd, "在城市桥梁上设置广告牌和其他挂浮物的", "设置单位", "出具相应的风载、荷载实验报告以及桥梁原设计单位的技术安全意见", "报城市桥梁行政主管部门同意"⟩
theorem rule_51625aff058f_26 (e) :
    evaluate check_51625aff058f_26 e = .opposed ↔ Violated check_51625aff058f_26 e :=
  conflict_iff _ _
example : tests check_51625aff058f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十一条（节选）　建设单位必须按照批准的绿化工程设计方案组织施工，不得擅自更改设计方案。
义务与禁止
-/
def check_c2ddfae5d921_21 : Branch := ⟨.db, "", "建设单位", "按照批准的绿化工程设计方案组织施工", "擅自更改设计方案"⟩
theorem rule_c2ddfae5d921_21 (e) :
    evaluate check_c2ddfae5d921_21 e = .opposed ↔ Violated check_c2ddfae5d921_21 e :=
  conflict_iff _ _
example : tests check_c2ddfae5d921_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十五条（节选）　拆除违法建设工程时，规划主管部门应当发布拆除通告，并向当事人下达限期拆除决定。
条件下的两项义务
-/
def check_177735afc76c_45 : Branch := ⟨.dd, "拆除违法建设工程时", "规划主管部门", "发布拆除通告", "向当事人下达限期拆除决定"⟩
theorem rule_177735afc76c_45 (e) :
    evaluate check_177735afc76c_45 e = .opposed ↔ Violated check_177735afc76c_45 e :=
  conflict_iff _ _
example : tests check_177735afc76c_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十九条（节选）　要求自然人、法人和非法人组织提供数据的，应当在其履行法定职责的范围内依照法定的条件和程序进行，并明确数据使用的目的、范围、方式和期限。
条件下的两项义务
-/
def check_6f42d9794473_29 : Branch := ⟨.dd, "要求自然人、法人和非法人组织提供数据的", "", "在其履行法定职责的范围内依照法定的条件和程序进行", "明确数据使用的目的、范围、方式和期限"⟩
theorem rule_6f42d9794473_29 (e) :
    evaluate check_6f42d9794473_29 e = .opposed ↔ Violated check_6f42d9794473_29 e :=
  conflict_iff _ _
example : tests check_6f42d9794473_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十五条（节选）　排污单位不得破坏、损毁或者擅自拆除、闲置大气污染物排放自动监测设备，不得篡改、伪造监测数据。
两项禁止
-/
def check_a835eea91058_15 : Branch := ⟨.bb, "", "排污单位", "破坏、损毁或者擅自拆除、闲置大气污染物排放自动监测设备", "篡改、伪造监测数据"⟩
theorem rule_a835eea91058_15 (e) :
    evaluate check_a835eea91058_15 e = .opposed ↔ Violated check_a835eea91058_15 e :=
  conflict_iff _ _
example : tests check_a835eea91058_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十三条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_a835eea91058_23 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_a835eea91058_23 (e) :
    evaluate check_a835eea91058_23 e = .opposed ↔ Violated check_a835eea91058_23 e :=
  conflict_iff _ _
example : tests check_a835eea91058_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第十三条（节选）　因防护措施不力造成林木毁坏的，应当承担赔偿责任。
分句条件义务
-/
def check_66330a78c297_13 : Branch := ⟨.d, "因防护措施不力造成林木毁坏的", "", "承担赔偿责任", ""⟩
theorem rule_66330a78c297_13 (e) :
    evaluate check_66330a78c297_13 e = .opposed ↔ Violated check_66330a78c297_13 e :=
  conflict_iff _ _
example : tests check_66330a78c297_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三十三条（节选）　未经教育行政部门同意并报当地人民政府批准，不得改变幼儿园的用途。
分句条件禁止
-/
def check_b700a3725558_33 : Branch := ⟨.b, "未经教育行政部门同意并报当地人民政府批准", "", "改变幼儿园的用途", ""⟩
theorem rule_b700a3725558_33 (e) :
    evaluate check_b700a3725558_33 e = .opposed ↔ Violated check_b700a3725558_33 e :=
  conflict_iff _ _
example : tests check_b700a3725558_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三十六条（节选）　实习单位应当加强对实习学生的安全培训和管理，不得违反规定安排学生在有安全风险的场所、岗位实习。
义务与禁止
-/
def check_be0e44880a10_36 : Branch := ⟨.db, "", "实习单位", "加强对实习学生的安全培训和管理", "违反规定安排学生在有安全风险的场所、岗位实习"⟩
theorem rule_be0e44880a10_36 (e) :
    evaluate check_be0e44880a10_36 e = .opposed ↔ Violated check_be0e44880a10_36 e :=
  conflict_iff _ _
example : tests check_be0e44880a10_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十九条（节选）　不符合标准或者内容过时的，应当及时维修、更换或者拆除。
分句条件义务
-/
def check_978e1ca95937_19 : Branch := ⟨.d, "不符合标准或者内容过时的", "", "及时维修、更换或者拆除", ""⟩
theorem rule_978e1ca95937_19 (e) :
    evaluate check_978e1ca95937_19 e = .opposed ↔ Violated check_978e1ca95937_19 e :=
  conflict_iff _ _
example : tests check_978e1ca95937_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十条（节选）　降雪后，临街单位和居民应当及时清除各自卫生责任区至道路中线的积雪。
分句条件义务
-/
def check_978e1ca95937_30 : Branch := ⟨.d, "降雪后", "临街单位和居民", "及时清除各自卫生责任区至道路中线的积雪", ""⟩
theorem rule_978e1ca95937_30 (e) :
    evaluate check_978e1ca95937_30 e = .opposed ↔ Violated check_978e1ca95937_30 e :=
  conflict_iff _ _
example : tests check_978e1ca95937_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十四条（节选）　确需变更的，应当按照审批程序办理变更手续。
分句条件义务
-/
def check_ade98f2ce3fb_24 : Branch := ⟨.d, "确需变更的", "", "按照审批程序办理变更手续", ""⟩
theorem rule_ade98f2ce3fb_24 (e) :
    evaluate check_ade98f2ce3fb_24 e = .opposed ↔ Violated check_ade98f2ce3fb_24 e :=
  conflict_iff _ _
example : tests check_ade98f2ce3fb_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十五条（节选）　确需转让的，应当向规划行政部门提出申请，重新办理审批手续。
分句条件义务
-/
def check_ade98f2ce3fb_25 : Branch := ⟨.d, "确需转让的", "", "向规划行政部门提出申请，重新办理审批手续", ""⟩
theorem rule_ade98f2ce3fb_25 (e) :
    evaluate check_ade98f2ce3fb_25 e = .opposed ↔ Violated check_ade98f2ce3fb_25 e :=
  conflict_iff _ _
example : tests check_ade98f2ce3fb_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十六条（节选）　户外广告设施自批准之日起六个月内未设置的，应当向规划行政部门办理延期手续；
分句条件义务
-/
def check_ade98f2ce3fb_26 : Branch := ⟨.d, "户外广告设施自批准之日起六个月内未设置的", "", "向规划行政部门办理延期手续", ""⟩
theorem rule_ade98f2ce3fb_26 (e) :
    evaluate check_ade98f2ce3fb_26 e = .opposed ↔ Violated check_ade98f2ce3fb_26 e :=
  conflict_iff _ _
example : tests check_ade98f2ce3fb_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第八条（节选）　按照规定由地方财政补贴的，应当及时补足。
分句条件义务
-/
def check_7eeae4dcf4f9_8 : Branch := ⟨.d, "按照规定由地方财政补贴的", "", "及时补足", ""⟩
theorem rule_7eeae4dcf4f9_8 (e) :
    evaluate check_7eeae4dcf4f9_8 e = .opposed ↔ Violated check_7eeae4dcf4f9_8 e :=
  conflict_iff _ _
example : tests check_7eeae4dcf4f9_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第十二条（节选）　任何单位和个人不得向部队摊派各种费用，不得擅自要求部队提供人力、物力；
两项禁止
-/
def check_7eeae4dcf4f9_12 : Branch := ⟨.bb, "", "任何单位和个人", "向部队摊派各种费用", "擅自要求部队提供人力、物力"⟩
theorem rule_7eeae4dcf4f9_12 (e) :
    evaluate check_7eeae4dcf4f9_12 e = .opposed ↔ Violated check_7eeae4dcf4f9_12 e :=
  conflict_iff _ _
example : tests check_7eeae4dcf4f9_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第二十二条（节选）　随军前未就业的，退役军人工作主管部门应当积极组织就业培训，并优先推荐就业；
条件下的两项义务
-/
def check_7eeae4dcf4f9_22 : Branch := ⟨.dd, "随军前未就业的", "退役军人工作主管部门", "积极组织就业培训", "优先推荐就业"⟩
theorem rule_7eeae4dcf4f9_22 (e) :
    evaluate check_7eeae4dcf4f9_22 e = .opposed ↔ Violated check_7eeae4dcf4f9_22 e :=
  conflict_iff _ _
example : tests check_7eeae4dcf4f9_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第十五条（节选）　文物保护单位的所有人或者使用人改变的，所有人或者使用人应当及时报告当地文物主管部门，并与文物主管部门重新签订文物保护责任书。
条件下的两项义务
-/
def check_b305528cc6c1_15 : Branch := ⟨.dd, "文物保护单位的所有人或者使用人改变的", "所有人或者使用人", "及时报告当地文物主管部门", "与文物主管部门重新签订文物保护责任书"⟩
theorem rule_b305528cc6c1_15 (e) :
    evaluate check_b305528cc6c1_15 e = .opposed ↔ Violated check_b305528cc6c1_15 e :=
  conflict_iff _ _
example : tests check_b305528cc6c1_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十六条（节选）　未经鉴定的，不得交易。
分句条件禁止
-/
def check_b305528cc6c1_26 : Branch := ⟨.b, "未经鉴定的", "", "交易", ""⟩
theorem rule_b305528cc6c1_26 (e) :
    evaluate check_b305528cc6c1_26 e = .opposed ↔ Violated check_b305528cc6c1_26 e :=
  conflict_iff _ _
example : tests check_b305528cc6c1_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十三条（节选）　确需新建住宅的，应当符合晋阳古城遗址保护规划，并按照国家规定的有关程序报批。
条件下的两项义务
-/
def check_ce1786100d58_13 : Branch := ⟨.dd, "确需新建住宅的", "", "符合晋阳古城遗址保护规划", "按照国家规定的有关程序报批"⟩
theorem rule_ce1786100d58_13 (e) :
    evaluate check_ce1786100d58_13 e = .opposed ↔ Violated check_ce1786100d58_13 e :=
  conflict_iff _ _
example : tests check_ce1786100d58_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十一条（节选）　未经鉴定和评估的，不得引入。
分句条件禁止
-/
def check_d7d3b02e592c_21 : Branch := ⟨.b, "未经鉴定和评估的", "", "引入", ""⟩
theorem rule_d7d3b02e592c_21 (e) :
    evaluate check_d7d3b02e592c_21 e = .opposed ↔ Violated check_d7d3b02e592c_21 e :=
  conflict_iff _ _
example : tests check_d7d3b02e592c_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十一条（节选）　机动车排气污染定期检验或者监督抽测结果不符合机动车大气污染物排放标准的，应当进行维修；
分句条件义务
-/
def check_6ba9e0822b7a_21 : Branch := ⟨.d, "机动车排气污染定期检验或者监督抽测结果不符合机动车大气污染物排放标准的", "", "进行维修", ""⟩
theorem rule_6ba9e0822b7a_21 (e) :
    evaluate check_6ba9e0822b7a_21 e = .opposed ↔ Violated check_6ba9e0822b7a_21 e :=
  conflict_iff _ _
example : tests check_6ba9e0822b7a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十七条（节选）　被检查单位应当积极配合，不得阻挠、妨碍检查活动。
义务与禁止
-/
def check_79e935a19015_17 : Branch := ⟨.db, "", "被检查单位", "积极配合", "阻挠、妨碍检查活动"⟩
theorem rule_79e935a19015_17 (e) :
    evaluate check_79e935a19015_17 e = .opposed ↔ Violated check_79e935a19015_17 e :=
  conflict_iff _ _
example : tests check_79e935a19015_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十四条（节选）　医疗卫生机构对确诊患有可能造成下一代出现严重缺陷或者严重遗传性疾病的，应当向当事人或者监护人说明情况，提出医学意见。
分句条件义务
-/
def check_5adcd3d18e69_14 : Branch := ⟨.d, "医疗卫生机构对确诊患有可能造成下一代出现严重缺陷或者严重遗传性疾病的", "", "向当事人或者监护人说明情况，提出医学意见", ""⟩
theorem rule_5adcd3d18e69_14 (e) :
    evaluate check_5adcd3d18e69_14 e = .opposed ↔ Violated check_5adcd3d18e69_14 e :=
  conflict_iff _ _
example : tests check_5adcd3d18e69_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第十八条（节选）　任何单位和个人不得伪造、变造、买卖居住证或者买卖、使用伪造、变造的居住证，不得骗取、冒领、出租、出借、转让居住证。
两项禁止
-/
def check_66864027d765_18 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、变造、买卖居住证或者买卖、使用伪造、变造的居住证", "骗取、冒领、出租、出借、转让居住证"⟩
theorem rule_66864027d765_18 (e) :
    evaluate check_66864027d765_18 e = .opposed ↔ Violated check_66864027d765_18 e :=
  conflict_iff _ _
example : tests check_66864027d765_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第九条（节选）　新建房屋出售前，开发建设单位应当将房产主管部门确定的物业管理区域在商品房买卖合同中明示，并按照规定向市房产主管部门备案。
条件下的两项义务
-/
def check_a9475638fdb3_9 : Branch := ⟨.dd, "新建房屋出售前", "开发建设单位", "将房产主管部门确定的物业管理区域在商品房买卖合同中明示", "按照规定向市房产主管部门备案"⟩
theorem rule_a9475638fdb3_9 (e) :
    evaluate check_a9475638fdb3_9 e = .opposed ↔ Violated check_a9475638fdb3_9 e :=
  conflict_iff _ _
example : tests check_a9475638fdb3_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第四十一条（节选）　业主、物业使用人应当按照房屋权属证书载明的用途使用房屋，不得擅自改变其使用性质。
义务与禁止
-/
def check_a9475638fdb3_41 : Branch := ⟨.db, "", "业主、物业使用人", "按照房屋权属证书载明的用途使用房屋", "擅自改变其使用性质"⟩
theorem rule_a9475638fdb3_41 (e) :
    evaluate check_a9475638fdb3_41 e = .opposed ↔ Violated check_a9475638fdb3_41 e :=
  conflict_iff _ _
example : tests check_a9475638fdb3_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第四十二条（节选）　用于出售的，应当优先出售给本物业管理区域内的业主；
分句条件义务
-/
def check_a9475638fdb3_42 : Branch := ⟨.d, "用于出售的", "", "优先出售给本物业管理区域内的业主", ""⟩
theorem rule_a9475638fdb3_42 (e) :
    evaluate check_a9475638fdb3_42 e = .opposed ↔ Violated check_a9475638fdb3_42 e :=
  conflict_iff _ _
example : tests check_a9475638fdb3_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第三十三条（节选）　投放人不按照规定分拣的，管理责任人应当报告市容环境卫生管理机构处理。
分句条件义务
-/
def check_785c70d9d9af_33 : Branch := ⟨.d, "投放人不按照规定分拣的", "管理责任人", "报告市容环境卫生管理机构处理", ""⟩
theorem rule_785c70d9d9af_33 (e) :
    evaluate check_785c70d9d9af_33 e = .opposed ↔ Violated check_785c70d9d9af_33 e :=
  conflict_iff _ _
example : tests check_785c70d9d9af_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第十一条（节选）　销售时，应当向消费者提供产品质量合格证和发票，并告知所售电动自行车的安全驾驶知识和注意事项。
条件下的两项义务
-/
def check_034014c7c57e_11 : Branch := ⟨.dd, "销售时", "", "向消费者提供产品质量合格证和发票", "告知所售电动自行车的安全驾驶知识和注意事项"⟩
theorem rule_034014c7c57e_11 (e) :
    evaluate check_034014c7c57e_11 e = .opposed ↔ Violated check_034014c7c57e_11 e :=
  conflict_iff _ _
example : tests check_034014c7c57e_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十四条（节选）　电梯经营单位销售电梯时，应当查验电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明、主要部件型式试验报告等文件，并建立检查验收和销售记录等制度。
条件下的两项义务
-/
def check_efcbc5125ba5_14 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "查验电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明、主要部件型式试验报告等文件", "建立检查验收和销售记录等制度"⟩
theorem rule_efcbc5125ba5_14 (e) :
    evaluate check_efcbc5125ba5_14 e = .opposed ↔ Violated check_efcbc5125ba5_14 e :=
  conflict_iff _ _
example : tests check_efcbc5125ba5_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第二十七条（节选）　电梯维护保养单位不得转包、分包或者以授权、委托、挂靠等方式变相转包、分包维护保养业务，不得指派不具有相应资格的人员从事维护保养。
两项禁止
-/
def check_efcbc5125ba5_27 : Branch := ⟨.bb, "", "电梯维护保养单位", "转包、分包或者以授权、委托、挂靠等方式变相转包、分包维护保养业务", "指派不具有相应资格的人员从事维护保养"⟩
theorem rule_efcbc5125ba5_27 (e) :
    evaluate check_efcbc5125ba5_27 e = .opposed ↔ Violated check_efcbc5125ba5_27 e :=
  conflict_iff _ _
example : tests check_efcbc5125ba5_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十二条（节选）　科技经费使用计划经审核批准后，承担项目的单位或者个人应当严格按计划实施，并接受主管部门监督。
条件下的两项义务
-/
def check_7aa0757f96b2_32 : Branch := ⟨.dd, "科技经费使用计划经审核批准后", "承担项目的单位或者个人", "严格按计划实施", "接受主管部门监督"⟩
theorem rule_7aa0757f96b2_32 (e) :
    evaluate check_7aa0757f96b2_32 e = .opposed ↔ Violated check_7aa0757f96b2_32 e :=
  conflict_iff _ _
example : tests check_7aa0757f96b2_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十四条（节选）　获准购置大型科学仪器设备或者新建研究试验基地的，相关行政管理部门应当在项目合同或者项目批准文件中，明确开放共享的相关要求。
分句条件义务
-/
def check_1e83094b3ac4_14 : Branch := ⟨.d, "获准购置大型科学仪器设备或者新建研究试验基地的", "相关行政管理部门", "在项目合同或者项目批准文件中，明确开放共享的相关要求", ""⟩
theorem rule_1e83094b3ac4_14 (e) :
    evaluate check_1e83094b3ac4_14 e = .opposed ↔ Violated check_1e83094b3ac4_14 e :=
  conflict_iff _ _
example : tests check_1e83094b3ac4_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十七条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_ed9f88aacf0d_17 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_ed9f88aacf0d_17 (e) :
    evaluate check_ed9f88aacf0d_17 e = .opposed ↔ Violated check_ed9f88aacf0d_17 e :=
  conflict_iff _ _
example : tests check_ed9f88aacf0d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十八条（节选）　生活废水排放达到核定排放量的，应当进行废水的再生利用；
分句条件义务
-/
def check_85861e3d6f3a_28 : Branch := ⟨.d, "生活废水排放达到核定排放量的", "", "进行废水的再生利用", ""⟩
theorem rule_85861e3d6f3a_28 (e) :
    evaluate check_85861e3d6f3a_28 e = .opposed ↔ Violated check_85861e3d6f3a_28 e :=
  conflict_iff _ _
example : tests check_85861e3d6f3a_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十六条（节选）　4.在机动车道上停车时，不得从车辆左侧上、下车；
分句条件禁止
-/
def check_58a46af76686_36 : Branch := ⟨.b, "4.在机动车道上停车时", "", "从车辆左侧上、下车", ""⟩
theorem rule_58a46af76686_36 (e) :
    evaluate check_58a46af76686_36 e = .opposed ↔ Violated check_58a46af76686_36 e :=
  conflict_iff _ _
example : tests check_58a46af76686_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
