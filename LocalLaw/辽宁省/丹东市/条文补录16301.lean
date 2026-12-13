import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十三条（节选）　保修期满后，供热设施按照下列规定进行改造、维护、管理：（一）共用供热设施（含住宅楼外的供热设施和楼内的共用供热设施）由供热单位负责维护、管理，更换供热设施的费用由供热单位承担；（二）已经分户供热的住宅用户自用供热设施，已安装热计量表的以热计量表为界，未安装热计量表的以锁闭阀为界，热计量表或者锁闭阀以内（不含热计量表和锁闭阀）的供热设施，由用户负责日常管理，由供热单位负责维护，更换供热设施的费用由用户承担，但因供热事故造成的除外；
按引导语核对前两项的归属
-/
def check_428261599381_13 : Rule :=
  ⟨"保修期满后，供热设施按照下列规定进行改造、维护、管理", .member, "共用供热设施（含住宅楼外的供热设施和楼内的共用供热设施）由供热单位负责维护、管理，更换供热设施的费用由供热单位承担", "已经分户供热的住宅用户自用供热设施，已安装热计量表的以热计量表为界，未安装热计量表的以锁闭阀为界，热计量表或者锁闭阀以内（不含热计量表和锁闭阀）的供热设施，由用户负责日常管理，由供热单位负责维护，更换供热设施的费用由用户承担，但因供热事故造成的除外"⟩
theorem rule_428261599381_13 (e : Evidence) (i : Position) :
    review check_428261599381_13 e i = .listed ↔
    e.applies check_428261599381_13 i (words check_428261599381_13 i) = .yes ∧
    e.fact check_428261599381_13 i (words check_428261599381_13 i) = .yes :=
  positive_iff check_428261599381_13 e i
example : tests check_428261599381_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第九条（节选）　在维护公共环境卫生方面，应当遵守下列文明行为规范：（一）不乱扔乱倒垃圾，分类投放生活垃圾；（二）不随地吐痰、便溺；
按引导语核对前两项义务
-/
def check_2de90f02b8fc_9 : Rule :=
  ⟨"在维护公共环境卫生方面，应当遵守下列文明行为规范", .must, "不乱扔乱倒垃圾，分类投放生活垃圾", "不随地吐痰、便溺"⟩
theorem rule_2de90f02b8fc_9 (e : Evidence) (i : Position) :
    review check_2de90f02b8fc_9 e i = .fulfilled ↔
    e.applies check_2de90f02b8fc_9 i (words check_2de90f02b8fc_9 i) = .yes ∧
    e.fact check_2de90f02b8fc_9 i (words check_2de90f02b8fc_9 i) = .yes :=
  positive_iff check_2de90f02b8fc_9 e i
example : tests check_2de90f02b8fc_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十七条（节选）　除了法律、行政法规另有规定的以外，禁止任何单位和个人在自然保护区内从事下列活动：（一）排放沼泽湿地水资源或者截断湿地水系与外围水系的联系；（二）筑坝、烧荒、放牧、狩猎、挖沙、采药、开矿、采石、砍伐、捕捞、捡拾鸟蛋；
按引导语核对前两项的归属
-/
def check_402e035083e1_17 : Rule :=
  ⟨"除了法律、行政法规另有规定的以外，禁止任何单位和个人在自然保护区内从事下列活动", .member, "排放沼泽湿地水资源或者截断湿地水系与外围水系的联系", "筑坝、烧荒、放牧、狩猎、挖沙、采药、开矿、采石、砍伐、捕捞、捡拾鸟蛋"⟩
theorem rule_402e035083e1_17 (e : Evidence) (i : Position) :
    review check_402e035083e1_17 e i = .listed ↔
    e.applies check_402e035083e1_17 i (words check_402e035083e1_17 i) = .yes ∧
    e.fact check_402e035083e1_17 i (words check_402e035083e1_17 i) = .yes :=
  positive_iff check_402e035083e1_17 e i
example : tests check_402e035083e1_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
