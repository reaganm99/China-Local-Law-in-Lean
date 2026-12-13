import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十七条（节选）　依附于城市道路建设的地下管网档案资料应当同时报市城市道路管理机构备案。
备案报送路径与载明机关
-/
def check_95e8e9156565_57 : Rule :=
  ⟨"依附于城市道路建设的地下管网档案资料应当同时报", "市城市道路管理机构", .agency⟩
theorem rule_95e8e9156565_57 (e : Evidence) :
    review check_95e8e9156565_57 e = .matched ↔ confirmed check_95e8e9156565_57 e :=
  matched_iff check_95e8e9156565_57 e
example : tests check_95e8e9156565_57 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
