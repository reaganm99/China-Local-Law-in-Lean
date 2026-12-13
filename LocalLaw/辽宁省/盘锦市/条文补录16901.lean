import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十七条（节选）　生活垃圾分类收集、运输单位应当按照国家有关规定取得城市生活垃圾经营性清扫、收集、运输服务许可证，并遵守下列规定：（一）按照生活垃圾收集量、分类方法、作业时间等因素，配备相应收集设备以及符合要求的人员，使用符合国家有关规定和本市生活垃圾类别标志、标示的密闭专用运输车辆；（二）按照规定的时间、地点、线路，进行分类收集运输，禁止混装混运；
按共同前提逐项核对前两项归属
-/
def check_89320eefb500_17 : Rule :=
  ⟨"生活垃圾分类收集、运输单位应当按照国家有关规定取得城市生活垃圾经营性清扫、收集、运输服务许可证，并遵守下列规定", .member, "按照生活垃圾收集量、分类方法、作业时间等因素，配备相应收集设备以及符合要求的人员，使用符合国家有关规定和本市生活垃圾类别标志、标示的密闭专用运输车辆", "按照规定的时间、地点、线路，进行分类收集运输，禁止混装混运"⟩
theorem rule_89320eefb500_17 (e : Evidence) (i : Position) :
    review check_89320eefb500_17 e i = .listed ↔
    e.applies check_89320eefb500_17 i (words check_89320eefb500_17 i) = .yes ∧
    e.fact check_89320eefb500_17 i (words check_89320eefb500_17 i) = .yes :=
  positive_iff check_89320eefb500_17 e i
example : tests check_89320eefb500_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
