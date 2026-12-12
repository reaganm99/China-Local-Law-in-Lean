import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第五十八条（节选）　违反第二十条规定，工程建设项目的附属绿化工程设计方案未按照基本建设程序审批或者未按照批准的设计方案施工的，由城市管理部门责令停止施工、限期改正或者采取异地绿化等补救措施。
明示承办与办理环节
-/
def check_28ac0bec9152_58 : Rule :=
  ⟨"违反第二十条规定，工程建设项目的附属绿化工程设计方案未按照基本建设程序审批或者未按照批准的设计方案施工的，", false, .department, "城市管理部门", .order, "责令停止施工、限期改正或者采取异地绿化等补救措施"⟩
theorem rule_28ac0bec9152_58 (e : Evidence) :
    review check_28ac0bec9152_58 e = .matched ↔ confirmed check_28ac0bec9152_58 e :=
  matched_iff check_28ac0bec9152_58 e
example : tests check_28ac0bec9152_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
