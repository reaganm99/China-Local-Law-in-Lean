import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十四条（节选）　竣工资料应同时报送教育行政部门备案。
备案报送路径与载明机关
-/
def check_d68ae3c5c176_14 : Rule :=
  ⟨"竣工资料应同时报送", "教育行政部门", .department⟩
theorem rule_d68ae3c5c176_14 (e : Evidence) :
    review check_d68ae3c5c176_14 e = .matched ↔ confirmed check_d68ae3c5c176_14 e :=
  matched_iff check_d68ae3c5c176_14 e
example : tests check_d68ae3c5c176_14 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
