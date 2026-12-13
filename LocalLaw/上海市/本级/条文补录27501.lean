import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十七条（节选）　由相关部门依法实施信用惩戒
原句承办机关与指定办理环节
-/
def check_081afdb5775d_57 : Rule :=
  ⟨"", false, .department, "相关部门", .operation, "依法实施信用惩戒"⟩
theorem rule_081afdb5775d_57 (e : Evidence) :
    review check_081afdb5775d_57 e = .matched ↔ confirmed check_081afdb5775d_57 e :=
  matched_iff check_081afdb5775d_57 e
example : tests check_081afdb5775d_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十二条（节选）　由组建单位负责提供
原句承办机关与指定办理环节
-/
def check_aca421d320bd_22 : Rule :=
  ⟨"", false, .unit, "组建单位", .operation, "负责提供"⟩
theorem rule_aca421d320bd_22 (e : Evidence) :
    review check_aca421d320bd_22 e = .matched ↔ confirmed check_aca421d320bd_22 e :=
  matched_iff check_aca421d320bd_22 e
example : tests check_aca421d320bd_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十八条（节选）　由消防救援机构责令停止违法行为
原句承办机关与指定办理环节
-/
def check_7fa2c991aff9_68 : Rule :=
  ⟨"", false, .agency, "消防救援机构", .order, "责令停止违法行为"⟩
theorem rule_7fa2c991aff9_68 (e : Evidence) :
    review check_7fa2c991aff9_68 e = .matched ↔ confirmed check_7fa2c991aff9_68 e :=
  matched_iff check_7fa2c991aff9_68 e
example : tests check_7fa2c991aff9_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
