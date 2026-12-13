import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第二十八条（节选）　生产经营单位依法将生产经营项目、场所和设备发包或者出租给其他单位或者个人的，应当对承包、承租单位有关安全生产条件和资质进行核验，
对字限定与同案行为核对
-/
def check_16c5d607e5bb_28 : Rule :=
  ⟨"生产经营单位依法将生产经营项目、场所和设备发包或者出租给其他单位或者个人的，", false, .regarding, "承包、承租单位有关安全生产条件和资质", "进行", "核验"⟩
theorem rule_16c5d607e5bb_28 (e : Evidence) :
    review check_16c5d607e5bb_28 e = .matched ↔ confirmed check_16c5d607e5bb_28 e :=
  matched_iff check_16c5d607e5bb_28 e
example : tests check_16c5d607e5bb_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第七十一条（节选）　县级以上人民政府及其有关部门应当为科学技术人员发挥作用创造环境和条件，
为字限定与同案行为核对
-/
def check_cbd3cffa2f55_71 : Rule :=
  ⟨"县级以上人民政府及其有关部门", false, .forParty, "科学技术人员发挥作用", "创造", "环境和条件"⟩
theorem rule_cbd3cffa2f55_71 (e : Evidence) :
    review check_cbd3cffa2f55_71 e = .matched ↔ confirmed check_cbd3cffa2f55_71 e :=
  matched_iff check_cbd3cffa2f55_71 e
example : tests check_cbd3cffa2f55_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
