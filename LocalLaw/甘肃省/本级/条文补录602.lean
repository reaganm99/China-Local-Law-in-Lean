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

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第十八条（节选）　当原水水质发生变化、更换设备或者滤芯、停产后重新恢复生产时，应当进行水质全分析检验；
分句条件义务
-/
def check_793aa82f8cb6_18 : Branch := ⟨.d, "当原水水质发生变化、更换设备或者滤芯、停产后重新恢复生产时", "", "进行水质全分析检验", ""⟩
theorem rule_793aa82f8cb6_18 (e) :
    evaluate check_793aa82f8cb6_18 e = .opposed ↔ Violated check_793aa82f8cb6_18 e :=
  conflict_iff _ _
example : tests check_793aa82f8cb6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十二条（节选）　新建的500千伏以下架空电力线路需要跨越居民住宅或者危及电力线路安全的建筑物、构筑物的，电力设施建设单位应当按照国家相关技术规范采取安全措施，确保跨越距离符合安全标准。
分句条件义务
-/
def check_24a561237054_22 : Branch := ⟨.d, "新建的500千伏以下架空电力线路需要跨越居民住宅或者危及电力线路安全的建筑物、构筑物的", "电力设施建设单位", "按照国家相关技术规范采取安全措施，确保跨越距离符合安全标准", ""⟩
theorem rule_24a561237054_22 (e) :
    evaluate check_24a561237054_22 e = .opposed ↔ Violated check_24a561237054_22 e :=
  conflict_iff _ _
example : tests check_24a561237054_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十五条（节选）　新建电网建设项目取得建设项目用地预审与选址意见书后，自然资源部门应当根据建设项目用地预审与选址意见书和电网设施保护范围的要求，依法对需要确定的电网设施保护区进行公告。
分句条件义务
-/
def check_24a561237054_25 : Branch := ⟨.d, "新建电网建设项目取得建设项目用地预审与选址意见书后", "自然资源部门", "根据建设项目用地预审与选址意见书和电网设施保护范围的要求，依法对需要确定的电网设施保护区进行公告", ""⟩
theorem rule_24a561237054_25 (e) :
    evaluate check_24a561237054_25 e = .opposed ↔ Violated check_24a561237054_25 e :=
  conflict_iff _ _
example : tests check_24a561237054_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第四十七条（节选）　电力行政执法人员应当依法履行职责，不得泄露检查中获知的商业秘密。
义务与禁止
-/
def check_24a561237054_47 : Branch := ⟨.db, "", "电力行政执法人员", "依法履行职责", "泄露检查中获知的商业秘密"⟩
theorem rule_24a561237054_47 (e) :
    evaluate check_24a561237054_47 e = .opposed ↔ Violated check_24a561237054_47 e :=
  conflict_iff _ _
example : tests check_24a561237054_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十条（节选）　调解不成的，应当告知当事人就该争议依法向人民法院提起民事诉讼或者向仲裁机构申请仲裁。
分句条件义务
-/
def check_0a64da2d4846_30 : Branch := ⟨.d, "调解不成的", "", "告知当事人就该争议依法向人民法院提起民事诉讼或者向仲裁机构申请仲裁", ""⟩
theorem rule_0a64da2d4846_30 (e) :
    evaluate check_0a64da2d4846_30 e = .opposed ↔ Violated check_0a64da2d4846_30 e :=
  conflict_iff _ _
example : tests check_0a64da2d4846_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十一条（节选）　调解不成的，行政机关应当及时作出裁决。
分句条件义务
-/
def check_0a64da2d4846_31 : Branch := ⟨.d, "调解不成的", "行政机关", "及时作出裁决", ""⟩
theorem rule_0a64da2d4846_31 (e) :
    evaluate check_0a64da2d4846_31 e = .opposed ↔ Violated check_0a64da2d4846_31 e :=
  conflict_iff _ _
example : tests check_0a64da2d4846_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十三条（节选）　国家机关、群团组织、社会团体、企业事业单位和其他组织以及网格员、调解员等发现矛盾纠纷可能激化的，应当采取有针对性的预防措施；
分句条件义务
-/
def check_0a64da2d4846_43 : Branch := ⟨.d, "国家机关、群团组织、社会团体、企业事业单位和其他组织以及网格员、调解员等发现矛盾纠纷可能激化的", "", "采取有针对性的预防措施", ""⟩
theorem rule_0a64da2d4846_43 (e) :
    evaluate check_0a64da2d4846_43 e = .opposed ↔ Violated check_0a64da2d4846_43 e :=
  conflict_iff _ _
example : tests check_0a64da2d4846_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五十一条（节选）　信用服务机构不得通过虚假宣传、承诺评价等级等方式承揽业务，不得对信用主体进行恶意评级评价。
两项禁止
-/
def check_8569de9331d4_51 : Branch := ⟨.bb, "", "信用服务机构", "通过虚假宣传、承诺评价等级等方式承揽业务", "对信用主体进行恶意评级评价"⟩
theorem rule_8569de9331d4_51 (e) :
    evaluate check_8569de9331d4_51 e = .opposed ↔ Violated check_8569de9331d4_51 e :=
  conflict_iff _ _
example : tests check_8569de9331d4_51 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十三条（节选）　对发生变化的，县级人民政府民政部门应当及时决定增发、减发或者停发最低生活保障金；
分句条件义务
-/
def check_341d47226214_13 : Branch := ⟨.d, "对发生变化的", "县级人民政府民政部门", "及时决定增发、减发或者停发最低生活保障金", ""⟩
theorem rule_341d47226214_13 (e) :
    evaluate check_341d47226214_13 e = .opposed ↔ Violated check_341d47226214_13 e :=
  conflict_iff _ _
example : tests check_341d47226214_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十四条（节选）　房屋、场地的出租人、管理人、物业服务企业发现房屋、场地内有涉毒违法犯罪活动或者可疑情况的，应当立即报告公安机关，并配合调查取证。
条件下的两项义务
-/
def check_1856cfe5cbc9_24 : Branch := ⟨.dd, "房屋、场地的出租人、管理人、物业服务企业发现房屋、场地内有涉毒违法犯罪活动或者可疑情况的", "", "立即报告公安机关", "配合调查取证"⟩
theorem rule_1856cfe5cbc9_24 (e) :
    evaluate check_1856cfe5cbc9_24 e = .opposed ↔ Violated check_1856cfe5cbc9_24 e :=
  conflict_iff _ _
example : tests check_1856cfe5cbc9_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第三十四条（节选）　社区戒毒、社区康复人员离开社区戒毒、社区康复执行地所在县（市、区）三日以上的，应当书面报告社区戒毒康复工作领导小组，并定期到外出地公安机关进行吸毒检测。
条件下的两项义务
-/
def check_1856cfe5cbc9_34 : Branch := ⟨.dd, "社区戒毒、社区康复人员离开社区戒毒、社区康复执行地所在县（市、区）三日以上的", "", "书面报告社区戒毒康复工作领导小组", "定期到外出地公安机关进行吸毒检测"⟩
theorem rule_1856cfe5cbc9_34 (e) :
    evaluate check_1856cfe5cbc9_34 e = .opposed ↔ Violated check_1856cfe5cbc9_34 e :=
  conflict_iff _ _
example : tests check_1856cfe5cbc9_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十二条（节选）　强制隔离戒毒所和戒毒康复场所发现戒毒、康复人员患病或者自杀、自伤、自残的，应当及时进行医疗救治，并通知其家属；
条件下的两项义务
-/
def check_1856cfe5cbc9_42 : Branch := ⟨.dd, "强制隔离戒毒所和戒毒康复场所发现戒毒、康复人员患病或者自杀、自伤、自残的", "", "及时进行医疗救治", "通知其家属"⟩
theorem rule_1856cfe5cbc9_42 (e) :
    evaluate check_1856cfe5cbc9_42 e = .opposed ↔ Violated check_1856cfe5cbc9_42 e :=
  conflict_iff _ _
example : tests check_1856cfe5cbc9_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第二十一条（节选）　严重精神障碍患者出院后，监护人应当协助其接受定期门诊治疗和社区随访。
分句条件义务
-/
def check_306315bf40c7_21 : Branch := ⟨.d, "严重精神障碍患者出院后", "监护人", "协助其接受定期门诊治疗和社区随访", ""⟩
theorem rule_306315bf40c7_21 (e) :
    evaluate check_306315bf40c7_21 e = .opposed ↔ Violated check_306315bf40c7_21 e :=
  conflict_iff _ _
example : tests check_306315bf40c7_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十九条（节选）　捐赠人与红十字会约定捐赠财产的用途和受益人时，不得指定捐赠人的利害关系人作为受益人；
分句条件禁止
-/
def check_1fd4b000f950_29 : Branch := ⟨.b, "捐赠人与红十字会约定捐赠财产的用途和受益人时", "", "指定捐赠人的利害关系人作为受益人", ""⟩
theorem rule_1fd4b000f950_29 (e) :
    evaluate check_1fd4b000f950_29 e = .opposed ↔ Violated check_1fd4b000f950_29 e :=
  conflict_iff _ _
example : tests check_1fd4b000f950_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十四条（节选）　统计调查项目经批准的，审批机关应当及时公布统计调查项目及其统计调查制度的主要内容；
分句条件义务
-/
def check_2072d20e77dd_14 : Branch := ⟨.d, "统计调查项目经批准的", "审批机关", "及时公布统计调查项目及其统计调查制度的主要内容", ""⟩
theorem rule_2072d20e77dd_14 (e) :
    evaluate check_2072d20e77dd_14 e = .opposed ↔ Violated check_2072d20e77dd_14 e :=
  conflict_iff _ _
example : tests check_2072d20e77dd_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第四十五条（节选）　县级以上人民政府在制定国土空间规划时，应当根据人口老龄化发展趋势、老年人口分布和老年人特点，统筹安排适合老年人的生活服务设施、医疗卫生设施和文化体育设施等公共基础设施建设。
分句条件义务
-/
def check_7f384622ee36_45 : Branch := ⟨.d, "县级以上人民政府在制定国土空间规划时", "", "根据人口老龄化发展趋势、老年人口分布和老年人特点，统筹安排适合老年人的生活服务设施、医疗卫生设施和文化体育设施等公共基础设施建设", ""⟩
theorem rule_7f384622ee36_45 (e) :
    evaluate check_7f384622ee36_45 e = .opposed ↔ Violated check_7f384622ee36_45 e :=
  conflict_iff _ _
example : tests check_7f384622ee36_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第九条（节选）　职业学校和职业培训机构面向社会招生时，应当发布招生简章，并保证招生简章内容的真实、合法。
条件下的两项义务
-/
def check_19d7ba6ff740_9 : Branch := ⟨.dd, "职业学校和职业培训机构面向社会招生时", "", "发布招生简章", "保证招生简章内容的真实、合法"⟩
theorem rule_19d7ba6ff740_9 (e) :
    evaluate check_19d7ba6ff740_9 e = .opposed ↔ Violated check_19d7ba6ff740_9 e :=
  conflict_iff _ _
example : tests check_19d7ba6ff740_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十九条（节选）　已造成损害的，应当限期治理。
分句条件义务
-/
def check_a20a495ffee9_19 : Branch := ⟨.d, "已造成损害的", "", "限期治理", ""⟩
theorem rule_a20a495ffee9_19 (e) :
    evaluate check_a20a495ffee9_19 e = .opposed ↔ Violated check_a20a495ffee9_19 e :=
  conflict_iff _ _
example : tests check_a20a495ffee9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十四条（节选）　超过强制性用水定额的，应当限期实施节水技术改造。
分句条件义务
-/
def check_6a8723e49c97_14 : Branch := ⟨.d, "超过强制性用水定额的", "", "限期实施节水技术改造", ""⟩
theorem rule_6a8723e49c97_14 (e) :
    evaluate check_6a8723e49c97_14 e = .opposed ↔ Violated check_6a8723e49c97_14 e :=
  conflict_iff _ _
example : tests check_6a8723e49c97_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二十条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施，不得干扰用水计量。
两项禁止
-/
def check_6a8723e49c97_20 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", "干扰用水计量"⟩
theorem rule_6a8723e49c97_20 (e) :
    evaluate check_6a8723e49c97_20 e = .opposed ↔ Violated check_6a8723e49c97_20 e :=
  conflict_iff _ _
example : tests check_6a8723e49c97_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二十九条（节选）　用水单位应当保证节水设施设备的正常运行，不得擅自停止使用。
义务与禁止
-/
def check_6a8723e49c97_29 : Branch := ⟨.db, "", "用水单位", "保证节水设施设备的正常运行", "擅自停止使用"⟩
theorem rule_6a8723e49c97_29 (e) :
    evaluate check_6a8723e49c97_29 e = .opposed ↔ Violated check_6a8723e49c97_29 e :=
  conflict_iff _ _
example : tests check_6a8723e49c97_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第四十八条（节选）　被检查单位和人员应当如实提供相关资料、说明有关情况，不得拒绝、阻挠、妨碍监督检查人员依法执行公务。
义务与禁止
-/
def check_6a8723e49c97_48 : Branch := ⟨.db, "", "被检查单位和人员", "如实提供相关资料、说明有关情况", "拒绝、阻挠、妨碍监督检查人员依法执行公务"⟩
theorem rule_6a8723e49c97_48 (e) :
    evaluate check_6a8723e49c97_48 e = .opposed ↔ Violated check_6a8723e49c97_48 e :=
  conflict_iff _ _
example : tests check_6a8723e49c97_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第六条（节选）　县级以上人民政府编制国民经济和社会发展规划时，应当按照上一级人民政府下达的五年能耗下降目标和上年度节约能源目标任务完成情况，确定本级人民政府节能目标任务。
分句条件义务
-/
def check_458f84237c09_6 : Branch := ⟨.d, "县级以上人民政府编制国民经济和社会发展规划时", "", "按照上一级人民政府下达的五年能耗下降目标和上年度节约能源目标任务完成情况，确定本级人民政府节能目标任务", ""⟩
theorem rule_458f84237c09_6 (e) :
    evaluate check_458f84237c09_6 e = .opposed ↔ Violated check_458f84237c09_6 e :=
  conflict_iff _ _
example : tests check_458f84237c09_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十五条（节选）　已造成沙化、盐碱化、荒漠化的，应当限期治理。
分句条件义务
-/
def check_5b8b8f54d7cc_25 : Branch := ⟨.d, "已造成沙化、盐碱化、荒漠化的", "", "限期治理", ""⟩
theorem rule_5b8b8f54d7cc_25 (e) :
    evaluate check_5b8b8f54d7cc_25 e = .opposed ↔ Violated check_5b8b8f54d7cc_25 e :=
  conflict_iff _ _
example : tests check_5b8b8f54d7cc_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第二十三条（节选）　行政执法机关和行政执法人员对行政执法监督处理决定不服的，应当在收到处理决定之日起十五个工作日内向作出处理决定的政府法制工作机构申请复查；
分句条件义务
-/
def check_36cd3de60d74_23 : Branch := ⟨.d, "行政执法机关和行政执法人员对行政执法监督处理决定不服的", "", "在收到处理决定之日起十五个工作日内向作出处理决定的政府法制工作机构申请复查", ""⟩
theorem rule_36cd3de60d74_23 (e) :
    evaluate check_36cd3de60d74_23 e = .opposed ↔ Violated check_36cd3de60d74_23 e :=
  conflict_iff _ _
example : tests check_36cd3de60d74_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十七条（节选）　发现监测结果异常的，应当及时向所在地生态环境主管部门报告。
分句条件义务
-/
def check_45366ff3a45e_17 : Branch := ⟨.d, "发现监测结果异常的", "", "及时向所在地生态环境主管部门报告", ""⟩
theorem rule_45366ff3a45e_17 (e) :
    evaluate check_45366ff3a45e_17 e = .opposed ↔ Violated check_45366ff3a45e_17 e :=
  conflict_iff _ _
example : tests check_45366ff3a45e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十五条（节选）　确需拆除或者闲置的，应当经原审批部门批准。
分句条件义务
-/
def check_45366ff3a45e_25 : Branch := ⟨.d, "确需拆除或者闲置的", "", "经原审批部门批准", ""⟩
theorem rule_45366ff3a45e_25 (e) :
    evaluate check_45366ff3a45e_25 e = .opposed ↔ Violated check_45366ff3a45e_25 e :=
  conflict_iff _ _
example : tests check_45366ff3a45e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十一条（节选）　机动车安全技术检验机构应当按照规定和国家标准实施安全技术检验，不得为机动车出具虚假检验报告。
义务与禁止
-/
def check_00d78b626194_21 : Branch := ⟨.db, "", "机动车安全技术检验机构", "按照规定和国家标准实施安全技术检验", "为机动车出具虚假检验报告"⟩
theorem rule_00d78b626194_21 (e) :
    evaluate check_00d78b626194_21 e = .opposed ↔ Violated check_00d78b626194_21 e :=
  conflict_iff _ _
example : tests check_00d78b626194_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十八条（节选）　停车泊位不足的，应当及时改建或者扩建。
分句条件义务
-/
def check_00d78b626194_48 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_00d78b626194_48 (e) :
    evaluate check_00d78b626194_48 e = .opposed ↔ Violated check_00d78b626194_48 e :=
  conflict_iff _ _
example : tests check_00d78b626194_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十二条（节选）　因工程建设需要中断高速公路交通的，应当征得省公安机关交通管理部门同意；
分句条件义务
-/
def check_00d78b626194_52 : Branch := ⟨.d, "因工程建设需要中断高速公路交通的", "", "征得省公安机关交通管理部门同意", ""⟩
theorem rule_00d78b626194_52 (e) :
    evaluate check_00d78b626194_52 e = .opposed ↔ Violated check_00d78b626194_52 e :=
  conflict_iff _ _
example : tests check_00d78b626194_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十五条（节选）　遇有交通警察现场指挥时，应当按照交通警察的指挥通行；
分句条件义务
-/
def check_00d78b626194_55 : Branch := ⟨.d, "遇有交通警察现场指挥时", "", "按照交通警察的指挥通行", ""⟩
theorem rule_00d78b626194_55 (e) :
    evaluate check_00d78b626194_55 e = .opposed ↔ Violated check_00d78b626194_55 e :=
  conflict_iff _ _
example : tests check_00d78b626194_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十一条（节选）　通过没有交通信号灯、交通标志、交通标线或者交通警察指挥的交叉路口时，应当减速慢行，并让行人和优先通行的车辆先行。
条件下的两项义务
-/
def check_00d78b626194_61 : Branch := ⟨.dd, "通过没有交通信号灯、交通标志、交通标线或者交通警察指挥的交叉路口时", "", "减速慢行", "让行人和优先通行的车辆先行"⟩
theorem rule_00d78b626194_61 (e) :
    evaluate check_00d78b626194_61 e = .opposed ↔ Violated check_00d78b626194_61 e :=
  conflict_iff _ _
example : tests check_00d78b626194_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十六条（节选）　有关单位和个人应当如实提供，不得伪造、隐匿、毁灭。
义务与禁止
-/
def check_00d78b626194_96 : Branch := ⟨.db, "", "有关单位和个人", "如实提供", "伪造、隐匿、毁灭"⟩
theorem rule_00d78b626194_96 (e) :
    evaluate check_00d78b626194_96 e = .opposed ↔ Violated check_00d78b626194_96 e :=
  conflict_iff _ _
example : tests check_00d78b626194_96 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第十二条（节选）　道路运输车辆运输旅客的，不得超过核定的人数，不得违反规定载货；
条件下的两项禁止
-/
def check_1e792596ecdc_12 : Branch := ⟨.bb, "道路运输车辆运输旅客的", "", "超过核定的人数", "违反规定载货"⟩
theorem rule_1e792596ecdc_12 (e) :
    evaluate check_1e792596ecdc_12 e = .opposed ↔ Violated check_1e792596ecdc_12 e :=
  conflict_iff _ _
example : tests check_1e792596ecdc_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第二十一条（节选）　班车客运经营者应当按照批准的线路、时间、停靠站点、营运方式和班次从事经营活动，不得擅自暂停、终止客运经营服务或者转让客运班线经营权。
义务与禁止
-/
def check_1e792596ecdc_21 : Branch := ⟨.db, "", "班车客运经营者", "按照批准的线路、时间、停靠站点、营运方式和班次从事经营活动", "擅自暂停、终止客运经营服务或者转让客运班线经营权"⟩
theorem rule_1e792596ecdc_21 (e) :
    evaluate check_1e792596ecdc_21 e = .opposed ↔ Violated check_1e792596ecdc_21 e :=
  conflict_iff _ _
example : tests check_1e792596ecdc_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十六条（节选）　从事网络预约出租汽车经营的，应当向市（州）或者县（市、区）人民政府交通运输主管部门提出申请，取得相应的《网络预约出租汽车经营许可证》。
分句条件义务
-/
def check_1e792596ecdc_36 : Branch := ⟨.d, "从事网络预约出租汽车经营的", "", "向市（州）或者县（市、区）人民政府交通运输主管部门提出申请，取得相应的《网络预约出租汽车经营许可证》", ""⟩
theorem rule_1e792596ecdc_36 (e) :
    evaluate check_1e792596ecdc_36 e = .opposed ↔ Violated check_1e792596ecdc_36 e :=
  conflict_iff _ _
example : tests check_1e792596ecdc_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第四十七条（节选）　道路货物运输站（场）经营者不得超限、超载配货，不得为无道路运输经营许可证或者证照不全者提供服务；
两项禁止
-/
def check_1e792596ecdc_47 : Branch := ⟨.bb, "", "道路货物运输站（场）经营者", "超限、超载配货", "为无道路运输经营许可证或者证照不全者提供服务"⟩
theorem rule_1e792596ecdc_47 (e) :
    evaluate check_1e792596ecdc_47 e = .opposed ↔ Violated check_1e792596ecdc_47 e :=
  conflict_iff _ _
example : tests check_1e792596ecdc_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十五条（节选）　发生交通事故时，公安机关应当迅速通知相关企业，并协助保护邮件安全。
条件下的两项义务
-/
def check_8bdce6e75612_15 : Branch := ⟨.dd, "发生交通事故时", "公安机关", "迅速通知相关企业", "协助保护邮件安全"⟩
theorem rule_8bdce6e75612_15 (e) :
    evaluate check_8bdce6e75612_15 e = .opposed ↔ Violated check_8bdce6e75612_15 e :=
  conflict_iff _ _
example : tests check_8bdce6e75612_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第三十条（节选）　用户交寄信件时，应当使用符合国家标准的信封，并正确填写收件人的姓名、地址和邮政编码。
条件下的两项义务
-/
def check_8bdce6e75612_30 : Branch := ⟨.dd, "用户交寄信件时", "", "使用符合国家标准的信封", "正确填写收件人的姓名、地址和邮政编码"⟩
theorem rule_8bdce6e75612_30 (e) :
    evaluate check_8bdce6e75612_30 e = .opposed ↔ Violated check_8bdce6e75612_30 e :=
  conflict_iff _ _
example : tests check_8bdce6e75612_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十四条（节选）　寄件人拒绝出示有效证件或者拒绝验视的，邮政企业、快递企业不得收寄。
分句条件禁止
-/
def check_8bdce6e75612_44 : Branch := ⟨.b, "寄件人拒绝出示有效证件或者拒绝验视的", "邮政企业、快递企业", "收寄", ""⟩
theorem rule_8bdce6e75612_44 (e) :
    evaluate check_8bdce6e75612_44 e = .opposed ↔ Violated check_8bdce6e75612_44 e :=
  conflict_iff _ _
example : tests check_8bdce6e75612_44 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十七条（节选）　无法绕过的，应当采取挖掘地下通道的方式通过长城；
分句条件义务
-/
def check_3652e865cf0c_17 : Branch := ⟨.d, "无法绕过的", "", "采取挖掘地下通道的方式通过长城", ""⟩
theorem rule_3652e865cf0c_17 (e) :
    evaluate check_3652e865cf0c_17 e = .opposed ↔ Violated check_3652e865cf0c_17 e :=
  conflict_iff _ _
example : tests check_3652e865cf0c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第二十二条（节选）　长城段落已经损毁的，应当实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_3652e865cf0c_22 : Branch := ⟨.db, "长城段落已经损毁的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_3652e865cf0c_22 (e) :
    evaluate check_3652e865cf0c_22 e = .opposed ↔ Violated check_3652e865cf0c_22 e :=
  conflict_iff _ _
example : tests check_3652e865cf0c_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第二十七条（节选）　任何单位或者个人发现长城遭受损坏向保护机构或者直接责任单位、所在地县（市、区）或者嘉峪关市人民政府文物主管部门报告的，接到报告的保护机构、直接责任单位或者文物主管部门应当立即采取控制措施，并向县级人民政府和上一级人民政府文物主管部门报告。
条件下的两项义务
-/
def check_3652e865cf0c_27 : Branch := ⟨.dd, "任何单位或者个人发现长城遭受损坏向保护机构或者直接责任单位、所在地县（市、区）或者嘉峪关市人民政府文物主管部门报告的", "接到报告的保护机构、直接责任单位或者文物主管部门", "立即采取控制措施", "向县级人民政府和上一级人民政府文物主管部门报告"⟩
theorem rule_3652e865cf0c_27 (e) :
    evaluate check_3652e865cf0c_27 e = .opposed ↔ Violated check_3652e865cf0c_27 e :=
  conflict_iff _ _
example : tests check_3652e865cf0c_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二十七条（节选）　震情会商形成地震预报意见的，应当进行评审，并将地震预报意见、评审结果和对策建议报省人民政府和国务院地震工作主管部门。
条件下的两项义务
-/
def check_6f8d478bc6cb_27 : Branch := ⟨.dd, "震情会商形成地震预报意见的", "", "进行评审", "将地震预报意见、评审结果和对策建议报省人民政府和国务院地震工作主管部门"⟩
theorem rule_6f8d478bc6cb_27 (e) :
    evaluate check_6f8d478bc6cb_27 e = .opposed ↔ Violated check_6f8d478bc6cb_27 e :=
  conflict_iff _ _
example : tests check_6f8d478bc6cb_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门在办理地震灾后恢复重建项目的规划、用地、建设施工等行政审批事项时，应当按照方便群众、简化手续、提高效率的原则，依法及时予以办理。
分句条件义务
-/
def check_6f8d478bc6cb_56 : Branch := ⟨.d, "县级以上人民政府及其有关部门在办理地震灾后恢复重建项目的规划、用地、建设施工等行政审批事项时", "", "按照方便群众、简化手续、提高效率的原则，依法及时予以办理", ""⟩
theorem rule_6f8d478bc6cb_56 (e) :
    evaluate check_6f8d478bc6cb_56 e = .opposed ↔ Violated check_6f8d478bc6cb_56 e :=
  conflict_iff _ _
example : tests check_6f8d478bc6cb_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第二十五条（节选）　推荐时，应当征得被推荐人的书面同意。
分句条件义务
-/
def check_3ff8b573fae6_25 : Branch := ⟨.d, "推荐时", "", "征得被推荐人的书面同意", ""⟩
theorem rule_3ff8b573fae6_25 (e) :
    evaluate check_3ff8b573fae6_25 e = .opposed ↔ Violated check_3ff8b573fae6_25 e :=
  conflict_iff _ _
example : tests check_3ff8b573fae6_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十五条（节选）　涉及重大公共利益或者与他人有重大利害关系的，应当进行听证。
分句条件义务
-/
def check_32153ea0e1b6_15 : Branch := ⟨.d, "涉及重大公共利益或者与他人有重大利害关系的", "", "进行听证", ""⟩
theorem rule_32153ea0e1b6_15 (e) :
    evaluate check_32153ea0e1b6_15 e = .opposed ↔ Violated check_32153ea0e1b6_15 e :=
  conflict_iff _ _
example : tests check_32153ea0e1b6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十七条（节选）　已经建设的，应当逐步拆除或者迁出。
分句条件义务
-/
def check_32153ea0e1b6_17 : Branch := ⟨.d, "已经建设的", "", "逐步拆除或者迁出", ""⟩
theorem rule_32153ea0e1b6_17 (e) :
    evaluate check_32153ea0e1b6_17 e = .opposed ↔ Violated check_32153ea0e1b6_17 e :=
  conflict_iff _ _
example : tests check_32153ea0e1b6_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十二条（节选）　确需采集的，应当经风景名胜区管理机构同意，并按照国家有关法律法规的规定办理审批手续；
条件下的两项义务
-/
def check_32153ea0e1b6_22 : Branch := ⟨.dd, "确需采集的", "", "经风景名胜区管理机构同意", "按照国家有关法律法规的规定办理审批手续"⟩
theorem rule_32153ea0e1b6_22 (e) :
    evaluate check_32153ea0e1b6_22 e = .opposed ↔ Violated check_32153ea0e1b6_22 e :=
  conflict_iff _ _
example : tests check_32153ea0e1b6_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十条（节选）　销售无包装的直接入口食品时，应当使用无毒、清洁的容器、售货工具和设备；
分句条件义务
-/
def check_7331dedaea1a_10 : Branch := ⟨.d, "销售无包装的直接入口食品时", "", "使用无毒、清洁的容器、售货工具和设备", ""⟩
theorem rule_7331dedaea1a_10 (e) :
    evaluate check_7331dedaea1a_10 e = .opposed ↔ Violated check_7331dedaea1a_10 e :=
  conflict_iff _ _
example : tests check_7331dedaea1a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二十三条（节选）　无专用餐饮具清洗消毒设施的，应当使用符合规定的一次性消毒餐饮具或者采用集中式消毒餐饮具；
分句条件义务
-/
def check_7331dedaea1a_23 : Branch := ⟨.d, "无专用餐饮具清洗消毒设施的", "", "使用符合规定的一次性消毒餐饮具或者采用集中式消毒餐饮具", ""⟩
theorem rule_7331dedaea1a_23 (e) :
    evaluate check_7331dedaea1a_23 e = .opposed ↔ Violated check_7331dedaea1a_23 e :=
  conflict_iff _ _
example : tests check_7331dedaea1a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第三十二条（节选）　食品小作坊、小经营店和小摊点发现采购的食品、食品添加剂或者食品相关产品存在安全隐患的，应当立即停止使用、销售，并向经营所在地市场监督管理部门报告。
条件下的两项义务
-/
def check_7331dedaea1a_32 : Branch := ⟨.dd, "食品小作坊、小经营店和小摊点发现采购的食品、食品添加剂或者食品相关产品存在安全隐患的", "", "立即停止使用、销售", "向经营所在地市场监督管理部门报告"⟩
theorem rule_7331dedaea1a_32 (e) :
    evaluate check_7331dedaea1a_32 e = .opposed ↔ Violated check_7331dedaea1a_32 e :=
  conflict_iff _ _
example : tests check_7331dedaea1a_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_d24f97614274_10 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_d24f97614274_10 (e) :
    evaluate check_d24f97614274_10 e = .opposed ↔ Violated check_d24f97614274_10 e :=
  conflict_iff _ _
example : tests check_d24f97614274_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十三条（节选）　未经管委会审核的，有关部门不得作出批准决定。
分句条件禁止
-/
def check_d24f97614274_13 : Branch := ⟨.b, "未经管委会审核的", "有关部门", "作出批准决定", ""⟩
theorem rule_d24f97614274_13 (e) :
    evaluate check_d24f97614274_13 e = .opposed ↔ Violated check_d24f97614274_13 e :=
  conflict_iff _ _
example : tests check_d24f97614274_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第三十八条（节选）　超过强制性用水定额的，应当限期实施节水技术改造。
分句条件义务
-/
def check_480693c61ae8_38 : Branch := ⟨.d, "超过强制性用水定额的", "", "限期实施节水技术改造", ""⟩
theorem rule_480693c61ae8_38 (e) :
    evaluate check_480693c61ae8_38 e = .opposed ↔ Violated check_480693c61ae8_38 e :=
  conflict_iff _ _
example : tests check_480693c61ae8_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十五条（节选）　造成损害的，必须采取补救措施。
分句条件义务
-/
def check_1e1f4e18ed9e_15 : Branch := ⟨.d, "造成损害的", "", "采取补救措施", ""⟩
theorem rule_1e1f4e18ed9e_15 (e) :
    evaluate check_1e1f4e18ed9e_15 e = .opposed ↔ Violated check_1e1f4e18ed9e_15 e :=
  conflict_iff _ _
example : tests check_1e1f4e18ed9e_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
