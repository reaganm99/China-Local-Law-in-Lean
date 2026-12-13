import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第十五条（节选）　常务委员会决定接受辞职后，报市人民代表大会备案。
备案报送路径与载明机关
-/
def check_1e6d29cf4ee6_15 : Rule :=
  ⟨"常务委员会决定接受辞职后，报", "市人民代表大会", .assembly⟩
theorem rule_1e6d29cf4ee6_15 (e : Evidence) :
    review check_1e6d29cf4ee6_15 e = .matched ↔ confirmed check_1e6d29cf4ee6_15 e :=
  matched_iff check_1e6d29cf4ee6_15 e
example : tests check_1e6d29cf4ee6_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十条（节选）　罢免市出席自治区人民代表大会代表的决议，须报自治区人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_c55ad1cb84af_50 : Rule :=
  ⟨"罢免市出席自治区人民代表大会代表的决议，须报", "自治区人民代表大会常务委员会", .standing⟩
theorem rule_c55ad1cb84af_50 (e : Evidence) :
    review check_c55ad1cb84af_50 e = .matched ↔ confirmed check_c55ad1cb84af_50 e :=
  matched_iff check_c55ad1cb84af_50 e
example : tests check_c55ad1cb84af_50 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
