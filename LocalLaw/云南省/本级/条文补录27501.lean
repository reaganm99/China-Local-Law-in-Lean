import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第四十九条（节选）　由市场监管、卫生健康等部门责令改正
原句承办机关与指定办理环节
-/
def check_e0158d0e7f7b_49 : Rule :=
  ⟨"", false, .department, "市场监管、卫生健康等部门", .order, "责令改正"⟩
theorem rule_e0158d0e7f7b_49 (e : Evidence) :
    review check_e0158d0e7f7b_49 e = .matched ↔ confirmed check_e0158d0e7f7b_49 e :=
  matched_iff check_e0158d0e7f7b_49 e
example : tests check_e0158d0e7f7b_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十四条（节选）　由省科学技术行政主管部门责令限期改正
原句承办机关与指定办理环节
-/
def check_401aef5601ea_34 : Rule :=
  ⟨"", false, .department, "省科学技术行政主管部门", .order, "责令限期改正"⟩
theorem rule_401aef5601ea_34 (e : Evidence) :
    review check_401aef5601ea_34 e = .matched ↔ confirmed check_401aef5601ea_34 e :=
  matched_iff check_401aef5601ea_34 e
example : tests check_401aef5601ea_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第七条（节选）　由省卫生健康行政主管部门另行制定
原句承办机关与指定办理环节
-/
def check_edad8907ec2f_7 : Rule :=
  ⟨"", false, .department, "省卫生健康行政主管部门", .drafting, "另行制定"⟩
theorem rule_edad8907ec2f_7 (e : Evidence) :
    review check_edad8907ec2f_7 e = .matched ↔ confirmed check_edad8907ec2f_7 e :=
  matched_iff check_edad8907ec2f_7 e
example : tests check_edad8907ec2f_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
