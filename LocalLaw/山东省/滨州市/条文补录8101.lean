import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十五条（节选）　市、县（市、区）人民政府有关部门应当与供水、供电、供气、供热等公用企事业单位进行业务信息共享，
与字限定与同案行为核对
-/
def check_fa8180bf238a_35 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门", false, .withParty, "供水、供电、供气、供热等公用企事业单位", "进行", "业务信息共享"⟩
theorem rule_fa8180bf238a_35 (e : Evidence) :
    review check_fa8180bf238a_35 e = .matched ↔ confirmed check_fa8180bf238a_35 e :=
  matched_iff check_fa8180bf238a_35 e
example : tests check_fa8180bf238a_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十八条（节选）　市、有关县（市、区）人民政府应当将吕剧惠民演出纳入基本公共服务标准，
将字限定与同案行为核对
-/
def check_a942eebba908_18 : Rule :=
  ⟨"市、有关县（市、区）人民政府", false, .object, "吕剧惠民演出", "纳入", "基本公共服务标准"⟩
theorem rule_a942eebba908_18 (e : Evidence) :
    review check_a942eebba908_18 e = .matched ↔ confirmed check_a942eebba908_18 e :=
  matched_iff check_a942eebba908_18 e
example : tests check_a942eebba908_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三十二条（节选）　住房和城乡建设、环境保护、规划、城管执法等部门应当将文明行为促进工作纳入各自管理职责，
将字限定与同案行为核对
-/
def check_381d90849260_32 : Rule :=
  ⟨"住房和城乡建设、环境保护、规划、城管执法等部门", false, .object, "文明行为促进工作", "纳入", "各自管理职责"⟩
theorem rule_381d90849260_32 (e : Evidence) :
    review check_381d90849260_32 e = .matched ↔ confirmed check_381d90849260_32 e :=
  matched_iff check_381d90849260_32 e
example : tests check_381d90849260_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十五条（节选）　市、县（市、区）负责网格化服务管理工作的部门应当将社会心理服务作为社会治理网格化服务管理的内容，
将字限定与同案行为核对
-/
def check_c22166a9042d_15 : Rule :=
  ⟨"市、县（市、区）负责网格化服务管理工作的部门", false, .object, "社会心理服务", "作为", "社会治理网格化服务管理的内容"⟩
theorem rule_c22166a9042d_15 (e : Evidence) :
    review check_c22166a9042d_15 e = .matched ↔ confirmed check_c22166a9042d_15 e :=
  matched_iff check_c22166a9042d_15 e
example : tests check_c22166a9042d_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
