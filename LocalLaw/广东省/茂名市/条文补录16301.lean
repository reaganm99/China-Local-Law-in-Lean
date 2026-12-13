import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第十三条（节选）　在维护公共交通安全和秩序、出行文明方面，自觉遵守下列规定：（一）按照道路标志标线、交通信号灯指示驾驶车辆，主动礼让行人和执行紧急任务的警车、消防车、救护车、工程救险车等优先通行车辆，规范使用喇叭和灯光，不向车外抛掷物品；（二）机动车驾驶人及乘客下车前，应当观察车辆侧方和后方通行状况，避免开门时妨碍他人通行；
按引导语核对前两项的归属
-/
def check_210403cce665_13 : Rule :=
  ⟨"在维护公共交通安全和秩序、出行文明方面，自觉遵守下列规定", .member, "按照道路标志标线、交通信号灯指示驾驶车辆，主动礼让行人和执行紧急任务的警车、消防车、救护车、工程救险车等优先通行车辆，规范使用喇叭和灯光，不向车外抛掷物品", "机动车驾驶人及乘客下车前，应当观察车辆侧方和后方通行状况，避免开门时妨碍他人通行"⟩
theorem rule_210403cce665_13 (e : Evidence) (i : Position) :
    review check_210403cce665_13 e i = .listed ↔
    e.applies check_210403cce665_13 i (words check_210403cce665_13 i) = .yes ∧
    e.fact check_210403cce665_13 i (words check_210403cce665_13 i) = .yes :=
  positive_iff check_210403cce665_13 e i
example : tests check_210403cce665_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十一条（节选）　在维护家庭文明方面，自觉遵守下列规定：（一）传承优良家风和家庭美德，争创“好心茂名”家庭；（二）孝敬长辈，关心老人；
按引导语核对前两项的归属
-/
def check_210403cce665_21 : Rule :=
  ⟨"在维护家庭文明方面，自觉遵守下列规定", .member, "传承优良家风和家庭美德，争创“好心茂名”家庭", "孝敬长辈，关心老人"⟩
theorem rule_210403cce665_21 (e : Evidence) (i : Position) :
    review check_210403cce665_21 e i = .listed ↔
    e.applies check_210403cce665_21 i (words check_210403cce665_21 i) = .yes ∧
    e.fact check_210403cce665_21 i (words check_210403cce665_21 i) = .yes :=
  positive_iff check_210403cce665_21 e i
example : tests check_210403cce665_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第三十条（节选）　市、区（县级市）人民政府及有关部门应当加强对下列公共设施的规划、建设、维护和管理：（一）城市内街、窄道以及镇（街）主要街道内的机动车、非机动车停放标志标线，市政消火栓、消防车通道等市政设施及指引标识；（二）电动车辆充电设施；
按引导语核对前两项的归属
-/
def check_210403cce665_30 : Rule :=
  ⟨"市、区（县级市）人民政府及有关部门应当加强对下列公共设施的规划、建设、维护和管理", .member, "城市内街、窄道以及镇（街）主要街道内的机动车、非机动车停放标志标线，市政消火栓、消防车通道等市政设施及指引标识", "电动车辆充电设施"⟩
theorem rule_210403cce665_30 (e : Evidence) (i : Position) :
    review check_210403cce665_30 e i = .listed ↔
    e.applies check_210403cce665_30 i (words check_210403cce665_30 i) = .yes ∧
    e.fact check_210403cce665_30 i (words check_210403cce665_30 i) = .yes :=
  positive_iff check_210403cce665_30 e i
example : tests check_210403cce665_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第二十五条（节选）　本条例下列用语的含义：（一）剧本娱乐经营场所，是指根据既定的故事剧情，以逻辑推理或者情景活动为主，供消费者之间互动或者消费者与场所演职人员、工作人员互动的实景场地、机关密室。（二）点播影院，是指在电影院和流动放映活动场所之外，为观众观看自选影片提供放映服务经营活动的文化娱乐场所。
按引导语核对前两项的归属
-/
def check_070dc95d1ae0_25 : Rule :=
  ⟨"本条例下列用语的含义", .member, "剧本娱乐经营场所，是指根据既定的故事剧情，以逻辑推理或者情景活动为主，供消费者之间互动或者消费者与场所演职人员、工作人员互动的实景场地、机关密室", "点播影院，是指在电影院和流动放映活动场所之外，为观众观看自选影片提供放映服务经营活动的文化娱乐场所"⟩
theorem rule_070dc95d1ae0_25 (e : Evidence) (i : Position) :
    review check_070dc95d1ae0_25 e i = .listed ↔
    e.applies check_070dc95d1ae0_25 i (words check_070dc95d1ae0_25 i) = .yes ∧
    e.fact check_070dc95d1ae0_25 i (words check_070dc95d1ae0_25 i) = .yes :=
  positive_iff check_070dc95d1ae0_25 e i
example : tests check_070dc95d1ae0_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十六条（节选）　在集雨区域保护区内，禁止下列活动：（一）新建、扩建化工、印染、酿造、化学制浆、农药、化肥、电镀以及其他严重污染水环境的生产项目，或者改建增加排污量的建设项目；（二）向水体排放油类、酸液、碱液；
按引导语核对前两项禁止事项
-/
def check_a7ad57ee3bcb_16 : Rule :=
  ⟨"在集雨区域保护区内，禁止下列活动", .ban, "新建、扩建化工、印染、酿造、化学制浆、农药、化肥、电镀以及其他严重污染水环境的生产项目，或者改建增加排污量的建设项目", "向水体排放油类、酸液、碱液"⟩
theorem rule_a7ad57ee3bcb_16 (e : Evidence) (i : Position) :
    review check_a7ad57ee3bcb_16 e i = .prohibited ↔
    e.applies check_a7ad57ee3bcb_16 i (words check_a7ad57ee3bcb_16 i) = .yes ∧
    e.fact check_a7ad57ee3bcb_16 i (words check_a7ad57ee3bcb_16 i) = .yes :=
  positive_iff check_a7ad57ee3bcb_16 e i
example : tests check_a7ad57ee3bcb_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
