import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第十六条（节选）　未采取有效措施，危害配套工程安全和供水安全的，由县级人民政府水行政主管部门责令采取补救措施；
明示承办与办理环节
-/
def check_2d3df403292f_16 : Rule :=
  ⟨"未采取有效措施，危害配套工程安全和供水安全的，", false, .department, "县级人民政府水行政主管部门", .order, "责令采取补救措施"⟩
theorem rule_2d3df403292f_16 (e : Evidence) :
    review check_2d3df403292f_16 e = .matched ↔ confirmed check_2d3df403292f_16 e :=
  matched_iff check_2d3df403292f_16 e
example : tests check_2d3df403292f_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
