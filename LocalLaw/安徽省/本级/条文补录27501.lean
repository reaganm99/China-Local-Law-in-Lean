import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第六条（节选）　由县级以上人民政府组织自然资源等有关部门依法处理
原句承办机关与指定办理环节
-/
def check_a790cf29f769_6 : Rule :=
  ⟨"", false, .government, "县级以上人民政府", .operation, "组织自然资源等有关部门依法处理"⟩
theorem rule_a790cf29f769_6 (e : Evidence) :
    review check_a790cf29f769_6 e = .matched ↔ confirmed check_a790cf29f769_6 e :=
  matched_iff check_a790cf29f769_6 e
example : tests check_a790cf29f769_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第二十四条（节选）　由本级人民政府或者有关部门责令改正
原句承办机关与指定办理环节
-/
def check_5c36008aaeb7_24 : Rule :=
  ⟨"", false, .department, "本级人民政府或者有关部门", .order, "责令改正"⟩
theorem rule_5c36008aaeb7_24 (e : Evidence) :
    review check_5c36008aaeb7_24 e = .matched ↔ confirmed check_5c36008aaeb7_24 e :=
  matched_iff check_5c36008aaeb7_24 e
example : tests check_5c36008aaeb7_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第十七条（节选）　由县级以上人民政府划定
原句承办机关与指定办理环节
-/
def check_60c97001bf12_17 : Rule :=
  ⟨"", false, .government, "县级以上人民政府", .decision, "划定"⟩
theorem rule_60c97001bf12_17 (e : Evidence) :
    review check_60c97001bf12_17 e = .matched ↔ confirmed check_60c97001bf12_17 e :=
  matched_iff check_60c97001bf12_17 e
example : tests check_60c97001bf12_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
