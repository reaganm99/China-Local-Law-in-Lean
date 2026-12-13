import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十八条（节选）　互助性养老服务设施提供如下服务：（一）为留守老年人、分散供养特困老年人等提供日间助餐、助医、助行等照料服务；（二）为距离互助性养老服务设施较远或行动不方便的老年人提供配餐、送餐、探视巡访等服务；
按引导语核对前两项的归属
-/
def check_2fd93f15a258_28 : Rule :=
  ⟨"互助性养老服务设施提供如下服务", .member, "为留守老年人、分散供养特困老年人等提供日间助餐、助医、助行等照料服务", "为距离互助性养老服务设施较远或行动不方便的老年人提供配餐、送餐、探视巡访等服务"⟩
theorem rule_2fd93f15a258_28 (e : Evidence) (i : Position) :
    review check_2fd93f15a258_28 e i = .listed ↔
    e.applies check_2fd93f15a258_28 i (words check_2fd93f15a258_28 i) = .yes ∧
    e.fact check_2fd93f15a258_28 i (words check_2fd93f15a258_28 i) = .yes :=
  positive_iff check_2fd93f15a258_28 e i
example : tests check_2fd93f15a258_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第十四条（节选）　养护责任人应当由县（市、区）古树名木主管部门按照下列规定确定：（一）机关、团体、企业事业单位和不可移动文物保护单位、宗教活动场所等用地范围内的古树名木，由所在单位负责养护；（二）铁路、公路、江河堤坝和水库湖渠等用地范围内的古树名木，由其管理单位负责养护；
按引导语核对前两项的归属
-/
def check_0a9fe1ffa936_14 : Rule :=
  ⟨"养护责任人应当由县（市、区）古树名木主管部门按照下列规定确定", .member, "机关、团体、企业事业单位和不可移动文物保护单位、宗教活动场所等用地范围内的古树名木，由所在单位负责养护", "铁路、公路、江河堤坝和水库湖渠等用地范围内的古树名木，由其管理单位负责养护"⟩
theorem rule_0a9fe1ffa936_14 (e : Evidence) (i : Position) :
    review check_0a9fe1ffa936_14 e i = .listed ↔
    e.applies check_0a9fe1ffa936_14 i (words check_0a9fe1ffa936_14 i) = .yes ∧
    e.fact check_0a9fe1ffa936_14 i (words check_0a9fe1ffa936_14 i) = .yes :=
  positive_iff check_0a9fe1ffa936_14 e i
example : tests check_0a9fe1ffa936_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第十九条（节选）　禁止实施下列损害古树名木及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古树名木；（二）挖根、剥损树皮、过度修剪枝干；
按引导语核对前两项禁止事项
-/
def check_0a9fe1ffa936_19 : Rule :=
  ⟨"禁止实施下列损害古树名木及其生长环境的行为", .ban, "买卖、运输、加工非法采伐、移植的古树名木", "挖根、剥损树皮、过度修剪枝干"⟩
theorem rule_0a9fe1ffa936_19 (e : Evidence) (i : Position) :
    review check_0a9fe1ffa936_19 e i = .prohibited ↔
    e.applies check_0a9fe1ffa936_19 i (words check_0a9fe1ffa936_19 i) = .yes ∧
    e.fact check_0a9fe1ffa936_19 i (words check_0a9fe1ffa936_19 i) = .yes :=
  positive_iff check_0a9fe1ffa936_19 e i
example : tests check_0a9fe1ffa936_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十六条（节选）　禁止下列影响车辆正常运营、危害公共安全的行为：（一）抢夺方向盘、变速杆等操纵装置，殴打、拉拽、辱骂从业人员；（二）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用紧急或者安全装置；
按引导语核对前两项禁止事项
-/
def check_828faf43a59b_36 : Rule :=
  ⟨"禁止下列影响车辆正常运营、危害公共安全的行为", .ban, "抢夺方向盘、变速杆等操纵装置，殴打、拉拽、辱骂从业人员", "擅自操作有警示标志的按钮、开关装置，非紧急状态下动用紧急或者安全装置"⟩
theorem rule_828faf43a59b_36 (e : Evidence) (i : Position) :
    review check_828faf43a59b_36 e i = .prohibited ↔
    e.applies check_828faf43a59b_36 i (words check_828faf43a59b_36 i) = .yes ∧
    e.fact check_828faf43a59b_36 i (words check_828faf43a59b_36 i) = .yes :=
  positive_iff check_828faf43a59b_36 e i
example : tests check_828faf43a59b_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第九条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）在公共场所等候服务时依次排队，参加娱乐观赏活动时遵守秩序和礼仪，与他人保持适当距离，不喧哗吵闹、粗言秽语、袒露身体；（二）使用电梯先下后上，行经楼梯或者天桥等设施时有序通过；
按引导语核对前两项义务
-/
def check_32969c8180e7_9 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列行为规范", .must, "在公共场所等候服务时依次排队，参加娱乐观赏活动时遵守秩序和礼仪，与他人保持适当距离，不喧哗吵闹、粗言秽语、袒露身体", "使用电梯先下后上，行经楼梯或者天桥等设施时有序通过"⟩
theorem rule_32969c8180e7_9 (e : Evidence) (i : Position) :
    review check_32969c8180e7_9 e i = .fulfilled ↔
    e.applies check_32969c8180e7_9 i (words check_32969c8180e7_9 i) = .yes ∧
    e.fact check_32969c8180e7_9 i (words check_32969c8180e7_9 i) = .yes :=
  positive_iff check_32969c8180e7_9 e i
example : tests check_32969c8180e7_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十条（节选）　公民应当文明出行，遵守下列行为规范：（一）驾乘机动车时不向车外抛洒物品；车辆经过积水路段、人行横道或者没有交通信号指示灯的路口时应当减速慢行，在行人通过时应当停车礼让；夜间行驶应当正确使用远光灯；（二）驾乘电动自行车时按照规定佩戴安全头盔，按照划定的车道行驶，不超速、逆行、抢道；
按引导语核对前两项义务
-/
def check_32969c8180e7_10 : Rule :=
  ⟨"公民应当文明出行，遵守下列行为规范", .must, "驾乘机动车时不向车外抛洒物品；车辆经过积水路段、人行横道或者没有交通信号指示灯的路口时应当减速慢行，在行人通过时应当停车礼让；夜间行驶应当正确使用远光灯", "驾乘电动自行车时按照规定佩戴安全头盔，按照划定的车道行驶，不超速、逆行、抢道"⟩
theorem rule_32969c8180e7_10 (e : Evidence) (i : Position) :
    review check_32969c8180e7_10 e i = .fulfilled ↔
    e.applies check_32969c8180e7_10 i (words check_32969c8180e7_10 i) = .yes ∧
    e.fact check_32969c8180e7_10 i (words check_32969c8180e7_10 i) = .yes :=
  positive_iff check_32969c8180e7_10 e i
example : tests check_32969c8180e7_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三十九条（节选）　违反本条例第十条，按照下列规定予以处罚：（一）违反第一项规定，向车外抛洒物品的，由城市管理执法部门处警告或者五十元罚款；不按照规定减速或者礼让行人的，由公安机关处警告或者一百元罚款；（二）违反第二项规定的，由公安机关处警告或者五十元罚款；
按引导语核对前两项的归属
-/
def check_32969c8180e7_39 : Rule :=
  ⟨"违反本条例第十条，按照下列规定予以处罚", .member, "违反第一项规定，向车外抛洒物品的，由城市管理执法部门处警告或者五十元罚款；不按照规定减速或者礼让行人的，由公安机关处警告或者一百元罚款", "违反第二项规定的，由公安机关处警告或者五十元罚款"⟩
theorem rule_32969c8180e7_39 (e : Evidence) (i : Position) :
    review check_32969c8180e7_39 e i = .listed ↔
    e.applies check_32969c8180e7_39 i (words check_32969c8180e7_39 i) = .yes ∧
    e.fact check_32969c8180e7_39 i (words check_32969c8180e7_39 i) = .yes :=
  positive_iff check_32969c8180e7_39 e i
example : tests check_32969c8180e7_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
