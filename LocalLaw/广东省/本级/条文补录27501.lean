import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十八条（节选）　由省、设区的市人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_de57a38d7235_18 : Rule :=
  ⟨"", false, .standing, "省、设区的市人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_de57a38d7235_18 (e : Evidence) :
    review check_de57a38d7235_18 e = .matched ↔ confirmed check_de57a38d7235_18 e :=
  matched_iff check_de57a38d7235_18 e
example : tests check_de57a38d7235_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十一条（节选）　由用人单位支付一次性伤残就业补助金
原句承办机关与指定办理环节
-/
def check_bc79c915c2e6_31 : Rule :=
  ⟨"", false, .unit, "用人单位", .response, "支付一次性伤残就业补助金"⟩
theorem rule_bc79c915c2e6_31 (e : Evidence) :
    review check_bc79c915c2e6_31 e = .matched ↔ confirmed check_bc79c915c2e6_31 e :=
  matched_iff check_bc79c915c2e6_31 e
example : tests check_bc79c915c2e6_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
