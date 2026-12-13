import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第十三条（节选）　保护区、重点保护区的划定及调整，由市人民政府确定、公布，并报市人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_2667b19caf67_13 : Rule :=
  ⟨"保护区、重点保护区的划定及调整，由市人民政府确定、公布，并报", "市人民代表大会常务委员会", .standing⟩
theorem rule_2667b19caf67_13 (e : Evidence) :
    review check_2667b19caf67_13 e = .matched ↔ confirmed check_2667b19caf67_13 e :=
  matched_iff check_2667b19caf67_13 e
example : tests check_2667b19caf67_13 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十三条（节选）　县级红色资源名录报市人民政府备案。
备案报送路径与载明机关
-/
def check_481235dcac19_13 : Rule :=
  ⟨"县级红色资源名录报", "市人民政府", .government⟩
theorem rule_481235dcac19_13 (e : Evidence) :
    review check_481235dcac19_13 e = .matched ↔ confirmed check_481235dcac19_13 e :=
  matched_iff check_481235dcac19_13 e
example : tests check_481235dcac19_13 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
