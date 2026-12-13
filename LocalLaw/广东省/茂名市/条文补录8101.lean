import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_ef6133525b40_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_ef6133525b40_9 (e : Evidence) :
    review check_ef6133525b40_9 e = .matched ↔ confirmed check_ef6133525b40_9 e :=
  matched_iff check_ef6133525b40_9 e
example : tests check_ef6133525b40_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十一条（节选）　常务委员会法制工作机构可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_ef6133525b40_71 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_ef6133525b40_71 (e : Evidence) :
    review check_ef6133525b40_71 e = .matched ↔ confirmed check_ef6133525b40_71 e :=
  matched_iff check_ef6133525b40_71 e
example : tests check_ef6133525b40_71 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十八条（节选）　在村庄规划确定的建设用地范围内使用集体所有土地进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人应当向镇人民政府提出申请，
向字限定与同案行为核对
-/
def check_666a5303770d_28 : Rule :=
  ⟨"在村庄规划确定的建设用地范围内使用集体所有土地进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人", false, .toward, "镇人民政府", "提出", "申请"⟩
theorem rule_666a5303770d_28 (e : Evidence) :
    review check_666a5303770d_28 e = .matched ↔ confirmed check_666a5303770d_28 e :=
  matched_iff check_666a5303770d_28 e
example : tests check_666a5303770d_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十七条（节选）　区（县级市）人民政府根据法律法规，结合本地村庄规划和实际情况，可以对村民住宅建筑面积、层数、层高和建筑退线等作出限定，
对字限定与同案行为核对
-/
def check_666a5303770d_47 : Rule :=
  ⟨"区（县级市）人民政府根据法律法规，结合本地村庄规划和实际情况，", true, .regarding, "村民住宅建筑面积、层数、层高和建筑退线等", "作出", "限定"⟩
theorem rule_666a5303770d_47 (e : Evidence) :
    review check_666a5303770d_47 e = .matched ↔ confirmed check_666a5303770d_47 e :=
  matched_iff check_666a5303770d_47 e
example : tests check_666a5303770d_47 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
