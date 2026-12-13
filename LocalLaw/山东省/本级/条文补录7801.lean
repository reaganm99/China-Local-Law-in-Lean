import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十条（节选）　外省宗教教职人员应邀到本省主持宗教活动，应当经本省全省性宗教团体同意后，并由该宗教团体报省宗教事务部门备案。
备案报送路径与载明机关
-/
def check_7c497a7af6eb_30 : Rule :=
  ⟨"外省宗教教职人员应邀到本省主持宗教活动，应当经本省全省性宗教团体同意后，并由该宗教团体报", "省宗教事务部门", .department⟩
theorem rule_7c497a7af6eb_30 (e : Evidence) :
    review check_7c497a7af6eb_30 e = .matched ↔ confirmed check_7c497a7af6eb_30 e :=
  matched_iff check_7c497a7af6eb_30 e
example : tests check_7c497a7af6eb_30 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
