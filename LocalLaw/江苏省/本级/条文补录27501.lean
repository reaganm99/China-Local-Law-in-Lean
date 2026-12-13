import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十五条（节选）　由有关专门委员会或者工作委员会审议、审查
原句承办机关与指定办理环节
-/
def check_4ed353778875_45 : Rule :=
  ⟨"", false, .committee, "有关专门委员会或者工作委员会", .approval, "审议、审查"⟩
theorem rule_4ed353778875_45 (e : Evidence) :
    review check_4ed353778875_45 e = .matched ↔ confirmed check_4ed353778875_45 e :=
  matched_iff check_4ed353778875_45 e
example : tests check_4ed353778875_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十一条（节选）　由驻地各该级人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_85a0262c198f_21 : Rule :=
  ⟨"", false, .standing, "驻地各该级人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_85a0262c198f_21 (e : Evidence) :
    review check_85a0262c198f_21 e = .matched ↔ confirmed check_85a0262c198f_21 e :=
  matched_iff check_85a0262c198f_21 e
example : tests check_85a0262c198f_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十一条（节选）　由设区的市、县（市）人民政府、农村集体经济组织和建设单位承担耕地补偿责任
原句承办机关与指定办理环节
-/
def check_9ab3ca9b6267_21 : Rule :=
  ⟨"", false, .unit, "设区的市、县（市）人民政府、农村集体经济组织和建设单位", .operation, "承担耕地补偿责任"⟩
theorem rule_9ab3ca9b6267_21 (e : Evidence) :
    review check_9ab3ca9b6267_21 e = .matched ↔ confirmed check_9ab3ca9b6267_21 e :=
  matched_iff check_9ab3ca9b6267_21 e
example : tests check_9ab3ca9b6267_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十一条（节选）　由所在地生态环境主管部门督促
原句承办机关与指定办理环节
-/
def check_b2882868ba6d_21 : Rule :=
  ⟨"", false, .department, "所在地生态环境主管部门", .supervision, "督促"⟩
theorem rule_b2882868ba6d_21 (e : Evidence) :
    review check_b2882868ba6d_21 e = .matched ↔ confirmed check_b2882868ba6d_21 e :=
  matched_iff check_b2882868ba6d_21 e
example : tests check_b2882868ba6d_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四十四条（节选）　由水行政主管部门决定
原句承办机关与指定办理环节
-/
def check_3744af96fb70_44 : Rule :=
  ⟨"", false, .department, "水行政主管部门", .decision, "决定"⟩
theorem rule_3744af96fb70_44 (e : Evidence) :
    review check_3744af96fb70_44 e = .matched ↔ confirmed check_3744af96fb70_44 e :=
  matched_iff check_3744af96fb70_44 e
example : tests check_3744af96fb70_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
