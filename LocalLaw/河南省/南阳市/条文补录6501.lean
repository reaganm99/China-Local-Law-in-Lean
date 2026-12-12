import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第三十二条（节选）　单位和个人产生的生活垃圾、污水、粪便，应当向指定地点倾倒、排放，由辖区人民政府组织收集，
明示承办与办理环节
-/
def check_041fa2996583_32 : Rule :=
  ⟨"单位和个人产生的生活垃圾、污水、粪便，应当向指定地点倾倒、排放，", false, .government, "辖区人民政府", .operation, "组织收集"⟩
theorem rule_041fa2996583_32 (e : Evidence) :
    review check_041fa2996583_32 e = .matched ↔ confirmed check_041fa2996583_32 e :=
  matched_iff check_041fa2996583_32 e
example : tests check_041fa2996583_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
