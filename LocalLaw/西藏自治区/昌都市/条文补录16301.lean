import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十条（节选）　本市倡导下列文明行为，形成文明公约：（一）热爱祖国、热爱家乡；维护统一、反对分裂；维护团结、共建和谐。（二）遵纪守法、恪守公德；维护秩序、见义勇为；秉承公道、弘扬正气。
按引导语核对前两项的归属
-/
def check_e4ea37d0610d_10 : Rule :=
  ⟨"本市倡导下列文明行为，形成文明公约", .member, "热爱祖国、热爱家乡；维护统一、反对分裂；维护团结、共建和谐", "遵纪守法、恪守公德；维护秩序、见义勇为；秉承公道、弘扬正气"⟩
theorem rule_e4ea37d0610d_10 (e : Evidence) (i : Position) :
    review check_e4ea37d0610d_10 e i = .listed ↔
    e.applies check_e4ea37d0610d_10 i (words check_e4ea37d0610d_10 i) = .yes ∧
    e.fact check_e4ea37d0610d_10 i (words check_e4ea37d0610d_10 i) = .yes :=
  positive_iff check_e4ea37d0610d_10 e i
example : tests check_e4ea37d0610d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十三条（节选）　公民应当文明生活，自觉遵守下列行为规范：（一）弘扬勤俭节约传统美德，践行简约适度、绿色低碳的生活方式，防止食品浪费，文明用餐，提倡使用公筷公勺，减少一次性餐具使用；（二）文明节俭办理婚丧喜庆事宜，抵制摆阔、攀比、低俗陋习，文明殡葬、祭奠，不随意焚烧、抛洒祭奠物品；
按引导语核对前两项义务
-/
def check_e4ea37d0610d_13 : Rule :=
  ⟨"公民应当文明生活，自觉遵守下列行为规范", .must, "弘扬勤俭节约传统美德，践行简约适度、绿色低碳的生活方式，防止食品浪费，文明用餐，提倡使用公筷公勺，减少一次性餐具使用", "文明节俭办理婚丧喜庆事宜，抵制摆阔、攀比、低俗陋习，文明殡葬、祭奠，不随意焚烧、抛洒祭奠物品"⟩
theorem rule_e4ea37d0610d_13 (e : Evidence) (i : Position) :
    review check_e4ea37d0610d_13 e i = .fulfilled ↔
    e.applies check_e4ea37d0610d_13 i (words check_e4ea37d0610d_13 i) = .yes ∧
    e.fact check_e4ea37d0610d_13 i (words check_e4ea37d0610d_13 i) = .yes :=
  positive_iff check_e4ea37d0610d_13 e i
example : tests check_e4ea37d0610d_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十四条（节选）　公民应当文明出行，自觉遵守下列行为规范：（一）驾驶车辆应当主动避让警车、消防车、救护车、工程救险车等执行紧急任务的车辆，通过斑马线时应当礼让行人，行经积水路段减速慢行；不随意变道抢行逆行，不加塞插队，不拨打和接听手持电话、浏览信息、观看视频，不违规使用灯光、喇叭，不向车外抛洒物品，不违规载人载物；（二）乘坐公共交通工具应当有序上下，不抢座、不霸座，主动为老幼病残孕以及携带婴儿等有需要的乘客让座，不干扰正常驾驶，不在车厢内食用刺激性气味食品，不乘坐非法营运车辆；
按引导语核对前两项义务
-/
def check_e4ea37d0610d_14 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列行为规范", .must, "驾驶车辆应当主动避让警车、消防车、救护车、工程救险车等执行紧急任务的车辆，通过斑马线时应当礼让行人，行经积水路段减速慢行；不随意变道抢行逆行，不加塞插队，不拨打和接听手持电话、浏览信息、观看视频，不违规使用灯光、喇叭，不向车外抛洒物品，不违规载人载物", "乘坐公共交通工具应当有序上下，不抢座、不霸座，主动为老幼病残孕以及携带婴儿等有需要的乘客让座，不干扰正常驾驶，不在车厢内食用刺激性气味食品，不乘坐非法营运车辆"⟩
theorem rule_e4ea37d0610d_14 (e : Evidence) (i : Position) :
    review check_e4ea37d0610d_14 e i = .fulfilled ↔
    e.applies check_e4ea37d0610d_14 i (words check_e4ea37d0610d_14 i) = .yes ∧
    e.fact check_e4ea37d0610d_14 i (words check_e4ea37d0610d_14 i) = .yes :=
  positive_iff check_e4ea37d0610d_14 e i
example : tests check_e4ea37d0610d_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
