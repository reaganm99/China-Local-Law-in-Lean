import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十三条（节选）　保修期满后，供热设施按照下列规定进行改造、维护、管理：（一）共用供热设施（含住宅楼外的供热设施和楼内的共用供热设施）由供热单位负责维护、管理，更换供热设施的费用由供热单位承担；（二）已经分户供热的住宅用户自用供热设施，已安装热计量表的以热计量表为界，未安装热计量表的以锁闭阀为界，热计量表或者锁闭阀以内（不含热计量表和锁闭阀）的供热设施，由用户负责日常管理，可以委托供热单位负责维护，更换供热设施的费用由用户承担，但因供热事故造成的除外；
按引导语核对前两项的归属
-/
def check_f36863c622a0_13 : Rule :=
  ⟨"保修期满后，供热设施按照下列规定进行改造、维护、管理", .member, "共用供热设施（含住宅楼外的供热设施和楼内的共用供热设施）由供热单位负责维护、管理，更换供热设施的费用由供热单位承担", "已经分户供热的住宅用户自用供热设施，已安装热计量表的以热计量表为界，未安装热计量表的以锁闭阀为界，热计量表或者锁闭阀以内（不含热计量表和锁闭阀）的供热设施，由用户负责日常管理，可以委托供热单位负责维护，更换供热设施的费用由用户承担，但因供热事故造成的除外"⟩
theorem rule_f36863c622a0_13 (e : Evidence) (i : Position) :
    review check_f36863c622a0_13 e i = .listed ↔
    e.applies check_f36863c622a0_13 i (words check_f36863c622a0_13 i) = .yes ∧
    e.fact check_f36863c622a0_13 i (words check_f36863c622a0_13 i) = .yes :=
  positive_iff check_f36863c622a0_13 e i
example : tests check_f36863c622a0_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第九条（节选）　公民应当遵守社会公德，鼓励、支持下列行为：（一）见义勇为，参加抢险救灾救人；（二）参与扶贫、济困、扶老、助残、救孤、助学、医疗救助等公益活动；
按引导语核对前两项的归属
-/
def check_23b6aaa64ac6_9 : Rule :=
  ⟨"公民应当遵守社会公德，鼓励、支持下列行为", .member, "见义勇为，参加抢险救灾救人", "参与扶贫、济困、扶老、助残、救孤、助学、医疗救助等公益活动"⟩
theorem rule_23b6aaa64ac6_9 (e : Evidence) (i : Position) :
    review check_23b6aaa64ac6_9 e i = .listed ↔
    e.applies check_23b6aaa64ac6_9 i (words check_23b6aaa64ac6_9 i) = .yes ∧
    e.fact check_23b6aaa64ac6_9 i (words check_23b6aaa64ac6_9 i) = .yes :=
  positive_iff check_23b6aaa64ac6_9 e i
example : tests check_23b6aaa64ac6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十二条（节选）　公民应当践行文明的生活方式，倡导下列行为：（一）维护粮食安全，节约水、电、油、气等资源；（二）杜绝餐饮浪费，按需用餐点餐，使用公筷公勺；
按引导语核对前两项的归属
-/
def check_23b6aaa64ac6_12 : Rule :=
  ⟨"公民应当践行文明的生活方式，倡导下列行为", .member, "维护粮食安全，节约水、电、油、气等资源", "杜绝餐饮浪费，按需用餐点餐，使用公筷公勺"⟩
theorem rule_23b6aaa64ac6_12 (e : Evidence) (i : Position) :
    review check_23b6aaa64ac6_12 e i = .listed ↔
    e.applies check_23b6aaa64ac6_12 i (words check_23b6aaa64ac6_12 i) = .yes ∧
    e.fact check_23b6aaa64ac6_12 i (words check_23b6aaa64ac6_12 i) = .yes :=
  positive_iff check_23b6aaa64ac6_12 e i
example : tests check_23b6aaa64ac6_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十三条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）着装整洁得体，言行举止文明，不大声喧哗；（二）等候服务时依次排队，有序礼让；
按引导语核对前两项义务
-/
def check_23b6aaa64ac6_13 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列行为规范", .must, "着装整洁得体，言行举止文明，不大声喧哗", "等候服务时依次排队，有序礼让"⟩
theorem rule_23b6aaa64ac6_13 (e : Evidence) (i : Position) :
    review check_23b6aaa64ac6_13 e i = .fulfilled ↔
    e.applies check_23b6aaa64ac6_13 i (words check_23b6aaa64ac6_13 i) = .yes ∧
    e.fact check_23b6aaa64ac6_13 i (words check_23b6aaa64ac6_13 i) = .yes :=
  positive_iff check_23b6aaa64ac6_13 e i
example : tests check_23b6aaa64ac6_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十四条（节选）　在社区文明方面，重点治理下列行为：（一）在居民小区内私搭乱建，在建筑物的公共通道、楼梯间、安全出口等处堆放杂物；（二）私拉乱接电线，在建筑物公共通道、楼梯间、安全出口等处为电动车充电；
按引导语核对前两项的归属
-/
def check_23b6aaa64ac6_24 : Rule :=
  ⟨"在社区文明方面，重点治理下列行为", .member, "在居民小区内私搭乱建，在建筑物的公共通道、楼梯间、安全出口等处堆放杂物", "私拉乱接电线，在建筑物公共通道、楼梯间、安全出口等处为电动车充电"⟩
theorem rule_23b6aaa64ac6_24 (e : Evidence) (i : Position) :
    review check_23b6aaa64ac6_24 e i = .listed ↔
    e.applies check_23b6aaa64ac6_24 i (words check_23b6aaa64ac6_24 i) = .yes ∧
    e.fact check_23b6aaa64ac6_24 i (words check_23b6aaa64ac6_24 i) = .yes :=
  positive_iff check_23b6aaa64ac6_24 e i
example : tests check_23b6aaa64ac6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第三十一条（节选）　本条例中下列用语的含义：（一）海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。（二）海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的设施，包括透水铺装、屋顶绿化、下沉式绿地、生物滞留设施、渗透塘、渗井、湿塘、雨水花园、雨水湿地、蓄水池、雨水罐、调节塘、调节池、植草沟、渗管、渗渠、植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨污分流设施等。
按引导语核对前两项的归属
-/
def check_a7647e004743_31 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式", "海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的设施，包括透水铺装、屋顶绿化、下沉式绿地、生物滞留设施、渗透塘、渗井、湿塘、雨水花园、雨水湿地、蓄水池、雨水罐、调节塘、调节池、植草沟、渗管、渗渠、植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨污分流设施等"⟩
theorem rule_a7647e004743_31 (e : Evidence) (i : Position) :
    review check_a7647e004743_31 e i = .listed ↔
    e.applies check_a7647e004743_31 i (words check_a7647e004743_31 i) = .yes ∧
    e.fact check_a7647e004743_31 i (words check_a7647e004743_31 i) = .yes :=
  positive_iff check_a7647e004743_31 e i
example : tests check_a7647e004743_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
