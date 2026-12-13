import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十七条（节选）　常务委员会决定接受辞职后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_ee171fc82013_17 : Rule :=
  ⟨"常务委员会决定接受辞职后，报", "省人民代表大会", .assembly⟩
theorem rule_ee171fc82013_17 (e : Evidence) :
    review check_ee171fc82013_17 e = .matched ↔ confirmed check_ee171fc82013_17 e :=
  matched_iff check_ee171fc82013_17 e
example : tests check_ee171fc82013_17 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十五条（节选）　经省人民代表大会常务委员会任命的人员死亡时，由提请任命的机关报省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_ee171fc82013_25 : Rule :=
  ⟨"经省人民代表大会常务委员会任命的人员死亡时，由提请任命的机关报", "省人民代表大会常务委员会", .standing⟩
theorem rule_ee171fc82013_25 (e : Evidence) :
    review check_ee171fc82013_25 e = .matched ↔ confirmed check_ee171fc82013_25 e :=
  matched_iff check_ee171fc82013_25 e
example : tests check_ee171fc82013_25 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十三条（节选）　罢免本省选出的全国人民代表大会代表，须报送全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_c00bf9c04d49_53 : Rule :=
  ⟨"罢免本省选出的全国人民代表大会代表，须报送", "全国人民代表大会常务委员会", .standing⟩
theorem rule_c00bf9c04d49_53 (e : Evidence) :
    review check_c00bf9c04d49_53 e = .matched ↔ confirmed check_c00bf9c04d49_53 e :=
  matched_iff check_c00bf9c04d49_53 e
example : tests check_c00bf9c04d49_53 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第五条（节选）　省有关行业管理部门根据全省矿产资源总体规划编制保护性矿种开发利用和保护规划，并报省人民政府自然资源主管部门备案。
备案报送路径与载明机关
-/
def check_8c0f1066c9fe_5 : Rule :=
  ⟨"省有关行业管理部门根据全省矿产资源总体规划编制保护性矿种开发利用和保护规划，并报", "省人民政府自然资源主管部门", .department⟩
theorem rule_8c0f1066c9fe_5 (e : Evidence) :
    review check_8c0f1066c9fe_5 e = .matched ↔ confirmed check_8c0f1066c9fe_5 e :=
  matched_iff check_8c0f1066c9fe_5 e
example : tests check_8c0f1066c9fe_5 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第四条（节选）　设区的市人民政府制定的规章应当同时报送省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_19dd859fe38f_4 : Rule :=
  ⟨"设区的市人民政府制定的规章应当同时报送", "省人民代表大会常务委员会", .standing⟩
theorem rule_19dd859fe38f_4 (e : Evidence) :
    review check_19dd859fe38f_4 e = .matched ↔ confirmed check_19dd859fe38f_4 e :=
  matched_iff check_19dd859fe38f_4 e
example : tests check_19dd859fe38f_4 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十六条（节选）　使用国家无线电管理机构分配给广播电视行政部门的专用频段和频率，必须经省人民政府广播电视行政部门指配，报省人民政府无线电管理机构备案。
备案报送路径与载明机关
-/
def check_3c7c0a43d31e_16 : Rule :=
  ⟨"使用国家无线电管理机构分配给广播电视行政部门的专用频段和频率，必须经省人民政府广播电视行政部门指配，报", "省人民政府无线电管理机构", .agency⟩
theorem rule_3c7c0a43d31e_16 (e : Evidence) :
    review check_3c7c0a43d31e_16 e = .matched ↔ confirmed check_3c7c0a43d31e_16 e :=
  matched_iff check_3c7c0a43d31e_16 e
example : tests check_3c7c0a43d31e_16 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第三十二条（节选）　预算调整方案经批准后，由本级人民政府报上一级人民政府备案。
备案报送路径与载明机关
-/
def check_3bed69c150c6_32 : Rule :=
  ⟨"预算调整方案经批准后，由本级人民政府报", "上一级人民政府", .government⟩
theorem rule_3bed69c150c6_32 (e : Evidence) :
    review check_3bed69c150c6_32 e = .matched ↔ confirmed check_3bed69c150c6_32 e :=
  matched_iff check_3bed69c150c6_32 e
example : tests check_3bed69c150c6_32 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
