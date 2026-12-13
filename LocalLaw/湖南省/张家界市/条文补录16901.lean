import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第九条（节选）　建筑管理责任人承担下列建筑风貌及相关安全管理责任：（一）按照设计用途、建筑物使用性质以及权属证明记载的用途使用；（二）确保建筑主体以及外立面、屋顶、附属构件、防盗门窗、临街门面、广告招牌以及建筑周边附属物符合城市容貌、村容村貌的标准以及城市景观风貌控制、引导和安全要求；
按共同前提逐项核对前两项归属
-/
def check_bad13381ab3a_9 : Rule :=
  ⟨"建筑管理责任人承担下列建筑风貌及相关安全管理责任", .member, "按照设计用途、建筑物使用性质以及权属证明记载的用途使用", "确保建筑主体以及外立面、屋顶、附属构件、防盗门窗、临街门面、广告招牌以及建筑周边附属物符合城市容貌、村容村貌的标准以及城市景观风貌控制、引导和安全要求"⟩
theorem rule_bad13381ab3a_9 (e : Evidence) (i : Position) :
    review check_bad13381ab3a_9 e i = .listed ↔
    e.applies check_bad13381ab3a_9 i (words check_bad13381ab3a_9 i) = .yes ∧
    e.fact check_bad13381ab3a_9 i (words check_bad13381ab3a_9 i) = .yes :=
  positive_iff check_bad13381ab3a_9 e i
example : tests check_bad13381ab3a_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第三条（节选）　本市生活垃圾分为以下四类：（一）可回收物，是指适宜回收利用的生活垃圾，包括纸张、塑料、金属、玻璃、织物等；（二）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品和电池等；
按共同前提逐项核对前两项归属
-/
def check_c0c05191171b_3 : Rule :=
  ⟨"本市生活垃圾分为以下四类", .member, "可回收物，是指适宜回收利用的生活垃圾，包括纸张、塑料、金属、玻璃、织物等", "有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品和电池等"⟩
theorem rule_c0c05191171b_3 (e : Evidence) (i : Position) :
    review check_c0c05191171b_3 e i = .listed ↔
    e.applies check_c0c05191171b_3 i (words check_c0c05191171b_3 i) = .yes ∧
    e.fact check_c0c05191171b_3 i (words check_c0c05191171b_3 i) = .yes :=
  positive_iff check_c0c05191171b_3 e i
example : tests check_c0c05191171b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
