import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十八条（节选）　禁止超重、超限等影响堤防安全的机动车在堤顶行驶；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_37668a2b39dc_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "超重、超限等影响堤防安全的机动车在堤顶行驶", .ban⟩
theorem rule_37668a2b39dc_28 (e : Evidence) :
    review check_37668a2b39dc_28 e = outcome check_37668a2b39dc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_37668a2b39dc_28.context = .yes ∧ e.party check_37668a2b39dc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37668a2b39dc_28.action = .yes ∧ qualification check_37668a2b39dc_28 e = .yes :=
  review_iff check_37668a2b39dc_28 e
example : tests check_37668a2b39dc_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十条（节选）　利用物业服务区域内业主共有部分、共用设施设备经营所取得的广告、停车、租赁摊位等经营收入，以及部分通信运营管理费、因小区公共设施损坏所得赔偿等收入在扣除合理成本之后的公共收益属于业主共有，业主委员会或者物业管理委员会可以委托物业服务人代为收取，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_653562bb8a03_10 : Rule :=
  ⟨"利用物业服务区域内业主共有部分、共用设施设备经营所取得的广告、停车、租赁摊位等经营收入，以及部分通信运营管理费、因小区公共设施损坏所得赔偿等收入在扣除合理成本之后的公共收益属于业主共有", "业主委员会或者物业管理委员会", "", "委托物业服务人代为收取", .choice⟩
theorem rule_653562bb8a03_10 (e : Evidence) :
    review check_653562bb8a03_10 e = outcome check_653562bb8a03_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_653562bb8a03_10.context = .yes ∧ e.party check_653562bb8a03_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_653562bb8a03_10.action = .yes ∧ qualification check_653562bb8a03_10 e = .yes :=
  review_iff check_653562bb8a03_10 e
example : tests check_653562bb8a03_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
