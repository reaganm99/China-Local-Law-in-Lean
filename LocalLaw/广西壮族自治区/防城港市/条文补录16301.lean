import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第二十条（节选）　农贸市场开办者应当履行下列经营管理责任：（一）对经营区域进行合理布局、划分，保证经营区域布局符合农贸市场建设标准；（二）建立并组织落实市场经营服务、治安、环境卫生、食品安全、诚信经营、消费者纠纷投诉受理等管理制度；
按引导语核对前两项义务
-/
def check_46ffe9ea3ee1_20 : Rule :=
  ⟨"农贸市场开办者应当履行下列经营管理责任", .must, "对经营区域进行合理布局、划分，保证经营区域布局符合农贸市场建设标准", "建立并组织落实市场经营服务、治安、环境卫生、食品安全、诚信经营、消费者纠纷投诉受理等管理制度"⟩
theorem rule_46ffe9ea3ee1_20 (e : Evidence) (i : Position) :
    review check_46ffe9ea3ee1_20 e i = .fulfilled ↔
    e.applies check_46ffe9ea3ee1_20 i (words check_46ffe9ea3ee1_20 i) = .yes ∧
    e.fact check_46ffe9ea3ee1_20 i (words check_46ffe9ea3ee1_20 i) = .yes :=
  positive_iff check_46ffe9ea3ee1_20 e i
example : tests check_46ffe9ea3ee1_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
