import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第二十八条（节选）　禁止下列损害城市绿化及其设施的行为：（一）损坏花坛、绿篱、草坪，攀折树木，剥刮树皮；（二）在树上牵绳挂物、架设电线、悬挂广告、刻划钉钉；
按引导语核对前两项禁止事项
-/
def check_a7dab256e405_28 : Rule :=
  ⟨"禁止下列损害城市绿化及其设施的行为", .ban, "损坏花坛、绿篱、草坪，攀折树木，剥刮树皮", "在树上牵绳挂物、架设电线、悬挂广告、刻划钉钉"⟩
theorem rule_a7dab256e405_28 (e : Evidence) (i : Position) :
    review check_a7dab256e405_28 e i = .prohibited ↔
    e.applies check_a7dab256e405_28 i (words check_a7dab256e405_28 i) = .yes ∧
    e.fact check_a7dab256e405_28 i (words check_a7dab256e405_28 i) = .yes :=
  positive_iff check_a7dab256e405_28 e i
example : tests check_a7dab256e405_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第十条（节选）　鼓励志愿者、志愿服务组织在以下领域开展志愿服务：（一）参与农业技术推广、乡村教育支持、留守儿童关爱，协助红枣、核桃、小杂粮等特色产业品牌推广和电商助农等乡村振兴活动；（二）参与吕梁山区生态保护和修复、水土保持、植树造林、污染防治等生态环保活动；
按引导语核对前两项的归属
-/
def check_7909668449e0_10 : Rule :=
  ⟨"鼓励志愿者、志愿服务组织在以下领域开展志愿服务", .member, "参与农业技术推广、乡村教育支持、留守儿童关爱，协助红枣、核桃、小杂粮等特色产业品牌推广和电商助农等乡村振兴活动", "参与吕梁山区生态保护和修复、水土保持、植树造林、污染防治等生态环保活动"⟩
theorem rule_7909668449e0_10 (e : Evidence) (i : Position) :
    review check_7909668449e0_10 e i = .listed ↔
    e.applies check_7909668449e0_10 i (words check_7909668449e0_10 i) = .yes ∧
    e.fact check_7909668449e0_10 i (words check_7909668449e0_10 i) = .yes :=
  positive_iff check_7909668449e0_10 e i
example : tests check_7909668449e0_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十一条（节选）　公民应当维护公共场所秩序，遵守下列规定：（一）举止文明，衣着得体，不得大声喧哗、使用粗言秽语；（二）在室内公共场所收看、收听视听资料时佩戴耳机；
按引导语核对前两项的归属
-/
def check_bc072e6bf9dd_11 : Rule :=
  ⟨"公民应当维护公共场所秩序，遵守下列规定", .member, "举止文明，衣着得体，不得大声喧哗、使用粗言秽语", "在室内公共场所收看、收听视听资料时佩戴耳机"⟩
theorem rule_bc072e6bf9dd_11 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_11 e i = .listed ↔
    e.applies check_bc072e6bf9dd_11 i (words check_bc072e6bf9dd_11 i) = .yes ∧
    e.fact check_bc072e6bf9dd_11 i (words check_bc072e6bf9dd_11 i) = .yes :=
  positive_iff check_bc072e6bf9dd_11 e i
example : tests check_bc072e6bf9dd_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十二条（节选）　公民应当维护公共环境卫生，遵守下列规定：（一）减少垃圾产生，按照垃圾分类原则及相关规定投放生活垃圾；（二）不得乱扔果皮、纸屑、烟蒂、包装袋等废弃物；
按引导语核对前两项的归属
-/
def check_bc072e6bf9dd_12 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列规定", .member, "减少垃圾产生，按照垃圾分类原则及相关规定投放生活垃圾", "不得乱扔果皮、纸屑、烟蒂、包装袋等废弃物"⟩
theorem rule_bc072e6bf9dd_12 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_12 e i = .listed ↔
    e.applies check_bc072e6bf9dd_12 i (words check_bc072e6bf9dd_12 i) = .yes ∧
    e.fact check_bc072e6bf9dd_12 i (words check_bc072e6bf9dd_12 i) = .yes :=
  positive_iff check_bc072e6bf9dd_12 e i
example : tests check_bc072e6bf9dd_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十三条（节选）　公民应当维护交通秩序，遵守下列规定：（一）驾驶车辆时，不得以手持方式使用电话或者其他电子产品，不得随意变道、穿插、加塞、占用应急车道，不得违规使用灯光和喇叭；（二）驾驶车辆至人行横道时，减速行驶，礼让行人，遇到正在执行任务的消防车、救护车等特殊车辆时主动让行；
按引导语核对前两项的归属
-/
def check_bc072e6bf9dd_13 : Rule :=
  ⟨"公民应当维护交通秩序，遵守下列规定", .member, "驾驶车辆时，不得以手持方式使用电话或者其他电子产品，不得随意变道、穿插、加塞、占用应急车道，不得违规使用灯光和喇叭", "驾驶车辆至人行横道时，减速行驶，礼让行人，遇到正在执行任务的消防车、救护车等特殊车辆时主动让行"⟩
theorem rule_bc072e6bf9dd_13 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_13 e i = .listed ↔
    e.applies check_bc072e6bf9dd_13 i (words check_bc072e6bf9dd_13 i) = .yes ∧
    e.fact check_bc072e6bf9dd_13 i (words check_bc072e6bf9dd_13 i) = .yes :=
  positive_iff check_bc072e6bf9dd_13 e i
example : tests check_bc072e6bf9dd_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十五条（节选）　施工单位应当文明施工，遵守下列规定：（一）采取围挡、防尘、降噪等措施，减少对周边环境的影响；（二）在施工现场醒目位置设置公示标牌；
按引导语核对前两项义务
-/
def check_bc072e6bf9dd_15 : Rule :=
  ⟨"施工单位应当文明施工，遵守下列规定", .must, "采取围挡、防尘、降噪等措施，减少对周边环境的影响", "在施工现场醒目位置设置公示标牌"⟩
theorem rule_bc072e6bf9dd_15 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_15 e i = .fulfilled ↔
    e.applies check_bc072e6bf9dd_15 i (words check_bc072e6bf9dd_15 i) = .yes ∧
    e.fact check_bc072e6bf9dd_15 i (words check_bc072e6bf9dd_15 i) = .yes :=
  positive_iff check_bc072e6bf9dd_15 e i
example : tests check_bc072e6bf9dd_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十七条（节选）　村民应当参与文明乡村建设，遵守下列规定：（一）自觉践行村规民约，保护生态环境，美化人居环境，促进移风易俗，维护淳朴民风，养成文明健康生活方式；（二）不得随意堆放或者丢弃病死畜禽、农药及其包装物、柴草等杂物；
按引导语核对前两项的归属
-/
def check_bc072e6bf9dd_17 : Rule :=
  ⟨"村民应当参与文明乡村建设，遵守下列规定", .member, "自觉践行村规民约，保护生态环境，美化人居环境，促进移风易俗，维护淳朴民风，养成文明健康生活方式", "不得随意堆放或者丢弃病死畜禽、农药及其包装物、柴草等杂物"⟩
theorem rule_bc072e6bf9dd_17 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_17 e i = .listed ↔
    e.applies check_bc072e6bf9dd_17 i (words check_bc072e6bf9dd_17 i) = .yes ∧
    e.fact check_bc072e6bf9dd_17 i (words check_bc072e6bf9dd_17 i) = .yes :=
  positive_iff check_bc072e6bf9dd_17 e i
example : tests check_bc072e6bf9dd_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十七条（节选）　弘扬社会正气，鼓励下列文明行为：（一）积极参与法治宣传、文化教育、生态环保、社会治理等志愿服务活动；（二）采取合法、适当的方式，在力所能及的范围内实施见义勇为；
按引导语核对前两项的归属
-/
def check_bc072e6bf9dd_27 : Rule :=
  ⟨"弘扬社会正气，鼓励下列文明行为", .member, "积极参与法治宣传、文化教育、生态环保、社会治理等志愿服务活动", "采取合法、适当的方式，在力所能及的范围内实施见义勇为"⟩
theorem rule_bc072e6bf9dd_27 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_27 e i = .listed ↔
    e.applies check_bc072e6bf9dd_27 i (words check_bc072e6bf9dd_27 i) = .yes ∧
    e.fact check_bc072e6bf9dd_27 i (words check_bc072e6bf9dd_27 i) = .yes :=
  positive_iff check_bc072e6bf9dd_27 e i
example : tests check_bc072e6bf9dd_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十九条（节选）　电动自行车驾驶人有列下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款:（一）未悬挂号牌上道路行驶；（二）伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证；
按引导语核对前两项的归属
-/
def check_a5576143d476_39 : Rule :=
  ⟨"电动自行车驾驶人有列下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款", .member, "未悬挂号牌上道路行驶", "伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证"⟩
theorem rule_a5576143d476_39 (e : Evidence) (i : Position) :
    review check_a5576143d476_39 e i = .listed ↔
    e.applies check_a5576143d476_39 i (words check_a5576143d476_39 i) = .yes ∧
    e.fact check_a5576143d476_39 i (words check_a5576143d476_39 i) = .yes :=
  positive_iff check_a5576143d476_39 e i
example : tests check_a5576143d476_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
