import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0bcc604ae9f4_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0bcc604ae9f4_32 (e : Evidence) :
    review check_0bcc604ae9f4_32 e = .entryMet ↔ entryConditions check_0bcc604ae9f4_32 e :=
  entry_iff check_0bcc604ae9f4_32 e
example : tests check_0bcc604ae9f4_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告，经主席团审议通过后，印发会议。
会议议程入口核对
-/
def check_0bcc604ae9f4_33 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告，经主席团审议通过后，印发会议"⟩
theorem rule_0bcc604ae9f4_33 (e : Evidence) :
    review check_0bcc604ae9f4_33 e = .entryMet ↔ entryConditions check_0bcc604ae9f4_33 e :=
  entry_iff check_0bcc604ae9f4_33 e
example : tests check_0bcc604ae9f4_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，经主任会议决定，可以经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_0bcc604ae9f4_44 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "各方面意见比较一致的，经主任会议决定，可以经两次常务委员会会议审议后交付表决"⟩
theorem rule_0bcc604ae9f4_44 (e : Evidence) :
    review check_0bcc604ae9f4_44 e = .entryMet ↔ entryConditions check_0bcc604ae9f4_44 e :=
  entry_iff check_0bcc604ae9f4_44 e
example : tests check_0bcc604ae9f4_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十五条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会办事机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_0bcc604ae9f4_55 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会办事机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_0bcc604ae9f4_55 (e : Evidence) :
    review check_0bcc604ae9f4_55 e = .entryMet ↔ entryConditions check_0bcc604ae9f4_55 e :=
  entry_iff check_0bcc604ae9f4_55 e
example : tests check_0bcc604ae9f4_55 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十七条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_0bcc604ae9f4_57 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_0bcc604ae9f4_57 (e : Evidence) :
    review check_0bcc604ae9f4_57 e = .entryMet ↔ entryConditions check_0bcc604ae9f4_57 e :=
  entry_iff check_0bcc604ae9f4_57 e
example : tests check_0bcc604ae9f4_57 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
