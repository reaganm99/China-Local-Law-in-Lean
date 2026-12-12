import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第七条（节选）　乡镇人民代表大会依法行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规，以及上级人民代表大会及其常务委员会决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举乡镇人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民政府的工作报告；（九）听取和审议乡镇人民代表大会主席团的工作报告；（十）撤销乡镇人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_adb3eff7335a_7 : Rule := ⟨.power, "乡镇人民代表大会依法行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、地方性法规，以及上级人民代表大会及其常务委员会决议的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举乡镇人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府的工作报告", "听取和审议乡镇人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_adb3eff7335a_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_adb3eff7335a_7.items[k]? = some s) (a : eligible e s) :
    review check_adb3eff7335a_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_adb3eff7335a_7 e k s h a
example : tests check_adb3eff7335a_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十三条（节选）　乡镇人民代表大会会议举行前，主席团应当做好下列准备工作：（一）提出会议议程草案；（二）提出主席团名单草案；（三）提出议案审查委员会、预算审查委员会名单草案；（四）决定会议列席人员名单或者范围；（五）确认新当选或者补选代表的代表资格；（六）提出主席团的工作报告；（七）会议的其他准备工作。
清单义务适用
-/
def check_adb3eff7335a_13 : Rule := ⟨.duty, "乡镇人民代表大会会议举行前，主席团应当做好下列准备工作：", ["提出会议议程草案", "提出主席团名单草案", "提出议案审查委员会、预算审查委员会名单草案", "决定会议列席人员名单或者范围", "确认新当选或者补选代表的代表资格", "提出主席团的工作报告", "会议的其他准备工作"]⟩
theorem rule_adb3eff7335a_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_adb3eff7335a_13.items[k]? = some s) (a : eligible e s) :
    review check_adb3eff7335a_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_adb3eff7335a_13 e k s h a
example : tests check_adb3eff7335a_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第三十七条（节选）　对需要重点办理的建议、批评和意见，承办单位应当做好下列工作：（一）主要负责人或者分管负责人负责研究办理，加强组织协调，提高办理实效；（二）通过召开座谈会、邀请代表参加调研等形式，面对面听取代表意见，共同推动问题解决，并可以邀请负责督办的省人民代表大会专门委员会、常务委员会工作机构和办事机构参加。
清单义务适用
-/
def check_3cdd77cc9c63_37 : Rule := ⟨.duty, "对需要重点办理的建议、批评和意见，承办单位应当做好下列工作：", ["主要负责人或者分管负责人负责研究办理，加强组织协调，提高办理实效", "通过召开座谈会、邀请代表参加调研等形式，面对面听取代表意见，共同推动问题解决，并可以邀请负责督办的省人民代表大会专门委员会、常务委员会工作机构和办事机构参加"]⟩
theorem rule_3cdd77cc9c63_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_3cdd77cc9c63_37.items[k]? = some s) (a : eligible e s) :
    review check_3cdd77cc9c63_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3cdd77cc9c63_37 e k s h a
example : tests check_3cdd77cc9c63_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四十条（节选）　对需要重点督办的建议、批评和意见，督办机构应当做好下列工作：（一）加强对重点督办的建议、批评和意见办理工作的统筹协调；（二）发挥专业优势，通过开展专题调研、视察、执法检查、召开督办会议等形式，实行负责人与代表面对面沟通，听取承办单位关于办理工作情况的汇报和代表对办理工作的意见；（三）办理工作中的重要情况和重大问题，及时向省人民代表大会常务委员会主任会议报告；（四）对重点督办的建议、批评和意见办理工作情况进行综合分析，对需要进一步跟踪落实的，交由相关承办单位做好滚动办理工作。
清单义务适用
-/
def check_3cdd77cc9c63_40 : Rule := ⟨.duty, "对需要重点督办的建议、批评和意见，督办机构应当做好下列工作：", ["加强对重点督办的建议、批评和意见办理工作的统筹协调", "发挥专业优势，通过开展专题调研、视察、执法检查、召开督办会议等形式，实行负责人与代表面对面沟通，听取承办单位关于办理工作情况的汇报和代表对办理工作的意见", "办理工作中的重要情况和重大问题，及时向省人民代表大会常务委员会主任会议报告", "对重点督办的建议、批评和意见办理工作情况进行综合分析，对需要进一步跟踪落实的，交由相关承办单位做好滚动办理工作"]⟩
theorem rule_3cdd77cc9c63_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_3cdd77cc9c63_40.items[k]? = some s) (a : eligible e s) :
    review check_3cdd77cc9c63_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3cdd77cc9c63_40 e k s h a
example : tests check_3cdd77cc9c63_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第九条（节选）　代表大会会议举行前，常务委员会应当做好下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议的人员名单或者范围；（四）确认新当选代表的代表资格；（五）提出常务委员会工作报告；（六）会议的其他准备工作。
清单义务适用
-/
def check_0e2a86c0d302_9 : Rule := ⟨.duty, "代表大会会议举行前，常务委员会应当做好下列准备工作：", ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议的人员名单或者范围", "确认新当选代表的代表资格", "提出常务委员会工作报告", "会议的其他准备工作"]⟩
theorem rule_0e2a86c0d302_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_0e2a86c0d302_9.items[k]? = some s) (a : eligible e s) :
    review check_0e2a86c0d302_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0e2a86c0d302_9 e k s h a
example : tests check_0e2a86c0d302_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第七条（节选）　社科联或者其他承担哲学社会科学普及工作的机构在哲学社会科学普及中负责下列工作：（一）参与制定、推动落实哲学社会科学普及规划；（二）提出哲学社会科学普及工作建议；（三）组织和推动哲学社会科学普及方面的学术研究和成果奖励；（四）开展哲学社会科学普及的交流与合作；（五）建立并组织实施公民哲学社会科学素养评估制度；（六）建立和完善哲学社会科学普及基地建设标准和管理制度；（七）哲学社会科学普及的其他工作。
清单职责适用
-/
def check_2ea40d7bdc68_7 : Rule := ⟨.responsibility, "社科联或者其他承担哲学社会科学普及工作的机构在哲学社会科学普及中负责下列工作：", ["参与制定、推动落实哲学社会科学普及规划", "提出哲学社会科学普及工作建议", "组织和推动哲学社会科学普及方面的学术研究和成果奖励", "开展哲学社会科学普及的交流与合作", "建立并组织实施公民哲学社会科学素养评估制度", "建立和完善哲学社会科学普及基地建设标准和管理制度", "哲学社会科学普及的其他工作"]⟩
theorem rule_2ea40d7bdc68_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ea40d7bdc68_7.items[k]? = some s) (a : eligible e s) :
    review check_2ea40d7bdc68_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_2ea40d7bdc68_7 e k s h a
example : tests check_2ea40d7bdc68_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十条（节选）　哲学社会科学普及可以采取以下形式：（一）利用报刊、广播、电视和新媒体等传播哲学社会科学知识；（二）编写、制作、出版哲学社会科学普及读物和音像、电子出版物；（三）制作、发布哲学社会科学普及宣传产品和公益广告；（四）利用场馆、常设展厅等公共场所和历史人文资源，建立哲学社会科学普及基地；（五）举办哲学社会科学讲座、论坛、研讨会、座谈会，组织宣讲、咨询、展览、演出和各类知识竞赛等；（六）哲学社会科学普及的其他形式。
清单许可适用
-/
def check_2ea40d7bdc68_10 : Rule := ⟨.option, "哲学社会科学普及可以采取以下形式：", ["利用报刊、广播、电视和新媒体等传播哲学社会科学知识", "编写、制作、出版哲学社会科学普及读物和音像、电子出版物", "制作、发布哲学社会科学普及宣传产品和公益广告", "利用场馆、常设展厅等公共场所和历史人文资源，建立哲学社会科学普及基地", "举办哲学社会科学讲座、论坛、研讨会、座谈会，组织宣讲、咨询、展览、演出和各类知识竞赛等", "哲学社会科学普及的其他形式"]⟩
theorem rule_2ea40d7bdc68_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ea40d7bdc68_10.items[k]? = some s) (a : eligible e s) :
    review check_2ea40d7bdc68_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_2ea40d7bdc68_10 e k s h a
example : tests check_2ea40d7bdc68_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第五十七条（节选）　县级以上人民政府应急管理部门应当履行下列综合监督管理职责：（一）分析安全生产形势，定期向同级人民政府报告安全生产工作，提出安全生产工作的意见和建议；（二）指导、协调和监督同级人民政府有关部门、下级人民政府履行安全生产监督管理职责；（三）实施同级人民政府对有关部门、下级人民政府的安全生产巡查和目标责任考核；（四）根据授权组织事故调查，负责事故报告、统计分析和安全生产信息发布工作；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_d5ea0dcba52e_57 : Rule := ⟨.duty, "县级以上人民政府应急管理部门应当履行下列综合监督管理职责：", ["分析安全生产形势，定期向同级人民政府报告安全生产工作，提出安全生产工作的意见和建议", "指导、协调和监督同级人民政府有关部门、下级人民政府履行安全生产监督管理职责", "实施同级人民政府对有关部门、下级人民政府的安全生产巡查和目标责任考核", "根据授权组织事故调查，负责事故报告、统计分析和安全生产信息发布工作", "法律、法规规定的其他职责"]⟩
theorem rule_d5ea0dcba52e_57 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5ea0dcba52e_57.items[k]? = some s) (a : eligible e s) :
    review check_d5ea0dcba52e_57 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d5ea0dcba52e_57 e k s h a
example : tests check_d5ea0dcba52e_57 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第八条（节选）　各级国家农业技术推广机构属于公共服务机构，除《中华人民共和国农业技术推广法》规定的职责外，还应当履行下列公益性职责：（一）宣传贯彻相关法律、法规；（二）参与构建农业技术推广应用新场景；（三）参与有关农业先进适用技术的审定；（四）管理农业技术推广基础设施。
清单义务适用
-/
def check_fee73ff7866d_8 : Rule := ⟨.duty, "各级国家农业技术推广机构属于公共服务机构，除《中华人民共和国农业技术推广法》规定的职责外，还应当履行下列公益性职责：", ["宣传贯彻相关法律、法规", "参与构建农业技术推广应用新场景", "参与有关农业先进适用技术的审定", "管理农业技术推广基础设施"]⟩
theorem rule_fee73ff7866d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_fee73ff7866d_8.items[k]? = some s) (a : eligible e s) :
    review check_fee73ff7866d_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fee73ff7866d_8 e k s h a
example : tests check_fee73ff7866d_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第十一条（节选）　村民会议行使下列职权：（一）选举、罢免村民委员会成员；（二）制定、修改村民自治章程、村规民约；（三）审议本村经济和社会发展规划、年度计划；（四）审议村民委员会财务收支、村务公开等情况的报告；（五）审议村民委员会的年度工作报告；（六）评议村民委员会成员、村务监督委员会成员的工作；（七）决定村民代表会议设立、村民代表推选办法、向村民代表会议授权事项；（八）撤销或者变更村民代表会议的不适当的决定；（九）撤销或者变更村民委员会的不适当的决定；（十）法律规定的其他职权。
清单职权适用
-/
def check_496b186005d9_11 : Rule := ⟨.power, "村民会议行使下列职权：", ["选举、罢免村民委员会成员", "制定、修改村民自治章程、村规民约", "审议本村经济和社会发展规划、年度计划", "审议村民委员会财务收支、村务公开等情况的报告", "审议村民委员会的年度工作报告", "评议村民委员会成员、村务监督委员会成员的工作", "决定村民代表会议设立、村民代表推选办法、向村民代表会议授权事项", "撤销或者变更村民代表会议的不适当的决定", "撤销或者变更村民委员会的不适当的决定", "法律规定的其他职权"]⟩
theorem rule_496b186005d9_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_496b186005d9_11.items[k]? = some s) (a : eligible e s) :
    review check_496b186005d9_11 e (k+1) = resolve .power (e.acted s) :=
  applicable check_496b186005d9_11 e k s h a
example : tests check_496b186005d9_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第三十七条（节选）　六十五周岁以上的老年人享受下列优待：（一）免费进入旅游景区；（二）免收普通门诊挂号费；（三）免费乘坐市内公共汽（电）车和市内轨道交通，具体办法由设区的市人民政府制定。
清单权利适用
-/
def check_d192356ce639_37 : Rule := ⟨.right, "六十五周岁以上的老年人享受下列优待：", ["免费进入旅游景区", "免收普通门诊挂号费", "免费乘坐市内公共汽（电）车和市内轨道交通，具体办法由设区的市人民政府制定"]⟩
theorem rule_d192356ce639_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_d192356ce639_37.items[k]? = some s) (a : eligible e s) :
    review check_d192356ce639_37 e (k+1) = resolve .right (e.acted s) :=
  applicable check_d192356ce639_37 e k s h a
example : tests check_d192356ce639_37 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第十二条（节选）　申请批准泉域水资源影响评价报告应当提交下列材料：（一）申请书；（二）建设项目泉域水资源影响评价报告。
清单义务适用
-/
def check_24e5e4512db4_12 : Rule := ⟨.duty, "申请批准泉域水资源影响评价报告应当提交下列材料：", ["申请书", "建设项目泉域水资源影响评价报告"]⟩
theorem rule_24e5e4512db4_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_24e5e4512db4_12.items[k]? = some s) (a : eligible e s) :
    review check_24e5e4512db4_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_24e5e4512db4_12 e k s h a
example : tests check_24e5e4512db4_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十三条（节选）　互联网租赁电动自行车运营企业应当履行下列安全管理义务：（一）投放符合国家标准的电动自行车；（二）随车配备符合国家标准的乘员头盔；（三）运用信息技术手段合理设置电子围栏，规范乘员头盔的佩戴和车辆停放，通过客户端告知承租人不按规定驾驶、停放的违法、违约责任；（四）对投放的车辆进行管理、维护，及时平衡区域车辆供给，清理占用盲道、车行道、消防通道、绿化带的车辆；（五）规范车辆集中充换电设施的使用、管理；（六）如实记录并向有关主管部门提供为核实道路交通安全违法行为、交通事故所需的车辆行驶数据；（七）法律、法规规定的其他安全管理义务。
清单义务适用
-/
def check_dadaa28b07cc_33 : Rule := ⟨.duty, "互联网租赁电动自行车运营企业应当履行下列安全管理义务：", ["投放符合国家标准的电动自行车", "随车配备符合国家标准的乘员头盔", "运用信息技术手段合理设置电子围栏，规范乘员头盔的佩戴和车辆停放，通过客户端告知承租人不按规定驾驶、停放的违法、违约责任", "对投放的车辆进行管理、维护，及时平衡区域车辆供给，清理占用盲道、车行道、消防通道、绿化带的车辆", "规范车辆集中充换电设施的使用、管理", "如实记录并向有关主管部门提供为核实道路交通安全违法行为、交通事故所需的车辆行驶数据", "法律、法规规定的其他安全管理义务"]⟩
theorem rule_dadaa28b07cc_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_dadaa28b07cc_33.items[k]? = some s) (a : eligible e s) :
    review check_dadaa28b07cc_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dadaa28b07cc_33 e k s h a
example : tests check_dadaa28b07cc_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第八条（节选）　本省负责本行业（领域）社会信用工作的有关部门和单位（以下简称有关部门和单位）应当按照各自职责做好下列社会信用相关工作：（一）制定本行业（领域）社会信用工作的管理制度和标准规范；（二）收集、共享和公开公共信用信息；（三）认定信用状况；（四）对信用主体实行分级分类监督管理；（五）实施守信激励和失信惩戒；（六）办理异议处理、信用修复；（七）法律、法规规定的其他职责。
清单义务适用
-/
def check_6a9c7b1d79ed_8 : Rule := ⟨.duty, "本省负责本行业（领域）社会信用工作的有关部门和单位（以下简称有关部门和单位）应当按照各自职责做好下列社会信用相关工作：", ["制定本行业（领域）社会信用工作的管理制度和标准规范", "收集、共享和公开公共信用信息", "认定信用状况", "对信用主体实行分级分类监督管理", "实施守信激励和失信惩戒", "办理异议处理、信用修复", "法律、法规规定的其他职责"]⟩
theorem rule_6a9c7b1d79ed_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_6a9c7b1d79ed_8.items[k]? = some s) (a : eligible e s) :
    review check_6a9c7b1d79ed_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6a9c7b1d79ed_8 e k s h a
example : tests check_6a9c7b1d79ed_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第二十五条（节选）　行政执法机关依法开展调查，可以采取下列措施：（一）口头或者书面通知有关公民、法人和其他组织对调查事项作出解释和说明；（二）要求公民、法人和其他组织提供与调查事项有关的文件、资料；（三）对有关公民、法人和其他组织的工作场所、经营场所等进行现场勘验、检查；（四）勘验检查时，对现场测量、拍照、录音、录像，抽取样品，询问在场人；（五）自行或者委托法定的鉴定、检验机构对有关事项进行鉴定、检验；（六）法律、法规规定的其他调查措施。
清单许可适用
-/
def check_c7eb78371378_25 : Rule := ⟨.option, "行政执法机关依法开展调查，可以采取下列措施：", ["口头或者书面通知有关公民、法人和其他组织对调查事项作出解释和说明", "要求公民、法人和其他组织提供与调查事项有关的文件、资料", "对有关公民、法人和其他组织的工作场所、经营场所等进行现场勘验、检查", "勘验检查时，对现场测量、拍照、录音、录像，抽取样品，询问在场人", "自行或者委托法定的鉴定、检验机构对有关事项进行鉴定、检验", "法律、法规规定的其他调查措施"]⟩
theorem rule_c7eb78371378_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7eb78371378_25.items[k]? = some s) (a : eligible e s) :
    review check_c7eb78371378_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_c7eb78371378_25 e k s h a
example : tests check_c7eb78371378_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十四条（节选）　任何单位和个人不得实施下列阻挠或者危害通信设施建设的行为：（一）非法阻挠建设、施工单位进出建设场所；（二）擅自移动或者损坏线路、管道、杆路、设备、工具、器材、标识等；（三）破坏或者封堵施工现场、道路，切断施工电源、水源；（四）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_c877cf91a0ca_24 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列阻挠或者危害通信设施建设的行为：", ["非法阻挠建设、施工单位进出建设场所", "擅自移动或者损坏线路、管道、杆路、设备、工具、器材、标识等", "破坏或者封堵施工现场、道路，切断施工电源、水源", "法律、法规禁止的其他行为"]⟩
theorem rule_c877cf91a0ca_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_c877cf91a0ca_24.items[k]? = some s) (a : eligible e s) :
    review check_c877cf91a0ca_24 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_c877cf91a0ca_24 e k s h a
example : tests check_c877cf91a0ca_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第二十三条（节选）　食品小经营店应当具备下列条件：（一）具有固定的经营店铺，远离污染源、通风整洁卫生，经营面积低于60平方米；（二）具有与经营的食品品种、数量相适应的设施、设备。
清单义务适用
-/
def check_e87f9fb5337d_23 : Rule := ⟨.duty, "食品小经营店应当具备下列条件：", ["具有固定的经营店铺，远离污染源、通风整洁卫生，经营面积低于60平方米", "具有与经营的食品品种、数量相适应的设施、设备"]⟩
theorem rule_e87f9fb5337d_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_e87f9fb5337d_23.items[k]? = some s) (a : eligible e s) :
    review check_e87f9fb5337d_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e87f9fb5337d_23 e k s h a
example : tests check_e87f9fb5337d_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十七条（节选）　集中交易市场开办者、展销会举办者、美食节举办者等，应当对入场的食品小作坊、小经营店和小摊点加强食品安全管理，并履行下列义务：（一）核实有关资质证明，记录基本情况、主要生产经营品种、品牌等信息，建立档案，明确双方的食品安全管理责任；（二）定期检查和服务，改善生产经营场所的设施、设备；（三）设置信息公示栏，及时发布食品安全管理信息；（四）制止违法生产经营行为，并及时报告县（市、区）人民政府市场监督管理部门。
清单义务适用
-/
def check_e87f9fb5337d_37 : Rule := ⟨.duty, "集中交易市场开办者、展销会举办者、美食节举办者等，应当对入场的食品小作坊、小经营店和小摊点加强食品安全管理，并履行下列义务：", ["核实有关资质证明，记录基本情况、主要生产经营品种、品牌等信息，建立档案，明确双方的食品安全管理责任", "定期检查和服务，改善生产经营场所的设施、设备", "设置信息公示栏，及时发布食品安全管理信息", "制止违法生产经营行为，并及时报告县（市、区）人民政府市场监督管理部门"]⟩
theorem rule_e87f9fb5337d_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_e87f9fb5337d_37.items[k]? = some s) (a : eligible e s) :
    review check_e87f9fb5337d_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e87f9fb5337d_37 e k s h a
example : tests check_e87f9fb5337d_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
