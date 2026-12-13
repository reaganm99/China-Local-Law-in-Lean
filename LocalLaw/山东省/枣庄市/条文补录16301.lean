import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第七条（节选）　传统村落所在地村民委员会依法开展下列工作：（一）参与搜集整理传统村落、传统建筑的基本信息；（二）参与传统村落保护利用规划或者方案的编制和实施；
按引导语核对前两项的归属
-/
def check_0d3a89d2005b_7 : Rule :=
  ⟨"传统村落所在地村民委员会依法开展下列工作", .member, "参与搜集整理传统村落、传统建筑的基本信息", "参与传统村落保护利用规划或者方案的编制和实施"⟩
theorem rule_0d3a89d2005b_7 (e : Evidence) (i : Position) :
    review check_0d3a89d2005b_7 e i = .listed ↔
    e.applies check_0d3a89d2005b_7 i (words check_0d3a89d2005b_7 i) = .yes ∧
    e.fact check_0d3a89d2005b_7 i (words check_0d3a89d2005b_7 i) = .yes :=
  positive_iff check_0d3a89d2005b_7 e i
example : tests check_0d3a89d2005b_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第五十七条（节选）　本条例下列用语的含义是：（一）县道，是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡镇人民政府所在地和主要商品生产、集散地的公路；（二）乡道，是指除县道以上等级公路以外的乡际间公路以及连接乡镇人民政府所在地与建制村的公路；
按引导语核对前两项的归属
-/
def check_896bd4a8338d_57 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "县道，是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡镇人民政府所在地和主要商品生产、集散地的公路", "乡道，是指除县道以上等级公路以外的乡际间公路以及连接乡镇人民政府所在地与建制村的公路"⟩
theorem rule_896bd4a8338d_57 (e : Evidence) (i : Position) :
    review check_896bd4a8338d_57 e i = .listed ↔
    e.applies check_896bd4a8338d_57 i (words check_896bd4a8338d_57 i) = .yes ∧
    e.fact check_896bd4a8338d_57 i (words check_896bd4a8338d_57 i) = .yes :=
  positive_iff check_896bd4a8338d_57 e i
example : tests check_896bd4a8338d_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第八条（节选）　公民应当遵守公共环境文明行为规范：（一）在公共场所衣着整洁，举止得体，语言文明，不大声喧哗，不随地吐痰、便溺；（二）自觉减少垃圾，分类投放垃圾，不违反规定倾倒、丢弃垃圾；
按引导语核对前两项的归属
-/
def check_47f0f1481999_8 : Rule :=
  ⟨"公民应当遵守公共环境文明行为规范", .member, "在公共场所衣着整洁，举止得体，语言文明，不大声喧哗，不随地吐痰、便溺", "自觉减少垃圾，分类投放垃圾，不违反规定倾倒、丢弃垃圾"⟩
theorem rule_47f0f1481999_8 (e : Evidence) (i : Position) :
    review check_47f0f1481999_8 e i = .listed ↔
    e.applies check_47f0f1481999_8 i (words check_47f0f1481999_8 i) = .yes ∧
    e.fact check_47f0f1481999_8 i (words check_47f0f1481999_8 i) = .yes :=
  positive_iff check_47f0f1481999_8 e i
example : tests check_47f0f1481999_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
