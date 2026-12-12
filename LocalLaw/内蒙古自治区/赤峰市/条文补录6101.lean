import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十一条（节选）　建筑工程施工应当采取下列扬尘污染防治措施：（一）施工工地边界应当设置连续、封闭、坚固的硬质围挡或者围墙；（二）实施土方、材料切割等作业，应当采取洒水、密闭、湿法施工等措施；
列举前两项分别核对
-/
def check_ae57c8ed8677_11 : Rule :=
  ⟨"建筑工程施工应当采取下列扬尘污染防治措施", .must, "施工工地边界应当设置连续、封闭、坚固的硬质围挡或者围墙", "实施土方、材料切割等作业，应当采取洒水、密闭、湿法施工等措施"⟩
theorem rule_ae57c8ed8677_11 (e : Evidence) (i : Position) :
    review check_ae57c8ed8677_11 e i = .fulfilled ↔
    e.applies check_ae57c8ed8677_11 i (words check_ae57c8ed8677_11 i) = .yes ∧
    e.fact check_ae57c8ed8677_11 i (words check_ae57c8ed8677_11 i) = .yes :=
  positive_iff check_ae57c8ed8677_11 e i
example : tests check_ae57c8ed8677_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十三条（节选）　红山文化遗址群的保护对象包括：（一）遗址群的历史风貌和自然环境；（二）遗址群的房址、环壕、祭坛、墓葬区等古人类生产生活遗迹；
列举前两项归类核对
-/
def check_5bf3dd6a2f04_13 : Rule :=
  ⟨"红山文化遗址群的保护对象包括", .member, "遗址群的历史风貌和自然环境", "遗址群的房址、环壕、祭坛、墓葬区等古人类生产生活遗迹"⟩
theorem rule_5bf3dd6a2f04_13 (e : Evidence) (i : Position) :
    review check_5bf3dd6a2f04_13 e i = .listed ↔
    e.applies check_5bf3dd6a2f04_13 i (words check_5bf3dd6a2f04_13 i) = .yes ∧
    e.fact check_5bf3dd6a2f04_13 i (words check_5bf3dd6a2f04_13 i) = .yes :=
  positive_iff check_5bf3dd6a2f04_13 e i
example : tests check_5bf3dd6a2f04_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十条（节选）　辽代都城州城帝陵遗址的保护对象包括：（一）辽上京、辽中京、祖州城、庆州城、怀陵奉陵邑、饶州故城、武安州和高州城的城墙、城市建筑遗址、地面建筑遗存及其城市格局；（二）祖陵、庆陵和怀陵陵区的陵墓、陪葬墓、陵门、陵墙以及陵内各类建筑遗址；
列举前两项归类核对
-/
def check_f4b4f5e90d3d_10 : Rule :=
  ⟨"辽代都城州城帝陵遗址的保护对象包括", .member, "辽上京、辽中京、祖州城、庆州城、怀陵奉陵邑、饶州故城、武安州和高州城的城墙、城市建筑遗址、地面建筑遗存及其城市格局", "祖陵、庆陵和怀陵陵区的陵墓、陪葬墓、陵门、陵墙以及陵内各类建筑遗址"⟩
theorem rule_f4b4f5e90d3d_10 (e : Evidence) (i : Position) :
    review check_f4b4f5e90d3d_10 e i = .listed ↔
    e.applies check_f4b4f5e90d3d_10 i (words check_f4b4f5e90d3d_10 i) = .yes ∧
    e.fact check_f4b4f5e90d3d_10 i (words check_f4b4f5e90d3d_10 i) = .yes :=
  positive_iff check_f4b4f5e90d3d_10 e i
example : tests check_f4b4f5e90d3d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
