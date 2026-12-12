import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第五十五条（节选）　对于修改或者废止地方性法规的议案或者意见、建议，由有关委员会组织研究论证，
明示承办与办理环节
-/
def check_fa6f03e0910b_55 : Rule :=
  ⟨"对于修改或者废止地方性法规的议案或者意见、建议，", false, .committee, "有关委员会", .operation, "组织研究论证"⟩
theorem rule_fa6f03e0910b_55 (e : Evidence) :
    review check_fa6f03e0910b_55 e = .matched ↔ confirmed check_fa6f03e0910b_55 e :=
  matched_iff check_fa6f03e0910b_55 e
example : tests check_fa6f03e0910b_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第二条（节选）　南汀河干流保护管理范围为南汀河干流水域及两岸外延2000米的区域，区域范围超过一级山脊线的，按照一级山脊线划定，具体保护管理范围由市人民政府划定并向社会公布；
明示承办与办理环节
-/
def check_48c4a5102875_2 : Rule :=
  ⟨"南汀河干流保护管理范围为南汀河干流水域及两岸外延2000米的区域，区域范围超过一级山脊线的，按照一级山脊线划定，具体保护管理范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_48c4a5102875_2 (e : Evidence) :
    review check_48c4a5102875_2 e = .matched ↔ confirmed check_48c4a5102875_2 e :=
  matched_iff check_48c4a5102875_2 e
example : tests check_48c4a5102875_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第二十九条（节选）　违反本条例第二十条规定，擅自占用或者临时占用城市绿地超过批准期限的，由城市管理综合行政执法机构责令限期归还、恢复原状，
明示承办与办理环节
-/
def check_977cd93c1be2_29 : Rule :=
  ⟨"违反本条例第二十条规定，擅自占用或者临时占用城市绿地超过批准期限的，", false, .agency, "城市管理综合行政执法机构", .order, "责令限期归还、恢复原状"⟩
theorem rule_977cd93c1be2_29 (e : Evidence) :
    review check_977cd93c1be2_29 e = .matched ↔ confirmed check_977cd93c1be2_29 e :=
  matched_iff check_977cd93c1be2_29 e
example : tests check_977cd93c1be2_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
