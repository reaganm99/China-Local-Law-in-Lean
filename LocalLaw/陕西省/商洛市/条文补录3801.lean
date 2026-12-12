import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第三条（节选）　城市排水管理工作应当遵循生态优先、系统治理、因地制宜、统筹规划、建管并重、保障安全、综合利用、绿色发展的原则。
原则适用核对
-/
def check_25738959af5e_3 : Rule := ⟨"城市排水管理工作", none, .principle, "生态优先、系统治理、因地制宜、统筹规划、建管并重、保障安全、综合利用、绿色发展的原则",
    "生态优先、系统治理、因地制宜、统筹规划、建管并重、保障安全、综合利用、绿色发展的原则", [], none⟩
theorem rule_25738959af5e_3 (e : Evidence) :
    review check_25738959af5e_3 e = .unmet ↔ gap check_25738959af5e_3 e :=
  gap_iff check_25738959af5e_3 e
example : tests check_25738959af5e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三条（节选）　大气污染防治，应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_b5e6b62656eb_3 : Rule := ⟨"大气污染防治，", none, .principle, "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_b5e6b62656eb_3 (e : Evidence) :
    review check_b5e6b62656eb_3 e = .unmet ↔ gap check_b5e6b62656eb_3 e :=
  gap_iff check_b5e6b62656eb_3 e
example : tests check_b5e6b62656eb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则。
原则适用核对
-/
def check_230b6b215b5e_3 : Rule := ⟨"文明行为促进工作", none, .principle, "法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则",
    "法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则", [], none⟩
theorem rule_230b6b215b5e_3 (e : Evidence) :
    review check_230b6b215b5e_3 e = .unmet ↔ gap check_230b6b215b5e_3 e :=
  gap_iff check_230b6b215b5e_3 e
example : tests check_230b6b215b5e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
