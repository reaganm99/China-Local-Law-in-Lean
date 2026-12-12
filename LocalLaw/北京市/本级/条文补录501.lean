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

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十一条（节选）　市发展改革、科技、经济和信息化等行政管理部门在编制本市重大科技项目规划、计划和实施方案过程中，应当听取示范区内的企业、产业技术联盟的意见。
阶段义务
-/
def check_735b9808b856_21 : Clause := .duty "市发展改革、科技、经济和信息化等行政管理部门在编制本市重大科技项目规划、计划和实施方案过程中" "" "听取示范区内的企业、产业技术联盟的意见"
theorem rule_735b9808b856_21 (f : Key → Fact) :
    evaluate check_735b9808b856_21 f = .opposed ↔ Opposed check_735b9808b856_21 f :=
  opposed_iff _ _
example : probes check_735b9808b856_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十条（节选）　受伤害学生的父母或者其他监护人、参加事故处理的其他人在事故处理过程中，不得扰乱学校正常的教育教学秩序。
阶段禁止
-/
def check_d83eea7a6cd1_20 : Clause := .ban "受伤害学生的父母或者其他监护人、参加事故处理的其他人在事故处理过程中" "" "扰乱学校正常的教育教学秩序"
theorem rule_d83eea7a6cd1_20 (f : Key → Fact) :
    evaluate check_d83eea7a6cd1_20 f = .opposed ↔ Opposed check_d83eea7a6cd1_20 f :=
  opposed_iff _ _
example : probes check_d83eea7a6cd1_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十条（节选）　常务委员会审议发展规划实施情况的中期评估报告前，财政经济委员会应当会同有关专门委员会对发展规划和专项规划实施情况开展专题调查研究。
阶段义务
-/
def check_c1a93b6a9d2c_30 : Clause := .duty "常务委员会审议发展规划实施情况的中期评估报告前" "财政经济委员会" "会同有关专门委员会对发展规划和专项规划实施情况开展专题调查研究"
theorem rule_c1a93b6a9d2c_30 (f : Key → Fact) :
    evaluate check_c1a93b6a9d2c_30 f = .opposed ↔ Opposed check_c1a93b6a9d2c_30 f :=
  opposed_iff _ _
example : probes check_c1a93b6a9d2c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七十七条（节选）　市审计部门在研究提出下年度财政收支审计监督重点内容、重点项目时，应当加强与常务委员会相关重点监督工作协同衔接。
阶段义务
-/
def check_c1a93b6a9d2c_77 : Clause := .duty "市审计部门在研究提出下年度财政收支审计监督重点内容、重点项目时" "" "加强与常务委员会相关重点监督工作协同衔接"
theorem rule_c1a93b6a9d2c_77 (f : Key → Fact) :
    evaluate check_c1a93b6a9d2c_77 f = .opposed ↔ Opposed check_c1a93b6a9d2c_77 f :=
  opposed_iff _ _
example : probes check_c1a93b6a9d2c_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第九条（节选）　市人民代表大会会议举行前，市人民代表大会代表应当听取原选举单位和人民群众的意见建议。
阶段义务
-/
def check_0c0e9e376f6f_9 : Clause := .duty "市人民代表大会会议举行前" "市人民代表大会代表" "听取原选举单位和人民群众的意见建议"
theorem rule_0c0e9e376f6f_9 (f : Key → Fact) :
    evaluate check_0c0e9e376f6f_9 f = .opposed ↔ Opposed check_0c0e9e376f6f_9 f :=
  opposed_iff _ _
example : probes check_0c0e9e376f6f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十条（节选）　市人民代表大会常务委员会决定接受辞职后，应当报市人民代表大会下次会议备案。
阶段义务
-/
def check_0c0e9e376f6f_50 : Clause := .duty "市人民代表大会常务委员会决定接受辞职后" "" "报市人民代表大会下次会议备案"
theorem rule_0c0e9e376f6f_50 (f : Key → Fact) :
    evaluate check_0c0e9e376f6f_50 f = .opposed ↔ Opposed check_0c0e9e376f6f_50 f :=
  opposed_iff _ _
example : probes check_0c0e9e376f6f_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十五条（节选）　起草涉及经营主体经济活动的地方性法规、政府规章、规范性文件以及具体政策措施时，有关单位应当按照规定开展公平竞争审查、宏观政策取向一致性评估。
阶段义务
-/
def check_00d0640f5c72_75 : Clause := .duty "起草涉及经营主体经济活动的地方性法规、政府规章、规范性文件以及具体政策措施时" "有关单位" "按照规定开展公平竞争审查、宏观政策取向一致性评估"
theorem rule_00d0640f5c72_75 (f : Key → Fact) :
    evaluate check_00d0640f5c72_75 f = .opposed ↔ Opposed check_00d0640f5c72_75 f :=
  opposed_iff _ _
example : probes check_00d0640f5c72_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第九条（节选）　规划和自然资源部门审批新建、改建、扩建公共体育设施的规划设计方案时，应当征求市体育部门的意见。
阶段义务
-/
def check_4ef847ad2add_9 : Clause := .duty "规划和自然资源部门审批新建、改建、扩建公共体育设施的规划设计方案时" "" "征求市体育部门的意见"
theorem rule_4ef847ad2add_9 (f : Key → Fact) :
    evaluate check_4ef847ad2add_9 f = .opposed ↔ Opposed check_4ef847ad2add_9 f :=
  opposed_iff _ _
example : probes check_4ef847ad2add_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十五条（节选）　未经批准，参加人员和服务保障人员不得携带具有录音、录像、拍照等信息采集、传送功能的电子设备。
批准或同意等前提
-/
def check_b82d056c48b1_25 : Clause := .ban "未经批准" "参加人员和服务保障人员" "携带具有录音、录像、拍照等信息采集、传送功能的电子设备"
theorem rule_b82d056c48b1_25 (f : Key → Fact) :
    evaluate check_b82d056c48b1_25 f = .opposed ↔ Opposed check_b82d056c48b1_25 f :=
  opposed_iff _ _
example : probes check_b82d056c48b1_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十六条（节选）　有关部门接到报告后，应当按照国家规定立即作出处理。
阶段义务
-/
def check_b82d056c48b1_36 : Clause := .duty "有关部门接到报告后" "" "按照国家规定立即作出处理"
theorem rule_b82d056c48b1_36 (f : Key → Fact) :
    evaluate check_b82d056c48b1_36 f = .opposed ↔ Opposed check_b82d056c48b1_36 f :=
  opposed_iff _ _
example : probes check_b82d056c48b1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十八条（节选）　新建、改建、扩建公园竣工后，应当由园林绿化、规划自然资源、住房城乡建设、公安等有关部门验收合格后方可投入使用。
阶段义务
-/
def check_ddf273c16e37_18 : Clause := .duty "新建、改建、扩建公园竣工后" "" "由园林绿化、规划自然资源、住房城乡建设、公安等有关部门验收合格后方可投入使用"
theorem rule_ddf273c16e37_18 (f : Key → Fact) :
    evaluate check_ddf273c16e37_18 f = .opposed ↔ Opposed check_ddf273c16e37_18 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十一条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人大代表列席会议。
阶段义务
-/
def check_8d2ac0144783_61 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人大代表列席会议"
theorem rule_8d2ac0144783_61 (f : Key → Fact) :
    evaluate check_8d2ac0144783_61 f = .opposed ↔ Opposed check_8d2ac0144783_61 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十条（节选）　投票选举时，应当设有秘密写票处。
阶段义务
-/
def check_ca5e1d356da0_50 : Clause := .duty "投票选举时" "" "设有秘密写票处"
theorem rule_ca5e1d356da0_50 (f : Key → Fact) :
    evaluate check_ca5e1d356da0_50 f = .opposed ↔ Opposed check_ca5e1d356da0_50 f :=
  opposed_iff _ _
example : probes check_ca5e1d356da0_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十一条（节选）　补选出缺的代表时，应当重新核对选区现有选民名单。
阶段义务
-/
def check_ca5e1d356da0_61 : Clause := .duty "补选出缺的代表时" "" "重新核对选区现有选民名单"
theorem rule_ca5e1d356da0_61 (f : Key → Fact) :
    evaluate check_ca5e1d356da0_61 f = .opposed ↔ Opposed check_ca5e1d356da0_61 f :=
  opposed_iff _ _
example : probes check_ca5e1d356da0_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第九条（节选）　市、区人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告本行政区域的环境状况和环境保护目标完成情况时，应当包含危险废物污染防治工作情况。
阶段义务
-/
def check_e7a45bffd17e_9 : Clause := .duty "市、区人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告本行政区域的环境状况和环境保护目标完成情况时" "" "包含危险废物污染防治工作情况"
theorem rule_e7a45bffd17e_9 (f : Key → Fact) :
    evaluate check_e7a45bffd17e_9 f = .opposed ↔ Opposed check_e7a45bffd17e_9 f :=
  opposed_iff _ _
example : probes check_e7a45bffd17e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三十四条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_7b82e8237dfb_34 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结果书面或者口头反馈审查要求、审查建议提起人"
theorem rule_7b82e8237dfb_34 (f : Key → Fact) :
    evaluate check_7b82e8237dfb_34 f = .opposed ↔ Opposed check_7b82e8237dfb_34 f :=
  opposed_iff _ _
example : probes check_7b82e8237dfb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第九条（节选）　农业农村、园林绿化、经济和信息化部门在编制本行业有关规划时，应当包括土壤污染防治内容。
阶段义务
-/
def check_d51425112e1d_9 : Clause := .duty "农业农村、园林绿化、经济和信息化部门在编制本行业有关规划时" "" "包括土壤污染防治内容"
theorem rule_d51425112e1d_9 (f : Key → Fact) :
    evaluate check_d51425112e1d_9 f = .opposed ↔ Opposed check_d51425112e1d_9 f :=
  opposed_iff _ _
example : probes check_d51425112e1d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第十八条（节选）　特许经营协议签订后，特许经营者应当持特许经营协议和其他有关文件到有关行政主管部门办理相关手续。
阶段义务
-/
def check_fa34ceb6e8d4_18 : Clause := .duty "特许经营协议签订后" "特许经营者" "持特许经营协议和其他有关文件到有关行政主管部门办理相关手续"
theorem rule_fa34ceb6e8d4_18 (f : Key → Fact) :
    evaluate check_fa34ceb6e8d4_18 f = .opposed ↔ Opposed check_fa34ceb6e8d4_18 f :=
  opposed_iff _ _
example : probes check_fa34ceb6e8d4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第二十五条（节选）　未经实施机关同意，特许经营者不得擅自转让、出租、质押、抵押或者以其他方式处分特许经营权和特许经营项目资产。
批准或同意等前提
-/
def check_fa34ceb6e8d4_25 : Clause := .ban "未经实施机关同意" "特许经营者" "擅自转让、出租、质押、抵押或者以其他方式处分特许经营权和特许经营项目资产"
theorem rule_fa34ceb6e8d4_25 (f : Key → Fact) :
    evaluate check_fa34ceb6e8d4_25 f = .opposed ↔ Opposed check_fa34ceb6e8d4_25 f :=
  opposed_iff _ _
example : probes check_fa34ceb6e8d4_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十九条（节选）　未经有关部门批准，不得分割转让土地使用权。
批准或同意等前提
-/
def check_491eeed24ef3_49 : Clause := .ban "未经有关部门批准" "" "分割转让土地使用权"
theorem rule_491eeed24ef3_49 (f : Key → Fact) :
    evaluate check_491eeed24ef3_49 f = .opposed ↔ Opposed check_491eeed24ef3_49 f :=
  opposed_iff _ _
example : probes check_491eeed24ef3_49 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第二十九条（节选）　建设单位在编制建设项目环境影响报告书时，应当依法征求有关单位、专家和公众的意见。
阶段义务
-/
def check_070b03337fb1_29 : Clause := .duty "建设单位在编制建设项目环境影响报告书时" "" "依法征求有关单位、专家和公众的意见"
theorem rule_070b03337fb1_29 (f : Key → Fact) :
    evaluate check_070b03337fb1_29 f = .opposed ↔ Opposed check_070b03337fb1_29 f :=
  opposed_iff _ _
example : probes check_070b03337fb1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十七条（节选）　在矿产资源开采过程中，应当采取措施防治大气污染。
阶段义务
-/
def check_070b03337fb1_87 : Clause := .duty "在矿产资源开采过程中" "" "采取措施防治大气污染"
theorem rule_070b03337fb1_87 (f : Key → Fact) :
    evaluate check_070b03337fb1_87 f = .opposed ↔ Opposed check_070b03337fb1_87 f :=
  opposed_iff _ _
example : probes check_070b03337fb1_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四十一条（节选）　涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或者转移时，不动产登记机构应当征求宗教事务部门的意见。
阶段义务
-/
def check_30bb351ee42a_41 : Clause := .duty "涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或者转移时" "不动产登记机构" "征求宗教事务部门的意见"
theorem rule_30bb351ee42a_41 (f : Key → Fact) :
    evaluate check_30bb351ee42a_41 f = .opposed ↔ Opposed check_30bb351ee42a_41 f :=
  opposed_iff _ _
example : probes check_30bb351ee42a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十七条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_c2c574d595ee_47 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_c2c574d595ee_47 (f : Key → Fact) :
    evaluate check_c2c574d595ee_47 f = .opposed ↔ Opposed check_c2c574d595ee_47 f :=
  opposed_iff _ _
example : probes check_c2c574d595ee_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十八条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_c2c574d595ee_48 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_c2c574d595ee_48 (f : Key → Fact) :
    evaluate check_c2c574d595ee_48 f = .opposed ↔ Opposed check_c2c574d595ee_48 f :=
  opposed_iff _ _
example : probes check_c2c574d595ee_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十五条（节选）　在处理家庭共有财产时，不得侵害妇女的权益。
阶段禁止
-/
def check_608c67bfe4b5_25 : Clause := .ban "在处理家庭共有财产时" "" "侵害妇女的权益"
theorem rule_608c67bfe4b5_25 (f : Key → Fact) :
    evaluate check_608c67bfe4b5_25 f = .opposed ↔ Opposed check_608c67bfe4b5_25 f :=
  opposed_iff _ _
example : probes check_608c67bfe4b5_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十三条（节选）　所在单位、本市各级妇女联合会和有关机关接到投诉后，应当采取对被投诉人批评教育、对双方进行调解或者支持投诉人起诉等措施。
阶段义务
-/
def check_608c67bfe4b5_33 : Clause := .duty "所在单位、本市各级妇女联合会和有关机关接到投诉后" "" "采取对被投诉人批评教育、对双方进行调解或者支持投诉人起诉等措施"
theorem rule_608c67bfe4b5_33 (f : Key → Fact) :
    evaluate check_608c67bfe4b5_33 f = .opposed ↔ Opposed check_608c67bfe4b5_33 f :=
  opposed_iff _ _
example : probes check_608c67bfe4b5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二十二条（节选）　本市有关部门和单位在办理归侨、侨眷出境、自费留学、探亲、升学等手续时，不得收取国家和本市规定以外的费用。
阶段禁止
-/
def check_5a30ec14cc75_22 : Clause := .ban "本市有关部门和单位在办理归侨、侨眷出境、自费留学、探亲、升学等手续时" "" "收取国家和本市规定以外的费用"
theorem rule_5a30ec14cc75_22 (f : Key → Fact) :
    evaluate check_5a30ec14cc75_22 f = .opposed ↔ Opposed check_5a30ec14cc75_22 f :=
  opposed_iff _ _
example : probes check_5a30ec14cc75_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十条（节选）　文物保护单位核定公布后，应当依法划定保护范围和建设控制地带。
阶段义务
-/
def check_d7fd767c9e16_10 : Clause := .duty "文物保护单位核定公布后" "" "依法划定保护范围和建设控制地带"
theorem rule_d7fd767c9e16_10 (f : Key → Fact) :
    evaluate check_d7fd767c9e16_10 f = .opposed ↔ Opposed check_d7fd767c9e16_10 f :=
  opposed_iff _ _
example : probes check_d7fd767c9e16_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第四十七条（节选）　实施农村住房救助时，应当优先安排符合救助条件的农村残疾人家庭。
阶段义务
-/
def check_d4c0b22ca88a_47 : Clause := .duty "实施农村住房救助时" "" "优先安排符合救助条件的农村残疾人家庭"
theorem rule_d4c0b22ca88a_47 (f : Key → Fact) :
    evaluate check_d4c0b22ca88a_47 f = .opposed ↔ Opposed check_d4c0b22ca88a_47 f :=
  opposed_iff _ _
example : probes check_d4c0b22ca88a_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十七条（节选）　凿井工程竣工后，机井使用单位应当将凿井工程的有关技术资料报水务部门备案。
阶段义务
-/
def check_2799126a165f_17 : Clause := .duty "凿井工程竣工后" "机井使用单位" "将凿井工程的有关技术资料报水务部门备案"
theorem rule_2799126a165f_17 (f : Key → Fact) :
    evaluate check_2799126a165f_17 f = .opposed ↔ Opposed check_2799126a165f_17 f :=
  opposed_iff _ _
example : probes check_2799126a165f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十三条（节选）　渔政执法人员对渔业生产及其相关活动进行检查时，应当统一着装、佩戴标志、出示执法证件。
阶段义务
-/
def check_a9d6f84a4a88_23 : Clause := .duty "渔政执法人员对渔业生产及其相关活动进行检查时" "" "统一着装、佩戴标志、出示执法证件"
theorem rule_a9d6f84a4a88_23 (f : Key → Fact) :
    evaluate check_a9d6f84a4a88_23 f = .opposed ↔ Opposed check_a9d6f84a4a88_23 f :=
  opposed_iff _ _
example : probes check_a9d6f84a4a88_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第二十条（节选）　市和区人民政府及负有节能监督管理职责的部门制定与节能有关的政策和标准时，应当听取节能服务机构的意见。
阶段义务
-/
def check_5f0023bddd78_20 : Clause := .duty "市和区人民政府及负有节能监督管理职责的部门制定与节能有关的政策和标准时" "" "听取节能服务机构的意见"
theorem rule_5f0023bddd78_20 (f : Key → Fact) :
    evaluate check_5f0023bddd78_20 f = .opposed ↔ Opposed check_5f0023bddd78_20 f :=
  opposed_iff _ _
example : probes check_5f0023bddd78_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十五条（节选）　大型公共建筑、民用建筑以及其他重大建设项目在立项时，应当由市交通主管部门组织有关部门进行道路交通影响评价。
阶段义务
-/
def check_b63be49b9f98_25 : Clause := .duty "大型公共建筑、民用建筑以及其他重大建设项目在立项时" "" "由市交通主管部门组织有关部门进行道路交通影响评价"
theorem rule_b63be49b9f98_25 (f : Key → Fact) :
    evaluate check_b63be49b9f98_25 f = .opposed ↔ Opposed check_b63be49b9f98_25 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十条（节选）　交通等主管部门在批准前，应当征得公安机关交通管理部门同意。
阶段义务
-/
def check_b63be49b9f98_30 : Clause := .duty "交通等主管部门在批准前" "" "征得公安机关交通管理部门同意"
theorem rule_b63be49b9f98_30 (f : Key → Fact) :
    evaluate check_b63be49b9f98_30 f = .opposed ↔ Opposed check_b63be49b9f98_30 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十一条（节选）　机动车在夜间路灯开启期间，应当开启前照灯、示廓灯和后位灯。
阶段义务
-/
def check_b63be49b9f98_41 : Clause := .duty "机动车在夜间路灯开启期间" "" "开启前照灯、示廓灯和后位灯"
theorem rule_b63be49b9f98_41 (f : Key → Fact) :
    evaluate check_b63be49b9f98_41 f = .opposed ↔ Opposed check_b63be49b9f98_41 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第五十九条（节选）　执行救援、清障任务时，应当开启示警灯和危险报警闪光灯。
阶段义务
-/
def check_b63be49b9f98_59 : Clause := .duty "执行救援、清障任务时" "" "开启示警灯和危险报警闪光灯"
theorem rule_b63be49b9f98_59 (f : Key → Fact) :
    evaluate check_b63be49b9f98_59 f = .opposed ↔ Opposed check_b63be49b9f98_59 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十一条（节选）　采取交通管制措施时，应当设置交通标志或者发布公告。
阶段义务
-/
def check_b63be49b9f98_61 : Clause := .duty "采取交通管制措施时" "" "设置交通标志或者发布公告"
theorem rule_b63be49b9f98_61 (f : Key → Fact) :
    evaluate check_b63be49b9f98_61 f = .opposed ↔ Opposed check_b63be49b9f98_61 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十四条（节选）　未经国务院或者市人民政府批准，不得在天安门广场举行集会、游行、示威。
批准或同意等前提
-/
def check_9b2965b41970_14 : Clause := .ban "未经国务院或者市人民政府批准" "" "在天安门广场举行集会、游行、示威"
theorem rule_9b2965b41970_14 (f : Key → Fact) :
    evaluate check_9b2965b41970_14 f = .opposed ↔ Opposed check_9b2965b41970_14 f :=
  opposed_iff _ _
example : probes check_9b2965b41970_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十四条（节选）　对建筑进行装饰装修时，不得损坏与建筑绿色性能相关的设备设施。
阶段禁止
-/
def check_869b4067cc8c_24 : Clause := .ban "对建筑进行装饰装修时" "" "损坏与建筑绿色性能相关的设备设施"
theorem rule_869b4067cc8c_24 (f : Key → Fact) :
    evaluate check_869b4067cc8c_24 f = .opposed ↔ Opposed check_869b4067cc8c_24 f :=
  opposed_iff _ _
example : probes check_869b4067cc8c_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十条（节选）　既有公共建筑进行改建、扩建和外部装饰装修时，应当同步实施相应节能绿色化改造。
阶段义务
-/
def check_869b4067cc8c_30 : Clause := .duty "既有公共建筑进行改建、扩建和外部装饰装修时" "" "同步实施相应节能绿色化改造"
theorem rule_869b4067cc8c_30 (f : Key → Fact) :
    evaluate check_869b4067cc8c_30 f = .opposed ↔ Opposed check_869b4067cc8c_30 f :=
  opposed_iff _ _
example : probes check_869b4067cc8c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十六条（节选）　建筑材料、建筑构配件和设备进场时，供应单位应当按照规定提供真实、有效的质量证明文件。
阶段义务
-/
def check_635dcb8af2d1_16 : Clause := .duty "建筑材料、建筑构配件和设备进场时" "供应单位" "按照规定提供真实、有效的质量证明文件"
theorem rule_635dcb8af2d1_16 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_16 f = .opposed ↔ Opposed check_635dcb8af2d1_16 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十一条（节选）　工程竣工验收合格后，建设单位应当将工程竣工验收报告、工程档案预验收文件及法律法规规定的其它文件报住房城乡建设或者其他专业工程行政主管部门备案。
阶段义务
-/
def check_635dcb8af2d1_51 : Clause := .duty "工程竣工验收合格后" "建设单位" "将工程竣工验收报告、工程档案预验收文件及法律法规规定的其它文件报住房城乡建设或者其他专业工程行政主管部门备案"
theorem rule_635dcb8af2d1_51 (f : Key → Fact) :
    evaluate check_635dcb8af2d1_51 f = .opposed ↔ Opposed check_635dcb8af2d1_51 f :=
  opposed_iff _ _
example : probes check_635dcb8af2d1_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十六条（节选）　本市有关部门或者单位在招录国家公务员、办理出境或者招生、招工时，应当查验本市适龄公民的《北京市公民兵役证》。
阶段义务
-/
def check_c8e0383d6045_16 : Clause := .duty "本市有关部门或者单位在招录国家公务员、办理出境或者招生、招工时" "" "查验本市适龄公民的《北京市公民兵役证》"
theorem rule_c8e0383d6045_16 (f : Key → Fact) :
    evaluate check_c8e0383d6045_16 f = .opposed ↔ Opposed check_c8e0383d6045_16 f :=
  opposed_iff _ _
example : probes check_c8e0383d6045_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十四条（节选）　入伍前是在职职工的义务兵退出现役后，原单位应当安排工作。
阶段义务
-/
def check_c8e0383d6045_34 : Clause := .duty "入伍前是在职职工的义务兵退出现役后" "原单位" "安排工作"
theorem rule_c8e0383d6045_34 (f : Key → Fact) :
    evaluate check_c8e0383d6045_34 f = .opposed ↔ Opposed check_c8e0383d6045_34 f :=
  opposed_iff _ _
example : probes check_c8e0383d6045_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十九条（节选）　规划和自然资源主管部门在制定建设项目规划综合实施方案时，应当就预留的户外广告设施位置或者电子显示装置位置征求城市管理部门的意见。
阶段义务
-/
def check_a7be32fafc73_19 : Clause := .duty "规划和自然资源主管部门在制定建设项目规划综合实施方案时" "" "就预留的户外广告设施位置或者电子显示装置位置征求城市管理部门的意见"
theorem rule_a7be32fafc73_19 (f : Key → Fact) :
    evaluate check_a7be32fafc73_19 f = .opposed ↔ Opposed check_a7be32fafc73_19 f :=
  opposed_iff _ _
example : probes check_a7be32fafc73_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第十五条（节选）　查处结束前，违法建设当事人应当承担房屋建筑使用安全责任人的责任。
阶段义务
-/
def check_0358d2cfdd3e_15 : Clause := .duty "查处结束前" "违法建设当事人" "承担房屋建筑使用安全责任人的责任"
theorem rule_0358d2cfdd3e_15 (f : Key → Fact) :
    evaluate check_0358d2cfdd3e_15 f = .opposed ↔ Opposed check_0358d2cfdd3e_15 f :=
  opposed_iff _ _
example : probes check_0358d2cfdd3e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三十七条（节选）　政府投资和政府融资的项目签订合同后，招标人应当向有关行政监督部门备案。
阶段义务
-/
def check_2acedd4bc502_37 : Clause := .duty "政府投资和政府融资的项目签订合同后" "招标人" "向有关行政监督部门备案"
theorem rule_2acedd4bc502_37 (f : Key → Fact) :
    evaluate check_2acedd4bc502_37 f = .opposed ↔ Opposed check_2acedd4bc502_37 f :=
  opposed_iff _ _
example : probes check_2acedd4bc502_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二十三条（节选）　人力资源和社会保障部门接到有关跨省市社会保障卡一卡通事项的投诉举报后，应当及时转相关省市依法办理。
阶段义务
-/
def check_45d8995b8dcc_23 : Clause := .duty "人力资源和社会保障部门接到有关跨省市社会保障卡一卡通事项的投诉举报后" "" "及时转相关省市依法办理"
theorem rule_45d8995b8dcc_23 (f : Key → Fact) :
    evaluate check_45d8995b8dcc_23 f = .opposed ↔ Opposed check_45d8995b8dcc_23 f :=
  opposed_iff _ _
example : probes check_45d8995b8dcc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十三条（节选）　行政执法部门对不文明行为实施处罚时，当事人应当如实提供姓名、住址、联系方式等身份证明信息。
阶段义务
-/
def check_f169fc7964b5_33 : Clause := .duty "行政执法部门对不文明行为实施处罚时" "当事人" "如实提供姓名、住址、联系方式等身份证明信息"
theorem rule_f169fc7964b5_33 (f : Key → Fact) :
    evaluate check_f169fc7964b5_33 f = .opposed ↔ Opposed check_f169fc7964b5_33 f :=
  opposed_iff _ _
example : probes check_f169fc7964b5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十二条（节选）　政府有关部门在制定有关政策时，应当将文明行为记录作为优惠、奖励的重要参考。
阶段义务
-/
def check_f169fc7964b5_42 : Clause := .duty "政府有关部门在制定有关政策时" "" "将文明行为记录作为优惠、奖励的重要参考"
theorem rule_f169fc7964b5_42 (f : Key → Fact) :
    evaluate check_f169fc7964b5_42 f = .opposed ↔ Opposed check_f169fc7964b5_42 f :=
  opposed_iff _ _
example : probes check_f169fc7964b5_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第九条（节选）　编制土地利用总体规划、重大基础设施发展规划、交通发展规划以及城乡市容环境建设规划时，应当统筹考虑旅游业发展的需求。
阶段义务
-/
def check_4c578a87a59e_9 : Clause := .duty "编制土地利用总体规划、重大基础设施发展规划、交通发展规划以及城乡市容环境建设规划时" "" "统筹考虑旅游业发展的需求"
theorem rule_4c578a87a59e_9 (f : Key → Fact) :
    evaluate check_4c578a87a59e_9 f = .opposed ↔ Opposed check_4c578a87a59e_9 f :=
  opposed_iff _ _
example : probes check_4c578a87a59e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十八条（节选）　生态清洁小流域建设项目竣工后，项目建设单位应当及时组织验收。
阶段义务
-/
def check_59c897e1fced_18 : Clause := .duty "生态清洁小流域建设项目竣工后" "项目建设单位" "及时组织验收"
theorem rule_59c897e1fced_18 (f : Key → Fact) :
    evaluate check_59c897e1fced_18 f = .opposed ↔ Opposed check_59c897e1fced_18 f :=
  opposed_iff _ _
example : probes check_59c897e1fced_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三十条（节选）　新、改、扩建河湖工程时，河湖管理机构应当在陡岸、直墙等危险地段设置必要的安全防护设施。
阶段义务
-/
def check_67ba9cb96090_30 : Clause := .duty "新、改、扩建河湖工程时" "河湖管理机构" "在陡岸、直墙等危险地段设置必要的安全防护设施"
theorem rule_67ba9cb96090_30 (f : Key → Fact) :
    evaluate check_67ba9cb96090_30 f = .opposed ↔ Opposed check_67ba9cb96090_30 f :=
  opposed_iff _ _
example : probes check_67ba9cb96090_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十七条（节选）　公安机关、人民检察院、人民法院或者监狱管理机关收到被羁押的犯罪嫌疑人、被告人、服刑人员提出的法律援助申请后，应当在24小时内转交所在地的法律援助机构。
阶段义务
-/
def check_6e07009da71d_17 : Clause := .duty "公安机关、人民检察院、人民法院或者监狱管理机关收到被羁押的犯罪嫌疑人、被告人、服刑人员提出的法律援助申请后" "" "在24小时内转交所在地的法律援助机构"
theorem rule_6e07009da71d_17 (f : Key → Fact) :
    evaluate check_6e07009da71d_17 f = .opposed ↔ Opposed check_6e07009da71d_17 f :=
  opposed_iff _ _
example : probes check_6e07009da71d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第二十条（节选）　法律援助机构收到法律援助申请后，应当进行审查。
阶段义务
-/
def check_6e07009da71d_20 : Clause := .duty "法律援助机构收到法律援助申请后" "" "进行审查"
theorem rule_6e07009da71d_20 (f : Key → Fact) :
    evaluate check_6e07009da71d_20 f = .opposed ↔ Opposed check_6e07009da71d_20 f :=
  opposed_iff _ _
example : probes check_6e07009da71d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十三条（节选）　权属界址线发生变化时，有关当事人应当及时进行变更测绘。
阶段义务
-/
def check_c48ba73bd3a9_23 : Clause := .duty "权属界址线发生变化时" "有关当事人" "及时进行变更测绘"
theorem rule_c48ba73bd3a9_23 (f : Key → Fact) :
    evaluate check_c48ba73bd3a9_23 f = .opposed ↔ Opposed check_c48ba73bd3a9_23 f :=
  opposed_iff _ _
example : probes check_c48ba73bd3a9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十三条（节选）　新建、改建农村自来水管网时，应当按照规定配置消火栓。
阶段义务
-/
def check_e9ae54ac125c_23 : Clause := .duty "新建、改建农村自来水管网时" "" "按照规定配置消火栓"
theorem rule_e9ae54ac125c_23 (f : Key → Fact) :
    evaluate check_e9ae54ac125c_23 f = .opposed ↔ Opposed check_e9ae54ac125c_23 f :=
  opposed_iff _ _
example : probes check_e9ae54ac125c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十八条（节选）　生态环境部门在办理环境影响评价审批手续前，应当征求湿地保护管理部门的意见。
阶段义务
-/
def check_89753a224609_28 : Clause := .duty "生态环境部门在办理环境影响评价审批手续前" "" "征求湿地保护管理部门的意见"
theorem rule_89753a224609_28 (f : Key → Fact) :
    evaluate check_89753a224609_28 f = .opposed ↔ Opposed check_89753a224609_28 f :=
  opposed_iff _ _
example : probes check_89753a224609_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四十八条（节选）　发生燃气安全突发事件时，各有关单位和部门应当按照规定启动应急预案。
阶段义务
-/
def check_5f15951357a5_48 : Clause := .duty "发生燃气安全突发事件时" "各有关单位和部门" "按照规定启动应急预案"
theorem rule_5f15951357a5_48 (f : Key → Fact) :
    evaluate check_5f15951357a5_48 f = .opposed ↔ Opposed check_5f15951357a5_48 f :=
  opposed_iff _ _
example : probes check_5f15951357a5_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第十五条（节选）　本市有关部门编制城乡规划年度实施计划、年度投资计划、年度土地供应计划时，应当统筹安排重点生活垃圾集中转运、处理设施的建设。
阶段义务
-/
def check_1cbc7a1b3f49_15 : Clause := .duty "本市有关部门编制城乡规划年度实施计划、年度投资计划、年度土地供应计划时" "" "统筹安排重点生活垃圾集中转运、处理设施的建设"
theorem rule_1cbc7a1b3f49_15 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_15 f = .opposed ↔ Opposed check_1cbc7a1b3f49_15 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第十九条（节选）　建设单位在报批环境影响文件前，应当征求有关单位、专家和公众的意见。
阶段义务
-/
def check_1cbc7a1b3f49_19 : Clause := .duty "建设单位在报批环境影响文件前" "" "征求有关单位、专家和公众的意见"
theorem rule_1cbc7a1b3f49_19 (f : Key → Fact) :
    evaluate check_1cbc7a1b3f49_19 f = .opposed ↔ Opposed check_1cbc7a1b3f49_19 f :=
  opposed_iff _ _
example : probes check_1cbc7a1b3f49_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十六条（节选）　主要农作物品种和主要林木品种在推广前，应当依照国家有关规定通过国家或者本市审定。
阶段义务
-/
def check_ea7d5f1b9db0_26 : Clause := .duty "主要农作物品种和主要林木品种在推广前" "" "依照国家有关规定通过国家或者本市审定"
theorem rule_ea7d5f1b9db0_26 (f : Key → Fact) :
    evaluate check_ea7d5f1b9db0_26 f = .opposed ↔ Opposed check_ea7d5f1b9db0_26 f :=
  opposed_iff _ _
example : probes check_ea7d5f1b9db0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十条（节选）　规划自然资源部门在办理相关审批手续时，应当按照绿地系统规划和详细规划确定建设工程附属绿化用地面积占建设工程用地总面积的比例。
阶段义务
-/
def check_0073d439641f_20 : Clause := .duty "规划自然资源部门在办理相关审批手续时" "" "按照绿地系统规划和详细规划确定建设工程附属绿化用地面积占建设工程用地总面积的比例"
theorem rule_0073d439641f_20 (f : Key → Fact) :
    evaluate check_0073d439641f_20 f = .opposed ↔ Opposed check_0073d439641f_20 f :=
  opposed_iff _ _
example : probes check_0073d439641f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十二条（节选）　轨道交通项目投入试运营前，建设管理单位应当向市交通行政主管部门申请综合评审。
阶段义务
-/
def check_74c873796ae2_12 : Clause := .duty "轨道交通项目投入试运营前" "建设管理单位" "向市交通行政主管部门申请综合评审"
theorem rule_74c873796ae2_12 (f : Key → Fact) :
    evaluate check_74c873796ae2_12 f = .opposed ↔ Opposed check_74c873796ae2_12 f :=
  opposed_iff _ _
example : probes check_74c873796ae2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十七条（节选）　新、改、扩建大型商业设施时，应当同步配建商品装卸、储存等配套设施。
阶段义务
-/
def check_80728dd05c7f_27 : Clause := .duty "新、改、扩建大型商业设施时" "" "同步配建商品装卸、储存等配套设施"
theorem rule_80728dd05c7f_27 (f : Key → Fact) :
    evaluate check_80728dd05c7f_27 f = .opposed ↔ Opposed check_80728dd05c7f_27 f :=
  opposed_iff _ _
example : probes check_80728dd05c7f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四十五条（节选）　危险货物托运人和发货人在交付危险货物前，应当查验、登记运输经营者、车辆和人员的资格证件。
阶段义务
-/
def check_80728dd05c7f_45 : Clause := .duty "危险货物托运人和发货人在交付危险货物前" "" "查验、登记运输经营者、车辆和人员的资格证件"
theorem rule_80728dd05c7f_45 (f : Key → Fact) :
    evaluate check_80728dd05c7f_45 f = .opposed ↔ Opposed check_80728dd05c7f_45 f :=
  opposed_iff _ _
example : probes check_80728dd05c7f_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第五十条（节选）　因查处道路运输违法行为确需向相关单位和个人调查、取证时，相关单位和个人应当如实提供有关情况和资料。
阶段义务
-/
def check_80728dd05c7f_50 : Clause := .duty "因查处道路运输违法行为确需向相关单位和个人调查、取证时" "相关单位和个人" "如实提供有关情况和资料"
theorem rule_80728dd05c7f_50 (f : Key → Fact) :
    evaluate check_80728dd05c7f_50 f = .opposed ↔ Opposed check_80728dd05c7f_50 f :=
  opposed_iff _ _
example : probes check_80728dd05c7f_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第五十一条（节选）　道路运输管理机构及其工作人员执行职务时，应当自觉接受社会和公民的监督。
阶段义务
-/
def check_80728dd05c7f_51 : Clause := .duty "道路运输管理机构及其工作人员执行职务时" "" "自觉接受社会和公民的监督"
theorem rule_80728dd05c7f_51 (f : Key → Fact) :
    evaluate check_80728dd05c7f_51 f = .opposed ↔ Opposed check_80728dd05c7f_51 f :=
  opposed_iff _ _
example : probes check_80728dd05c7f_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第十一条（节选）　协商代表产生后，应当在集体协商前在本单位公布。
阶段义务
-/
def check_6c4a53bd9021_11 : Clause := .duty "协商代表产生后" "" "在集体协商前在本单位公布"
theorem rule_6c4a53bd9021_11 (f : Key → Fact) :
    evaluate check_6c4a53bd9021_11 f = .opposed ↔ Opposed check_6c4a53bd9021_11 f :=
  opposed_iff _ _
example : probes check_6c4a53bd9021_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第二十二条（节选）　未经批准，任何单位和个人不得占用道路开展竞技性、规模性骑行活动。
批准或同意等前提
-/
def check_3b6d4c5db074_22 : Clause := .ban "未经批准" "任何单位和个人" "占用道路开展竞技性、规模性骑行活动"
theorem rule_3b6d4c5db074_22 (f : Key → Fact) :
    evaluate check_3b6d4c5db074_22 f = .opposed ↔ Opposed check_3b6d4c5db074_22 f :=
  opposed_iff _ _
example : probes check_3b6d4c5db074_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
