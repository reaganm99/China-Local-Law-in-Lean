import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十八条（节选）　设区的市、自治州人民代表大会代表的具体名额，由本级人民代表大会常务委员会向省人民代表大会常务委员会提出，由省人民代表大会常务委员会确定并报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_c41837ddbaee_18 : Rule :=
  ⟨"设区的市、自治州人民代表大会代表的具体名额，由本级人民代表大会常务委员会向省人民代表大会常务委员会提出，由省人民代表大会常务委员会确定并报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_c41837ddbaee_18 (e : Evidence) :
    review check_c41837ddbaee_18 e = .matched ↔ confirmed check_c41837ddbaee_18 e :=
  matched_iff check_c41837ddbaee_18 e
example : tests check_c41837ddbaee_18 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第十条（节选）　村民小组的设立、撤销、范围调整，由村民委员会提出，经村民会议讨论同意后，报乡镇人民政府备案。
备案报送路径与载明机关
-/
def check_1363eea8ec3d_10 : Rule :=
  ⟨"村民小组的设立、撤销、范围调整，由村民委员会提出，经村民会议讨论同意后，报", "乡镇人民政府", .government⟩
theorem rule_1363eea8ec3d_10 (e : Evidence) :
    review check_1363eea8ec3d_10 e = .matched ↔ confirmed check_1363eea8ec3d_10 e :=
  matched_iff check_1363eea8ec3d_10 e
example : tests check_1363eea8ec3d_10 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
