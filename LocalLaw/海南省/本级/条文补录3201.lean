import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十三条（节选）　省人大常委会决定提请省人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案印发给代表，
月数提前量核对
-/
def check_f96c7ddec92d_23 : Rule := ⟨"省人大常委会决定提请省人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案印发给代表", .months, 1, false⟩
theorem rule_f96c7ddec92d_23 (e : Evidence) :
    review check_f96c7ddec92d_23 e = .met ↔ fulfilled check_f96c7ddec92d_23 e :=
  met_iff check_f96c7ddec92d_23 e
example : tests check_f96c7ddec92d_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第十三条（节选）　有效期满后，燃气经营者继续从事燃气经营活动的，应当在许可证有效期满九十日前向原核发部门提出换证申请，经审查合格后换领新证。
日数提前量核对
-/
def check_1f668803a248_13 : Rule := ⟨"有效期满后，燃气经营者继续从事燃气经营活动的，", "许可证有效期满", "向原核发部门提出换证申请，经审查合格后换领新证", .days, 90, false⟩
theorem rule_1f668803a248_13 (e : Evidence) :
    review check_1f668803a248_13 e = .met ↔ fulfilled check_1f668803a248_13 e :=
  met_iff check_1f668803a248_13 e
example : tests check_1f668803a248_13 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十一条（节选）　协商代表一经产生，应当在首次协商会议召开五日前书面告知对方。
日数提前量核对
-/
def check_c4ae13643224_11 : Rule := ⟨"协商代表一经产生，", "首次协商会议召开", "书面告知对方", .days, 5, false⟩
theorem rule_c4ae13643224_11 (e : Evidence) :
    review check_c4ae13643224_11 e = .met ↔ fulfilled check_c4ae13643224_11 e :=
  met_iff check_c4ae13643224_11 e
example : tests check_c4ae13643224_11 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
