import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十九条（节选）　列入常务委员会会议议程的议案，在审议中如有重大问题需要进一步研究的，经主任会议决定，可以暂不付表决，并交有关部门进一步调查研究，提出意见，再由主任会议决定，是否提请下次或者以后的常务委员会会议审议。
会议议程入口核对
-/
def check_5b9d75f7c1e4_19 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中如有重大问题需要进一步研究的，经主任会议决定，可以暂不付表决，并交有关部门进一步调查研究，提出意见，再由主任会议决定，是否提请下次或者以后的常务委员会会议审议"⟩
theorem rule_5b9d75f7c1e4_19 (e : Evidence) :
    review check_5b9d75f7c1e4_19 e = .entryMet ↔ entryConditions check_5b9d75f7c1e4_19 e :=
  entry_iff check_5b9d75f7c1e4_19 e
example : tests check_5b9d75f7c1e4_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十六条（节选）　列入会议议程的地方性法规案，经大会全体会议听取关于该法规草案的说明后，由代表团进行审议。
会议议程入口核对
-/
def check_c00bf9c04d49_26 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "经大会全体会议听取关于该法规草案的说明后，由代表团进行审议"⟩
theorem rule_c00bf9c04d49_26 (e : Evidence) :
    review check_c00bf9c04d49_26 e = .entryMet ↔ entryConditions check_c00bf9c04d49_26 e :=
  entry_iff check_c00bf9c04d49_26 e
example : tests check_c00bf9c04d49_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十八条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_c00bf9c04d49_28 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_c00bf9c04d49_28 (e : Evidence) :
    review check_c00bf9c04d49_28 e = .entryMet ↔ entryConditions check_c00bf9c04d49_28 e :=
  entry_iff check_c00bf9c04d49_28 e
example : tests check_c00bf9c04d49_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十九条（节选）　列入省人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_797d3d25c0f4_29 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_797d3d25c0f4_29 (e : Evidence) :
    review check_797d3d25c0f4_29 e = .entryMet ↔ entryConditions check_797d3d25c0f4_29 e :=
  entry_iff check_797d3d25c0f4_29 e
example : tests check_797d3d25c0f4_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_797d3d25c0f4_30 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_797d3d25c0f4_30 (e : Evidence) :
    review check_797d3d25c0f4_30 e = .entryMet ↔ entryConditions check_797d3d25c0f4_30 e :=
  entry_iff check_797d3d25c0f4_30 e
example : tests check_797d3d25c0f4_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_797d3d25c0f4_39 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_797d3d25c0f4_39 (e : Evidence) :
    review check_797d3d25c0f4_39 e = .entryMet ↔ entryConditions check_797d3d25c0f4_39 e :=
  entry_iff check_797d3d25c0f4_39 e
example : tests check_797d3d25c0f4_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，由有关的专门委员会或者常务委员会工作机构进行审议或者审查，提出意见，印发常务委员会会议。
会议议程入口核对
-/
def check_797d3d25c0f4_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关的专门委员会或者常务委员会工作机构进行审议或者审查，提出意见，印发常务委员会会议"⟩
theorem rule_797d3d25c0f4_40 (e : Evidence) :
    review check_797d3d25c0f4_40 e = .entryMet ↔ entryConditions check_797d3d25c0f4_40 e :=
  entry_iff check_797d3d25c0f4_40 e
example : tests check_797d3d25c0f4_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
