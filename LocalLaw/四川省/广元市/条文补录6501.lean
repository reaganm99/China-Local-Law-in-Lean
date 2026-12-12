import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第三十二条（节选）　行政管理部门及其工作人员，未按照本条例规定履行职责或者履行职责不到位的，由有权机关责令改正，
明示承办与办理环节
-/
def check_f0810309e45a_32 : Rule :=
  ⟨"行政管理部门及其工作人员，未按照本条例规定履行职责或者履行职责不到位的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_f0810309e45a_32 (e : Evidence) :
    review check_f0810309e45a_32 e = .matched ↔ confirmed check_f0810309e45a_32 e :=
  matched_iff check_f0810309e45a_32 e
example : tests check_f0810309e45a_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第三十九条（节选）　违反本条例第三十二条第四项规定，乱扔泡沫、塑料餐饮具、塑料袋等生活垃圾，由湖区（风景名胜区）管理机构责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_4ee2f5f66ba0_39 : Rule :=
  ⟨"违反本条例第三十二条第四项规定，乱扔泡沫、塑料餐饮具、塑料袋等生活垃圾，", false, .agency, "湖区（风景名胜区）管理机构", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_4ee2f5f66ba0_39 (e : Evidence) :
    review check_4ee2f5f66ba0_39 e = .matched ↔ confirmed check_4ee2f5f66ba0_39 e :=
  matched_iff check_4ee2f5f66ba0_39 e
example : tests check_4ee2f5f66ba0_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
