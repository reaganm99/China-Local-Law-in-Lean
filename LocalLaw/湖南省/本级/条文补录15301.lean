import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十三条（节选）　船员在舱外作业或者在没有护栏的甲板上作业，应当穿着救生衣。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2916068213cd_23 : Rule :=
  ⟨"船员在舱外作业或者在没有护栏的甲板上作业，", "本分句依上下文确定的适用主体", "", "穿着救生衣", .duty⟩
theorem rule_2916068213cd_23 (e : Evidence) :
    review check_2916068213cd_23 e = outcome check_2916068213cd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2916068213cd_23.context = .yes ∧ e.party check_2916068213cd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2916068213cd_23.action = .yes ∧ qualification check_2916068213cd_23 e = .yes :=
  review_iff check_2916068213cd_23 e
example : tests check_2916068213cd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第十条（节选）　乡村公路沿线的单位和个人，应当增强爱路、护路意识，维护乡村公路的路容路貌，配合做好乡村公路的日常养护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d40ee9839b61_10 : Rule :=
  ⟨"乡村公路沿线的单位和个人，", "本分句依上下文确定的适用主体", "", "增强爱路、护路意识，维护乡村公路的路容路貌，配合做好乡村公路的日常养护工作", .duty⟩
theorem rule_d40ee9839b61_10 (e : Evidence) :
    review check_d40ee9839b61_10 e = outcome check_d40ee9839b61_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d40ee9839b61_10.context = .yes ∧ e.party check_d40ee9839b61_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d40ee9839b61_10.action = .yes ∧ qualification check_d40ee9839b61_10 e = .yes :=
  review_iff check_d40ee9839b61_10 e
example : tests check_d40ee9839b61_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十三条（节选）　乡镇人民代表大会主席或者副主席可以出席或者列席乡镇人民政府召开的有关会议，及时掌握本行政区域经济社会发展情况，并对有关工作或者事项提出建议、批评和意见；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42ec4a660a56_33 : Rule :=
  ⟨"乡镇人民代表大会主席或者副主席", "本分句依上下文确定的适用主体", "", "出席或者列席乡镇人民政府召开的有关会议，及时掌握本行政区域经济社会发展情况，并对有关工作或者事项提出建议、批评和意见", .choice⟩
theorem rule_42ec4a660a56_33 (e : Evidence) :
    review check_42ec4a660a56_33 e = outcome check_42ec4a660a56_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_42ec4a660a56_33.context = .yes ∧ e.party check_42ec4a660a56_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42ec4a660a56_33.action = .yes ∧ qualification check_42ec4a660a56_33 e = .yes :=
  review_iff check_42ec4a660a56_33 e
example : tests check_42ec4a660a56_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十五条（节选）　监理单位应当按照监理规范，采取巡视、旁站和平行检验等方式，监督施工组织设计和专项施工方案的实施，重点监管关键部位、环节、工序的施工；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_402b560b7c07_15 : Rule :=
  ⟨"监理单位", "监理单位", "", "按照监理规范，采取巡视、旁站和平行检验等方式，监督施工组织设计和专项施工方案的实施，重点监管关键部位、环节、工序的施工", .duty⟩
theorem rule_402b560b7c07_15 (e : Evidence) :
    review check_402b560b7c07_15 e = outcome check_402b560b7c07_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_402b560b7c07_15.context = .yes ∧ e.party check_402b560b7c07_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_402b560b7c07_15.action = .yes ∧ qualification check_402b560b7c07_15 e = .yes :=
  review_iff check_402b560b7c07_15 e
example : tests check_402b560b7c07_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第三条（节选）　省人大常委会讨论、决定重大事项，应当坚持中国共产党的领导，坚持以人民为中心，坚持全面依法治省，坚持围绕中心服务大局，坚持从本行政区域实际出发，充分发扬民主，集体行使职权，严格依法履职。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89b11d5aa2ba_3 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以人民为中心，坚持全面依法治省，坚持围绕中心服务大局，坚持从本行政区域实际出发，充分发扬民主，集体行使职权，严格依法履职", .duty⟩
theorem rule_89b11d5aa2ba_3 (e : Evidence) :
    review check_89b11d5aa2ba_3 e = outcome check_89b11d5aa2ba_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b11d5aa2ba_3.context = .yes ∧ e.party check_89b11d5aa2ba_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b11d5aa2ba_3.action = .yes ∧ qualification check_89b11d5aa2ba_3 e = .yes :=
  review_iff check_89b11d5aa2ba_3 e
example : tests check_89b11d5aa2ba_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第八条（节选）　代表团可以分设若干代表小组。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af71b7de1f3a_8 : Rule :=
  ⟨"代表团", "代表团", "", "分设若干代表小组", .choice⟩
theorem rule_af71b7de1f3a_8 (e : Evidence) :
    review check_af71b7de1f3a_8 e = outcome check_af71b7de1f3a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_af71b7de1f3a_8.context = .yes ∧ e.party check_af71b7de1f3a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af71b7de1f3a_8.action = .yes ∧ qualification check_af71b7de1f3a_8 e = .yes :=
  review_iff check_af71b7de1f3a_8 e
example : tests check_af71b7de1f3a_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十一条（节选）　听证会陈述意见的参加人的人数和人员构成比例由价格主管部门根据听证项目的实际情况确定，其中消费者人数不得少于参加人数的五分之二。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44b241a4025d_11 : Rule :=
  ⟨"听证会陈述意见的参加人的人数和人员构成比例由价格主管部门根据听证项目的实际情况确定，其中消费者人数", "本分句依上下文确定的适用主体", "", "少于参加人数的五分之二", .ban⟩
theorem rule_44b241a4025d_11 (e : Evidence) :
    review check_44b241a4025d_11 e = outcome check_44b241a4025d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_44b241a4025d_11.context = .yes ∧ e.party check_44b241a4025d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44b241a4025d_11.action = .yes ∧ qualification check_44b241a4025d_11 e = .yes :=
  review_iff check_44b241a4025d_11 e
example : tests check_44b241a4025d_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十条（节选）　职工方和企业方协商确定的劳动定额标准，应当是本企业百分之八十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89b834292f78_20 : Rule :=
  ⟨"职工方和企业方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是本企业百分之八十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_89b834292f78_20 (e : Evidence) :
    review check_89b834292f78_20 e = outcome check_89b834292f78_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_20.context = .yes ∧ e.party check_89b834292f78_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_20.action = .yes ∧ qualification check_89b834292f78_20 e = .yes :=
  review_iff check_89b834292f78_20 e
example : tests check_89b834292f78_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第三十八条（节选）　有地方立法权的人大及其常委会制定、修改涉及市场主体权益的地方性法规，应当依法规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_383ee5cc2574_38 : Rule :=
  ⟨"有地方立法权的人大及其常委会制定、修改涉及市场主体权益的地方性法规，", "本分句依上下文确定的适用主体", "依法", "规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", .duty⟩
theorem rule_383ee5cc2574_38 (e : Evidence) :
    review check_383ee5cc2574_38 e = outcome check_383ee5cc2574_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_383ee5cc2574_38.context = .yes ∧ e.party check_383ee5cc2574_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_383ee5cc2574_38.action = .yes ∧ qualification check_383ee5cc2574_38 e = .yes :=
  review_iff check_383ee5cc2574_38 e
example : tests check_383ee5cc2574_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第九条（节选）　传统村落保护应当对选址、格局、风貌以及周边山水林田湖草沙等自然要素实施整体保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a313fc5eb6e1_9 : Rule :=
  ⟨"传统村落保护", "传统村落保护", "", "对选址、格局、风貌以及周边山水林田湖草沙等自然要素实施整体保护", .duty⟩
theorem rule_a313fc5eb6e1_9 (e : Evidence) :
    review check_a313fc5eb6e1_9 e = outcome check_a313fc5eb6e1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a313fc5eb6e1_9.context = .yes ∧ e.party check_a313fc5eb6e1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a313fc5eb6e1_9.action = .yes ∧ qualification check_a313fc5eb6e1_9 e = .yes :=
  review_iff check_a313fc5eb6e1_9 e
example : tests check_a313fc5eb6e1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十四条（节选）　体育后备人才培养机构开展体育后备人才培养，应当遵守国家青少年儿童体育教学训练大纲，遵循体育运动训练规律和青少年儿童身体发育规律；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0014102361e9_14 : Rule :=
  ⟨"体育后备人才培养机构开展体育后备人才培养，", "本分句依上下文确定的适用主体", "", "遵守国家青少年儿童体育教学训练大纲，遵循体育运动训练规律和青少年儿童身体发育规律", .duty⟩
theorem rule_0014102361e9_14 (e : Evidence) :
    review check_0014102361e9_14 e = outcome check_0014102361e9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0014102361e9_14.context = .yes ∧ e.party check_0014102361e9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0014102361e9_14.action = .yes ∧ qualification check_0014102361e9_14 e = .yes :=
  review_iff check_0014102361e9_14 e
example : tests check_0014102361e9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十四条（节选）　对参与实施全民健身计划、培育优秀运动员工作取得显著成绩的体育经营者和检举、揭发体育经营活动中违法行为有功的人员，县级以上人民政府或者体育管理机构应当予以表彰和奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_673dbdadd69f_14 : Rule :=
  ⟨"对参与实施全民健身计划、培育优秀运动员工作取得显著成绩的体育经营者和检举、揭发体育经营活动中违法行为有功的人员", "县级以上人民政府或者体育管理机构", "", "予以表彰和奖励", .duty⟩
theorem rule_673dbdadd69f_14 (e : Evidence) :
    review check_673dbdadd69f_14 e = outcome check_673dbdadd69f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_673dbdadd69f_14.context = .yes ∧ e.party check_673dbdadd69f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_673dbdadd69f_14.action = .yes ∧ qualification check_673dbdadd69f_14 e = .yes :=
  review_iff check_673dbdadd69f_14 e
example : tests check_673dbdadd69f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文节选
第五条（节选）　县级以上人民政府林业主管部门应当加强对油茶果初加工的指导和服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0fc39a930393_5 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "县级以上人民政府林业主管部门", "", "加强对油茶果初加工的指导和服务", .duty⟩
theorem rule_0fc39a930393_5 (e : Evidence) :
    review check_0fc39a930393_5 e = outcome check_0fc39a930393_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fc39a930393_5.context = .yes ∧ e.party check_0fc39a930393_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fc39a930393_5.action = .yes ∧ qualification check_0fc39a930393_5 e = .yes :=
  review_iff check_0fc39a930393_5 e
example : tests check_0fc39a930393_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第七条（节选）　省、设区的市（自治州）、有条件的县（市、区）人民政府应当统筹产业集群区域布局，建立产业集群梯次培育体系，依托龙头企业、科研院所、行业协会、产业联盟、咨询机构等主体建立产业集群促进组织，创新产业集群治理模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4e9f33397ec_7 : Rule :=
  ⟨"省、设区的市（自治州）、有条件的县（市、区）人民政府", "省、设区的市（自治州）、有条件的县（市、区）人民政府", "", "统筹产业集群区域布局，建立产业集群梯次培育体系，依托龙头企业、科研院所、行业协会、产业联盟、咨询机构等主体建立产业集群促进组织，创新产业集群治理模式", .duty⟩
theorem rule_c4e9f33397ec_7 (e : Evidence) :
    review check_c4e9f33397ec_7 e = outcome check_c4e9f33397ec_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4e9f33397ec_7.context = .yes ∧ e.party check_c4e9f33397ec_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4e9f33397ec_7.action = .yes ∧ qualification check_c4e9f33397ec_7 e = .yes :=
  review_iff check_c4e9f33397ec_7 e
example : tests check_c4e9f33397ec_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第十条（节选）　省人民政府及其有关部门应当支持行业龙头企业联合高等院校、科研院所和行业上下游企业共同承担国家重大科技项目，开展制约产业发展的关键技术攻关与成果转化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4e9f33397ec_10 : Rule :=
  ⟨"省人民政府及其有关部门", "省人民政府及其有关部门", "", "支持行业龙头企业联合高等院校、科研院所和行业上下游企业共同承担国家重大科技项目，开展制约产业发展的关键技术攻关与成果转化", .duty⟩
theorem rule_c4e9f33397ec_10 (e : Evidence) :
    review check_c4e9f33397ec_10 e = outcome check_c4e9f33397ec_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4e9f33397ec_10.context = .yes ∧ e.party check_c4e9f33397ec_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4e9f33397ec_10.action = .yes ∧ qualification check_c4e9f33397ec_10 e = .yes :=
  review_iff check_c4e9f33397ec_10 e
example : tests check_c4e9f33397ec_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十条（节选）　募捐人使用募捐财产救助灾害的，应当在尊重捐赠人捐赠意愿的基础上，在当地人民政府统一协调下，根据民政部门公布的灾区需求信息，合理使用，提高使用效益，避免重复投入和浪费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34028403cd11_20 : Rule :=
  ⟨"募捐人使用募捐财产救助灾害的，", "本分句依上下文确定的适用主体", "", "在尊重捐赠人捐赠意愿的基础上，在当地人民政府统一协调下，根据民政部门公布的灾区需求信息，合理使用，提高使用效益，避免重复投入和浪费", .duty⟩
theorem rule_34028403cd11_20 (e : Evidence) :
    review check_34028403cd11_20 e = outcome check_34028403cd11_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_34028403cd11_20.context = .yes ∧ e.party check_34028403cd11_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34028403cd11_20.action = .yes ∧ qualification check_34028403cd11_20 e = .yes :=
  review_iff check_34028403cd11_20 e
example : tests check_34028403cd11_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二十条（节选）　因商品修理、更换、退货争议需对争议商品的质量进行检验的，检验委托人可以申请技术监督行政管理部门依法设置的或者授权的检验机构进行检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ca434741c2d_20 : Rule :=
  ⟨"因商品修理、更换、退货争议需对争议商品的质量进行检验的，检验委托人", "本分句依上下文确定的适用主体", "", "申请技术监督行政管理部门依法设置的或者授权的检验机构进行检验", .choice⟩
theorem rule_4ca434741c2d_20 (e : Evidence) :
    review check_4ca434741c2d_20 e = outcome check_4ca434741c2d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ca434741c2d_20.context = .yes ∧ e.party check_4ca434741c2d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ca434741c2d_20.action = .yes ∧ qualification check_4ca434741c2d_20 e = .yes :=
  review_iff check_4ca434741c2d_20 e
example : tests check_4ca434741c2d_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十条（节选）　港口经营人应当合理安排船舶靠泊、港口设施作业时间，夜间作业尽量避免产生噪声；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6363cb16537e_10 : Rule :=
  ⟨"港口经营人", "港口经营人", "", "合理安排船舶靠泊、港口设施作业时间，夜间作业尽量避免产生噪声", .duty⟩
theorem rule_6363cb16537e_10 (e : Evidence) :
    review check_6363cb16537e_10 e = outcome check_6363cb16537e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6363cb16537e_10.context = .yes ∧ e.party check_6363cb16537e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6363cb16537e_10.action = .yes ∧ qualification check_6363cb16537e_10 e = .yes :=
  review_iff check_6363cb16537e_10 e
example : tests check_6363cb16537e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十八条（节选）　在医院、商场、餐厅、图书馆、博物馆等公共场所以及公共汽车、地铁、火车等公共交通运输工具内使用手机、电脑等电子设备，应当遵守公共场所相关规定，防止、减轻噪声污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6363cb16537e_18 : Rule :=
  ⟨"在医院、商场、餐厅、图书馆、博物馆等公共场所以及公共汽车、地铁、火车等公共交通运输工具内使用手机、电脑等电子设备，", "本分句依上下文确定的适用主体", "", "遵守公共场所相关规定，防止、减轻噪声污染", .duty⟩
theorem rule_6363cb16537e_18 (e : Evidence) :
    review check_6363cb16537e_18 e = outcome check_6363cb16537e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6363cb16537e_18.context = .yes ∧ e.party check_6363cb16537e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6363cb16537e_18.action = .yes ∧ qualification check_6363cb16537e_18 e = .yes :=
  review_iff check_6363cb16537e_18 e
example : tests check_6363cb16537e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十五条（节选）　常务委员会制定除应当由省人民代表大会制定的地方性法规以外的其他地方性法规；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc8a9b27dd84_15 : Rule :=
  ⟨"常务委员会制定除", "本分句依上下文确定的适用主体", "", "由省人民代表大会制定的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_fc8a9b27dd84_15 (e : Evidence) :
    review check_fc8a9b27dd84_15 e = outcome check_fc8a9b27dd84_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8a9b27dd84_15.context = .yes ∧ e.party check_fc8a9b27dd84_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8a9b27dd84_15.action = .yes ∧ qualification check_fc8a9b27dd84_15 e = .yes :=
  review_iff check_fc8a9b27dd84_15 e
example : tests check_fc8a9b27dd84_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十八条（节选）　在地质灾害易发区内进行工程建设，应当在工程项目可行性研究阶段进行地质灾害危险性评估，必要时对评估报告进行专家技术评审。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d18d4c4b1a83_28 : Rule :=
  ⟨"在地质灾害易发区内进行工程建设，", "本分句依上下文确定的适用主体", "", "在工程项目可行性研究阶段进行地质灾害危险性评估，必要时对评估报告进行专家技术评审", .duty⟩
theorem rule_d18d4c4b1a83_28 (e : Evidence) :
    review check_d18d4c4b1a83_28 e = outcome check_d18d4c4b1a83_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d18d4c4b1a83_28.context = .yes ∧ e.party check_d18d4c4b1a83_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d18d4c4b1a83_28.action = .yes ∧ qualification check_d18d4c4b1a83_28 e = .yes :=
  review_iff check_d18d4c4b1a83_28 e
example : tests check_d18d4c4b1a83_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第三十一条（节选）　在其他区域进行采石、取土、采矿、开采地下水活动的，应当进行地质环境影响评价，并依法报有关主管部门审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d18d4c4b1a83_31 : Rule :=
  ⟨"在其他区域进行采石、取土、采矿、开采地下水活动的，", "本分句依上下文确定的适用主体", "", "进行地质环境影响评价，并依法报有关主管部门审批", .duty⟩
theorem rule_d18d4c4b1a83_31 (e : Evidence) :
    review check_d18d4c4b1a83_31 e = outcome check_d18d4c4b1a83_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d18d4c4b1a83_31.context = .yes ∧ e.party check_d18d4c4b1a83_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d18d4c4b1a83_31.action = .yes ∧ qualification check_d18d4c4b1a83_31 e = .yes :=
  review_iff check_d18d4c4b1a83_31 e
example : tests check_d18d4c4b1a83_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府应当建设完善的垃圾收集处理设施，统筹垃圾处理及循环利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c80f74b9c063_16 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "建设完善的垃圾收集处理设施，统筹垃圾处理及循环利用", .duty⟩
theorem rule_c80f74b9c063_16 (e : Evidence) :
    review check_c80f74b9c063_16 e = outcome check_c80f74b9c063_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80f74b9c063_16.context = .yes ∧ e.party check_c80f74b9c063_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80f74b9c063_16.action = .yes ∧ qualification check_c80f74b9c063_16 e = .yes :=
  review_iff check_c80f74b9c063_16 e
example : tests check_c80f74b9c063_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第三条（节选）　出租人、承租人发现出租房屋存在火灾隐患的，应当及时消除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d0b331d56b6_3 : Rule :=
  ⟨"出租人、承租人发现出租房屋存在火灾隐患的，", "本分句依上下文确定的适用主体", "", "及时消除", .duty⟩
theorem rule_7d0b331d56b6_3 (e : Evidence) :
    review check_7d0b331d56b6_3 e = outcome check_7d0b331d56b6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d0b331d56b6_3.context = .yes ∧ e.party check_7d0b331d56b6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d0b331d56b6_3.action = .yes ∧ qualification check_7d0b331d56b6_3 e = .yes :=
  review_iff check_7d0b331d56b6_3 e
example : tests check_7d0b331d56b6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第五条（节选）　对巡查、检查和检测的相关情况应当形成书面记录并保存。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d0b331d56b6_5 : Rule :=
  ⟨"对巡查、检查和检测的相关情况", "本分句依上下文确定的适用主体", "", "形成书面记录并保存", .duty⟩
theorem rule_7d0b331d56b6_5 (e : Evidence) :
    review check_7d0b331d56b6_5 e = outcome check_7d0b331d56b6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d0b331d56b6_5.context = .yes ∧ e.party check_7d0b331d56b6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d0b331d56b6_5.action = .yes ∧ qualification check_7d0b331d56b6_5 e = .yes :=
  review_iff check_7d0b331d56b6_5 e
example : tests check_7d0b331d56b6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十条（节选）　基本农田保护区经依法划定后，任何单位和个人不得改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4dcc74973216_10 : Rule :=
  ⟨"基本农田保护区经依法划定后", "任何单位和个人", "", "改变或者占用", .ban⟩
theorem rule_4dcc74973216_10 (e : Evidence) :
    review check_4dcc74973216_10 e = outcome check_4dcc74973216_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dcc74973216_10.context = .yes ∧ e.party check_4dcc74973216_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dcc74973216_10.action = .yes ∧ qualification check_4dcc74973216_10 e = .yes :=
  review_iff check_4dcc74973216_10 e
example : tests check_4dcc74973216_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第八条（节选）　省人民政府农业农村主管部门应当会同林业、卫生健康行政主管部门及其他有关部门，根据国家制定的外来物种名录和本省风险评估结果，拟定本省外来物种分类名录，报省人民政府批准公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a23e6517915b_8 : Rule :=
  ⟨"省人民政府农业农村主管部门", "省人民政府农业农村主管部门", "", "会同林业、卫生健康行政主管部门及其他有关部门，根据国家制定的外来物种名录和本省风险评估结果，拟定本省外来物种分类名录，报省人民政府批准公布", .duty⟩
theorem rule_a23e6517915b_8 (e : Evidence) :
    review check_a23e6517915b_8 e = outcome check_a23e6517915b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23e6517915b_8.context = .yes ∧ e.party check_a23e6517915b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23e6517915b_8.action = .yes ∧ qualification check_a23e6517915b_8 e = .yes :=
  review_iff check_a23e6517915b_8 e
example : tests check_a23e6517915b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四条（节选）　各级人民政府及其有关部门、学校举办者、学校、学校教职工、学生及其父母或者其他监护人以及其他有关组织应当共同承担预防学生人身伤害事故的责任，保障学生人身安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d2f422ff47c_4 : Rule :=
  ⟨"各级人民政府及其有关部门、学校举办者、学校、学校教职工、学生及其父母或者其他监护人以及其他有关组织", "各级人民政府及其有关部门、学校举办者、学校、学校教职工、学生及其父母或者其他监护人以及其他有关组织", "共同", "承担预防学生人身伤害事故的责任，保障学生人身安全", .duty⟩
theorem rule_9d2f422ff47c_4 (e : Evidence) :
    review check_9d2f422ff47c_4 e = outcome check_9d2f422ff47c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2f422ff47c_4.context = .yes ∧ e.party check_9d2f422ff47c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2f422ff47c_4.action = .yes ∧ qualification check_9d2f422ff47c_4 e = .yes :=
  review_iff check_9d2f422ff47c_4 e
example : tests check_9d2f422ff47c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第十八条（节选）　学生、学生父母或者其他监护人对学校作出的休学决定不服的，可以向有关教育主管部门申诉。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d2f422ff47c_18 : Rule :=
  ⟨"学生、学生父母或者其他监护人对学校作出的休学决定不服的，", "本分句依上下文确定的适用主体", "", "向有关教育主管部门申诉", .choice⟩
theorem rule_9d2f422ff47c_18 (e : Evidence) :
    review check_9d2f422ff47c_18 e = outcome check_9d2f422ff47c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2f422ff47c_18.context = .yes ∧ e.party check_9d2f422ff47c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2f422ff47c_18.action = .yes ∧ qualification check_9d2f422ff47c_18 e = .yes :=
  review_iff check_9d2f422ff47c_18 e
example : tests check_9d2f422ff47c_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第十三条（节选）　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，应当根据生产经营规模、安全风险等情况，设置专职安全生产分管负责人或者安全总监，协助主要负责人履行安全生产管理职责，负责组织本单位安全生产的体系建设、监督检查和安全生产重大问题的解决。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a33ab50857a3_13 : Rule :=
  ⟨"矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，", "本分句依上下文确定的适用主体", "", "根据生产经营规模、安全风险等情况，设置专职安全生产分管负责人或者安全总监，协助主要负责人履行安全生产管理职责，负责组织本单位安全生产的体系建设、监督检查和安全生产重大问题的解决", .duty⟩
theorem rule_a33ab50857a3_13 (e : Evidence) :
    review check_a33ab50857a3_13 e = outcome check_a33ab50857a3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33ab50857a3_13.context = .yes ∧ e.party check_a33ab50857a3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33ab50857a3_13.action = .yes ∧ qualification check_a33ab50857a3_13 e = .yes :=
  review_iff check_a33ab50857a3_13 e
example : tests check_a33ab50857a3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十七条（节选）　生产经营单位进行储罐、污水池、发酵池、下水道等有限空间作业的，应当制定作业方案、对作业场所通风并检测、明确现场负责人、设置危险因素警示标志，对作业人员开展安全教育，进行安全交底。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a33ab50857a3_27 : Rule :=
  ⟨"生产经营单位进行储罐、污水池、发酵池、下水道等有限空间作业的，", "本分句依上下文确定的适用主体", "", "制定作业方案、对作业场所通风并检测、明确现场负责人、设置危险因素警示标志，对作业人员开展安全教育，进行安全交底", .duty⟩
theorem rule_a33ab50857a3_27 (e : Evidence) :
    review check_a33ab50857a3_27 e = outcome check_a33ab50857a3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33ab50857a3_27.context = .yes ∧ e.party check_a33ab50857a3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33ab50857a3_27.action = .yes ∧ qualification check_a33ab50857a3_27 e = .yes :=
  review_iff check_a33ab50857a3_27 e
example : tests check_a33ab50857a3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十四条（节选）　生产经营单位应当按照规定参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a33ab50857a3_34 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "按照规定参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_a33ab50857a3_34 (e : Evidence) :
    review check_a33ab50857a3_34 e = outcome check_a33ab50857a3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33ab50857a3_34.context = .yes ∧ e.party check_a33ab50857a3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33ab50857a3_34.action = .yes ∧ qualification check_a33ab50857a3_34 e = .yes :=
  review_iff check_a33ab50857a3_34 e
example : tests check_a33ab50857a3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十八条（节选）　宗教教职人员及相关工作人员离职或者去世后，其保管、使用的属于宗教团体、宗教院校、宗教活动场所的财产，应当予以归还。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39a4b2aab65b_38 : Rule :=
  ⟨"宗教教职人员及相关工作人员离职或者去世后，其保管、使用的属于宗教团体、宗教院校、宗教活动场所的财产，", "本分句依上下文确定的适用主体", "", "予以归还", .duty⟩
theorem rule_39a4b2aab65b_38 (e : Evidence) :
    review check_39a4b2aab65b_38 e = outcome check_39a4b2aab65b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_39a4b2aab65b_38.context = .yes ∧ e.party check_39a4b2aab65b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39a4b2aab65b_38.action = .yes ∧ qualification check_39a4b2aab65b_38 e = .yes :=
  review_iff check_39a4b2aab65b_38 e
example : tests check_39a4b2aab65b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第五条（节选）　在外科（骨科）、妇产科、眼耳鼻咽喉科等专业科室执业的中医类别医师，按照有关规定考核达到相应水平的，可以采用现代科学技术方法开展手术等医疗活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74c4c22163d5_5 : Rule :=
  ⟨"在外科（骨科）、妇产科、眼耳鼻咽喉科等专业科室执业的中医类别医师，按照有关规定考核达到相应水平的，", "本分句依上下文确定的适用主体", "", "采用现代科学技术方法开展手术等医疗活动", .choice⟩
theorem rule_74c4c22163d5_5 (e : Evidence) :
    review check_74c4c22163d5_5 e = outcome check_74c4c22163d5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c4c22163d5_5.context = .yes ∧ e.party check_74c4c22163d5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c4c22163d5_5.action = .yes ∧ qualification check_74c4c22163d5_5 e = .yes :=
  review_iff check_74c4c22163d5_5 e
example : tests check_74c4c22163d5_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当支持中小企业开展创新方法培训，推广应用创新方法，培育创新人才；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9df1f1e7481e_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "支持中小企业开展创新方法培训，推广应用创新方法，培育创新人才", .duty⟩
theorem rule_9df1f1e7481e_21 (e : Evidence) :
    review check_9df1f1e7481e_21 e = outcome check_9df1f1e7481e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9df1f1e7481e_21.context = .yes ∧ e.party check_9df1f1e7481e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9df1f1e7481e_21.action = .yes ∧ qualification check_9df1f1e7481e_21 e = .yes :=
  review_iff check_9df1f1e7481e_21 e
example : tests check_9df1f1e7481e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十二条（节选）　对已建成的场所或者设施，县级以上人民政府应当责令相关单位停止营业，并采取组织迁移、改造等措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86fa7b368847_22 : Rule :=
  ⟨"对已建成的场所或者设施", "县级以上人民政府", "", "责令相关单位停止营业，并采取组织迁移、改造等措施", .duty⟩
theorem rule_86fa7b368847_22 (e : Evidence) :
    review check_86fa7b368847_22 e = outcome check_86fa7b368847_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_86fa7b368847_22.context = .yes ∧ e.party check_86fa7b368847_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86fa7b368847_22.action = .yes ∧ qualification check_86fa7b368847_22 e = .yes :=
  review_iff check_86fa7b368847_22 e
example : tests check_86fa7b368847_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业、事业单位和其他组织（以下统称单位）办理会计事务，应当遵守本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a645d43621d8_2 : Rule :=
  ⟨"本省行政区域内的国家机关、社会团体、企业、事业单位和其他组织（以下统称单位）办理会计事务，", "本分句依上下文确定的适用主体", "", "遵守本办法", .duty⟩
theorem rule_a645d43621d8_2 (e : Evidence) :
    review check_a645d43621d8_2 e = outcome check_a645d43621d8_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a645d43621d8_2.context = .yes ∧ e.party check_a645d43621d8_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a645d43621d8_2.action = .yes ∧ qualification check_a645d43621d8_2 e = .yes :=
  review_iff check_a645d43621d8_2 e
example : tests check_a645d43621d8_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第九条（节选）　县级以上人民政府科学技术、人力资源和社会保障、教育等部门应当加强技术经理人等科技成果转化人才的引进和培养，按照国家和省有关规定将其纳入相关科技人才计划，落实相关待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47414119b925_9 : Rule :=
  ⟨"县级以上人民政府科学技术、人力资源和社会保障、教育等部门", "县级以上人民政府科学技术、人力资源和社会保障、教育等部门", "", "加强技术经理人等科技成果转化人才的引进和培养，按照国家和省有关规定将其纳入相关科技人才计划，落实相关待遇", .duty⟩
theorem rule_47414119b925_9 (e : Evidence) :
    review check_47414119b925_9 e = outcome check_47414119b925_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_47414119b925_9.context = .yes ∧ e.party check_47414119b925_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47414119b925_9.action = .yes ∧ qualification check_47414119b925_9 e = .yes :=
  review_iff check_47414119b925_9 e
example : tests check_47414119b925_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十二条（节选）　承包期内，承包方家庭成员减少、服兵役、升学、服刑，发包方不得收回其承包地。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48c22238d545_12 : Rule :=
  ⟨"承包期内，承包方家庭成员减少、服兵役、升学、服刑，发包方", "本分句依上下文确定的适用主体", "", "收回其承包地", .ban⟩
theorem rule_48c22238d545_12 (e : Evidence) :
    review check_48c22238d545_12 e = outcome check_48c22238d545_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c22238d545_12.context = .yes ∧ e.party check_48c22238d545_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c22238d545_12.action = .yes ∧ qualification check_48c22238d545_12 e = .yes :=
  review_iff check_48c22238d545_12 e
example : tests check_48c22238d545_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第八条（节选）　县级以上人民政府有关部门和乡（镇）人民政府、街道办事处应当采取措施，组织建设专用分类回收暂存场所，对化肥、农药等农业投入品的包装物和农用残膜进行回收，并进行资源化利用或者无害化处置，防治农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc4674586c53_8 : Rule :=
  ⟨"县级以上人民政府有关部门和乡（镇）人民政府、街道办事处", "县级以上人民政府有关部门和乡（镇）人民政府、街道办事处", "", "采取措施，组织建设专用分类回收暂存场所，对化肥、农药等农业投入品的包装物和农用残膜进行回收，并进行资源化利用或者无害化处置，防治农业面源污染", .duty⟩
theorem rule_fc4674586c53_8 (e : Evidence) :
    review check_fc4674586c53_8 e = outcome check_fc4674586c53_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4674586c53_8.context = .yes ∧ e.party check_fc4674586c53_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4674586c53_8.action = .yes ∧ qualification check_fc4674586c53_8 e = .yes :=
  review_iff check_fc4674586c53_8 e
example : tests check_fc4674586c53_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第十九条（节选）　收集、利用危险废物的经营项目，应当进入符合环境规划和产业定位的产业园区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc4674586c53_19 : Rule :=
  ⟨"收集、利用危险废物的经营项目，", "本分句依上下文确定的适用主体", "", "进入符合环境规划和产业定位的产业园区", .duty⟩
theorem rule_fc4674586c53_19 (e : Evidence) :
    review check_fc4674586c53_19 e = outcome check_fc4674586c53_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4674586c53_19.context = .yes ∧ e.party check_fc4674586c53_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4674586c53_19.action = .yes ∧ qualification check_fc4674586c53_19 e = .yes :=
  review_iff check_fc4674586c53_19 e
example : tests check_fc4674586c53_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三条（节选）　土地管理应当贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_291b9d3cfd4d_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策", .duty⟩
theorem rule_291b9d3cfd4d_3 (e : Evidence) :
    review check_291b9d3cfd4d_3 e = outcome check_291b9d3cfd4d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_291b9d3cfd4d_3.context = .yes ∧ e.party check_291b9d3cfd4d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_291b9d3cfd4d_3.action = .yes ∧ qualification check_291b9d3cfd4d_3 e = .yes :=
  review_iff check_291b9d3cfd4d_3 e
example : tests check_291b9d3cfd4d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十七条（节选）　县级以上人民政府发展和改革、自然资源、生态环境、应急管理等主管部门应当严把尾矿库建设项目的立项、用地、环保、安全准入关，严格控制尾矿库新增土壤环境污染风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08778ddacb4f_17 : Rule :=
  ⟨"县级以上人民政府发展和改革、自然资源、生态环境、应急管理等主管部门", "县级以上人民政府发展和改革、自然资源、生态环境、应急管理等主管部门", "", "严把尾矿库建设项目的立项、用地、环保、安全准入关，严格控制尾矿库新增土壤环境污染风险", .duty⟩
theorem rule_08778ddacb4f_17 (e : Evidence) :
    review check_08778ddacb4f_17 e = outcome check_08778ddacb4f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_08778ddacb4f_17.context = .yes ∧ e.party check_08778ddacb4f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08778ddacb4f_17.action = .yes ∧ qualification check_08778ddacb4f_17 e = .yes :=
  review_iff check_08778ddacb4f_17 e
example : tests check_08778ddacb4f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十九条（节选）　村庄的规划和建设，应当从农村实际出发，体现地方特色，合理布局，节约用地，保护耕地、自然生态环境和历史文化资源，尊重村民意愿，发挥村民自治组织的作用，改善农村生产、生活条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1c5fb2e22f5_29 : Rule :=
  ⟨"村庄的规划和建设，", "本分句依上下文确定的适用主体", "", "从农村实际出发，体现地方特色，合理布局，节约用地，保护耕地、自然生态环境和历史文化资源，尊重村民意愿，发挥村民自治组织的作用，改善农村生产、生活条件", .duty⟩
theorem rule_b1c5fb2e22f5_29 (e : Evidence) :
    review check_b1c5fb2e22f5_29 e = outcome check_b1c5fb2e22f5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1c5fb2e22f5_29.context = .yes ∧ e.party check_b1c5fb2e22f5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1c5fb2e22f5_29.action = .yes ∧ qualification check_b1c5fb2e22f5_29 e = .yes :=
  review_iff check_b1c5fb2e22f5_29 e
example : tests check_b1c5fb2e22f5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第七条（节选）　多民族居住地区，居民委员会中应当有人数较少的民族的成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6751b24836d2_7 : Rule :=
  ⟨"多民族居住地区，居民委员会中", "本分句依上下文确定的适用主体", "", "有人数较少的民族的成员", .duty⟩
theorem rule_6751b24836d2_7 (e : Evidence) :
    review check_6751b24836d2_7 e = outcome check_6751b24836d2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6751b24836d2_7.context = .yes ∧ e.party check_6751b24836d2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6751b24836d2_7.action = .yes ∧ qualification check_6751b24836d2_7 e = .yes :=
  review_iff check_6751b24836d2_7 e
example : tests check_6751b24836d2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十一条（节选）　鼓励男女双方在结婚登记前，共同进行婚前医学检查或者相关健康体检，县级以上人民政府应当为免费婚检服务提供相应保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1ec24e0b964_21 : Rule :=
  ⟨"鼓励男女双方在结婚登记前，共同进行婚前医学检查或者相关健康体检", "县级以上人民政府", "", "为免费婚检服务提供相应保障", .duty⟩
theorem rule_e1ec24e0b964_21 (e : Evidence) :
    review check_e1ec24e0b964_21 e = outcome check_e1ec24e0b964_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1ec24e0b964_21.context = .yes ∧ e.party check_e1ec24e0b964_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1ec24e0b964_21.action = .yes ∧ qualification check_e1ec24e0b964_21 e = .yes :=
  review_iff check_e1ec24e0b964_21 e
example : tests check_e1ec24e0b964_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十九条（节选）　用人单位招用人员、职业中介机构从事职业中介活动，不得以民族、种族、性别、宗教信仰、相貌、身高、户籍、婚姻状况等与劳动岗位无关的因素为由，对劳动者就业给予不平等待遇。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af64e3cfc67c_19 : Rule :=
  ⟨"用人单位招用人员、职业中介机构从事职业中介活动，", "本分句依上下文确定的适用主体", "", "以民族、种族、性别、宗教信仰、相貌、身高、户籍、婚姻状况等与劳动岗位无关的因素为由，对劳动者就业给予不平等待遇", .ban⟩
theorem rule_af64e3cfc67c_19 (e : Evidence) :
    review check_af64e3cfc67c_19 e = outcome check_af64e3cfc67c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_af64e3cfc67c_19.context = .yes ∧ e.party check_af64e3cfc67c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af64e3cfc67c_19.action = .yes ∧ qualification check_af64e3cfc67c_19 e = .yes :=
  review_iff check_af64e3cfc67c_19 e
example : tests check_af64e3cfc67c_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三十条（节选）　县级以上人民政府建立失业预警制度，对可能出现的较大规模的失业，实施预防、调节和控制，对因产业政策调整、环境保护等非市场原因导致裁员的单位，应当帮助做好相关人员的转岗培训和安置工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af64e3cfc67c_30 : Rule :=
  ⟨"县级以上人民政府建立失业预警制度，对可能出现的较大规模的失业，实施预防、调节和控制，对因产业政策调整、环境保护等非市场原因导致裁员的单位，", "本分句依上下文确定的适用主体", "", "帮助做好相关人员的转岗培训和安置工作", .duty⟩
theorem rule_af64e3cfc67c_30 (e : Evidence) :
    review check_af64e3cfc67c_30 e = outcome check_af64e3cfc67c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_af64e3cfc67c_30.context = .yes ∧ e.party check_af64e3cfc67c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af64e3cfc67c_30.action = .yes ∧ qualification check_af64e3cfc67c_30 e = .yes :=
  review_iff check_af64e3cfc67c_30 e
example : tests check_af64e3cfc67c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第二十条（节选）　任何组织和个人发现利用网络发布或者传播诱导未成年人自残自杀、教唆未成年人犯罪或者涉嫌对未成年人实施侵害的信息，应当向公安、新闻出版、网信等部门投诉、举报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b35fcc6b4aaa_20 : Rule :=
  ⟨"任何组织和个人发现利用网络发布或者传播诱导未成年人自残自杀、教唆未成年人犯罪或者涉嫌对未成年人实施侵害的信息，", "本分句依上下文确定的适用主体", "", "向公安、新闻出版、网信等部门投诉、举报", .duty⟩
theorem rule_b35fcc6b4aaa_20 (e : Evidence) :
    review check_b35fcc6b4aaa_20 e = outcome check_b35fcc6b4aaa_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b35fcc6b4aaa_20.context = .yes ∧ e.party check_b35fcc6b4aaa_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b35fcc6b4aaa_20.action = .yes ∧ qualification check_b35fcc6b4aaa_20 e = .yes :=
  review_iff check_b35fcc6b4aaa_20 e
example : tests check_b35fcc6b4aaa_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二条（节选）　省、辖有自治县的市的国家机关（以下简称上级国家机关）应当铸牢中华民族共同体意识，促进各民族广泛交往交流交融，帮助本行政区域内的民族自治地方依照宪法和法律实行区域自治，帮助各少数民族发展政治、经济和文化建设事业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_643b93908dd5_2 : Rule :=
  ⟨"省、辖有自治县的市的国家机关（以下简称上级国家机关）", "本分句依上下文确定的适用主体", "", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，帮助本行政区域内的民族自治地方依照宪法和法律实行区域自治，帮助各少数民族发展政治、经济和文化建设事业", .duty⟩
theorem rule_643b93908dd5_2 (e : Evidence) :
    review check_643b93908dd5_2 e = outcome check_643b93908dd5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_643b93908dd5_2.context = .yes ∧ e.party check_643b93908dd5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_643b93908dd5_2.action = .yes ∧ qualification check_643b93908dd5_2 e = .yes :=
  review_iff check_643b93908dd5_2 e
example : tests check_643b93908dd5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十九条（节选）　实施人工影响天气作业，作业地所在的气象主管机构应当根据具体情况提前公告，并通知当地公安机关做好安全保卫工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33a8cb61dc35_19 : Rule :=
  ⟨"实施人工影响天气作业", "作业地所在的气象主管机构", "", "根据具体情况提前公告，并通知当地公安机关做好安全保卫工作", .duty⟩
theorem rule_33a8cb61dc35_19 (e : Evidence) :
    review check_33a8cb61dc35_19 e = outcome check_33a8cb61dc35_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_33a8cb61dc35_19.context = .yes ∧ e.party check_33a8cb61dc35_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33a8cb61dc35_19.action = .yes ∧ qualification check_33a8cb61dc35_19 e = .yes :=
  review_iff check_33a8cb61dc35_19 e
example : tests check_33a8cb61dc35_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十四条（节选）　举办大型群众性活动，承办人应当依法向公安机关申请安全许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_043552042f00_34 : Rule :=
  ⟨"举办大型群众性活动，承办人", "本分句依上下文确定的适用主体", "依法", "向公安机关申请安全许可", .duty⟩
theorem rule_043552042f00_34 (e : Evidence) :
    review check_043552042f00_34 e = outcome check_043552042f00_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_043552042f00_34.context = .yes ∧ e.party check_043552042f00_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_043552042f00_34.action = .yes ∧ qualification check_043552042f00_34 e = .yes :=
  review_iff check_043552042f00_34 e
example : tests check_043552042f00_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十五条（节选）　消防救援机构统一组织和指挥火灾现场扑救工作，供水、供电、供气、交通运输、医疗救护、气象、环境保护、通信等有关单位应当协助、配合，并予以优先保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_043552042f00_55 : Rule :=
  ⟨"消防救援机构统一组织和指挥火灾现场扑救工作", "供水、供电、供气、交通运输、医疗救护、气象、环境保护、通信等有关单位", "", "协助、配合，并予以优先保障", .duty⟩
theorem rule_043552042f00_55 (e : Evidence) :
    review check_043552042f00_55 e = outcome check_043552042f00_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_043552042f00_55.context = .yes ∧ e.party check_043552042f00_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_043552042f00_55.action = .yes ∧ qualification check_043552042f00_55 e = .yes :=
  review_iff check_043552042f00_55 e
example : tests check_043552042f00_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第二十二条（节选）　港口经营人从事危险货物港口作业，应当按照有关法律、行政法规和国务院交通行政主管部门的规定，向设区的市、自治州港口管理机构申请危险货物港口作业资质认定，取得《危险货物港口作业认可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45418695b22d_22 : Rule :=
  ⟨"港口经营人从事危险货物港口作业，", "本分句依上下文确定的适用主体", "", "按照有关法律、行政法规和国务院交通行政主管部门的规定，向设区的市、自治州港口管理机构申请危险货物港口作业资质认定，取得《危险货物港口作业认可证》", .duty⟩
theorem rule_45418695b22d_22 (e : Evidence) :
    review check_45418695b22d_22 e = outcome check_45418695b22d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_45418695b22d_22.context = .yes ∧ e.party check_45418695b22d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45418695b22d_22.action = .yes ∧ qualification check_45418695b22d_22 e = .yes :=
  review_iff check_45418695b22d_22 e
example : tests check_45418695b22d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十四条（节选）　本办法实施以后，市、州人民政府可以根据本地实际情况，制定比本条规定标准优惠的标准。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47a5c4ea0190_14 : Rule :=
  ⟨"本办法实施以后", "市、州人民政府", "", "根据本地实际情况，制定比本条规定标准优惠的标准", .choice⟩
theorem rule_47a5c4ea0190_14 (e : Evidence) :
    review check_47a5c4ea0190_14 e = outcome check_47a5c4ea0190_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_47a5c4ea0190_14.context = .yes ∧ e.party check_47a5c4ea0190_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47a5c4ea0190_14.action = .yes ∧ qualification check_47a5c4ea0190_14 e = .yes :=
  review_iff check_47a5c4ea0190_14 e
example : tests check_47a5c4ea0190_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二十条（节选）　血站在业务活动中依法收取的费用应当进行财政专户储存，纳人预算管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47a5c4ea0190_20 : Rule :=
  ⟨"血站在业务活动中依法收取的费用", "血站在业务活动中依法收取的费用", "", "进行财政专户储存，纳人预算管理", .duty⟩
theorem rule_47a5c4ea0190_20 (e : Evidence) :
    review check_47a5c4ea0190_20 e = outcome check_47a5c4ea0190_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_47a5c4ea0190_20.context = .yes ∧ e.party check_47a5c4ea0190_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47a5c4ea0190_20.action = .yes ∧ qualification check_47a5c4ea0190_20 e = .yes :=
  review_iff check_47a5c4ea0190_20 e
example : tests check_47a5c4ea0190_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三条（节选）　突发事件应对工作应当以人为本、预防为主、科学应对。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29affa43c86a_3 : Rule :=
  ⟨"突发事件应对工作", "突发事件应对工作", "", "以人为本、预防为主、科学应对", .duty⟩
theorem rule_29affa43c86a_3 (e : Evidence) :
    review check_29affa43c86a_3 e = outcome check_29affa43c86a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_29affa43c86a_3.context = .yes ∧ e.party check_29affa43c86a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29affa43c86a_3.action = .yes ∧ qualification check_29affa43c86a_3 e = .yes :=
  review_iff check_29affa43c86a_3 e
example : tests check_29affa43c86a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十六条（节选）　城乡规划应当符合预防、处置突发事件的需要，统筹规划应对突发事件所必需的基础设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29affa43c86a_16 : Rule :=
  ⟨"城乡规划", "城乡规划", "", "符合预防、处置突发事件的需要，统筹规划应对突发事件所必需的基础设施", .duty⟩
theorem rule_29affa43c86a_16 (e : Evidence) :
    review check_29affa43c86a_16 e = outcome check_29affa43c86a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_29affa43c86a_16.context = .yes ∧ e.party check_29affa43c86a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29affa43c86a_16.action = .yes ∧ qualification check_29affa43c86a_16 e = .yes :=
  review_iff check_29affa43c86a_16 e
example : tests check_29affa43c86a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三十五条（节选）　负责组织处置突发事件的人民政府可以根据需要在突发事件发生地成立现场应急指挥机构，具体组织、指挥和协调突发事件应对处置工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29affa43c86a_35 : Rule :=
  ⟨"负责组织处置突发事件的人民政府", "负责组织处置突发事件的人民政府", "", "根据需要在突发事件发生地成立现场应急指挥机构，具体组织、指挥和协调突发事件应对处置工作", .choice⟩
theorem rule_29affa43c86a_35 (e : Evidence) :
    review check_29affa43c86a_35 e = outcome check_29affa43c86a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_29affa43c86a_35.context = .yes ∧ e.party check_29affa43c86a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29affa43c86a_35.action = .yes ∧ qualification check_29affa43c86a_35 e = .yes :=
  review_iff check_29affa43c86a_35 e
example : tests check_29affa43c86a_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十二条（节选）　机动车驾驶人因身体条件发生变化不再符合原准驾车型条件的,应当到原驾驶证核发机关办理驾驶证注销手续，或者申请变更为符合其身体条件的准驾车型；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd2f37a387fe_12 : Rule :=
  ⟨"机动车驾驶人因身体条件发生变化不再符合原准驾车型条件的,", "本分句依上下文确定的适用主体", "", "到原驾驶证核发机关办理驾驶证注销手续，或者申请变更为符合其身体条件的准驾车型", .duty⟩
theorem rule_bd2f37a387fe_12 (e : Evidence) :
    review check_bd2f37a387fe_12 e = outcome check_bd2f37a387fe_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_12.context = .yes ∧ e.party check_bd2f37a387fe_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_12.action = .yes ∧ qualification check_bd2f37a387fe_12 e = .yes :=
  review_iff check_bd2f37a387fe_12 e
example : tests check_bd2f37a387fe_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十一条（节选）　住房和城乡建设、自然资源部门在审批城市道路沿线的大型建筑以及其他可能影响交通安全的建设项目前，应当由公安机关交通管理部门签署意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd2f37a387fe_21 : Rule :=
  ⟨"住房和城乡建设、自然资源部门在审批城市道路沿线的大型建筑以及其他可能影响交通安全的建设项目前，", "本分句依上下文确定的适用主体", "", "由公安机关交通管理部门签署意见", .duty⟩
theorem rule_bd2f37a387fe_21 (e : Evidence) :
    review check_bd2f37a387fe_21 e = outcome check_bd2f37a387fe_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_21.context = .yes ∧ e.party check_bd2f37a387fe_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_21.action = .yes ∧ qualification check_bd2f37a387fe_21 e = .yes :=
  review_iff check_bd2f37a387fe_21 e
example : tests check_bd2f37a387fe_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第四十三条（节选）　发生交通事故的，交通警察应当对交通事故现场进行勘验、检查，收集证据；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd2f37a387fe_43 : Rule :=
  ⟨"发生交通事故的，交通警察", "本分句依上下文确定的适用主体", "", "对交通事故现场进行勘验、检查，收集证据", .duty⟩
theorem rule_bd2f37a387fe_43 (e : Evidence) :
    review check_bd2f37a387fe_43 e = outcome check_bd2f37a387fe_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_43.context = .yes ∧ e.party check_bd2f37a387fe_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_43.action = .yes ∧ qualification check_bd2f37a387fe_43 e = .yes :=
  review_iff check_bd2f37a387fe_43 e
example : tests check_bd2f37a387fe_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第四十五条（节选）　公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为者，应当坚持教育为主的原则，给予口头警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd2f37a387fe_45 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为者，", "本分句依上下文确定的适用主体", "", "坚持教育为主的原则，给予口头警告后放行", .duty⟩
theorem rule_bd2f37a387fe_45 (e : Evidence) :
    review check_bd2f37a387fe_45 e = outcome check_bd2f37a387fe_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_45.context = .yes ∧ e.party check_bd2f37a387fe_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_45.action = .yes ∧ qualification check_bd2f37a387fe_45 e = .yes :=
  review_iff check_bd2f37a387fe_45 e
example : tests check_bd2f37a387fe_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第二条（节选）　非物质文化遗产保护、保存应当注重其真实性、整体性和传承性，坚持保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_026da5afed9f_2 : Rule :=
  ⟨"非物质文化遗产保护、保存", "本分句依上下文确定的适用主体", "", "注重其真实性、整体性和传承性，坚持保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_026da5afed9f_2 (e : Evidence) :
    review check_026da5afed9f_2 e = outcome check_026da5afed9f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_026da5afed9f_2.context = .yes ∧ e.party check_026da5afed9f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_026da5afed9f_2.action = .yes ∧ qualification check_026da5afed9f_2 e = .yes :=
  review_iff check_026da5afed9f_2 e
example : tests check_026da5afed9f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十九条（节选）　司法机关办理未成年人犯罪案件，应当实行教育、感化、挽救方针，坚持教育为主、惩罚为辅的原则；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edab4d55ca21_19 : Rule :=
  ⟨"司法机关办理未成年人犯罪案件，", "本分句依上下文确定的适用主体", "", "实行教育、感化、挽救方针，坚持教育为主、惩罚为辅的原则", .duty⟩
theorem rule_edab4d55ca21_19 (e : Evidence) :
    review check_edab4d55ca21_19 e = outcome check_edab4d55ca21_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_edab4d55ca21_19.context = .yes ∧ e.party check_edab4d55ca21_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edab4d55ca21_19.action = .yes ∧ qualification check_edab4d55ca21_19 e = .yes :=
  review_iff check_edab4d55ca21_19 e
example : tests check_edab4d55ca21_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十三条（节选）　对预防未成年人犯罪工作有突出成绩的单位和个人，人民政府或者有关部门应当予以表彰、奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edab4d55ca21_23 : Rule :=
  ⟨"对预防未成年人犯罪工作有突出成绩的单位和个人", "人民政府或者有关部门", "", "予以表彰、奖励", .duty⟩
theorem rule_edab4d55ca21_23 (e : Evidence) :
    review check_edab4d55ca21_23 e = outcome check_edab4d55ca21_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_edab4d55ca21_23.context = .yes ∧ e.party check_edab4d55ca21_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edab4d55ca21_23.action = .yes ∧ qualification check_edab4d55ca21_23 e = .yes :=
  review_iff check_edab4d55ca21_23 e
example : tests check_edab4d55ca21_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第七条（节选）　操作过程和检测数据应当具有真实、完整、准确的记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6541e4dba106_7 : Rule :=
  ⟨"操作过程和检测数据", "本分句依上下文确定的适用主体", "", "具有真实、完整、准确的记录", .duty⟩
theorem rule_6541e4dba106_7 (e : Evidence) :
    review check_6541e4dba106_7 e = outcome check_6541e4dba106_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6541e4dba106_7.context = .yes ∧ e.party check_6541e4dba106_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6541e4dba106_7.action = .yes ∧ qualification check_6541e4dba106_7 e = .yes :=
  review_iff check_6541e4dba106_7 e
example : tests check_6541e4dba106_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十条（节选）　审计机关受委托对机关、群众团体、事业组织主要负责人任职期间其所在单位财政、财务收支真实性、合法性、效益性以及有关经济活动中应当负有的责任实施任期经济责任审计。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eea4adf1c38c_20 : Rule :=
  ⟨"审计机关受委托对机关、群众团体、事业组织主要负责人任职期间其所在单位财政、财务收支真实性、合法性、效益性以及有关经济活动中", "本分句依上下文确定的适用主体", "", "负有的责任实施任期经济责任审计", .duty⟩
theorem rule_eea4adf1c38c_20 (e : Evidence) :
    review check_eea4adf1c38c_20 e = outcome check_eea4adf1c38c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_eea4adf1c38c_20.context = .yes ∧ e.party check_eea4adf1c38c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eea4adf1c38c_20.action = .yes ∧ qualification check_eea4adf1c38c_20 e = .yes :=
  review_iff check_eea4adf1c38c_20 e
example : tests check_eea4adf1c38c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第二十一条（节选）　小型农田水利设施受法律保护，任何单位和个人有权检举危害小型农田水利设施的行为。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dfa1eef3b32_21 : Rule :=
  ⟨"小型农田水利设施受法律保护", "任何单位和个人", "", "检举危害小型农田水利设施的行为", .right⟩
theorem rule_1dfa1eef3b32_21 (e : Evidence) :
    review check_1dfa1eef3b32_21 e = outcome check_1dfa1eef3b32_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dfa1eef3b32_21.context = .yes ∧ e.party check_1dfa1eef3b32_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dfa1eef3b32_21.action = .yes ∧ qualification check_1dfa1eef3b32_21 e = .yes :=
  review_iff check_1dfa1eef3b32_21 e
example : tests check_1dfa1eef3b32_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十二条（节选）　对景区内的古树名木，应当登记造册，建立档案，严格保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7a7aa1d3ac1_12 : Rule :=
  ⟨"对景区内的古树名木，", "本分句依上下文确定的适用主体", "", "登记造册，建立档案，严格保护", .duty⟩
theorem rule_a7a7aa1d3ac1_12 (e : Evidence) :
    review check_a7a7aa1d3ac1_12 e = outcome check_a7a7aa1d3ac1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7a7aa1d3ac1_12.context = .yes ∧ e.party check_a7a7aa1d3ac1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7a7aa1d3ac1_12.action = .yes ∧ qualification check_a7a7aa1d3ac1_12 e = .yes :=
  review_iff check_a7a7aa1d3ac1_12 e
example : tests check_a7a7aa1d3ac1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十九条（节选）　依法征用、征收崀山风景名胜区内的林地及其他用地，或者有关建筑物、构筑物，应当依法给予补偿并合理安置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7a7aa1d3ac1_19 : Rule :=
  ⟨"依法征用、征收崀山风景名胜区内的林地及其他用地，或者有关建筑物、构筑物，", "本分句依上下文确定的适用主体", "依法", "给予补偿并合理安置", .duty⟩
theorem rule_a7a7aa1d3ac1_19 (e : Evidence) :
    review check_a7a7aa1d3ac1_19 e = outcome check_a7a7aa1d3ac1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7a7aa1d3ac1_19.context = .yes ∧ e.party check_a7a7aa1d3ac1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7a7aa1d3ac1_19.action = .yes ∧ qualification check_a7a7aa1d3ac1_19 e = .yes :=
  review_iff check_a7a7aa1d3ac1_19 e
example : tests check_a7a7aa1d3ac1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第九条（节选）　县级以上总工会、新就业形态平台企业以及关联企业依法建立的工会，应当重点加强对平台企业以及关联企业遵守劳动法律法规情况的监督，督促企业履行用工责任，与行业协会、平台企业以及关联企业或者企业代表组织就行业计件单价、订单分配、抽成比例、劳动定额、报酬支付办法、进入退出平台规则、工作时间、休息休假、劳动保障、奖惩制度等开展集体协商；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e849a244c811_9 : Rule :=
  ⟨"县级以上总工会、新就业形态平台企业以及关联企业依法建立的工会，", "本分句依上下文确定的适用主体", "", "重点加强对平台企业以及关联企业遵守劳动法律法规情况的监督，督促企业履行用工责任，与行业协会、平台企业以及关联企业或者企业代表组织就行业计件单价、订单分配、抽成比例、劳动定额、报酬支付办法、进入退出平台规则、工作时间、休息休假、劳动保障、奖惩制度等开展集体协商", .duty⟩
theorem rule_e849a244c811_9 (e : Evidence) :
    review check_e849a244c811_9 e = outcome check_e849a244c811_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e849a244c811_9.context = .yes ∧ e.party check_e849a244c811_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e849a244c811_9.action = .yes ∧ qualification check_e849a244c811_9 e = .yes :=
  review_iff check_e849a244c811_9 e
example : tests check_e849a244c811_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十三条（节选）　对建设工程项目重大危险源，施工单位应当在施工现场公示，并在相应部位设立警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7d028f60503_23 : Rule :=
  ⟨"对建设工程项目重大危险源", "施工单位", "", "在施工现场公示，并在相应部位设立警示标志", .duty⟩
theorem rule_c7d028f60503_23 (e : Evidence) :
    review check_c7d028f60503_23 e = outcome check_c7d028f60503_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7d028f60503_23.context = .yes ∧ e.party check_c7d028f60503_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7d028f60503_23.action = .yes ∧ qualification check_c7d028f60503_23 e = .yes :=
  review_iff check_c7d028f60503_23 e
example : tests check_c7d028f60503_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三条（节选）　促进开放型经济发展，应当贯彻新发展理念，服务和融入新发展格局，发挥“一带一部”区位优势，统筹开放与发展、改革、创新、安全的关系，坚持对内开放与对外开放、有效市场与有为政府相结合，营造市场化、法治化、国际化一流营商环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30369ea3c088_3 : Rule :=
  ⟨"促进开放型经济发展，", "本分句依上下文确定的适用主体", "", "贯彻新发展理念，服务和融入新发展格局，发挥“一带一部”区位优势，统筹开放与发展、改革、创新、安全的关系，坚持对内开放与对外开放、有效市场与有为政府相结合，营造市场化、法治化、国际化一流营商环境", .duty⟩
theorem rule_30369ea3c088_3 (e : Evidence) :
    review check_30369ea3c088_3 e = outcome check_30369ea3c088_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_30369ea3c088_3.context = .yes ∧ e.party check_30369ea3c088_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30369ea3c088_3.action = .yes ∧ qualification check_30369ea3c088_3 e = .yes :=
  review_iff check_30369ea3c088_3 e
example : tests check_30369ea3c088_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当按照县（市、区）人民政府兵役机关的要求，申报本单位适龄男性公民人数，组织本单位适龄男性公民进行兵役登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aee67845f267_11 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织，", "本分句依上下文确定的适用主体", "", "按照县（市、区）人民政府兵役机关的要求，申报本单位适龄男性公民人数，组织本单位适龄男性公民进行兵役登记", .duty⟩
theorem rule_aee67845f267_11 (e : Evidence) :
    review check_aee67845f267_11 e = outcome check_aee67845f267_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_aee67845f267_11.context = .yes ∧ e.party check_aee67845f267_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aee67845f267_11.action = .yes ∧ qualification check_aee67845f267_11 e = .yes :=
  review_iff check_aee67845f267_11 e
example : tests check_aee67845f267_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十四条（节选）　县（市、区）人民政府征兵办公室和基层单位应当加强对预征对象的管理、教育和考察，了解掌握其基本情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aee67845f267_14 : Rule :=
  ⟨"县（市、区）人民政府征兵办公室和基层单位", "县（市、区）人民政府征兵办公室和基层单位", "", "加强对预征对象的管理、教育和考察，了解掌握其基本情况", .duty⟩
theorem rule_aee67845f267_14 (e : Evidence) :
    review check_aee67845f267_14 e = outcome check_aee67845f267_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aee67845f267_14.context = .yes ∧ e.party check_aee67845f267_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aee67845f267_14.action = .yes ∧ qualification check_aee67845f267_14 e = .yes :=
  review_iff check_aee67845f267_14 e
example : tests check_aee67845f267_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第七条（节选）　辖有民族乡和散居少数民族人口较多的县（市、区）人民代表大会常务委员会和人民政府组成人员中应当有少数民族公民。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f3a8252a692_7 : Rule :=
  ⟨"辖有民族乡和散居少数民族人口较多的县（市、区）人民代表大会常务委员会和人民政府组成人员中", "本分句依上下文确定的适用主体", "", "有少数民族公民", .duty⟩
theorem rule_1f3a8252a692_7 (e : Evidence) :
    review check_1f3a8252a692_7 e = outcome check_1f3a8252a692_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f3a8252a692_7.context = .yes ∧ e.party check_1f3a8252a692_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f3a8252a692_7.action = .yes ∧ qualification check_1f3a8252a692_7 e = .yes :=
  review_iff check_1f3a8252a692_7 e
example : tests check_1f3a8252a692_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第三十二条（节选）　省人民政府及其数据、发展和改革、工业和信息化、科学技术等有关部门应当完善数据产业技术创新体系和共性基础技术供给体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_466adab482f1_32 : Rule :=
  ⟨"省人民政府及其数据、发展和改革、工业和信息化、科学技术等有关部门", "省人民政府及其数据、发展和改革、工业和信息化、科学技术等有关部门", "", "完善数据产业技术创新体系和共性基础技术供给体系", .duty⟩
theorem rule_466adab482f1_32 (e : Evidence) :
    review check_466adab482f1_32 e = outcome check_466adab482f1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_466adab482f1_32.context = .yes ∧ e.party check_466adab482f1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_466adab482f1_32.action = .yes ∧ qualification check_466adab482f1_32 e = .yes :=
  review_iff check_466adab482f1_32 e
example : tests check_466adab482f1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第三条（节选）　省人民政府应当对民族自治地方和重点林区的林业生产给予重点扶持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd04f3864540_3 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "对民族自治地方和重点林区的林业生产给予重点扶持", .duty⟩
theorem rule_fd04f3864540_3 (e : Evidence) :
    review check_fd04f3864540_3 e = outcome check_fd04f3864540_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd04f3864540_3.context = .yes ∧ e.party check_fd04f3864540_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd04f3864540_3.action = .yes ∧ qualification check_fd04f3864540_3 e = .yes :=
  review_iff check_fd04f3864540_3 e
example : tests check_fd04f3864540_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第十九条（节选）　重大农业生物灾害灾区内的农业生产经营者，应当按照当地人民政府及农业农村主管部门的要求采取有效措施，控制、消除灾害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b05063f65c1_19 : Rule :=
  ⟨"重大农业生物灾害灾区内的农业生产经营者，", "本分句依上下文确定的适用主体", "", "按照当地人民政府及农业农村主管部门的要求采取有效措施，控制、消除灾害", .duty⟩
theorem rule_3b05063f65c1_19 (e : Evidence) :
    review check_3b05063f65c1_19 e = outcome check_3b05063f65c1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b05063f65c1_19.context = .yes ∧ e.party check_3b05063f65c1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b05063f65c1_19.action = .yes ∧ qualification check_3b05063f65c1_19 e = .yes :=
  review_iff check_3b05063f65c1_19 e
example : tests check_3b05063f65c1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第二十一条（节选）　人民政府及有关部门为控制重大农业生物灾害组织实施的植物保护行为，给农业生产经营者或者其他单位、个人造成损失的，应当依法给予补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b05063f65c1_21 : Rule :=
  ⟨"人民政府及有关部门为控制重大农业生物灾害组织实施的植物保护行为，给农业生产经营者或者其他单位、个人造成损失的，", "本分句依上下文确定的适用主体", "依法", "给予补偿", .duty⟩
theorem rule_3b05063f65c1_21 (e : Evidence) :
    review check_3b05063f65c1_21 e = outcome check_3b05063f65c1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b05063f65c1_21.context = .yes ∧ e.party check_3b05063f65c1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b05063f65c1_21.action = .yes ∧ qualification check_3b05063f65c1_21 e = .yes :=
  review_iff check_3b05063f65c1_21 e
example : tests check_3b05063f65c1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第六条（节选）　张家界国家森林公园除业务上受上级林业行政管理部门领导外，必须服从区人民政府对武陵源世界自然遗产保护的统一规划和管理，依法做好张家界国家森林公园范围内的保护管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74947b0dd3d5_6 : Rule :=
  ⟨"张家界国家森林公园除业务上受上级林业行政管理部门领导外，", "本分句依上下文确定的适用主体", "", "服从区人民政府对武陵源世界自然遗产保护的统一规划和管理，依法做好张家界国家森林公园范围内的保护管理工作", .duty⟩
theorem rule_74947b0dd3d5_6 (e : Evidence) :
    review check_74947b0dd3d5_6 e = outcome check_74947b0dd3d5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_6.context = .yes ∧ e.party check_74947b0dd3d5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_6.action = .yes ∧ qualification check_74947b0dd3d5_6 e = .yes :=
  review_iff check_74947b0dd3d5_6 e
example : tests check_74947b0dd3d5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十三条（节选）　在保护区和建设区内，除抢修、抢险作业和确需连续施工经区人民政府生态环境主管部门批准的外，不得在夜间二十二时至次日六时进行产生环境噪声污染的建筑施工作业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74947b0dd3d5_23 : Rule :=
  ⟨"在保护区和建设区内，除抢修、抢险作业和确需连续施工经区人民政府生态环境主管部门批准的外，", "本分句依上下文确定的适用主体", "", "在夜间二十二时至次日六时进行产生环境噪声污染的建筑施工作业", .ban⟩
theorem rule_74947b0dd3d5_23 (e : Evidence) :
    review check_74947b0dd3d5_23 e = outcome check_74947b0dd3d5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_23.context = .yes ∧ e.party check_74947b0dd3d5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_23.action = .yes ∧ qualification check_74947b0dd3d5_23 e = .yes :=
  review_iff check_74947b0dd3d5_23 e
example : tests check_74947b0dd3d5_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第四条（节选）　机场管理应当遵循统一、安全、高效、规范的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98fe292538e0_4 : Rule :=
  ⟨"机场管理", "机场管理", "", "遵循统一、安全、高效、规范的原则", .duty⟩
theorem rule_98fe292538e0_4 (e : Evidence) :
    review check_98fe292538e0_4 e = outcome check_98fe292538e0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_98fe292538e0_4.context = .yes ∧ e.party check_98fe292538e0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98fe292538e0_4.action = .yes ∧ qualification check_98fe292538e0_4 e = .yes :=
  review_iff check_98fe292538e0_4 e
example : tests check_98fe292538e0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十条（节选）　对影响飞行安全的行为，机场管理机构应当予以劝阻，并报地区民用航空管理机构和机场所在地县级以上人民政府有关主管部门依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98fe292538e0_10 : Rule :=
  ⟨"对影响飞行安全的行为", "机场管理机构", "", "予以劝阻，并报地区民用航空管理机构和机场所在地县级以上人民政府有关主管部门依法处理", .duty⟩
theorem rule_98fe292538e0_10 (e : Evidence) :
    review check_98fe292538e0_10 e = outcome check_98fe292538e0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_98fe292538e0_10.context = .yes ∧ e.party check_98fe292538e0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98fe292538e0_10.action = .yes ∧ qualification check_98fe292538e0_10 e = .yes :=
  review_iff check_98fe292538e0_10 e
example : tests check_98fe292538e0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十六条（节选）　水能资源开发利用项目的经营者应当服从县级以上人民政府对水资源的统一配置，保证上下游生活、生产、生态基本用水流量和用水安全；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f565fc4ebdf5_16 : Rule :=
  ⟨"水能资源开发利用项目的经营者", "水能资源开发利用项目的经营者", "", "服从县级以上人民政府对水资源的统一配置，保证上下游生活、生产、生态基本用水流量和用水安全", .duty⟩
theorem rule_f565fc4ebdf5_16 (e : Evidence) :
    review check_f565fc4ebdf5_16 e = outcome check_f565fc4ebdf5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f565fc4ebdf5_16.context = .yes ∧ e.party check_f565fc4ebdf5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f565fc4ebdf5_16.action = .yes ∧ qualification check_f565fc4ebdf5_16 e = .yes :=
  review_iff check_f565fc4ebdf5_16 e
example : tests check_f565fc4ebdf5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十四条（节选）　受援人就法律援助事项申请公证、司法鉴定的，公证机构、司法鉴定机构应当缓收、减收或者免收公证、鉴定费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_750fb3fb3356_24 : Rule :=
  ⟨"受援人就法律援助事项申请公证、司法鉴定的", "公证机构、司法鉴定机构", "", "缓收、减收或者免收公证、鉴定费用", .duty⟩
theorem rule_750fb3fb3356_24 (e : Evidence) :
    review check_750fb3fb3356_24 e = outcome check_750fb3fb3356_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_750fb3fb3356_24.context = .yes ∧ e.party check_750fb3fb3356_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750fb3fb3356_24.action = .yes ∧ qualification check_750fb3fb3356_24 e = .yes :=
  review_iff check_750fb3fb3356_24 e
example : tests check_750fb3fb3356_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第八条（节选）　省人民政府生态环境主管部门应当会同水行政主管部门，建立洞庭湖水质水量动态监测预警体系和信息平台，统一监测标准和方法、统一布设监测站点和网络、统一发布监测预警信息，实现监测信息共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5d34d1941fb_8 : Rule :=
  ⟨"省人民政府生态环境主管部门", "省人民政府生态环境主管部门", "", "会同水行政主管部门，建立洞庭湖水质水量动态监测预警体系和信息平台，统一监测标准和方法、统一布设监测站点和网络、统一发布监测预警信息，实现监测信息共享", .duty⟩
theorem rule_d5d34d1941fb_8 (e : Evidence) :
    review check_d5d34d1941fb_8 e = outcome check_d5d34d1941fb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5d34d1941fb_8.context = .yes ∧ e.party check_d5d34d1941fb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5d34d1941fb_8.action = .yes ∧ qualification check_d5d34d1941fb_8 e = .yes :=
  review_iff check_d5d34d1941fb_8 e
example : tests check_d5d34d1941fb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十五条（节选）　湖区市、县（市、区）人民政府应当因地制宜设置农（兽）药包装、化肥包装、农用残膜等农业废弃物回收点和贮存站，健全回收、贮存、运输、处置和综合利用机制和网络，实施集中无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5d34d1941fb_25 : Rule :=
  ⟨"湖区市、县（市、区）人民政府", "湖区市、县（市、区）人民政府", "", "因地制宜设置农（兽）药包装、化肥包装、农用残膜等农业废弃物回收点和贮存站，健全回收、贮存、运输、处置和综合利用机制和网络，实施集中无害化处理", .duty⟩
theorem rule_d5d34d1941fb_25 (e : Evidence) :
    review check_d5d34d1941fb_25 e = outcome check_d5d34d1941fb_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5d34d1941fb_25.context = .yes ∧ e.party check_d5d34d1941fb_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5d34d1941fb_25.action = .yes ∧ qualification check_d5d34d1941fb_25 e = .yes :=
  review_iff check_d5d34d1941fb_25 e
example : tests check_d5d34d1941fb_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十一条（节选）　省、洞庭湖区设区的市和县（市、区）人民政府农业农村管理部门应当会同水行政主管部门，根据省人民政府批准的《湖南省水功能区划》划定养殖水域，报同级人民政府批准后向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef5783cf724e_11 : Rule :=
  ⟨"省、洞庭湖区设区的市和县（市、区）人民政府农业农村管理部门", "省、洞庭湖区设区的市和县（市、区）人民政府农业农村管理部门", "", "会同水行政主管部门，根据省人民政府批准的《湖南省水功能区划》划定养殖水域，报同级人民政府批准后向社会公布", .duty⟩
theorem rule_ef5783cf724e_11 (e : Evidence) :
    review check_ef5783cf724e_11 e = outcome check_ef5783cf724e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef5783cf724e_11.context = .yes ∧ e.party check_ef5783cf724e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef5783cf724e_11.action = .yes ∧ qualification check_ef5783cf724e_11 e = .yes :=
  review_iff check_ef5783cf724e_11 e
example : tests check_ef5783cf724e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十二条（节选）　经营者出售商品或者提供服务，应当按照国家有关规定或者商业惯例向消费者出具发票或者其他凭证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9719d3949c56_22 : Rule :=
  ⟨"经营者出售商品或者提供服务，", "本分句依上下文确定的适用主体", "", "按照国家有关规定或者商业惯例向消费者出具发票或者其他凭证", .duty⟩
theorem rule_9719d3949c56_22 (e : Evidence) :
    review check_9719d3949c56_22 e = outcome check_9719d3949c56_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9719d3949c56_22.context = .yes ∧ e.party check_9719d3949c56_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9719d3949c56_22.action = .yes ∧ qualification check_9719d3949c56_22 e = .yes :=
  review_iff check_9719d3949c56_22 e
example : tests check_9719d3949c56_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十六条（节选）　销售水生动物苗种，必须保质保量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_120c656d809b_16 : Rule :=
  ⟨"销售水生动物苗种，", "本分句依上下文确定的适用主体", "", "保质保量", .duty⟩
theorem rule_120c656d809b_16 (e : Evidence) :
    review check_120c656d809b_16 e = outcome check_120c656d809b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_120c656d809b_16.context = .yes ∧ e.party check_120c656d809b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_120c656d809b_16.action = .yes ∧ qualification check_120c656d809b_16 e = .yes :=
  review_iff check_120c656d809b_16 e
example : tests check_120c656d809b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十四条（节选）　县（市、区）人民政府应当增加资金投入，统筹建设城乡生活垃圾分类投放、分类收集、分类运输、分类处置设施，组织对生活垃圾的分类管理、回收利用和无害化集中处置，逐步推广回收利用、焚烧发电、生物处理等资源化利用方式，提高生活垃圾的资源化利用率和无害化处理率，促进生活垃圾减量化、资源化和无害化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42e9a6b7bb1e_24 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "增加资金投入，统筹建设城乡生活垃圾分类投放、分类收集、分类运输、分类处置设施，组织对生活垃圾的分类管理、回收利用和无害化集中处置，逐步推广回收利用、焚烧发电、生物处理等资源化利用方式，提高生活垃圾的资源化利用率和无害化处理率，促进生活垃圾减量化、资源化和无害化", .duty⟩
theorem rule_42e9a6b7bb1e_24 (e : Evidence) :
    review check_42e9a6b7bb1e_24 e = outcome check_42e9a6b7bb1e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_42e9a6b7bb1e_24.context = .yes ∧ e.party check_42e9a6b7bb1e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42e9a6b7bb1e_24.action = .yes ∧ qualification check_42e9a6b7bb1e_24 e = .yes :=
  review_iff check_42e9a6b7bb1e_24 e
example : tests check_42e9a6b7bb1e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第二十五条（节选）　县级以上人民政府农业农村、林业主管部门或者人民政府确定的其他部门应当加强优良植物新品种的保护，依法查处假冒授权品种和侵犯植物新品种权违法行为，依申请调解侵权纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e35dfb48d30c_25 : Rule :=
  ⟨"县级以上人民政府农业农村、林业主管部门或者人民政府确定的其他部门", "县级以上人民政府农业农村、林业主管部门或者人民政府确定的其他部门", "", "加强优良植物新品种的保护，依法查处假冒授权品种和侵犯植物新品种权违法行为，依申请调解侵权纠纷", .duty⟩
theorem rule_e35dfb48d30c_25 (e : Evidence) :
    review check_e35dfb48d30c_25 e = outcome check_e35dfb48d30c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e35dfb48d30c_25.context = .yes ∧ e.party check_e35dfb48d30c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e35dfb48d30c_25.action = .yes ∧ qualification check_e35dfb48d30c_25 e = .yes :=
  review_iff check_e35dfb48d30c_25 e
example : tests check_e35dfb48d30c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十一条（节选）　对专业技术性强的知识产权案件，人民法院、人民检察院、公安机关、负有知识产权管理职责的部门可以选聘相关专业技术人员担任技术调查官，提出技术调查意见；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e35dfb48d30c_31 : Rule :=
  ⟨"对专业技术性强的知识产权案件", "人民法院、人民检察院、公安机关、负有知识产权管理职责的部门", "", "选聘相关专业技术人员担任技术调查官，提出技术调查意见", .choice⟩
theorem rule_e35dfb48d30c_31 (e : Evidence) :
    review check_e35dfb48d30c_31 e = outcome check_e35dfb48d30c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e35dfb48d30c_31.context = .yes ∧ e.party check_e35dfb48d30c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e35dfb48d30c_31.action = .yes ∧ qualification check_e35dfb48d30c_31 e = .yes :=
  review_iff check_e35dfb48d30c_31 e
example : tests check_e35dfb48d30c_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第三条（节选）　社会治安综合治理应当动员和组织全社会力量，运用政治、法律、行政、经济、文化、教育等多种手段，预防和惩治违法犯罪，保障社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_786122e6c2d3_3 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "动员和组织全社会力量，运用政治、法律、行政、经济、文化、教育等多种手段，预防和惩治违法犯罪，保障社会稳定", .duty⟩
theorem rule_786122e6c2d3_3 (e : Evidence) :
    review check_786122e6c2d3_3 e = outcome check_786122e6c2d3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_3.context = .yes ∧ e.party check_786122e6c2d3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_3.action = .yes ∧ qualification check_786122e6c2d3_3 e = .yes :=
  review_iff check_786122e6c2d3_3 e
example : tests check_786122e6c2d3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十六条（节选）　公安、文化和旅游、新闻出版、广播电视、市场监督管理等部门应当根据各自职责，密切配合，加强重点单位、特种行业、公共娱乐场所、集贸市场的管理，建立健全管理制度，预防和依法查处各种违法犯罪活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_786122e6c2d3_16 : Rule :=
  ⟨"公安、文化和旅游、新闻出版、广播电视、市场监督管理等部门", "公安、文化和旅游、新闻出版、广播电视、市场监督管理等部门", "", "根据各自职责，密切配合，加强重点单位、特种行业、公共娱乐场所、集贸市场的管理，建立健全管理制度，预防和依法查处各种违法犯罪活动", .duty⟩
theorem rule_786122e6c2d3_16 (e : Evidence) :
    review check_786122e6c2d3_16 e = outcome check_786122e6c2d3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_16.context = .yes ∧ e.party check_786122e6c2d3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_16.action = .yes ∧ qualification check_786122e6c2d3_16 e = .yes :=
  review_iff check_786122e6c2d3_16 e
example : tests check_786122e6c2d3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十八条（节选）　有关部门应当在一个月内向同级社会治安综合治理主管部门报告调查处理情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_786122e6c2d3_28 : Rule :=
  ⟨"有关部门", "有关部门", "", "在一个月内向同级社会治安综合治理主管部门报告调查处理情况", .duty⟩
theorem rule_786122e6c2d3_28 (e : Evidence) :
    review check_786122e6c2d3_28 e = outcome check_786122e6c2d3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_28.context = .yes ∧ e.party check_786122e6c2d3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_28.action = .yes ∧ qualification check_786122e6c2d3_28 e = .yes :=
  review_iff check_786122e6c2d3_28 e
example : tests check_786122e6c2d3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文节选
第二条（节选）　新建住宅区应当按照不少于建设工程规划许可证载明的住宅总建筑面积的千分之三标准配建社区养老服务设施，且单处设施建筑面积不少于三百平方米。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_996f82d39fbe_2 : Rule :=
  ⟨"新建住宅区", "本分句依上下文确定的适用主体", "", "按照不少于建设工程规划许可证载明的住宅总建筑面积的千分之三标准配建社区养老服务设施，且单处设施建筑面积不少于三百平方米", .duty⟩
theorem rule_996f82d39fbe_2 (e : Evidence) :
    review check_996f82d39fbe_2 e = outcome check_996f82d39fbe_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_996f82d39fbe_2.context = .yes ∧ e.party check_996f82d39fbe_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_996f82d39fbe_2.action = .yes ∧ qualification check_996f82d39fbe_2 e = .yes :=
  review_iff check_996f82d39fbe_2 e
example : tests check_996f82d39fbe_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十九条（节选）　县级以上人民政府应当制定和实施重大农业科学技术创新和推广计划，加强农业科学技术研究开发平台建设，完善现代农业产业技术体系，建立健全农科教紧密结合、协调发展的机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93489db5f353_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定和实施重大农业科学技术创新和推广计划，加强农业科学技术研究开发平台建设，完善现代农业产业技术体系，建立健全农科教紧密结合、协调发展的机制", .duty⟩
theorem rule_93489db5f353_19 (e : Evidence) :
    review check_93489db5f353_19 e = outcome check_93489db5f353_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_93489db5f353_19.context = .yes ∧ e.party check_93489db5f353_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93489db5f353_19.action = .yes ∧ qualification check_93489db5f353_19 e = .yes :=
  review_iff check_93489db5f353_19 e
example : tests check_93489db5f353_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
