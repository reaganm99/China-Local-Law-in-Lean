import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第九条（节选）　市容和环境卫生责任区的责任人应当按照本条例规定，做好责任区内的市容和环境卫生工作。
依规办理核对
-/
def check_4d364b380e72_9 : Rule := ⟨"市容和环境卫生责任区的责任人", none, .applyRule, "本条例规定",
    "本条例规定", [], some "做好责任区内的市容和环境卫生工作"⟩
theorem rule_4d364b380e72_9 (e : Evidence) :
    review check_4d364b380e72_9 e = .unmet ↔ gap check_4d364b380e72_9 e :=
  gap_iff check_4d364b380e72_9 e
example : tests check_4d364b380e72_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则。
原则适用核对
-/
def check_3ac8cd2d41a5_3 : Rule := ⟨"文明行为促进工作", none, .principle, "法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则",
    "法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则", [], none⟩
theorem rule_3ac8cd2d41a5_3 (e : Evidence) :
    review check_3ac8cd2d41a5_3 e = .unmet ↔ gap check_3ac8cd2d41a5_3 e :=
  gap_iff check_3ac8cd2d41a5_3 e
example : tests check_3ac8cd2d41a5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
