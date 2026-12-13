import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十一条（节选）　罢免本市选出的全国人民代表大会代表的决议，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_0c0e9e376f6f_51 : Rule :=
  ⟨"罢免本市选出的全国人民代表大会代表的决议，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_0c0e9e376f6f_51 (e : Evidence) :
    review check_0c0e9e376f6f_51 e = .matched ↔ confirmed check_0c0e9e376f6f_51 e :=
  matched_iff check_0c0e9e376f6f_51 e
example : tests check_0c0e9e376f6f_51 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十八条（节选）　集体资产评估结果，报县（区）农村合作经济管理部门备案。
备案报送路径与载明机关
-/
def check_e89f1cef2b5d_18 : Rule :=
  ⟨"集体资产评估结果，报", "县（区）农村合作经济管理部门", .department⟩
theorem rule_e89f1cef2b5d_18 (e : Evidence) :
    review check_e89f1cef2b5d_18 e = .matched ↔ confirmed check_e89f1cef2b5d_18 e :=
  matched_iff check_e89f1cef2b5d_18 e
example : tests check_e89f1cef2b5d_18 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十条（节选）　区的人民代表大会代表的具体名额，由市人民代表大会常务委员会依照《选举法》确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_ca5e1d356da0_20 : Rule :=
  ⟨"区的人民代表大会代表的具体名额，由市人民代表大会常务委员会依照《选举法》确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_ca5e1d356da0_20 (e : Evidence) :
    review check_ca5e1d356da0_20 e = .matched ↔ confirmed check_ca5e1d356da0_20 e :=
  matched_iff check_ca5e1d356da0_20 e
example : tests check_ca5e1d356da0_20 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
