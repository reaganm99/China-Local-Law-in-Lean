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

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第二十三条（节选）　单位名称、地址、法定代表人等信息发生变更的，单位应当持有效证明材料自变更之日起30日内到管理中心办理变更登记；
分句条件义务
-/
def check_1d3b17c1168b_23 : Branch := ⟨.d, "单位名称、地址、法定代表人等信息发生变更的", "单位", "持有效证明材料自变更之日起30日内到管理中心办理变更登记", ""⟩
theorem rule_1d3b17c1168b_23 (e) :
    evaluate check_1d3b17c1168b_23 e = .opposed ↔ Violated check_1d3b17c1168b_23 e :=
  conflict_iff _ _
example : tests check_1d3b17c1168b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四十一条（节选）　财务报告经市审计部门审计后，应当在新闻媒体上公布，接受社会监督。
分句条件义务
-/
def check_1d3b17c1168b_41 : Branch := ⟨.d, "财务报告经市审计部门审计后", "", "在新闻媒体上公布，接受社会监督", ""⟩
theorem rule_1d3b17c1168b_41 (e) :
    evaluate check_1d3b17c1168b_41 e = .opposed ↔ Violated check_1d3b17c1168b_41 e :=
  conflict_iff _ _
example : tests check_1d3b17c1168b_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四十五条（节选）　被检查单位应当按管理中心要求如实提供与缴存住房公积金有关的用人情况、工资表、财务报表等资料，不得谎报瞒报。
义务与禁止
-/
def check_1d3b17c1168b_45 : Branch := ⟨.db, "", "被检查单位", "按管理中心要求如实提供与缴存住房公积金有关的用人情况、工资表、财务报表等资料", "谎报瞒报"⟩
theorem rule_1d3b17c1168b_45 (e) :
    evaluate check_1d3b17c1168b_45 e = .opposed ↔ Violated check_1d3b17c1168b_45 e :=
  conflict_iff _ _
example : tests check_1d3b17c1168b_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二十一条（节选）　供水、供电等单位为村民住宅建设施工现场办理水、电等供应或者接入手续时，应当要求建设住宅的村民出示乡镇人民政府批准建设住宅的文件；
分句条件义务
-/
def check_3b7e8ad42dc8_21 : Branch := ⟨.d, "供水、供电等单位为村民住宅建设施工现场办理水、电等供应或者接入手续时", "", "要求建设住宅的村民出示乡镇人民政府批准建设住宅的文件", ""⟩
theorem rule_3b7e8ad42dc8_21 (e) :
    evaluate check_3b7e8ad42dc8_21 e = .opposed ↔ Violated check_3b7e8ad42dc8_21 e :=
  conflict_iff _ _
example : tests check_3b7e8ad42dc8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第三十七条（节选）　村民委员会、村民小组发现村民违法建设住宅的，应当立即劝阻；
分句条件义务
-/
def check_3b7e8ad42dc8_37 : Branch := ⟨.d, "村民委员会、村民小组发现村民违法建设住宅的", "", "立即劝阻", ""⟩
theorem rule_3b7e8ad42dc8_37 (e) :
    evaluate check_3b7e8ad42dc8_37 e = .opposed ↔ Violated check_3b7e8ad42dc8_37 e :=
  conflict_iff _ _
example : tests check_3b7e8ad42dc8_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十五条（节选）　确需更改或者取消的，地名管理机构应当听取有关方面的意见。
分句条件义务
-/
def check_8cd18d6a2722_35 : Branch := ⟨.d, "确需更改或者取消的", "地名管理机构", "听取有关方面的意见", ""⟩
theorem rule_8cd18d6a2722_35 (e) :
    evaluate check_8cd18d6a2722_35 e = .opposed ↔ Violated check_8cd18d6a2722_35 e :=
  conflict_iff _ _
example : tests check_8cd18d6a2722_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十一条（节选）　任何单位和个人不得倚中小学校、幼儿园围墙修建各种建筑物、构筑物，不得在围墙上打洞、安窗、开门。
两项禁止
-/
def check_d68ae3c5c176_11 : Branch := ⟨.bb, "", "任何单位和个人", "倚中小学校、幼儿园围墙修建各种建筑物、构筑物", "在围墙上打洞、安窗、开门"⟩
theorem rule_d68ae3c5c176_11 (e) :
    evaluate check_d68ae3c5c176_11 e = .opposed ↔ Violated check_d68ae3c5c176_11 e :=
  conflict_iff _ _
example : tests check_d68ae3c5c176_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第九条（节选）　新建、扩建、改建城市公共供水、自建设施供水工程的，必须服从城市供水专业规划、水资源保护要求，并按国家规定办理有关手续。
条件下的两项义务
-/
def check_d905177eea96_9 : Branch := ⟨.dd, "新建、扩建、改建城市公共供水、自建设施供水工程的", "", "服从城市供水专业规划、水资源保护要求", "按国家规定办理有关手续"⟩
theorem rule_d905177eea96_9 (e) :
    evaluate check_d905177eea96_9 e = .opposed ↔ Violated check_d905177eea96_9 e :=
  conflict_iff _ _
example : tests check_d905177eea96_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十五条（节选）　经营期限内需要转让线路经营许可的，应当经公共客运主管部门审查同意；
分句条件义务
-/
def check_186f49e2f736_25 : Branch := ⟨.d, "经营期限内需要转让线路经营许可的", "", "经公共客运主管部门审查同意", ""⟩
theorem rule_186f49e2f736_25 (e) :
    evaluate check_186f49e2f736_25 e = .opposed ↔ Violated check_186f49e2f736_25 e :=
  conflict_iff _ _
example : tests check_186f49e2f736_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十八条（节选）　经营期限内转让出租汽车经营许可的，应当在转让前征得公共客运主管部门同意；
分句条件义务
-/
def check_186f49e2f736_28 : Branch := ⟨.d, "经营期限内转让出租汽车经营许可的", "", "在转让前征得公共客运主管部门同意", ""⟩
theorem rule_186f49e2f736_28 (e) :
    evaluate check_186f49e2f736_28 e = .opposed ↔ Violated check_186f49e2f736_28 e :=
  conflict_iff _ _
example : tests check_186f49e2f736_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十九条（节选）　暂扣时，应当出具凭证，并告知当事人在规定期限内接受处理。
条件下的两项义务
-/
def check_186f49e2f736_49 : Branch := ⟨.dd, "暂扣时", "", "出具凭证", "告知当事人在规定期限内接受处理"⟩
theorem rule_186f49e2f736_49 (e) :
    evaluate check_186f49e2f736_49 e = .opposed ↔ Violated check_186f49e2f736_49 e :=
  conflict_iff _ _
example : tests check_186f49e2f736_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十五条（节选）　建设单位在进行工程设计前，应当到市城市建设档案馆及有关部门查清该地段的相关地下管线情况，并将有关资料提供给勘察、设计、施工、工程监理等单位。
条件下的两项义务
-/
def check_d5d0d0730aab_15 : Branch := ⟨.dd, "建设单位在进行工程设计前", "", "到市城市建设档案馆及有关部门查清该地段的相关地下管线情况", "将有关资料提供给勘察、设计、施工、工程监理等单位"⟩
theorem rule_d5d0d0730aab_15 (e) :
    evaluate check_d5d0d0730aab_15 e = .opposed ↔ Violated check_d5d0d0730aab_15 e :=
  conflict_iff _ _
example : tests check_d5d0d0730aab_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十八条（节选）　地下管线工程开工前，地下管线建设单位应当委托具备相应资质的测绘单位进行定位、放线，并依法办理规划验线手续。
条件下的两项义务
-/
def check_526bc4b7236d_18 : Branch := ⟨.dd, "地下管线工程开工前", "地下管线建设单位", "委托具备相应资质的测绘单位进行定位、放线", "依法办理规划验线手续"⟩
theorem rule_526bc4b7236d_18 (e) :
    evaluate check_526bc4b7236d_18 e = .opposed ↔ Violated check_526bc4b7236d_18 e :=
  conflict_iff _ _
example : tests check_526bc4b7236d_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十三条（节选）　经批准在公共场地举办公益活动的，举办单位应当在场地内临时设置垃圾容器，安排专人负责环境卫生。
分句条件义务
-/
def check_010ccf4d1ae8_23 : Branch := ⟨.d, "经批准在公共场地举办公益活动的", "举办单位", "在场地内临时设置垃圾容器，安排专人负责环境卫生", ""⟩
theorem rule_010ccf4d1ae8_23 (e) :
    evaluate check_010ccf4d1ae8_23 e = .opposed ↔ Violated check_010ccf4d1ae8_23 e :=
  conflict_iff _ _
example : tests check_010ccf4d1ae8_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十七条（节选）　需要恢复原状的，必须恢复原状。
分句条件义务
-/
def check_010ccf4d1ae8_27 : Branch := ⟨.d, "需要恢复原状的", "", "恢复原状", ""⟩
theorem rule_010ccf4d1ae8_27 (e) :
    evaluate check_010ccf4d1ae8_27 e = .opposed ↔ Violated check_010ccf4d1ae8_27 e :=
  conflict_iff _ _
example : tests check_010ccf4d1ae8_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十五条（节选）　从事城市生活垃圾经营性清扫、收集、运输和处理服务的，应当经市容环境卫生行政管理部门审批，并接受市容环境卫生行政管理部门的监督管理。
条件下的两项义务
-/
def check_010ccf4d1ae8_35 : Branch := ⟨.dd, "从事城市生活垃圾经营性清扫、收集、运输和处理服务的", "", "经市容环境卫生行政管理部门审批", "接受市容环境卫生行政管理部门的监督管理"⟩
theorem rule_010ccf4d1ae8_35 (e) :
    evaluate check_010ccf4d1ae8_35 e = .opposed ↔ Violated check_010ccf4d1ae8_35 e :=
  conflict_iff _ _
example : tests check_010ccf4d1ae8_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十九条（节选）　任何单位和个人不得损坏城市环境卫生设施，不得擅自移动、占用、关闭、闲置、拆除生活垃圾处理设施、场所和其他城市环境卫生设施。
两项禁止
-/
def check_010ccf4d1ae8_39 : Branch := ⟨.bb, "", "任何单位和个人", "损坏城市环境卫生设施", "擅自移动、占用、关闭、闲置、拆除生活垃圾处理设施、场所和其他城市环境卫生设施"⟩
theorem rule_010ccf4d1ae8_39 (e) :
    evaluate check_010ccf4d1ae8_39 e = .opposed ↔ Violated check_010ccf4d1ae8_39 e :=
  conflict_iff _ _
example : tests check_010ccf4d1ae8_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第五条（节选）　市发展和改革行政主管部门审查建设单位提交的城市桥梁、隧道建设项目可行性研究报告时，应当就桥梁、隧道的养护和安全管理事宜征求市建设行政主管部门的意见；
分句条件义务
-/
def check_96d06283357f_5 : Branch := ⟨.d, "市发展和改革行政主管部门审查建设单位提交的城市桥梁、隧道建设项目可行性研究报告时", "", "就桥梁、隧道的养护和安全管理事宜征求市建设行政主管部门的意见", ""⟩
theorem rule_96d06283357f_5 (e) :
    evaluate check_96d06283357f_5 e = .opposed ↔ Violated check_96d06283357f_5 e :=
  conflict_iff _ _
example : tests check_96d06283357f_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第十条（节选）　依附城市桥梁、隧道及其附属设施架（铺）设管线的，应当征求城市桥梁隧道管理机构的意见，并依法到相关部门办理手续。
条件下的两项义务
-/
def check_96d06283357f_10 : Branch := ⟨.dd, "依附城市桥梁、隧道及其附属设施架（铺）设管线的", "", "征求城市桥梁隧道管理机构的意见", "依法到相关部门办理手续"⟩
theorem rule_96d06283357f_10 (e) :
    evaluate check_96d06283357f_10 e = .opposed ↔ Violated check_96d06283357f_10 e :=
  conflict_iff _ _
example : tests check_96d06283357f_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第十九条（节选）　需要封闭桥梁、隧道以及相关水域的，公安机关交通管理部门或者地方海事管理机构应当及时发布有关通告。
分句条件义务
-/
def check_96d06283357f_19 : Branch := ⟨.d, "需要封闭桥梁、隧道以及相关水域的", "公安机关交通管理部门或者地方海事管理机构", "及时发布有关通告", ""⟩
theorem rule_96d06283357f_19 (e) :
    evaluate check_96d06283357f_19 e = .opposed ↔ Violated check_96d06283357f_19 e :=
  conflict_iff _ _
example : tests check_96d06283357f_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第二十一条（节选）　相关单位和个人不得瞒报、谎报或者拖延不报，不得破坏事故现场、毁灭有关证据。
两项禁止
-/
def check_96d06283357f_21 : Branch := ⟨.bb, "", "相关单位和个人", "瞒报、谎报或者拖延不报", "破坏事故现场、毁灭有关证据"⟩
theorem rule_96d06283357f_21 (e) :
    evaluate check_96d06283357f_21 e = .opposed ↔ Violated check_96d06283357f_21 e :=
  conflict_iff _ _
example : tests check_96d06283357f_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十六条（节选）　从事城市餐厨垃圾经营性收集、运输、处理的，应当依法到市城市管理部门办理核准手续，并遵守餐厨垃圾管理的其他规定。
条件下的两项义务
-/
def check_936d43f730bf_16 : Branch := ⟨.dd, "从事城市餐厨垃圾经营性收集、运输、处理的", "", "依法到市城市管理部门办理核准手续", "遵守餐厨垃圾管理的其他规定"⟩
theorem rule_936d43f730bf_16 (e) :
    evaluate check_936d43f730bf_16 e = .opposed ↔ Violated check_936d43f730bf_16 e :=
  conflict_iff _ _
example : tests check_936d43f730bf_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第八条（节选）　相关行政职能部门接到投诉、举报后，应当及时调查处理，并将处理情况反馈给投诉人、举报人。
条件下的两项义务
-/
def check_d1bb891ad64f_8 : Branch := ⟨.dd, "相关行政职能部门接到投诉、举报后", "", "及时调查处理", "将处理情况反馈给投诉人、举报人"⟩
theorem rule_d1bb891ad64f_8 (e) :
    evaluate check_d1bb891ad64f_8 e = .opposed ↔ Violated check_d1bb891ad64f_8 e :=
  conflict_iff _ _
example : tests check_d1bb891ad64f_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十一条（节选）　确需改变设计方案的，应当按照原审批程序报批，并不得减少绿地率指标。
条件下的义务与禁止
-/
def check_d1bb891ad64f_21 : Branch := ⟨.db, "确需改变设计方案的", "", "按照原审批程序报批", "减少绿地率指标"⟩
theorem rule_d1bb891ad64f_21 (e) :
    evaluate check_d1bb891ad64f_21 e = .opposed ↔ Violated check_d1bb891ad64f_21 e :=
  conflict_iff _ _
example : tests check_d1bb891ad64f_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第四十五条（节选）　造成损失的，应当依法赔偿。
分句条件义务
-/
def check_d1bb891ad64f_45 : Branch := ⟨.d, "造成损失的", "", "依法赔偿", ""⟩
theorem rule_d1bb891ad64f_45 (e) :
    evaluate check_d1bb891ad64f_45 e = .opposed ↔ Violated check_d1bb891ad64f_45 e :=
  conflict_iff _ _
example : tests check_d1bb891ad64f_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第十三条（节选）　当事人提供年龄证明并达到驾驶年龄的，应当及时退还车辆。
分句条件义务
-/
def check_35bf5e19674b_13 : Branch := ⟨.d, "当事人提供年龄证明并达到驾驶年龄的", "", "及时退还车辆", ""⟩
theorem rule_35bf5e19674b_13 (e) :
    evaluate check_35bf5e19674b_13 e = .opposed ↔ Violated check_35bf5e19674b_13 e :=
  conflict_iff _ _
example : tests check_35bf5e19674b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第二十一条（节选）　当事人在规定期限内接受处理的，公安机关交通管理部门应当及时退还车辆；
分句条件义务
-/
def check_35bf5e19674b_21 : Branch := ⟨.d, "当事人在规定期限内接受处理的", "公安机关交通管理部门", "及时退还车辆", ""⟩
theorem rule_35bf5e19674b_21 (e) :
    evaluate check_35bf5e19674b_21 e = .opposed ↔ Violated check_35bf5e19674b_21 e :=
  conflict_iff _ _
example : tests check_35bf5e19674b_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十五条（节选）　大围山区域管理机构应当配合旅游主管部门合理核定景区、景点的游览路线和游客承载量，不得超过核定的景区、景点游客承载量接待游客。
义务与禁止
-/
def check_23dc8af0ed94_45 : Branch := ⟨.db, "", "大围山区域管理机构", "配合旅游主管部门合理核定景区、景点的游览路线和游客承载量", "超过核定的景区、景点游客承载量接待游客"⟩
theorem rule_23dc8af0ed94_45 (e) :
    evaluate check_23dc8af0ed94_45 e = .opposed ↔ Violated check_23dc8af0ed94_45 e :=
  conflict_iff _ _
example : tests check_23dc8af0ed94_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十条（节选）　已建成住宅小区无居家养老服务用房或者居家养老服务用房未达到规划要求和建设标准的，区县（市）人民政府应当按照每百户建筑面积不少于二十平方米的标准，通过新建、改建、购买、置换、租赁等方式配置。
分句条件义务
-/
def check_74641ee329ee_10 : Branch := ⟨.d, "已建成住宅小区无居家养老服务用房或者居家养老服务用房未达到规划要求和建设标准的", "区县（市）人民政府", "按照每百户建筑面积不少于二十平方米的标准，通过新建、改建、购买、置换、租赁等方式配置", ""⟩
theorem rule_74641ee329ee_10 (e) :
    evaluate check_74641ee329ee_10 e = .opposed ↔ Violated check_74641ee329ee_10 e :=
  conflict_iff _ _
example : tests check_74641ee329ee_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十三条（节选）　处置非法集资牵头部门、行业主管部门、监管部门对可能存在非法集资风险的，应当依法对相关单位和个人进行警示约谈，责令整改。
分句条件义务
-/
def check_0031ec4127a1_33 : Branch := ⟨.d, "处置非法集资牵头部门、行业主管部门、监管部门对可能存在非法集资风险的", "", "依法对相关单位和个人进行警示约谈，责令整改", ""⟩
theorem rule_0031ec4127a1_33 (e) :
    evaluate check_0031ec4127a1_33 e = .opposed ↔ Violated check_0031ec4127a1_33 e :=
  conflict_iff _ _
example : tests check_0031ec4127a1_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第六条（节选）　捐赠批量产品的，应当提供产品质量检验合格证书或者相关证明材料；
分句条件义务
-/
def check_34afc8529bbb_6 : Branch := ⟨.d, "捐赠批量产品的", "", "提供产品质量检验合格证书或者相关证明材料", ""⟩
theorem rule_34afc8529bbb_6 (e) :
    evaluate check_34afc8529bbb_6 e = .opposed ↔ Violated check_34afc8529bbb_6 e :=
  conflict_iff _ _
example : tests check_34afc8529bbb_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十三条（节选）　捐赠知识产权等无形资产的，应当提供有关权属证明，并依法办理相关手续。
条件下的两项义务
-/
def check_34afc8529bbb_13 : Branch := ⟨.dd, "捐赠知识产权等无形资产的", "", "提供有关权属证明", "依法办理相关手续"⟩
theorem rule_34afc8529bbb_13 (e) :
    evaluate check_34afc8529bbb_13 e = .opposed ↔ Violated check_34afc8529bbb_13 e :=
  conflict_iff _ _
example : tests check_34afc8529bbb_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第十条（节选）　列入市、县（市、区）重大科学技术研究项目的，有关主管部门或者单位应当自通过验收、鉴定之日起六个月内，将档案管理情况向同级档案主管部门报告。
分句条件义务
-/
def check_d59dc1d78fec_10 : Branch := ⟨.d, "列入市、县（市、区）重大科学技术研究项目的", "有关主管部门或者单位", "自通过验收、鉴定之日起六个月内，将档案管理情况向同级档案主管部门报告", ""⟩
theorem rule_d59dc1d78fec_10 (e) :
    evaluate check_d59dc1d78fec_10 e = .opposed ↔ Violated check_d59dc1d78fec_10 e :=
  conflict_iff _ _
example : tests check_d59dc1d78fec_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第十一条（节选）　发现红色档案可能严重损毁的，应当立即采取措施予以保护，并及时向档案主管部门和有关主管部门报告；
条件下的两项义务
-/
def check_d59dc1d78fec_11 : Branch := ⟨.dd, "发现红色档案可能严重损毁的", "", "立即采取措施予以保护", "及时向档案主管部门和有关主管部门报告"⟩
theorem rule_d59dc1d78fec_11 (e) :
    evaluate check_d59dc1d78fec_11 e = .opposed ↔ Violated check_d59dc1d78fec_11 e :=
  conflict_iff _ _
example : tests check_d59dc1d78fec_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第十二条（节选）　任何单位和个人不得侵占、挪用国家档案馆的馆舍，不得擅自改变国家档案馆馆舍的功能和用途。
两项禁止
-/
def check_d59dc1d78fec_12 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用国家档案馆的馆舍", "擅自改变国家档案馆馆舍的功能和用途"⟩
theorem rule_d59dc1d78fec_12 (e) :
    evaluate check_d59dc1d78fec_12 e = .opposed ↔ Violated check_d59dc1d78fec_12 e :=
  conflict_iff _ _
example : tests check_d59dc1d78fec_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十一条（节选）　因疏干排水导致地下水位下降、水源枯竭或者地面塌陷的，采矿单位或者建设单位应当采取补救措施；
分句条件义务
-/
def check_93c037c72ffe_21 : Branch := ⟨.d, "因疏干排水导致地下水位下降、水源枯竭或者地面塌陷的", "采矿单位或者建设单位", "采取补救措施", ""⟩
theorem rule_93c037c72ffe_21 (e) :
    evaluate check_93c037c72ffe_21 e = .opposed ↔ Violated check_93c037c72ffe_21 e :=
  conflict_iff _ _
example : tests check_93c037c72ffe_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十九条（节选）　生态环境行政主管部门监测发现该水域污染物排放总量超过水域纳污能力或者水功能区水质不达标时，应当限制审批入河湖排污口，并及时通报水行政主管部门限制审批新增取水许可。
条件下的两项义务
-/
def check_93c037c72ffe_29 : Branch := ⟨.dd, "生态环境行政主管部门监测发现该水域污染物排放总量超过水域纳污能力或者水功能区水质不达标时", "", "限制审批入河湖排污口", "及时通报水行政主管部门限制审批新增取水许可"⟩
theorem rule_93c037c72ffe_29 (e) :
    evaluate check_93c037c72ffe_29 e = .opposed ↔ Violated check_93c037c72ffe_29 e :=
  conflict_iff _ _
example : tests check_93c037c72ffe_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十三条（节选）　确需修改的，应当广泛听取社会意见，并报原审批机关按程序办理。
条件下的两项义务
-/
def check_169b04385274_13 : Branch := ⟨.dd, "确需修改的", "", "广泛听取社会意见", "报原审批机关按程序办理"⟩
theorem rule_169b04385274_13 (e) :
    evaluate check_169b04385274_13 e = .opposed ↔ Violated check_169b04385274_13 e :=
  conflict_iff _ _
example : tests check_169b04385274_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十五条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_4f541893adba_15 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_4f541893adba_15 (e) :
    evaluate check_4f541893adba_15 e = .opposed ↔ Violated check_4f541893adba_15 e :=
  conflict_iff _ _
example : tests check_4f541893adba_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十三条（节选）　在江河、湖泊设置排污口的，应当按国家有关规定报经有管辖权的生态环境主管部门或者长江流域生态环境监督管理机构同意。
分句条件义务
-/
def check_4f541893adba_23 : Branch := ⟨.d, "在江河、湖泊设置排污口的", "", "按国家有关规定报经有管辖权的生态环境主管部门或者长江流域生态环境监督管理机构同意", ""⟩
theorem rule_4f541893adba_23 (e) :
    evaluate check_4f541893adba_23 e = .opposed ↔ Violated check_4f541893adba_23 e :=
  conflict_iff _ _
example : tests check_4f541893adba_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十九条（节选）　在长沙市湘江流域的其他饮用水水源保护区内设置港口（含码头）、装卸站的，应当严格环境管理；
分句条件义务
-/
def check_4f541893adba_29 : Branch := ⟨.d, "在长沙市湘江流域的其他饮用水水源保护区内设置港口（含码头）、装卸站的", "", "严格环境管理", ""⟩
theorem rule_4f541893adba_29 (e) :
    evaluate check_4f541893adba_29 e = .opposed ↔ Violated check_4f541893adba_29 e :=
  conflict_iff _ _
example : tests check_4f541893adba_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十一条（节选）　灰汤地热资源探矿权人完成勘查任务后，必须按照国家有关规定编写地热资源勘查报告，并向地质矿产主管部门汇交地热资源勘查成果资料。
条件下的两项义务
-/
def check_6e79316bbad8_11 : Branch := ⟨.dd, "灰汤地热资源探矿权人完成勘查任务后", "", "按照国家有关规定编写地热资源勘查报告", "向地质矿产主管部门汇交地热资源勘查成果资料"⟩
theorem rule_6e79316bbad8_11 (e) :
    evaluate check_6e79316bbad8_11 e = .opposed ↔ Violated check_6e79316bbad8_11 e :=
  conflict_iff _ _
example : tests check_6e79316bbad8_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十六条（节选）　在炭河里遗址保护范围及建设控制地带内进行考古调查和文物标本采集的，应当征求炭河里遗址保护管理机构的意见，并依法履行报批手续。
条件下的两项义务
-/
def check_fe561022b93d_26 : Branch := ⟨.dd, "在炭河里遗址保护范围及建设控制地带内进行考古调查和文物标本采集的", "", "征求炭河里遗址保护管理机构的意见", "依法履行报批手续"⟩
theorem rule_fe561022b93d_26 (e) :
    evaluate check_fe561022b93d_26 e = .opposed ↔ Violated check_fe561022b93d_26 e :=
  conflict_iff _ _
example : tests check_fe561022b93d_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十七条（节选）　发现重要遗迹的，应当实施原址保护；
分句条件义务
-/
def check_fe561022b93d_27 : Branch := ⟨.d, "发现重要遗迹的", "", "实施原址保护", ""⟩
theorem rule_fe561022b93d_27 (e) :
    evaluate check_fe561022b93d_27 e = .opposed ↔ Violated check_fe561022b93d_27 e :=
  conflict_iff _ _
example : tests check_fe561022b93d_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十八条（节选）　从事考古发掘的单位对炭河里遗址进行考古发掘的，应当会同炭河里遗址保护管理机构制定发掘计划，并依法履行报批手续。
条件下的两项义务
-/
def check_fe561022b93d_28 : Branch := ⟨.dd, "从事考古发掘的单位对炭河里遗址进行考古发掘的", "", "会同炭河里遗址保护管理机构制定发掘计划", "依法履行报批手续"⟩
theorem rule_fe561022b93d_28 (e) :
    evaluate check_fe561022b93d_28 e = .opposed ↔ Violated check_fe561022b93d_28 e :=
  conflict_iff _ _
example : tests check_fe561022b93d_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第十二条（节选）　燃气经营企业应当向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，不得拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气。
义务与禁止
-/
def check_a17f0c8551a5_12 : Branch := ⟨.db, "", "燃气经营企业", "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气", "拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气"⟩
theorem rule_a17f0c8551a5_12 (e) :
    evaluate check_a17f0c8551a5_12 e = .opposed ↔ Violated check_a17f0c8551a5_12 e :=
  conflict_iff _ _
example : tests check_a17f0c8551a5_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第四十三条（节选）　燃气经营企业因抢修、抢险作业损坏树木、园林设施、市政设施或者其他设施的，应当同时告知有关部门和单位；
分句条件义务
-/
def check_a17f0c8551a5_43 : Branch := ⟨.d, "燃气经营企业因抢修、抢险作业损坏树木、园林设施、市政设施或者其他设施的", "", "同时告知有关部门和单位", ""⟩
theorem rule_a17f0c8551a5_43 (e) :
    evaluate check_a17f0c8551a5_43 e = .opposed ↔ Violated check_a17f0c8551a5_43 e :=
  conflict_iff _ _
example : tests check_a17f0c8551a5_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十条（节选）　生活垃圾收集、运输单位发现所交付的生活垃圾不符合分类标准的，应当要求其改正；
分句条件义务
-/
def check_9a13eacbc090_30 : Branch := ⟨.d, "生活垃圾收集、运输单位发现所交付的生活垃圾不符合分类标准的", "", "要求其改正", ""⟩
theorem rule_9a13eacbc090_30 (e) :
    evaluate check_9a13eacbc090_30 e = .opposed ↔ Violated check_9a13eacbc090_30 e :=
  conflict_iff _ _
example : tests check_9a13eacbc090_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十二条（节选）　蔬菜基地被征收后，应当按照省人民政府规定的标准缴纳新菜地开发建设基金；
分句条件义务
-/
def check_3da03c6a3dc5_12 : Branch := ⟨.d, "蔬菜基地被征收后", "", "按照省人民政府规定的标准缴纳新菜地开发建设基金", ""⟩
theorem rule_3da03c6a3dc5_12 (e) :
    evaluate check_3da03c6a3dc5_12 e = .opposed ↔ Violated check_3da03c6a3dc5_12 e :=
  conflict_iff _ _
example : tests check_3da03c6a3dc5_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十二条（节选）　对成绩突出的，应当给予表彰或者奖励；
分句条件义务
-/
def check_ad31adc68c0c_12 : Branch := ⟨.d, "对成绩突出的", "", "给予表彰或者奖励", ""⟩
theorem rule_ad31adc68c0c_12 (e) :
    evaluate check_ad31adc68c0c_12 e = .opposed ↔ Violated check_ad31adc68c0c_12 e :=
  conflict_iff _ _
example : tests check_ad31adc68c0c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五十条（节选）　在轨道交通车辆段和车站范围内设置广告、商业店铺或者敷设管线的，应当符合法律、法规、市人民政府有关规定，不得影响轨道交通的运营。
条件下的义务与禁止
-/
def check_22e2bec29548_50 : Branch := ⟨.db, "在轨道交通车辆段和车站范围内设置广告、商业店铺或者敷设管线的", "", "符合法律、法规、市人民政府有关规定", "影响轨道交通的运营"⟩
theorem rule_22e2bec29548_50 (e) :
    evaluate check_22e2bec29548_50 e = .opposed ↔ Violated check_22e2bec29548_50 e :=
  conflict_iff _ _
example : tests check_22e2bec29548_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十一条（节选）　市自然资源和规划行政主管部门以及区县（市）人民政府、园区管委会在审批安全保护区内的建设项目时，应当充分考虑轨道交通设施安全保护的需要，并征求市住房和城乡建设、交通运输行政主管部门、轨道交通建设单位、运营单位的意见。
条件下的两项义务
-/
def check_22e2bec29548_61 : Branch := ⟨.dd, "市自然资源和规划行政主管部门以及区县（市）人民政府、园区管委会在审批安全保护区内的建设项目时", "", "充分考虑轨道交通设施安全保护的需要", "征求市住房和城乡建设、交通运输行政主管部门、轨道交通建设单位、运营单位的意见"⟩
theorem rule_22e2bec29548_61 (e) :
    evaluate check_22e2bec29548_61 e = .opposed ↔ Violated check_22e2bec29548_61 e :=
  conflict_iff _ _
example : tests check_22e2bec29548_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十九条（节选）　120急救（指挥）中心在收到院前医疗急救呼叫后，应当迅速发出调度指令，不得以任何理由拒绝、推诿或者延误院前医疗急救服务。
条件下的义务与禁止
-/
def check_83b81b3316f7_19 : Branch := ⟨.db, "120急救（指挥）中心在收到院前医疗急救呼叫后", "", "迅速发出调度指令", "以任何理由拒绝、推诿或者延误院前医疗急救服务"⟩
theorem rule_83b81b3316f7_19 (e) :
    evaluate check_83b81b3316f7_19 e = .opposed ↔ Violated check_83b81b3316f7_19 e :=
  conflict_iff _ _
example : tests check_83b81b3316f7_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二十五条（节选）　从事考古发掘的单位对长沙铜官窑遗址进行考古发掘的，应当会同长沙铜官窑遗址保护管理机构制定发掘计划，并依法履行报批手续。
条件下的两项义务
-/
def check_ccf8c61819f7_25 : Branch := ⟨.dd, "从事考古发掘的单位对长沙铜官窑遗址进行考古发掘的", "", "会同长沙铜官窑遗址保护管理机构制定发掘计划", "依法履行报批手续"⟩
theorem rule_ccf8c61819f7_25 (e) :
    evaluate check_ccf8c61819f7_25 e = .opposed ↔ Violated check_ccf8c61819f7_25 e :=
  conflict_iff _ _
example : tests check_ccf8c61819f7_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二十六条（节选）　在长沙铜官窑遗址保护范围和建设控制地带内进行考古调查、勘探和文物标本采集的，应当征求长沙铜官窑遗址保护管理机构的意见，并依法履行报批手续。
条件下的两项义务
-/
def check_ccf8c61819f7_26 : Branch := ⟨.dd, "在长沙铜官窑遗址保护范围和建设控制地带内进行考古调查、勘探和文物标本采集的", "", "征求长沙铜官窑遗址保护管理机构的意见", "依法履行报批手续"⟩
theorem rule_ccf8c61819f7_26 (e) :
    evaluate check_ccf8c61819f7_26 e = .opposed ↔ Violated check_ccf8c61819f7_26 e :=
  conflict_iff _ _
example : tests check_ccf8c61819f7_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二十七条（节选）　发现重要遗迹的，应当实施原址保护；
分句条件义务
-/
def check_ccf8c61819f7_27 : Branch := ⟨.d, "发现重要遗迹的", "", "实施原址保护", ""⟩
theorem rule_ccf8c61819f7_27 (e) :
    evaluate check_ccf8c61819f7_27 e = .opposed ↔ Violated check_ccf8c61819f7_27 e :=
  conflict_iff _ _
example : tests check_ccf8c61819f7_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
