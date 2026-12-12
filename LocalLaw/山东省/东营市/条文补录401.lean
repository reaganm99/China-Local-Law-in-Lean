import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第二十七条（节选）　市、县（区）人民政府有关部门应当依法制定行政审批中介服务事项目录，并向社会公开。
并列义务
-/
def check_23826127f011_27 : Clause := .both "市、县（区）人民政府有关部门" "依法制定行政审批中介服务事项目录" "向社会公开"
theorem rule_23826127f011_27 (f : Key → Fact) :
    evaluate check_23826127f011_27 f = .opposed ↔ Opposed check_23826127f011_27 f :=
  opposed_iff _ _
example : probes check_23826127f011_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十四条（节选）　因需要调整公共健身场地的，自然资源和规划部门应当按照法定程序审查变更后的设计方案。
条件义务
-/
def check_0bd4a23a317b_14 : Clause := .duty "因需要调整公共健身场地的" "自然资源和规划部门" "按照法定程序审查变更后的设计方案"
theorem rule_0bd4a23a317b_14 (f : Key → Fact) :
    evaluate check_0bd4a23a317b_14 f = .opposed ↔ Opposed check_0bd4a23a317b_14 f :=
  opposed_iff _ _
example : probes check_0bd4a23a317b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十一条（节选）　实行低收费的，应当对未成年人、老年人、残疾人、现役军人、退役军人给予优惠。
条件义务
-/
def check_0bd4a23a317b_21 : Clause := .duty "实行低收费的" "" "对未成年人、老年人、残疾人、现役军人、退役军人给予优惠"
theorem rule_0bd4a23a317b_21 (f : Key → Fact) :
    evaluate check_0bd4a23a317b_21 f = .opposed ↔ Opposed check_0bd4a23a317b_21 f :=
  opposed_iff _ _
example : probes check_0bd4a23a317b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十三条（节选）　经批准拆除公共体育场地设施或者改变其功能、用途的，应当依照国家有关法律、行政法规的规定先行择地重建。
条件义务
-/
def check_0bd4a23a317b_23 : Clause := .duty "经批准拆除公共体育场地设施或者改变其功能、用途的" "" "依照国家有关法律、行政法规的规定先行择地重建"
theorem rule_0bd4a23a317b_23 (f : Key → Fact) :
    evaluate check_0bd4a23a317b_23 f = .opposed ↔ Opposed check_0bd4a23a317b_23 f :=
  opposed_iff _ _
example : probes check_0bd4a23a317b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十七条（节选）　学校应当每学年开展覆盖本校各年级全体学生的体质健康测试工作，并在校内公布学生体质健康测试总体结果。
并列义务
-/
def check_0bd4a23a317b_47 : Clause := .both "学校" "每学年开展覆盖本校各年级全体学生的体质健康测试工作" "在校内公布学生体质健康测试总体结果"
theorem rule_0bd4a23a317b_47 (f : Key → Fact) :
    evaluate check_0bd4a23a317b_47 f = .opposed ↔ Opposed check_0bd4a23a317b_47 f :=
  opposed_iff _ _
example : probes check_0bd4a23a317b_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十二条（节选）　个人养犬的，应当在办理养犬登记后向所在物业服务企业备案。
条件义务
-/
def check_9ef7b94ca5c5_22 : Clause := .duty "个人养犬的" "" "在办理养犬登记后向所在物业服务企业备案"
theorem rule_9ef7b94ca5c5_22 (f : Key → Fact) :
    evaluate check_9ef7b94ca5c5_22 f = .opposed ↔ Opposed check_9ef7b94ca5c5_22 f :=
  opposed_iff _ _
example : probes check_9ef7b94ca5c5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_797c8ad1598d_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_797c8ad1598d_31 (f : Key → Fact) :
    evaluate check_797c8ad1598d_31 f = .opposed ↔ Opposed check_797c8ad1598d_31 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_797c8ad1598d_38 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_797c8ad1598d_38 (f : Key → Fact) :
    evaluate check_797c8ad1598d_38 f = .opposed ↔ Opposed check_797c8ad1598d_38 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_797c8ad1598d_68 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_797c8ad1598d_68 (f : Key → Fact) :
    evaluate check_797c8ad1598d_68 f = .opposed ↔ Opposed check_797c8ad1598d_68 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第二十条（节选）　转移危险废物的，应当执行危险废物转移联单制度。
条件义务
-/
def check_5c5dc70739f4_20 : Clause := .duty "转移危险废物的" "" "执行危险废物转移联单制度"
theorem rule_5c5dc70739f4_20 (f : Key → Fact) :
    evaluate check_5c5dc70739f4_20 f = .opposed ↔ Opposed check_5c5dc70739f4_20 f :=
  opposed_iff _ _
example : probes check_5c5dc70739f4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四十四条（节选）　申请利用临时建设从事临时建设工程规划许可之外的经营活动的，相关部门不得办理有关手续。
条件禁止
-/
def check_4a91a1a6dd0d_44 : Clause := .ban "申请利用临时建设从事临时建设工程规划许可之外的经营活动的" "相关部门" "办理有关手续"
theorem rule_4a91a1a6dd0d_44 (f : Key → Fact) :
    evaluate check_4a91a1a6dd0d_44 f = .opposed ↔ Opposed check_4a91a1a6dd0d_44 f :=
  opposed_iff _ _
example : probes check_4a91a1a6dd0d_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十四条（节选）　建筑外立面出现残损、污损、严重变色的，应当及时清洗、修缮或者粉刷。
条件义务
-/
def check_3d281de1720f_14 : Clause := .duty "建筑外立面出现残损、污损、严重变色的" "" "及时清洗、修缮或者粉刷"
theorem rule_3d281de1720f_14 (f : Key → Fact) :
    evaluate check_3d281de1720f_14 f = .opposed ↔ Opposed check_3d281de1720f_14 f :=
  opposed_iff _ _
example : probes check_3d281de1720f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十三条（节选）　出现破旧污损的，产权单位或者养护单位应当及时维护或者更换。
条件义务
-/
def check_3d281de1720f_33 : Clause := .duty "出现破旧污损的" "产权单位或者养护单位" "及时维护或者更换"
theorem rule_3d281de1720f_33 (f : Key → Fact) :
    evaluate check_3d281de1720f_33 f = .opposed ↔ Opposed check_3d281de1720f_33 f :=
  opposed_iff _ _
example : probes check_3d281de1720f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第四十三条（节选）　在其他区域内烧烤的，应当使用无烟烧烤炉具。
条件义务
-/
def check_68710c08cc61_43 : Clause := .duty "在其他区域内烧烤的" "" "使用无烟烧烤炉具"
theorem rule_68710c08cc61_43 (f : Key → Fact) :
    evaluate check_68710c08cc61_43 f = .opposed ↔ Opposed check_68710c08cc61_43 f :=
  opposed_iff _ _
example : probes check_68710c08cc61_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第十五条（节选）　从事海洋开发作业活动以及建设港口、海洋牧场的，应当依法布设航标。
条件义务
-/
def check_2e3bed6c48d0_15 : Clause := .duty "从事海洋开发作业活动以及建设港口、海洋牧场的" "" "依法布设航标"
theorem rule_2e3bed6c48d0_15 (f : Key → Fact) :
    evaluate check_2e3bed6c48d0_15 f = .opposed ↔ Opposed check_2e3bed6c48d0_15 f :=
  opposed_iff _ _
example : probes check_2e3bed6c48d0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十条（节选）　有关部门和机构发现疑似无船名船号、无船籍港、无船舶证书船舶的，应当向发现地县（区）人民政府申请开展认定工作。
条件义务
-/
def check_2e3bed6c48d0_20 : Clause := .duty "有关部门和机构发现疑似无船名船号、无船籍港、无船舶证书船舶的" "" "向发现地县（区）人民政府申请开展认定工作"
theorem rule_2e3bed6c48d0_20 (f : Key → Fact) :
    evaluate check_2e3bed6c48d0_20 f = .opposed ↔ Opposed check_2e3bed6c48d0_20 f :=
  opposed_iff _ _
example : probes check_2e3bed6c48d0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十一条（节选）　船舶进出安全作业区或者靠离海上作业平台、装卸站进行货物装卸、驳运、人员上下、作业、物资补给或者污染物接收的，应当向海事管理机构报告船舶进出港信息。
条件义务
-/
def check_2e3bed6c48d0_41 : Clause := .duty "船舶进出安全作业区或者靠离海上作业平台、装卸站进行货物装卸、驳运、人员上下、作业、物资补给或者污染物接收的" "" "向海事管理机构报告船舶进出港信息"
theorem rule_2e3bed6c48d0_41 (f : Key → Fact) :
    evaluate check_2e3bed6c48d0_41 f = .opposed ↔ Opposed check_2e3bed6c48d0_41 f :=
  opposed_iff _ _
example : probes check_2e3bed6c48d0_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十二条（节选）　因保护和整治修复海岸带使相关权利人的合法权益受到损失的，应当按照有关规定给予补偿或者赔偿。
条件义务
-/
def check_1613ce2759a8_32 : Clause := .duty "因保护和整治修复海岸带使相关权利人的合法权益受到损失的" "" "按照有关规定给予补偿或者赔偿"
theorem rule_1613ce2759a8_32 (f : Key → Fact) :
    evaluate check_1613ce2759a8_32 f = .opposed ↔ Opposed check_1613ce2759a8_32 f :=
  opposed_iff _ _
example : probes check_1613ce2759a8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十三条（节选）　确需修改的，应当按照原批准程序办理。
条件义务
-/
def check_68bcc2768834_13 : Clause := .duty "确需修改的" "" "按照原批准程序办理"
theorem rule_68bcc2768834_13 (f : Key → Fact) :
    evaluate check_68bcc2768834_13 f = .opposed ↔ Opposed check_68bcc2768834_13 f :=
  opposed_iff _ _
example : probes check_68bcc2768834_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第二十七条（节选）　城市建成区内饲养宠物的，应当即时清理宠物在道路、广场、公园和其他公共场所的排泄物。
条件义务
-/
def check_43baf589ed49_27 : Clause := .duty "城市建成区内饲养宠物的" "" "即时清理宠物在道路、广场、公园和其他公共场所的排泄物"
theorem rule_43baf589ed49_27 (f : Key → Fact) :
    evaluate check_43baf589ed49_27 f = .opposed ↔ Opposed check_43baf589ed49_27 f :=
  opposed_iff _ _
example : probes check_43baf589ed49_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十一条（节选）　市、县（区）疾病预防控制机构应当开展病媒生物监测，并及时将监测结果报告同级爱卫会。
并列义务
-/
def check_43baf589ed49_31 : Clause := .both "市、县（区）疾病预防控制机构" "开展病媒生物监测" "及时将监测结果报告同级爱卫会"
theorem rule_43baf589ed49_31 (f : Key → Fact) :
    evaluate check_43baf589ed49_31 f = .opposed ↔ Opposed check_43baf589ed49_31 f :=
  opposed_iff _ _
example : probes check_43baf589ed49_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十二条（节选）　管理责任人发现收集、运输单位不符合分类收集、运输要求的，应当及时向县（区）生活垃圾分类管理主管部门报告。
条件义务
-/
def check_6c99f1471f73_22 : Clause := .duty "管理责任人发现收集、运输单位不符合分类收集、运输要求的" "" "及时向县（区）生活垃圾分类管理主管部门报告"
theorem rule_6c99f1471f73_22 (f : Key → Fact) :
    evaluate check_6c99f1471f73_22 f = .opposed ↔ Opposed check_6c99f1471f73_22 f :=
  opposed_iff _ _
example : probes check_6c99f1471f73_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十三条（节选）　因突发事件无法正常收集、运输和处理的，应当立即向县（区）生活垃圾分类管理主管部门报告并做好相关工作。
条件义务
-/
def check_6c99f1471f73_33 : Clause := .duty "因突发事件无法正常收集、运输和处理的" "" "立即向县（区）生活垃圾分类管理主管部门报告并做好相关工作"
theorem rule_6c99f1471f73_33 (f : Key → Fact) :
    evaluate check_6c99f1471f73_33 f = .opposed ↔ Opposed check_6c99f1471f73_33 f :=
  opposed_iff _ _
example : probes check_6c99f1471f73_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十条（节选）　无法办理的，应当及时向乡镇（街道）网格化工作机构报告。
条件义务
-/
def check_cec95c5852a0_20 : Clause := .duty "无法办理的" "" "及时向乡镇（街道）网格化工作机构报告"
theorem rule_cec95c5852a0_20 (f : Key → Fact) :
    evaluate check_cec95c5852a0_20 f = .opposed ↔ Opposed check_cec95c5852a0_20 f :=
  opposed_iff _ _
example : probes check_cec95c5852a0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第四条（节选）　未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
条件禁止
-/
def check_106482520aac_4 : Clause := .ban "未经论证或者经论证不符合水资源强制性约束控制指标的" "规划审批机关" "批准该规划"
theorem rule_106482520aac_4 (f : Key → Fact) :
    evaluate check_106482520aac_4 f = .opposed ↔ Opposed check_106482520aac_4 f :=
  opposed_iff _ _
example : probes check_106482520aac_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十四条（节选）　确需修改的，应当按照原规划编制程序报批、备案、公布。
条件义务
-/
def check_5658314f30bb_14 : Clause := .duty "确需修改的" "" "按照原规划编制程序报批、备案、公布"
theorem rule_5658314f30bb_14 (f : Key → Fact) :
    evaluate check_5658314f30bb_14 f = .opposed ↔ Opposed check_5658314f30bb_14 f :=
  opposed_iff _ _
example : probes check_5658314f30bb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十五条（节选）　临时占用的，应当在占用期满后一年内恢复林地植被和林业生产条件、湿地面积和生态条件。
条件义务
-/
def check_5658314f30bb_15 : Clause := .duty "临时占用的" "" "在占用期满后一年内恢复林地植被和林业生产条件、湿地面积和生态条件"
theorem rule_5658314f30bb_15 (f : Key → Fact) :
    evaluate check_5658314f30bb_15 f = .opposed ↔ Opposed check_5658314f30bb_15 f :=
  opposed_iff _ _
example : probes check_5658314f30bb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
