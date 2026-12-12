import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十二条（节选）　县（市）人民政府所在地镇的控制性详细规划，由县（市）人民政府城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_28c886dec12c_12 : Rule :=
  ⟨"县（市）人民政府所在地镇的控制性详细规划，", false, .department, "县（市）人民政府城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_28c886dec12c_12 (e : Evidence) :
    review check_28c886dec12c_12 e = .matched ↔ confirmed check_28c886dec12c_12 e :=
  matched_iff check_28c886dec12c_12 e
example : tests check_28c886dec12c_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第五十一条（节选）　在村庄规划范围内未取得乡村建设规划许可证进行建设，或者未按照乡村建设规划许可证确定的内容进行建设的，由镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_28c886dec12c_51 : Rule :=
  ⟨"在村庄规划范围内未取得乡村建设规划许可证进行建设，或者未按照乡村建设规划许可证确定的内容进行建设的，", false, .government, "镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_28c886dec12c_51 (e : Evidence) :
    review check_28c886dec12c_51 e = .matched ↔ confirmed check_28c886dec12c_51 e :=
  matched_iff check_28c886dec12c_51 e
example : tests check_28c886dec12c_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
