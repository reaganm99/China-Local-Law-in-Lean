import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十四条（节选）　罢免市人民代表大会选出的省人民代表大会代表，须报省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_2a43a59234a9_64 : Rule :=
  ⟨"罢免市人民代表大会选出的省人民代表大会代表，须报", "省人民代表大会常务委员会", .standing⟩
theorem rule_2a43a59234a9_64 (e : Evidence) :
    review check_2a43a59234a9_64 e = .matched ↔ confirmed check_2a43a59234a9_64 e :=
  matched_iff check_2a43a59234a9_64 e
example : tests check_2a43a59234a9_64 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第七条（节选）　营利性民办学校的收费项目及标准由学校自行确定，报价格主管部门备案，
备案报送路径与载明机关
-/
def check_21dfa473474e_7 : Rule :=
  ⟨"营利性民办学校的收费项目及标准由学校自行确定，报", "价格主管部门", .department⟩
theorem rule_21dfa473474e_7 (e : Evidence) :
    review check_21dfa473474e_7 e = .matched ↔ confirmed check_21dfa473474e_7 e :=
  matched_iff check_21dfa473474e_7 e
example : tests check_21dfa473474e_7 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十四条（节选）　嵩明县、盘龙区、官渡区人民政府确定的清水海管理部门制定并组织实施清水海保护的方案和措施，同时报清水海保护机构备案。
备案报送路径与载明机关
-/
def check_09c65fb6cccb_24 : Rule :=
  ⟨"嵩明县、盘龙区、官渡区人民政府确定的清水海管理部门制定并组织实施清水海保护的方案和措施，同时报", "清水海保护机构", .agency⟩
theorem rule_09c65fb6cccb_24 (e : Evidence) :
    review check_09c65fb6cccb_24 e = .matched ↔ confirmed check_09c65fb6cccb_24 e :=
  matched_iff check_09c65fb6cccb_24 e
example : tests check_09c65fb6cccb_24 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
