import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十四条（节选）　在维护公共卫生方面，应当遵守下列文明行为：(一)爱护和合理使用公共场所设施，维护公共场所卫生；(二)文明如厕，用后冲水，保持公厕卫生；
按引导语核对前两项义务
-/
def check_eeaafe91fb3f_14 : Rule :=
  ⟨"在维护公共卫生方面，应当遵守下列文明行为", .must, "爱护和合理使用公共场所设施，维护公共场所卫生", "文明如厕，用后冲水，保持公厕卫生"⟩
theorem rule_eeaafe91fb3f_14 (e : Evidence) (i : Position) :
    review check_eeaafe91fb3f_14 e i = .fulfilled ↔
    e.applies check_eeaafe91fb3f_14 i (words check_eeaafe91fb3f_14 i) = .yes ∧
    e.fact check_eeaafe91fb3f_14 i (words check_eeaafe91fb3f_14 i) = .yes :=
  positive_iff check_eeaafe91fb3f_14 e i
example : tests check_eeaafe91fb3f_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十八条（节选）　在维护网络文明方面，应当遵守下列文明行为：(一)尊德守法、文明互动、理性表达，远离不良网站，防止网络沉迷，自觉维护良好网络秩序；(二)创作、传播爱社会主义爱党爱国爱家乡的网络作品；
按引导语核对前两项义务
-/
def check_eeaafe91fb3f_18 : Rule :=
  ⟨"在维护网络文明方面，应当遵守下列文明行为", .must, "尊德守法、文明互动、理性表达，远离不良网站，防止网络沉迷，自觉维护良好网络秩序", "创作、传播爱社会主义爱党爱国爱家乡的网络作品"⟩
theorem rule_eeaafe91fb3f_18 (e : Evidence) (i : Position) :
    review check_eeaafe91fb3f_18 e i = .fulfilled ↔
    e.applies check_eeaafe91fb3f_18 i (words check_eeaafe91fb3f_18 i) = .yes ∧
    e.fact check_eeaafe91fb3f_18 i (words check_eeaafe91fb3f_18 i) = .yes :=
  positive_iff check_eeaafe91fb3f_18 e i
example : tests check_eeaafe91fb3f_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十九条（节选）　在健康文明、绿色环保生活方面，提倡下列文明行为：(一)节约水、电、气、油等资源；(二)厉行节约，文明用餐，适量点餐，制止餐饮浪费行为；
按引导语核对前两项的归属
-/
def check_eeaafe91fb3f_19 : Rule :=
  ⟨"在健康文明、绿色环保生活方面，提倡下列文明行为", .member, "节约水、电、气、油等资源", "厉行节约，文明用餐，适量点餐，制止餐饮浪费行为"⟩
theorem rule_eeaafe91fb3f_19 (e : Evidence) (i : Position) :
    review check_eeaafe91fb3f_19 e i = .listed ↔
    e.applies check_eeaafe91fb3f_19 i (words check_eeaafe91fb3f_19 i) = .yes ∧
    e.fact check_eeaafe91fb3f_19 i (words check_eeaafe91fb3f_19 i) = .yes :=
  positive_iff check_eeaafe91fb3f_19 e i
example : tests check_eeaafe91fb3f_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十五条（节选）　在公共场所秩序方面，禁止下列不文明行为：(一)在街道、广场、公园等公共场所娱乐、健身时使用音响设备超过国家规定的环境噪声排放标准；(二)在商业经营活动中使用高音喇叭或者其他发出高噪声的方法招揽顾客；
按引导语核对前两项禁止事项
-/
def check_eeaafe91fb3f_25 : Rule :=
  ⟨"在公共场所秩序方面，禁止下列不文明行为", .ban, "在街道、广场、公园等公共场所娱乐、健身时使用音响设备超过国家规定的环境噪声排放标准", "在商业经营活动中使用高音喇叭或者其他发出高噪声的方法招揽顾客"⟩
theorem rule_eeaafe91fb3f_25 (e : Evidence) (i : Position) :
    review check_eeaafe91fb3f_25 e i = .prohibited ↔
    e.applies check_eeaafe91fb3f_25 i (words check_eeaafe91fb3f_25 i) = .yes ∧
    e.fact check_eeaafe91fb3f_25 i (words check_eeaafe91fb3f_25 i) = .yes :=
  positive_iff check_eeaafe91fb3f_25 e i
example : tests check_eeaafe91fb3f_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第二十三条（节选）　任何单位和个人不得在公共停车设施、道路停车泊位从事下列行为：（一）擅自设置地桩、地锁以及放置其他障碍物圈占停车泊位；（二）堆放物品、摆摊设点，从事经营性清洗、维修车辆等活动；
按引导语核对前两项禁止事项
-/
def check_db33760e3529_23 : Rule :=
  ⟨"任何单位和个人不得在公共停车设施、道路停车泊位从事下列行为", .ban, "擅自设置地桩、地锁以及放置其他障碍物圈占停车泊位", "堆放物品、摆摊设点，从事经营性清洗、维修车辆等活动"⟩
theorem rule_db33760e3529_23 (e : Evidence) (i : Position) :
    review check_db33760e3529_23 e i = .prohibited ↔
    e.applies check_db33760e3529_23 i (words check_db33760e3529_23 i) = .yes ∧
    e.fact check_db33760e3529_23 i (words check_db33760e3529_23 i) = .yes :=
  positive_iff check_db33760e3529_23 e i
example : tests check_db33760e3529_23 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
