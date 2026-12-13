import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第三十六条（节选）　建设工程规划许可包括下列内容：（一）规划许可证载明的：建设单位（个人）名称、建设项目名称、建设位置、建设规模、附图名称等。（二）规划许可附图载明的：用地范围和面积，建筑布局及规模，建筑单体的位置以及平面、立面、剖面尺寸和竖向标高，建筑的使用性质及面积，建设用地出入口位置，道路、绿地、停车场（库）的布局、规模和场地竖向标高，各种管线布局、位置和控制标高，各种构筑物的位置、尺寸和控制标高，以及其他相关内容。
按共同前提逐项核对前两项归属
-/
def check_57c46b0142f8_36 : Rule :=
  ⟨"建设工程规划许可包括下列内容", .member, "规划许可证载明的：建设单位（个人）名称、建设项目名称、建设位置、建设规模、附图名称等", "规划许可附图载明的：用地范围和面积，建筑布局及规模，建筑单体的位置以及平面、立面、剖面尺寸和竖向标高，建筑的使用性质及面积，建设用地出入口位置，道路、绿地、停车场（库）的布局、规模和场地竖向标高，各种管线布局、位置和控制标高，各种构筑物的位置、尺寸和控制标高，以及其他相关内容"⟩
theorem rule_57c46b0142f8_36 (e : Evidence) (i : Position) :
    review check_57c46b0142f8_36 e i = .listed ↔
    e.applies check_57c46b0142f8_36 i (words check_57c46b0142f8_36 i) = .yes ∧
    e.fact check_57c46b0142f8_36 i (words check_57c46b0142f8_36 i) = .yes :=
  positive_iff check_57c46b0142f8_36 e i
example : tests check_57c46b0142f8_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
