import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三条（节选）　本条例所称城镇管理，是指各级政府及其相关部门依法对城镇规划、城镇建设、市容环境卫生、公共基础设施、城镇水域、道路交通、市场监管、城镇绿化、环境保护、应急事项等公共事务和社会秩序进行管理和服务的活动。
地方用语在完整释义下的个案归类
-/
def check_0a398d4df8c8_3 : Rule :=
  ⟨"城镇管理", "各级政府及其相关部门依法对城镇规划、城镇建设、市容环境卫生、公共基础设施、城镇水域、道路交通、市场监管、城镇绿化、环境保护、应急事项等公共事务和社会秩序进行管理和服务的活动"⟩
theorem rule_0a398d4df8c8_3 (e : Review) :
    assess check_0a398d4df8c8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a398d4df8c8_3.term = .yes ∧
      ((e.description check_0a398d4df8c8_3.meaning = .yes ∧ e.usage check_0a398d4df8c8_3.term = .no) ∨
       (e.description check_0a398d4df8c8_3.meaning = .no ∧ e.usage check_0a398d4df8c8_3.term = .yes)) :=
  conflict_iff check_0a398d4df8c8_3 e
example : tests check_0a398d4df8c8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
