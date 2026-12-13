import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十六条（节选）　鼓励下列行为：（一）参加文明建设、生态环境保护和社会治理等志愿服务活动；（二）参加扶贫、济困、助老、救孤、恤病、助残、助学和赈灾等公益活动；
按引导语核对前两项的归属
-/
def check_b9cd9e1204d7_26 : Rule :=
  ⟨"鼓励下列行为", .member, "参加文明建设、生态环境保护和社会治理等志愿服务活动", "参加扶贫、济困、助老、救孤、恤病、助残、助学和赈灾等公益活动"⟩
theorem rule_b9cd9e1204d7_26 (e : Evidence) (i : Position) :
    review check_b9cd9e1204d7_26 e i = .listed ↔
    e.applies check_b9cd9e1204d7_26 i (words check_b9cd9e1204d7_26 i) = .yes ∧
    e.fact check_b9cd9e1204d7_26 i (words check_b9cd9e1204d7_26 i) = .yes :=
  positive_iff check_b9cd9e1204d7_26 e i
example : tests check_b9cd9e1204d7_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十八条（节选）　遵守下列行为规范：（一）维护生态文明。保护山体、森林资源和野生动植物，不擅自引进、释放或者丢弃外来物种，不非法食用、买卖野生动物及其制品，不违规垂钓和捕鱼，不违规野外用火，不露天焚烧废弃物；（二）维护公共文明。配合执行疾病预防措施，爱护公共设施，维护公共场所干净整洁，衣着得体、言行得当，遵守公共服务秩序，不得在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；
按引导语核对前两项的归属
-/
def check_b9cd9e1204d7_28 : Rule :=
  ⟨"遵守下列行为规范", .member, "维护生态文明。保护山体、森林资源和野生动植物，不擅自引进、释放或者丢弃外来物种，不非法食用、买卖野生动物及其制品，不违规垂钓和捕鱼，不违规野外用火，不露天焚烧废弃物", "维护公共文明。配合执行疾病预防措施，爱护公共设施，维护公共场所干净整洁，衣着得体、言行得当，遵守公共服务秩序，不得在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人"⟩
theorem rule_b9cd9e1204d7_28 (e : Evidence) (i : Position) :
    review check_b9cd9e1204d7_28 e i = .listed ↔
    e.applies check_b9cd9e1204d7_28 i (words check_b9cd9e1204d7_28 i) = .yes ∧
    e.fact check_b9cd9e1204d7_28 i (words check_b9cd9e1204d7_28 i) = .yes :=
  positive_iff check_b9cd9e1204d7_28 e i
example : tests check_b9cd9e1204d7_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第三十一条（节选）　新村聚居点管理经费来源：（一）按照居民管理公约收取；（二）公共设施、公共场地经营收益；
按引导语核对前两项的归属
-/
def check_4242d7f52e37_31 : Rule :=
  ⟨"新村聚居点管理经费来源", .member, "按照居民管理公约收取", "公共设施、公共场地经营收益"⟩
theorem rule_4242d7f52e37_31 (e : Evidence) (i : Position) :
    review check_4242d7f52e37_31 e i = .listed ↔
    e.applies check_4242d7f52e37_31 i (words check_4242d7f52e37_31 i) = .yes ∧
    e.fact check_4242d7f52e37_31 i (words check_4242d7f52e37_31 i) = .yes :=
  positive_iff check_4242d7f52e37_31 e i
example : tests check_4242d7f52e37_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
