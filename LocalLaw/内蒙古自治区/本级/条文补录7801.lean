import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十六条（节选）　常务委员会决定接受辞职后，报自治区人民代表大会备案。
备案报送路径与载明机关
-/
def check_297a9f0ac344_16 : Rule :=
  ⟨"常务委员会决定接受辞职后，报", "自治区人民代表大会", .assembly⟩
theorem rule_297a9f0ac344_16 (e : Evidence) :
    review check_297a9f0ac344_16 e = .matched ↔ confirmed check_297a9f0ac344_16 e :=
  matched_iff check_297a9f0ac344_16 e
example : tests check_297a9f0ac344_16 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十条（节选）　常务委员会决定设区的市和旗县级人民代表大会代表的具体名额，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_3f6593e7d9cb_20 : Rule :=
  ⟨"常务委员会决定设区的市和旗县级人民代表大会代表的具体名额，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_3f6593e7d9cb_20 (e : Evidence) :
    review check_3f6593e7d9cb_20 e = .matched ↔ confirmed check_3f6593e7d9cb_20 e :=
  matched_iff check_3f6593e7d9cb_20 e
example : tests check_3f6593e7d9cb_20 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十四条（节选）　罢免自治区出席全国人民代表大会代表的决议，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_f3c0ede61e6b_54 : Rule :=
  ⟨"罢免自治区出席全国人民代表大会代表的决议，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_f3c0ede61e6b_54 (e : Evidence) :
    review check_f3c0ede61e6b_54 e = .matched ↔ confirmed check_f3c0ede61e6b_54 e :=
  matched_iff check_f3c0ede61e6b_54 e
example : tests check_f3c0ede61e6b_54 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十九条（节选）　特殊情况下，需要兼任自治区范围内另外一个宗教活动场所主要教职的，应当由拟任用该教职人员的宗教活动场所征得所在地宗教团体同意后，经旗县级人民政府宗教事务部门逐级报自治区人民政府宗教事务部门备案。
备案报送路径与载明机关
-/
def check_2e018201071f_39 : Rule :=
  ⟨"特殊情况下，需要兼任自治区范围内另外一个宗教活动场所主要教职的，应当由拟任用该教职人员的宗教活动场所征得所在地宗教团体同意后，经旗县级人民政府宗教事务部门逐级报", "自治区人民政府宗教事务部门", .department⟩
theorem rule_2e018201071f_39 (e : Evidence) :
    review check_2e018201071f_39 e = .matched ↔ confirmed check_2e018201071f_39 e :=
  matched_iff check_2e018201071f_39 e
example : tests check_2e018201071f_39 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十九条（节选）　自治区人民政府农牧主管部门根据国家畜禽屠宰质量安全风险监测计划，结合实际情况，制定自治区畜禽屠宰质量安全风险监测方案并组织实施，同时报国务院农业农村主管部门备案。
备案报送路径与载明机关
-/
def check_d307f81e550e_29 : Rule :=
  ⟨"自治区人民政府农牧主管部门根据国家畜禽屠宰质量安全风险监测计划，结合实际情况，制定自治区畜禽屠宰质量安全风险监测方案并组织实施，同时报", "国务院农业农村主管部门", .department⟩
theorem rule_d307f81e550e_29 (e : Evidence) :
    review check_d307f81e550e_29 e = .matched ↔ confirmed check_d307f81e550e_29 e :=
  matched_iff check_d307f81e550e_29 e
example : tests check_d307f81e550e_29 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
