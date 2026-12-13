import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三条（节选）　本条例所称城镇管理，是指依法对城镇规划、市政公用设施运行、市容环境卫生、园林绿化、公共空间秩序、环境保护、道路交通、应急事项，以及河道、地下管廊、公益设施等实施管理和服务的活动。
地方用语在完整释义下的个案归类
-/
def check_925c3ed63582_3 : Rule :=
  ⟨"城镇管理", "依法对城镇规划、市政公用设施运行、市容环境卫生、园林绿化、公共空间秩序、环境保护、道路交通、应急事项，以及河道、地下管廊、公益设施等实施管理和服务的活动"⟩
theorem rule_925c3ed63582_3 (e : Review) :
    assess check_925c3ed63582_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_925c3ed63582_3.term = .yes ∧
      ((e.description check_925c3ed63582_3.meaning = .yes ∧ e.usage check_925c3ed63582_3.term = .no) ∨
       (e.description check_925c3ed63582_3.meaning = .no ∧ e.usage check_925c3ed63582_3.term = .yes)) :=
  conflict_iff check_925c3ed63582_3 e
example : tests check_925c3ed63582_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
