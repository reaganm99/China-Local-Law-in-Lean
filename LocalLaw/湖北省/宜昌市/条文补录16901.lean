import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第十四条（节选）　在长江两岸长江常水位线至滨江第一条市政道路临江一侧道路红线之间，实行滨江公共空间宽度保留管控：（一）一般新建地区保留宽度不小于二百米；（二）艾家片区和特殊标志性地区保留宽度不小于一百米；
按共同前提逐项核对前两项归属
-/
def check_6fdaed2cfb66_14 : Rule :=
  ⟨"在长江两岸长江常水位线至滨江第一条市政道路临江一侧道路红线之间，实行滨江公共空间宽度保留管控", .member, "一般新建地区保留宽度不小于二百米", "艾家片区和特殊标志性地区保留宽度不小于一百米"⟩
theorem rule_6fdaed2cfb66_14 (e : Evidence) (i : Position) :
    review check_6fdaed2cfb66_14 e i = .listed ↔
    e.applies check_6fdaed2cfb66_14 i (words check_6fdaed2cfb66_14 i) = .yes ∧
    e.fact check_6fdaed2cfb66_14 i (words check_6fdaed2cfb66_14 i) = .yes :=
  positive_iff check_6fdaed2cfb66_14 e i
example : tests check_6fdaed2cfb66_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第十六条（节选）　在长江北岸实行开发强度管控：（一）新建居住用地容积率不超过2.0，其中城市中心区、重要交通节点周边以及保障性住房等居住用地容积率不超过2.5，城市更新项目居住用地容积率不超过3.0；（二）商业办公用地容积率不超过2.5，其中位于重点商业地区的不超过5.5。
按共同前提逐项核对前两项归属
-/
def check_6fdaed2cfb66_16 : Rule :=
  ⟨"在长江北岸实行开发强度管控", .member, "新建居住用地容积率不超过2.0，其中城市中心区、重要交通节点周边以及保障性住房等居住用地容积率不超过2.5，城市更新项目居住用地容积率不超过3.0", "商业办公用地容积率不超过2.5，其中位于重点商业地区的不超过5.5"⟩
theorem rule_6fdaed2cfb66_16 (e : Evidence) (i : Position) :
    review check_6fdaed2cfb66_16 e i = .listed ↔
    e.applies check_6fdaed2cfb66_16 i (words check_6fdaed2cfb66_16 i) = .yes ∧
    e.fact check_6fdaed2cfb66_16 i (words check_6fdaed2cfb66_16 i) = .yes :=
  positive_iff check_6fdaed2cfb66_16 e i
example : tests check_6fdaed2cfb66_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
