import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十三条（节选）　设区的市、自治州和县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依照《选举法》和本条例的规定确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_e5d95655f0a8_13 : Rule :=
  ⟨"设区的市、自治州和县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依照《选举法》和本条例的规定确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_e5d95655f0a8_13 (e : Evidence) :
    review check_e5d95655f0a8_13 e = .matched ↔ confirmed check_e5d95655f0a8_13 e :=
  matched_iff check_e5d95655f0a8_13 e
example : tests check_e5d95655f0a8_13 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第三条（节选）　在人民代表大会闭会期间，决定副省长、副市长、副州长、副县长、副区长的个别任免，由省长、市长、州长、县长、区长提请本级人大常委会决定，并由本级人民政府报上一级人民政府备案。
备案报送路径与载明机关
-/
def check_9cd7689d1c35_3 : Rule :=
  ⟨"在人民代表大会闭会期间，决定副省长、副市长、副州长、副县长、副区长的个别任免，由省长、市长、州长、县长、区长提请本级人大常委会决定，并由本级人民政府报", "上一级人民政府", .government⟩
theorem rule_9cd7689d1c35_3 (e : Evidence) :
    review check_9cd7689d1c35_3 e = .matched ↔ confirmed check_9cd7689d1c35_3 e :=
  matched_iff check_9cd7689d1c35_3 e
example : tests check_9cd7689d1c35_3 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第五条（节选）　省、市、州人民政府秘书长、委员会（办公室）主任、厅长、局长等政府组成人员，由省长、市长、州长提请本级人大常委会决定任免，并由本级人民政府报上一级人民政府备案。
备案报送路径与载明机关
-/
def check_9cd7689d1c35_5 : Rule :=
  ⟨"省、市、州人民政府秘书长、委员会（办公室）主任、厅长、局长等政府组成人员，由省长、市长、州长提请本级人大常委会决定任免，并由本级人民政府报", "上一级人民政府", .government⟩
theorem rule_9cd7689d1c35_5 (e : Evidence) :
    review check_9cd7689d1c35_5 e = .matched ↔ confirmed check_9cd7689d1c35_5 e :=
  matched_iff check_9cd7689d1c35_5 e
example : tests check_9cd7689d1c35_5 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十三条（节选）　土地整治项目经批准后，由县级人民政府国土资源行政主管部门逐级报省人民政府国土资源行政主管部门备案。
备案报送路径与载明机关
-/
def check_02ae5f3ccc9d_13 : Rule :=
  ⟨"土地整治项目经批准后，由县级人民政府国土资源行政主管部门逐级报", "省人民政府国土资源行政主管部门", .department⟩
theorem rule_02ae5f3ccc9d_13 (e : Evidence) :
    review check_02ae5f3ccc9d_13 e = .matched ↔ confirmed check_02ae5f3ccc9d_13 e :=
  matched_iff check_02ae5f3ccc9d_13 e
example : tests check_02ae5f3ccc9d_13 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
