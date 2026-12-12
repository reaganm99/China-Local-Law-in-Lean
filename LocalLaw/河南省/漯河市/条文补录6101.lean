import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十三条（节选）　建设工程施工应当采取下列扬尘污染防治措施：（一）项目工地周围按照国家和省、市规范要求设置硬质密闭围挡或者围墙；（二）散装物料集中分区、分类存放，并根据易产生扬尘污染程度，分别采取密闭存放或者其他方式覆盖；
列举前两项分别核对
-/
def check_da13e6aa35ea_13 : Rule :=
  ⟨"建设工程施工应当采取下列扬尘污染防治措施", .must, "项目工地周围按照国家和省、市规范要求设置硬质密闭围挡或者围墙", "散装物料集中分区、分类存放，并根据易产生扬尘污染程度，分别采取密闭存放或者其他方式覆盖"⟩
theorem rule_da13e6aa35ea_13 (e : Evidence) (i : Position) :
    review check_da13e6aa35ea_13 e i = .fulfilled ↔
    e.applies check_da13e6aa35ea_13 i (words check_da13e6aa35ea_13 i) = .yes ∧
    e.fact check_da13e6aa35ea_13 i (words check_da13e6aa35ea_13 i) = .yes :=
  positive_iff check_da13e6aa35ea_13 e i
example : tests check_da13e6aa35ea_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第十一条（节选）　贾湖遗址的保护对象包括：（一）贾湖遗址的历史风貌和自然环境；（二）建筑基址、灰坑、道路、墓葬、窑址、作坊、壕沟等遗迹；
列举前两项归类核对
-/
def check_76d96d07e4de_11 : Rule :=
  ⟨"贾湖遗址的保护对象包括", .member, "贾湖遗址的历史风貌和自然环境", "建筑基址、灰坑、道路、墓葬、窑址、作坊、壕沟等遗迹"⟩
theorem rule_76d96d07e4de_11 (e : Evidence) (i : Position) :
    review check_76d96d07e4de_11 e i = .listed ↔
    e.applies check_76d96d07e4de_11 i (words check_76d96d07e4de_11 i) = .yes ∧
    e.fact check_76d96d07e4de_11 i (words check_76d96d07e4de_11 i) = .yes :=
  positive_iff check_76d96d07e4de_11 e i
example : tests check_76d96d07e4de_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
