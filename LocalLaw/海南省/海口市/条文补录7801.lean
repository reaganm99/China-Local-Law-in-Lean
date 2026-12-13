import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十七条（节选）　本市出席海南省人民代表大会代表的罢免，经市人民代表大会通过后，报海南省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_7088bbed4a44_47 : Rule :=
  ⟨"本市出席海南省人民代表大会代表的罢免，经市人民代表大会通过后，报", "海南省人民代表大会常务委员会", .standing⟩
theorem rule_7088bbed4a44_47 (e : Evidence) :
    review check_7088bbed4a44_47 e = .matched ↔ confirmed check_7088bbed4a44_47 e :=
  matched_iff check_7088bbed4a44_47 e
example : tests check_7088bbed4a44_47 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十一条（节选）　驾驶员身份证、客运资格证及服务质量监督卡应与准驾车辆一一对应，并报市公交客运管理机构备案。
备案报送路径与载明机关
-/
def check_eb2336caf7cb_21 : Rule :=
  ⟨"驾驶员身份证、客运资格证及服务质量监督卡应与准驾车辆一一对应，并报", "市公交客运管理机构", .agency⟩
theorem rule_eb2336caf7cb_21 (e : Evidence) :
    review check_eb2336caf7cb_21 e = .matched ↔ confirmed check_eb2336caf7cb_21 e :=
  matched_iff check_eb2336caf7cb_21 e
example : tests check_eb2336caf7cb_21 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
