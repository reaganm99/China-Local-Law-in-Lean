import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第五条（节选）　专门委员会组成人员人选应当为市人民代表大会代表；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35651e14deb9_5 : Rule :=
  ⟨"专门委员会组成人员人选", "本分句依上下文确定的适用主体", "", "为市人民代表大会代表", .duty⟩
theorem rule_35651e14deb9_5 (e : Evidence) :
    review check_35651e14deb9_5 e = outcome check_35651e14deb9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_35651e14deb9_5.context = .yes ∧ e.party check_35651e14deb9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35651e14deb9_5.action = .yes ∧ qualification check_35651e14deb9_5 e = .yes :=
  review_iff check_35651e14deb9_5 e
example : tests check_35651e14deb9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十三条（节选）　自有住房面积低于本市规定的住房保障面积标准，且符合本条例第二十二条第一款除第四项规定以外条件的家庭或者单身居民，可以申请货币补贴。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7257f4aa1490_23 : Rule :=
  ⟨"自有住房面积低于本市规定的住房保障面积标准，且符合本条例第二十二条第一款除第四项规定以外条件的家庭或者单身居民，", "本分句依上下文确定的适用主体", "", "申请货币补贴", .choice⟩
theorem rule_7257f4aa1490_23 (e : Evidence) :
    review check_7257f4aa1490_23 e = outcome check_7257f4aa1490_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7257f4aa1490_23.context = .yes ∧ e.party check_7257f4aa1490_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7257f4aa1490_23.action = .yes ∧ qualification check_7257f4aa1490_23 e = .yes :=
  review_iff check_7257f4aa1490_23 e
example : tests check_7257f4aa1490_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第三十九条（节选）　大型货车和装载危险品的机动车不得进入住宅区停放。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e77d893e5646_39 : Rule :=
  ⟨"大型货车和装载危险品的机动车", "本分句依上下文确定的适用主体", "", "进入住宅区停放", .ban⟩
theorem rule_e77d893e5646_39 (e : Evidence) :
    review check_e77d893e5646_39 e = outcome check_e77d893e5646_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77d893e5646_39.context = .yes ∧ e.party check_e77d893e5646_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77d893e5646_39.action = .yes ∧ qualification check_e77d893e5646_39 e = .yes :=
  review_iff check_e77d893e5646_39 e
example : tests check_e77d893e5646_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第五十二条（节选）　超时停放的车辆阻碍交通或者妨碍执行其他紧急任务的，市公安交管部门可以暂扣车辆并将车辆移至指定地点，并以适当方式告知机动车驾驶人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e77d893e5646_52 : Rule :=
  ⟨"超时停放的车辆阻碍交通或者妨碍执行其他紧急任务的", "市公安交管部门", "", "暂扣车辆并将车辆移至指定地点，并以适当方式告知机动车驾驶人", .choice⟩
theorem rule_e77d893e5646_52 (e : Evidence) :
    review check_e77d893e5646_52 e = outcome check_e77d893e5646_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77d893e5646_52.context = .yes ∧ e.party check_e77d893e5646_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77d893e5646_52.action = .yes ∧ qualification check_e77d893e5646_52 e = .yes :=
  review_iff check_e77d893e5646_52 e
example : tests check_e77d893e5646_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第十一条（节选）　同一行业的特许经营权应当授予两个以上的经营者；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0549520b35d8_11 : Rule :=
  ⟨"同一行业的特许经营权", "本分句依上下文确定的适用主体", "", "授予两个以上的经营者", .duty⟩
theorem rule_0549520b35d8_11 (e : Evidence) :
    review check_0549520b35d8_11 e = outcome check_0549520b35d8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0549520b35d8_11.context = .yes ∧ e.party check_0549520b35d8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0549520b35d8_11.action = .yes ∧ qualification check_0549520b35d8_11 e = .yes :=
  review_iff check_0549520b35d8_11 e
example : tests check_0549520b35d8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十七条（节选）　经营者不得利用特许经营的优势地位，强制、限定、阻碍用户购买某种产品，或者有其他侵害消费者合法权益的行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0549520b35d8_27 : Rule :=
  ⟨"经营者", "经营者", "", "利用特许经营的优势地位，强制、限定、阻碍用户购买某种产品，或者有其他侵害消费者合法权益的行为", .ban⟩
theorem rule_0549520b35d8_27 (e : Evidence) :
    review check_0549520b35d8_27 e = outcome check_0549520b35d8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0549520b35d8_27.context = .yes ∧ e.party check_0549520b35d8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0549520b35d8_27.action = .yes ∧ qualification check_0549520b35d8_27 e = .yes :=
  review_iff check_0549520b35d8_27 e
example : tests check_0549520b35d8_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第十七条（节选）　市、区主管部门和畜牧兽医行政管理部门应当建立犬只管理和服务的电子信息系统，为公众提供相关信息和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34e6d804f432_17 : Rule :=
  ⟨"市、区主管部门和畜牧兽医行政管理部门", "市、区主管部门和畜牧兽医行政管理部门", "", "建立犬只管理和服务的电子信息系统，为公众提供相关信息和服务", .duty⟩
theorem rule_34e6d804f432_17 (e : Evidence) :
    review check_34e6d804f432_17 e = outcome check_34e6d804f432_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e6d804f432_17.context = .yes ∧ e.party check_34e6d804f432_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e6d804f432_17.action = .yes ∧ qualification check_34e6d804f432_17 e = .yes :=
  review_iff check_34e6d804f432_17 e
example : tests check_34e6d804f432_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十二条（节选）　市人民代表大会专门委员会和常务委员会工作机构，应当根据维护法制统一的原则和改革发展的需要，按照各自的职责范围，适时对有关法规进行清理，向主任会议提出清理情况的报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eed50226ea34_82 : Rule :=
  ⟨"市人民代表大会专门委员会和常务委员会工作机构，", "本分句依上下文确定的适用主体", "", "根据维护法制统一的原则和改革发展的需要，按照各自的职责范围，适时对有关法规进行清理，向主任会议提出清理情况的报告", .duty⟩
theorem rule_eed50226ea34_82 (e : Evidence) :
    review check_eed50226ea34_82 e = outcome check_eed50226ea34_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed50226ea34_82.context = .yes ∧ e.party check_eed50226ea34_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed50226ea34_82.action = .yes ∧ qualification check_eed50226ea34_82 e = .yes :=
  review_iff check_eed50226ea34_82 e
example : tests check_eed50226ea34_82 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第十四条（节选）　员工工资应当从用人单位与员工建立劳动关系之日起计发至劳动关系解除或者终止之日。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ddc9235b69d_14 : Rule :=
  ⟨"员工工资", "本分句依上下文确定的适用主体", "", "从用人单位与员工建立劳动关系之日起计发至劳动关系解除或者终止之日", .duty⟩
theorem rule_6ddc9235b69d_14 (e : Evidence) :
    review check_6ddc9235b69d_14 e = outcome check_6ddc9235b69d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ddc9235b69d_14.context = .yes ∧ e.party check_6ddc9235b69d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ddc9235b69d_14.action = .yes ∧ qualification check_6ddc9235b69d_14 e = .yes :=
  review_iff check_6ddc9235b69d_14 e
example : tests check_6ddc9235b69d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十六条（节选）　实行综合计算工时制度的员工，在综合计算工时周期内，实际工作时间达到正常工作时间后的休息期间，用人单位应当视为提供正常劳动并支付工资。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ddc9235b69d_26 : Rule :=
  ⟨"实行综合计算工时制度的员工，在综合计算工时周期内，实际工作时间达到正常工作时间后的休息期间", "用人单位", "", "视为提供正常劳动并支付工资", .duty⟩
theorem rule_6ddc9235b69d_26 (e : Evidence) :
    review check_6ddc9235b69d_26 e = outcome check_6ddc9235b69d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ddc9235b69d_26.context = .yes ∧ e.party check_6ddc9235b69d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ddc9235b69d_26.action = .yes ∧ qualification check_6ddc9235b69d_26 e = .yes :=
  review_iff check_6ddc9235b69d_26 e
example : tests check_6ddc9235b69d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十五条（节选）　学校应当对教育教学设施进行定期检查、维护，并记录检查、维护情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63f3a9233628_25 : Rule :=
  ⟨"学校", "学校", "", "对教育教学设施进行定期检查、维护，并记录检查、维护情况", .duty⟩
theorem rule_63f3a9233628_25 (e : Evidence) :
    review check_63f3a9233628_25 e = outcome check_63f3a9233628_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_25.context = .yes ∧ e.party check_63f3a9233628_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_25.action = .yes ∧ qualification check_63f3a9233628_25 e = .yes :=
  review_iff check_63f3a9233628_25 e
example : tests check_63f3a9233628_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十四条（节选）　非本校教职员工、学生未经允许不得进入学校区域。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63f3a9233628_34 : Rule :=
  ⟨"非本校教职员工、学生未经允许", "本分句依上下文确定的适用主体", "", "进入学校区域", .ban⟩
theorem rule_63f3a9233628_34 (e : Evidence) :
    review check_63f3a9233628_34 e = outcome check_63f3a9233628_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_34.context = .yes ∧ e.party check_63f3a9233628_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_34.action = .yes ∧ qualification check_63f3a9233628_34 e = .yes :=
  review_iff check_63f3a9233628_34 e
example : tests check_63f3a9233628_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十一条（节选）　气象灾害预警信号生效学校停课时，学校应当按照气象灾害处置预案安排教职员工到校，保证到校学生的安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63f3a9233628_51 : Rule :=
  ⟨"气象灾害预警信号生效学校停课时", "学校", "", "按照气象灾害处置预案安排教职员工到校，保证到校学生的安全", .duty⟩
theorem rule_63f3a9233628_51 (e : Evidence) :
    review check_63f3a9233628_51 e = outcome check_63f3a9233628_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_51.context = .yes ∧ e.party check_63f3a9233628_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_51.action = .yes ∧ qualification check_63f3a9233628_51 e = .yes :=
  review_iff check_63f3a9233628_51 e
example : tests check_63f3a9233628_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第七条（节选）　报纸、广播电视、网络等媒体负有进行安全管理宣传教育的义务，应当配合应急管理部门和有关部门进行安全管理宣传教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_622b7411ad0a_7 : Rule :=
  ⟨"报纸、广播电视、网络等媒体负有进行安全管理宣传教育的义务，", "本分句依上下文确定的适用主体", "", "配合应急管理部门和有关部门进行安全管理宣传教育", .duty⟩
theorem rule_622b7411ad0a_7 (e : Evidence) :
    review check_622b7411ad0a_7 e = outcome check_622b7411ad0a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_7.context = .yes ∧ e.party check_622b7411ad0a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_7.action = .yes ∧ qualification check_622b7411ad0a_7 e = .yes :=
  review_iff check_622b7411ad0a_7 e
example : tests check_622b7411ad0a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第二十条（节选）　受理举报的部门应当依职权立案调查处理，并将处理结果抄送安全管理社会监督员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_622b7411ad0a_20 : Rule :=
  ⟨"受理举报的部门", "受理举报的部门", "", "依职权立案调查处理，并将处理结果抄送安全管理社会监督员", .duty⟩
theorem rule_622b7411ad0a_20 (e : Evidence) :
    review check_622b7411ad0a_20 e = outcome check_622b7411ad0a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_20.context = .yes ∧ e.party check_622b7411ad0a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_20.action = .yes ∧ qualification check_622b7411ad0a_20 e = .yes :=
  review_iff check_622b7411ad0a_20 e
example : tests check_622b7411ad0a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第二十三条（节选）　市应急管理部门组织本条第一款规定考核的，不得收取任何费用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_622b7411ad0a_23 : Rule :=
  ⟨"市应急管理部门组织本条第一款规定考核的，", "本分句依上下文确定的适用主体", "", "收取任何费用", .ban⟩
theorem rule_622b7411ad0a_23 (e : Evidence) :
    review check_622b7411ad0a_23 e = outcome check_622b7411ad0a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_23.context = .yes ∧ e.party check_622b7411ad0a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_23.action = .yes ∧ qualification check_622b7411ad0a_23 e = .yes :=
  review_iff check_622b7411ad0a_23 e
example : tests check_622b7411ad0a_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十二条（节选）　仲裁机构对由法律援助机构提供法律援助的案件，应当在调解或者作出仲裁裁决后七个工作日内，通知承办的法律援助人员领取调解书或者仲裁裁决书副本。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5ff2b8418a7_42 : Rule :=
  ⟨"仲裁机构对由法律援助机构提供法律援助的案件，", "本分句依上下文确定的适用主体", "", "在调解或者作出仲裁裁决后七个工作日内，通知承办的法律援助人员领取调解书或者仲裁裁决书副本", .duty⟩
theorem rule_f5ff2b8418a7_42 (e : Evidence) :
    review check_f5ff2b8418a7_42 e = outcome check_f5ff2b8418a7_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5ff2b8418a7_42.context = .yes ∧ e.party check_f5ff2b8418a7_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5ff2b8418a7_42.action = .yes ∧ qualification check_f5ff2b8418a7_42 e = .yes :=
  review_iff check_f5ff2b8418a7_42 e
example : tests check_f5ff2b8418a7_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第六条（节选）　船舶、设施应当按照国家规定的配员要求配备合格的船员和人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_160e86615b3c_6 : Rule :=
  ⟨"船舶、设施", "船舶、设施", "", "按照国家规定的配员要求配备合格的船员和人员", .duty⟩
theorem rule_160e86615b3c_6 (e : Evidence) :
    review check_160e86615b3c_6 e = outcome check_160e86615b3c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_160e86615b3c_6.context = .yes ∧ e.party check_160e86615b3c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_160e86615b3c_6.action = .yes ∧ qualification check_160e86615b3c_6 e = .yes :=
  review_iff check_160e86615b3c_6 e
example : tests check_160e86615b3c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十三条（节选）　价格鉴证人应当依法履行保密义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea2de79a9e9e_13 : Rule :=
  ⟨"价格鉴证人", "本分句依上下文确定的适用主体", "依法", "履行保密义务", .duty⟩
theorem rule_ea2de79a9e9e_13 (e : Evidence) :
    review check_ea2de79a9e9e_13 e = outcome check_ea2de79a9e9e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2de79a9e9e_13.context = .yes ∧ e.party check_ea2de79a9e9e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2de79a9e9e_13.action = .yes ∧ qualification check_ea2de79a9e9e_13 e = .yes :=
  review_iff check_ea2de79a9e9e_13 e
example : tests check_ea2de79a9e9e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十六条（节选）　价格鉴证结论所确认的涉案物品的价格，可以作为该涉案物品拍卖的保留价。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea2de79a9e9e_26 : Rule :=
  ⟨"价格鉴证结论所确认的涉案物品的价格，", "本分句依上下文确定的适用主体", "", "作为该涉案物品拍卖的保留价", .choice⟩
theorem rule_ea2de79a9e9e_26 (e : Evidence) :
    review check_ea2de79a9e9e_26 e = outcome check_ea2de79a9e9e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2de79a9e9e_26.context = .yes ∧ e.party check_ea2de79a9e9e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2de79a9e9e_26.action = .yes ∧ qualification check_ea2de79a9e9e_26 e = .yes :=
  review_iff check_ea2de79a9e9e_26 e
example : tests check_ea2de79a9e9e_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第二十条（节选）　在生态公益林范围内，应当严格遵守有关安全用火的规定，防止发生森林火灾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19e478816fca_20 : Rule :=
  ⟨"在生态公益林范围内，", "本分句依上下文确定的适用主体", "", "严格遵守有关安全用火的规定，防止发生森林火灾", .duty⟩
theorem rule_19e478816fca_20 (e : Evidence) :
    review check_19e478816fca_20 e = outcome check_19e478816fca_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_19e478816fca_20.context = .yes ∧ e.party check_19e478816fca_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19e478816fca_20.action = .yes ∧ qualification check_19e478816fca_20 e = .yes :=
  review_iff check_19e478816fca_20 e
example : tests check_19e478816fca_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三十七条（节选）　废弃的年花年桔应当根据植物特性移植栽培；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9757f2a337c_37 : Rule :=
  ⟨"废弃的年花年桔", "本分句依上下文确定的适用主体", "", "根据植物特性移植栽培", .duty⟩
theorem rule_c9757f2a337c_37 (e : Evidence) :
    review check_c9757f2a337c_37 e = outcome check_c9757f2a337c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9757f2a337c_37.context = .yes ∧ e.party check_c9757f2a337c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9757f2a337c_37.action = .yes ∧ qualification check_c9757f2a337c_37 e = .yes :=
  review_iff check_c9757f2a337c_37 e
example : tests check_c9757f2a337c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十二条（节选）　公安、城管和综合执法等行政执法部门，应当按照各自职责做好深圳大运会知识产权的保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dfaa6934c8e3_12 : Rule :=
  ⟨"公安、城管和综合执法等行政执法部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好深圳大运会知识产权的保护工作", .duty⟩
theorem rule_dfaa6934c8e3_12 (e : Evidence) :
    review check_dfaa6934c8e3_12 e = outcome check_dfaa6934c8e3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfaa6934c8e3_12.context = .yes ∧ e.party check_dfaa6934c8e3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfaa6934c8e3_12.action = .yes ∧ qualification check_dfaa6934c8e3_12 e = .yes :=
  review_iff check_dfaa6934c8e3_12 e
example : tests check_dfaa6934c8e3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十二条（节选）　市人民政府有关部门、宝安区和光明区人民政府及其有关部门应当会同东莞市人民政府有关部门、相关镇人民政府开展茅洲河流域水生态环境状况调查与评估，根据评估结果组织实施水生态修复，加强生物多样性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a2904070819_12 : Rule :=
  ⟨"市人民政府有关部门、宝安区和光明区人民政府及其有关部门", "市人民政府有关部门、宝安区和光明区人民政府及其有关部门", "", "会同东莞市人民政府有关部门、相关镇人民政府开展茅洲河流域水生态环境状况调查与评估，根据评估结果组织实施水生态修复，加强生物多样性保护", .duty⟩
theorem rule_2a2904070819_12 (e : Evidence) :
    review check_2a2904070819_12 e = outcome check_2a2904070819_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a2904070819_12.context = .yes ∧ e.party check_2a2904070819_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a2904070819_12.action = .yes ∧ qualification check_2a2904070819_12 e = .yes :=
  review_iff check_2a2904070819_12 e
example : tests check_2a2904070819_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第十四条（节选）　市场经营者可以通过与市场内的农产品经营者签订农产品安全卫生质量协议方式，明确质量安全责任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cff8faa8eba1_14 : Rule :=
  ⟨"市场经营者", "市场经营者", "", "通过与市场内的农产品经营者签订农产品安全卫生质量协议方式，明确质量安全责任", .choice⟩
theorem rule_cff8faa8eba1_14 (e : Evidence) :
    review check_cff8faa8eba1_14 e = outcome check_cff8faa8eba1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cff8faa8eba1_14.context = .yes ∧ e.party check_cff8faa8eba1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cff8faa8eba1_14.action = .yes ∧ qualification check_cff8faa8eba1_14 e = .yes :=
  review_iff check_cff8faa8eba1_14 e
example : tests check_cff8faa8eba1_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第十九条（节选）　需要提供有效验讫印章的，供货人应当提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cff8faa8eba1_19 : Rule :=
  ⟨"需要提供有效验讫印章的，供货人", "本分句依上下文确定的适用主体", "", "提供", .duty⟩
theorem rule_cff8faa8eba1_19 (e : Evidence) :
    review check_cff8faa8eba1_19 e = outcome check_cff8faa8eba1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cff8faa8eba1_19.context = .yes ∧ e.party check_cff8faa8eba1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cff8faa8eba1_19.action = .yes ∧ qualification check_cff8faa8eba1_19 e = .yes :=
  review_iff check_cff8faa8eba1_19 e
example : tests check_cff8faa8eba1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
