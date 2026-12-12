import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第四十三条（节选）　违反第二十一条规定，工程建设项目的附属绿化工程设计方案未按照基本建设程序审批或者未按照批准的设计方案施工的，由城市管理部门责令停止施工、限期改正或者采取异地绿化等补救措施。
明示承办与办理环节
-/
def check_b51ae05c5074_43 : Rule :=
  ⟨"违反第二十一条规定，工程建设项目的附属绿化工程设计方案未按照基本建设程序审批或者未按照批准的设计方案施工的，", false, .department, "城市管理部门", .order, "责令停止施工、限期改正或者采取异地绿化等补救措施"⟩
theorem rule_b51ae05c5074_43 (e : Evidence) :
    review check_b51ae05c5074_43 e = .matched ↔ confirmed check_b51ae05c5074_43 e :=
  matched_iff check_b51ae05c5074_43 e
example : tests check_b51ae05c5074_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第十一条（节选）　管理规约和业主大会议事规则的示范文本由市物业行政主管部门制定公布。
明示承办与办理环节
-/
def check_a18a1f7e6601_11 : Rule :=
  ⟨"管理规约和业主大会议事规则的示范文本", false, .department, "市物业行政主管部门", .drafting, "制定公布"⟩
theorem rule_a18a1f7e6601_11 (e : Evidence) :
    review check_a18a1f7e6601_11 e = .matched ↔ confirmed check_a18a1f7e6601_11 e :=
  matched_iff check_a18a1f7e6601_11 e
example : tests check_a18a1f7e6601_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
