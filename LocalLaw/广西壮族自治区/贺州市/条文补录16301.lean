import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十九条（节选）　市场经营管理者应当履行以下职责：（一）建立健全市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、消费纠纷投诉受理等管理制度，并组织落实；（二）加强对市场基本设施的维护维修，保持农贸市场内摊（店）、道路、通风采光、消防、安全、给排水、用电、卫生、停车等设施的完好；
按引导语核对前两项义务
-/
def check_70c63090629f_19 : Rule :=
  ⟨"市场经营管理者应当履行以下职责", .must, "建立健全市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、消费纠纷投诉受理等管理制度，并组织落实", "加强对市场基本设施的维护维修，保持农贸市场内摊（店）、道路、通风采光、消防、安全、给排水、用电、卫生、停车等设施的完好"⟩
theorem rule_70c63090629f_19 (e : Evidence) (i : Position) :
    review check_70c63090629f_19 e i = .fulfilled ↔
    e.applies check_70c63090629f_19 i (words check_70c63090629f_19 i) = .yes ∧
    e.fact check_70c63090629f_19 i (words check_70c63090629f_19 i) = .yes :=
  positive_iff check_70c63090629f_19 e i
example : tests check_70c63090629f_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第二十条（节选）　场内经营者应当遵守下列规定：（一）依法办理营业执照、税务登记证以及其他许可证件等相关证照，并在其经营场所的显著位置悬挂。销售自产农产品的农民除外；（二）不得销售法律、法规禁止销售的商品（产品）；
按引导语核对前两项的归属
-/
def check_70c63090629f_20 : Rule :=
  ⟨"场内经营者应当遵守下列规定", .member, "依法办理营业执照、税务登记证以及其他许可证件等相关证照，并在其经营场所的显著位置悬挂。销售自产农产品的农民除外", "不得销售法律、法规禁止销售的商品（产品）"⟩
theorem rule_70c63090629f_20 (e : Evidence) (i : Position) :
    review check_70c63090629f_20 e i = .listed ↔
    e.applies check_70c63090629f_20 i (words check_70c63090629f_20 i) = .yes ∧
    e.fact check_70c63090629f_20 i (words check_70c63090629f_20 i) = .yes :=
  positive_iff check_70c63090629f_20 e i
example : tests check_70c63090629f_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
