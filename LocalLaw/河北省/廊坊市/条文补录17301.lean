import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三条（节选）　本条例所称急救网络医院，是指接受急救中心指令，承担院前医疗急救任务的医疗机构。
地方用语在完整释义下的个案归类
-/
def check_47fff0524dc5_3 : Rule :=
  ⟨"急救网络医院", "接受急救中心指令，承担院前医疗急救任务的医疗机构"⟩
theorem rule_47fff0524dc5_3 (e : Review) :
    assess check_47fff0524dc5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_47fff0524dc5_3.term = .yes ∧
      ((e.description check_47fff0524dc5_3.meaning = .yes ∧ e.usage check_47fff0524dc5_3.term = .no) ∨
       (e.description check_47fff0524dc5_3.meaning = .no ∧ e.usage check_47fff0524dc5_3.term = .yes)) :=
  conflict_iff check_47fff0524dc5_3 e
example : tests check_47fff0524dc5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
