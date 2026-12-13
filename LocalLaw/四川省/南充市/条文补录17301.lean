import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第六十三条（节选）　本条例所称公建化处理，是指在不改变住宅原有功能的前提下，对处在城市特定区域的住宅外立面，参照公共建筑外立面的做法进行设计与改造。
地方用语在完整释义下的个案归类
-/
def check_cff42ec3936d_63 : Rule :=
  ⟨"公建化处理", "在不改变住宅原有功能的前提下，对处在城市特定区域的住宅外立面，参照公共建筑外立面的做法进行设计与改造"⟩
theorem rule_cff42ec3936d_63 (e : Review) :
    assess check_cff42ec3936d_63 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cff42ec3936d_63.term = .yes ∧
      ((e.description check_cff42ec3936d_63.meaning = .yes ∧ e.usage check_cff42ec3936d_63.term = .no) ∨
       (e.description check_cff42ec3936d_63.meaning = .no ∧ e.usage check_cff42ec3936d_63.term = .yes)) :=
  conflict_iff check_cff42ec3936d_63 e
example : tests check_cff42ec3936d_63 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
