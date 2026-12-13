import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第二十九条（节选）　有关专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_0250b44c6cf1_29 : Rule :=
  ⟨"有关专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_0250b44c6cf1_29 (e : Evidence) :
    review check_0250b44c6cf1_29 e = .matched ↔ confirmed check_0250b44c6cf1_29 e :=
  matched_iff check_0250b44c6cf1_29 e
example : tests check_0250b44c6cf1_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十四条（节选）　常务委员会法制工作机构可以对有关地方性法规的询问予以答复，
对字限定与同案行为核对
-/
def check_0250b44c6cf1_64 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规的询问", "予以", "答复"⟩
theorem rule_0250b44c6cf1_64 (e : Evidence) :
    review check_0250b44c6cf1_64 e = .matched ↔ confirmed check_0250b44c6cf1_64 e :=
  matched_iff check_0250b44c6cf1_64 e
example : tests check_0250b44c6cf1_64 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十三条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向建设项目所在地的市、旗县人民政府城乡规划行政主管部门提出建设用地规划许可申请，
向字限定与同案行为核对
-/
def check_4e29d5ce8ad7_23 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位", false, .toward, "建设项目所在地的市、旗县人民政府城乡规划行政主管部门", "提出", "建设用地规划许可申请"⟩
theorem rule_4e29d5ce8ad7_23 (e : Evidence) :
    review check_4e29d5ce8ad7_23 e = .matched ↔ confirmed check_4e29d5ce8ad7_23 e :=
  matched_iff check_4e29d5ce8ad7_23 e
example : tests check_4e29d5ce8ad7_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第十三条（节选）　矿山企业应当对废土石渣堆、尾矿采取苦盖防尘网，
对字限定与同案行为核对
-/
def check_0caaa235db99_13 : Rule :=
  ⟨"矿山企业", false, .regarding, "废土石渣堆、尾矿", "采取", "苦盖防尘网"⟩
theorem rule_0caaa235db99_13 (e : Evidence) :
    review check_0caaa235db99_13 e = .matched ↔ confirmed check_0caaa235db99_13 e :=
  matched_iff check_0caaa235db99_13 e
example : tests check_0caaa235db99_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
