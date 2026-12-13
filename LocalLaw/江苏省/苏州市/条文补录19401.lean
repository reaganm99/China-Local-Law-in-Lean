import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十三条（节选）　城市地下管线，是指城市供水、排水、燃气、热力、电力、通信、工业等各类地下管线及其附属设施。
条内完整释义与用语一致性
-/
def check_8cac99031325_43 : Rule :=
  ⟨"城市地下管线", "城市供水、排水、燃气、热力、电力、通信、工业等各类地下管线及其附属设施"⟩
theorem rule_8cac99031325_43 (e : Review) :
    assess check_8cac99031325_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8cac99031325_43.term = .yes ∧
      ((e.description check_8cac99031325_43.meaning = .yes ∧ e.usage check_8cac99031325_43.term = .no) ∨
       (e.description check_8cac99031325_43.meaning = .no ∧ e.usage check_8cac99031325_43.term = .yes)) :=
  conflict_iff check_8cac99031325_43 e
example : tests check_8cac99031325_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
