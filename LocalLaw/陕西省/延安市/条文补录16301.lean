import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十八条（节选）　食品安全指导人员现场指导时主要检查下列内容：（一）食品原辅材料采购贮存及票据留存情况；（二）食品加工操作场所及环境卫生情况；
按引导语核对前两项的归属
-/
def check_0cfe4cb3aca7_18 : Rule :=
  ⟨"食品安全指导人员现场指导时主要检查下列内容", .member, "食品原辅材料采购贮存及票据留存情况", "食品加工操作场所及环境卫生情况"⟩
theorem rule_0cfe4cb3aca7_18 (e : Evidence) (i : Position) :
    review check_0cfe4cb3aca7_18 e i = .listed ↔
    e.applies check_0cfe4cb3aca7_18 i (words check_0cfe4cb3aca7_18 i) = .yes ∧
    e.fact check_0cfe4cb3aca7_18 i (words check_0cfe4cb3aca7_18 i) = .yes :=
  positive_iff check_0cfe4cb3aca7_18 e i
example : tests check_0cfe4cb3aca7_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第六十一条（节选）　任何单位和个人不得随意倾倒、抛撒、堆放或者焚烧生活垃圾，应当按照下列规定分类投放：（一）灯管、水银产品等易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后，投放至有害垃圾收集容器；（二）可回收物应当投放至可回收物收集容器或者交由再生资源回收经营企业回收；
按引导语核对前两项的归属
-/
def check_acb4bdf41d93_61 : Rule :=
  ⟨"任何单位和个人不得随意倾倒、抛撒、堆放或者焚烧生活垃圾，应当按照下列规定分类投放", .member, "灯管、水银产品等易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后，投放至有害垃圾收集容器", "可回收物应当投放至可回收物收集容器或者交由再生资源回收经营企业回收"⟩
theorem rule_acb4bdf41d93_61 (e : Evidence) (i : Position) :
    review check_acb4bdf41d93_61 e i = .listed ↔
    e.applies check_acb4bdf41d93_61 i (words check_acb4bdf41d93_61 i) = .yes ∧
    e.fact check_acb4bdf41d93_61 i (words check_acb4bdf41d93_61 i) = .yes :=
  positive_iff check_acb4bdf41d93_61 e i
example : tests check_acb4bdf41d93_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十五条（节选）　鼓励和支持苹果生产经营者采取下列措施提升苹果质量：（一）改造低产低效果园，推行先进栽培模式；（二）加强土壤生物改良；
按引导语核对前两项的归属
-/
def check_3cef652fa6bf_15 : Rule :=
  ⟨"鼓励和支持苹果生产经营者采取下列措施提升苹果质量", .member, "改造低产低效果园，推行先进栽培模式", "加强土壤生物改良"⟩
theorem rule_3cef652fa6bf_15 (e : Evidence) (i : Position) :
    review check_3cef652fa6bf_15 e i = .listed ↔
    e.applies check_3cef652fa6bf_15 i (words check_3cef652fa6bf_15 i) = .yes ∧
    e.fact check_3cef652fa6bf_15 i (words check_3cef652fa6bf_15 i) = .yes :=
  positive_iff check_3cef652fa6bf_15 e i
example : tests check_3cef652fa6bf_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
