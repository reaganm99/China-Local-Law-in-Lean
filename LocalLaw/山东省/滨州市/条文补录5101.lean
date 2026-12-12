import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_de3dc0281809_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_de3dc0281809_30 (e : Evidence) :
    review check_de3dc0281809_30 e = .entryMet ↔ entryConditions check_de3dc0281809_30 e :=
  entry_iff check_de3dc0281809_30 e
example : tests check_de3dc0281809_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_de3dc0281809_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_de3dc0281809_31 (e : Evidence) :
    review check_de3dc0281809_31 e = .entryMet ↔ entryConditions check_de3dc0281809_31 e :=
  entry_iff check_de3dc0281809_31 e
example : tests check_de3dc0281809_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，审议前应当由起草部门、单位的负责人向常务委员会组成人员介绍有关立法情况。
会议议程入口核对
-/
def check_de3dc0281809_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "审议前应当由起草部门、单位的负责人向常务委员会组成人员介绍有关立法情况"⟩
theorem rule_de3dc0281809_42 (e : Evidence) :
    review check_de3dc0281809_42 e = .entryMet ↔ entryConditions check_de3dc0281809_42 e :=
  entry_iff check_de3dc0281809_42 e
example : tests check_de3dc0281809_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决；
会议议程入口核对
-/
def check_de3dc0281809_44 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_de3dc0281809_44 (e : Evidence) :
    review check_de3dc0281809_44 e = .entryMet ↔ entryConditions check_de3dc0281809_44 e :=
  entry_iff check_de3dc0281809_44 e
example : tests check_de3dc0281809_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第五十一条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_de3dc0281809_51 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_de3dc0281809_51 (e : Evidence) :
    review check_de3dc0281809_51 e = .entryMet ↔ entryConditions check_de3dc0281809_51 e :=
  entry_iff check_de3dc0281809_51 e
example : tests check_de3dc0281809_51 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
