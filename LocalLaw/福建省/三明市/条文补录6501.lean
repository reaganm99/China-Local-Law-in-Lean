import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十二条（节选）　因自然因素造成山体破损或者无法确定修复治理责任主体的，由三元区人民政府组织修复治理。
明示承办与办理环节
-/
def check_ff7e433215ed_22 : Rule :=
  ⟨"因自然因素造成山体破损或者无法确定修复治理责任主体的，", false, .government, "三元区人民政府", .operation, "组织修复治理"⟩
theorem rule_ff7e433215ed_22 (e : Evidence) :
    review check_ff7e433215ed_22 e = .matched ↔ confirmed check_ff7e433215ed_22 e :=
  matched_iff check_ff7e433215ed_22 e
example : tests check_ff7e433215ed_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十一条（节选）　立法规划、年度立法计划，由常务委员会主任会议通过，
明示承办与办理环节
-/
def check_098a6b3f1848_11 : Rule :=
  ⟨"立法规划、年度立法计划，", false, .meeting, "常务委员会主任会议", .approval, "通过"⟩
theorem rule_098a6b3f1848_11 (e : Evidence) :
    review check_098a6b3f1848_11 e = .matched ↔ confirmed check_098a6b3f1848_11 e :=
  matched_iff check_098a6b3f1848_11 e
example : tests check_098a6b3f1848_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
