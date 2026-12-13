import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第七条（节选）　自治区人民代表大会会议举行前，自治区人民代表大会常务委员会进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_86c365e18969_7 : Rule :=
  ⟨"自治区人民代表大会会议举行前，自治区人民代表大会常务委员会进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_86c365e18969_7 (i : Nat) (e : Evidence) :
    review check_86c365e18969_7 i e = positive check_86c365e18969_7.mode ↔
    e.scope check_86c365e18969_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_86c365e18969_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_86c365e18969_7 i e
example : tests check_86c365e18969_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会每次全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）代表提出议案截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_86c365e18969_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会每次全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "代表提出议案截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_86c365e18969_13 (i : Nat) (e : Evidence) :
    review check_86c365e18969_13 i e = positive check_86c365e18969_13.mode ↔
    e.scope check_86c365e18969_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_86c365e18969_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_86c365e18969_13 i e
example : tests check_86c365e18969_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
