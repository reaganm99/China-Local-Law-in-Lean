import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第四十一条（节选）　违反本条例第十六条规定，依照下列规定追究法律责任：（一）违反第一项、第二项、第九项规定，新建、改建、扩建对水体污染严重的建设项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；（二）排放污染环境有机毒物的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
按共同前提逐项核对前两项归属
-/
def check_766cd8f4d8c7_41 : Rule :=
  ⟨"违反本条例第十六条规定，依照下列规定追究法律责任", .member, "违反第一项、第二项、第九项规定，新建、改建、扩建对水体污染严重的建设项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭", "排放污染环境有机毒物的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭"⟩
theorem rule_766cd8f4d8c7_41 (e : Evidence) (i : Position) :
    review check_766cd8f4d8c7_41 e i = .listed ↔
    e.applies check_766cd8f4d8c7_41 i (words check_766cd8f4d8c7_41 i) = .yes ∧
    e.fact check_766cd8f4d8c7_41 i (words check_766cd8f4d8c7_41 i) = .yes :=
  positive_iff check_766cd8f4d8c7_41 e i
example : tests check_766cd8f4d8c7_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第四十三条（节选）　禁止下列危害或者可能危害轨道交通运营安全的行为：（一）非法拦截车辆；（二）故意阻碍车门、站台门开启或者关闭，强行上下车；
按共同前提逐项核对前两项归属
-/
def check_29712bb6cde3_43 : Rule :=
  ⟨"禁止下列危害或者可能危害轨道交通运营安全的行为", .member, "非法拦截车辆", "故意阻碍车门、站台门开启或者关闭，强行上下车"⟩
theorem rule_29712bb6cde3_43 (e : Evidence) (i : Position) :
    review check_29712bb6cde3_43 e i = .listed ↔
    e.applies check_29712bb6cde3_43 i (words check_29712bb6cde3_43 i) = .yes ∧
    e.fact check_29712bb6cde3_43 i (words check_29712bb6cde3_43 i) = .yes :=
  positive_iff check_29712bb6cde3_43 e i
example : tests check_29712bb6cde3_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
