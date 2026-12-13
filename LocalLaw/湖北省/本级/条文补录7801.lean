import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十五条（节选）　红十字会应当将人体器官捐献的登记信息、完成捐献信息和有关工作情况，定期报同级人民政府卫生健康主管部门备案。
备案报送路径与载明机关
-/
def check_f66958f37e39_25 : Rule :=
  ⟨"红十字会应当将人体器官捐献的登记信息、完成捐献信息和有关工作情况，定期报", "同级人民政府卫生健康主管部门", .department⟩
theorem rule_f66958f37e39_25 (e : Evidence) :
    review check_f66958f37e39_25 e = .matched ↔ confirmed check_f66958f37e39_25 e :=
  matched_iff check_f66958f37e39_25 e
example : tests check_f66958f37e39_25 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十四条（节选）　县级以上人民政府扶贫项目主管部门按照各自的审批权限，分类审批扶贫项目，报省扶贫项目主管部门备案。
备案报送路径与载明机关
-/
def check_26c40f5c1c83_34 : Rule :=
  ⟨"县级以上人民政府扶贫项目主管部门按照各自的审批权限，分类审批扶贫项目，报", "省扶贫项目主管部门", .department⟩
theorem rule_26c40f5c1c83_34 (e : Evidence) :
    review check_26c40f5c1c83_34 e = .matched ↔ confirmed check_26c40f5c1c83_34 e :=
  matched_iff check_26c40f5c1c83_34 e
example : tests check_26c40f5c1c83_34 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十四条（节选）　县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依据本细则第十三条的规定确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_1baae04b3e56_14 : Rule :=
  ⟨"县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依据本细则第十三条的规定确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_1baae04b3e56_14 (e : Evidence) :
    review check_1baae04b3e56_14 e = .matched ↔ confirmed check_1baae04b3e56_14 e :=
  matched_iff check_1baae04b3e56_14 e
example : tests check_1baae04b3e56_14 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第六条（节选）　决定接受辞职后，报本级人民代表大会备案。
备案报送路径与载明机关
-/
def check_6d0701d9bc1f_6 : Rule :=
  ⟨"决定接受辞职后，报", "本级人民代表大会", .assembly⟩
theorem rule_6d0701d9bc1f_6 (e : Evidence) :
    review check_6d0701d9bc1f_6 e = .matched ↔ confirmed check_6d0701d9bc1f_6 e :=
  matched_iff check_6d0701d9bc1f_6 e
example : tests check_6d0701d9bc1f_6 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十一条（节选）　决定接受辞职后，报本级人民代表大会备案。
备案报送路径与载明机关
-/
def check_6d0701d9bc1f_11 : Rule :=
  ⟨"决定接受辞职后，报", "本级人民代表大会", .assembly⟩
theorem rule_6d0701d9bc1f_11 (e : Evidence) :
    review check_6d0701d9bc1f_11 e = .matched ↔ confirmed check_6d0701d9bc1f_11 e :=
  matched_iff check_6d0701d9bc1f_11 e
example : tests check_6d0701d9bc1f_11 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十五条（节选）　决定接受辞职后，报本级人民代表大会备案。
备案报送路径与载明机关
-/
def check_6d0701d9bc1f_15 : Rule :=
  ⟨"决定接受辞职后，报", "本级人民代表大会", .assembly⟩
theorem rule_6d0701d9bc1f_15 (e : Evidence) :
    review check_6d0701d9bc1f_15 e = .matched ↔ confirmed check_6d0701d9bc1f_15 e :=
  matched_iff check_6d0701d9bc1f_15 e
example : tests check_6d0701d9bc1f_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十九条（节选）　决定接受辞职后，报本级人民代表大会备案。
备案报送路径与载明机关
-/
def check_6d0701d9bc1f_19 : Rule :=
  ⟨"决定接受辞职后，报", "本级人民代表大会", .assembly⟩
theorem rule_6d0701d9bc1f_19 (e : Evidence) :
    review check_6d0701d9bc1f_19 e = .matched ↔ confirmed check_6d0701d9bc1f_19 e :=
  matched_iff check_6d0701d9bc1f_19 e
example : tests check_6d0701d9bc1f_19 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十六条（节选）　由人大常委会任命的国家机关工作人员，因机构撤销、合并的，其职务由原提请机关注销并报本级人大常委会备案；
备案报送路径与载明机关
-/
def check_6d0701d9bc1f_46 : Rule :=
  ⟨"由人大常委会任命的国家机关工作人员，因机构撤销、合并的，其职务由原提请机关注销并报", "本级人大常委会", .standing⟩
theorem rule_6d0701d9bc1f_46 (e : Evidence) :
    review check_6d0701d9bc1f_46 e = .matched ↔ confirmed check_6d0701d9bc1f_46 e :=
  matched_iff check_6d0701d9bc1f_46 e
example : tests check_6d0701d9bc1f_46 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十四条（节选）　特殊情况下，需要兼任本省另外一个宗教活动场所主要教职的，应当经拟兼职的宗教活动场所征得所在地宗教团体同意后，由县级宗教事务部门逐级报省宗教事务部门备案。
备案报送路径与载明机关
-/
def check_eb60720ae008_34 : Rule :=
  ⟨"特殊情况下，需要兼任本省另外一个宗教活动场所主要教职的，应当经拟兼职的宗教活动场所征得所在地宗教团体同意后，由县级宗教事务部门逐级报", "省宗教事务部门", .department⟩
theorem rule_eb60720ae008_34 (e : Evidence) :
    review check_eb60720ae008_34 e = .matched ↔ confirmed check_eb60720ae008_34 e :=
  matched_iff check_eb60720ae008_34 e
example : tests check_eb60720ae008_34 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十条（节选）　县级以上发展计划主管部门会同同级测绘行政主管部门根据本行政区域的基础测绘规划，编制本行政区域的基础测绘年度计划并分别报上级主管部门备案。
备案报送路径与载明机关
-/
def check_ee0d4604dfa3_10 : Rule :=
  ⟨"县级以上发展计划主管部门会同同级测绘行政主管部门根据本行政区域的基础测绘规划，编制本行政区域的基础测绘年度计划并分别报", "上级主管部门", .department⟩
theorem rule_ee0d4604dfa3_10 (e : Evidence) :
    review check_ee0d4604dfa3_10 e = .matched ↔ confirmed check_ee0d4604dfa3_10 e :=
  matched_iff check_ee0d4604dfa3_10 e
example : tests check_ee0d4604dfa3_10 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第九条（节选）　其调查对象为本部门管辖系统内的，由部门领导批准，报同级统计部门备案；
备案报送路径与载明机关
-/
def check_a92d71086f35_9 : Rule :=
  ⟨"其调查对象为本部门管辖系统内的，由部门领导批准，报", "同级统计部门", .department⟩
theorem rule_a92d71086f35_9 (e : Evidence) :
    review check_a92d71086f35_9 e = .matched ↔ confirmed check_a92d71086f35_9 e :=
  matched_iff check_a92d71086f35_9 e
example : tests check_a92d71086f35_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十九条（节选）　市（州）人民政府卫生健康主管部门根据省食品安全风险监测方案，制定本行政区域食品安全风险监测方案，报省人民政府卫生健康主管部门备案。
备案报送路径与载明机关
-/
def check_73230c315ebb_49 : Rule :=
  ⟨"市（州）人民政府卫生健康主管部门根据省食品安全风险监测方案，制定本行政区域食品安全风险监测方案，报", "省人民政府卫生健康主管部门", .department⟩
theorem rule_73230c315ebb_49 (e : Evidence) :
    review check_73230c315ebb_49 e = .matched ↔ confirmed check_73230c315ebb_49 e :=
  matched_iff check_73230c315ebb_49 e
example : tests check_73230c315ebb_49 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
