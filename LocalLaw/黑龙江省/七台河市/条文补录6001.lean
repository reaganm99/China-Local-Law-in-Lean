import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四十六条（节选）　市人民政府提出的地方性法规案，应当经其全体会议或者常务会议讨论通过，并于常务委员会举行会议三十日前提交常务委员会。
同案两步履行核对
-/
def check_d623301e6458_46 : Rule :=
  ⟨"市人民政府提出的地方性法规案，应当", "经其全体会议或者常务会议讨论通过", "并", "于常务委员会举行会议三十日前提交常务委员会", .must⟩
theorem rule_d623301e6458_46 (e : Evidence) :
    review check_d623301e6458_46 e = .met ↔ complete check_d623301e6458_46 e :=
  met_iff check_d623301e6458_46 e
example : tests check_d623301e6458_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第二十三条（节选）　在公园内开展体育健身、文化娱乐等活动，应当在公园规定的时段和区域内进行，不得超过《声环境质量标准》规定的环境噪声排放标准。
同案履行及禁止核对
-/
def check_8541475737e4_23 : Rule :=
  ⟨"在公园内开展体育健身、文化娱乐等活动，应当", "在公园规定的时段和区域内进行", "不得", "超过《声环境质量标准》规定的环境噪声排放标准", .mustNot⟩
theorem rule_8541475737e4_23 (e : Evidence) :
    review check_8541475737e4_23 e = .met ↔ complete check_8541475737e4_23 e :=
  met_iff check_8541475737e4_23 e
example : tests check_8541475737e4_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第十一条（节选）　产生、收集、贮存、运输、利用、处置煤矸石的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧煤矸石。
同案履行及禁止核对
-/
def check_2a112754cd8e_11 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置煤矸石的单位和其他生产经营者，应当", "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施", "不得", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧煤矸石", .mustNot⟩
theorem rule_2a112754cd8e_11 (e : Evidence) :
    review check_2a112754cd8e_11 e = .met ↔ complete check_2a112754cd8e_11 e :=
  met_iff check_2a112754cd8e_11 e
example : tests check_2a112754cd8e_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
