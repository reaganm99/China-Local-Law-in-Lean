import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第八条（节选）　需要编制村庄规划的，由镇（乡）人民政府组织编制，
明示承办与办理环节
-/
def check_bfe44ea86808_8 : Rule :=
  ⟨"需要编制村庄规划的，", false, .government, "镇（乡）人民政府", .operation, "组织编制"⟩
theorem rule_bfe44ea86808_8 (e : Evidence) :
    review check_bfe44ea86808_8 e = .matched ↔ confirmed check_bfe44ea86808_8 e :=
  matched_iff check_bfe44ea86808_8 e
example : tests check_bfe44ea86808_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十七条（节选）　按照相关法律法规对违法建筑处以没收决定的，作出没收决定的部门应当将没收的违法建筑移交所在地县级以上人民政府，由县级以上人民政府处理。
明示承办与办理环节
-/
def check_bfe44ea86808_57 : Rule :=
  ⟨"按照相关法律法规对违法建筑处以没收决定的，作出没收决定的部门应当将没收的违法建筑移交所在地县级以上人民政府，", false, .government, "县级以上人民政府", .response, "处理"⟩
theorem rule_bfe44ea86808_57 (e : Evidence) :
    review check_bfe44ea86808_57 e = .matched ↔ confirmed check_bfe44ea86808_57 e :=
  matched_iff check_bfe44ea86808_57 e
example : tests check_bfe44ea86808_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
