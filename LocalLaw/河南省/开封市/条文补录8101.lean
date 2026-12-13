import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十四条（节选）　建设项目配建中小学校、幼儿园的，市、县资源规划主管部门应当在拟定该地块的出让方案前征求教育主管部门意见，
在字限定与同案行为核对
-/
def check_07ae270b0e0c_24 : Rule :=
  ⟨"建设项目配建中小学校、幼儿园的，市、县资源规划主管部门", false, .setting, "拟定该地块的出让方案前", "征求", "教育主管部门意见"⟩
theorem rule_07ae270b0e0c_24 (e : Evidence) :
    review check_07ae270b0e0c_24 e = .matched ↔ confirmed check_07ae270b0e0c_24 e :=
  matched_iff check_07ae270b0e0c_24 e
example : tests check_07ae270b0e0c_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第十二条（节选）　工程监理单位应当将扬尘污染防治纳入工程监理细则，
将字限定与同案行为核对
-/
def check_c89daa6b24a1_12 : Rule :=
  ⟨"工程监理单位", false, .object, "扬尘污染防治", "纳入", "工程监理细则"⟩
theorem rule_c89daa6b24a1_12 (e : Evidence) :
    review check_c89daa6b24a1_12 e = .matched ↔ confirmed check_c89daa6b24a1_12 e :=
  matched_iff check_c89daa6b24a1_12 e
example : tests check_c89daa6b24a1_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十一条（节选）　市、县（区）人民政府及文物收藏单位应当对馆藏珍贵文物和木版年画及雕版、汴绣等具有地域特色的文物进行重点保护。
对字限定与同案行为核对
-/
def check_fa2ed1f8c149_21 : Rule :=
  ⟨"市、县（区）人民政府及文物收藏单位", false, .regarding, "馆藏珍贵文物和木版年画及雕版、汴绣等具有地域特色的文物", "进行", "重点保护"⟩
theorem rule_fa2ed1f8c149_21 (e : Evidence) :
    review check_fa2ed1f8c149_21 e = .matched ↔ confirmed check_fa2ed1f8c149_21 e :=
  matched_iff check_fa2ed1f8c149_21 e
example : tests check_fa2ed1f8c149_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第九条（节选）　市人民政府应当与郑州市、许昌市、周口市人民政府加强区域协同，
与字限定与同案行为核对
-/
def check_f66a9407ccef_9 : Rule :=
  ⟨"市人民政府", false, .withParty, "郑州市、许昌市、周口市人民政府", "加强", "区域协同"⟩
theorem rule_f66a9407ccef_9 (e : Evidence) :
    review check_f66a9407ccef_9 e = .matched ↔ confirmed check_f66a9407ccef_9 e :=
  matched_iff check_f66a9407ccef_9 e
example : tests check_f66a9407ccef_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
