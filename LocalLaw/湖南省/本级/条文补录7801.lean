import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十六条（节选）　罢免本省选出的全国人民代表大会代表，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_af71b7de1f3a_46 : Rule :=
  ⟨"罢免本省选出的全国人民代表大会代表，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_af71b7de1f3a_46 (e : Evidence) :
    review check_af71b7de1f3a_46 e = .matched ↔ confirmed check_af71b7de1f3a_46 e :=
  matched_iff check_af71b7de1f3a_46 e
example : tests check_af71b7de1f3a_46 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第九条（节选）　选举工作小组组长和副组长由本选区各选民小组协商产生，报选举委员会备案。
备案报送路径与载明机关
-/
def check_27397d0c188a_9 : Rule :=
  ⟨"选举工作小组组长和副组长由本选区各选民小组协商产生，报", "选举委员会", .committee⟩
theorem rule_27397d0c188a_9 (e : Evidence) :
    review check_27397d0c188a_9 e = .matched ↔ confirmed check_27397d0c188a_9 e :=
  matched_iff check_27397d0c188a_9 e
example : tests check_27397d0c188a_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十条（节选）　县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依照法律和本细则确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_27397d0c188a_10 : Rule :=
  ⟨"县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依照法律和本细则确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_27397d0c188a_10 (e : Evidence) :
    review check_27397d0c188a_10 e = .matched ↔ confirmed check_27397d0c188a_10 e :=
  matched_iff check_27397d0c188a_10 e
example : tests check_27397d0c188a_10 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十二条（节选）　设区的市、自治州人民政府应当划定并公布高污染燃料禁燃区，报省人民政府生态环境主管部门备案。
备案报送路径与载明机关
-/
def check_f247cf0f2efd_12 : Rule :=
  ⟨"设区的市、自治州人民政府应当划定并公布高污染燃料禁燃区，报", "省人民政府生态环境主管部门", .department⟩
theorem rule_f247cf0f2efd_12 (e : Evidence) :
    review check_f247cf0f2efd_12 e = .matched ↔ confirmed check_f247cf0f2efd_12 e :=
  matched_iff check_f247cf0f2efd_12 e
example : tests check_f247cf0f2efd_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
