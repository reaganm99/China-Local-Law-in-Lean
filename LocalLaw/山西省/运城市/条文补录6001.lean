import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推进社会主义精神文明建设。
并列行动分别核对
-/
def check_5da7cfe53458_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推进社会主义精神文明建设", .must⟩
theorem rule_5da7cfe53458_7 (e : Evidence) :
    review check_5da7cfe53458_7 e = .met ↔ complete check_5da7cfe53458_7 e :=
  met_iff check_5da7cfe53458_7 e
example : tests check_5da7cfe53458_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第九条（节选）　地方立法应当维护社会主义法制的统一、尊严、权威，不得与宪法、法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规相抵触。
同案履行及禁止核对
-/
def check_5da7cfe53458_9 : Rule :=
  ⟨"地方立法应当", "维护社会主义法制的统一、尊严、权威", "不得", "与宪法、法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规相抵触", .mustNot⟩
theorem rule_5da7cfe53458_9 (e : Evidence) :
    review check_5da7cfe53458_9 e = .met ↔ complete check_5da7cfe53458_9 e :=
  met_iff check_5da7cfe53458_9 e
example : tests check_5da7cfe53458_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十五条（节选）　柴堆、粪堆、煤堆和料堆以及其他杂物等应当堆放在村民自家院落内或者村民委员会指定的地方，不得在村庄巷道内乱堆乱放。
同案履行及禁止核对
-/
def check_d49ce57f65e5_15 : Rule :=
  ⟨"柴堆、粪堆、煤堆和料堆以及其他杂物等应当", "堆放在村民自家院落内或者村民委员会指定的地方", "不得", "在村庄巷道内乱堆乱放", .mustNot⟩
theorem rule_d49ce57f65e5_15 (e : Evidence) :
    review check_d49ce57f65e5_15 e = .met ↔ complete check_d49ce57f65e5_15 e :=
  met_iff check_d49ce57f65e5_15 e
example : tests check_d49ce57f65e5_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十七条（节选）　各类规模以下畜禽养殖场应当进入村庄统一规划的养殖小区或者建在村民委员会指定的区域，不得建在居民生活区内。
同案履行及禁止核对
-/
def check_d49ce57f65e5_17 : Rule :=
  ⟨"各类规模以下畜禽养殖场应当", "进入村庄统一规划的养殖小区或者建在村民委员会指定的区域", "不得", "建在居民生活区内", .mustNot⟩
theorem rule_d49ce57f65e5_17 (e : Evidence) :
    review check_d49ce57f65e5_17 e = .met ↔ complete check_d49ce57f65e5_17 e :=
  met_iff check_d49ce57f65e5_17 e
example : tests check_d49ce57f65e5_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
