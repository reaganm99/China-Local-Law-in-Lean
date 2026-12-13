import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三条（节选）　县级以上地方人民政府教育行政部门具体负责义务教育实施工作，
分工和事项分别核对
-/
def check_6d460a97e7f6_3 : Rule :=
  ⟨"县级以上地方人民政府教育行政部门", "具体", .responsible, none, "义务教育实施工作"⟩
theorem rule_6d460a97e7f6_3 (e : Evidence) :
    review check_6d460a97e7f6_3 e = .matched ↔ confirmed check_6d460a97e7f6_3 e :=
  matched_iff check_6d460a97e7f6_3 e
example : tests check_6d460a97e7f6_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十四条（节选）　常务委员会组织开展的执法检查、视察、调查等工作报告，
分工和事项分别核对
-/
def check_4a0f2003a56d_34 : Rule :=
  ⟨"常务委员会", "", .organize, none, "开展的执法检查、视察、调查等工作报告"⟩
theorem rule_4a0f2003a56d_34 (e : Evidence) :
    review check_4a0f2003a56d_34 e = .matched ↔ confirmed check_4a0f2003a56d_34 e :=
  matched_iff check_4a0f2003a56d_34 e
example : tests check_4a0f2003a56d_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十一条（节选）　农业综合部门负责本行政区域内农业投资的综合监督管理工作，
分工和明示地域核对
-/
def check_f9c95c2d7e41_21 : Rule :=
  ⟨"农业综合部门", "", .responsible, (some "本行政区域内"), "农业投资的综合监督管理工作"⟩
theorem rule_f9c95c2d7e41_21 (e : Evidence) :
    review check_f9c95c2d7e41_21 e = .matched ↔ confirmed check_f9c95c2d7e41_21 e :=
  matched_iff check_f9c95c2d7e41_21 e
example : tests check_f9c95c2d7e41_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十三条（节选）　乡级人民政府负责管理、使用上级人民政府及其有关部门拨付的农业资金，
分工和事项分别核对
-/
def check_f9c95c2d7e41_23 : Rule :=
  ⟨"乡级人民政府", "", .responsible, none, "管理、使用上级人民政府及其有关部门拨付的农业资金"⟩
theorem rule_f9c95c2d7e41_23 (e : Evidence) :
    review check_f9c95c2d7e41_23 e = .matched ↔ confirmed check_f9c95c2d7e41_23 e :=
  matched_iff check_f9c95c2d7e41_23 e
example : tests check_f9c95c2d7e41_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第五条（节选）　乡（镇）人民政府协助有关部门对本行政区域内的农业生态环境保护工作实施监督管理。
分工和事项分别核对
-/
def check_c793095b1b84_5 : Rule :=
  ⟨"乡（镇）人民政府", "", .assist, none, "有关部门对本行政区域内的农业生态环境保护工作实施监督管理"⟩
theorem rule_c793095b1b84_5 (e : Evidence) :
    review check_c793095b1b84_5 e = .matched ↔ confirmed check_c793095b1b84_5 e :=
  matched_iff check_c793095b1b84_5 e
example : tests check_c793095b1b84_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第四条（节选）　各级人民政府负责本行政区域内的初级卫生保健工作，
分工和明示地域核对
-/
def check_476a402fd75c_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "初级卫生保健工作"⟩
theorem rule_476a402fd75c_4 (e : Evidence) :
    review check_476a402fd75c_4 e = .matched ↔ confirmed check_476a402fd75c_4 e :=
  matched_iff check_476a402fd75c_4 e
example : tests check_476a402fd75c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第五条（节选）　国家安全机关主管本行政区域内的反间谍工作。
分工和明示地域核对
-/
def check_d97fede34703_5 : Rule :=
  ⟨"国家安全机关", "", .inCharge, (some "本行政区域内的"), "反间谍工作"⟩
theorem rule_d97fede34703_5 (e : Evidence) :
    review check_d97fede34703_5 e = .matched ↔ confirmed check_d97fede34703_5 e :=
  matched_iff check_d97fede34703_5 e
example : tests check_d97fede34703_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第五条（节选）　福建省建设委员会主管全省城市园林绿化工作。
分工和明示地域核对
-/
def check_437065f75dd8_5 : Rule :=
  ⟨"福建省建设委员会", "", .inCharge, (some "全省"), "城市园林绿化工作"⟩
theorem rule_437065f75dd8_5 (e : Evidence) :
    review check_437065f75dd8_5 e = .matched ↔ confirmed check_437065f75dd8_5 e :=
  matched_iff check_437065f75dd8_5 e
example : tests check_437065f75dd8_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第四条（节选）　福建省人民政府城市建设行政主管部门主管全省城市市容和环境卫生工作。
分工和明示地域核对
-/
def check_a67a2579b4a4_4 : Rule :=
  ⟨"福建省人民政府城市建设行政主管部门", "", .inCharge, (some "全省"), "城市市容和环境卫生工作"⟩
theorem rule_a67a2579b4a4_4 (e : Evidence) :
    review check_a67a2579b4a4_4 e = .matched ↔ confirmed check_a67a2579b4a4_4 e :=
  matched_iff check_a67a2579b4a4_4 e
example : tests check_a67a2579b4a4_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第六条（节选）　省人民政府建设行政主管部门主管本省行政区域内城市房屋产权登记工作。
分工和事项分别核对
-/
def check_ce545c71258e_6 : Rule :=
  ⟨"省人民政府建设行政主管部门", "", .inCharge, none, "本省行政区域内城市房屋产权登记工作"⟩
theorem rule_ce545c71258e_6 (e : Evidence) :
    review check_ce545c71258e_6 e = .matched ↔ confirmed check_ce545c71258e_6 e :=
  matched_iff check_ce545c71258e_6 e
example : tests check_ce545c71258e_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十条（节选）　人民法院牵头负责司法调解工作，
分工和事项分别核对
-/
def check_9f21feb486e4_10 : Rule :=
  ⟨"人民法院", "牵头", .responsible, none, "司法调解工作"⟩
theorem rule_9f21feb486e4_10 (e : Evidence) :
    review check_9f21feb486e4_10 e = .matched ↔ confirmed check_9f21feb486e4_10 e :=
  matched_iff check_9f21feb486e4_10 e
example : tests check_9f21feb486e4_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十三条（节选）　司法行政部门负责指导人民调解工作，
分工和事项分别核对
-/
def check_9f21feb486e4_13 : Rule :=
  ⟨"司法行政部门", "", .responsible, none, "指导人民调解工作"⟩
theorem rule_9f21feb486e4_13 (e : Evidence) :
    review check_9f21feb486e4_13 e = .matched ↔ confirmed check_9f21feb486e4_13 e :=
  matched_iff check_9f21feb486e4_13 e
example : tests check_9f21feb486e4_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十四条（节选）　政府法制工作机构负责行政调解的具体协调、指导，
分工和事项分别核对
-/
def check_9f21feb486e4_14 : Rule :=
  ⟨"政府法制工作机构", "", .responsible, none, "行政调解的具体协调、指导"⟩
theorem rule_9f21feb486e4_14 (e : Evidence) :
    review check_9f21feb486e4_14 e = .matched ↔ confirmed check_9f21feb486e4_14 e :=
  matched_iff check_9f21feb486e4_14 e
example : tests check_9f21feb486e4_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第六条（节选）　县级以上地方人民政府社会保障主管部门主管本行政区域内的失业保险工作。
分工和明示地域核对
-/
def check_0bf2f3cfdc27_6 : Rule :=
  ⟨"县级以上地方人民政府社会保障主管部门", "", .inCharge, (some "本行政区域内的"), "失业保险工作"⟩
theorem rule_0bf2f3cfdc27_6 (e : Evidence) :
    review check_0bf2f3cfdc27_6 e = .matched ↔ confirmed check_0bf2f3cfdc27_6 e :=
  matched_iff check_0bf2f3cfdc27_6 e
example : tests check_0bf2f3cfdc27_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十九条（节选）　工会经费审查委员会负责审查同级工会及其直属企业、事业单位的经费收支和资产管理情况，
分工和事项分别核对
-/
def check_e6a3cf3b0c02_19 : Rule :=
  ⟨"工会经费审查委员会", "", .responsible, none, "审查同级工会及其直属企业、事业单位的经费收支和资产管理情况"⟩
theorem rule_e6a3cf3b0c02_19 (e : Evidence) :
    review check_e6a3cf3b0c02_19 e = .matched ↔ confirmed check_e6a3cf3b0c02_19 e :=
  matched_iff check_e6a3cf3b0c02_19 e
example : tests check_e6a3cf3b0c02_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第四条（节选）　县级以上地方基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
分工和事项分别核对
-/
def check_e013f4ca8f2e_4 : Rule :=
  ⟨"县级以上地方基层群众自治指导监督部门", "", .responsible, none, "指导和监督农村基层群众自治工作"⟩
theorem rule_e013f4ca8f2e_4 (e : Evidence) :
    review check_e013f4ca8f2e_4 e = .matched ↔ confirmed check_e013f4ca8f2e_4 e :=
  matched_iff check_e013f4ca8f2e_4 e
example : tests check_e013f4ca8f2e_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三条（节选）　省人民政府渔业行政主管部门主管全省的渔业工作，
分工和明示地域核对
-/
def check_8324ad2d5752_3 : Rule :=
  ⟨"省人民政府渔业行政主管部门", "", .inCharge, (some "全省的"), "渔业工作"⟩
theorem rule_8324ad2d5752_3 (e : Evidence) :
    review check_8324ad2d5752_3 e = .matched ↔ confirmed check_8324ad2d5752_3 e :=
  matched_iff check_8324ad2d5752_3 e
example : tests check_8324ad2d5752_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第五条（节选）　县级以上人民政府民族事务部门主管本行政区域内的少数民族工作，
分工和明示地域核对
-/
def check_1c6b2fd5b196_5 : Rule :=
  ⟨"县级以上人民政府民族事务部门", "", .inCharge, (some "本行政区域内的"), "少数民族工作"⟩
theorem rule_1c6b2fd5b196_5 (e : Evidence) :
    review check_1c6b2fd5b196_5 e = .matched ↔ confirmed check_1c6b2fd5b196_5 e :=
  matched_iff check_1c6b2fd5b196_5 e
example : tests check_1c6b2fd5b196_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第三条（节选）　县级以上地方基层群众自治指导监督部门负责指导和监督本行政区域内的居民委员会选举工作。
分工和事项分别核对
-/
def check_0e1c11fbaba7_3 : Rule :=
  ⟨"县级以上地方基层群众自治指导监督部门", "", .responsible, none, "指导和监督本行政区域内的居民委员会选举工作"⟩
theorem rule_0e1c11fbaba7_3 (e : Evidence) :
    review check_0e1c11fbaba7_3 e = .matched ↔ confirmed check_0e1c11fbaba7_3 e :=
  matched_iff check_0e1c11fbaba7_3 e
example : tests check_0e1c11fbaba7_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第四条（节选）　县级以上地方人民政府教育督导委员会的办事机构承担教育督导委员会的日常工作，
分工和事项分别核对
-/
def check_96bc2f7f8a28_4 : Rule :=
  ⟨"县级以上地方人民政府教育督导委员会的办事机构", "", .undertake, none, "教育督导委员会的日常工作"⟩
theorem rule_96bc2f7f8a28_4 (e : Evidence) :
    review check_96bc2f7f8a28_4 e = .matched ↔ confirmed check_96bc2f7f8a28_4 e :=
  matched_iff check_96bc2f7f8a28_4 e
example : tests check_96bc2f7f8a28_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十九条（节选）　机关效能建设工作机构负责设定下一级政府的年度绩效目标和指标体系，
分工和事项分别核对
-/
def check_711703063382_19 : Rule :=
  ⟨"机关效能建设工作机构", "", .responsible, none, "设定下一级政府的年度绩效目标和指标体系"⟩
theorem rule_711703063382_19 (e : Evidence) :
    review check_711703063382_19 e = .matched ↔ confirmed check_711703063382_19 e :=
  matched_iff check_711703063382_19 e
example : tests check_711703063382_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二条（节选）　县级以上地方基层群众自治指导监督部门负责指导和监督本行政区域内的村民委员会选举工作。
分工和事项分别核对
-/
def check_ef70b5ebcc81_2 : Rule :=
  ⟨"县级以上地方基层群众自治指导监督部门", "", .responsible, none, "指导和监督本行政区域内的村民委员会选举工作"⟩
theorem rule_ef70b5ebcc81_2 (e : Evidence) :
    review check_ef70b5ebcc81_2 e = .matched ↔ confirmed check_ef70b5ebcc81_2 e :=
  matched_iff check_ef70b5ebcc81_2 e
example : tests check_ef70b5ebcc81_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第四条（节选）　村（居）民委员会协助做好农村集体经济组织修建并管理的水利工程管理、保护有关工作。
分工和事项分别核对
-/
def check_9d12f80c5e90_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好农村集体经济组织修建并管理的水利工程管理、保护有关工作"⟩
theorem rule_9d12f80c5e90_4 (e : Evidence) :
    review check_9d12f80c5e90_4 e = .matched ↔ confirmed check_9d12f80c5e90_4 e :=
  matched_iff check_9d12f80c5e90_4 e
example : tests check_9d12f80c5e90_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第十五条（节选）　设区的市人民政府水行政主管部门组织编制本行政区域内一级、二级、三级河道采砂规划，
分工和事项分别核对
-/
def check_798fa7fb70fa_15 : Rule :=
  ⟨"设区的市人民政府水行政主管部门", "", .organize, none, "编制本行政区域内一级、二级、三级河道采砂规划"⟩
theorem rule_798fa7fb70fa_15 (e : Evidence) :
    review check_798fa7fb70fa_15 e = .matched ↔ confirmed check_798fa7fb70fa_15 e :=
  matched_iff check_798fa7fb70fa_15 e
example : tests check_798fa7fb70fa_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十六条（节选）　县级以上地方人民政府负责管理地震工作的部门或者机构，
分工和事项分别核对
-/
def check_184ed64d7549_16 : Rule :=
  ⟨"县级以上地方人民政府", "", .responsible, none, "管理地震工作的部门或者机构"⟩
theorem rule_184ed64d7549_16 (e : Evidence) :
    review check_184ed64d7549_16 e = .matched ↔ confirmed check_184ed64d7549_16 e :=
  matched_iff check_184ed64d7549_16 e
example : tests check_184ed64d7549_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第七十七条（节选）　县级以上地方人民政府组织本级食品安全监督管理、农业农村、海洋与渔业、卫生等行政部门以及海关根据实际制定并实施食品安全年度监督管理计划。
分工和事项分别核对
-/
def check_13c31f72871c_77 : Rule :=
  ⟨"县级以上地方人民政府", "", .organize, none, "本级食品安全监督管理、农业农村、海洋与渔业、卫生等行政部门以及海关根据实际制定并实施食品安全年度监督管理计划"⟩
theorem rule_13c31f72871c_77 (e : Evidence) :
    review check_13c31f72871c_77 e = .matched ↔ confirmed check_13c31f72871c_77 e :=
  matched_iff check_13c31f72871c_77 e
example : tests check_13c31f72871c_77 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
