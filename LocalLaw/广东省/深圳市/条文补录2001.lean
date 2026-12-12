import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十三条（节选）　申请义工服务，应当提交下列资料：（一）义工服务书面申请；（二）申请人的身份证明或者单位证明；（三）申请服务的项目说明及其它有关材料。
清单义务适用
-/
def check_859ead5dff3e_23 : Rule := ⟨.duty, "申请义工服务，应当提交下列资料：", ["义工服务书面申请", "申请人的身份证明或者单位证明", "申请服务的项目说明及其它有关材料"]⟩
theorem rule_859ead5dff3e_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_859ead5dff3e_23.items[k]? = some s) (a : eligible e s) :
    review check_859ead5dff3e_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_859ead5dff3e_23 e k s h a
example : tests check_859ead5dff3e_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十三条（节选）　对计划草案应当重点审查以下内容：（一）计划编制的指导思想是否符合党和国家的路线、方针和政策，是否反映了本市经济生活和社会发展的实际要求；（二）计划安排的主要目标和指标是否符合已经确定的指导思想；（三）计划安排的措施是否与确定的目标和指标相衔接，是否符合国家法律、政策的规定，是否切实可行；（四）对人民群众普遍关心的热点问题的解决措施；（五）对本地区经济社会发展、环境生态有重大影响，或者投资额较大的固定资产投资项目。
清单义务适用
-/
def check_4900fe93bf39_13 : Rule := ⟨.duty, "对计划草案应当重点审查以下内容：", ["计划编制的指导思想是否符合党和国家的路线、方针和政策，是否反映了本市经济生活和社会发展的实际要求", "计划安排的主要目标和指标是否符合已经确定的指导思想", "计划安排的措施是否与确定的目标和指标相衔接，是否符合国家法律、政策的规定，是否切实可行", "对人民群众普遍关心的热点问题的解决措施", "对本地区经济社会发展、环境生态有重大影响，或者投资额较大的固定资产投资项目"]⟩
theorem rule_4900fe93bf39_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_4900fe93bf39_13.items[k]? = some s) (a : eligible e s) :
    review check_4900fe93bf39_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4900fe93bf39_13 e k s h a
example : tests check_4900fe93bf39_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十五条（节选）　对预算草案应当重点审查以下内容：（一）预算编制的指导思想是否符合党和国家的路崐线、方针和政策，是否反映了本市经济生活和社会发展的实际要求；（二）预算编制是否符合预算法和有关法律、法规的要求，预算结构是否合理。
清单义务适用
-/
def check_4900fe93bf39_15 : Rule := ⟨.duty, "对预算草案应当重点审查以下内容：", ["预算编制的指导思想是否符合党和国家的路崐线、方针和政策，是否反映了本市经济生活和社会发展的实际要求", "预算编制是否符合预算法和有关法律、法规的要求，预算结构是否合理"]⟩
theorem rule_4900fe93bf39_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_4900fe93bf39_15.items[k]? = some s) (a : eligible e s) :
    review check_4900fe93bf39_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4900fe93bf39_15 e k s h a
example : tests check_4900fe93bf39_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第十二条（节选）　特许经营可以采取下列形式：（一）在一定期限内，将项目授予经营者建设、经营，期限届满后无偿移交给市政府；（二）在一定期限内，将公用设施移交经营者经营，期限届满后无偿移交给市政府；（三）在一定期限内，委托经营者提供某项公共服务；（四）法律、法规规定的其他方式。
清单许可适用
-/
def check_0549520b35d8_12 : Rule := ⟨.option, "特许经营可以采取下列形式：", ["在一定期限内，将项目授予经营者建设、经营，期限届满后无偿移交给市政府", "在一定期限内，将公用设施移交经营者经营，期限届满后无偿移交给市政府", "在一定期限内，委托经营者提供某项公共服务", "法律、法规规定的其他方式"]⟩
theorem rule_0549520b35d8_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_0549520b35d8_12.items[k]? = some s) (a : eligible e s) :
    review check_0549520b35d8_12 e (k+1) = resolve .option (e.acted s) :=
  applicable check_0549520b35d8_12 e k s h a
example : tests check_0549520b35d8_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十二条（节选）　游泳池、海滨游泳场等游泳场所的管理责任单位应当履行下列安全管理职责：（一）建立健全各项安全管理制度，配备相应的救生人员；（二）保证水质符合国家规定的标准；（三）设有能通观全场的监视(指挥)台、通讯联络广播设施和载有管理规则及其他必要事项的告示牌；（四）配备与游泳场所相适应的救生设备和器材；（五）海滨游泳场应当设置表示危险区域的标志和安全网。
清单义务适用
-/
def check_622b7411ad0a_42 : Rule := ⟨.duty, "游泳池、海滨游泳场等游泳场所的管理责任单位应当履行下列安全管理职责：", ["建立健全各项安全管理制度，配备相应的救生人员", "保证水质符合国家规定的标准", "设有能通观全场的监视(指挥)台、通讯联络广播设施和载有管理规则及其他必要事项的告示牌", "配备与游泳场所相适应的救生设备和器材", "海滨游泳场应当设置表示危险区域的标志和安全网"]⟩
theorem rule_622b7411ad0a_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_622b7411ad0a_42.items[k]? = some s) (a : eligible e s) :
    review check_622b7411ad0a_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_622b7411ad0a_42 e k s h a
example : tests check_622b7411ad0a_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第十七条（节选）　工会会员大会或者会员代表大会行使下列职权：（一）审议和批准工会委员会的工作报告；（二）审议和批准工会委员会的经费收支情况报告和经费审查委员会的工作报告；（三）选举、罢免工会主席、副主席、常务委员、委员和经费审查委员会成员；（四）审议、决定法律、法规和工会章程规定的其他事项。
清单职权适用
-/
def check_9e380eab44db_17 : Rule := ⟨.power, "工会会员大会或者会员代表大会行使下列职权：", ["审议和批准工会委员会的工作报告", "审议和批准工会委员会的经费收支情况报告和经费审查委员会的工作报告", "选举、罢免工会主席、副主席、常务委员、委员和经费审查委员会成员", "审议、决定法律、法规和工会章程规定的其他事项"]⟩
theorem rule_9e380eab44db_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_9e380eab44db_17.items[k]? = some s) (a : eligible e s) :
    review check_9e380eab44db_17 e (k+1) = resolve .power (e.acted s) :=
  applicable check_9e380eab44db_17 e k s h a
example : tests check_9e380eab44db_17 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十三条（节选）　有关专门委员会或者工作机构负责下列工作：（一）拟订执法检查工作方案，提请主任会议讨论决定并向社会公布；（二）执法检查活动的联络、协调、安排等具体工作；（三）组织有关问题的调研、评估；（四）草拟执法检查报告；（五）有关执法检查的其他工作。
清单职责适用
-/
def check_8fc50242d53c_13 : Rule := ⟨.responsibility, "有关专门委员会或者工作机构负责下列工作：", ["拟订执法检查工作方案，提请主任会议讨论决定并向社会公布", "执法检查活动的联络、协调、安排等具体工作", "组织有关问题的调研、评估", "草拟执法检查报告", "有关执法检查的其他工作"]⟩
theorem rule_8fc50242d53c_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_8fc50242d53c_13.items[k]? = some s) (a : eligible e s) :
    review check_8fc50242d53c_13 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_8fc50242d53c_13 e k s h a
example : tests check_8fc50242d53c_13 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十一条（节选）　新建工程项目的建筑废弃物减排及处理方案应当包括以下内容：（一）工程名称、建筑面积、地点；（二）建设单位、施工单位、监理单位、运输单位的名称及其法定代表人姓名；（三）建筑废弃物的种类、数量；（四）建筑废弃物减量措施、现场分类以及回收利用方案、污染防治措施；（五）建筑废弃物的运输路线、受纳场所。
清单义务适用
-/
def check_520bbccb31f3_21 : Rule := ⟨.duty, "新建工程项目的建筑废弃物减排及处理方案应当包括以下内容：", ["工程名称、建筑面积、地点", "建设单位、施工单位、监理单位、运输单位的名称及其法定代表人姓名", "建筑废弃物的种类、数量", "建筑废弃物减量措施、现场分类以及回收利用方案、污染防治措施", "建筑废弃物的运输路线、受纳场所"]⟩
theorem rule_520bbccb31f3_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_520bbccb31f3_21.items[k]? = some s) (a : eligible e s) :
    review check_520bbccb31f3_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_520bbccb31f3_21 e k s h a
example : tests check_520bbccb31f3_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十五条（节选）　申请人申请辅助性法律援助，应当符合以下条件：（一）家庭经济状况高于本条例第十三条规定的经济困难标准，但低于本市上年度在岗职工人均月工资水平；（二）申请事项符合本条例第四十六条规定的辅助性法律援助案件范围；（三）争议标的不低于人民币三万元。
清单义务适用
-/
def check_f5ff2b8418a7_45 : Rule := ⟨.duty, "申请人申请辅助性法律援助，应当符合以下条件：", ["家庭经济状况高于本条例第十三条规定的经济困难标准，但低于本市上年度在岗职工人均月工资水平", "申请事项符合本条例第四十六条规定的辅助性法律援助案件范围", "争议标的不低于人民币三万元"]⟩
theorem rule_f5ff2b8418a7_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_f5ff2b8418a7_45.items[k]? = some s) (a : eligible e s) :
    review check_f5ff2b8418a7_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f5ff2b8418a7_45 e k s h a
example : tests check_f5ff2b8418a7_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十七条（节选）　休闲船舶应当遵守下列航行规定：（一）在划定的区域内活动；（二）避开航道、锚地和交通密集区；（三）在核定的定额范围内载客，并在显著位置标明载客定额；（四）开敞式船舶的乘客应当穿着救生衣。
清单义务适用
-/
def check_160e86615b3c_17 : Rule := ⟨.duty, "休闲船舶应当遵守下列航行规定：", ["在划定的区域内活动", "避开航道、锚地和交通密集区", "在核定的定额范围内载客，并在显著位置标明载客定额", "开敞式船舶的乘客应当穿着救生衣"]⟩
theorem rule_160e86615b3c_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_160e86615b3c_17.items[k]? = some s) (a : eligible e s) :
    review check_160e86615b3c_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_160e86615b3c_17 e k s h a
example : tests check_160e86615b3c_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
