import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十一条（节选）　居民公约由居民会议讨论制定，报街道办事处备案，
备案报送路径与载明机关
-/
def check_caba268d0afc_21 : Rule :=
  ⟨"居民公约由居民会议讨论制定，报", "街道办事处", .office⟩
theorem rule_caba268d0afc_21 (e : Evidence) :
    review check_caba268d0afc_21 e = .matched ↔ confirmed check_caba268d0afc_21 e :=
  matched_iff check_caba268d0afc_21 e
example : tests check_caba268d0afc_21 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched] := by rfl

end LocalLaw.Supplement
