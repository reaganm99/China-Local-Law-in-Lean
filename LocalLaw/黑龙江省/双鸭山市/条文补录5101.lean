import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_51f6c3c38542_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_51f6c3c38542_31 (e : Evidence) :
    review check_51f6c3c38542_31 e = .entryMet ↔ entryConditions check_51f6c3c38542_31 e :=
  entry_iff check_51f6c3c38542_31 e
example : tests check_51f6c3c38542_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议。
会议议程入口核对
-/
def check_51f6c3c38542_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议"⟩
theorem rule_51f6c3c38542_32 (e : Evidence) :
    review check_51f6c3c38542_32 e = .entryMet ↔ entryConditions check_51f6c3c38542_32 e :=
  entry_iff check_51f6c3c38542_32 e
example : tests check_51f6c3c38542_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十七条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当就地方性法规案的有关问题进行调查研究，听取各方面意见。
会议议程入口核对
-/
def check_51f6c3c38542_47 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "法制委员会、有关专门委员会和常务委员会工作机构应当就地方性法规案的有关问题进行调查研究，听取各方面意见"⟩
theorem rule_51f6c3c38542_47 (e : Evidence) :
    review check_51f6c3c38542_47 e = .entryMet ↔ entryConditions check_51f6c3c38542_47 e :=
  entry_iff check_51f6c3c38542_47 e
example : tests check_51f6c3c38542_47 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十九条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见，分送法制委员会、有关专门委员会和常务委员会工作机构，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_51f6c3c38542_49 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见，分送法制委员会、有关专门委员会和常务委员会工作机构，并根据需要，印发常务委员会会议"⟩
theorem rule_51f6c3c38542_49 (e : Evidence) :
    review check_51f6c3c38542_49 e = .entryMet ↔ entryConditions check_51f6c3c38542_49 e :=
  entry_iff check_51f6c3c38542_49 e
example : tests check_51f6c3c38542_49 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
