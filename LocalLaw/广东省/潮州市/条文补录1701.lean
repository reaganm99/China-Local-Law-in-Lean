import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第十条（节选）　市、县（区）人民政府及其有关主管部门应当加强对涉茶评比达标表彰活动的管理。
加强工作
-/
def check_11821b26a3c3_10 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", .strengthen, "对涉茶评比达标表彰活动的管理"⟩
theorem rule_11821b26a3c3_10 (e : Evidence) :
    review check_11821b26a3c3_10 e = .missing ↔ gap check_11821b26a3c3_10 e :=
  gap_iff check_11821b26a3c3_10 e
example : tests check_11821b26a3c3_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强茶叶产区的生态环境保护，
加强工作
-/
def check_11821b26a3c3_21 : Rule := ⟨"市、县（区）人民政府", .strengthen, "茶叶产区的生态环境保护"⟩
theorem rule_11821b26a3c3_21 (e : Evidence) :
    review check_11821b26a3c3_21 e = .missing ↔ gap check_11821b26a3c3_21 e :=
  gap_iff check_11821b26a3c3_21 e
example : tests check_11821b26a3c3_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十条（节选）　市、县（区）人民政府应当加强对凤凰山区域生态环境保护的宣传和普及工作，
加强工作
-/
def check_fcdadaa00a97_10 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对凤凰山区域生态环境保护的宣传和普及工作"⟩
theorem rule_fcdadaa00a97_10 (e : Evidence) :
    review check_fcdadaa00a97_10 e = .missing ↔ gap check_fcdadaa00a97_10 e :=
  gap_iff check_fcdadaa00a97_10 e
example : tests check_fcdadaa00a97_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四条（节选）　市、县（区）人民政府应当加强对市容和环境卫生管理工作的领导，
加强工作
-/
def check_33d3ab6c70fc_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对市容和环境卫生管理工作的领导"⟩
theorem rule_33d3ab6c70fc_4 (e : Evidence) :
    review check_33d3ab6c70fc_4 e = .missing ↔ gap check_33d3ab6c70fc_4 e :=
  gap_iff check_33d3ab6c70fc_4 e
example : tests check_33d3ab6c70fc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第四条（节选）　市、县（区）人民政府应当加强工艺美术保护和促进工作，
加强工作
-/
def check_bf899bf67042_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "工艺美术保护和促进工作"⟩
theorem rule_bf899bf67042_4 (e : Evidence) :
    review check_bf899bf67042_4 e = .missing ↔ gap check_bf899bf67042_4 e :=
  gap_iff check_bf899bf67042_4 e
example : tests check_bf899bf67042_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十九条（节选）　市、县（区）人民政府应当加强对列入市级重点工艺美术品种产业化发展项目的品牌培育和推广，
加强工作
-/
def check_bf899bf67042_19 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对列入市级重点工艺美术品种产业化发展项目的品牌培育和推广"⟩
theorem rule_bf899bf67042_19 (e : Evidence) :
    review check_bf899bf67042_19 e = .missing ↔ gap check_bf899bf67042_19 e :=
  gap_iff check_bf899bf67042_19 e
example : tests check_bf899bf67042_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第八条（节选）　市、县（区）人民政府及其有关主管部门应当开展志愿服务先进典型宣传，
开展活动
-/
def check_5a4520f509c9_8 : Rule := ⟨"市、县（区）人民政府及其有关主管部门", .conduct, "志愿服务先进典型宣传"⟩
theorem rule_5a4520f509c9_8 (e : Evidence) :
    review check_5a4520f509c9_8 e = .missing ↔ gap check_5a4520f509c9_8 e :=
  gap_iff check_5a4520f509c9_8 e
example : tests check_5a4520f509c9_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四条（节选）　市、县（区）人民政府应当加强对文化旅游工作的组织和领导，
加强工作
-/
def check_2b4f352f131a_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对文化旅游工作的组织和领导"⟩
theorem rule_2b4f352f131a_4 (e : Evidence) :
    review check_2b4f352f131a_4 e = .missing ↔ gap check_2b4f352f131a_4 e :=
  gap_iff check_2b4f352f131a_4 e
example : tests check_2b4f352f131a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十四条（节选）　市、县（区）人民政府应当加强文化旅游基础设施的规划、建设、管理。
加强工作
-/
def check_2b4f352f131a_14 : Rule := ⟨"市、县（区）人民政府", .strengthen, "文化旅游基础设施的规划、建设、管理"⟩
theorem rule_2b4f352f131a_14 (e : Evidence) :
    review check_2b4f352f131a_14 e = .missing ↔ gap check_2b4f352f131a_14 e :=
  gap_iff check_2b4f352f131a_14 e
example : tests check_2b4f352f131a_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十六条（节选）　市、县（区）人民政府应当加强对文物保护单位资源保护和旅游利用状况的监督检查。
加强工作
-/
def check_2b4f352f131a_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对文物保护单位资源保护和旅游利用状况的监督检查"⟩
theorem rule_2b4f352f131a_16 (e : Evidence) :
    review check_2b4f352f131a_16 e = .missing ↔ gap check_2b4f352f131a_16 e :=
  gap_iff check_2b4f352f131a_16 e
example : tests check_2b4f352f131a_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第五条（节选）　市、县（区）人民政府应当加强对潮剧保护传承工作的组织和领导，
加强工作
-/
def check_6261a15caed8_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对潮剧保护传承工作的组织和领导"⟩
theorem rule_6261a15caed8_5 (e : Evidence) :
    review check_6261a15caed8_5 e = .missing ↔ gap check_6261a15caed8_5 e :=
  gap_iff check_6261a15caed8_5 e
example : tests check_6261a15caed8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十二条（节选）　市、县（区）人民政府应当加强对国有潮剧院团（演出团体）的建设，
加强工作
-/
def check_6261a15caed8_12 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对国有潮剧院团（演出团体）的建设"⟩
theorem rule_6261a15caed8_12 (e : Evidence) :
    review check_6261a15caed8_12 e = .missing ↔ gap check_6261a15caed8_12 e :=
  gap_iff check_6261a15caed8_12 e
example : tests check_6261a15caed8_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十四条（节选）　市、县（区）人民政府应当加强潮剧文化专题展示场所、设施的建设和管理工作，
加强工作
-/
def check_6261a15caed8_14 : Rule := ⟨"市、县（区）人民政府", .strengthen, "潮剧文化专题展示场所、设施的建设和管理工作"⟩
theorem rule_6261a15caed8_14 (e : Evidence) :
    review check_6261a15caed8_14 e = .missing ↔ gap check_6261a15caed8_14 e :=
  gap_iff check_6261a15caed8_14 e
example : tests check_6261a15caed8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第二十条（节选）　市、县（区）人民政府文化和旅游主管部门、工业信息化部门应当加强协调指导，
加强工作
-/
def check_6261a15caed8_20 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门、工业信息化部门", .strengthen, "协调指导"⟩
theorem rule_6261a15caed8_20 (e : Evidence) :
    review check_6261a15caed8_20 e = .missing ↔ gap check_6261a15caed8_20 e :=
  gap_iff check_6261a15caed8_20 e
example : tests check_6261a15caed8_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第二十一条（节选）　市、县（区）人民政府及其文化和旅游主管部门应当加强潮剧宣传，
加强工作
-/
def check_6261a15caed8_21 : Rule := ⟨"市、县（区）人民政府及其文化和旅游主管部门", .strengthen, "潮剧宣传"⟩
theorem rule_6261a15caed8_21 (e : Evidence) :
    review check_6261a15caed8_21 e = .missing ↔ gap check_6261a15caed8_21 e :=
  gap_iff check_6261a15caed8_21 e
example : tests check_6261a15caed8_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第二十四条（节选）　市、县（区）人民政府文化和旅游等主管部门应当加强对潮剧演出市场的监管，
加强工作
-/
def check_6261a15caed8_24 : Rule := ⟨"市、县（区）人民政府文化和旅游等主管部门", .strengthen, "对潮剧演出市场的监管"⟩
theorem rule_6261a15caed8_24 (e : Evidence) :
    review check_6261a15caed8_24 e = .missing ↔ gap check_6261a15caed8_24 e :=
  gap_iff check_6261a15caed8_24 e
example : tests check_6261a15caed8_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第七条（节选）　市、县（区）人民政府文化和旅游主管部门应当加强培育潮州菜相关非物质文化遗产代表性项目，
加强工作
-/
def check_1958b54b07d0_7 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", .strengthen, "培育潮州菜相关非物质文化遗产代表性项目"⟩
theorem rule_1958b54b07d0_7 (e : Evidence) :
    review check_1958b54b07d0_7 e = .missing ↔ gap check_1958b54b07d0_7 e :=
  gap_iff check_1958b54b07d0_7 e
example : tests check_1958b54b07d0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十一条（节选）　市、县（区）人民政府及其人力资源社会保障等主管部门应当加强潮州菜行业的就业创业扶持，
加强工作
-/
def check_1958b54b07d0_11 : Rule := ⟨"市、县（区）人民政府及其人力资源社会保障等主管部门", .strengthen, "潮州菜行业的就业创业扶持"⟩
theorem rule_1958b54b07d0_11 (e : Evidence) :
    review check_1958b54b07d0_11 e = .missing ↔ gap check_1958b54b07d0_11 e :=
  gap_iff check_1958b54b07d0_11 e
example : tests check_1958b54b07d0_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第三条（节选）　市、县（区）、镇人民政府应当加强对本行政区域内电力设施建设与保护工作的领导，
加强工作
-/
def check_741c424fed92_3 : Rule := ⟨"市、县（区）、镇人民政府", .strengthen, "对本行政区域内电力设施建设与保护工作的领导"⟩
theorem rule_741c424fed92_3 (e : Evidence) :
    review check_741c424fed92_3 e = .missing ↔ gap check_741c424fed92_3 e :=
  gap_iff check_741c424fed92_3 e
example : tests check_741c424fed92_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二十六条（节选）　市、县（区）人民政府应当组织自然资源、生态环境、农业农村、林业等主管部门制定农业面源污染综合防治方案，
组织活动
-/
def check_2c098f55f5e7_26 : Rule := ⟨"市、县（区）人民政府", .organize, "自然资源、生态环境、农业农村、林业等主管部门制定农业面源污染综合防治方案"⟩
theorem rule_2c098f55f5e7_26 (e : Evidence) :
    review check_2c098f55f5e7_26 e = .missing ↔ gap check_2c098f55f5e7_26 e :=
  gap_iff check_2c098f55f5e7_26 e
example : tests check_2c098f55f5e7_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第三十三条（节选）　县（区）人民政府应当加强对韩江流域内乡村旅游的监督管理，
加强工作
-/
def check_2c098f55f5e7_33 : Rule := ⟨"县（区）人民政府", .strengthen, "对韩江流域内乡村旅游的监督管理"⟩
theorem rule_2c098f55f5e7_33 (e : Evidence) :
    review check_2c098f55f5e7_33 e = .missing ↔ gap check_2c098f55f5e7_33 e :=
  gap_iff check_2c098f55f5e7_33 e
example : tests check_2c098f55f5e7_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
