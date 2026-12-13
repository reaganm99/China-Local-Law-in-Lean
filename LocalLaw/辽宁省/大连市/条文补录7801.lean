import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第十二条（节选）　依法必须进行招投标的港口建设项目，招标人应当将招标文件、中标结果等招投标情况报港口主管部门备案。
备案报送路径与载明机关
-/
def check_073d63c669fb_12 : Rule :=
  ⟨"依法必须进行招投标的港口建设项目，招标人应当将招标文件、中标结果等招投标情况报", "港口主管部门", .department⟩
theorem rule_073d63c669fb_12 (e : Evidence) :
    review check_073d63c669fb_12 e = .matched ↔ confirmed check_073d63c669fb_12 e :=
  matched_iff check_073d63c669fb_12 e
example : tests check_073d63c669fb_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
