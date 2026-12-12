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

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十一条（节选）　市人大常委会接受市人民检察院检察长的辞职后，应当报经最高人民检察院检察长提请全国人民代表大会常务委员会批准。
阶段义务
-/
def check_989fe93b7488_11 : Clause := .duty "市人大常委会接受市人民检察院检察长的辞职后" "" "报经最高人民检察院检察长提请全国人民代表大会常务委员会批准"
theorem rule_989fe93b7488_11 (f : Key → Fact) :
    evaluate check_989fe93b7488_11 f = .opposed ↔ Opposed check_989fe93b7488_11 f :=
  opposed_iff _ _
example : probes check_989fe93b7488_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十九条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，法制工作委员会应当将审查结果书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_0c36f6d1d318_39 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "法制工作委员会" "将审查结果书面或者口头反馈审查要求、审查建议提起人"
theorem rule_0c36f6d1d318_39 (f : Key → Fact) :
    evaluate check_0c36f6d1d318_39 f = .opposed ↔ Opposed check_0c36f6d1d318_39 f :=
  opposed_iff _ _
example : probes check_0c36f6d1d318_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十八条（节选）　各项工作报告经各代表团审议后，有关机关应当根据代表的意见进行补充、修改。
阶段义务
-/
def check_afc2181346ad_38 : Clause := .duty "各项工作报告经各代表团审议后" "有关机关" "根据代表的意见进行补充、修改"
theorem rule_afc2181346ad_38 (f : Key → Fact) :
    evaluate check_afc2181346ad_38 f = .opposed ↔ Opposed check_afc2181346ad_38 f :=
  opposed_iff _ _
example : probes check_afc2181346ad_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十九条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加。
阶段义务
-/
def check_afc2181346ad_39 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会代表参加"
theorem rule_afc2181346ad_39 (f : Key → Fact) :
    evaluate check_afc2181346ad_39 f = .opposed ↔ Opposed check_afc2181346ad_39 f :=
  opposed_iff _ _
example : probes check_afc2181346ad_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十条（节选）　规划和自然资源行政主管部门在审批建设项目用地时，应当保证热源厂、换热站、中继泵站和管线的建设用地。
阶段义务
-/
def check_0ce0f903c0b2_10 : Clause := .duty "规划和自然资源行政主管部门在审批建设项目用地时" "" "保证热源厂、换热站、中继泵站和管线的建设用地"
theorem rule_0ce0f903c0b2_10 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_10 f = .opposed ↔ Opposed check_0ce0f903c0b2_10 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十二条（节选）　供热设施发生突发性故障后，供热单位应当立即进行抢修。
阶段义务
-/
def check_0ce0f903c0b2_32 : Clause := .duty "供热设施发生突发性故障后" "供热单位" "立即进行抢修"
theorem rule_0ce0f903c0b2_32 (f : Key → Fact) :
    evaluate check_0ce0f903c0b2_32 f = .opposed ↔ Opposed check_0ce0f903c0b2_32 f :=
  opposed_iff _ _
example : probes check_0ce0f903c0b2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十七条（节选）　科技人员兼职或者离岗从事科技成果转化活动期间，不得损害或者侵占本单位合法权益。
阶段禁止
-/
def check_6fa23c517bf7_17 : Clause := .ban "科技人员兼职或者离岗从事科技成果转化活动期间" "" "损害或者侵占本单位合法权益"
theorem rule_6fa23c517bf7_17 (f : Key → Fact) :
    evaluate check_6fa23c517bf7_17 f = .opposed ↔ Opposed check_6fa23c517bf7_17 f :=
  opposed_iff _ _
example : probes check_6fa23c517bf7_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十六条（节选）　公园管理机构与活动举办人签订协议前，公园管理机构应当取得市容园林行政管理部门的同意。
阶段义务
-/
def check_f36e820925ef_26 : Clause := .duty "公园管理机构与活动举办人签订协议前" "公园管理机构" "取得市容园林行政管理部门的同意"
theorem rule_f36e820925ef_26 (f : Key → Fact) :
    evaluate check_f36e820925ef_26 f = .opposed ↔ Opposed check_f36e820925ef_26 f :=
  opposed_iff _ _
example : probes check_f36e820925ef_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十三条（节选）　公路养护作业人员作业时，应当穿着统一的安全标志服。
阶段义务
-/
def check_14204e7dde11_23 : Clause := .duty "公路养护作业人员作业时" "" "穿着统一的安全标志服"
theorem rule_14204e7dde11_23 (f : Key → Fact) :
    evaluate check_14204e7dde11_23 f = .opposed ↔ Opposed check_14204e7dde11_23 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十四条（节选）　因公路养护、施工需要确定料场和取土、取水处时，沿线区、乡镇人民政府应当给予协助。
阶段义务
-/
def check_14204e7dde11_24 : Clause := .duty "因公路养护、施工需要确定料场和取土、取水处时" "沿线区、乡镇人民政府" "给予协助"
theorem rule_14204e7dde11_24 (f : Key → Fact) :
    evaluate check_14204e7dde11_24 f = .opposed ↔ Opposed check_14204e7dde11_24 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十七条（节选）　未经市人民政府批准，任何单位和个人不得在公路上设置收费站点。
批准或同意等前提
-/
def check_14204e7dde11_37 : Clause := .ban "未经市人民政府批准" "任何单位和个人" "在公路上设置收费站点"
theorem rule_14204e7dde11_37 (f : Key → Fact) :
    evaluate check_14204e7dde11_37 f = .opposed ↔ Opposed check_14204e7dde11_37 f :=
  opposed_iff _ _
example : probes check_14204e7dde11_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第二十四条（节选）　畜牧部门在检疫或者检查中发现狂犬时，应当依法采取扑灭措施。
阶段义务
-/
def check_47538edad17c_24 : Clause := .duty "畜牧部门在检疫或者检查中发现狂犬时" "" "依法采取扑灭措施"
theorem rule_47538edad17c_24 (f : Key → Fact) :
    evaluate check_47538edad17c_24 f = .opposed ↔ Opposed check_47538edad17c_24 f :=
  opposed_iff _ _
example : probes check_47538edad17c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十条（节选）　村集体经济组织管理机构的负责人离任时，应当对其进行审计。
阶段义务
-/
def check_3983896a840e_20 : Clause := .duty "村集体经济组织管理机构的负责人离任时" "" "对其进行审计"
theorem rule_3983896a840e_20 (f : Key → Fact) :
    evaluate check_3983896a840e_20 f = .opposed ↔ Opposed check_3983896a840e_20 f :=
  opposed_iff _ _
example : probes check_3983896a840e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十条（节选）　从事农业实用技术培训、农业特有工种培训的专职教师在评定职称时，应当将其从事农民教育培训的业务水平和实绩作为业务考核的主要内容。
阶段义务
-/
def check_4cf63227d35b_10 : Clause := .duty "从事农业实用技术培训、农业特有工种培训的专职教师在评定职称时" "" "将其从事农民教育培训的业务水平和实绩作为业务考核的主要内容"
theorem rule_4cf63227d35b_10 (f : Key → Fact) :
    evaluate check_4cf63227d35b_10 f = .opposed ↔ Opposed check_4cf63227d35b_10 f :=
  opposed_iff _ _
example : probes check_4cf63227d35b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第十七条（节选）　出售农药时，应当开具相应的销售凭证。
阶段义务
-/
def check_adb92337add6_17 : Clause := .duty "出售农药时" "" "开具相应的销售凭证"
theorem rule_adb92337add6_17 (f : Key → Fact) :
    evaluate check_adb92337add6_17 f = .opposed ↔ Opposed check_adb92337add6_17 f :=
  opposed_iff _ _
example : probes check_adb92337add6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第九条（节选）　公民、法人或者其他组织报名参加听证会并要求作为陈述人时，应当简要说明对听证事项所持观点。
阶段义务
-/
def check_e57897d929e7_9 : Clause := .duty "公民、法人或者其他组织报名参加听证会并要求作为陈述人时" "" "简要说明对听证事项所持观点"
theorem rule_e57897d929e7_9 (f : Key → Fact) :
    evaluate check_e57897d929e7_9 f = .opposed ↔ Opposed check_e57897d929e7_9 f :=
  opposed_iff _ _
example : probes check_e57897d929e7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第二十九条（节选）　发生动物疫病时，各级人民政府、动物防疫主管部门应当按照国家有关规定采取相应控制措施。
阶段义务
-/
def check_1be1187dbca8_29 : Clause := .duty "发生动物疫病时" "各级人民政府、动物防疫主管部门" "按照国家有关规定采取相应控制措施"
theorem rule_1be1187dbca8_29 (f : Key → Fact) :
    evaluate check_1be1187dbca8_29 f = .opposed ↔ Opposed check_1be1187dbca8_29 f :=
  opposed_iff _ _
example : probes check_1be1187dbca8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第三十八条（节选）　动物卫生监督机构接到检疫申报后，应当及时指派官方兽医对动物、动物产品实施检疫。
阶段义务
-/
def check_1be1187dbca8_38 : Clause := .duty "动物卫生监督机构接到检疫申报后" "" "及时指派官方兽医对动物、动物产品实施检疫"
theorem rule_1be1187dbca8_38 (f : Key → Fact) :
    evaluate check_1be1187dbca8_38 f = .opposed ↔ Opposed check_1be1187dbca8_38 f :=
  opposed_iff _ _
example : probes check_1be1187dbca8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第二十三条（节选）　劳动保障行政部门作出行政处罚决定后，当事人应当在行政处罚决定的期限内予以履行。
阶段义务
-/
def check_fdd56c4e47df_23 : Clause := .duty "劳动保障行政部门作出行政处罚决定后" "当事人" "在行政处罚决定的期限内予以履行"
theorem rule_fdd56c4e47df_23 (f : Key → Fact) :
    evaluate check_fdd56c4e47df_23 f = .opposed ↔ Opposed check_fdd56c4e47df_23 f :=
  opposed_iff _ _
example : probes check_fdd56c4e47df_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十八条（节选）　街道办事处召开涉及群众切身利益、关系社区建设管理的重要会议时，应当邀请人大街道工委的组成人员参加。
阶段义务
-/
def check_ce5d489fbbe3_18 : Clause := .duty "街道办事处召开涉及群众切身利益、关系社区建设管理的重要会议时" "" "邀请人大街道工委的组成人员参加"
theorem rule_ce5d489fbbe3_18 (f : Key → Fact) :
    evaluate check_ce5d489fbbe3_18 f = .opposed ↔ Opposed check_ce5d489fbbe3_18 f :=
  opposed_iff _ _
example : probes check_ce5d489fbbe3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第三十三条（节选）　政党、人民团体和选民推荐代表候选人时，应当向选举委员会介绍候选人的情况。
阶段义务
-/
def check_6c08b68ed8d9_33 : Clause := .duty "政党、人民团体和选民推荐代表候选人时" "" "向选举委员会介绍候选人的情况"
theorem rule_6c08b68ed8d9_33 (f : Key → Fact) :
    evaluate check_6c08b68ed8d9_33 f = .opposed ↔ Opposed check_6c08b68ed8d9_33 f :=
  opposed_iff _ _
example : probes check_6c08b68ed8d9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第六条（节选）　房地产开发企业向市建设行政主管部门申报商品房建设投资计划时，应当提供商品房项目资本金证明。
阶段义务
-/
def check_9e9379235293_6 : Clause := .duty "房地产开发企业向市建设行政主管部门申报商品房建设投资计划时" "" "提供商品房项目资本金证明"
theorem rule_9e9379235293_6 (f : Key → Fact) :
    evaluate check_9e9379235293_6 f = .opposed ↔ Opposed check_9e9379235293_6 f :=
  opposed_iff _ _
example : probes check_9e9379235293_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十二条（节选）　土壤污染重点监管单位生产经营用地的用途变更或者在其土地使用权收回、转让前，应当由土地使用权人按照规定进行土壤污染状况调查。
阶段义务
-/
def check_3edf90c2581f_42 : Clause := .duty "土壤污染重点监管单位生产经营用地的用途变更或者在其土地使用权收回、转让前" "" "由土地使用权人按照规定进行土壤污染状况调查"
theorem rule_3edf90c2581f_42 (f : Key → Fact) :
    evaluate check_3edf90c2581f_42 f = .opposed ↔ Opposed check_3edf90c2581f_42 f :=
  opposed_iff _ _
example : probes check_3edf90c2581f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十九条（节选）　在本市地下空间规划区域内进行各类凿井和打井活动前，应当查询地下空间规划和地下设施信息资料。
阶段义务
-/
def check_d03b7849f840_19 : Clause := .duty "在本市地下空间规划区域内进行各类凿井和打井活动前" "" "查询地下空间规划和地下设施信息资料"
theorem rule_d03b7849f840_19 (f : Key → Fact) :
    evaluate check_d03b7849f840_19 f = .opposed ↔ Opposed check_d03b7849f840_19 f :=
  opposed_iff _ _
example : probes check_d03b7849f840_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十五条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_2f5eb3d9452c_25 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_2f5eb3d9452c_25 (f : Key → Fact) :
    evaluate check_2f5eb3d9452c_25 f = .opposed ↔ Opposed check_2f5eb3d9452c_25 f :=
  opposed_iff _ _
example : probes check_2f5eb3d9452c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十二条（节选）　法制委员会与市人民代表大会有关专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_2f5eb3d9452c_32 : Clause := .duty "法制委员会与市人民代表大会有关专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_2f5eb3d9452c_32 (f : Key → Fact) :
    evaluate check_2f5eb3d9452c_32 f = .opposed ↔ Opposed check_2f5eb3d9452c_32 f :=
  opposed_iff _ _
example : probes check_2f5eb3d9452c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十五条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_c2f1437f4504_25 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_c2f1437f4504_25 (f : Key → Fact) :
    evaluate check_c2f1437f4504_25 f = .opposed ↔ Opposed check_c2f1437f4504_25 f :=
  opposed_iff _ _
example : probes check_c2f1437f4504_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第九条（节选）　在本市进行城市建设开发和旧区改建时，应当按照城市供水发展规划同步建设城市供水设施。
阶段义务
-/
def check_bbd99c4fbf77_9 : Clause := .duty "在本市进行城市建设开发和旧区改建时" "" "按照城市供水发展规划同步建设城市供水设施"
theorem rule_bbd99c4fbf77_9 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_9 f = .opposed ↔ Opposed check_bbd99c4fbf77_9 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十四条（节选）　新建、扩建、改建的建筑物高度对水压要求超过本市规定的供水水压标准时，建设单位应当设置二次供水设施。
阶段义务
-/
def check_bbd99c4fbf77_24 : Clause := .duty "新建、扩建、改建的建筑物高度对水压要求超过本市规定的供水水压标准时" "建设单位" "设置二次供水设施"
theorem rule_bbd99c4fbf77_24 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_24 f = .opposed ↔ Opposed check_bbd99c4fbf77_24 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十五条（节选）　建设二次供水设施的单位在办理建设工程临时用水时，应当与供水企业就二次供水设计方案进行协商。
阶段义务
-/
def check_bbd99c4fbf77_25 : Clause := .duty "建设二次供水设施的单位在办理建设工程临时用水时" "" "与供水企业就二次供水设计方案进行协商"
theorem rule_bbd99c4fbf77_25 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_25 f = .opposed ↔ Opposed check_bbd99c4fbf77_25 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十六条（节选）　新建居民住宅的二次供水设施验收完成后，建设单位应当移交供水企业统一管理。
阶段义务
-/
def check_bbd99c4fbf77_26 : Clause := .duty "新建居民住宅的二次供水设施验收完成后" "建设单位" "移交供水企业统一管理"
theorem rule_bbd99c4fbf77_26 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_26 f = .opposed ↔ Opposed check_bbd99c4fbf77_26 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十二条（节选）　供水企业接到城市公共供水设施跑水、漏水事故报告后，应当立即进行抢修。
阶段义务
-/
def check_bbd99c4fbf77_42 : Clause := .duty "供水企业接到城市公共供水设施跑水、漏水事故报告后" "" "立即进行抢修"
theorem rule_bbd99c4fbf77_42 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_42 f = .opposed ↔ Opposed check_bbd99c4fbf77_42 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十四条（节选）　建设工程开工前，建设单位应当查明地下城市供水设施情况。
阶段义务
-/
def check_bbd99c4fbf77_44 : Clause := .duty "建设工程开工前" "建设单位" "查明地下城市供水设施情况"
theorem rule_bbd99c4fbf77_44 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_44 f = .opposed ↔ Opposed check_bbd99c4fbf77_44 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十七条（节选）　供水企业或者城市供水设施管理单位在接到用户有关城市供水设施损坏或者漏水通知后，应当及时修复。
阶段义务
-/
def check_bbd99c4fbf77_47 : Clause := .duty "供水企业或者城市供水设施管理单位在接到用户有关城市供水设施损坏或者漏水通知后" "" "及时修复"
theorem rule_bbd99c4fbf77_47 (f : Key → Fact) :
    evaluate check_bbd99c4fbf77_47 f = .opposed ↔ Opposed check_bbd99c4fbf77_47 f :=
  opposed_iff _ _
example : probes check_bbd99c4fbf77_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十九条（节选）　城市更新项目建设完成后，市有关部门和区人民政府应当强化城市更新项目后期运营的指导和服务。
阶段义务
-/
def check_b8083ba54a43_29 : Clause := .duty "城市更新项目建设完成后" "市有关部门和区人民政府" "强化城市更新项目后期运营的指导和服务"
theorem rule_b8083ba54a43_29 (f : Key → Fact) :
    evaluate check_b8083ba54a43_29 f = .opposed ↔ Opposed check_b8083ba54a43_29 f :=
  opposed_iff _ _
example : probes check_b8083ba54a43_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十三条（节选）　城市道路建设工程竣工后，城市道路建设单位应当组织验收。
阶段义务
-/
def check_8bb03f697d33_13 : Clause := .duty "城市道路建设工程竣工后" "城市道路建设单位" "组织验收"
theorem rule_8bb03f697d33_13 (f : Key → Fact) :
    evaluate check_8bb03f697d33_13 f = .opposed ↔ Opposed check_8bb03f697d33_13 f :=
  opposed_iff _ _
example : probes check_8bb03f697d33_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十条（节选）　在执行特殊施工任务时，公安交通管理部门应当保证其顺利通行。
阶段义务
-/
def check_8bb03f697d33_20 : Clause := .duty "在执行特殊施工任务时" "公安交通管理部门" "保证其顺利通行"
theorem rule_8bb03f697d33_20 (f : Key → Fact) :
    evaluate check_8bb03f697d33_20 f = .opposed ↔ Opposed check_8bb03f697d33_20 f :=
  opposed_iff _ _
example : probes check_8bb03f697d33_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第三十五条（节选）　车辆通过桥梁时，应当在标志牌标示的重量、高度、速度范围内通行。
阶段义务
-/
def check_8bb03f697d33_35 : Clause := .duty "车辆通过桥梁时" "" "在标志牌标示的重量、高度、速度范围内通行"
theorem rule_8bb03f697d33_35 (f : Key → Fact) :
    evaluate check_8bb03f697d33_35 f = .opposed ↔ Opposed check_8bb03f697d33_35 f :=
  opposed_iff _ _
example : probes check_8bb03f697d33_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第十五条（节选）　新建、改建、扩建城镇排水管道与城镇公共排水设施连接前，建设单位应当与城镇排水设施维护运营单位协商办理连接事宜。
阶段义务
-/
def check_4973dc53ebc4_15 : Clause := .duty "新建、改建、扩建城镇排水管道与城镇公共排水设施连接前" "建设单位" "与城镇排水设施维护运营单位协商办理连接事宜"
theorem rule_4973dc53ebc4_15 (f : Key → Fact) :
    evaluate check_4973dc53ebc4_15 f = .opposed ↔ Opposed check_4973dc53ebc4_15 f :=
  opposed_iff _ _
example : probes check_4973dc53ebc4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第十六条（节选）　城镇排水设施、污水处理设施建设工程竣工后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_4973dc53ebc4_16 : Clause := .duty "城镇排水设施、污水处理设施建设工程竣工后" "建设单位" "依法组织竣工验收"
theorem rule_4973dc53ebc4_16 (f : Key → Fact) :
    evaluate check_4973dc53ebc4_16 f = .opposed ↔ Opposed check_4973dc53ebc4_16 f :=
  opposed_iff _ _
example : probes check_4973dc53ebc4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十一条（节选）　城镇排水主管部门或者生态环境部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_4973dc53ebc4_31 : Clause := .duty "城镇排水主管部门或者生态环境部门接到报告后" "" "及时核查处理"
theorem rule_4973dc53ebc4_31 (f : Key → Fact) :
    evaluate check_4973dc53ebc4_31 f = .opposed ↔ Opposed check_4973dc53ebc4_31 f :=
  opposed_iff _ _
example : probes check_4973dc53ebc4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十九条（节选）　建设工程开工前，建设单位应当查明工程建设范围内地下城镇排水设施、污水处理设施和再生水利用设施的相关情况。
阶段义务
-/
def check_4973dc53ebc4_49 : Clause := .duty "建设工程开工前" "建设单位" "查明工程建设范围内地下城镇排水设施、污水处理设施和再生水利用设施的相关情况"
theorem rule_4973dc53ebc4_49 (f : Key → Fact) :
    evaluate check_4973dc53ebc4_49 f = .opposed ↔ Opposed check_4973dc53ebc4_49 f :=
  opposed_iff _ _
example : probes check_4973dc53ebc4_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第二十八条（节选）　在接受拓展性使用或者参加拓展性临床试验前，患者、受试者或者其监护人应当按照国家有关规定签署知情同意书。
阶段义务
-/
def check_1b004e01d568_28 : Clause := .duty "在接受拓展性使用或者参加拓展性临床试验前" "患者、受试者或者其监护人" "按照国家有关规定签署知情同意书"
theorem rule_1b004e01d568_28 (f : Key → Fact) :
    evaluate check_1b004e01d568_28 f = .opposed ↔ Opposed check_1b004e01d568_28 f :=
  opposed_iff _ _
example : probes check_1b004e01d568_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第十条（节选）　用人单位破产、撤销、解散、合并、分立以及其他原因终止时，应当按照法定程序清偿欠缴的失业保险费。
阶段义务
-/
def check_e62550966361_10 : Clause := .duty "用人单位破产、撤销、解散、合并、分立以及其他原因终止时" "" "按照法定程序清偿欠缴的失业保险费"
theorem rule_e62550966361_10 (f : Key → Fact) :
    evaluate check_e62550966361_10 f = .opposed ↔ Opposed check_e62550966361_10 f :=
  opposed_iff _ _
example : probes check_e62550966361_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十九条（节选）　各级人民政府在规划和建设基础设施、开展城市更新时，应当按照相关规定配建保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施。
阶段义务
-/
def check_a245b9d067f2_29 : Clause := .duty "各级人民政府在规划和建设基础设施、开展城市更新时" "" "按照相关规定配建保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施"
theorem rule_a245b9d067f2_29 (f : Key → Fact) :
    evaluate check_a245b9d067f2_29 f = .opposed ↔ Opposed check_a245b9d067f2_29 f :=
  opposed_iff _ _
example : probes check_a245b9d067f2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第八条（节选）　居民委员会、村民委员会发现区域内的生产经营单位存在事故隐患或者安全生产违法行为时，应当向所在地人民政府或者有关部门报告。
阶段义务
-/
def check_7628bfb9f148_8 : Clause := .duty "居民委员会、村民委员会发现区域内的生产经营单位存在事故隐患或者安全生产违法行为时" "" "向所在地人民政府或者有关部门报告"
theorem rule_7628bfb9f148_8 (f : Key → Fact) :
    evaluate check_7628bfb9f148_8 f = .opposed ↔ Opposed check_7628bfb9f148_8 f :=
  opposed_iff _ _
example : probes check_7628bfb9f148_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第三十九条（节选）　当发生异常情况时，监护人员应当立即组织作业人员撤离现场。
阶段义务
-/
def check_7628bfb9f148_39 : Clause := .duty "当发生异常情况时" "监护人员" "立即组织作业人员撤离现场"
theorem rule_7628bfb9f148_39 (f : Key → Fact) :
    evaluate check_7628bfb9f148_39 f = .opposed ↔ Opposed check_7628bfb9f148_39 f :=
  opposed_iff _ _
example : probes check_7628bfb9f148_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第五十九条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_7628bfb9f148_59 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_7628bfb9f148_59 (f : Key → Fact) :
    evaluate check_7628bfb9f148_59 f = .opposed ↔ Opposed check_7628bfb9f148_59 f :=
  opposed_iff _ _
example : probes check_7628bfb9f148_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_05ecc0f8c64e_50 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_05ecc0f8c64e_50 (f : Key → Fact) :
    evaluate check_05ecc0f8c64e_50 f = .opposed ↔ Opposed check_05ecc0f8c64e_50 f :=
  opposed_iff _ _
example : probes check_05ecc0f8c64e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第十六条（节选）　在目录中的建设项目审批、核准和重要产品设计定型时，市和区县人民政府有关部门应当征求军队有关部门的意见。
阶段义务
-/
def check_3a0d0d1d67c3_16 : Clause := .duty "在目录中的建设项目审批、核准和重要产品设计定型时" "市和区县人民政府有关部门" "征求军队有关部门的意见"
theorem rule_3a0d0d1d67c3_16 (f : Key → Fact) :
    evaluate check_3a0d0d1d67c3_16 f = .opposed ↔ Opposed check_3a0d0d1d67c3_16 f :=
  opposed_iff _ _
example : probes check_3a0d0d1d67c3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十九条（节选）　工会主席、副主席任期未满时，不得随意调动其工作。
阶段禁止
-/
def check_e3ecc4fc9aeb_19 : Clause := .ban "工会主席、副主席任期未满时" "" "随意调动其工作"
theorem rule_e3ecc4fc9aeb_19 (f : Key → Fact) :
    evaluate check_e3ecc4fc9aeb_19 f = .opposed ↔ Opposed check_e3ecc4fc9aeb_19 f :=
  opposed_iff _ _
example : probes check_e3ecc4fc9aeb_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十条（节选）　按照国家有关规定享受离休、退休、退职待遇的归侨、侨眷出境定居后，应当每年向原单位或者负责支付养老金的社会保险经办机构提供由我国驻其所在国外交(领事)机构或者所在国的公证机构出具的本人生存证明。
阶段义务
-/
def check_c74f1b2cd4e7_20 : Clause := .duty "按照国家有关规定享受离休、退休、退职待遇的归侨、侨眷出境定居后" "" "每年向原单位或者负责支付养老金的社会保险经办机构提供由我国驻其所在国外交(领事)机构或者所在国的公证机构出具的本人生存证明"
theorem rule_c74f1b2cd4e7_20 (f : Key → Fact) :
    evaluate check_c74f1b2cd4e7_20 f = .opposed ↔ Opposed check_c74f1b2cd4e7_20 f :=
  opposed_iff _ _
example : probes check_c74f1b2cd4e7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第二十八条（节选）　未经林业行政主管部门批准，任何单位和个人不得在山区水土保持林、水源涵养林和封山育林区采挖或者移植林木。
批准或同意等前提
-/
def check_2e2c415bb730_28 : Clause := .ban "未经林业行政主管部门批准" "任何单位和个人" "在山区水土保持林、水源涵养林和封山育林区采挖或者移植林木"
theorem rule_2e2c415bb730_28 (f : Key → Fact) :
    evaluate check_2e2c415bb730_28 f = .opposed ↔ Opposed check_2e2c415bb730_28 f :=
  opposed_iff _ _
example : probes check_2e2c415bb730_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十条（节选）　本市在建立和实施医疗保险制度时，应当保障老年人的基本医疗需要。
阶段义务
-/
def check_cfb3ec064d78_10 : Clause := .duty "本市在建立和实施医疗保险制度时" "" "保障老年人的基本医疗需要"
theorem rule_cfb3ec064d78_10 (f : Key → Fact) :
    evaluate check_cfb3ec064d78_10 f = .opposed ↔ Opposed check_cfb3ec064d78_10 f :=
  opposed_iff _ _
example : probes check_cfb3ec064d78_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第十条（节选）　集会、游行、示威的负责人向主管机关递交《集会游行示威申请书》时，应当向主管机关交验本人《居民身份证》和其他有效的身份证件。
阶段义务
-/
def check_630fae7820ff_10 : Clause := .duty "集会、游行、示威的负责人向主管机关递交《集会游行示威申请书》时" "" "向主管机关交验本人《居民身份证》和其他有效的身份证件"
theorem rule_630fae7820ff_10 (f : Key → Fact) :
    evaluate check_630fae7820ff_10 f = .opposed ↔ Opposed check_630fae7820ff_10 f :=
  opposed_iff _ _
example : probes check_630fae7820ff_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十四条（节选）　未经市人民政府批准，不得在中心广场、解放北园地区、和平路、滨江道举行集会、游行、示威。
批准或同意等前提
-/
def check_630fae7820ff_24 : Clause := .ban "未经市人民政府批准" "" "在中心广场、解放北园地区、和平路、滨江道举行集会、游行、示威"
theorem rule_630fae7820ff_24 (f : Key → Fact) :
    evaluate check_630fae7820ff_24 f = .opposed ↔ Opposed check_630fae7820ff_24 f :=
  opposed_iff _ _
example : probes check_630fae7820ff_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第二十一条（节选）　审计人员向有关单位和个人进行调查时，应当出示工作证件、通知书副本等有关证件和文书。
阶段义务
-/
def check_6a4c89ac941f_21 : Clause := .duty "审计人员向有关单位和个人进行调查时" "" "出示工作证件、通知书副本等有关证件和文书"
theorem rule_6a4c89ac941f_21 (f : Key → Fact) :
    evaluate check_6a4c89ac941f_21 f = .opposed ↔ Opposed check_6a4c89ac941f_21 f :=
  opposed_iff _ _
example : probes check_6a4c89ac941f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第二十条（节选）　交通运输行政管理部门授予线路经营权时，应当确定客运公共交通站名。
阶段义务
-/
def check_1c2db3962bd1_20 : Clause := .duty "交通运输行政管理部门授予线路经营权时" "" "确定客运公共交通站名"
theorem rule_1c2db3962bd1_20 (f : Key → Fact) :
    evaluate check_1c2db3962bd1_20 f = .opposed ↔ Opposed check_1c2db3962bd1_20 f :=
  opposed_iff _ _
example : probes check_1c2db3962bd1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第二十三条（节选）　经营者取得线路经营权后，交通运输行政管理部门应当核发线路经营权证书。
阶段义务
-/
def check_1c2db3962bd1_23 : Clause := .duty "经营者取得线路经营权后" "交通运输行政管理部门" "核发线路经营权证书"
theorem rule_1c2db3962bd1_23 (f : Key → Fact) :
    evaluate check_1c2db3962bd1_23 f = .opposed ↔ Opposed check_1c2db3962bd1_23 f :=
  opposed_iff _ _
example : probes check_1c2db3962bd1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第八条（节选）　人民法院在审理离婚案件时，应当对有未成年子女的夫妻双方提供家庭教育指导。
阶段义务
-/
def check_c3fd5a83cc88_8 : Clause := .duty "人民法院在审理离婚案件时" "" "对有未成年子女的夫妻双方提供家庭教育指导"
theorem rule_c3fd5a83cc88_8 (f : Key → Fact) :
    evaluate check_c3fd5a83cc88_8 f = .opposed ↔ Opposed check_c3fd5a83cc88_8 f :=
  opposed_iff _ _
example : probes check_c3fd5a83cc88_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十九条（节选）　医疗保健机构在开展婚前保健、孕产期保健、儿童保健、预防接种等服务时，应当对有关成年人、未成年人的父母或者其他监护人开展科学养育知识和婴幼儿早期发展的宣传和指导。
阶段义务
-/
def check_c3fd5a83cc88_39 : Clause := .duty "医疗保健机构在开展婚前保健、孕产期保健、儿童保健、预防接种等服务时" "" "对有关成年人、未成年人的父母或者其他监护人开展科学养育知识和婴幼儿早期发展的宣传和指导"
theorem rule_c3fd5a83cc88_39 (f : Key → Fact) :
    evaluate check_c3fd5a83cc88_39 f = .opposed ↔ Opposed check_c3fd5a83cc88_39 f :=
  opposed_iff _ _
example : probes check_c3fd5a83cc88_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三十六条（节选）　施工起重机械、盾构机械和桩工成孔机械在本市初次使用前，其产权单位应当向建设行政主管部门备案。
阶段义务
-/
def check_a0e88c5e36be_36 : Clause := .duty "施工起重机械、盾构机械和桩工成孔机械在本市初次使用前" "其产权单位" "向建设行政主管部门备案"
theorem rule_a0e88c5e36be_36 (f : Key → Fact) :
    evaluate check_a0e88c5e36be_36 f = .opposed ↔ Opposed check_a0e88c5e36be_36 f :=
  opposed_iff _ _
example : probes check_a0e88c5e36be_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第四十条（节选）　施工起重机械、盾构机械和整体提升脚手架、模板等自升式架设设施安装调试、顶升、附着、下降完毕后，应当经施工单位验收合格后方可使用。
阶段义务
-/
def check_a0e88c5e36be_40 : Clause := .duty "施工起重机械、盾构机械和整体提升脚手架、模板等自升式架设设施安装调试、顶升、附着、下降完毕后" "" "经施工单位验收合格后方可使用"
theorem rule_a0e88c5e36be_40 (f : Key → Fact) :
    evaluate check_a0e88c5e36be_40 f = .opposed ↔ Opposed check_a0e88c5e36be_40 f :=
  opposed_iff _ _
example : probes check_a0e88c5e36be_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十条（节选）　建设单位收到施工单位的竣工报告后，应当组织建设工程竣工验收。
阶段义务
-/
def check_300eb0c46c61_20 : Clause := .duty "建设单位收到施工单位的竣工报告后" "" "组织建设工程竣工验收"
theorem rule_300eb0c46c61_20 (f : Key → Fact) :
    evaluate check_300eb0c46c61_20 f = .opposed ↔ Opposed check_300eb0c46c61_20 f :=
  opposed_iff _ _
example : probes check_300eb0c46c61_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十四条（节选）　新兵起运时，市和区人民政府应当组织欢送。
阶段义务
-/
def check_944667664713_24 : Clause := .duty "新兵起运时" "市和区人民政府" "组织欢送"
theorem rule_944667664713_24 (f : Key → Fact) :
    evaluate check_944667664713_24 f = .opposed ↔ Opposed check_944667664713_24 f :=
  opposed_iff _ _
example : probes check_944667664713_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第十六条（节选）　房地产转让时，当事人应当签订书面合同。
阶段义务
-/
def check_fd2c5a07b0f7_16 : Clause := .duty "房地产转让时" "当事人" "签订书面合同"
theorem rule_fd2c5a07b0f7_16 (f : Key → Fact) :
    evaluate check_fd2c5a07b0f7_16 f = .opposed ↔ Opposed check_fd2c5a07b0f7_16 f :=
  opposed_iff _ _
example : probes check_fd2c5a07b0f7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十一条（节选）　区、县房屋安全使用行政主管部门接到房屋管理服务单位报告后，应当及时予以查处。
阶段义务
-/
def check_e762b438bbcc_11 : Clause := .duty "区、县房屋安全使用行政主管部门接到房屋管理服务单位报告后" "" "及时予以查处"
theorem rule_e762b438bbcc_11 (f : Key → Fact) :
    evaluate check_e762b438bbcc_11 f = .opposed ↔ Opposed check_e762b438bbcc_11 f :=
  opposed_iff _ _
example : probes check_e762b438bbcc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十六条（节选）　房屋修缮工程竣工后，修缮责任人应当组织有关单位进行验收。
阶段义务
-/
def check_e762b438bbcc_16 : Clause := .duty "房屋修缮工程竣工后" "修缮责任人" "组织有关单位进行验收"
theorem rule_e762b438bbcc_16 (f : Key → Fact) :
    evaluate check_e762b438bbcc_16 f = .opposed ↔ Opposed check_e762b438bbcc_16 f :=
  opposed_iff _ _
example : probes check_e762b438bbcc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十八条（节选）　新增用卡点位时，用卡场景业务主管部门应当提前统筹考虑社会保障卡的应用。
阶段义务
-/
def check_40bc20663135_18 : Clause := .duty "新增用卡点位时" "用卡场景业务主管部门" "提前统筹考虑社会保障卡的应用"
theorem rule_40bc20663135_18 (f : Key → Fact) :
    evaluate check_40bc20663135_18 f = .opposed ↔ Opposed check_40bc20663135_18 f :=
  opposed_iff _ _
example : probes check_40bc20663135_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十三条（节选）　人力资源和社会保障部门接到有关跨省市社会保障卡一卡通事项的投诉举报后，应当及时转相关省市依法办理。
阶段义务
-/
def check_40bc20663135_23 : Clause := .duty "人力资源和社会保障部门接到有关跨省市社会保障卡一卡通事项的投诉举报后" "" "及时转相关省市依法办理"
theorem rule_40bc20663135_23 (f : Key → Fact) :
    evaluate check_40bc20663135_23 f = .opposed ↔ Opposed check_40bc20663135_23 f :=
  opposed_iff _ _
example : probes check_40bc20663135_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十一条（节选）　文物保护单位核定公布后，应当依法划定保护范围。
阶段义务
-/
def check_1168d93fa383_11 : Clause := .duty "文物保护单位核定公布后" "" "依法划定保护范围"
theorem rule_1168d93fa383_11 (f : Key → Fact) :
    evaluate check_1168d93fa383_11 f = .opposed ↔ Opposed check_1168d93fa383_11 f :=
  opposed_iff _ _
example : probes check_1168d93fa383_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十四条（节选）　市无线电管理部门组织开展无线电监测工作时，相关场所、设施的所有人或者使用人应当为其监测工作提供必要的便利条件。
阶段义务
-/
def check_a9f4e770646b_24 : Clause := .duty "市无线电管理部门组织开展无线电监测工作时" "相关场所、设施的所有人或者使用人" "为其监测工作提供必要的便利条件"
theorem rule_a9f4e770646b_24 (f : Key → Fact) :
    evaluate check_a9f4e770646b_24 f = .opposed ↔ Opposed check_a9f4e770646b_24 f :=
  opposed_iff _ _
example : probes check_a9f4e770646b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十四条（节选）　发现未成年人有重大生理、心理疾病等情况时，应当及时告知家长。
阶段义务
-/
def check_e3984df81cb9_34 : Clause := .duty "发现未成年人有重大生理、心理疾病等情况时" "" "及时告知家长"
theorem rule_e3984df81cb9_34 (f : Key → Fact) :
    evaluate check_e3984df81cb9_34 f = .opposed ↔ Opposed check_e3984df81cb9_34 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十条（节选）　公共场所发生突发事件时，应当优先救护未成年人。
阶段义务
-/
def check_e3984df81cb9_40 : Clause := .duty "公共场所发生突发事件时" "" "优先救护未成年人"
theorem rule_e3984df81cb9_40 (f : Key → Fact) :
    evaluate check_e3984df81cb9_40 f = .opposed ↔ Opposed check_e3984df81cb9_40 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十二条（节选）　机动车与非机动车驾驶人行车时，应当主动避让未成年人。
阶段义务
-/
def check_e3984df81cb9_42 : Clause := .duty "机动车与非机动车驾驶人行车时" "" "主动避让未成年人"
theorem rule_e3984df81cb9_42 (f : Key → Fact) :
    evaluate check_e3984df81cb9_42 f = .opposed ↔ Opposed check_e3984df81cb9_42 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十六条（节选）　任何组织或者个人在网络空间制作、发布、传播不适宜未成年人内容的信息时，应当以显著方式提示。
阶段义务
-/
def check_e3984df81cb9_56 : Clause := .duty "任何组织或者个人在网络空间制作、发布、传播不适宜未成年人内容的信息时" "" "以显著方式提示"
theorem rule_e3984df81cb9_56 (f : Key → Fact) :
    evaluate check_e3984df81cb9_56 f = .opposed ↔ Opposed check_e3984df81cb9_56 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第七十三条（节选）　公安机关、人民检察院、人民法院在办理被害人为未成年人的性侵害或者暴力伤害案件过程中，应当依法给予被害人特别保护。
阶段义务
-/
def check_e3984df81cb9_73 : Clause := .duty "公安机关、人民检察院、人民法院在办理被害人为未成年人的性侵害或者暴力伤害案件过程中" "" "依法给予被害人特别保护"
theorem rule_e3984df81cb9_73 (f : Key → Fact) :
    evaluate check_e3984df81cb9_73 f = .opposed ↔ Opposed check_e3984df81cb9_73 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第九条（节选）　村民选举委员会产生后，应当将名单报乡、民族乡、镇的村民委员会选举工作领导小组备案。
阶段义务
-/
def check_86e101a0c174_9 : Clause := .duty "村民选举委员会产生后" "" "将名单报乡、民族乡、镇的村民委员会选举工作领导小组备案"
theorem rule_86e101a0c174_9 (f : Key → Fact) :
    evaluate check_86e101a0c174_9 f = .opposed ↔ Opposed check_86e101a0c174_9 f :=
  opposed_iff _ _
example : probes check_86e101a0c174_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十八条（节选）　投票选举时，应当召开选举大会。
阶段义务
-/
def check_86e101a0c174_28 : Clause := .duty "投票选举时" "" "召开选举大会"
theorem rule_86e101a0c174_28 (f : Key → Fact) :
    evaluate check_86e101a0c174_28 f = .opposed ↔ Opposed check_86e101a0c174_28 f :=
  opposed_iff _ _
example : probes check_86e101a0c174_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_a01d2347a516_23 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者档案馆移交档案"
theorem rule_a01d2347a516_23 (f : Key → Fact) :
    evaluate check_a01d2347a516_23 f = .opposed ↔ Opposed check_a01d2347a516_23 f :=
  opposed_iff _ _
example : probes check_a01d2347a516_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十条（节选）　民办学校取得办学许可证后，应当依法办理相关登记。
阶段义务
-/
def check_34d0618c519f_10 : Clause := .duty "民办学校取得办学许可证后" "" "依法办理相关登记"
theorem rule_34d0618c519f_10 (f : Key → Fact) :
    evaluate check_34d0618c519f_10 f = .opposed ↔ Opposed check_34d0618c519f_10 f :=
  opposed_iff _ _
example : probes check_34d0618c519f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第十七条（节选）　具有大气环境影响评价资格的单位进行工程建设项目大气环境影响评价时，应当使用气象主管机构提供或者经其审查的气象资料。
阶段义务
-/
def check_791c271d9640_17 : Clause := .duty "具有大气环境影响评价资格的单位进行工程建设项目大气环境影响评价时" "" "使用气象主管机构提供或者经其审查的气象资料"
theorem rule_791c271d9640_17 (f : Key → Fact) :
    evaluate check_791c271d9640_17 f = .opposed ↔ Opposed check_791c271d9640_17 f :=
  opposed_iff _ _
example : probes check_791c271d9640_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十一条（节选）　建设单位安排施工时，应当按照规定的位置和界限进行。
阶段义务
-/
def check_f3f9cd133403_31 : Clause := .duty "建设单位安排施工时" "" "按照规定的位置和界限进行"
theorem rule_f3f9cd133403_31 (f : Key → Fact) :
    evaluate check_f3f9cd133403_31 f = .opposed ↔ Opposed check_f3f9cd133403_31 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十三条（节选）　在法律法规的颁布实施日、国家规定的纪念日、主题日等期间，相关部门应当集中组织开展相应的法治宣传教育活动。
阶段义务
-/
def check_aac27703cae1_23 : Clause := .duty "在法律法规的颁布实施日、国家规定的纪念日、主题日等期间" "相关部门" "集中组织开展相应的法治宣传教育活动"
theorem rule_aac27703cae1_23 (f : Key → Fact) :
    evaluate check_aac27703cae1_23 f = .opposed ↔ Opposed check_aac27703cae1_23 f :=
  opposed_iff _ _
example : probes check_aac27703cae1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十一条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_fdd73ddfb5d6_21 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_fdd73ddfb5d6_21 (f : Key → Fact) :
    evaluate check_fdd73ddfb5d6_21 f = .opposed ↔ Opposed check_fdd73ddfb5d6_21 f :=
  opposed_iff _ _
example : probes check_fdd73ddfb5d6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十五条（节选）　海洋工程项目建设过程中和完成后，海洋行政主管部门应当对海洋工程项目实际用海情况及时核查。
阶段义务
-/
def check_8d1b01266d62_25 : Clause := .duty "海洋工程项目建设过程中和完成后" "海洋行政主管部门" "对海洋工程项目实际用海情况及时核查"
theorem rule_8d1b01266d62_25 (f : Key → Fact) :
    evaluate check_8d1b01266d62_25 f = .opposed ↔ Opposed check_8d1b01266d62_25 f :=
  opposed_iff _ _
example : probes check_8d1b01266d62_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第九条（节选）　在消防安全宣传月期间，本市各级人民政府及有关部门、负有消防安全责任的单位应当集中开展消防安全宣传教育活动。
阶段义务
-/
def check_cc42897975d9_9 : Clause := .duty "在消防安全宣传月期间" "本市各级人民政府及有关部门、负有消防安全责任的单位" "集中开展消防安全宣传教育活动"
theorem rule_cc42897975d9_9 (f : Key → Fact) :
    evaluate check_cc42897975d9_9 f = .opposed ↔ Opposed check_cc42897975d9_9 f :=
  opposed_iff _ _
example : probes check_cc42897975d9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三十八条（节选）　市规划资源主管部门在批准重要湿地修复方案前，应当征求市水务、城市管理、生态环境、农业农村等有关部门的意见。
阶段义务
-/
def check_39ebd596ca3b_38 : Clause := .duty "市规划资源主管部门在批准重要湿地修复方案前" "" "征求市水务、城市管理、生态环境、农业农村等有关部门的意见"
theorem rule_39ebd596ca3b_38 (f : Key → Fact) :
    evaluate check_39ebd596ca3b_38 f = .opposed ↔ Opposed check_39ebd596ca3b_38 f :=
  opposed_iff _ _
example : probes check_39ebd596ca3b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三十九条（节选）　验收合格后，市规划资源主管部门应当依法公开修复情况。
阶段义务
-/
def check_39ebd596ca3b_39 : Clause := .duty "验收合格后" "市规划资源主管部门" "依法公开修复情况"
theorem rule_39ebd596ca3b_39 (f : Key → Fact) :
    evaluate check_39ebd596ca3b_39 f = .opposed ↔ Opposed check_39ebd596ca3b_39 f :=
  opposed_iff _ _
example : probes check_39ebd596ca3b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第三十条（节选）　安全隐患消除后，燃气经营企业应当在二十四小时内恢复供气。
阶段义务
-/
def check_df29656f29ec_30 : Clause := .duty "安全隐患消除后" "燃气经营企业" "在二十四小时内恢复供气"
theorem rule_df29656f29ec_30 (f : Key → Fact) :
    evaluate check_df29656f29ec_30 f = .opposed ↔ Opposed check_df29656f29ec_30 f :=
  opposed_iff _ _
example : probes check_df29656f29ec_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第十九条（节选）　市场监管、药品监督和卫生部门在办理食品生产、食品流通、餐饮服务或者公共场所的行政许可时，应当按照规定的职责和方式审查其病媒生物预防控制设施。
阶段义务
-/
def check_cdf1fbc5e57d_19 : Clause := .duty "市场监管、药品监督和卫生部门在办理食品生产、食品流通、餐饮服务或者公共场所的行政许可时" "" "按照规定的职责和方式审查其病媒生物预防控制设施"
theorem rule_cdf1fbc5e57d_19 (f : Key → Fact) :
    evaluate check_cdf1fbc5e57d_19 f = .opposed ↔ Opposed check_cdf1fbc5e57d_19 f :=
  opposed_iff _ _
example : probes check_cdf1fbc5e57d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十六条（节选）　物业服务企业对物业共用部位、共用设施设备进行维修、养护时，相关业主和物业使用人必须给予配合。
阶段义务
-/
def check_d020bc3e5b24_46 : Clause := .duty "物业服务企业对物业共用部位、共用设施设备进行维修、养护时" "相关业主和物业使用人" "给予配合"
theorem rule_d020bc3e5b24_46 (f : Key → Fact) :
    evaluate check_d020bc3e5b24_46 f = .opposed ↔ Opposed check_d020bc3e5b24_46 f :=
  opposed_iff _ _
example : probes check_d020bc3e5b24_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十一条（节选）　确定和调整普通住宅物业管理服务费政府指导价格时，有关部门应当听取群众意见。
阶段义务
-/
def check_d020bc3e5b24_61 : Clause := .duty "确定和调整普通住宅物业管理服务费政府指导价格时" "有关部门" "听取群众意见"
theorem rule_d020bc3e5b24_61 (f : Key → Fact) :
    evaluate check_d020bc3e5b24_61 f = .opposed ↔ Opposed check_d020bc3e5b24_61 f :=
  opposed_iff _ _
example : probes check_d020bc3e5b24_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十七条（节选）　有关部门受理投诉后，应当及时进行调查、核实并依法作出处理。
阶段义务
-/
def check_d020bc3e5b24_67 : Clause := .duty "有关部门受理投诉后" "" "及时进行调查、核实并依法作出处理"
theorem rule_d020bc3e5b24_67 (f : Key → Fact) :
    evaluate check_d020bc3e5b24_67 f = .opposed ↔ Opposed check_d020bc3e5b24_67 f :=
  opposed_iff _ _
example : probes check_d020bc3e5b24_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十四条（节选）　中止检验的情形消除后，检验机构应当继续检验。
阶段义务
-/
def check_d171608ee244_44 : Clause := .duty "中止检验的情形消除后" "检验机构" "继续检验"
theorem rule_d171608ee244_44 (f : Key → Fact) :
    evaluate check_d171608ee244_44 f = .opposed ↔ Opposed check_d171608ee244_44 f :=
  opposed_iff _ _
example : probes check_d171608ee244_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二十条（节选）　无法提供急救用血时，应当报请卫生行政部门调剂。
阶段义务
-/
def check_56e5d664e1ad_20 : Clause := .duty "无法提供急救用血时" "" "报请卫生行政部门调剂"
theorem rule_56e5d664e1ad_20 (f : Key → Fact) :
    evaluate check_56e5d664e1ad_20 f = .opposed ↔ Opposed check_56e5d664e1ad_20 f :=
  opposed_iff _ _
example : probes check_56e5d664e1ad_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二十九条（节选）　医疗机构实施输血治疗前，应当向用血者或者其家属说明输血用途和可能发生的输血反应以及经血液途径传播疾病的可能性。
阶段义务
-/
def check_56e5d664e1ad_29 : Clause := .duty "医疗机构实施输血治疗前" "" "向用血者或者其家属说明输血用途和可能发生的输血反应以及经血液途径传播疾病的可能性"
theorem rule_56e5d664e1ad_29 (f : Key → Fact) :
    evaluate check_56e5d664e1ad_29 f = .opposed ↔ Opposed check_56e5d664e1ad_29 f :=
  opposed_iff _ _
example : probes check_56e5d664e1ad_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第二十一条（节选）　在生态文明教育宣传周、全国生态日、世界环境日、世界地球日、世界森林日、世界水日、世界海洋日和全国节能宣传周等期间，各相关部门应当按照各自职责组织开展生态文明教育。
阶段义务
-/
def check_23eba352c589_21 : Clause := .duty "在生态文明教育宣传周、全国生态日、世界环境日、世界地球日、世界森林日、世界水日、世界海洋日和全国节能宣传周等期间" "各相关部门" "按照各自职责组织开展生态文明教育"
theorem rule_23eba352c589_21 (f : Key → Fact) :
    evaluate check_23eba352c589_21 f = .opposed ↔ Opposed check_23eba352c589_21 f :=
  opposed_iff _ _
example : probes check_23eba352c589_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十七条（节选）　畜禽养殖过程中，不得使用国家和本市禁用的饲料、饲料添加剂、兽药以及其他对动物和人体具有直接或者潜在危害的物质。
阶段禁止
-/
def check_51f6bbf57ecc_17 : Clause := .ban "畜禽养殖过程中" "" "使用国家和本市禁用的饲料、饲料添加剂、兽药以及其他对动物和人体具有直接或者潜在危害的物质"
theorem rule_51f6bbf57ecc_17 (f : Key → Fact) :
    evaluate check_51f6bbf57ecc_17 f = .opposed ↔ Opposed check_51f6bbf57ecc_17 f :=
  opposed_iff _ _
example : probes check_51f6bbf57ecc_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第二十九条（节选）　未经权利人许可，自然人、法人和非法人组织不得以商业目的使用权利人的知识产权。
批准或同意等前提
-/
def check_9845eba9a994_29 : Clause := .ban "未经权利人许可" "自然人、法人和非法人组织" "以商业目的使用权利人的知识产权"
theorem rule_9845eba9a994_29 (f : Key → Fact) :
    evaluate check_9845eba9a994_29 f = .opposed ↔ Opposed check_9845eba9a994_29 f :=
  opposed_iff _ _
example : probes check_9845eba9a994_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十七条（节选）　人员密集场所发生火灾等突发事件后，其经营单位或者管理单位应当立即组织、引导在场人员疏散。
阶段义务
-/
def check_17aebc376d83_57 : Clause := .duty "人员密集场所发生火灾等突发事件后" "其经营单位或者管理单位" "立即组织、引导在场人员疏散"
theorem rule_17aebc376d83_57 (f : Key → Fact) :
    evaluate check_17aebc376d83_57 f = .opposed ↔ Opposed check_17aebc376d83_57 f :=
  opposed_iff _ _
example : probes check_17aebc376d83_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第八条（节选）　区卫生健康主管部门（疾病预防控制机构）接到突发公共卫生事件信息报告后，应当在一小时内向区人民政府和市卫生健康主管部门（疾病预防控制机构）报告。
阶段义务
-/
def check_65f63c8970f6_8 : Clause := .duty "区卫生健康主管部门（疾病预防控制机构）接到突发公共卫生事件信息报告后" "" "在一小时内向区人民政府和市卫生健康主管部门（疾病预防控制机构）报告"
theorem rule_65f63c8970f6_8 (f : Key → Fact) :
    evaluate check_65f63c8970f6_8 f = .opposed ↔ Opposed check_65f63c8970f6_8 f :=
  opposed_iff _ _
example : probes check_65f63c8970f6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十二条（节选）　市和区人民政府及有关部门接到国务院卫生健康主管部门或者其他地区有关突发公共卫生事件的通报后，应当按照国家和本市有关规定采取相应的应急措施。
阶段义务
-/
def check_65f63c8970f6_22 : Clause := .duty "市和区人民政府及有关部门接到国务院卫生健康主管部门或者其他地区有关突发公共卫生事件的通报后" "" "按照国家和本市有关规定采取相应的应急措施"
theorem rule_65f63c8970f6_22 (f : Key → Fact) :
    evaluate check_65f63c8970f6_22 f = .opposed ↔ Opposed check_65f63c8970f6_22 f :=
  opposed_iff _ _
example : probes check_65f63c8970f6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十九条（节选）　规划资源、文化和旅游等部门在组织编制国土空间规划、文化旅游等专项规划时，应当体现红色资源保护与传承的需要。
阶段义务
-/
def check_73ae437a02ae_19 : Clause := .duty "规划资源、文化和旅游等部门在组织编制国土空间规划、文化旅游等专项规划时" "" "体现红色资源保护与传承的需要"
theorem rule_73ae437a02ae_19 (f : Key → Fact) :
    evaluate check_73ae437a02ae_19 f = .opposed ↔ Opposed check_73ae437a02ae_19 f :=
  opposed_iff _ _
example : probes check_73ae437a02ae_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十六条（节选）　统计检查员执行统计检查任务时，应当出示《统计检查员证》。
阶段义务
-/
def check_4f213ae6c14b_26 : Clause := .duty "统计检查员执行统计检查任务时" "" "出示《统计检查员证》"
theorem rule_4f213ae6c14b_26 (f : Key → Fact) :
    evaluate check_4f213ae6c14b_26 f = .opposed ↔ Opposed check_4f213ae6c14b_26 f :=
  opposed_iff _ _
example : probes check_4f213ae6c14b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十二条（节选）　城市管理主管部门、林业行政主管部门参加审查时，应当对设计方案是否符合绿化设计标准、规范进行审查。
阶段义务
-/
def check_99faa2112e8c_22 : Clause := .duty "城市管理主管部门、林业行政主管部门参加审查时" "" "对设计方案是否符合绿化设计标准、规范进行审查"
theorem rule_99faa2112e8c_22 (f : Key → Fact) :
    evaluate check_99faa2112e8c_22 f = .opposed ↔ Opposed check_99faa2112e8c_22 f :=
  opposed_iff _ _
example : probes check_99faa2112e8c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第四十四条（节选）　养护管理责任人对居住区内的树木实施修剪时，相关居民应当予以协助。
阶段义务
-/
def check_99faa2112e8c_44 : Clause := .duty "养护管理责任人对居住区内的树木实施修剪时" "相关居民" "予以协助"
theorem rule_99faa2112e8c_44 (f : Key → Fact) :
    evaluate check_99faa2112e8c_44 f = .opposed ↔ Opposed check_99faa2112e8c_44 f :=
  opposed_iff _ _
example : probes check_99faa2112e8c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十一条（节选）　建设单位在依法办理相应手续后，应当向网信部门备案。
阶段义务
-/
def check_b60a6dd5fd31_31 : Clause := .duty "建设单位在依法办理相应手续后" "" "向网信部门备案"
theorem rule_b60a6dd5fd31_31 (f : Key → Fact) :
    evaluate check_b60a6dd5fd31_31 f = .opposed ↔ Opposed check_b60a6dd5fd31_31 f :=
  opposed_iff _ _
example : probes check_b60a6dd5fd31_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十九条（节选）　肥料产品出厂前，应当进行质量检验。
阶段义务
-/
def check_f226822ee1b4_19 : Clause := .duty "肥料产品出厂前" "" "进行质量检验"
theorem rule_f226822ee1b4_19 (f : Key → Fact) :
    evaluate check_f226822ee1b4_19 f = .opposed ↔ Opposed check_f226822ee1b4_19 f :=
  opposed_iff _ _
example : probes check_f226822ee1b4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十五条（节选）　发现跑、冒、滴、漏水时，应当及时抢修。
阶段义务
-/
def check_4d01c3ceb63c_25 : Clause := .duty "发现跑、冒、滴、漏水时" "" "及时抢修"
theorem rule_4d01c3ceb63c_25 (f : Key → Fact) :
    evaluate check_4d01c3ceb63c_25 f = .opposed ↔ Opposed check_4d01c3ceb63c_25 f :=
  opposed_iff _ _
example : probes check_4d01c3ceb63c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第四十六条（节选）　中型、重型载货汽车以及危险货物运输车辆在本市范围内高速公路通行时，应当在最右侧机动车道行驶。
阶段义务
-/
def check_a97898b6f428_46 : Clause := .duty "中型、重型载货汽车以及危险货物运输车辆在本市范围内高速公路通行时" "" "在最右侧机动车道行驶"
theorem rule_a97898b6f428_46 (f : Key → Fact) :
    evaluate check_a97898b6f428_46 f = .opposed ↔ Opposed check_a97898b6f428_46 f :=
  opposed_iff _ _
example : probes check_a97898b6f428_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十五条（节选）　货运经营者在承接法律、行政法规规定限运、凭证运输的货物时，应当查验并确认有关手续齐全有效后方可运输。
阶段义务
-/
def check_b31ded5f9ff3_25 : Clause := .duty "货运经营者在承接法律、行政法规规定限运、凭证运输的货物时" "" "查验并确认有关手续齐全有效后方可运输"
theorem rule_b31ded5f9ff3_25 (f : Key → Fact) :
    evaluate check_b31ded5f9ff3_25 f = .opposed ↔ Opposed check_b31ded5f9ff3_25 f :=
  opposed_iff _ _
example : probes check_b31ded5f9ff3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十六条（节选）　在合法猎捕活动中，应当采取措施避免误猎、误捕、误伤野生动物或者破坏其生存环境。
阶段义务
-/
def check_898ca07b41fa_26 : Clause := .duty "在合法猎捕活动中" "" "采取措施避免误猎、误捕、误伤野生动物或者破坏其生存环境"
theorem rule_898ca07b41fa_26 (f : Key → Fact) :
    evaluate check_898ca07b41fa_26 f = .opposed ↔ Opposed check_898ca07b41fa_26 f :=
  opposed_iff _ _
example : probes check_898ca07b41fa_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十四条（节选）　长城点段辟为参观游览区前，蓟州区人民政府应当组织开展长城点段保存现状、开放可行性、可承载的利用类型以及强度等专项评估。
阶段义务
-/
def check_64f87b800f49_24 : Clause := .duty "长城点段辟为参观游览区前" "蓟州区人民政府" "组织开展长城点段保存现状、开放可行性、可承载的利用类型以及强度等专项评估"
theorem rule_64f87b800f49_24 (f : Key → Fact) :
    evaluate check_64f87b800f49_24 f = .opposed ↔ Opposed check_64f87b800f49_24 f :=
  opposed_iff _ _
example : probes check_64f87b800f49_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十六条（节选）　发生重大险情时，所在地的区防汛抗旱指挥机构应当立即组织抢险。
阶段义务
-/
def check_9a1738c56eb8_26 : Clause := .duty "发生重大险情时" "所在地的区防汛抗旱指挥机构" "立即组织抢险"
theorem rule_9a1738c56eb8_26 (f : Key → Fact) :
    evaluate check_9a1738c56eb8_26 f = .opposed ↔ Opposed check_9a1738c56eb8_26 f :=
  opposed_iff _ _
example : probes check_9a1738c56eb8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十七条（节选）　卫生健康主管部门和其他有关部门接到有关院前医疗急救服务的投诉和举报后，应当依法依职权调查处理。
阶段义务
-/
def check_846e66bfed8a_37 : Clause := .duty "卫生健康主管部门和其他有关部门接到有关院前医疗急救服务的投诉和举报后" "" "依法依职权调查处理"
theorem rule_846e66bfed8a_37 (f : Key → Fact) :
    evaluate check_846e66bfed8a_37 f = .opposed ↔ Opposed check_846e66bfed8a_37 f :=
  opposed_iff _ _
example : probes check_846e66bfed8a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第八条（节选）　市、区人大财经委员会在开展初步审查监督工作时，应当广泛听取本级人大代表和有关方面的意见。
阶段义务
-/
def check_83d7a4b95db2_8 : Clause := .duty "市、区人大财经委员会在开展初步审查监督工作时" "" "广泛听取本级人大代表和有关方面的意见"
theorem rule_83d7a4b95db2_8 (f : Key → Fact) :
    evaluate check_83d7a4b95db2_8 f = .opposed ↔ Opposed check_83d7a4b95db2_8 f :=
  opposed_iff _ _
example : probes check_83d7a4b95db2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十一条（节选）　市、区人民政府财政部门具体编制预算草案时，应当听取本级人大代表、专家学者以及社会各界关于重点支出、重大投资项目、重大财政政策等方面的意见建议。
阶段义务
-/
def check_83d7a4b95db2_11 : Clause := .duty "市、区人民政府财政部门具体编制预算草案时" "" "听取本级人大代表、专家学者以及社会各界关于重点支出、重大投资项目、重大财政政策等方面的意见建议"
theorem rule_83d7a4b95db2_11 (f : Key → Fact) :
    evaluate check_83d7a4b95db2_11 f = .opposed ↔ Opposed check_83d7a4b95db2_11 f :=
  opposed_iff _ _
example : probes check_83d7a4b95db2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三十三条（节选）　对校园欺凌作出处置后，学校应当持续对相关学生进行观察。
阶段义务
-/
def check_7c815777aa26_33 : Clause := .duty "对校园欺凌作出处置后" "学校" "持续对相关学生进行观察"
theorem rule_7c815777aa26_33 (f : Key → Fact) :
    evaluate check_7c815777aa26_33 f = .opposed ↔ Opposed check_7c815777aa26_33 f :=
  opposed_iff _ _
example : probes check_7c815777aa26_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
