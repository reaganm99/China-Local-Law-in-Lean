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

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第十三条（节选）　本省进行专业技术职称评审时，应当将发明人、设计人已经实施并取得经济或者社会效益的相关专利作为评审的重要因素。
阶段义务
-/
def check_7c9c807c1a6a_13 : Clause := .duty "本省进行专业技术职称评审时" "" "将发明人、设计人已经实施并取得经济或者社会效益的相关专利作为评审的重要因素"
theorem rule_7c9c807c1a6a_13 (f : Key → Fact) :
    evaluate check_7c9c807c1a6a_13 f = .opposed ↔ Opposed check_7c9c807c1a6a_13 f :=
  opposed_iff _ _
example : probes check_7c9c807c1a6a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第五十九条（节选）　评选省人民政府科学技术奖励、人才奖励等项目时，应当在医药卫生序列中单独设立中医药专业组。
阶段义务
-/
def check_43f39eac41b4_59 : Clause := .duty "评选省人民政府科学技术奖励、人才奖励等项目时" "" "在医药卫生序列中单独设立中医药专业组"
theorem rule_43f39eac41b4_59 (f : Key → Fact) :
    evaluate check_43f39eac41b4_59 f = .opposed ↔ Opposed check_43f39eac41b4_59 f :=
  opposed_iff _ _
example : probes check_43f39eac41b4_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十条（节选）　专门委员会组成人员出缺时，应当及时依法增补。
阶段义务
-/
def check_5030e1fb82bc_10 : Clause := .duty "专门委员会组成人员出缺时" "" "及时依法增补"
theorem rule_5030e1fb82bc_10 (f : Key → Fact) :
    evaluate check_5030e1fb82bc_10 f = .opposed ↔ Opposed check_5030e1fb82bc_10 f :=
  opposed_iff _ _
example : probes check_5030e1fb82bc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十六条（节选）　在主任会议召开之前，提请单位应当先向省人大常委会负责人事任免的工作机构通报有关拟提请任免情况。
阶段义务
-/
def check_a3d9d05d8c08_36 : Clause := .duty "在主任会议召开之前" "提请单位" "先向省人大常委会负责人事任免的工作机构通报有关拟提请任免情况"
theorem rule_a3d9d05d8c08_36 (f : Key → Fact) :
    evaluate check_a3d9d05d8c08_36 f = .opposed ↔ Opposed check_a3d9d05d8c08_36 f :=
  opposed_iff _ _
example : probes check_a3d9d05d8c08_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十九条（节选）　省人民政府在关系本行政区域内经济社会发展全局、涉及群众切身利益的重大决策出台前，应当依法向省人大常委会报告。
阶段义务
-/
def check_3f32698cdd79_19 : Clause := .duty "省人民政府在关系本行政区域内经济社会发展全局、涉及群众切身利益的重大决策出台前" "" "依法向省人大常委会报告"
theorem rule_3f32698cdd79_19 (f : Key → Fact) :
    evaluate check_3f32698cdd79_19 f = .opposed ↔ Opposed check_3f32698cdd79_19 f :=
  opposed_iff _ _
example : probes check_3f32698cdd79_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十一条（节选）　省人大常委会举行会议时，常委会组成人员应当出席会议。
阶段义务
-/
def check_eeb93629a5ec_11 : Clause := .duty "省人大常委会举行会议时" "常委会组成人员" "出席会议"
theorem rule_eeb93629a5ec_11 (f : Key → Fact) :
    evaluate check_eeb93629a5ec_11 f = .opposed ↔ Opposed check_eeb93629a5ec_11 f :=
  opposed_iff _ _
example : probes check_eeb93629a5ec_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十二条（节选）　职工（代表）大会通过的决议、决定和方案需要修改时，应当提请职工（代表）大会按照法定程序重新审议、表决。
阶段义务
-/
def check_f0fc8ef0cdff_12 : Clause := .duty "职工（代表）大会通过的决议、决定和方案需要修改时" "" "提请职工（代表）大会按照法定程序重新审议、表决"
theorem rule_f0fc8ef0cdff_12 (f : Key → Fact) :
    evaluate check_f0fc8ef0cdff_12 f = .opposed ↔ Opposed check_f0fc8ef0cdff_12 f :=
  opposed_iff _ _
example : probes check_f0fc8ef0cdff_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第二十九条（节选）　职工董事、职工监事因工作调动、退休等原因出现空缺时，应当及时补选。
阶段义务
-/
def check_f0fc8ef0cdff_29 : Clause := .duty "职工董事、职工监事因工作调动、退休等原因出现空缺时" "" "及时补选"
theorem rule_f0fc8ef0cdff_29 (f : Key → Fact) :
    evaluate check_f0fc8ef0cdff_29 f = .opposed ↔ Opposed check_f0fc8ef0cdff_29 f :=
  opposed_iff _ _
example : probes check_f0fc8ef0cdff_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十二条（节选）　检验合格办结相关手续后，供电企业应当在国家规定的期限内装表接电。
阶段义务
-/
def check_257d9f1ff3e6_42 : Clause := .duty "检验合格办结相关手续后" "供电企业" "在国家规定的期限内装表接电"
theorem rule_257d9f1ff3e6_42 (f : Key → Fact) :
    evaluate check_257d9f1ff3e6_42 f = .opposed ↔ Opposed check_257d9f1ff3e6_42 f :=
  opposed_iff _ _
example : probes check_257d9f1ff3e6_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十条（节选）　税务机关依法扣押、查封有产权证件的动产或者不动产时，动产、不动产登记机构应当根据税务机关出具的协助执行通知书予以协助。
阶段义务
-/
def check_79443357d75e_20 : Clause := .duty "税务机关依法扣押、查封有产权证件的动产或者不动产时" "动产、不动产登记机构" "根据税务机关出具的协助执行通知书予以协助"
theorem rule_79443357d75e_20 (f : Key → Fact) :
    evaluate check_79443357d75e_20 f = .opposed ↔ Opposed check_79443357d75e_20 f :=
  opposed_iff _ _
example : probes check_79443357d75e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十条（节选）　施工期间，建设单位必须保证公路畅通。
阶段义务
-/
def check_23b4da955db5_30 : Clause := .duty "施工期间" "建设单位" "保证公路畅通"
theorem rule_23b4da955db5_30 (f : Key → Fact) :
    evaluate check_23b4da955db5_30 f = .opposed ↔ Opposed check_23b4da955db5_30 f :=
  opposed_iff _ _
example : probes check_23b4da955db5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十一条（节选）　县级以上人民政府编制国土空间总体规划时，应当有民政部门参加。
阶段义务
-/
def check_6c7ad6bbc85f_11 : Clause := .duty "县级以上人民政府编制国土空间总体规划时" "" "有民政部门参加"
theorem rule_6c7ad6bbc85f_11 (f : Key → Fact) :
    evaluate check_6c7ad6bbc85f_11 f = .opposed ↔ Opposed check_6c7ad6bbc85f_11 f :=
  opposed_iff _ _
example : probes check_6c7ad6bbc85f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十四条（节选）　县级以上人民政府自然资源部门在依据控制性详细规划提出居住用地规划条件时，应当明确社区养老服务设施配套建设要求。
阶段义务
-/
def check_6c7ad6bbc85f_14 : Clause := .duty "县级以上人民政府自然资源部门在依据控制性详细规划提出居住用地规划条件时" "" "明确社区养老服务设施配套建设要求"
theorem rule_6c7ad6bbc85f_14 (f : Key → Fact) :
    evaluate check_6c7ad6bbc85f_14 f = .opposed ↔ Opposed check_6c7ad6bbc85f_14 f :=
  opposed_iff _ _
example : probes check_6c7ad6bbc85f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十七条（节选）　新建住宅项目申请办理建设工程规划许可时，自然资源部门应当对建设工程规划设计方案中配套社区养老服务设施是否符合规划条件以及建设标准和技术规范进行审查。
阶段义务
-/
def check_6c7ad6bbc85f_17 : Clause := .duty "新建住宅项目申请办理建设工程规划许可时" "自然资源部门" "对建设工程规划设计方案中配套社区养老服务设施是否符合规划条件以及建设标准和技术规范进行审查"
theorem rule_6c7ad6bbc85f_17 (f : Key → Fact) :
    evaluate check_6c7ad6bbc85f_17 f = .opposed ↔ Opposed check_6c7ad6bbc85f_17 f :=
  opposed_iff _ _
example : probes check_6c7ad6bbc85f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五十四条（节选）　乘客乘坐船舶、工作人员进行水上作业时，应当穿戴救生衣。
阶段义务
-/
def check_35f68b6191dd_54 : Clause := .duty "乘客乘坐船舶、工作人员进行水上作业时" "" "穿戴救生衣"
theorem rule_35f68b6191dd_54 (f : Key → Fact) :
    evaluate check_35f68b6191dd_54 f = .opposed ↔ Opposed check_35f68b6191dd_54 f :=
  opposed_iff _ _
example : probes check_35f68b6191dd_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十八条（节选）　国有企业在招录工作人员时，应当按照用工需求的适当比例聘用随军家属。
阶段义务
-/
def check_8de74ae6bae2_28 : Clause := .duty "国有企业在招录工作人员时" "" "按照用工需求的适当比例聘用随军家属"
theorem rule_8de74ae6bae2_28 (f : Key → Fact) :
    evaluate check_8de74ae6bae2_28 f = .opposed ↔ Opposed check_8de74ae6bae2_28 f :=
  opposed_iff _ _
example : probes check_8de74ae6bae2_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第九条（节选）　有关部门收到举报后，应当及时调查处理。
阶段义务
-/
def check_8c4887704ab6_9 : Clause := .duty "有关部门收到举报后" "" "及时调查处理"
theorem rule_8c4887704ab6_9 (f : Key → Fact) :
    evaluate check_8c4887704ab6_9 f = .opposed ↔ Opposed check_8c4887704ab6_9 f :=
  opposed_iff _ _
example : probes check_8c4887704ab6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十三条（节选）　专题视察结束后，代表应当向组织视察的人民代表大会常务委员会、乡（镇）人民代表大会主席团或受委托组织视察的人民代表大会常务委员会办事机构提出专题视察报告。
阶段义务
-/
def check_79487aff9e8d_13 : Clause := .duty "专题视察结束后" "代表" "向组织视察的人民代表大会常务委员会、乡（镇）人民代表大会主席团或受委托组织视察的人民代表大会常务委员会办事机构提出专题视察报告"
theorem rule_79487aff9e8d_13 (f : Key → Fact) :
    evaluate check_79487aff9e8d_13 f = .opposed ↔ Opposed check_79487aff9e8d_13 f :=
  opposed_iff _ _
example : probes check_79487aff9e8d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_8f72b9c1c125_47 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_8f72b9c1c125_47 (f : Key → Fact) :
    evaluate check_8f72b9c1c125_47 f = .opposed ↔ Opposed check_8f72b9c1c125_47 f :=
  opposed_iff _ _
example : probes check_8f72b9c1c125_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十三条（节选）　编制地质灾害易发区内的国土空间规划时，应当对规划区进行地质灾害危险性评估。
阶段义务
-/
def check_c9dd69faef50_23 : Clause := .duty "编制地质灾害易发区内的国土空间规划时" "" "对规划区进行地质灾害危险性评估"
theorem rule_c9dd69faef50_23 (f : Key → Fact) :
    evaluate check_c9dd69faef50_23 f = .opposed ↔ Opposed check_c9dd69faef50_23 f :=
  opposed_iff _ _
example : probes check_c9dd69faef50_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十六条（节选）　房地产开发企业取得房地产开发项目后，政府有关部门应当依法为房地产开发企业办理相关手续。
阶段义务
-/
def check_05959a896a9e_16 : Clause := .duty "房地产开发企业取得房地产开发项目后" "政府有关部门" "依法为房地产开发企业办理相关手续"
theorem rule_05959a896a9e_16 (f : Key → Fact) :
    evaluate check_05959a896a9e_16 f = .opposed ↔ Opposed check_05959a896a9e_16 f :=
  opposed_iff _ _
example : probes check_05959a896a9e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十一条（节选）　出让方案经批准后，任何单位和个人不得擅自更改。
阶段禁止
-/
def check_169e13b00238_11 : Clause := .ban "出让方案经批准后" "任何单位和个人" "擅自更改"
theorem rule_169e13b00238_11 (f : Key → Fact) :
    evaluate check_169e13b00238_11 f = .opposed ↔ Opposed check_169e13b00238_11 f :=
  opposed_iff _ _
example : probes check_169e13b00238_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十七条（节选）　所在地市、县级人民政府城镇排水与污水处理主管部门和生态环境主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_3cca5c803ff5_37 : Clause := .duty "所在地市、县级人民政府城镇排水与污水处理主管部门和生态环境主管部门接到报告后" "" "及时核查处理"
theorem rule_3cca5c803ff5_37 (f : Key → Fact) :
    evaluate check_3cca5c803ff5_37 f = .opposed ↔ Opposed check_3cca5c803ff5_37 f :=
  opposed_iff _ _
example : probes check_3cca5c803ff5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十三条（节选）　划定基本农田保护区时，不得改变土地承包者的承包经营权。
阶段禁止
-/
def check_f35c2731f1ab_13 : Clause := .ban "划定基本农田保护区时" "" "改变土地承包者的承包经营权"
theorem rule_f35c2731f1ab_13 (f : Key → Fact) :
    evaluate check_f35c2731f1ab_13 f = .opposed ↔ Opposed check_f35c2731f1ab_13 f :=
  opposed_iff _ _
example : probes check_f35c2731f1ab_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第五十二条（节选）　事故调查报告经有关人民政府批复后，应当依法及时向社会公布。
阶段义务
-/
def check_7112b0c8b543_52 : Clause := .duty "事故调查报告经有关人民政府批复后" "" "依法及时向社会公布"
theorem rule_7112b0c8b543_52 (f : Key → Fact) :
    evaluate check_7112b0c8b543_52 f = .opposed ↔ Opposed check_7112b0c8b543_52 f :=
  opposed_iff _ _
example : probes check_7112b0c8b543_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十二条（节选）　登记该场所的人民政府宗教事务部门备案前，应当征求该场所所在地的乡镇人民政府、街道办事处和当地宗教团体的意见。
阶段义务
-/
def check_8ac7202f8442_22 : Clause := .duty "登记该场所的人民政府宗教事务部门备案前" "" "征求该场所所在地的乡镇人民政府、街道办事处和当地宗教团体的意见"
theorem rule_8ac7202f8442_22 (f : Key → Fact) :
    evaluate check_8ac7202f8442_22 f = .opposed ↔ Opposed check_8ac7202f8442_22 f :=
  opposed_iff _ _
example : probes check_8ac7202f8442_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第二十条（节选）　未经省教育行政部门批准，不得设立实验班。
批准或同意等前提
-/
def check_4f5560a58513_20 : Clause := .ban "未经省教育行政部门批准" "" "设立实验班"
theorem rule_4f5560a58513_20 (f : Key → Fact) :
    evaluate check_4f5560a58513_20 f = .opposed ↔ Opposed check_4f5560a58513_20 f :=
  opposed_iff _ _
example : probes check_4f5560a58513_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十八条（节选）　集体所有制乡镇企业负责人离任时，应当进行审计。
阶段义务
-/
def check_40d2b33f9872_28 : Clause := .duty "集体所有制乡镇企业负责人离任时" "" "进行审计"
theorem rule_40d2b33f9872_28 (f : Key → Fact) :
    evaluate check_40d2b33f9872_28 f = .opposed ↔ Opposed check_40d2b33f9872_28 f :=
  opposed_iff _ _
example : probes check_40d2b33f9872_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十三条（节选）　防空地下室验收合格后，建设单位应当将有关资料报住房城乡建设主管部门备案。
阶段义务
-/
def check_d12e171e09d9_13 : Clause := .duty "防空地下室验收合格后" "建设单位" "将有关资料报住房城乡建设主管部门备案"
theorem rule_d12e171e09d9_13 (f : Key → Fact) :
    evaluate check_d12e171e09d9_13 f = .opposed ↔ Opposed check_d12e171e09d9_13 f :=
  opposed_iff _ _
example : probes check_d12e171e09d9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十三条（节选）　跟踪检查结束后，执法检查组或者有关专门委员会、常务委员会有关工作机构应当提出跟踪检查报告。
阶段义务
-/
def check_139da42093eb_53 : Clause := .duty "跟踪检查结束后" "执法检查组或者有关专门委员会、常务委员会有关工作机构" "提出跟踪检查报告"
theorem rule_139da42093eb_53 (f : Key → Fact) :
    evaluate check_139da42093eb_53 f = .opposed ↔ Opposed check_139da42093eb_53 f :=
  opposed_iff _ _
example : probes check_139da42093eb_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十二条（节选）　村民会议或者村民代表会议在制定村民自治章程、村规民约或者讨论决定土地权益、集体经济组织收益分配等事项时，应当依法维护妇女的合法权益。
阶段义务
-/
def check_cdbfca7e26ee_22 : Clause := .duty "村民会议或者村民代表会议在制定村民自治章程、村规民约或者讨论决定土地权益、集体经济组织收益分配等事项时" "" "依法维护妇女的合法权益"
theorem rule_cdbfca7e26ee_22 (f : Key → Fact) :
    evaluate check_cdbfca7e26ee_22 f = .opposed ↔ Opposed check_cdbfca7e26ee_22 f :=
  opposed_iff _ _
example : probes check_cdbfca7e26ee_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十四条（节选）　使用国有资金投资或者国家融资项目的招标人在进行资格预审时，应当采用集体讨论方式。
阶段义务
-/
def check_25a91bd07b24_24 : Clause := .duty "使用国有资金投资或者国家融资项目的招标人在进行资格预审时" "" "采用集体讨论方式"
theorem rule_25a91bd07b24_24 (f : Key → Fact) :
    evaluate check_25a91bd07b24_24 f = .opposed ↔ Opposed check_25a91bd07b24_24 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十四条（节选）　在开标前，任何单位和个人不得开启投标文件或破坏其密封。
阶段禁止
-/
def check_25a91bd07b24_34 : Clause := .ban "在开标前" "任何单位和个人" "开启投标文件或破坏其密封"
theorem rule_25a91bd07b24_34 (f : Key → Fact) :
    evaluate check_25a91bd07b24_34 f = .opposed ↔ Opposed check_25a91bd07b24_34 f :=
  opposed_iff _ _
example : probes check_25a91bd07b24_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十一条（节选）　在考古调查、勘探和发掘结束前，任何单位和个人不得擅自在考古发掘区域内进行施工。
阶段禁止
-/
def check_25ba3f7da0ea_31 : Clause := .ban "在考古调查、勘探和发掘结束前" "任何单位和个人" "擅自在考古发掘区域内进行施工"
theorem rule_25ba3f7da0ea_31 (f : Key → Fact) :
    evaluate check_25ba3f7da0ea_31 f = .opposed ↔ Opposed check_25ba3f7da0ea_31 f :=
  opposed_iff _ _
example : probes check_25ba3f7da0ea_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第四十一条（节选）　未经批准，任何单位和个人不得从事文物经营活动。
批准或同意等前提
-/
def check_25ba3f7da0ea_41 : Clause := .ban "未经批准" "任何单位和个人" "从事文物经营活动"
theorem rule_25ba3f7da0ea_41 (f : Key → Fact) :
    evaluate check_25ba3f7da0ea_41 f = .opposed ↔ Opposed check_25ba3f7da0ea_41 f :=
  opposed_iff _ _
example : probes check_25ba3f7da0ea_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第四十七条（节选）　文物收藏单位在修复、复制、拓印文物时，应当依法办理审批手续。
阶段义务
-/
def check_25ba3f7da0ea_47 : Clause := .duty "文物收藏单位在修复、复制、拓印文物时" "" "依法办理审批手续"
theorem rule_25ba3f7da0ea_47 (f : Key → Fact) :
    evaluate check_25ba3f7da0ea_47 f = .opposed ↔ Opposed check_25ba3f7da0ea_47 f :=
  opposed_iff _ _
example : probes check_25ba3f7da0ea_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十六条（节选）　未经有管辖权的水行政主管部门批准，不得在河床、河滩和大中型渠道管理范围内修建建筑物。
批准或同意等前提
-/
def check_3241d34b8d9a_26 : Clause := .ban "未经有管辖权的水行政主管部门批准" "" "在河床、河滩和大中型渠道管理范围内修建建筑物"
theorem rule_3241d34b8d9a_26 (f : Key → Fact) :
    evaluate check_3241d34b8d9a_26 f = .opposed ↔ Opposed check_3241d34b8d9a_26 f :=
  opposed_iff _ _
example : probes check_3241d34b8d9a_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十六条（节选）　在水事纠纷解决之前，当事人不得单方面改变现状。
阶段禁止
-/
def check_3241d34b8d9a_36 : Clause := .ban "在水事纠纷解决之前" "当事人" "单方面改变现状"
theorem rule_3241d34b8d9a_36 (f : Key → Fact) :
    evaluate check_3241d34b8d9a_36 f = .opposed ↔ Opposed check_3241d34b8d9a_36 f :=
  opposed_iff _ _
example : probes check_3241d34b8d9a_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十四条（节选）　在民航机场、外宾宾馆、货币兑换处等公共场所设置募捐箱进行募捐时，有关单位应当予以协助。
阶段义务
-/
def check_43d84fba478b_14 : Clause := .duty "在民航机场、外宾宾馆、货币兑换处等公共场所设置募捐箱进行募捐时" "有关单位" "予以协助"
theorem rule_43d84fba478b_14 (f : Key → Fact) :
    evaluate check_43d84fba478b_14 f = .opposed ↔ Opposed check_43d84fba478b_14 f :=
  opposed_iff _ _
example : probes check_43d84fba478b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十条（节选）　生态环境部门在审批时，应当征求同级野生动物主管部门的意见。
阶段义务
-/
def check_e509b97f3bfb_10 : Clause := .duty "生态环境部门在审批时" "" "征求同级野生动物主管部门的意见"
theorem rule_e509b97f3bfb_10 (f : Key → Fact) :
    evaluate check_e509b97f3bfb_10 f = .opposed ↔ Opposed check_e509b97f3bfb_10 f :=
  opposed_iff _ _
example : probes check_e509b97f3bfb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十七条（节选）　探矿权人完成勘查项目后，应当编写地质勘查报告。
阶段义务
-/
def check_82a48a07c49f_17 : Clause := .duty "探矿权人完成勘查项目后" "" "编写地质勘查报告"
theorem rule_82a48a07c49f_17 (f : Key → Fact) :
    evaluate check_82a48a07c49f_17 f = .opposed ↔ Opposed check_82a48a07c49f_17 f :=
  opposed_iff _ _
example : probes check_82a48a07c49f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十二条（节选）　未经批准，矿山企业不得核减矿产储量。
批准或同意等前提
-/
def check_82a48a07c49f_42 : Clause := .ban "未经批准" "矿山企业" "核减矿产储量"
theorem rule_82a48a07c49f_42 (f : Key → Fact) :
    evaluate check_82a48a07c49f_42 f = .opposed ↔ Opposed check_82a48a07c49f_42 f :=
  opposed_iff _ _
example : probes check_82a48a07c49f_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十六条（节选）　矿山企业在矿井、中段、采区或整个矿区采矿终止时，必须按照国家有关规定及时闭坑。
阶段义务
-/
def check_82a48a07c49f_46 : Clause := .duty "矿山企业在矿井、中段、采区或整个矿区采矿终止时" "" "按照国家有关规定及时闭坑"
theorem rule_82a48a07c49f_46 (f : Key → Fact) :
    evaluate check_82a48a07c49f_46 f = .opposed ↔ Opposed check_82a48a07c49f_46 f :=
  opposed_iff _ _
example : probes check_82a48a07c49f_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十七条（节选）　在建设铁路、工厂、水库、输油管道、输电线路、重要公路和各种大型建筑物或建筑群之前，建设单位必须向省地质矿产主管部门了解拟建工程所在地区的矿产资源分布和开采情况。
阶段义务
-/
def check_82a48a07c49f_47 : Clause := .duty "在建设铁路、工厂、水库、输油管道、输电线路、重要公路和各种大型建筑物或建筑群之前" "建设单位" "向省地质矿产主管部门了解拟建工程所在地区的矿产资源分布和开采情况"
theorem rule_82a48a07c49f_47 (f : Key → Fact) :
    evaluate check_82a48a07c49f_47 f = .opposed ↔ Opposed check_82a48a07c49f_47 f :=
  opposed_iff _ _
example : probes check_82a48a07c49f_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第九条（节选）　少数民族公民进行宗教活动时，应当遵守国家法律、法规和本省有关规定。
阶段义务
-/
def check_07f843d22685_9 : Clause := .duty "少数民族公民进行宗教活动时" "" "遵守国家法律、法规和本省有关规定"
theorem rule_07f843d22685_9 (f : Key → Fact) :
    evaluate check_07f843d22685_9 f = .opposed ↔ Opposed check_07f843d22685_9 f :=
  opposed_iff _ _
example : probes check_07f843d22685_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十二条（节选）　分配支援不发达地区专项资金及其他固定或者临时专项资金时，应当对民族乡（镇）给予照顾。
阶段义务
-/
def check_07f843d22685_22 : Clause := .duty "分配支援不发达地区专项资金及其他固定或者临时专项资金时" "" "对民族乡（镇）给予照顾"
theorem rule_07f843d22685_22 (f : Key → Fact) :
    evaluate check_07f843d22685_22 f = .opposed ↔ Opposed check_07f843d22685_22 f :=
  opposed_iff _ _
example : probes check_07f843d22685_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十二条（节选）　职工发生工伤时，用人单位应当采取措施及时救治。
阶段义务
-/
def check_8c347c7af640_32 : Clause := .duty "职工发生工伤时" "用人单位" "采取措施及时救治"
theorem rule_8c347c7af640_32 (f : Key → Fact) :
    evaluate check_8c347c7af640_32 f = .opposed ↔ Opposed check_8c347c7af640_32 f :=
  opposed_iff _ _
example : probes check_8c347c7af640_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第四十二条（节选）　建设工程竣工后，建设单位应当根据施工图纸及说明书、国家颁发的施工验收规范和质量检验标准及时进行验收。
阶段义务
-/
def check_7e283fb819b8_42 : Clause := .duty "建设工程竣工后" "建设单位" "根据施工图纸及说明书、国家颁发的施工验收规范和质量检验标准及时进行验收"
theorem rule_7e283fb819b8_42 (f : Key → Fact) :
    evaluate check_7e283fb819b8_42 f = .opposed ↔ Opposed check_7e283fb819b8_42 f :=
  opposed_iff _ _
example : probes check_7e283fb819b8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十一条（节选）　在土地整改处置期间，不得为其办理与擅自改变土地用途有关的转让、抵押、登记等相关业务。
阶段禁止
-/
def check_1674a4dea68b_31 : Clause := .ban "在土地整改处置期间" "" "为其办理与擅自改变土地用途有关的转让、抵押、登记等相关业务"
theorem rule_1674a4dea68b_31 (f : Key → Fact) :
    evaluate check_1674a4dea68b_31 f = .opposed ↔ Opposed check_1674a4dea68b_31 f :=
  opposed_iff _ _
example : probes check_1674a4dea68b_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三十条（节选）　审定部队有特别要求的兵员时，应当安排接兵部队负责人参加会议。
阶段义务
-/
def check_84b20201eed3_30 : Clause := .duty "审定部队有特别要求的兵员时" "" "安排接兵部队负责人参加会议"
theorem rule_84b20201eed3_30 (f : Key → Fact) :
    evaluate check_84b20201eed3_30 f = .opposed ↔ Opposed check_84b20201eed3_30 f :=
  opposed_iff _ _
example : probes check_84b20201eed3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三十四条（节选）　新兵起运时，县级以上人民政府应当组织欢送。
阶段义务
-/
def check_84b20201eed3_34 : Clause := .duty "新兵起运时" "县级以上人民政府" "组织欢送"
theorem rule_84b20201eed3_34 (f : Key → Fact) :
    evaluate check_84b20201eed3_34 f = .opposed ↔ Opposed check_84b20201eed3_34 f :=
  opposed_iff _ _
example : probes check_84b20201eed3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十条（节选）　未经志愿者本人同意，志愿服务组织不得公开或者泄露其有关信息。
批准或同意等前提
-/
def check_e57ef731a3a7_20 : Clause := .ban "未经志愿者本人同意" "志愿服务组织" "公开或者泄露其有关信息"
theorem rule_e57ef731a3a7_20 (f : Key → Fact) :
    evaluate check_e57ef731a3a7_20 f = .opposed ↔ Opposed check_e57ef731a3a7_20 f :=
  opposed_iff _ _
example : probes check_e57ef731a3a7_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十六条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_e57ef731a3a7_26 : Clause := .duty "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_e57ef731a3a7_26 (f : Key → Fact) :
    evaluate check_e57ef731a3a7_26 f = .opposed ↔ Opposed check_e57ef731a3a7_26 f :=
  opposed_iff _ _
example : probes check_e57ef731a3a7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十一条（节选）　未经国务院或者财政部批准，征收单位不得减免政府性基金。
批准或同意等前提
-/
def check_f9862573d194_11 : Clause := .ban "未经国务院或者财政部批准" "征收单位" "减免政府性基金"
theorem rule_f9862573d194_11 (f : Key → Fact) :
    evaluate check_f9862573d194_11 f = .opposed ↔ Opposed check_f9862573d194_11 f :=
  opposed_iff _ _
example : probes check_f9862573d194_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十六条（节选）　占用、征收、征用林地时，应当对林地、林木价值进行评估或者鉴定。
阶段义务
-/
def check_d27e3fa95473_26 : Clause := .duty "占用、征收、征用林地时" "" "对林地、林木价值进行评估或者鉴定"
theorem rule_d27e3fa95473_26 (f : Key → Fact) :
    evaluate check_d27e3fa95473_26 f = .opposed ↔ Opposed check_d27e3fa95473_26 f :=
  opposed_iff _ _
example : probes check_d27e3fa95473_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第四十条（节选）　森林火灾扑灭后，当地人民政府森林防灭火指挥机构应当及时对森林火灾的有关情况建立档案。
阶段义务
-/
def check_af5eaa2da33e_40 : Clause := .duty "森林火灾扑灭后" "当地人民政府森林防灭火指挥机构" "及时对森林火灾的有关情况建立档案"
theorem rule_af5eaa2da33e_40 (f : Key → Fact) :
    evaluate check_af5eaa2da33e_40 f = .opposed ↔ Opposed check_af5eaa2da33e_40 f :=
  opposed_iff _ _
example : probes check_af5eaa2da33e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十五条（节选）　土葬区的人在土葬区死亡后，应当将遗体安葬在公墓或公益性墓地。
阶段义务
-/
def check_64bafba1d763_25 : Clause := .duty "土葬区的人在土葬区死亡后" "" "将遗体安葬在公墓或公益性墓地"
theorem rule_64bafba1d763_25 (f : Key → Fact) :
    evaluate check_64bafba1d763_25 f = .opposed ↔ Opposed check_64bafba1d763_25 f :=
  opposed_iff _ _
example : probes check_64bafba1d763_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第八条（节选）　男女双方在结婚登记前，应当到医疗保健机构进行婚前医学检查。
阶段义务
-/
def check_e2026acef7d8_8 : Clause := .duty "男女双方在结婚登记前" "" "到医疗保健机构进行婚前医学检查"
theorem rule_e2026acef7d8_8 (f : Key → Fact) :
    evaluate check_e2026acef7d8_8 f = .opposed ↔ Opposed check_e2026acef7d8_8 f :=
  opposed_iff _ _
example : probes check_e2026acef7d8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十九条（节选）　公安机关在办理户籍登记时，应当查验新生儿《出生医学证明》。
阶段义务
-/
def check_e2026acef7d8_19 : Clause := .duty "公安机关在办理户籍登记时" "" "查验新生儿《出生医学证明》"
theorem rule_e2026acef7d8_19 (f : Key → Fact) :
    evaluate check_e2026acef7d8_19 f = .opposed ↔ Opposed check_e2026acef7d8_19 f :=
  opposed_iff _ _
example : probes check_e2026acef7d8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十一条（节选）　机场新建、扩建公告发布后，任何单位和个人不得在净空保护区域内修建、种植、设置影响机场净空安全的障碍物。
阶段禁止
-/
def check_4f52c375c26f_11 : Clause := .ban "机场新建、扩建公告发布后" "任何单位和个人" "在净空保护区域内修建、种植、设置影响机场净空安全的障碍物"
theorem rule_4f52c375c26f_11 (f : Key → Fact) :
    evaluate check_4f52c375c26f_11 f = .opposed ↔ Opposed check_4f52c375c26f_11 f :=
  opposed_iff _ _
example : probes check_4f52c375c26f_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十六条（节选）　无线电管理部门在受理机场电磁环境保护范围内的无线电信号发射台等设施的设置申请时，应当征求民用航空管理机构的意见。
阶段义务
-/
def check_4f52c375c26f_16 : Clause := .duty "无线电管理部门在受理机场电磁环境保护范围内的无线电信号发射台等设施的设置申请时" "" "征求民用航空管理机构的意见"
theorem rule_4f52c375c26f_16 (f : Key → Fact) :
    evaluate check_4f52c375c26f_16 f = .opposed ↔ Opposed check_4f52c375c26f_16 f :=
  opposed_iff _ _
example : probes check_4f52c375c26f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第二十四条（节选）　乡（镇）人民政府、街道办事处、社区在收到气象台站发布的灾害性天气预报、警报后，应当及时采取措施向本辖区公众广泛传播。
阶段义务
-/
def check_c040931188e8_24 : Clause := .duty "乡（镇）人民政府、街道办事处、社区在收到气象台站发布的灾害性天气预报、警报后" "" "及时采取措施向本辖区公众广泛传播"
theorem rule_c040931188e8_24 (f : Key → Fact) :
    evaluate check_c040931188e8_24 f = .opposed ↔ Opposed check_c040931188e8_24 f :=
  opposed_iff _ _
example : probes check_c040931188e8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十三条（节选）　气象灾害发生后，当地人民政府应当组织气象、民政等有关部门进行气象灾害情况调查评估。
阶段义务
-/
def check_c040931188e8_33 : Clause := .duty "气象灾害发生后" "当地人民政府" "组织气象、民政等有关部门进行气象灾害情况调查评估"
theorem rule_c040931188e8_33 (f : Key → Fact) :
    evaluate check_c040931188e8_33 f = .opposed ↔ Opposed check_c040931188e8_33 f :=
  opposed_iff _ _
example : probes check_c040931188e8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第二十三条（节选）　未经水行政主管部门批准，水利工程管理单位不得改变水利工程原设计主要功能。
批准或同意等前提
-/
def check_f39e607db339_23 : Clause := .ban "未经水行政主管部门批准" "水利工程管理单位" "改变水利工程原设计主要功能"
theorem rule_f39e607db339_23 (f : Key → Fact) :
    evaluate check_f39e607db339_23 f = .opposed ↔ Opposed check_f39e607db339_23 f :=
  opposed_iff _ _
example : probes check_f39e607db339_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十六条（节选）　水文机构开展水文水资源动态监测工作时，有关单位和个人应当予以配合。
阶段义务
-/
def check_458597ad7836_16 : Clause := .duty "水文机构开展水文水资源动态监测工作时" "有关单位和个人" "予以配合"
theorem rule_458597ad7836_16 (f : Key → Fact) :
    evaluate check_458597ad7836_16 f = .opposed ↔ Opposed check_458597ad7836_16 f :=
  opposed_iff _ _
example : probes check_458597ad7836_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第五十条（节选）　饮用水水源保护区经批准后，应当向社会公布。
阶段义务
-/
def check_59572cad7cb7_50 : Clause := .duty "饮用水水源保护区经批准后" "" "向社会公布"
theorem rule_59572cad7cb7_50 (f : Key → Fact) :
    evaluate check_59572cad7cb7_50 f = .opposed ↔ Opposed check_59572cad7cb7_50 f :=
  opposed_iff _ _
example : probes check_59572cad7cb7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五条（节选）　县级以上人民政府及有关行政部门制定供水、供电、供气、供热、电信、有线电视、交通运输、教育、物业管理等涉及消费者权益的重大政策时，应当通过召开听证会或者其他形式听取消费者组织和消费者代表的意见、建议。
阶段义务
-/
def check_c45a9b0f604d_5 : Clause := .duty "县级以上人民政府及有关行政部门制定供水、供电、供气、供热、电信、有线电视、交通运输、教育、物业管理等涉及消费者权益的重大政策时" "" "通过召开听证会或者其他形式听取消费者组织和消费者代表的意见、建议"
theorem rule_c45a9b0f604d_5 (f : Key → Fact) :
    evaluate check_c45a9b0f604d_5 f = .opposed ↔ Opposed check_c45a9b0f604d_5 f :=
  opposed_iff _ _
example : probes check_c45a9b0f604d_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十六条（节选）　经营者提供商品或者服务时，不得要求消费者提供与消费无关的个人信息。
阶段禁止
-/
def check_c45a9b0f604d_16 : Clause := .ban "经营者提供商品或者服务时" "" "要求消费者提供与消费无关的个人信息"
theorem rule_c45a9b0f604d_16 (f : Key → Fact) :
    evaluate check_c45a9b0f604d_16 f = .opposed ↔ Opposed check_c45a9b0f604d_16 f :=
  opposed_iff _ _
example : probes check_c45a9b0f604d_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十五条（节选）　公布湿地名录时，应当同时公布湿地的名称、类型、保护范围、管理部门、责任单位等事项。
阶段义务
-/
def check_759913f3cad4_15 : Clause := .duty "公布湿地名录时" "" "同时公布湿地的名称、类型、保护范围、管理部门、责任单位等事项"
theorem rule_759913f3cad4_15 (f : Key → Fact) :
    evaluate check_759913f3cad4_15 f = .opposed ↔ Opposed check_759913f3cad4_15 f :=
  opposed_iff _ _
example : probes check_759913f3cad4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十七条（节选）　环境保护主管部门在依法审批生态环境影响报告书、生态环境影响报告表前，应当征求湿地主管部门的意见。
阶段义务
-/
def check_759913f3cad4_27 : Clause := .duty "环境保护主管部门在依法审批生态环境影响报告书、生态环境影响报告表前" "" "征求湿地主管部门的意见"
theorem rule_759913f3cad4_27 (f : Key → Fact) :
    evaluate check_759913f3cad4_27 f = .opposed ↔ Opposed check_759913f3cad4_27 f :=
  opposed_iff _ _
example : probes check_759913f3cad4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十四条（节选）　城乡规划行政主管部门在核发建设工程规划许可证时，应当将物业管理用房的位置和建筑面积在许可证的附件或者附图上载明并公示。
阶段义务
-/
def check_f97e84ca3def_14 : Clause := .duty "城乡规划行政主管部门在核发建设工程规划许可证时" "" "将物业管理用房的位置和建筑面积在许可证的附件或者附图上载明并公示"
theorem rule_f97e84ca3def_14 (f : Key → Fact) :
    evaluate check_f97e84ca3def_14 f = .opposed ↔ Opposed check_f97e84ca3def_14 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十三条（节选）　物业共用部位、共用设施设备维修、更新和改造时，相关业主、物业使用人应当予以配合。
阶段义务
-/
def check_f97e84ca3def_73 : Clause := .duty "物业共用部位、共用设施设备维修、更新和改造时" "相关业主、物业使用人" "予以配合"
theorem rule_f97e84ca3def_73 (f : Key → Fact) :
    evaluate check_f97e84ca3def_73 f = .opposed ↔ Opposed check_f97e84ca3def_73 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十五条（节选）　电缆、供水供气供热管道等专业经营设施设备发生故障或者损坏时，业主、业主委员会、物业服务企业应当及时报告。
阶段义务
-/
def check_f97e84ca3def_75 : Clause := .duty "电缆、供水供气供热管道等专业经营设施设备发生故障或者损坏时" "业主、业主委员会、物业服务企业" "及时报告"
theorem rule_f97e84ca3def_75 (f : Key → Fact) :
    evaluate check_f97e84ca3def_75 f = .opposed ↔ Opposed check_f97e84ca3def_75 f :=
  opposed_iff _ _
example : probes check_f97e84ca3def_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第十七条（节选）　固定献血点设置后，不得随意拆除、迁移或者改变其功能、用途。
阶段禁止
-/
def check_0b11df94ac09_17 : Clause := .ban "固定献血点设置后" "" "随意拆除、迁移或者改变其功能、用途"
theorem rule_0b11df94ac09_17 (f : Key → Fact) :
    evaluate check_0b11df94ac09_17 f = .opposed ↔ Opposed check_0b11df94ac09_17 f :=
  opposed_iff _ _
example : probes check_0b11df94ac09_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三十条（节选）　电信用户在停止使用电信服务时，应当解除与第三方服务的绑定。
阶段义务
-/
def check_c2668f00ea28_30 : Clause := .duty "电信用户在停止使用电信服务时" "" "解除与第三方服务的绑定"
theorem rule_c2668f00ea28_30 (f : Key → Fact) :
    evaluate check_c2668f00ea28_30 f = .opposed ↔ Opposed check_c2668f00ea28_30 f :=
  opposed_iff _ _
example : probes check_c2668f00ea28_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十二条（节选）　试点期满后，省人民政府应当根据试点情况制定畜禽屠宰管理具体办法。
阶段义务
-/
def check_f4d2cdaac189_42 : Clause := .duty "试点期满后" "省人民政府" "根据试点情况制定畜禽屠宰管理具体办法"
theorem rule_f4d2cdaac189_42 (f : Key → Fact) :
    evaluate check_f4d2cdaac189_42 f = .opposed ↔ Opposed check_f4d2cdaac189_42 f :=
  opposed_iff _ _
example : probes check_f4d2cdaac189_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十二条（节选）　未经省盐业行政主管部门批准，不得擅自出售盐卤水和工业生产过程中以氯化钠为主要成份的附产物。
批准或同意等前提
-/
def check_8dffd0848354_12 : Clause := .ban "未经省盐业行政主管部门批准" "" "擅自出售盐卤水和工业生产过程中以氯化钠为主要成份的附产物"
theorem rule_8dffd0848354_12 (f : Key → Fact) :
    evaluate check_8dffd0848354_12 f = .opposed ↔ Opposed check_8dffd0848354_12 f :=
  opposed_iff _ _
example : probes check_8dffd0848354_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十九条（节选）　未经批准，任何单位及个人不得进行盐的营销活动。
批准或同意等前提
-/
def check_8dffd0848354_19 : Clause := .ban "未经批准" "任何单位及个人" "进行盐的营销活动"
theorem rule_8dffd0848354_19 (f : Key → Fact) :
    evaluate check_8dffd0848354_19 f = .opposed ↔ Opposed check_8dffd0848354_19 f :=
  opposed_iff _ _
example : probes check_8dffd0848354_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十七条（节选）　村民委员会、居民委员会开展社会科学普及活动时，其所在地有关单位应当提供便利和支持。
阶段义务
-/
def check_6dc7fcfb8e83_17 : Clause := .duty "村民委员会、居民委员会开展社会科学普及活动时" "其所在地有关单位" "提供便利和支持"
theorem rule_6dc7fcfb8e83_17 (f : Key → Fact) :
    evaluate check_6dc7fcfb8e83_17 f = .opposed ↔ Opposed check_6dc7fcfb8e83_17 f :=
  opposed_iff _ _
example : probes check_6dc7fcfb8e83_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十条（节选）　敬老月期间，国家机关、社会团体、企业事业单位和其他组织应当开展专项敬老、助老活动。
阶段义务
-/
def check_74d5716a033c_10 : Clause := .duty "敬老月期间" "国家机关、社会团体、企业事业单位和其他组织" "开展专项敬老、助老活动"
theorem rule_74d5716a033c_10 (f : Key → Fact) :
    evaluate check_74d5716a033c_10 f = .opposed ↔ Opposed check_74d5716a033c_10 f :=
  opposed_iff _ _
example : probes check_74d5716a033c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十七条（节选）　各级人民政府在实施公共租赁住房等住房保障制度或者进行危旧房屋改造时，应当优先照顾符合条件的老年人。
阶段义务
-/
def check_74d5716a033c_27 : Clause := .duty "各级人民政府在实施公共租赁住房等住房保障制度或者进行危旧房屋改造时" "" "优先照顾符合条件的老年人"
theorem rule_74d5716a033c_27 (f : Key → Fact) :
    evaluate check_74d5716a033c_27 f = .opposed ↔ Opposed check_74d5716a033c_27 f :=
  opposed_iff _ _
example : probes check_74d5716a033c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第三十条（节选）　职业病患者治疗期间，单位不得解除其劳动合同。
阶段禁止
-/
def check_4b98b7353f48_30 : Clause := .ban "职业病患者治疗期间" "单位" "解除其劳动合同"
theorem rule_4b98b7353f48_30 (f : Key → Fact) :
    evaluate check_4b98b7353f48_30 f = .opposed ↔ Opposed check_4b98b7353f48_30 f :=
  opposed_iff _ _
example : probes check_4b98b7353f48_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十一条（节选）　人大街道工委完成县级人大常委会交办的监督工作后，应当及时将代表提出的意见建议与相关工作报告一并向县级人大常委会报告。
阶段义务
-/
def check_b24ce65ddeb5_11 : Clause := .duty "人大街道工委完成县级人大常委会交办的监督工作后" "" "及时将代表提出的意见建议与相关工作报告一并向县级人大常委会报告"
theorem rule_b24ce65ddeb5_11 (f : Key → Fact) :
    evaluate check_b24ce65ddeb5_11 f = .opposed ↔ Opposed check_b24ce65ddeb5_11 f :=
  opposed_iff _ _
example : probes check_b24ce65ddeb5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十条（节选）　销售计量器具的单位和个人取得营业执照后，应当书面告知当地计量行政主管部门。
阶段义务
-/
def check_12406aee531a_10 : Clause := .duty "销售计量器具的单位和个人取得营业执照后" "" "书面告知当地计量行政主管部门"
theorem rule_12406aee531a_10 (f : Key → Fact) :
    evaluate check_12406aee531a_10 f = .opposed ↔ Opposed check_12406aee531a_10 f :=
  opposed_iff _ _
example : probes check_12406aee531a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第七条（节选）　务工人员户籍所在地村民委员会在组织换届选举或者决定涉及务工人员权益的重大事务时，应当保障务工人员充分行使民主权利。
阶段义务
-/
def check_22cf6d0080c0_7 : Clause := .duty "务工人员户籍所在地村民委员会在组织换届选举或者决定涉及务工人员权益的重大事务时" "" "保障务工人员充分行使民主权利"
theorem rule_22cf6d0080c0_7 (f : Key → Fact) :
    evaluate check_22cf6d0080c0_7 f = .opposed ↔ Opposed check_22cf6d0080c0_7 f :=
  opposed_iff _ _
example : probes check_22cf6d0080c0_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十四条（节选）　用人单位招用务工人员时，应当如实告知工作内容、工作地点、工作条件、职业危害、安全生产状况、劳动报酬以及务工人员需要了解的有关情况。
阶段义务
-/
def check_22cf6d0080c0_14 : Clause := .duty "用人单位招用务工人员时" "" "如实告知工作内容、工作地点、工作条件、职业危害、安全生产状况、劳动报酬以及务工人员需要了解的有关情况"
theorem rule_22cf6d0080c0_14 (f : Key → Fact) :
    evaluate check_22cf6d0080c0_14 f = .opposed ↔ Opposed check_22cf6d0080c0_14 f :=
  opposed_iff _ _
example : probes check_22cf6d0080c0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十四条（节选）　大型公共建筑、民用建筑以及其他重大建设项目立项时，县级以上人民政府应当组织有关部门进行道路交通影响评价。
阶段义务
-/
def check_3964195a0ce9_14 : Clause := .duty "大型公共建筑、民用建筑以及其他重大建设项目立项时" "县级以上人民政府" "组织有关部门进行道路交通影响评价"
theorem rule_3964195a0ce9_14 (f : Key → Fact) :
    evaluate check_3964195a0ce9_14 f = .opposed ↔ Opposed check_3964195a0ce9_14 f :=
  opposed_iff _ _
example : probes check_3964195a0ce9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十条（节选）　未经许可，任何单位和个人不得占用道路从事非交通活动。
批准或同意等前提
-/
def check_3964195a0ce9_20 : Clause := .ban "未经许可" "任何单位和个人" "占用道路从事非交通活动"
theorem rule_3964195a0ce9_20 (f : Key → Fact) :
    evaluate check_3964195a0ce9_20 f = .opposed ↔ Opposed check_3964195a0ce9_20 f :=
  opposed_iff _ _
example : probes check_3964195a0ce9_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十六条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车时，应当提前一百米至五十米开启转向灯。
阶段义务
-/
def check_3964195a0ce9_26 : Clause := .duty "机动车转弯、变更车道、超车、掉头、靠路边停车时" "" "提前一百米至五十米开启转向灯"
theorem rule_3964195a0ce9_26 (f : Key → Fact) :
    evaluate check_3964195a0ce9_26 f = .opposed ↔ Opposed check_3964195a0ce9_26 f :=
  opposed_iff _ _
example : probes check_3964195a0ce9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十七条（节选）　网络预约出租车经营者确定和调整计价规则、收入分配规则时，应当至少提前七日公开征求从业人员代表以及地方工会、行业工会和行业协会的意见。
阶段义务
-/
def check_aaf8dcfed04b_27 : Clause := .duty "网络预约出租车经营者确定和调整计价规则、收入分配规则时" "" "至少提前七日公开征求从业人员代表以及地方工会、行业工会和行业协会的意见"
theorem rule_aaf8dcfed04b_27 (f : Key → Fact) :
    evaluate check_aaf8dcfed04b_27 f = .opposed ↔ Opposed check_aaf8dcfed04b_27 f :=
  opposed_iff _ _
example : probes check_aaf8dcfed04b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_4bce119aadf3_20 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_4bce119aadf3_20 (f : Key → Fact) :
    evaluate check_4bce119aadf3_20 f = .opposed ↔ Opposed check_4bce119aadf3_20 f :=
  opposed_iff _ _
example : probes check_4bce119aadf3_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十二条（节选）　野生植物主管部门发放采集证后，应当将发放情况抄送生态环境部门备案。
阶段义务
-/
def check_172c9066cf00_12 : Clause := .duty "野生植物主管部门发放采集证后" "" "将发放情况抄送生态环境部门备案"
theorem rule_172c9066cf00_12 (f : Key → Fact) :
    evaluate check_172c9066cf00_12 f = .opposed ↔ Opposed check_172c9066cf00_12 f :=
  opposed_iff _ _
example : probes check_172c9066cf00_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第五十四条（节选）　重大、较大以及一般地震灾害发生后，省人民政府应当根据实际需要组织编制地震灾后恢复重建规划。
阶段义务
-/
def check_8ce0bf711ffe_54 : Clause := .duty "重大、较大以及一般地震灾害发生后" "省人民政府" "根据实际需要组织编制地震灾后恢复重建规划"
theorem rule_8ce0bf711ffe_54 (f : Key → Fact) :
    evaluate check_8ce0bf711ffe_54 f = .opposed ↔ Opposed check_8ce0bf711ffe_54 f :=
  opposed_iff _ _
example : probes check_8ce0bf711ffe_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第十二条（节选）　露天矿山建设项目建设过程中，建设单位应当同时实施环境影响评价文件以及审批部门审批意见中提出的环境保护措施。
阶段义务
-/
def check_b8bf1e4c36dc_12 : Clause := .duty "露天矿山建设项目建设过程中" "建设单位" "同时实施环境影响评价文件以及审批部门审批意见中提出的环境保护措施"
theorem rule_b8bf1e4c36dc_12 (f : Key → Fact) :
    evaluate check_b8bf1e4c36dc_12 f = .opposed ↔ Opposed check_b8bf1e4c36dc_12 f :=
  opposed_iff _ _
example : probes check_b8bf1e4c36dc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第十三条（节选）　县级以上人民政府在公布同级文物保护单位时，应当将革命文物保护单位单列。
阶段义务
-/
def check_79fafb9e3bc0_13 : Clause := .duty "县级以上人民政府在公布同级文物保护单位时" "" "将革命文物保护单位单列"
theorem rule_79fafb9e3bc0_13 (f : Key → Fact) :
    evaluate check_79fafb9e3bc0_13 f = .opposed ↔ Opposed check_79fafb9e3bc0_13 f :=
  opposed_iff _ _
example : probes check_79fafb9e3bc0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二十一条（节选）　县级以上人民代表大会审查和批准本级预算时，应当保障必要的时间对预算草案及预算报告进行审查。
阶段义务
-/
def check_cf2a0aa1c7dd_21 : Clause := .duty "县级以上人民代表大会审查和批准本级预算时" "" "保障必要的时间对预算草案及预算报告进行审查"
theorem rule_cf2a0aa1c7dd_21 (f : Key → Fact) :
    evaluate check_cf2a0aa1c7dd_21 f = .opposed ↔ Opposed check_cf2a0aa1c7dd_21 f :=
  opposed_iff _ _
example : probes check_cf2a0aa1c7dd_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十二条（节选）　县级以上人民代表大会常务委员会审查和批准本级决算草案时，本级人民政府负责人或者受人民政府委托的审计机关负责人应当到会作关于上一年度预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_cf2a0aa1c7dd_42 : Clause := .duty "县级以上人民代表大会常务委员会审查和批准本级决算草案时" "本级人民政府负责人或者受人民政府委托的审计机关负责人" "到会作关于上一年度预算执行和其他财政收支的审计工作报告"
theorem rule_cf2a0aa1c7dd_42 (f : Key → Fact) :
    evaluate check_cf2a0aa1c7dd_42 f = .opposed ↔ Opposed check_cf2a0aa1c7dd_42 f :=
  opposed_iff _ _
example : probes check_cf2a0aa1c7dd_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十九条（节选）　未经省交通运输主管部门许可，不得在高速公路、高速公路用地范围内、高速公路建筑控制区内设置非公路标志标牌。
批准或同意等前提
-/
def check_36a9e4726305_19 : Clause := .ban "未经省交通运输主管部门许可" "" "在高速公路、高速公路用地范围内、高速公路建筑控制区内设置非公路标志标牌"
theorem rule_36a9e4726305_19 (f : Key → Fact) :
    evaluate check_36a9e4726305_19 f = .opposed ↔ Opposed check_36a9e4726305_19 f :=
  opposed_iff _ _
example : probes check_36a9e4726305_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十二条（节选）　工程运用期间，应当接受黄河河务部门监督。
阶段义务
-/
def check_c05832e41427_12 : Clause := .duty "工程运用期间" "" "接受黄河河务部门监督"
theorem rule_c05832e41427_12 (f : Key → Fact) :
    evaluate check_c05832e41427_12 f = .opposed ↔ Opposed check_c05832e41427_12 f :=
  opposed_iff _ _
example : probes check_c05832e41427_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十三条（节选）　洪水偎堤后，县级防汛指挥机构应当根据黄河防汛预案组织防汛队伍巡堤查险。
阶段义务
-/
def check_ae42efeacc0d_33 : Clause := .duty "洪水偎堤后" "县级防汛指挥机构" "根据黄河防汛预案组织防汛队伍巡堤查险"
theorem rule_ae42efeacc0d_33 (f : Key → Fact) :
    evaluate check_ae42efeacc0d_33 f = .opposed ↔ Opposed check_ae42efeacc0d_33 f :=
  opposed_iff _ _
example : probes check_ae42efeacc0d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
