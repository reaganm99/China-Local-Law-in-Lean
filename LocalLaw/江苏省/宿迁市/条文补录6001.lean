import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四十一条（节选）　管线出现安全事故或者重大安全隐患，管线产权单位、管理单位应当按照应急预案组织抢修，并及时向管线行业主管部门、应急管理部门报告。
同案两步履行核对
-/
def check_2321b96cf4fd_41 : Rule :=
  ⟨"管线出现安全事故或者重大安全隐患，管线产权单位、管理单位应当", "按照应急预案组织抢修", "并", "及时向管线行业主管部门、应急管理部门报告", .must⟩
theorem rule_2321b96cf4fd_41 (e : Evidence) :
    review check_2321b96cf4fd_41 e = .met ↔ complete check_2321b96cf4fd_41 e :=
  met_iff check_2321b96cf4fd_41 e
example : tests check_2321b96cf4fd_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第十七条（节选）　产生、收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧工业固体废物。
同案履行及禁止核对
-/
def check_ba91a7143633_17 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者，应当", "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施", "不得", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧工业固体废物", .mustNot⟩
theorem rule_ba91a7143633_17 (e : Evidence) :
    review check_ba91a7143633_17 e = .met ↔ complete check_ba91a7143633_17 e :=
  met_iff check_ba91a7143633_17 e
example : tests check_ba91a7143633_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第十六条（节选）　运输易产生扬尘物料的车辆和船舶应当采取密闭或者其他有效措施防止物料散落滴漏，并按照规定时间和路线行驶。
同案两步履行核对
-/
def check_b1c05b6a9296_16 : Rule :=
  ⟨"运输易产生扬尘物料的车辆和船舶应当", "采取密闭或者其他有效措施防止物料散落滴漏", "并", "按照规定时间和路线行驶", .must⟩
theorem rule_b1c05b6a9296_16 (e : Evidence) :
    review check_b1c05b6a9296_16 e = .met ↔ complete check_b1c05b6a9296_16 e :=
  met_iff check_b1c05b6a9296_16 e
example : tests check_b1c05b6a9296_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十条（节选）　酒产区地下水保护规划应当服从国土空间总体规划，并与依法编制的水资源综合规划、生态环境保护规划等专项规划相衔接。
同案两步履行核对
-/
def check_ec398fad8ef5_10 : Rule :=
  ⟨"酒产区地下水保护规划应当", "服从国土空间总体规划", "并", "与依法编制的水资源综合规划、生态环境保护规划等专项规划相衔接", .must⟩
theorem rule_ec398fad8ef5_10 (e : Evidence) :
    review check_ec398fad8ef5_10 e = .met ↔ complete check_ec398fad8ef5_10 e :=
  met_iff check_ec398fad8ef5_10 e
example : tests check_ec398fad8ef5_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第二十六条（节选）　已分类投放的生活垃圾应当分类收集、运输、处置，不得将已分类投放的生活垃圾混合收集、运输、处置。
同案履行及禁止核对
-/
def check_3d363891cc18_26 : Rule :=
  ⟨"已分类投放的生活垃圾应当", "分类收集、运输、处置", "不得", "将已分类投放的生活垃圾混合收集、运输、处置", .mustNot⟩
theorem rule_3d363891cc18_26 (e : Evidence) :
    review check_3d363891cc18_26 e = .met ↔ complete check_3d363891cc18_26 e :=
  met_iff check_3d363891cc18_26 e
example : tests check_3d363891cc18_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
