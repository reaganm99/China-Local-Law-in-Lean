import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十九条（节选）　居家和社区养老服务包括下列内容：（一）助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务；（二）健康管理、家庭护理等健康服务；
列举前两项归类核对
-/
def check_63739f6a5d7f_19 : Rule :=
  ⟨"居家和社区养老服务包括下列内容", .member, "助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务", "健康管理、家庭护理等健康服务"⟩
theorem rule_63739f6a5d7f_19 (e : Evidence) (i : Position) :
    review check_63739f6a5d7f_19 e i = .listed ↔
    e.applies check_63739f6a5d7f_19 i (words check_63739f6a5d7f_19 i) = .yes ∧
    e.fact check_63739f6a5d7f_19 i (words check_63739f6a5d7f_19 i) = .yes :=
  positive_iff check_63739f6a5d7f_19 e i
example : tests check_63739f6a5d7f_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十五条（节选）　太行古堡群的保护对象包括：（一）保护范围内的古堡建筑物、构筑物、附属建筑物及遗址；（二）古堡建筑的附属文物；
列举前两项归类核对
-/
def check_ac4325271650_15 : Rule :=
  ⟨"太行古堡群的保护对象包括", .member, "保护范围内的古堡建筑物、构筑物、附属建筑物及遗址", "古堡建筑的附属文物"⟩
theorem rule_ac4325271650_15 (e : Evidence) (i : Position) :
    review check_ac4325271650_15 e i = .listed ↔
    e.applies check_ac4325271650_15 i (words check_ac4325271650_15 i) = .yes ∧
    e.fact check_ac4325271650_15 i (words check_ac4325271650_15 i) = .yes :=
  positive_iff check_ac4325271650_15 e i
example : tests check_ac4325271650_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第三条（节选）　主要包括：（一）自用充电基础设施，是指在私人固定车位安装的，为私人车辆充电的基础设施；（二）专用充电基础设施，是指为公交、环卫等特定领域车辆或特定范围群体提供充换电服务的基础设施；
列举前两项归类核对
-/
def check_9fda3f706ca9_3 : Rule :=
  ⟨"主要包括", .member, "自用充电基础设施，是指在私人固定车位安装的，为私人车辆充电的基础设施", "专用充电基础设施，是指为公交、环卫等特定领域车辆或特定范围群体提供充换电服务的基础设施"⟩
theorem rule_9fda3f706ca9_3 (e : Evidence) (i : Position) :
    review check_9fda3f706ca9_3 e i = .listed ↔
    e.applies check_9fda3f706ca9_3 i (words check_9fda3f706ca9_3 i) = .yes ∧
    e.fact check_9fda3f706ca9_3 i (words check_9fda3f706ca9_3 i) = .yes :=
  positive_iff check_9fda3f706ca9_3 e i
example : tests check_9fda3f706ca9_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
