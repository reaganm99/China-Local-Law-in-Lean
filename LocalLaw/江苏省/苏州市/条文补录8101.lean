import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第九条（节选）　镇人民政府、街道办事处应当将学生心理健康服务纳入城乡社区服务内容，
将字限定与同案行为核对
-/
def check_fc0418839e1d_9 : Rule :=
  ⟨"镇人民政府、街道办事处", false, .object, "学生心理健康服务", "纳入", "城乡社区服务内容"⟩
theorem rule_fc0418839e1d_9 (e : Evidence) :
    review check_fc0418839e1d_9 e = .matched ↔ confirmed check_fc0418839e1d_9 e :=
  matched_iff check_fc0418839e1d_9 e
example : tests check_fc0418839e1d_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十三条（节选）　组织低空飞行活动的单位或者个人应当对低空航空器及其操作设备进行定期维护和飞行前检查，
对字限定与同案行为核对
-/
def check_5960372a926a_33 : Rule :=
  ⟨"组织低空飞行活动的单位或者个人", false, .regarding, "低空航空器及其操作设备", "进行", "定期维护和飞行前检查"⟩
theorem rule_5960372a926a_33 (e : Evidence) :
    review check_5960372a926a_33 e = .matched ↔ confirmed check_5960372a926a_33 e :=
  matched_iff check_5960372a926a_33 e
example : tests check_5960372a926a_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_7b2fa61a8f39_71 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_7b2fa61a8f39_71 (e : Evidence) :
    review check_7b2fa61a8f39_71 e = .matched ↔ confirmed check_7b2fa61a8f39_71 e :=
  matched_iff check_7b2fa61a8f39_71 e
example : tests check_7b2fa61a8f39_71 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第十三条（节选）　市和有关县级市、区人民政府应当在年度财政预算中安排昆曲保护专项经费，
在字限定与同案行为核对
-/
def check_32129975602c_13 : Rule :=
  ⟨"市和有关县级市、区人民政府", false, .setting, "年度财政预算中", "安排", "昆曲保护专项经费"⟩
theorem rule_32129975602c_13 (e : Evidence) :
    review check_32129975602c_13 e = .matched ↔ confirmed check_32129975602c_13 e :=
  matched_iff check_32129975602c_13 e
example : tests check_32129975602c_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
