import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十二条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）规定立法权限内本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）对市人民代表大会的法定职责、议事规则等作出规定的；（四）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_ceb1fe453721_12 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["规定立法权限内本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "对市人民代表大会的法定职责、议事规则等作出规定的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_ceb1fe453721_12 (i : Nat) (e : Evidence) :
    review check_ceb1fe453721_12 i e = positive check_ceb1fe453721_12.mode ↔
    e.scope check_ceb1fe453721_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ceb1fe453721_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ceb1fe453721_12 i e
example : tests check_ceb1fe453721_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第九条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和大会秘书长名单草案；（三）决定列席人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_62d3c5eccecc_9 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和大会秘书长名单草案", "决定列席人员名单", "会议的其他准备事项"]⟩
theorem rule_62d3c5eccecc_9 (i : Nat) (e : Evidence) :
    review check_62d3c5eccecc_9 i e = positive check_62d3c5eccecc_9.mode ↔
    e.scope check_62d3c5eccecc_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62d3c5eccecc_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_62d3c5eccecc_9 i e
example : tests check_62d3c5eccecc_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十四条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_62d3c5eccecc_14 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_62d3c5eccecc_14 (i : Nat) (e : Evidence) :
    review check_62d3c5eccecc_14 i e = positive check_62d3c5eccecc_14.mode ↔
    e.scope check_62d3c5eccecc_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62d3c5eccecc_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_62d3c5eccecc_14 i e
example : tests check_62d3c5eccecc_14 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十五条（节选）　县级以上气象主管机构应当组织对下列规划建设项目进行气候可行性论证：（一）国土空间规划；（二）国家、省、市重点建设工程及其他重大建设工程；（三）重大区域性经济开发、区域农（牧）业结构调整项目；（四）大型太阳能、风能等气候资源开发利用项目；（五）其他应当进行气候可行性论证的项目。
按项核对办理要求
-/
def check_a57559c58517_25 : Rule :=
  ⟨"县级以上气象主管机构应当组织对下列规划建设项目进行气候可行性论证：", .duty, ["国土空间规划", "国家、省、市重点建设工程及其他重大建设工程", "重大区域性经济开发、区域农（牧）业结构调整项目", "大型太阳能、风能等气候资源开发利用项目", "其他应当进行气候可行性论证的项目"]⟩
theorem rule_a57559c58517_25 (i : Nat) (e : Evidence) :
    review check_a57559c58517_25 i e = positive check_a57559c58517_25.mode ↔
    e.scope check_a57559c58517_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a57559c58517_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a57559c58517_25 i e
example : tests check_a57559c58517_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
