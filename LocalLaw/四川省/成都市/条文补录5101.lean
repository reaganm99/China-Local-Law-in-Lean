import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向大会主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_13842227fe27_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向大会主席团提出审议意见，并印发会议"⟩
theorem rule_13842227fe27_32 (e : Evidence) :
    review check_13842227fe27_32 e = .entryMet ↔ entryConditions check_13842227fe27_32 e :=
  entry_iff check_13842227fe27_32 e
example : tests check_13842227fe27_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，由主任会议决定，可以经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_13842227fe27_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各方面的意见比较一致的，由主任会议决定，可以经两次常务委员会会议审议后交付表决"⟩
theorem rule_13842227fe27_40 (e : Evidence) :
    review check_13842227fe27_40 e = .entryMet ↔ entryConditions check_13842227fe27_40 e :=
  entry_iff check_13842227fe27_40 e
example : tests check_13842227fe27_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者作部分修改，且各方面的意见比较一致的，或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_13842227fe27_41 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "调整事项较为单一或者作部分修改，且各方面的意见比较一致的，或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_13842227fe27_41 (e : Evidence) :
    review check_13842227fe27_41 e = .entryMet ↔ entryConditions check_13842227fe27_41 e :=
  entry_iff check_13842227fe27_41 e
example : tests check_13842227fe27_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十八条（节选）　列入常务委员会会议议程的法规案，常务委员会办公厅应当收集整理分组审议的意见，印送常务委员会组成人员、法制委员会、有关专门委员会、常务委员会法制工作机构和有关部门。
会议议程入口核对
-/
def check_13842227fe27_48 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会办公厅应当收集整理分组审议的意见，印送常务委员会组成人员、法制委员会、有关专门委员会、常务委员会法制工作机构和有关部门"⟩
theorem rule_13842227fe27_48 (e : Evidence) :
    review check_13842227fe27_48 e = .entryMet ↔ entryConditions check_13842227fe27_48 e :=
  entry_iff check_13842227fe27_48 e
example : tests check_13842227fe27_48 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十九条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当由提案人向主任会议说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_13842227fe27_49 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当由提案人向主任会议说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_13842227fe27_49 (e : Evidence) :
    review check_13842227fe27_49 e = .entryMet ↔ entryConditions check_13842227fe27_49 e :=
  entry_iff check_13842227fe27_49 e
example : tests check_13842227fe27_49 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
