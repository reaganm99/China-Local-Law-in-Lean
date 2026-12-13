import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十四条（节选）　罢免本省出席全国人民代表大会代表的决议，须报送全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_0b5ffb63b6d9_44 : Rule :=
  ⟨"罢免本省出席全国人民代表大会代表的决议，须报送", "全国人民代表大会常务委员会", .standing⟩
theorem rule_0b5ffb63b6d9_44 (e : Evidence) :
    review check_0b5ffb63b6d9_44 e = .matched ↔ confirmed check_0b5ffb63b6d9_44 e :=
  matched_iff check_0b5ffb63b6d9_44 e
example : tests check_0b5ffb63b6d9_44 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十七条（节选）　市、县、自治县人民政府侨务行政主管部门负责对本行政区域内的华侨捐赠项目进行登记、编号、建立档案，并每年将本行政区域内的华侨捐赠情况报省侨务行政主管部门备案。
备案报送路径与载明机关
-/
def check_cd9f468901c0_17 : Rule :=
  ⟨"市、县、自治县人民政府侨务行政主管部门负责对本行政区域内的华侨捐赠项目进行登记、编号、建立档案，并每年将本行政区域内的华侨捐赠情况报", "省侨务行政主管部门", .department⟩
theorem rule_cd9f468901c0_17 (e : Evidence) :
    review check_cd9f468901c0_17 e = .matched ↔ confirmed check_cd9f468901c0_17 e :=
  matched_iff check_cd9f468901c0_17 e
example : tests check_cd9f468901c0_17 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第九条（节选）　宗教教职人员在省内跨市、县、自治县从事宗教教务活动的，应当经所在地和前往地的宗教团体同意，并由宗教团体报相应的县级以上宗教事务部门备案。
备案报送路径与载明机关
-/
def check_01f12d90b26e_9 : Rule :=
  ⟨"宗教教职人员在省内跨市、县、自治县从事宗教教务活动的，应当经所在地和前往地的宗教团体同意，并由宗教团体报", "相应的县级以上宗教事务部门", .department⟩
theorem rule_01f12d90b26e_9 (e : Evidence) :
    review check_01f12d90b26e_9 e = .matched ↔ confirmed check_01f12d90b26e_9 e :=
  matched_iff check_01f12d90b26e_9 e
example : tests check_01f12d90b26e_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
