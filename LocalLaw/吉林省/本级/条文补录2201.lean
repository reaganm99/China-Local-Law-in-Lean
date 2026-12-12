import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十八条（节选）　保护区管理所需经费，由省人民政府负责解决。
办理管理主体
-/
def check_812a4f9f750c_18 : Rule := ⟨"保护区管理所需经费，", "省人民政府", .administer, "负责解决", false, false⟩
theorem rule_812a4f9f750c_18 (e : Evidence) :
    review check_812a4f9f750c_18 e = .missing ↔ gap check_812a4f9f750c_18 e :=
  gap_iff check_812a4f9f750c_18 e
example : tests check_812a4f9f750c_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第七条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_8ba98cc32898_7 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8ba98cc32898_7 (e : Evidence) :
    review check_8ba98cc32898_7 e = .missing ↔ gap check_8ba98cc32898_7 e :=
  gap_iff check_8ba98cc32898_7 e
example : tests check_8ba98cc32898_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十六条（节选）　流动人员人事档案由县级以上公共人力资源服务机构负责管理。
办理管理主体
-/
def check_e3d8dc5376ba_36 : Rule := ⟨"流动人员人事档案", "县级以上公共人力资源服务机构", .administer, "负责管理", false, false⟩
theorem rule_e3d8dc5376ba_36 (e : Evidence) :
    review check_e3d8dc5376ba_36 e = .missing ↔ gap check_e3d8dc5376ba_36 e :=
  gap_iff check_e3d8dc5376ba_36 e
example : tests check_e3d8dc5376ba_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三条（节选）　专门委员会的设立、合并、撤销及名称变更，由省人民代表大会决定。
决定审批主体
-/
def check_3f7a809d3a08_3 : Rule := ⟨"专门委员会的设立、合并、撤销及名称变更，", "省人民代表大会", .decide, "决定", false, false⟩
theorem rule_3f7a809d3a08_3 (e : Evidence) :
    review check_3f7a809d3a08_3 e = .missing ↔ gap check_3f7a809d3a08_3 e :=
  gap_iff check_3f7a809d3a08_3 e
example : tests check_3f7a809d3a08_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十六条（节选）　代表在闭会期间提出的建议、批评和意见，由省人大常委会代表工作委员会受理并及时交办。
办理管理主体
-/
def check_94d34cf9a1e6_16 : Rule := ⟨"代表在闭会期间提出的建议、批评和意见，", "省人大常委会代表工作委员会", .administer, "受理并及时交办", false, false⟩
theorem rule_94d34cf9a1e6_16 (e : Evidence) :
    review check_94d34cf9a1e6_16 e = .missing ↔ gap check_94d34cf9a1e6_16 e :=
  gap_iff check_94d34cf9a1e6_16 e
example : tests check_94d34cf9a1e6_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十八条（节选）　涉及两个以上机关、组织会同办理的代表建议、批评和意见，由省人大常委会代表工作委员会确定主办单位及协办单位；
决定审批主体
-/
def check_94d34cf9a1e6_18 : Rule := ⟨"涉及两个以上机关、组织会同办理的代表建议、批评和意见，", "省人大常委会代表工作委员会", .decide, "确定主办单位及协办单位", false, false⟩
theorem rule_94d34cf9a1e6_18 (e : Evidence) :
    review check_94d34cf9a1e6_18 e = .missing ↔ gap check_94d34cf9a1e6_18 e :=
  gap_iff check_94d34cf9a1e6_18 e
example : tests check_94d34cf9a1e6_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十三条（节选）　具体工作由省人大常委会代表工作委员会负责。
办理管理主体
-/
def check_94d34cf9a1e6_33 : Rule := ⟨"具体工作", "省人大常委会代表工作委员会", .administer, "负责", false, false⟩
theorem rule_94d34cf9a1e6_33 (e : Evidence) :
    review check_94d34cf9a1e6_33 e = .missing ↔ gap check_94d34cf9a1e6_33 e :=
  gap_iff check_94d34cf9a1e6_33 e
example : tests check_94d34cf9a1e6_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十二条（节选）　如果会议期间不能查清，由主任会议决定暂不交付表决；
决定审批主体
-/
def check_9dd387639822_32 : Rule := ⟨"如果会议期间不能查清，", "主任会议", .decide, "决定暂不交付表决", false, false⟩
theorem rule_9dd387639822_32 (e : Evidence) :
    review check_9dd387639822_32 e = .missing ↔ gap check_9dd387639822_32 e :=
  gap_iff check_9dd387639822_32 e
example : tests check_9dd387639822_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十八条（节选）　省人大常委会组成人员和省人大专门委员会组成人员的省人大代表职务被罢免的，所担任的省人大常委会和省人大专门委员会的职务相应撤销，由省人大常委会公告。
公告发布主体
-/
def check_9dd387639822_38 : Rule := ⟨"省人大常委会组成人员和省人大专门委员会组成人员的省人大代表职务被罢免的，所担任的省人大常委会和省人大专门委员会的职务相应撤销，", "省人大常委会", .publish, "公告", false, false⟩
theorem rule_9dd387639822_38 (e : Evidence) :
    review check_9dd387639822_38 e = .missing ↔ gap check_9dd387639822_38 e :=
  gap_iff check_9dd387639822_38 e
example : tests check_9dd387639822_38 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第七条（节选）　会议日程由主任会议决定。
决定审批主体
-/
def check_f38deb8c9401_7 : Rule := ⟨"会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_f38deb8c9401_7 (e : Evidence) :
    review check_f38deb8c9401_7 e = .missing ↔ gap check_f38deb8c9401_7 e :=
  gap_iff check_f38deb8c9401_7 e
example : tests check_f38deb8c9401_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四十三条（节选）　常务委员会通过的地方性法规，关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_f38deb8c9401_43 : Rule := ⟨"常务委员会通过的地方性法规，关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_f38deb8c9401_43 (e : Evidence) :
    review check_f38deb8c9401_43 e = .missing ↔ gap check_f38deb8c9401_43 e :=
  gap_iff check_f38deb8c9401_43 e
example : tests check_f38deb8c9401_43 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五条（节选）　省人民代表大会会议于每年第一季度举行，会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_d63fdf5fb53d_5 : Rule := ⟨"省人民代表大会会议于每年第一季度举行，会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_d63fdf5fb53d_5 (e : Evidence) :
    review check_d63fdf5fb53d_5 e = .missing ↔ gap check_d63fdf5fb53d_5 e :=
  gap_iff check_d63fdf5fb53d_5 e
example : tests check_d63fdf5fb53d_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十一条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_d63fdf5fb53d_21 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_d63fdf5fb53d_21 (e : Evidence) :
    review check_d63fdf5fb53d_21 e = .missing ↔ gap check_d63fdf5fb53d_21 e :=
  gap_iff check_d63fdf5fb53d_21 e
example : tests check_d63fdf5fb53d_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十七条（节选）　省人民代表大会全体会议听取省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院的工作报告后，由各代表团审议。
决定审批主体
-/
def check_d63fdf5fb53d_37 : Rule := ⟨"省人民代表大会全体会议听取省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院的工作报告后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_d63fdf5fb53d_37 (e : Evidence) :
    review check_d63fdf5fb53d_37 e = .missing ↔ gap check_d63fdf5fb53d_37 e :=
  gap_iff check_d63fdf5fb53d_37 e
example : tests check_d63fdf5fb53d_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十五条（节选）　职工方协商代表由区域性、行业性工会组织确定，
组织实施主体
-/
def check_044effc70ce4_45 : Rule := ⟨"职工方协商代表", "区域性、行业性工会", .organize, "组织确定", false, false⟩
theorem rule_044effc70ce4_45 (e : Evidence) :
    review check_044effc70ce4_45 e = .missing ↔ gap check_044effc70ce4_45 e :=
  gap_iff check_044effc70ce4_45 e
example : tests check_044effc70ce4_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第五十一条（节选）　具体办法由省营商环境建设主管部门制定并向社会公布。
制定编制主体
-/
def check_f3f86511181f_51 : Rule := ⟨"具体办法", "省营商环境建设主管部门", .prepare, "制定并向社会公布", false, false⟩
theorem rule_f3f86511181f_51 (e : Evidence) :
    review check_f3f86511181f_51 e = .missing ↔ gap check_f3f86511181f_51 e :=
  gap_iff check_f3f86511181f_51 e
example : tests check_f3f86511181f_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第九条（节选）　保健用品生产企业卫生规范由省人民政府卫生主管部门制定。
制定编制主体
-/
def check_ab354f853351_9 : Rule := ⟨"保健用品生产企业卫生规范", "省人民政府卫生主管部门", .prepare, "制定", false, false⟩
theorem rule_ab354f853351_9 (e : Evidence) :
    review check_ab354f853351_9 e = .missing ↔ gap check_ab354f853351_9 e :=
  gap_iff check_ab354f853351_9 e
example : tests check_ab354f853351_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第十条（节选）　保健用品地方标准由省人民政府卫生主管部门组织草拟，
组织实施主体
-/
def check_ab354f853351_10 : Rule := ⟨"保健用品地方标准", "省人民政府卫生主管部门", .organize, "组织草拟", false, false⟩
theorem rule_ab354f853351_10 (e : Evidence) :
    review check_ab354f853351_10 e = .missing ↔ gap check_ab354f853351_10 e :=
  gap_iff check_ab354f853351_10 e
example : tests check_ab354f853351_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第二十一条（节选）　吉林省保健用品标签说明书规定由省人民政府卫生主管部门制定。
制定编制主体
-/
def check_ab354f853351_21 : Rule := ⟨"吉林省保健用品标签说明书规定", "省人民政府卫生主管部门", .prepare, "制定", false, false⟩
theorem rule_ab354f853351_21 (e : Evidence) :
    review check_ab354f853351_21 e = .missing ↔ gap check_ab354f853351_21 e :=
  gap_iff check_ab354f853351_21 e
example : tests check_ab354f853351_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第三十二条（节选）　生产企业负责召回产品，对库存产品，由县级以上人民政府卫生主管部门监督销毁。
办理管理主体
-/
def check_ab354f853351_32 : Rule := ⟨"生产企业负责召回产品，对库存产品，", "县级以上人民政府卫生主管部门", .administer, "监督销毁", false, false⟩
theorem rule_ab354f853351_32 (e : Evidence) :
    review check_ab354f853351_32 e = .missing ↔ gap check_ab354f853351_32 e :=
  gap_iff check_ab354f853351_32 e
example : tests check_ab354f853351_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十四条（节选）　设施管理的具体办法，由县级以上人民政府体育主管部门制定。
制定编制主体
-/
def check_1924b68527be_34 : Rule := ⟨"设施管理的具体办法，", "县级以上人民政府体育主管部门", .prepare, "制定", false, false⟩
theorem rule_1924b68527be_34 (e : Evidence) :
    review check_1924b68527be_34 e = .missing ↔ gap check_1924b68527be_34 e :=
  gap_iff check_1924b68527be_34 e
example : tests check_1924b68527be_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十二条（节选）　公证协会是社会团体法人，其章程由会员代表大会制定，
制定编制主体
-/
def check_250f28f7f8c9_42 : Rule := ⟨"公证协会是社会团体法人，其章程", "会员代表大会", .prepare, "制定", false, false⟩
theorem rule_250f28f7f8c9_42 (e : Evidence) :
    review check_250f28f7f8c9_42 e = .missing ↔ gap check_250f28f7f8c9_42 e :=
  gap_iff check_250f28f7f8c9_42 e
example : tests check_250f28f7f8c9_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十七条（节选）　公路建设用地由县级以上人民政府提供，
办理管理主体
-/
def check_7a7bb120f123_17 : Rule := ⟨"公路建设用地", "县级以上人民政府", .administer, "提供", false, false⟩
theorem rule_7a7bb120f123_17 (e : Evidence) :
    review check_7a7bb120f123_17 e = .missing ↔ gap check_7a7bb120f123_17 e :=
  gap_iff check_7a7bb120f123_17 e
example : tests check_7a7bb120f123_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十六条（节选）　养护公路临时使用的作业用地以及所需要的砂石、土料、用水，由县级和乡级人民政府负责落实，
办理管理主体
-/
def check_7a7bb120f123_36 : Rule := ⟨"养护公路临时使用的作业用地以及所需要的砂石、土料、用水，", "县级和乡级人民政府", .administer, "负责落实", false, false⟩
theorem rule_7a7bb120f123_36 (e : Evidence) :
    review check_7a7bb120f123_36 e = .missing ↔ gap check_7a7bb120f123_36 e :=
  gap_iff check_7a7bb120f123_36 e
example : tests check_7a7bb120f123_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十四条（节选）　入伍前是非农业户口的义务兵服现役期间，其家属的优待标准不低于当地平均生活水平，具体优待办法由省人民政府制定。
制定编制主体
-/
def check_d11e8bc92dbf_14 : Rule := ⟨"入伍前是非农业户口的义务兵服现役期间，其家属的优待标准不低于当地平均生活水平，具体优待办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d11e8bc92dbf_14 (e : Evidence) :
    review check_d11e8bc92dbf_14 e = .missing ↔ gap check_d11e8bc92dbf_14 e :=
  gap_iff check_d11e8bc92dbf_14 e
example : tests check_d11e8bc92dbf_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第二十九条（节选）　农村集中供水工程水价由县级人民政府价格主管部门核定。
决定审批主体
-/
def check_14a4fb4679e8_29 : Rule := ⟨"农村集中供水工程水价", "县级人民政府价格主管部门", .decide, "核定", false, false⟩
theorem rule_14a4fb4679e8_29 (e : Evidence) :
    review check_14a4fb4679e8_29 e = .missing ↔ gap check_14a4fb4679e8_29 e :=
  gap_iff check_14a4fb4679e8_29 e
example : tests check_14a4fb4679e8_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十八条（节选）　农村公路省级补助资金的标准及拨付比例，由省人民政府财政、交通运输主管部门制定。
制定编制主体
-/
def check_2bc483dbde76_28 : Rule := ⟨"农村公路省级补助资金的标准及拨付比例，", "省人民政府财政、交通运输主管部门", .prepare, "制定", false, false⟩
theorem rule_2bc483dbde76_28 (e : Evidence) :
    review check_2bc483dbde76_28 e = .missing ↔ gap check_2bc483dbde76_28 e :=
  gap_iff check_2bc483dbde76_28 e
example : tests check_2bc483dbde76_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十一条（节选）　其收取的承包费，由乡（镇）农村经济管理机构管理，
办理管理主体
-/
def check_a225ee1f527c_21 : Rule := ⟨"其收取的承包费，", "乡（镇）农村经济管理机构", .administer, "管理", false, false⟩
theorem rule_a225ee1f527c_21 (e : Evidence) :
    review check_a225ee1f527c_21 e = .missing ↔ gap check_a225ee1f527c_21 e :=
  gap_iff check_a225ee1f527c_21 e
example : tests check_a225ee1f527c_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十九条（节选）　新建、改建、扩建农村水利工程规划和设计，由县级以上人民政府水行政主管部门审批。
决定审批主体
-/
def check_0499cfb75e65_19 : Rule := ⟨"新建、改建、扩建农村水利工程规划和设计，", "县级以上人民政府水行政主管部门", .decide, "审批", false, false⟩
theorem rule_0499cfb75e65_19 (e : Evidence) :
    review check_0499cfb75e65_19 e = .missing ↔ gap check_0499cfb75e65_19 e :=
  gap_iff check_0499cfb75e65_19 e
example : tests check_0499cfb75e65_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十五条（节选）　国家投资为主兴建的农村水利工程由各级农村水利管理机构管理；
办理管理主体
-/
def check_0499cfb75e65_25 : Rule := ⟨"国家投资为主兴建的农村水利工程", "各级农村水利管理机构", .administer, "管理", false, false⟩
theorem rule_0499cfb75e65_25 (e : Evidence) :
    review check_0499cfb75e65_25 e = .missing ↔ gap check_0499cfb75e65_25 e :=
  gap_iff check_0499cfb75e65_25 e
example : tests check_0499cfb75e65_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十六条（节选）　国家管理的农村水利工程水费标准由省人民政府制定。
制定编制主体
-/
def check_0499cfb75e65_26 : Rule := ⟨"国家管理的农村水利工程水费标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_0499cfb75e65_26 (e : Evidence) :
    review check_0499cfb75e65_26 e = .missing ↔ gap check_0499cfb75e65_26 e :=
  gap_iff check_0499cfb75e65_26 e
example : tests check_0499cfb75e65_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第八条（节选）　劳动用工信息申报备案具体办法由省劳动保障主管部门制定。
制定编制主体
-/
def check_3d8c3a79e706_8 : Rule := ⟨"劳动用工信息申报备案具体办法", "省劳动保障主管部门", .prepare, "制定", false, false⟩
theorem rule_3d8c3a79e706_8 (e : Evidence) :
    review check_3d8c3a79e706_8 e = .missing ↔ gap check_3d8c3a79e706_8 e :=
  gap_iff check_3d8c3a79e706_8 e
example : tests check_3d8c3a79e706_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十四条（节选）　县级的人民代表大会代表的具体名额，由省人民代表大会常务委员会依法确定，
决定审批主体
-/
def check_b609e7393bec_14 : Rule := ⟨"县级的人民代表大会代表的具体名额，", "省人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_b609e7393bec_14 (e : Evidence) :
    review check_b609e7393bec_14 e = .missing ↔ gap check_b609e7393bec_14 e :=
  gap_iff check_b609e7393bec_14 e
example : tests check_b609e7393bec_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十三条（节选）　两个以上的制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
办理管理主体
-/
def check_cb0b626188a9_13 : Rule := ⟨"两个以上的制定机关联合制定的规范性文件，", "牵头制定机关", .administer, "负责报送备案", false, false⟩
theorem rule_cb0b626188a9_13 (e : Evidence) :
    review check_cb0b626188a9_13 e = .missing ↔ gap check_cb0b626188a9_13 e :=
  gap_iff check_cb0b626188a9_13 e
example : tests check_cb0b626188a9_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十八条（节选）　监察人员的回避，由土地行政主管部门决定。
决定审批主体
-/
def check_f912aa76fab2_18 : Rule := ⟨"监察人员的回避，", "土地行政主管部门", .decide, "决定", false, false⟩
theorem rule_f912aa76fab2_18 (e : Evidence) :
    review check_f912aa76fab2_18 e = .missing ↔ gap check_f912aa76fab2_18 e :=
  gap_iff check_f912aa76fab2_18 e
example : tests check_f912aa76fab2_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第七条（节选）　在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位和个人，由人民政府给予奖励。
办理管理主体
-/
def check_818527fe48c0_7 : Rule := ⟨"在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位和个人，", "人民政府", .administer, "给予奖励", false, false⟩
theorem rule_818527fe48c0_7 (e : Evidence) :
    review check_818527fe48c0_7 e = .missing ↔ gap check_818527fe48c0_7 e :=
  gap_iff check_818527fe48c0_7 e
example : tests check_818527fe48c0_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第十条（节选）　省国土空间总体规划由省人民政府组织编制，
组织实施主体
-/
def check_818527fe48c0_10 : Rule := ⟨"省国土空间总体规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_818527fe48c0_10 (e : Evidence) :
    review check_818527fe48c0_10 e = .missing ↔ gap check_818527fe48c0_10 e :=
  gap_iff check_818527fe48c0_10 e
example : tests check_818527fe48c0_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第十一条（节选）　其他涉及空间利用的某一领域专项规划，由行业主管部门组织编制，
组织实施主体
-/
def check_818527fe48c0_11 : Rule := ⟨"其他涉及空间利用的某一领域专项规划，", "行业主管部门", .organize, "组织编制", false, false⟩
theorem rule_818527fe48c0_11 (e : Evidence) :
    review check_818527fe48c0_11 e = .missing ↔ gap check_818527fe48c0_11 e :=
  gap_iff check_818527fe48c0_11 e
example : tests check_818527fe48c0_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第十二条（节选）　城镇开发边界内的国土空间详细规划，由设区的市、县（市）人民政府自然资源主管部门组织编制，
组织实施主体
-/
def check_818527fe48c0_12 : Rule := ⟨"城镇开发边界内的国土空间详细规划，", "设区的市、县（市）人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_818527fe48c0_12 (e : Evidence) :
    review check_818527fe48c0_12 e = .missing ↔ gap check_818527fe48c0_12 e :=
  gap_iff check_818527fe48c0_12 e
example : tests check_818527fe48c0_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十一条（节选）　耕地开垦费由县级以上人民政府自然资源主管部门负责收取，
办理管理主体
-/
def check_818527fe48c0_21 : Rule := ⟨"耕地开垦费", "县级以上人民政府自然资源主管部门", .administer, "负责收取", false, false⟩
theorem rule_818527fe48c0_21 (e : Evidence) :
    review check_818527fe48c0_21 e = .missing ↔ gap check_818527fe48c0_21 e :=
  gap_iff check_818527fe48c0_21 e
example : tests check_818527fe48c0_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十六条（节选）　宅基地面积由省人民政府确定。
决定审批主体
-/
def check_818527fe48c0_46 : Rule := ⟨"宅基地面积", "省人民政府", .decide, "确定", false, false⟩
theorem rule_818527fe48c0_46 (e : Evidence) :
    review check_818527fe48c0_46 e = .missing ↔ gap check_818527fe48c0_46 e :=
  gap_iff check_818527fe48c0_46 e
example : tests check_818527fe48c0_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十五条（节选）　省人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_cd18224d19e5_25 : Rule := ⟨"省人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_cd18224d19e5_25 (e : Evidence) :
    review check_cd18224d19e5_25 e = .missing ↔ gap check_cd18224d19e5_25 e :=
  gap_iff check_cd18224d19e5_25 e
example : tests check_cd18224d19e5_25 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十九条（节选）　经常务委员会会议二次审议后的法规案，仍有重大问题需要进一步研究的，由主任会议决定提请以后的常务委员会会议继续审议后交付表决。
决定审批主体
-/
def check_cd18224d19e5_29 : Rule := ⟨"经常务委员会会议二次审议后的法规案，仍有重大问题需要进一步研究的，", "主任会议", .decide, "决定提请以后的常务委员会会议继续审议后交付表决", false, false⟩
theorem rule_cd18224d19e5_29 (e : Evidence) :
    review check_cd18224d19e5_29 e = .missing ↔ gap check_cd18224d19e5_29 e :=
  gap_iff check_cd18224d19e5_29 e
example : tests check_cd18224d19e5_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十六条（节选）　常务委员会通过的地方性法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_cd18224d19e5_46 : Rule := ⟨"常务委员会通过的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_cd18224d19e5_46 (e : Evidence) :
    review check_cd18224d19e5_46 e = .missing ↔ gap check_cd18224d19e5_46 e :=
  gap_iff check_cd18224d19e5_46 e
example : tests check_cd18224d19e5_46 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十一条（节选）　报请批准的地方性法规，由省人民代表大会常务委员会主任会议决定列入省人民代表大会常务委员会会议议程。
决定审批主体
-/
def check_cd18224d19e5_51 : Rule := ⟨"报请批准的地方性法规，", "省人民代表大会常务委员会主任会议", .decide, "决定列入省人民代表大会常务委员会会议议程", false, false⟩
theorem rule_cd18224d19e5_51 (e : Evidence) :
    review check_cd18224d19e5_51 e = .missing ↔ gap check_cd18224d19e5_51 e :=
  gap_iff check_cd18224d19e5_51 e
example : tests check_cd18224d19e5_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_cd18224d19e5_60 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_cd18224d19e5_60 (e : Evidence) :
    review check_cd18224d19e5_60 e = .missing ↔ gap check_cd18224d19e5_60 e :=
  gap_iff check_cd18224d19e5_60 e
example : tests check_cd18224d19e5_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十九条（节选）　地方铁路和国家铁路、省际地方铁路的衔接与合作事宜，以及铁路联运、铁路与其他运输方式联运事宜，由省人民政府地方铁路主管部门与有关部门负责协调。
办理管理主体
-/
def check_3e23d8a78fae_19 : Rule := ⟨"地方铁路和国家铁路、省际地方铁路的衔接与合作事宜，以及铁路联运、铁路与其他运输方式联运事宜，", "省人民政府地方铁路主管部门与有关部门", .administer, "负责协调", false, false⟩
theorem rule_3e23d8a78fae_19 (e : Evidence) :
    review check_3e23d8a78fae_19 e = .missing ↔ gap check_3e23d8a78fae_19 e :=
  gap_iff check_3e23d8a78fae_19 e
example : tests check_3e23d8a78fae_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十条（节选）　在地质灾害防治工作中做出突出贡献的单位和个人，由人民政府给予奖励。
办理管理主体
-/
def check_2d8205710ad5_10 : Rule := ⟨"在地质灾害防治工作中做出突出贡献的单位和个人，", "人民政府", .administer, "给予奖励", false, false⟩
theorem rule_2d8205710ad5_10 (e : Evidence) :
    review check_2d8205710ad5_10 e = .missing ↔ gap check_2d8205710ad5_10 e :=
  gap_iff check_2d8205710ad5_10 e
example : tests check_2d8205710ad5_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三十九条（节选）　因工程建设等人为活动引发的地质灾害，由责任单位承担治理责任。
办理管理主体
-/
def check_2d8205710ad5_39 : Rule := ⟨"因工程建设等人为活动引发的地质灾害，", "责任单位", .administer, "承担治理责任", false, false⟩
theorem rule_2d8205710ad5_39 (e : Evidence) :
    review check_2d8205710ad5_39 e = .missing ↔ gap check_2d8205710ad5_39 e :=
  gap_iff check_2d8205710ad5_39 e
example : tests check_2d8205710ad5_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第四十条（节选）　国家出资的地质灾害治理工程设计，由省人民政府国土资源主管部门审核。
决定审批主体
-/
def check_2d8205710ad5_40 : Rule := ⟨"国家出资的地质灾害治理工程设计，", "省人民政府国土资源主管部门", .decide, "审核", false, false⟩
theorem rule_2d8205710ad5_40 (e : Evidence) :
    review check_2d8205710ad5_40 e = .missing ↔ gap check_2d8205710ad5_40 e :=
  gap_iff check_2d8205710ad5_40 e
example : tests check_2d8205710ad5_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第四十二条（节选）　政府出资的地质灾害治理工程竣工后，由县级以上地方人民政府国土资源主管部门组织竣工验收。
组织实施主体
-/
def check_2d8205710ad5_42 : Rule := ⟨"政府出资的地质灾害治理工程竣工后，", "县级以上地方人民政府国土资源主管部门", .organize, "组织竣工验收", false, false⟩
theorem rule_2d8205710ad5_42 (e : Evidence) :
    review check_2d8205710ad5_42 e = .missing ↔ gap check_2d8205710ad5_42 e :=
  gap_iff check_2d8205710ad5_42 e
example : tests check_2d8205710ad5_42 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十七条（节选）　延边朝鲜族自治州城镇体系规划由州人民政府报省人民政府审批。
决定审批主体
-/
def check_65f2c8c814b3_17 : Rule := ⟨"延边朝鲜族自治州城镇体系规划", "州人民政府报省人民政府", .decide, "审批", false, false⟩
theorem rule_65f2c8c814b3_17 (e : Evidence) :
    review check_65f2c8c814b3_17 e = .missing ↔ gap check_65f2c8c814b3_17 e :=
  gap_iff check_65f2c8c814b3_17 e
example : tests check_65f2c8c814b3_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十八条（节选）　其他设区城市的城市总体规划，由城市人民政府报省人民政府审批。
决定审批主体
-/
def check_65f2c8c814b3_18 : Rule := ⟨"其他设区城市的城市总体规划，", "城市人民政府报省人民政府", .decide, "审批", false, false⟩
theorem rule_65f2c8c814b3_18 (e : Evidence) :
    review check_65f2c8c814b3_18 e = .missing ↔ gap check_65f2c8c814b3_18 e :=
  gap_iff check_65f2c8c814b3_18 e
example : tests check_65f2c8c814b3_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十九条（节选）　县人民政府所在地的镇总体规划由县人民政府组织编制，
组织实施主体
-/
def check_65f2c8c814b3_19 : Rule := ⟨"县人民政府所在地的镇总体规划", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_65f2c8c814b3_19 (e : Evidence) :
    review check_65f2c8c814b3_19 e = .missing ↔ gap check_65f2c8c814b3_19 e :=
  gap_iff check_65f2c8c814b3_19 e
example : tests check_65f2c8c814b3_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十四条（节选）　采暖的使用面积计算规程，由省建设行政主管部门制定。
制定编制主体
-/
def check_1e8b5130c80e_24 : Rule := ⟨"采暖的使用面积计算规程，", "省建设行政主管部门", .prepare, "制定", false, false⟩
theorem rule_1e8b5130c80e_24 (e : Evidence) :
    review check_1e8b5130c80e_24 e = .missing ↔ gap check_1e8b5130c80e_24 e :=
  gap_iff check_1e8b5130c80e_24 e
example : tests check_1e8b5130c80e_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第七十条（节选）　城市公共客运经营者和从业人员已经不具备经营许可条件的，由城市交通运输主管部门责令限期改正；
责令改正主体
-/
def check_4f7b9d5e80c3_70 : Rule := ⟨"城市公共客运经营者和从业人员已经不具备经营许可条件的，", "城市交通运输主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_4f7b9d5e80c3_70 (e : Evidence) :
    review check_4f7b9d5e80c3_70 e = .missing ↔ gap check_4f7b9d5e80c3_70 e :=
  gap_iff check_4f7b9d5e80c3_70 e
example : tests check_4f7b9d5e80c3_70 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十条（节选）　建筑垃圾处置收费标准由市（州）、县（市）人民政府确定。
决定审批主体
-/
def check_fc175734a1ee_40 : Rule := ⟨"建筑垃圾处置收费标准", "市（州）、县（市）人民政府", .decide, "确定", false, false⟩
theorem rule_fc175734a1ee_40 (e : Evidence) :
    review check_fc175734a1ee_40 e = .missing ↔ gap check_fc175734a1ee_40 e :=
  gap_iff check_fc175734a1ee_40 e
example : tests check_fc175734a1ee_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十五条（节选）　生活垃圾和未接入污水处理系统的粪便，由城市市容和环境卫生主管部门统一组织收集、清运。
组织实施主体
-/
def check_fc175734a1ee_45 : Rule := ⟨"生活垃圾和未接入污水处理系统的粪便，", "城市市容和环境卫生主管部门", .organize, "统一组织收集、清运", false, false⟩
theorem rule_fc175734a1ee_45 (e : Evidence) :
    review check_fc175734a1ee_45 e = .missing ↔ gap check_fc175734a1ee_45 e :=
  gap_iff check_fc175734a1ee_45 e
example : tests check_fc175734a1ee_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十七条（节选）　城镇饮用水水源地的年度取水计划由水行政主管部门制定并下达。
制定编制主体
-/
def check_38d11e89674b_37 : Rule := ⟨"城镇饮用水水源地的年度取水计划", "水行政主管部门", .prepare, "制定并下达", false, false⟩
theorem rule_38d11e89674b_37 (e : Evidence) :
    review check_38d11e89674b_37 e = .missing ↔ gap check_38d11e89674b_37 e :=
  gap_iff check_38d11e89674b_37 e
example : tests check_38d11e89674b_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第四十六条（节选）　学前教育机构从业人员的工资、福利待遇和社会保险等由学前教育机构依法办理。
办理管理主体
-/
def check_fa9cb7ce2361_46 : Rule := ⟨"学前教育机构从业人员的工资、福利待遇和社会保险等", "学前教育机构", .administer, "办理", true, false⟩
theorem rule_fa9cb7ce2361_46 (e : Evidence) :
    review check_fa9cb7ce2361_46 e = .missing ↔ gap check_fa9cb7ce2361_46 e :=
  gap_iff check_fa9cb7ce2361_46 e
example : tests check_fa9cb7ce2361_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十五条（节选）　本省寺观教堂与其他固定宗教活动处所的区分标准，由省宗教事务部门制定，
制定编制主体
-/
def check_60fdad97aa85_15 : Rule := ⟨"本省寺观教堂与其他固定宗教活动处所的区分标准，", "省宗教事务部门", .prepare, "制定", false, false⟩
theorem rule_60fdad97aa85_15 (e : Evidence) :
    review check_60fdad97aa85_15 e = .missing ↔ gap check_60fdad97aa85_15 e :=
  gap_iff check_60fdad97aa85_15 e
example : tests check_60fdad97aa85_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十九条（节选）　扩建、异地重建寺观教堂，由宗教活动场所向其登记管理机关提出申请，
制定编制主体
-/
def check_60fdad97aa85_19 : Rule := ⟨"扩建、异地重建寺观教堂，", "宗教活动场所向其登记管理机关", .prepare, "提出申请", false, false⟩
theorem rule_60fdad97aa85_19 (e : Evidence) :
    review check_60fdad97aa85_19 e = .missing ↔ gap check_60fdad97aa85_19 e :=
  gap_iff check_60fdad97aa85_19 e
example : tests check_60fdad97aa85_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十五条（节选）　外国人在寺观教堂举行集体宗教活动和外国人集体宗教活动临时地点由县（市、区）以上宗教事务部门负责管理。
办理管理主体
-/
def check_60fdad97aa85_35 : Rule := ⟨"外国人在寺观教堂举行集体宗教活动和外国人集体宗教活动临时地点", "县（市、区）以上宗教事务部门", .administer, "负责管理", false, false⟩
theorem rule_60fdad97aa85_35 (e : Evidence) :
    review check_60fdad97aa85_35 e = .missing ↔ gap check_60fdad97aa85_35 e :=
  gap_iff check_60fdad97aa85_35 e
example : tests check_60fdad97aa85_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十五条（节选）　人民政府、人民法院和人民检察院提出的撤职案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_8c311be551e7_65 : Rule := ⟨"人民政府、人民法院和人民检察院提出的撤职案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_8c311be551e7_65 (e : Evidence) :
    review check_8c311be551e7_65 e = .missing ↔ gap check_8c311be551e7_65 e :=
  gap_iff check_8c311be551e7_65 e
example : tests check_8c311be551e7_65 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十二条（节选）　村民委员会不依照法律、法规的规定履行法定义务的，由乡、民族乡、镇的人民政府责令改正。
责令改正主体
-/
def check_0b03233960e6_32 : Rule := ⟨"村民委员会不依照法律、法规的规定履行法定义务的，", "乡、民族乡、镇的人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_0b03233960e6_32 (e : Evidence) :
    review check_0b03233960e6_32 e = .missing ↔ gap check_0b03233960e6_32 e :=
  gap_iff check_0b03233960e6_32 e
example : tests check_0b03233960e6_32 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十三条（节选）　乡、民族乡、镇的人民政府干预依法属于村民自治范围事项的，由上一级人民政府责令改正。
责令改正主体
-/
def check_0b03233960e6_33 : Rule := ⟨"乡、民族乡、镇的人民政府干预依法属于村民自治范围事项的，", "上一级人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_0b03233960e6_33 (e : Evidence) :
    review check_0b03233960e6_33 e = .missing ↔ gap check_0b03233960e6_33 e :=
  gap_iff check_0b03233960e6_33 e
example : tests check_0b03233960e6_33 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第八条（节选）　治涝、灌溉、航运、供水、水力发电、防沙治沙、水资源保护、渔业、污水治理、节约用水、中水利用、雨（洪）水利用等专业规划由县级以上人民政府有关部门编制，
制定编制主体
-/
def check_417957edae3a_8 : Rule := ⟨"治涝、灌溉、航运、供水、水力发电、防沙治沙、水资源保护、渔业、污水治理、节约用水、中水利用、雨（洪）水利用等专业规划", "县级以上人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_417957edae3a_8 (e : Evidence) :
    review check_417957edae3a_8 e = .missing ↔ gap check_417957edae3a_8 e :=
  gap_iff check_417957edae3a_8 e
example : tests check_417957edae3a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十二条（节选）　水工程管理和保护范围与依法划定的其他保护范围发生冲突的，由有关行政主管部门提出意见，
制定编制主体
-/
def check_417957edae3a_22 : Rule := ⟨"水工程管理和保护范围与依法划定的其他保护范围发生冲突的，", "有关行政主管部门", .prepare, "提出意见", false, false⟩
theorem rule_417957edae3a_22 (e : Evidence) :
    review check_417957edae3a_22 e = .missing ↔ gap check_417957edae3a_22 e :=
  gap_iff check_417957edae3a_22 e
example : tests check_417957edae3a_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十四条（节选）　跨市（州）水量分配方案和旱情紧急情况下的水量调度预案，由省人民政府水行政主管部门商有关市（州）人民政府制订，
制定编制主体
-/
def check_417957edae3a_24 : Rule := ⟨"跨市（州）水量分配方案和旱情紧急情况下的水量调度预案，", "省人民政府水行政主管部门商有关市（州）人民政府", .prepare, "制订", false, false⟩
theorem rule_417957edae3a_24 (e : Evidence) :
    review check_417957edae3a_24 e = .missing ↔ gap check_417957edae3a_24 e :=
  gap_iff check_417957edae3a_24 e
example : tests check_417957edae3a_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十一条（节选）　矿山安全监察员由省劳动行政部门考核任命，
办理管理主体
-/
def check_6661b50fcd3a_31 : Rule := ⟨"矿山安全监察员", "省劳动行政部门", .administer, "考核任命", false, false⟩
theorem rule_6661b50fcd3a_31 (e : Evidence) :
    review check_6661b50fcd3a_31 e = .missing ↔ gap check_6661b50fcd3a_31 e :=
  gap_iff check_6661b50fcd3a_31 e
example : tests check_6661b50fcd3a_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十八条（节选）　矿山企业、个体采矿者招用未成年人从事井下劳动或分配女职工从事井下劳动的，由劳动行政部门责令改正，
责令改正主体
-/
def check_6661b50fcd3a_48 : Rule := ⟨"矿山企业、个体采矿者招用未成年人从事井下劳动或分配女职工从事井下劳动的，", "劳动行政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_6661b50fcd3a_48 (e : Evidence) :
    review check_6661b50fcd3a_48 e = .missing ↔ gap check_6661b50fcd3a_48 e :=
  gap_iff check_6661b50fcd3a_48 e
example : tests check_6661b50fcd3a_48 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第十四条（节选）　具体降分办法由省人民政府另行规定。
制定编制主体
-/
def check_6fad89b6f5e2_14 : Rule := ⟨"具体降分办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_6fad89b6f5e2_14 (e : Evidence) :
    review check_6fad89b6f5e2_14 e = .missing ↔ gap check_6fad89b6f5e2_14 e :=
  gap_iff check_6fad89b6f5e2_14 e
example : tests check_6fad89b6f5e2_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第二十二条（节选）　少数民族学校跨行政区域招生的办学经费，由上一级教育行政部门负责协调，
办理管理主体
-/
def check_6fad89b6f5e2_22 : Rule := ⟨"少数民族学校跨行政区域招生的办学经费，", "上一级教育行政部门", .administer, "负责协调", false, false⟩
theorem rule_6fad89b6f5e2_22 (e : Evidence) :
    review check_6fad89b6f5e2_22 e = .missing ↔ gap check_6fad89b6f5e2_22 e :=
  gap_iff check_6fad89b6f5e2_22 e
example : tests check_6fad89b6f5e2_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十条（节选）　迁建所需费用由造成广播电视设施迁建的单位承担。
办理管理主体
-/
def check_68763c07e918_10 : Rule := ⟨"迁建所需费用", "造成广播电视设施迁建的单位", .administer, "承担", false, false⟩
theorem rule_68763c07e918_10 (e : Evidence) :
    review check_68763c07e918_10 e = .missing ↔ gap check_68763c07e918_10 e :=
  gap_iff check_68763c07e918_10 e
example : tests check_68763c07e918_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十六条（节选）　房屋市政工程的工程质量与安全生产的监督管理工作，由工程项目所在地的县级以上人民政府住房和城乡建设主管部门负责。
办理管理主体
-/
def check_251b2e9bf458_16 : Rule := ⟨"房屋市政工程的工程质量与安全生产的监督管理工作，", "工程项目所在地的县级以上人民政府住房和城乡建设主管部门", .administer, "负责", false, false⟩
theorem rule_251b2e9bf458_16 (e : Evidence) :
    review check_251b2e9bf458_16 e = .missing ↔ gap check_251b2e9bf458_16 e :=
  gap_iff check_251b2e9bf458_16 e
example : tests check_251b2e9bf458_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十五条（节选）　对影响公共利益、公众安全的大型房屋建筑和市政基础设施工程项目的施工图，超出本省施工图审查机构资质范围的，由项目所在地市（州）人民政府住房和城乡建设主管部门组织具备相应资质的施工图审查机构进行审查。
组织实施主体
-/
def check_35b941641280_25 : Rule := ⟨"对影响公共利益、公众安全的大型房屋建筑和市政基础设施工程项目的施工图，超出本省施工图审查机构资质范围的，", "项目所在地市（州）人民政府住房和城乡建设主管部门", .organize, "组织具备相应资质的施工图审查机构进行审查", false, false⟩
theorem rule_35b941641280_25 (e : Evidence) :
    review check_35b941641280_25 e = .missing ↔ gap check_35b941641280_25 e :=
  gap_iff check_35b941641280_25 e
example : tests check_35b941641280_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第七条（节选）　检查、检验项目由市（地、州）以上卫生行政部门确定。
决定审批主体
-/
def check_6af593f55ae3_7 : Rule := ⟨"检查、检验项目", "市（地、州）以上卫生行政部门", .decide, "确定", false, false⟩
theorem rule_6af593f55ae3_7 (e : Evidence) :
    review check_6af593f55ae3_7 e = .missing ↔ gap check_6af593f55ae3_7 e :=
  gap_iff check_6af593f55ae3_7 e
example : tests check_6af593f55ae3_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第六条（节选）　实行国家定价和国家指导价的经营性收费，按提供服务的成本、税金和合理利润确定，由价格主管部门和业务主管部门管理。
办理管理主体
-/
def check_bc76a49b776c_6 : Rule := ⟨"实行国家定价和国家指导价的经营性收费，按提供服务的成本、税金和合理利润确定，", "价格主管部门和业务主管部门", .administer, "管理", false, false⟩
theorem rule_bc76a49b776c_6 (e : Evidence) :
    review check_bc76a49b776c_6 e = .missing ↔ gap check_bc76a49b776c_6 e :=
  gap_iff check_bc76a49b776c_6 e
example : tests check_bc76a49b776c_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第八条（节选）　行政性收费，按法律、法规和国务院授权的部门及省人民政府的规定执行，由价格、财政部门和业务主管部门管理。
办理管理主体
-/
def check_bc76a49b776c_8 : Rule := ⟨"行政性收费，按法律、法规和国务院授权的部门及省人民政府的规定执行，", "价格、财政部门和业务主管部门", .administer, "管理", false, false⟩
theorem rule_bc76a49b776c_8 (e : Evidence) :
    review check_bc76a49b776c_8 e = .missing ↔ gap check_bc76a49b776c_8 e :=
  gap_iff check_bc76a49b776c_8 e
example : tests check_bc76a49b776c_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十八条（节选）　景区最大承载量由景区主管部门核定，
决定审批主体
-/
def check_919056f00d1e_38 : Rule := ⟨"景区最大承载量", "景区主管部门", .decide, "核定", false, false⟩
theorem rule_919056f00d1e_38 (e : Evidence) :
    review check_919056f00d1e_38 e = .missing ↔ gap check_919056f00d1e_38 e :=
  gap_iff check_919056f00d1e_38 e
example : tests check_919056f00d1e_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十六条（节选）　中、省直单位以及覆盖和服务于两个以上市、州行政区域的无线电台（站）的设置、使用，由省无线电管理机构审批。
决定审批主体
-/
def check_f7d5f7ad694b_16 : Rule := ⟨"中、省直单位以及覆盖和服务于两个以上市、州行政区域的无线电台（站）的设置、使用，", "省无线电管理机构", .decide, "审批", false, false⟩
theorem rule_f7d5f7ad694b_16 (e : Evidence) :
    review check_f7d5f7ad694b_16 e = .missing ↔ gap check_f7d5f7ad694b_16 e :=
  gap_iff check_f7d5f7ad694b_16 e
example : tests check_f7d5f7ad694b_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十五条（节选）　通过执业兽医资格考试的人员，由省人民政府畜牧兽医主管部门颁发执业兽医资格证书。
办理管理主体
-/
def check_788e56ce49a4_55 : Rule := ⟨"通过执业兽医资格考试的人员，", "省人民政府畜牧兽医主管部门", .administer, "颁发执业兽医资格证书", false, false⟩
theorem rule_788e56ce49a4_55 (e : Evidence) :
    review check_788e56ce49a4_55 e = .missing ↔ gap check_788e56ce49a4_55 e :=
  gap_iff check_788e56ce49a4_55 e
example : tests check_788e56ce49a4_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四十三条（节选）　表决结果由村民委员会报乡、民族乡、镇的人民政府备案。
办理管理主体
-/
def check_7844bf58a150_43 : Rule := ⟨"表决结果", "村民委员会报乡、民族乡、镇的人民政府", .administer, "备案", false, false⟩
theorem rule_7844bf58a150_43 (e : Evidence) :
    review check_7844bf58a150_43 e = .missing ↔ gap check_7844bf58a150_43 e :=
  gap_iff check_7844bf58a150_43 e
example : tests check_7844bf58a150_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第九条（节选）　村镇规划由乡（镇）人民政府组织编制。
组织实施主体
-/
def check_19385eb33238_9 : Rule := ⟨"村镇规划", "乡（镇）人民政府", .organize, "组织编制", false, false⟩
theorem rule_19385eb33238_9 (e : Evidence) :
    review check_19385eb33238_9 e = .missing ↔ gap check_19385eb33238_9 e :=
  gap_iff check_19385eb33238_9 e
example : tests check_19385eb33238_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十四条（节选）　村镇总体规划和集镇建设规划，须经乡（镇）人民代表大会审查同意，由乡（镇）人民政府报县级人民政府批准。
决定审批主体
-/
def check_19385eb33238_14 : Rule := ⟨"村镇总体规划和集镇建设规划，须经乡（镇）人民代表大会审查同意，", "乡（镇）人民政府报县级人民政府", .decide, "批准", false, false⟩
theorem rule_19385eb33238_14 (e : Evidence) :
    review check_19385eb33238_14 e = .missing ↔ gap check_19385eb33238_14 e :=
  gap_iff check_19385eb33238_14 e
example : tests check_19385eb33238_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第七条（节选）　建立保护区保护治理基金制度，具体办法由省人民政府制定。
制定编制主体
-/
def check_bed2be018281_7 : Rule := ⟨"建立保护区保护治理基金制度，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_bed2be018281_7 (e : Evidence) :
    review check_bed2be018281_7 e = .missing ↔ gap check_bed2be018281_7 e :=
  gap_iff check_bed2be018281_7 e
example : tests check_bed2be018281_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第四十八条（节选）　有关部门在标准制定、实施过程中发生争议的，由标准化主管部门组织协商解决；
组织实施主体
-/
def check_ba6f621dd53e_48 : Rule := ⟨"有关部门在标准制定、实施过程中发生争议的，", "标准化主管部门", .organize, "组织协商解决", false, false⟩
theorem rule_ba6f621dd53e_48 (e : Evidence) :
    review check_ba6f621dd53e_48 e = .missing ↔ gap check_ba6f621dd53e_48 e :=
  gap_iff check_ba6f621dd53e_48 e
example : tests check_ba6f621dd53e_48 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第三条（节选）　公办学校的校园、校舍及其它设备由学校和办学主管部门管理，
办理管理主体
-/
def check_de1b0fa35d92_3 : Rule := ⟨"公办学校的校园、校舍及其它设备", "学校和办学主管部门", .administer, "管理", false, false⟩
theorem rule_de1b0fa35d92_3 (e : Evidence) :
    review check_de1b0fa35d92_3 e = .missing ↔ gap check_de1b0fa35d92_3 e :=
  gap_iff check_de1b0fa35d92_3 e
example : tests check_de1b0fa35d92_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第五条（节选）　育林基金的提取和使用及其管理办法，由省人民政府制定。
制定编制主体
-/
def check_686679d1da66_5 : Rule := ⟨"育林基金的提取和使用及其管理办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_686679d1da66_5 (e : Evidence) :
    review check_686679d1da66_5 e = .missing ↔ gap check_686679d1da66_5 e :=
  gap_iff check_686679d1da66_5 e
example : tests check_686679d1da66_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十条（节选）　国营林业局的《林权证》，由省人民政府颁发；
办理管理主体
-/
def check_686679d1da66_10 : Rule := ⟨"国营林业局的《林权证》，", "省人民政府", .administer, "颁发", false, false⟩
theorem rule_686679d1da66_10 (e : Evidence) :
    review check_686679d1da66_10 e = .missing ↔ gap check_686679d1da66_10 e :=
  gap_iff check_686679d1da66_10 e
example : tests check_686679d1da66_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十八条（节选）　退耕还林的地块，由县（市）报省人民政府批准核减农业税。
决定审批主体
-/
def check_686679d1da66_18 : Rule := ⟨"退耕还林的地块，", "县（市）报省人民政府", .decide, "批准核减农业税", false, false⟩
theorem rule_686679d1da66_18 (e : Evidence) :
    review check_686679d1da66_18 e = .missing ↔ gap check_686679d1da66_18 e :=
  gap_iff check_686679d1da66_18 e
example : tests check_686679d1da66_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十九条（节选）　利用集体林地种植人参，由县林业和草原主管部门批准。
决定审批主体
-/
def check_686679d1da66_19 : Rule := ⟨"利用集体林地种植人参，", "县林业和草原主管部门", .decide, "批准", false, false⟩
theorem rule_686679d1da66_19 (e : Evidence) :
    review check_686679d1da66_19 e = .missing ↔ gap check_686679d1da66_19 e :=
  gap_iff check_686679d1da66_19 e
example : tests check_686679d1da66_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十一条（节选）　市（州）属林业企业、事业单位的采伐许可证，由市（州）林业和草原主管部门核发；
办理管理主体
-/
def check_686679d1da66_41 : Rule := ⟨"市（州）属林业企业、事业单位的采伐许可证，", "市（州）林业和草原主管部门", .administer, "核发", false, false⟩
theorem rule_686679d1da66_41 (e : Evidence) :
    review check_686679d1da66_41 e = .missing ↔ gap check_686679d1da66_41 e :=
  gap_iff check_686679d1da66_41 e
example : tests check_686679d1da66_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十三条（节选）　检木号印的使用管理办法，由省林业和草原主管部门制定。
制定编制主体
-/
def check_686679d1da66_43 : Rule := ⟨"检木号印的使用管理办法，", "省林业和草原主管部门", .prepare, "制定", false, false⟩
theorem rule_686679d1da66_43 (e : Evidence) :
    review check_686679d1da66_43 e = .missing ↔ gap check_686679d1da66_43 e :=
  gap_iff check_686679d1da66_43 e
example : tests check_686679d1da66_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十六条（节选）　确实无力负担的，由当地县级人民政府承担。
办理管理主体
-/
def check_016e878c4211_46 : Rule := ⟨"确实无力负担的，", "当地县级人民政府", .administer, "承担", false, false⟩
theorem rule_016e878c4211_46 (e : Evidence) :
    review check_016e878c4211_46 e = .missing ↔ gap check_016e878c4211_46 e :=
  gap_iff check_016e878c4211_46 e
example : tests check_016e878c4211_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十九条（节选）　起火原因不清的，由起火单位支付；
办理管理主体
-/
def check_016e878c4211_49 : Rule := ⟨"起火原因不清的，", "起火单位", .administer, "支付", false, false⟩
theorem rule_016e878c4211_49 (e : Evidence) :
    review check_016e878c4211_49 e = .missing ↔ gap check_016e878c4211_49 e :=
  gap_iff check_016e878c4211_49 e
example : tests check_016e878c4211_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第八条（节选）　减免检查费的范围、对象和减免费用的标准，由县级人民政府确定。
决定审批主体
-/
def check_ef929c25537b_8 : Rule := ⟨"减免检查费的范围、对象和减免费用的标准，", "县级人民政府", .decide, "确定", false, false⟩
theorem rule_ef929c25537b_8 (e : Evidence) :
    review check_ef929c25537b_8 e = .missing ↔ gap check_ef929c25537b_8 e :=
  gap_iff check_ef929c25537b_8 e
example : tests check_ef929c25537b_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十六条（节选）　筛查和监测的项目及程序，由省人民政府卫生行政部门确定。
决定审批主体
-/
def check_ef929c25537b_16 : Rule := ⟨"筛查和监测的项目及程序，", "省人民政府卫生行政部门", .decide, "确定", false, false⟩
theorem rule_ef929c25537b_16 (e : Evidence) :
    review check_ef929c25537b_16 e = .missing ↔ gap check_ef929c25537b_16 e :=
  gap_iff check_ef929c25537b_16 e
example : tests check_ef929c25537b_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十四条（节选）　保教人员和入托入园婴幼儿的健康检查和定期体检项目，由省人民政府卫生行政部门确定。
决定审批主体
-/
def check_ef929c25537b_24 : Rule := ⟨"保教人员和入托入园婴幼儿的健康检查和定期体检项目，", "省人民政府卫生行政部门", .decide, "确定", false, false⟩
theorem rule_ef929c25537b_24 (e : Evidence) :
    review check_ef929c25537b_24 e = .missing ↔ gap check_ef929c25537b_24 e :=
  gap_iff check_ef929c25537b_24 e
example : tests check_ef929c25537b_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十八条（节选）　当气象灾害难以确定时，由省级气象主管机构组织有关专家进行灾害评估鉴定，
组织实施主体
-/
def check_9f629c603d43_28 : Rule := ⟨"当气象灾害难以确定时，", "省级气象主管机构", .organize, "组织有关专家进行灾害评估鉴定", false, false⟩
theorem rule_9f629c603d43_28 (e : Evidence) :
    review check_9f629c603d43_28 e = .missing ↔ gap check_9f629c603d43_28 e :=
  gap_iff check_9f629c603d43_28 e
example : tests check_9f629c603d43_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第二十三条（节选）　气候可行性论证办法由省人民政府制定。
制定编制主体
-/
def check_fa80754e2ce7_23 : Rule := ⟨"气候可行性论证办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_fa80754e2ce7_23 (e : Evidence) :
    review check_fa80754e2ce7_23 e = .missing ↔ gap check_fa80754e2ce7_23 e :=
  gap_iff check_fa80754e2ce7_23 e
example : tests check_fa80754e2ce7_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第二十二条（节选）　需要迁移其他气象台站的，由省气象主管机构审批，
决定审批主体
-/
def check_0821c50c221d_22 : Rule := ⟨"需要迁移其他气象台站的，", "省气象主管机构", .decide, "审批", false, false⟩
theorem rule_0821c50c221d_22 (e : Evidence) :
    review check_0821c50c221d_22 e = .missing ↔ gap check_0821c50c221d_22 e :=
  gap_iff check_0821c50c221d_22 e
example : tests check_0821c50c221d_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十二条（节选）　国家重要水文测站的设立和调整，由省人民政府水行政主管部门报国务院水行政主管部门直属水文机构批准。
决定审批主体
-/
def check_fdf66984b7a3_12 : Rule := ⟨"国家重要水文测站的设立和调整，", "省人民政府水行政主管部门报国务院水行政主管部门直属水文机构", .decide, "批准", false, false⟩
theorem rule_fdf66984b7a3_12 (e : Evidence) :
    review check_fdf66984b7a3_12 e = .missing ↔ gap check_fdf66984b7a3_12 e :=
  gap_iff check_fdf66984b7a3_12 e
example : tests check_fdf66984b7a3_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十七条（节选）　水资源调查评价成果的审查，由县级以上人民政府水行政主管部门组织实施。
组织实施主体
-/
def check_fdf66984b7a3_17 : Rule := ⟨"水资源调查评价成果的审查，", "县级以上人民政府水行政主管部门", .organize, "组织实施", false, false⟩
theorem rule_fdf66984b7a3_17 (e : Evidence) :
    review check_fdf66984b7a3_17 e = .missing ↔ gap check_fdf66984b7a3_17 e :=
  gap_iff check_fdf66984b7a3_17 e
example : tests check_fdf66984b7a3_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十七条（节选）　水能资源开发利用权有偿出让金的收取工作，由县级以上人民政府水行政主管部门负责。
办理管理主体
-/
def check_a85a2dc4d327_17 : Rule := ⟨"水能资源开发利用权有偿出让金的收取工作，", "县级以上人民政府水行政主管部门", .administer, "负责", false, false⟩
theorem rule_a85a2dc4d327_17 (e : Evidence) :
    review check_a85a2dc4d327_17 e = .missing ↔ gap check_a85a2dc4d327_17 e :=
  gap_iff check_a85a2dc4d327_17 e
example : tests check_a85a2dc4d327_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十六条（节选）　航道发展规划由省人民政府交通运输主管部门编制，
制定编制主体
-/
def check_b768892dad70_16 : Rule := ⟨"航道发展规划", "省人民政府交通运输主管部门", .prepare, "编制", false, false⟩
theorem rule_b768892dad70_16 (e : Evidence) :
    review check_b768892dad70_16 e = .missing ↔ gap check_b768892dad70_16 e :=
  gap_iff check_b768892dad70_16 e
example : tests check_b768892dad70_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第九条（节选）　养殖水域鱼种投放标准由省人民政府渔业行政主管部门制定。
制定编制主体
-/
def check_cd30c5ab4628_9 : Rule := ⟨"养殖水域鱼种投放标准", "省人民政府渔业行政主管部门", .prepare, "制定", false, false⟩
theorem rule_cd30c5ab4628_9 (e : Evidence) :
    review check_cd30c5ab4628_9 e = .missing ↔ gap check_cd30c5ab4628_9 e :=
  gap_iff check_cd30c5ab4628_9 e
example : tests check_cd30c5ab4628_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十条（节选）　商品鱼生产基地和重要养殖水域名录，由省人民政府制定并公布。
制定编制主体
-/
def check_cd30c5ab4628_10 : Rule := ⟨"商品鱼生产基地和重要养殖水域名录，", "省人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_cd30c5ab4628_10 (e : Evidence) :
    review check_cd30c5ab4628_10 e = .missing ↔ gap check_cd30c5ab4628_10 e :=
  gap_iff check_cd30c5ab4628_10 e
example : tests check_cd30c5ab4628_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十六条（节选）　没有实际管理单位的，由当地县级人民政府确定责任单位进行管理和维护。
决定审批主体
-/
def check_b95ea75c776f_16 : Rule := ⟨"没有实际管理单位的，", "当地县级人民政府", .decide, "确定责任单位进行管理和维护", false, false⟩
theorem rule_b95ea75c776f_16 (e : Evidence) :
    review check_b95ea75c776f_16 e = .missing ↔ gap check_b95ea75c776f_16 e :=
  gap_iff check_b95ea75c776f_16 e
example : tests check_b95ea75c776f_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十七条（节选）　擅自压覆矿产资源储量的，由省地质矿产主管部门责令改正，
责令改正主体
-/
def check_958672ca2485_27 : Rule := ⟨"擅自压覆矿产资源储量的，", "省地质矿产主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_958672ca2485_27 (e : Evidence) :
    review check_958672ca2485_27 e = .missing ↔ gap check_958672ca2485_27 e :=
  gap_iff check_958672ca2485_27 e
example : tests check_958672ca2485_27 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十七条（节选）　开采矿产资源实行矿山生态环境恢复治理备用金制度，具体办法由省人民政府另行制定。
制定编制主体
-/
def check_60f8bc77ca1d_17 : Rule := ⟨"开采矿产资源实行矿山生态环境恢复治理备用金制度，具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_60f8bc77ca1d_17 (e : Evidence) :
    review check_60f8bc77ca1d_17 e = .missing ↔ gap check_60f8bc77ca1d_17 e :=
  gap_iff check_60f8bc77ca1d_17 e
example : tests check_60f8bc77ca1d_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十六条（节选）　《社区戒毒（康复）协议》样式由省禁毒委员会办公室负责统一制定。
办理管理主体
-/
def check_d544f69c1a05_26 : Rule := ⟨"《社区戒毒（康复）协议》样式", "省禁毒委员会办公室", .administer, "负责统一制定", false, false⟩
theorem rule_d544f69c1a05_26 (e : Evidence) :
    review check_d544f69c1a05_26 e = .missing ↔ gap check_d544f69c1a05_26 e :=
  gap_iff check_d544f69c1a05_26 e
example : tests check_d544f69c1a05_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十九条（节选）　县级人民政府未设立粮食和储备主管部门的，由市（州）人民政府粮食和储备主管部门负责相关工作。
办理管理主体
-/
def check_48e77c1b2f4f_49 : Rule := ⟨"县级人民政府未设立粮食和储备主管部门的，", "市（州）人民政府粮食和储备主管部门", .administer, "负责相关工作", false, false⟩
theorem rule_48e77c1b2f4f_49 (e : Evidence) :
    review check_48e77c1b2f4f_49 e = .missing ↔ gap check_48e77c1b2f4f_49 e :=
  gap_iff check_48e77c1b2f4f_49 e
example : tests check_48e77c1b2f4f_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
原文节选
第四条（节选）　宣誓仪式由县级以上地方各级人民代表大会会议主席团组织，
组织实施主体
-/
def check_8510047262ae_4 : Rule := ⟨"宣誓仪式", "县级以上地方各级人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_8510047262ae_4 (e : Evidence) :
    review check_8510047262ae_4 e = .missing ↔ gap check_8510047262ae_4 e :=
  gap_iff check_8510047262ae_4 e
example : tests check_8510047262ae_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
原文节选
第六条（节选）　宣誓仪式由县级以上地方各级人民代表大会常务委员会主任会议组织，
组织实施主体
-/
def check_8510047262ae_6 : Rule := ⟨"宣誓仪式", "县级以上地方各级人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_8510047262ae_6 (e : Evidence) :
    review check_8510047262ae_6 e = .missing ↔ gap check_8510047262ae_6 e :=
  gap_iff check_8510047262ae_6 e
example : tests check_8510047262ae_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_8510047262ae_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_8510047262ae_8 (e : Evidence) :
    review check_8510047262ae_8 e = .missing ↔ gap check_8510047262ae_8 e :=
  gap_iff check_8510047262ae_8 e
example : tests check_8510047262ae_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第十六条（节选）　一般项目的抽样调查由县级以上人民政府统计机构组织有关部门共同实施。
组织实施主体
-/
def check_b0296096f321_16 : Rule := ⟨"一般项目的抽样调查", "县级以上人民政府统计机构", .organize, "组织有关部门共同实施", false, false⟩
theorem rule_b0296096f321_16 (e : Evidence) :
    review check_b0296096f321_16 e = .missing ↔ gap check_b0296096f321_16 e :=
  gap_iff check_b0296096f321_16 e
example : tests check_b0296096f321_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十四条（节选）　各责任区完成绿化的时限及年度绿化任务，由县级以上人民政府确定。
决定审批主体
-/
def check_7d0bac280339_14 : Rule := ⟨"各责任区完成绿化的时限及年度绿化任务，", "县级以上人民政府", .decide, "确定", false, false⟩
theorem rule_7d0bac280339_14 (e : Evidence) :
    review check_7d0bac280339_14 e = .missing ↔ gap check_7d0bac280339_14 e :=
  gap_iff check_7d0bac280339_14 e
example : tests check_7d0bac280339_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十四条（节选）　收费办法由省人民政府另行制定。
制定编制主体
-/
def check_828c7e744b38_24 : Rule := ⟨"收费办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_828c7e744b38_24 (e : Evidence) :
    review check_828c7e744b38_24 e = .missing ↔ gap check_828c7e744b38_24 e :=
  gap_iff check_828c7e744b38_24 e
example : tests check_828c7e744b38_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第八条（节选）　从事种牛遗传材料生产的，其种畜禽生产经营许可证由省人民政府畜牧兽医主管部门负责审核发放。
办理管理主体
-/
def check_e6a6128832ef_8 : Rule := ⟨"从事种牛遗传材料生产的，其种畜禽生产经营许可证", "省人民政府畜牧兽医主管部门", .administer, "负责审核发放", false, false⟩
theorem rule_e6a6128832ef_8 (e : Evidence) :
    review check_e6a6128832ef_8 e = .missing ↔ gap check_e6a6128832ef_8 e :=
  gap_iff check_e6a6128832ef_8 e
example : tests check_e6a6128832ef_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第九条（节选）　评审委员会日常工作由省环境保护行政主管部门承担。
办理管理主体
-/
def check_28637dc7c46c_9 : Rule := ⟨"评审委员会日常工作", "省环境保护行政主管部门", .administer, "承担", false, false⟩
theorem rule_28637dc7c46c_9 (e : Evidence) :
    review check_28637dc7c46c_9 e = .missing ↔ gap check_28637dc7c46c_9 e :=
  gap_iff check_28637dc7c46c_9 e
example : tests check_28637dc7c46c_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第十二条（节选）　县（市）使用城市公共供水和自建设施供水的计划用水管理范围，由当地人民政府确定。
决定审批主体
-/
def check_79cf5b887d7a_12 : Rule := ⟨"县（市）使用城市公共供水和自建设施供水的计划用水管理范围，", "当地人民政府", .decide, "确定", false, false⟩
theorem rule_79cf5b887d7a_12 (e : Evidence) :
    review check_79cf5b887d7a_12 e = .missing ↔ gap check_79cf5b887d7a_12 e :=
  gap_iff check_79cf5b887d7a_12 e
example : tests check_79cf5b887d7a_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第十八条（节选）　具体实施办法由省发改委协商有关部门制定。
制定编制主体
-/
def check_79cf5b887d7a_18 : Rule := ⟨"具体实施办法", "省发改委协商有关部门", .prepare, "制定", false, false⟩
theorem rule_79cf5b887d7a_18 (e : Evidence) :
    review check_79cf5b887d7a_18 e = .missing ↔ gap check_79cf5b887d7a_18 e :=
  gap_iff check_79cf5b887d7a_18 e
example : tests check_79cf5b887d7a_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第二十条（节选）　草原禁牧、休牧的地区，由县级以上人民政府确定并下发禁牧令，
决定审批主体
-/
def check_85509be71e2d_20 : Rule := ⟨"草原禁牧、休牧的地区，", "县级以上人民政府", .decide, "确定并下发禁牧令", false, false⟩
theorem rule_85509be71e2d_20 (e : Evidence) :
    review check_85509be71e2d_20 e = .missing ↔ gap check_85509be71e2d_20 e :=
  gap_iff check_85509be71e2d_20 e
example : tests check_85509be71e2d_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十三条（节选）　行政执法监督证件管理的具体办法由省人民政府司法行政部门另行制定。
制定编制主体
-/
def check_bf93147cfd79_23 : Rule := ⟨"行政执法监督证件管理的具体办法", "省人民政府司法行政部门", .prepare, "制定", false, true⟩
theorem rule_bf93147cfd79_23 (e : Evidence) :
    review check_bf93147cfd79_23 e = .missing ↔ gap check_bf93147cfd79_23 e :=
  gap_iff check_bf93147cfd79_23 e
example : tests check_bf93147cfd79_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十三条（节选）　具体办法由省教育行政部门另行规定。
制定编制主体
-/
def check_3fee857051a3_23 : Rule := ⟨"具体办法", "省教育行政部门", .prepare, "规定", false, true⟩
theorem rule_3fee857051a3_23 (e : Evidence) :
    review check_3fee857051a3_23 e = .missing ↔ gap check_3fee857051a3_23 e :=
  gap_iff check_3fee857051a3_23 e
example : tests check_3fee857051a3_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第六十三条（节选）　具体实施办法由省人民政府制定。
制定编制主体
-/
def check_219ff7648ca9_63 : Rule := ⟨"具体实施办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_219ff7648ca9_63 (e : Evidence) :
    review check_219ff7648ca9_63 e = .missing ↔ gap check_219ff7648ca9_63 e :=
  gap_iff check_219ff7648ca9_63 e
example : tests check_219ff7648ca9_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第五十条（节选）　交通运输主管部门对道路运输经营者、道路运输相关业务经营者及其从业人员实行信用管理，具体办法由省人民政府交通运输主管部门制定。
制定编制主体
-/
def check_116a26f32e0c_50 : Rule := ⟨"交通运输主管部门对道路运输经营者、道路运输相关业务经营者及其从业人员实行信用管理，具体办法", "省人民政府交通运输主管部门", .prepare, "制定", false, false⟩
theorem rule_116a26f32e0c_50 (e : Evidence) :
    review check_116a26f32e0c_50 e = .missing ↔ gap check_116a26f32e0c_50 e :=
  gap_iff check_116a26f32e0c_50 e
example : tests check_116a26f32e0c_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十八条（节选）　防汛通信、计算机网络及预报警报系统的建设由省防汛指挥机构统一组织实施，
组织实施主体
-/
def check_b7f3355d82a7_18 : Rule := ⟨"防汛通信、计算机网络及预报警报系统的建设", "省防汛指挥机构", .organize, "统一组织实施", false, false⟩
theorem rule_b7f3355d82a7_18 (e : Evidence) :
    review check_b7f3355d82a7_18 e = .missing ↔ gap check_b7f3355d82a7_18 e :=
  gap_iff check_b7f3355d82a7_18 e
example : tests check_b7f3355d82a7_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十六条（节选）　有防洪任务的城市其防洪标准均须达到50年（含50年）一遇以上，具体达标期限和实施办法由省人民政府制定。
制定编制主体
-/
def check_b7f3355d82a7_26 : Rule := ⟨"有防洪任务的城市其防洪标准均须达到50年（含50年）一遇以上，具体达标期限和实施办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b7f3355d82a7_26 (e : Evidence) :
    review check_b7f3355d82a7_26 e = .missing ↔ gap check_b7f3355d82a7_26 e :=
  gap_iff check_b7f3355d82a7_26 e
example : tests check_b7f3355d82a7_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第六条（节选）　县级以上人民政府防震减灾议事协调机构负责统一领导、组织和协调本行政区域的防震减灾工作，其日常工作由本级人民政府地震工作主管部门承担。
办理管理主体
-/
def check_2d817a16367d_6 : Rule := ⟨"县级以上人民政府防震减灾议事协调机构负责统一领导、组织和协调本行政区域的防震减灾工作，其日常工作", "本级人民政府地震工作主管部门", .administer, "承担", false, false⟩
theorem rule_2d817a16367d_6 (e : Evidence) :
    review check_2d817a16367d_6 e = .missing ↔ gap check_2d817a16367d_6 e :=
  gap_iff check_2d817a16367d_6 e
example : tests check_2d817a16367d_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第九条（节选）　省重点保护陆生野生动物名录，由省人民政府组织科学论证评估，
组织实施主体
-/
def check_47e0ed5558c2_9 : Rule := ⟨"省重点保护陆生野生动物名录，", "省人民政府", .organize, "组织科学论证评估", false, false⟩
theorem rule_47e0ed5558c2_9 (e : Evidence) :
    review check_47e0ed5558c2_9 e = .missing ↔ gap check_47e0ed5558c2_9 e :=
  gap_iff check_47e0ed5558c2_9 e
example : tests check_47e0ed5558c2_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十九条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构重点审查的部门决算草案，由各预算部门报送本级人民代表大会常务委员会审查。
决定审批主体
-/
def check_18f635aab24a_49 : Rule := ⟨"县级以上人民代表大会财政经济委员会、常务委员会有关工作机构重点审查的部门决算草案，", "各预算部门报送本级人民代表大会常务委员会", .decide, "审查", false, false⟩
theorem rule_18f635aab24a_49 (e : Evidence) :
    review check_18f635aab24a_49 e = .missing ↔ gap check_18f635aab24a_49 e :=
  gap_iff check_18f635aab24a_49 e
example : tests check_18f635aab24a_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第三条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩的具体认定标准，由省人民政府市场监督管理部门制定。
制定编制主体
-/
def check_3ca79ad0afe8_3 : Rule := ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩的具体认定标准，", "省人民政府市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_3ca79ad0afe8_3 (e : Evidence) :
    review check_3ca79ad0afe8_3 e = .missing ↔ gap check_3ca79ad0afe8_3 e :=
  gap_iff check_3ca79ad0afe8_3 e
example : tests check_3ca79ad0afe8_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十四条（节选）　矿泉水水源保护区管理办法由省人民政府另行制定。
制定编制主体
-/
def check_c29aecaf7aab_24 : Rule := ⟨"矿泉水水源保护区管理办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_c29aecaf7aab_24 (e : Evidence) :
    review check_c29aecaf7aab_24 e = .missing ↔ gap check_c29aecaf7aab_24 e :=
  gap_iff check_c29aecaf7aab_24 e
example : tests check_c29aecaf7aab_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第八条（节选）　建立保护区保护工作联席会议制度，联席会议由省人民政府负责召集，
办理管理主体
-/
def check_9c86af92abd7_8 : Rule := ⟨"建立保护区保护工作联席会议制度，联席会议", "省人民政府", .administer, "负责召集", false, false⟩
theorem rule_9c86af92abd7_8 (e : Evidence) :
    review check_9c86af92abd7_8 e = .missing ↔ gap check_9c86af92abd7_8 e :=
  gap_iff check_9c86af92abd7_8 e
example : tests check_9c86af92abd7_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
