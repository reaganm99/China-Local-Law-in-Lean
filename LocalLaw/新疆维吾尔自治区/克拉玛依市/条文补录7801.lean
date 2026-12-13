import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十八条（节选）　罢免本市选出的自治区人民代表大会代表的决议，须报自治区人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_7867c84ff0fc_48 : Rule :=
  ⟨"罢免本市选出的自治区人民代表大会代表的决议，须报", "自治区人民代表大会常务委员会", .standing⟩
theorem rule_7867c84ff0fc_48 (e : Evidence) :
    review check_7867c84ff0fc_48 e = .matched ↔ confirmed check_7867c84ff0fc_48 e :=
  matched_iff check_7867c84ff0fc_48 e
example : tests check_7867c84ff0fc_48 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
