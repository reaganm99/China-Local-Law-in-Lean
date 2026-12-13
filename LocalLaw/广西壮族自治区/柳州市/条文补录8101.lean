import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十一条（节选）　对涉及柳州螺蛳粉食品安全的重大公益诉讼案件，必要时，人民检察院可以向同级人民代表大会常务委员会报告。
向字限定与同案行为核对
-/
def check_5515cb2c5de3_11 : Rule :=
  ⟨"对涉及柳州螺蛳粉食品安全的重大公益诉讼案件，必要时，人民检察院", true, .toward, "同级人民代表大会常务委员会", "报告", ""⟩
theorem rule_5515cb2c5de3_11 (e : Evidence) :
    review check_5515cb2c5de3_11 e = .matched ↔ confirmed check_5515cb2c5de3_11 e :=
  matched_iff check_5515cb2c5de3_11 e
example : tests check_5515cb2c5de3_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第十条（节选）　对涉及柳江流域生态环境保护的重大公益诉讼案件，必要时，人民检察院可以向同级人民代表大会常务委员会报告。
向字限定与同案行为核对
-/
def check_ced97e37df00_10 : Rule :=
  ⟨"对涉及柳江流域生态环境保护的重大公益诉讼案件，必要时，人民检察院", true, .toward, "同级人民代表大会常务委员会", "报告", ""⟩
theorem rule_ced97e37df00_10 (e : Evidence) :
    review check_ced97e37df00_10 e = .matched ↔ confirmed check_ced97e37df00_10 e :=
  matched_iff check_ced97e37df00_10 e
example : tests check_ced97e37df00_10 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第七十四条（节选）　常务委员会法制工作机构可以对有关具体问题的地方性法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_625dff11d637_74 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关具体问题的地方性法规询问", "进行", "研究予以答复"⟩
theorem rule_625dff11d637_74 (e : Evidence) :
    review check_625dff11d637_74 e = .matched ↔ confirmed check_625dff11d637_74 e :=
  matched_iff check_625dff11d637_74 e
example : tests check_625dff11d637_74 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第十条（节选）　取得餐厨垃圾收集、运输服务许可证的企业应当与餐厨垃圾产生者签订餐厨垃圾收集、运输服务协议，
与字限定与同案行为核对
-/
def check_fc52fb5af7e9_10 : Rule :=
  ⟨"取得餐厨垃圾收集、运输服务许可证的企业", false, .withParty, "餐厨垃圾产生者", "签订", "餐厨垃圾收集、运输服务协议"⟩
theorem rule_fc52fb5af7e9_10 (e : Evidence) :
    review check_fc52fb5af7e9_10 e = .matched ↔ confirmed check_fc52fb5af7e9_10 e :=
  matched_iff check_fc52fb5af7e9_10 e
example : tests check_fc52fb5af7e9_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
