import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十八条（节选）　有关的专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_d40e41838301_28 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_d40e41838301_28 (e : Evidence) :
    review check_d40e41838301_28 e = .matched ↔ confirmed check_d40e41838301_28 e :=
  matched_iff check_d40e41838301_28 e
example : tests check_d40e41838301_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十五条（节选）　常务委员会法制工作机构可以对有关地方性法规的询问予以答复，
对字限定与同案行为核对
-/
def check_d40e41838301_65 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规的询问", "予以", "答复"⟩
theorem rule_d40e41838301_65 (e : Evidence) :
    review check_d40e41838301_65 e = .matched ↔ confirmed check_d40e41838301_65 e :=
  matched_iff check_d40e41838301_65 e
example : tests check_d40e41838301_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第九条（节选）　市、旗县区人民政府文物主管部门或者其所属的文物管理机构可以与阴山岩画所在地的嘎查村签订阴山岩画协助保护协议，
与字限定与同案行为核对
-/
def check_fdd9be111385_9 : Rule :=
  ⟨"市、旗县区人民政府文物主管部门或者其所属的文物管理机构", true, .withParty, "阴山岩画所在地的嘎查村", "签订", "阴山岩画协助保护协议"⟩
theorem rule_fdd9be111385_9 (e : Evidence) :
    review check_fdd9be111385_9 e = .matched ↔ confirmed check_fdd9be111385_9 e :=
  matched_iff check_fdd9be111385_9 e
example : tests check_fdd9be111385_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
