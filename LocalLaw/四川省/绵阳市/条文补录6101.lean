import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十五条（节选）　历史文化街区保护规划应当包括：（一）评估历史文化价值、特点和存在的问题；（二）确定保护原则和保护内容；
列举前两项分别核对
-/
def check_08d775fd3901_35 : Rule :=
  ⟨"历史文化街区保护规划应当包括", .must, "评估历史文化价值、特点和存在的问题", "确定保护原则和保护内容"⟩
theorem rule_08d775fd3901_35 (e : Evidence) (i : Position) :
    review check_08d775fd3901_35 e i = .fulfilled ↔
    e.applies check_08d775fd3901_35 i (words check_08d775fd3901_35 i) = .yes ∧
    e.fact check_08d775fd3901_35 i (words check_08d775fd3901_35 i) = .yes :=
  positive_iff check_08d775fd3901_35 e i
example : tests check_08d775fd3901_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当为海绵城市建设管理提供以下支持和保障：（一）完善海绵城市建设有关产业扶持政策；（二）鼓励科学技术研究，推广新技术、新工艺、新材料、新产品；
列举前两项分别核对
-/
def check_660871b695af_26 : Rule :=
  ⟨"市、县（市、区）人民政府应当为海绵城市建设管理提供以下支持和保障", .must, "完善海绵城市建设有关产业扶持政策", "鼓励科学技术研究，推广新技术、新工艺、新材料、新产品"⟩
theorem rule_660871b695af_26 (e : Evidence) (i : Position) :
    review check_660871b695af_26 e i = .fulfilled ↔
    e.applies check_660871b695af_26 i (words check_660871b695af_26 i) = .yes ∧
    e.fact check_660871b695af_26 i (words check_660871b695af_26 i) = .yes :=
  positive_iff check_660871b695af_26 e i
example : tests check_660871b695af_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
