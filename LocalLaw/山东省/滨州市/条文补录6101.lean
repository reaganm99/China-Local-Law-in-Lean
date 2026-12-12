import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第五条（节选）　城市景观风貌保护的主要内容：（一）沿河、沿海、沿湖、山前等一体的城市格局风貌；（二）城市轴线、城市中心、城市重点片区、城市天际线、城市地标、重要视域廊道等；
列举前两项归类核对
-/
def check_6b1adc7dcc75_5 : Rule :=
  ⟨"城市景观风貌保护的主要内容", .member, "沿河、沿海、沿湖、山前等一体的城市格局风貌", "城市轴线、城市中心、城市重点片区、城市天际线、城市地标、重要视域廊道等"⟩
theorem rule_6b1adc7dcc75_5 (e : Evidence) (i : Position) :
    review check_6b1adc7dcc75_5 e i = .listed ↔
    e.applies check_6b1adc7dcc75_5 i (words check_6b1adc7dcc75_5 i) = .yes ∧
    e.fact check_6b1adc7dcc75_5 i (words check_6b1adc7dcc75_5 i) = .yes :=
  positive_iff check_6b1adc7dcc75_5 e i
example : tests check_6b1adc7dcc75_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第十九条（节选）　易产生扬尘污染的物流园区、物料堆场、预拌混凝土、沥青搅拌站等生产经营场所，应当符合下列防尘要求：（一）堆场的场坪、路面采取硬化处理；（二）密闭贮存易产生扬尘的物料；
列举前两项分别核对
-/
def check_1135f33da792_19 : Rule :=
  ⟨"易产生扬尘污染的物流园区、物料堆场、预拌混凝土、沥青搅拌站等生产经营场所，应当符合下列防尘要求", .must, "堆场的场坪、路面采取硬化处理", "密闭贮存易产生扬尘的物料"⟩
theorem rule_1135f33da792_19 (e : Evidence) (i : Position) :
    review check_1135f33da792_19 e i = .fulfilled ↔
    e.applies check_1135f33da792_19 i (words check_1135f33da792_19 i) = .yes ∧
    e.fact check_1135f33da792_19 i (words check_1135f33da792_19 i) = .yes :=
  positive_iff check_1135f33da792_19 e i
example : tests check_1135f33da792_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
