import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第三十七条（节选）　有关部门和单位及其工作人员不按照本条例规定履行职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_801df106f9dd_37 : Rule :=
  ⟨"有关部门和单位及其工作人员不按照本条例规定履行职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_801df106f9dd_37 (e : Evidence) :
    review check_801df106f9dd_37 e = .matched ↔ confirmed check_801df106f9dd_37 e :=
  matched_iff check_801df106f9dd_37 e
example : tests check_801df106f9dd_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十九条（节选）　违反本条例第十二条第四项规定，在每年立冬至次年立春以外时间投料腌制火腿，未采用现代工艺全程控温控湿技术的，由市场监督管理部门责令停止生产，
明示承办与办理环节
-/
def check_35b2ebe6b803_29 : Rule :=
  ⟨"违反本条例第十二条第四项规定，在每年立冬至次年立春以外时间投料腌制火腿，未采用现代工艺全程控温控湿技术的，", false, .department, "市场监督管理部门", .order, "责令停止生产"⟩
theorem rule_35b2ebe6b803_29 (e : Evidence) :
    review check_35b2ebe6b803_29 e = .matched ↔ confirmed check_35b2ebe6b803_29 e :=
  matched_iff check_35b2ebe6b803_29 e
example : tests check_35b2ebe6b803_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
