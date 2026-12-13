import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十二条（节选）　市人大常委会任命的国家机关工作人员，在任期内死亡的，其职务自然免除，由原提请任命的机关报市人大常委会备案。
备案报送路径与载明机关
-/
def check_fd803b1c39d5_12 : Rule :=
  ⟨"市人大常委会任命的国家机关工作人员，在任期内死亡的，其职务自然免除，由原提请任命的机关报", "市人大常委会", .standing⟩
theorem rule_fd803b1c39d5_12 (e : Evidence) :
    review check_fd803b1c39d5_12 e = .matched ↔ confirmed check_fd803b1c39d5_12 e :=
  matched_iff check_fd803b1c39d5_12 e
example : tests check_fd803b1c39d5_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十一条（节选）　宗教活动场所宗教教职人员由各宗教团体按各教规定认定，并报县级以上人民政府宗教事务部门备案。
备案报送路径与载明机关
-/
def check_6703b884312d_11 : Rule :=
  ⟨"宗教活动场所宗教教职人员由各宗教团体按各教规定认定，并报", "县级以上人民政府宗教事务部门", .department⟩
theorem rule_6703b884312d_11 (e : Evidence) :
    review check_6703b884312d_11 e = .matched ↔ confirmed check_6703b884312d_11 e :=
  matched_iff check_6703b884312d_11 e
example : tests check_6703b884312d_11 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
