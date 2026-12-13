import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第十九条（节选）　城市管理行政综合执法机关应当根据违法行为的性质、情节、社会危害程度以及违法行为人主观过错，在法定幅度内实施行政处罚；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc659efdb77f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "城市管理行政综合执法机关", "", "根据违法行为的性质、情节、社会危害程度以及违法行为人主观过错，在法定幅度内实施行政处罚", .duty⟩
theorem rule_bc659efdb77f_19 (e : Evidence) :
    review check_bc659efdb77f_19 e = outcome check_bc659efdb77f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc659efdb77f_19.context = .yes ∧ e.party check_bc659efdb77f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc659efdb77f_19.action = .yes ∧ qualification check_bc659efdb77f_19 e = .yes :=
  review_iff check_bc659efdb77f_19 e
example : tests check_bc659efdb77f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十五条（节选）　不得以检查为名，违规抽样。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_55bb1cc815a9_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以检查为名，违规抽样", .ban⟩
theorem rule_55bb1cc815a9_35 (e : Evidence) :
    review check_55bb1cc815a9_35 e = outcome check_55bb1cc815a9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_55bb1cc815a9_35.context = .yes ∧ e.party check_55bb1cc815a9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55bb1cc815a9_35.action = .yes ∧ qualification check_55bb1cc815a9_35 e = .yes :=
  review_iff check_55bb1cc815a9_35 e
example : tests check_55bb1cc815a9_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十四条（节选）　居住区的停车场不能满足停车需求时，经业主大会决定，在不影响道路安全和畅通、不占用绿地以及消防通道的情况下，可以在建筑区划内业主共有的道路及其他场地设置停车泊位。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d742c8d7643_24 : Rule :=
  ⟨"居住区的停车场不能满足停车需求时，经业主大会决定，在不影响道路安全和畅通、不占用绿地以及消防通道的情况下，", "本分句依上下文确定的适用主体", "", "在建筑区划内业主共有的道路及其他场地设置停车泊位", .choice⟩
theorem rule_3d742c8d7643_24 (e : Evidence) :
    review check_3d742c8d7643_24 e = outcome check_3d742c8d7643_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d742c8d7643_24.context = .yes ∧ e.party check_3d742c8d7643_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d742c8d7643_24.action = .yes ∧ qualification check_3d742c8d7643_24 e = .yes :=
  review_iff check_3d742c8d7643_24 e
example : tests check_3d742c8d7643_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
