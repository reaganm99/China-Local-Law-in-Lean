import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十九条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的十五日前将地方性法规草案发给市人民代表大会代表，
日数提前量核对
-/
def check_bfd4409ecff7_29 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给市人民代表大会代表", .days, 15, false⟩
theorem rule_bfd4409ecff7_29 (e : Evidence) :
    review check_bfd4409ecff7_29 e = .met ↔ fulfilled check_bfd4409ecff7_29 e :=
  met_iff check_bfd4409ecff7_29 e
example : tests check_bfd4409ecff7_29 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，应当在会议举行的五日前将地方性法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_bfd4409ecff7_32 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，", "会议举行的", "将地方性法规草案发给常务委员会组成人员", .days, 5, false⟩
theorem rule_bfd4409ecff7_32 (e : Evidence) :
    review check_bfd4409ecff7_32 e = .met ↔ fulfilled check_bfd4409ecff7_32 e :=
  met_iff check_bfd4409ecff7_32 e
example : tests check_bfd4409ecff7_32 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第九条（节选）　校车使用许可有效期为三年，校车服务提供者、配备校车的学校需要延续校车使用许可有效期的，应当在有效期届满三十日前提交申请。
日数提前量核对
-/
def check_ed2472ebe6fb_9 : Rule := ⟨"校车使用许可有效期为三年，校车服务提供者、配备校车的学校需要延续校车使用许可有效期的，", "有效期届满", "提交申请", .days, 30, false⟩
theorem rule_ed2472ebe6fb_9 (e : Evidence) :
    review check_ed2472ebe6fb_9 e = .met ↔ fulfilled check_ed2472ebe6fb_9 e :=
  met_iff check_ed2472ebe6fb_9 e
example : tests check_ed2472ebe6fb_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
