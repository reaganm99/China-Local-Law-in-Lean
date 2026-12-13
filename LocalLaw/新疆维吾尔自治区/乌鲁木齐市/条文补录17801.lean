import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十四条（节选）　行政执法人员违法行政受到撤职、开除行政处分的，由人民政府法制机构按照管理权限收回其行政执法证，不得再从事行政执法工作。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_55bb1cc815a9_64 : Rule :=
  ⟨"行政执法人员违法行政受到撤职、开除行政处分的，由人民政府法制机构按照管理权限收回其行政执法证，", "本分句依上下文确定的适用主体", "", "再从事行政执法工作", .ban⟩
theorem rule_55bb1cc815a9_64 (e : Evidence) :
    review check_55bb1cc815a9_64 e = outcome check_55bb1cc815a9_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_55bb1cc815a9_64.context = .yes ∧ e.party check_55bb1cc815a9_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55bb1cc815a9_64.action = .yes ∧ qualification check_55bb1cc815a9_64 e = .yes :=
  review_iff check_55bb1cc815a9_64 e
example : tests check_55bb1cc815a9_64 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
