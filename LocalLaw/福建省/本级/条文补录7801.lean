import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十六条（节选）　省人大常委会任命的国家机关工作人员，任职期间死亡的，其职务自行终止，由提名人报省人大常委会备案。
备案报送路径与载明机关
-/
def check_810702b3ed5d_26 : Rule :=
  ⟨"省人大常委会任命的国家机关工作人员，任职期间死亡的，其职务自行终止，由提名人报", "省人大常委会", .standing⟩
theorem rule_810702b3ed5d_26 (e : Evidence) :
    review check_810702b3ed5d_26 e = .matched ↔ confirmed check_810702b3ed5d_26 e :=
  matched_iff check_810702b3ed5d_26 e
example : tests check_810702b3ed5d_26 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十五条（节选）　设区的市人民政府侨务主管部门根据认定结果编制华侨历史文化遗存保护名录，报省人民政府侨务主管部门备案，
备案报送路径与载明机关
-/
def check_b7c73e090ffa_15 : Rule :=
  ⟨"设区的市人民政府侨务主管部门根据认定结果编制华侨历史文化遗存保护名录，报", "省人民政府侨务主管部门", .department⟩
theorem rule_b7c73e090ffa_15 (e : Evidence) :
    review check_b7c73e090ffa_15 e = .matched ↔ confirmed check_b7c73e090ffa_15 e :=
  matched_iff check_b7c73e090ffa_15 e
example : tests check_b7c73e090ffa_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十条（节选）　符合本宗教规定的宗教教职人员以外的其他人员，需要主持宗教活动的，应当经所在地宗教团体同意后，报设区的市人民政府宗教事务部门备案。
备案报送路径与载明机关
-/
def check_ac423f2b220e_40 : Rule :=
  ⟨"符合本宗教规定的宗教教职人员以外的其他人员，需要主持宗教活动的，应当经所在地宗教团体同意后，报", "设区的市人民政府宗教事务部门", .department⟩
theorem rule_ac423f2b220e_40 (e : Evidence) :
    review check_ac423f2b220e_40 e = .matched ↔ confirmed check_ac423f2b220e_40 e :=
  matched_iff check_ac423f2b220e_40 e
example : tests check_ac423f2b220e_40 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第九条（节选）　沿海设区的市、县（市、区）海上搜救中心提出划定海上搜寻救助责任区域方案，经上级海上搜救中心审定后，报本级人民政府备案。
备案报送路径与载明机关
-/
def check_f310a655a25c_9 : Rule :=
  ⟨"沿海设区的市、县（市、区）海上搜救中心提出划定海上搜寻救助责任区域方案，经上级海上搜救中心审定后，报", "本级人民政府", .government⟩
theorem rule_f310a655a25c_9 (e : Evidence) :
    review check_f310a655a25c_9 e = .matched ↔ confirmed check_f310a655a25c_9 e :=
  matched_iff check_f310a655a25c_9 e
example : tests check_f310a655a25c_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
