import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三十三条（节选）　违反本条例规定，在申报非物质文化遗产代表性项目或者代表性传承人过程中弄虚作假的，由县（市）级以上文化和旅游主管部门取消其参评资格；
明示承办与办理环节
-/
def check_dd80a416f643_33 : Rule :=
  ⟨"违反本条例规定，在申报非物质文化遗产代表性项目或者代表性传承人过程中弄虚作假的，", false, .department, "县（市）级以上文化和旅游主管部门", .response, "取消其参评资格"⟩
theorem rule_dd80a416f643_33 (e : Evidence) :
    review check_dd80a416f643_33 e = .matched ↔ confirmed check_dd80a416f643_33 e :=
  matched_iff check_dd80a416f643_33 e
example : tests check_dd80a416f643_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
