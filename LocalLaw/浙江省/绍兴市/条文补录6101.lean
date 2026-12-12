import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第三条（节选）　包括：（一）故居、旧居、旧址、遗址、代表性建筑、纪念设施或者场所等；（二）档案、文献、作品、手稿、声像资料以及其他实物；
列举前两项归类核对
-/
def check_2a953d9968cd_3 : Rule :=
  ⟨"包括", .member, "故居、旧居、旧址、遗址、代表性建筑、纪念设施或者场所等", "档案、文献、作品、手稿、声像资料以及其他实物"⟩
theorem rule_2a953d9968cd_3 (e : Evidence) (i : Position) :
    review check_2a953d9968cd_3 e i = .listed ↔
    e.applies check_2a953d9968cd_3 i (words check_2a953d9968cd_3 i) = .yes ∧
    e.fact check_2a953d9968cd_3 i (words check_2a953d9968cd_3 i) = .yes :=
  positive_iff check_2a953d9968cd_3 e i
example : tests check_2a953d9968cd_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第九条（节选）　市大运河世界文化遗产保护规划应当体现大运河世界文化遗产的保护要求，主要包括以下内容：（一）大运河世界文化遗产和大运河其他遗产要素的构成、现状评估；（二）分类分段分级保护的重点、标准、措施；
列举前两项归类核对
-/
def check_635aa00eeb3c_9 : Rule :=
  ⟨"市大运河世界文化遗产保护规划应当体现大运河世界文化遗产的保护要求，主要包括以下内容", .member, "大运河世界文化遗产和大运河其他遗产要素的构成、现状评估", "分类分段分级保护的重点、标准、措施"⟩
theorem rule_635aa00eeb3c_9 (e : Evidence) (i : Position) :
    review check_635aa00eeb3c_9 e i = .listed ↔
    e.applies check_635aa00eeb3c_9 i (words check_635aa00eeb3c_9 i) = .yes ∧
    e.fact check_635aa00eeb3c_9 i (words check_635aa00eeb3c_9 i) = .yes :=
  positive_iff check_635aa00eeb3c_9 e i
example : tests check_635aa00eeb3c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第七条（节选）　公民应当遵守公共环境文明行为规范：（一）在公共场所衣着整洁，举止得体，语言文明，不大声喧哗，不随地吐痰；（二）不得随地便溺，不违反规定倾倒、丢弃垃圾；
列举前两项分别核对
-/
def check_77715e9478cf_7 : Rule :=
  ⟨"公民应当遵守公共环境文明行为规范", .must, "在公共场所衣着整洁，举止得体，语言文明，不大声喧哗，不随地吐痰", "不得随地便溺，不违反规定倾倒、丢弃垃圾"⟩
theorem rule_77715e9478cf_7 (e : Evidence) (i : Position) :
    review check_77715e9478cf_7 e i = .fulfilled ↔
    e.applies check_77715e9478cf_7 i (words check_77715e9478cf_7 i) = .yes ∧
    e.fact check_77715e9478cf_7 i (words check_77715e9478cf_7 i) = .yes :=
  positive_iff check_77715e9478cf_7 e i
example : tests check_77715e9478cf_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第八条（节选）　公民应当遵守交通文明行为规范：（一）驾驶机动车、非机动车应当按照交通信号指示行驶，服从交通警察指挥，主动让行执行紧急任务的警车、消防车、救护车、工程抢险车，不乱停乱放，不占用人行道、消防通道、应急车道；（二）驾驶机动车不随意变道、穿插、加塞和超车，不以手持方式使用电话，规范使用灯光和喇叭，行经人行横道时应当减速缓行，遇行人正在通过时应当停车让行；
列举前两项分别核对
-/
def check_77715e9478cf_8 : Rule :=
  ⟨"公民应当遵守交通文明行为规范", .must, "驾驶机动车、非机动车应当按照交通信号指示行驶，服从交通警察指挥，主动让行执行紧急任务的警车、消防车、救护车、工程抢险车，不乱停乱放，不占用人行道、消防通道、应急车道", "驾驶机动车不随意变道、穿插、加塞和超车，不以手持方式使用电话，规范使用灯光和喇叭，行经人行横道时应当减速缓行，遇行人正在通过时应当停车让行"⟩
theorem rule_77715e9478cf_8 (e : Evidence) (i : Position) :
    review check_77715e9478cf_8 e i = .fulfilled ↔
    e.applies check_77715e9478cf_8 i (words check_77715e9478cf_8 i) = .yes ∧
    e.fact check_77715e9478cf_8 i (words check_77715e9478cf_8 i) = .yes :=
  positive_iff check_77715e9478cf_8 e i
example : tests check_77715e9478cf_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第九条（节选）　公民应当遵守社区文明行为规范：（一）邻里之间团结友爱，和睦共处，互相理解,互相帮助，不干扰他人正常生活，依法、有序、文明处理矛盾纠纷；（二）自觉爱护公共设施设备，不乱放杂物，不高空抛物，不乱搭乱建，不私接管线，不乱停车辆，不侵占公用空间，不堵塞消防通道,不占用消防登高场地，不违反规定饲养家禽家畜，不践踏草坪、攀折花枝，不在公共绿地种植蔬菜；
列举前两项分别核对
-/
def check_77715e9478cf_9 : Rule :=
  ⟨"公民应当遵守社区文明行为规范", .must, "邻里之间团结友爱，和睦共处，互相理解,互相帮助，不干扰他人正常生活，依法、有序、文明处理矛盾纠纷", "自觉爱护公共设施设备，不乱放杂物，不高空抛物，不乱搭乱建，不私接管线，不乱停车辆，不侵占公用空间，不堵塞消防通道,不占用消防登高场地，不违反规定饲养家禽家畜，不践踏草坪、攀折花枝，不在公共绿地种植蔬菜"⟩
theorem rule_77715e9478cf_9 (e : Evidence) (i : Position) :
    review check_77715e9478cf_9 e i = .fulfilled ↔
    e.applies check_77715e9478cf_9 i (words check_77715e9478cf_9 i) = .yes ∧
    e.fact check_77715e9478cf_9 i (words check_77715e9478cf_9 i) = .yes :=
  positive_iff check_77715e9478cf_9 e i
example : tests check_77715e9478cf_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十条（节选）　公民应当遵守家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人；（二）夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风；
列举前两项分别核对
-/
def check_77715e9478cf_10 : Rule :=
  ⟨"公民应当遵守家庭文明行为规范", .must, "弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人", "夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风"⟩
theorem rule_77715e9478cf_10 (e : Evidence) (i : Position) :
    review check_77715e9478cf_10 e i = .fulfilled ↔
    e.applies check_77715e9478cf_10 i (words check_77715e9478cf_10 i) = .yes ∧
    e.fact check_77715e9478cf_10 i (words check_77715e9478cf_10 i) = .yes :=
  positive_iff check_77715e9478cf_10 e i
example : tests check_77715e9478cf_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十二条（节选）　公民应当遵守旅游文明行为规范：（一）保护绍兴古城和历史文化名镇名村，保护名胜古迹、珍贵文物和其他重要历史文化遗产；（二）尊重历史，尊重当地风俗习惯、文化传统，不侮辱、诋毁历史文化名人和英雄人物；
列举前两项分别核对
-/
def check_77715e9478cf_12 : Rule :=
  ⟨"公民应当遵守旅游文明行为规范", .must, "保护绍兴古城和历史文化名镇名村，保护名胜古迹、珍贵文物和其他重要历史文化遗产", "尊重历史，尊重当地风俗习惯、文化传统，不侮辱、诋毁历史文化名人和英雄人物"⟩
theorem rule_77715e9478cf_12 (e : Evidence) (i : Position) :
    review check_77715e9478cf_12 e i = .fulfilled ↔
    e.applies check_77715e9478cf_12 i (words check_77715e9478cf_12 i) = .yes ∧
    e.fact check_77715e9478cf_12 i (words check_77715e9478cf_12 i) = .yes :=
  positive_iff check_77715e9478cf_12 e i
example : tests check_77715e9478cf_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十三条（节选）　公民应当遵守商业文明行为规范：（一）诚信经营，不欺诈、诱骗、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益；（二）实行齐门经营，不占用人行道等公共场地，保持门前整洁卫生；
列举前两项分别核对
-/
def check_77715e9478cf_13 : Rule :=
  ⟨"公民应当遵守商业文明行为规范", .must, "诚信经营，不欺诈、诱骗、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益", "实行齐门经营，不占用人行道等公共场地，保持门前整洁卫生"⟩
theorem rule_77715e9478cf_13 (e : Evidence) (i : Position) :
    review check_77715e9478cf_13 e i = .fulfilled ↔
    e.applies check_77715e9478cf_13 i (words check_77715e9478cf_13 i) = .yes ∧
    e.fact check_77715e9478cf_13 i (words check_77715e9478cf_13 i) = .yes :=
  positive_iff check_77715e9478cf_13 e i
example : tests check_77715e9478cf_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
