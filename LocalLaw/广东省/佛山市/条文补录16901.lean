import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第八条（节选）　窨井盖的设计、安装、施工应当执行国家、省、市相关技术标准和规范，并符合下列要求：（一）窨井盖应当符合产品标准和交通荷载标准，并与地面保持平顺；（二）窨井盖与其基座的连接应当紧密、稳固，具有防沉降、防盗窃、防位移、防异响、防滑动等功能；
按共同前提逐项核对前两项归属
-/
def check_180ad57e456b_8 : Rule :=
  ⟨"窨井盖的设计、安装、施工应当执行国家、省、市相关技术标准和规范，并符合下列要求", .member, "窨井盖应当符合产品标准和交通荷载标准，并与地面保持平顺", "窨井盖与其基座的连接应当紧密、稳固，具有防沉降、防盗窃、防位移、防异响、防滑动等功能"⟩
theorem rule_180ad57e456b_8 (e : Evidence) (i : Position) :
    review check_180ad57e456b_8 e i = .listed ↔
    e.applies check_180ad57e456b_8 i (words check_180ad57e456b_8 i) = .yes ∧
    e.fact check_180ad57e456b_8 i (words check_180ad57e456b_8 i) = .yes :=
  positive_iff check_180ad57e456b_8 e i
example : tests check_180ad57e456b_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
