import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十二条（节选）　市、县（市、区）人民政府有关部门和社会服务机构应当为老年人、残疾人提供阅读关爱服务。
为字限定与同案行为核对
-/
def check_0c6c2b6f14c4_32 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门和社会服务机构", false, .forParty, "老年人、残疾人", "提供", "阅读关爱服务"⟩
theorem rule_0c6c2b6f14c4_32 (e : Evidence) :
    review check_0c6c2b6f14c4_32 e = .matched ↔ confirmed check_0c6c2b6f14c4_32 e :=
  matched_iff check_0c6c2b6f14c4_32 e
example : tests check_0c6c2b6f14c4_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十三条（节选）　监狱、看守所、戒毒场所和社区矫正机构应当为服刑人员、羁押人员、戒毒人员和社区矫正对象有针对性地提供阅读资源，
为字限定与同案行为核对
-/
def check_0c6c2b6f14c4_33 : Rule :=
  ⟨"监狱、看守所、戒毒场所和社区矫正机构", false, .forParty, "服刑人员、羁押人员、戒毒人员和社区矫正对象有针对性地", "提供", "阅读资源"⟩
theorem rule_0c6c2b6f14c4_33 (e : Evidence) :
    review check_0c6c2b6f14c4_33 e = .matched ↔ confirmed check_0c6c2b6f14c4_33 e :=
  matched_iff check_0c6c2b6f14c4_33 e
example : tests check_0c6c2b6f14c4_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十七条（节选）　市人民代表大会常务委员会工作机构可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_77fa3048e858_67 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_77fa3048e858_67 (e : Evidence) :
    review check_77fa3048e858_67 e = .matched ↔ confirmed check_77fa3048e858_67 e :=
  matched_iff check_77fa3048e858_67 e
example : tests check_77fa3048e858_67 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第二十六条（节选）　供水单位应当对结算水表进行定期检定，
对字限定与同案行为核对
-/
def check_331ac3496683_26 : Rule :=
  ⟨"供水单位", false, .regarding, "结算水表", "进行", "定期检定"⟩
theorem rule_331ac3496683_26 (e : Evidence) :
    review check_331ac3496683_26 e = .matched ↔ confirmed check_331ac3496683_26 e :=
  matched_iff check_331ac3496683_26 e
example : tests check_331ac3496683_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
