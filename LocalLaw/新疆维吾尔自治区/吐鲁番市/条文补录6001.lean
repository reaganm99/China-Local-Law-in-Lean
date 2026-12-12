import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四条（节选）　地方立法应当遵守法制统一原则，不得同宪法、法律、行政法规和自治区的地方性法规相抵触。
同案履行及禁止核对
-/
def check_6a70113aa015_4 : Rule :=
  ⟨"地方立法应当", "遵守法制统一原则", "不得", "同宪法、法律、行政法规和自治区的地方性法规相抵触", .mustNot⟩
theorem rule_6a70113aa015_4 (e : Evidence) :
    review check_6a70113aa015_4 e = .met ↔ complete check_6a70113aa015_4 e :=
  met_iff check_6a70113aa015_4 e
example : tests check_6a70113aa015_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十七条（节选）　向市人民代表大会或者常务委员会提出地方性法规案，应当包括提出法规草案文本及其说明，并提供必要的参阅资料。
同案两步履行核对
-/
def check_6a70113aa015_57 : Rule :=
  ⟨"向市人民代表大会或者常务委员会提出地方性法规案，应当", "包括提出法规草案文本及其说明", "并", "提供必要的参阅资料", .must⟩
theorem rule_6a70113aa015_57 (e : Evidence) :
    review check_6a70113aa015_57 e = .met ↔ complete check_6a70113aa015_57 e :=
  met_iff check_6a70113aa015_57 e
example : tests check_6a70113aa015_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十五条（节选）　机电井取用水户应当按照批准的取水用途取水，不得擅自改变取水用途或者对外转供、销售。
同案履行及禁止核对
-/
def check_ae5f29ab3957_15 : Rule :=
  ⟨"机电井取用水户应当", "按照批准的取水用途取水", "不得", "擅自改变取水用途或者对外转供、销售", .mustNot⟩
theorem rule_ae5f29ab3957_15 (e : Evidence) :
    review check_ae5f29ab3957_15 e = .met ↔ complete check_ae5f29ab3957_15 e :=
  met_iff check_ae5f29ab3957_15 e
example : tests check_ae5f29ab3957_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
