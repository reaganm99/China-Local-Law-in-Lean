import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十二条（节选）　乡（镇）人民政府和村民委员会、农村集体经济组织应当为返乡入乡人员和各类人才提供必要的生产生活服务，农村集体经济组织可以根据实际情况提供相关福利待遇。
同句分段核对义务与可选行为
-/
def check_c19e42ea53c4_32 : Rule :=
  ⟨⟨"乡（镇）人民政府和村民委员会、农村集体经济组织", .duty, "为返乡入乡人员和各类人才提供必要的生产生活服务"⟩, ⟨"农村集体经济组织", .option, "根据实际情况提供相关福利待遇"⟩⟩
theorem rule_c19e42ea53c4_32 (a b : Evidence) :
    review check_c19e42ea53c4_32 a b =
      (interpret check_c19e42ea53c4_32.first.mode .yes, interpret check_c19e42ea53c4_32.second.mode .yes) ↔
      (a.applies check_c19e42ea53c4_32.first = .yes ∧ a.occurrence check_c19e42ea53c4_32.first = .yes) ∧
      (b.applies check_c19e42ea53c4_32.second = .yes ∧ b.occurrence check_c19e42ea53c4_32.second = .yes) :=
  review_iff check_c19e42ea53c4_32 a b
example : tests check_c19e42ea53c4_32 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十八条（节选）　交通运输综合行政执法机构可以通过提取、复制、打印、拍照或者录像等方式收集电子数据证据；必要时，有关单位应当予以协助。
同句分段核对可选行为与义务
-/
def check_8c9d85b768dd_18 : Rule :=
  ⟨⟨"交通运输综合行政执法机构", .option, "通过提取、复制、打印、拍照或者录像等方式收集电子数据证据"⟩, ⟨"必要时，有关单位", .duty, "予以协助"⟩⟩
theorem rule_8c9d85b768dd_18 (a b : Evidence) :
    review check_8c9d85b768dd_18 a b =
      (interpret check_8c9d85b768dd_18.first.mode .yes, interpret check_8c9d85b768dd_18.second.mode .yes) ↔
      (a.applies check_8c9d85b768dd_18.first = .yes ∧ a.occurrence check_8c9d85b768dd_18.first = .yes) ∧
      (b.applies check_8c9d85b768dd_18.second = .yes ∧ b.occurrence check_8c9d85b768dd_18.second = .yes) :=
  review_iff check_8c9d85b768dd_18 a b
example : tests check_8c9d85b768dd_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第三十条（节选）　受理部门应当依法查处，并将查处结果告知举报人；对于有较大社会影响的案件，应当向社会公布。
同句分段核对义务与义务
-/
def check_6375452b8989_30 : Rule :=
  ⟨⟨"受理部门", .duty, "依法查处，并将查处结果告知举报人"⟩, ⟨"对于有较大社会影响的案件，", .duty, "向社会公布"⟩⟩
theorem rule_6375452b8989_30 (a b : Evidence) :
    review check_6375452b8989_30 a b =
      (interpret check_6375452b8989_30.first.mode .yes, interpret check_6375452b8989_30.second.mode .yes) ↔
      (a.applies check_6375452b8989_30.first = .yes ∧ a.occurrence check_6375452b8989_30.first = .yes) ∧
      (b.applies check_6375452b8989_30.second = .yes ∧ b.occurrence check_6375452b8989_30.second = .yes) :=
  review_iff check_6375452b8989_30 a b
example : tests check_6375452b8989_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第五条（节选）　自治区人大常委会和设区的市人大常委会应当为代表建议、批评和意见工作提供必要的条件；自治区人大常委会代表工作机构和设区的市人大常委会代表工作机构应当为代表建议、批评和意见工作提供服务。
同句分段核对义务与义务
-/
def check_8ced354526ef_5 : Rule :=
  ⟨⟨"自治区人大常委会和设区的市人大常委会", .duty, "为代表建议、批评和意见工作提供必要的条件"⟩, ⟨"自治区人大常委会代表工作机构和设区的市人大常委会代表工作机构", .duty, "为代表建议、批评和意见工作提供服务"⟩⟩
theorem rule_8ced354526ef_5 (a b : Evidence) :
    review check_8ced354526ef_5 a b =
      (interpret check_8ced354526ef_5.first.mode .yes, interpret check_8ced354526ef_5.second.mode .yes) ↔
      (a.applies check_8ced354526ef_5.first = .yes ∧ a.occurrence check_8ced354526ef_5.first = .yes) ∧
      (b.applies check_8ced354526ef_5.second = .yes ∧ b.occurrence check_8ced354526ef_5.second = .yes) :=
  review_iff check_8ced354526ef_5 a b
example : tests check_8ced354526ef_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十二条（节选）　代表建议、批评和意见由两个以上单位会同办理的，主办单位应当主动与协办单位协商，协办单位应当积极配合。
同句分段核对义务与义务
-/
def check_8ced354526ef_22 : Rule :=
  ⟨⟨"代表建议、批评和意见由两个以上单位会同办理的，主办单位", .duty, "主动与协办单位协商"⟩, ⟨"协办单位", .duty, "积极配合"⟩⟩
theorem rule_8ced354526ef_22 (a b : Evidence) :
    review check_8ced354526ef_22 a b =
      (interpret check_8ced354526ef_22.first.mode .yes, interpret check_8ced354526ef_22.second.mode .yes) ↔
      (a.applies check_8ced354526ef_22.first = .yes ∧ a.occurrence check_8ced354526ef_22.first = .yes) ∧
      (b.applies check_8ced354526ef_22.second = .yes ∧ b.occurrence check_8ced354526ef_22.second = .yes) :=
  review_iff check_8ced354526ef_22 a b
example : tests check_8ced354526ef_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十三条（节选）　（二）所提问题已经列入近期工作计划，自交办之日起三年内能够基本解决的，应当将解决问题的方案明确答复代表；所提问题已经列入工作规划的，应当将解决问题的路线图和时间表明确答复代表。
同句分段核对义务与义务
-/
def check_8ced354526ef_23 : Rule :=
  ⟨⟨"（二）所提问题已经列入近期工作计划，自交办之日起三年内能够基本解决的，", .duty, "将解决问题的方案明确答复代表"⟩, ⟨"所提问题已经列入工作规划的，", .duty, "将解决问题的路线图和时间表明确答复代表"⟩⟩
theorem rule_8ced354526ef_23 (a b : Evidence) :
    review check_8ced354526ef_23 a b =
      (interpret check_8ced354526ef_23.first.mode .yes, interpret check_8ced354526ef_23.second.mode .yes) ↔
      (a.applies check_8ced354526ef_23.first = .yes ∧ a.occurrence check_8ced354526ef_23.first = .yes) ∧
      (b.applies check_8ced354526ef_23.second = .yes ∧ b.occurrence check_8ced354526ef_23.second = .yes) :=
  review_iff check_8ced354526ef_23 a b
example : tests check_8ced354526ef_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十五条（节选）　常务委员会组成人员不得担任国家行政机关、监察机关、审判机关、检察机关的职务；如果担任上述职务，必须辞去其在常务委员会中担任的职务。
同句分段核对禁止与义务
-/
def check_68a99bfa92ab_15 : Rule :=
  ⟨⟨"常务委员会组成人员", .ban, "担任国家行政机关、监察机关、审判机关、检察机关的职务"⟩, ⟨"如果担任上述职务，", .duty, "辞去其在常务委员会中担任的职务"⟩⟩
theorem rule_68a99bfa92ab_15 (a b : Evidence) :
    review check_68a99bfa92ab_15 a b =
      (interpret check_68a99bfa92ab_15.first.mode .yes, interpret check_68a99bfa92ab_15.second.mode .yes) ↔
      (a.applies check_68a99bfa92ab_15.first = .yes ∧ a.occurrence check_68a99bfa92ab_15.first = .yes) ∧
      (b.applies check_68a99bfa92ab_15.second = .yes ∧ b.occurrence check_68a99bfa92ab_15.second = .yes) :=
  review_iff check_68a99bfa92ab_15 a b
example : tests check_68a99bfa92ab_15 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十四条（节选）　提请常务委员会任免的国家机关工作人员，提名人应当提交附有被提名人基本情况、任免理由的书面任免议案；任命议案应当附被提名人的实绩考察材料。
同句分段核对义务与义务
-/
def check_68a99bfa92ab_24 : Rule :=
  ⟨⟨"提请常务委员会任免的国家机关工作人员，提名人", .duty, "提交附有被提名人基本情况、任免理由的书面任免议案"⟩, ⟨"任命议案", .duty, "附被提名人的实绩考察材料"⟩⟩
theorem rule_68a99bfa92ab_24 (a b : Evidence) :
    review check_68a99bfa92ab_24 a b =
      (interpret check_68a99bfa92ab_24.first.mode .yes, interpret check_68a99bfa92ab_24.second.mode .yes) ↔
      (a.applies check_68a99bfa92ab_24.first = .yes ∧ a.occurrence check_68a99bfa92ab_24.first = .yes) ∧
      (b.applies check_68a99bfa92ab_24.second = .yes ∧ b.occurrence check_68a99bfa92ab_24.second = .yes) :=
  review_iff check_68a99bfa92ab_24 a b
example : tests check_68a99bfa92ab_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十三条（节选）　常务委员会会议对国家机关工作人员进行决定任免、任免、批准任免，撤职、接受或者批准辞职，推选或者决定代理人选，应当采取无记名投票或按表决器的方式逐人表决；根据常委会会议审议意见，也可以合并表决。
同句分段核对义务与可选行为
-/
def check_68a99bfa92ab_33 : Rule :=
  ⟨⟨"常务委员会会议对国家机关工作人员进行决定任免、任免、批准任免，撤职、接受或者批准辞职，推选或者决定代理人选，", .duty, "采取无记名投票或按表决器的方式逐人表决"⟩, ⟨"根据常委会会议审议意见，也", .option, "合并表决"⟩⟩
theorem rule_68a99bfa92ab_33 (a b : Evidence) :
    review check_68a99bfa92ab_33 a b =
      (interpret check_68a99bfa92ab_33.first.mode .yes, interpret check_68a99bfa92ab_33.second.mode .yes) ↔
      (a.applies check_68a99bfa92ab_33.first = .yes ∧ a.occurrence check_68a99bfa92ab_33.first = .yes) ∧
      (b.applies check_68a99bfa92ab_33.second = .yes ∧ b.occurrence check_68a99bfa92ab_33.second = .yes) :=
  review_iff check_68a99bfa92ab_33 a b
example : tests check_68a99bfa92ab_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第六条（节选）　常务委员会会议每两个月至少举行一次,必要时可以加开会议；有特殊需要的时候，可以临时召集会议。
同句分段核对可选行为与可选行为
-/
def check_aff1184042ef_6 : Rule :=
  ⟨⟨"常务委员会会议每两个月至少举行一次,必要时", .option, "加开会议"⟩, ⟨"有特殊需要的时候，", .option, "临时召集会议"⟩⟩
theorem rule_aff1184042ef_6 (a b : Evidence) :
    review check_aff1184042ef_6 a b =
      (interpret check_aff1184042ef_6.first.mode .yes, interpret check_aff1184042ef_6.second.mode .yes) ↔
      (a.applies check_aff1184042ef_6.first = .yes ∧ a.occurrence check_aff1184042ef_6.first = .yes) ∧
      (b.applies check_aff1184042ef_6.second = .yes ∧ b.occurrence check_aff1184042ef_6.second = .yes) :=
  review_iff check_aff1184042ef_6 a b
example : tests check_aff1184042ef_6 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十一条（节选）　会议简报可以为纸质版，也可以为电子版。
同句分段核对可选行为与可选行为
-/
def check_aff1184042ef_41 : Rule :=
  ⟨⟨"会议简报", .option, "为纸质版"⟩, ⟨"也", .option, "为电子版"⟩⟩
theorem rule_aff1184042ef_41 (a b : Evidence) :
    review check_aff1184042ef_41 a b =
      (interpret check_aff1184042ef_41.first.mode .yes, interpret check_aff1184042ef_41.second.mode .yes) ↔
      (a.applies check_aff1184042ef_41.first = .yes ∧ a.occurrence check_aff1184042ef_41.first = .yes) ∧
      (b.applies check_aff1184042ef_41.second = .yes ∧ b.occurrence check_aff1184042ef_41.second = .yes) :=
  review_iff check_aff1184042ef_41 a b
example : tests check_aff1184042ef_41 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十一条（节选）　当事人可以向人民调解委员会申请调解；人民调解委员会也可以主动调解。
同句分段核对可选行为与可选行为
-/
def check_ccf5c4647fde_21 : Rule :=
  ⟨⟨"当事人", .option, "向人民调解委员会申请调解"⟩, ⟨"人民调解委员会也", .option, "主动调解"⟩⟩
theorem rule_ccf5c4647fde_21 (a b : Evidence) :
    review check_ccf5c4647fde_21 a b =
      (interpret check_ccf5c4647fde_21.first.mode .yes, interpret check_ccf5c4647fde_21.second.mode .yes) ↔
      (a.applies check_ccf5c4647fde_21.first = .yes ∧ a.occurrence check_ccf5c4647fde_21.first = .yes) ∧
      (b.applies check_ccf5c4647fde_21.second = .yes ∧ b.occurrence check_ccf5c4647fde_21.second = .yes) :=
  review_iff check_ccf5c4647fde_21 a b
example : tests check_ccf5c4647fde_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十五条（节选）　人民调解员调解纠纷，调解不成的，应当终止调解，并依据有关法律、法规的规定，告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利。
同句分段核对义务与可选行为
-/
def check_ccf5c4647fde_25 : Rule :=
  ⟨⟨"人民调解员调解纠纷，调解不成的，", .duty, "终止调解，并依据有关法律、法规的规定"⟩, ⟨"告知当事人", .option, "依法通过仲裁、行政、司法等途径维护自己的权利"⟩⟩
theorem rule_ccf5c4647fde_25 (a b : Evidence) :
    review check_ccf5c4647fde_25 a b =
      (interpret check_ccf5c4647fde_25.first.mode .yes, interpret check_ccf5c4647fde_25.second.mode .yes) ↔
      (a.applies check_ccf5c4647fde_25.first = .yes ∧ a.occurrence check_ccf5c4647fde_25.first = .yes) ∧
      (b.applies check_ccf5c4647fde_25.second = .yes ∧ b.occurrence check_ccf5c4647fde_25.second = .yes) :=
  review_iff check_ccf5c4647fde_25 a b
example : tests check_ccf5c4647fde_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十五条（节选）　职工和企业任何一方应当以书面形式提出进行职工工资集体协商的要约，相对方应当自接到协商要约书之日起二十日内予以书面答复。
同句分段核对义务与义务
-/
def check_aa984d44aca1_25 : Rule :=
  ⟨⟨"职工和企业任何一方", .duty, "以书面形式提出进行职工工资集体协商的要约"⟩, ⟨"相对方", .duty, "自接到协商要约书之日起二十日内予以书面答复"⟩⟩
theorem rule_aa984d44aca1_25 (a b : Evidence) :
    review check_aa984d44aca1_25 a b =
      (interpret check_aa984d44aca1_25.first.mode .yes, interpret check_aa984d44aca1_25.second.mode .yes) ↔
      (a.applies check_aa984d44aca1_25.first = .yes ∧ a.occurrence check_aa984d44aca1_25.first = .yes) ∧
      (b.applies check_aa984d44aca1_25.second = .yes ∧ b.occurrence check_aa984d44aca1_25.second = .yes) :=
  review_iff check_aa984d44aca1_25 a b
example : tests check_aa984d44aca1_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十七条（节选）　各级人民政府和有关部门应当执行国家市场准入负面清单制度，不得另行制定市场准入性质的负面清单。
同句分段核对义务与禁止
-/
def check_5c38f80eb4a8_17 : Rule :=
  ⟨⟨"各级人民政府和有关部门", .duty, "执行国家市场准入负面清单制度"⟩, ⟨"", .ban, "另行制定市场准入性质的负面清单"⟩⟩
theorem rule_5c38f80eb4a8_17 (a b : Evidence) :
    review check_5c38f80eb4a8_17 a b =
      (interpret check_5c38f80eb4a8_17.first.mode .yes, interpret check_5c38f80eb4a8_17.second.mode .yes) ↔
      (a.applies check_5c38f80eb4a8_17.first = .yes ∧ a.occurrence check_5c38f80eb4a8_17.first = .yes) ∧
      (b.applies check_5c38f80eb4a8_17.second = .yes ∧ b.occurrence check_5c38f80eb4a8_17.second = .yes) :=
  review_iff check_5c38f80eb4a8_17 a b
example : tests check_5c38f80eb4a8_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十条（节选）　自治区人民政府有关部门应当实行政府性基金、涉企行政事业性收费、涉企保证金、政府定价的经营服务性收费目录清单管理，并向社会公布，目录清单之外的收费和保证金不得执行。
同句分段核对义务与禁止
-/
def check_5c38f80eb4a8_20 : Rule :=
  ⟨⟨"自治区人民政府有关部门", .duty, "实行政府性基金、涉企行政事业性收费、涉企保证金、政府定价的经营服务性收费目录清单管理，并向社会公布"⟩, ⟨"目录清单之外的收费和保证金", .ban, "执行"⟩⟩
theorem rule_5c38f80eb4a8_20 (a b : Evidence) :
    review check_5c38f80eb4a8_20 a b =
      (interpret check_5c38f80eb4a8_20.first.mode .yes, interpret check_5c38f80eb4a8_20.second.mode .yes) ↔
      (a.applies check_5c38f80eb4a8_20.first = .yes ∧ a.occurrence check_5c38f80eb4a8_20.first = .yes) ∧
      (b.applies check_5c38f80eb4a8_20.second = .yes ∧ b.occurrence check_5c38f80eb4a8_20.second = .yes) :=
  review_iff check_5c38f80eb4a8_20 a b
example : tests check_5c38f80eb4a8_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十四条（节选）　任何单位和个人不得违法干预市场主体加入或者退出行业协会商会等社会组织，不得违法违规开展收费、评比、认证等活动。
同句分段核对禁止与禁止
-/
def check_5c38f80eb4a8_24 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "违法干预市场主体加入或者退出行业协会商会等社会组织"⟩, ⟨"", .ban, "违法违规开展收费、评比、认证等活动"⟩⟩
theorem rule_5c38f80eb4a8_24 (a b : Evidence) :
    review check_5c38f80eb4a8_24 a b =
      (interpret check_5c38f80eb4a8_24.first.mode .yes, interpret check_5c38f80eb4a8_24.second.mode .yes) ↔
      (a.applies check_5c38f80eb4a8_24.first = .yes ∧ a.occurrence check_5c38f80eb4a8_24.first = .yes) ∧
      (b.applies check_5c38f80eb4a8_24.second = .yes ∧ b.occurrence check_5c38f80eb4a8_24.second = .yes) :=
  review_iff check_5c38f80eb4a8_24 a b
example : tests check_5c38f80eb4a8_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十二条（节选）　部门间可以共享收集的政务数据，不得要求市场主体重复提供或者填报。
同句分段核对可选行为与禁止
-/
def check_5c38f80eb4a8_32 : Rule :=
  ⟨⟨"部门间", .option, "共享收集的政务数据"⟩, ⟨"", .ban, "要求市场主体重复提供或者填报"⟩⟩
theorem rule_5c38f80eb4a8_32 (a b : Evidence) :
    review check_5c38f80eb4a8_32 a b =
      (interpret check_5c38f80eb4a8_32.first.mode .yes, interpret check_5c38f80eb4a8_32.second.mode .yes) ↔
      (a.applies check_5c38f80eb4a8_32.first = .yes ∧ a.occurrence check_5c38f80eb4a8_32.first = .yes) ∧
      (b.applies check_5c38f80eb4a8_32.second = .yes ∧ b.occurrence check_5c38f80eb4a8_32.second = .yes) :=
  review_iff check_5c38f80eb4a8_32 a b
example : tests check_5c38f80eb4a8_32 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十四条（节选）　清单之外，政府部门、公用企事业单位和服务机构不得索要证明，不得要求市场主体重复登记或者提交。
同句分段核对禁止与禁止
-/
def check_5c38f80eb4a8_34 : Rule :=
  ⟨⟨"清单之外，政府部门、公用企事业单位和服务机构", .ban, "索要证明"⟩, ⟨"", .ban, "要求市场主体重复登记或者提交"⟩⟩
theorem rule_5c38f80eb4a8_34 (a b : Evidence) :
    review check_5c38f80eb4a8_34 a b =
      (interpret check_5c38f80eb4a8_34.first.mode .yes, interpret check_5c38f80eb4a8_34.second.mode .yes) ↔
      (a.applies check_5c38f80eb4a8_34.first = .yes ∧ a.occurrence check_5c38f80eb4a8_34.first = .yes) ∧
      (b.applies check_5c38f80eb4a8_34.second = .yes ∧ b.occurrence check_5c38f80eb4a8_34.second = .yes) :=
  review_iff check_5c38f80eb4a8_34 a b
example : tests check_5c38f80eb4a8_34 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第八条（节选）　经批准的供热专项规划，任何单位和个人不得擅自变更；确需变更的，应当报原批准机关批准。
同句分段核对禁止与义务
-/
def check_99fc5d1f9424_8 : Rule :=
  ⟨⟨"经批准的供热专项规划，任何单位和个人", .ban, "擅自变更"⟩, ⟨"确需变更的，", .duty, "报原批准机关批准"⟩⟩
theorem rule_99fc5d1f9424_8 (a b : Evidence) :
    review check_99fc5d1f9424_8 a b =
      (interpret check_99fc5d1f9424_8.first.mode .yes, interpret check_99fc5d1f9424_8.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_8.first = .yes ∧ a.occurrence check_99fc5d1f9424_8.first = .yes) ∧
      (b.applies check_99fc5d1f9424_8.second = .yes ∧ b.occurrence check_99fc5d1f9424_8.second = .yes) :=
  review_iff check_99fc5d1f9424_8 a b
example : tests check_99fc5d1f9424_8 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十四条（节选）　实行集中供热的民用建筑应当安装供热系统调控装置、用热计量装置和室内温度调控装置；公共建筑还应当安装用电分项计量装置。
同句分段核对义务与义务
-/
def check_99fc5d1f9424_14 : Rule :=
  ⟨⟨"实行集中供热的民用建筑", .duty, "安装供热系统调控装置、用热计量装置和室内温度调控装置"⟩, ⟨"公共建筑还", .duty, "安装用电分项计量装置"⟩⟩
theorem rule_99fc5d1f9424_14 (a b : Evidence) :
    review check_99fc5d1f9424_14 a b =
      (interpret check_99fc5d1f9424_14.first.mode .yes, interpret check_99fc5d1f9424_14.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_14.first = .yes ∧ a.occurrence check_99fc5d1f9424_14.first = .yes) ∧
      (b.applies check_99fc5d1f9424_14.second = .yes ∧ b.occurrence check_99fc5d1f9424_14.second = .yes) :=
  review_iff check_99fc5d1f9424_14 a b
example : tests check_99fc5d1f9424_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十条（节选）　供热单位、热源单位应当按照设区的市、县（市）人民政府规定的供热期供热，不得擅自推迟供热或者提前停热。
同句分段核对义务与禁止
-/
def check_99fc5d1f9424_20 : Rule :=
  ⟨⟨"供热单位、热源单位", .duty, "按照设区的市、县（市）人民政府规定的供热期供热"⟩, ⟨"", .ban, "擅自推迟供热或者提前停热"⟩⟩
theorem rule_99fc5d1f9424_20 (a b : Evidence) :
    review check_99fc5d1f9424_20 a b =
      (interpret check_99fc5d1f9424_20.first.mode .yes, interpret check_99fc5d1f9424_20.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_20.first = .yes ∧ a.occurrence check_99fc5d1f9424_20.first = .yes) ∧
      (b.applies check_99fc5d1f9424_20.second = .yes ∧ b.occurrence check_99fc5d1f9424_20.second = .yes) :=
  review_iff check_99fc5d1f9424_20 a b
example : tests check_99fc5d1f9424_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十一条（节选）　向供热单位供应水、电、煤、燃气的单位应当保障供应，不得擅自中断。
同句分段核对义务与禁止
-/
def check_99fc5d1f9424_21 : Rule :=
  ⟨⟨"向供热单位供应水、电、煤、燃气的单位", .duty, "保障供应"⟩, ⟨"", .ban, "擅自中断"⟩⟩
theorem rule_99fc5d1f9424_21 (a b : Evidence) :
    review check_99fc5d1f9424_21 a b =
      (interpret check_99fc5d1f9424_21.first.mode .yes, interpret check_99fc5d1f9424_21.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_21.first = .yes ∧ a.occurrence check_99fc5d1f9424_21.first = .yes) ∧
      (b.applies check_99fc5d1f9424_21.second = .yes ∧ b.occurrence check_99fc5d1f9424_21.second = .yes) :=
  review_iff check_99fc5d1f9424_21 a b
example : tests check_99fc5d1f9424_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十二条（节选）　热源单位、供热单位应当提前做好供热设施检查维修、燃料储备，年度供热设施检修应当避开供热期。
同句分段核对义务与义务
-/
def check_99fc5d1f9424_22 : Rule :=
  ⟨⟨"热源单位、供热单位", .duty, "提前做好供热设施检查维修、燃料储备"⟩, ⟨"年度供热设施检修", .duty, "避开供热期"⟩⟩
theorem rule_99fc5d1f9424_22 (a b : Evidence) :
    review check_99fc5d1f9424_22 a b =
      (interpret check_99fc5d1f9424_22.first.mode .yes, interpret check_99fc5d1f9424_22.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_22.first = .yes ∧ a.occurrence check_99fc5d1f9424_22.first = .yes) ∧
      (b.applies check_99fc5d1f9424_22.second = .yes ∧ b.occurrence check_99fc5d1f9424_22.second = .yes) :=
  review_iff check_99fc5d1f9424_22 a b
example : tests check_99fc5d1f9424_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十三条（节选）　供热期间，供热单位应当保证居民热用户卧室、起居室温度不低于二十摄氏度，其他部位温度应当符合设计规范标准要求。
同句分段核对义务与义务
-/
def check_99fc5d1f9424_23 : Rule :=
  ⟨⟨"供热期间，供热单位", .duty, "保证居民热用户卧室、起居室温度不低于二十摄氏度"⟩, ⟨"其他部位温度", .duty, "符合设计规范标准要求"⟩⟩
theorem rule_99fc5d1f9424_23 (a b : Evidence) :
    review check_99fc5d1f9424_23 a b =
      (interpret check_99fc5d1f9424_23.first.mode .yes, interpret check_99fc5d1f9424_23.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_23.first = .yes ∧ a.occurrence check_99fc5d1f9424_23.first = .yes) ∧
      (b.applies check_99fc5d1f9424_23.second = .yes ∧ b.occurrence check_99fc5d1f9424_23.second = .yes) :=
  review_iff check_99fc5d1f9424_23 a b
example : tests check_99fc5d1f9424_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十八条（节选）　供热设施保修期满后，建设单位应当按照国家标准和有关规定及时将其建设的供热管网、换热站等共用供热设施移交供热单位运营管理，同时移交工程图纸等相关资料，供热单位应当接收。
同句分段核对义务与义务
-/
def check_99fc5d1f9424_38 : Rule :=
  ⟨⟨"供热设施保修期满后，建设单位", .duty, "按照国家标准和有关规定及时将其建设的供热管网、换热站等共用供热设施移交供热单位运营管理，同时移交工程图纸等相关资料"⟩, ⟨"供热单位", .duty, "接收"⟩⟩
theorem rule_99fc5d1f9424_38 (a b : Evidence) :
    review check_99fc5d1f9424_38 a b =
      (interpret check_99fc5d1f9424_38.first.mode .yes, interpret check_99fc5d1f9424_38.second.mode .yes) ↔
      (a.applies check_99fc5d1f9424_38.first = .yes ∧ a.occurrence check_99fc5d1f9424_38.first = .yes) ∧
      (b.applies check_99fc5d1f9424_38.second = .yes ∧ b.occurrence check_99fc5d1f9424_38.second = .yes) :=
  review_iff check_99fc5d1f9424_38 a b
example : tests check_99fc5d1f9424_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十六条（节选）　基建工地、农田水利、市政建设等临时性用电的，供电企业应当提供临时电源，临时用户应当与供电企业签订临时供用电合同。
同句分段核对义务与义务
-/
def check_83a6481c4672_16 : Rule :=
  ⟨⟨"基建工地、农田水利、市政建设等临时性用电的，供电企业", .duty, "提供临时电源"⟩, ⟨"临时用户", .duty, "与供电企业签订临时供用电合同"⟩⟩
theorem rule_83a6481c4672_16 (a b : Evidence) :
    review check_83a6481c4672_16 a b =
      (interpret check_83a6481c4672_16.first.mode .yes, interpret check_83a6481c4672_16.second.mode .yes) ↔
      (a.applies check_83a6481c4672_16.first = .yes ∧ a.occurrence check_83a6481c4672_16.first = .yes) ∧
      (b.applies check_83a6481c4672_16.second = .yes ∧ b.occurrence check_83a6481c4672_16.second = .yes) :=
  review_iff check_83a6481c4672_16 a b
example : tests check_83a6481c4672_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十七条（节选）　供电企业对特定用户中止供电不得影响其他用户正常用电，不得影响社会公共利益或者危害公共安全。
同句分段核对禁止与禁止
-/
def check_83a6481c4672_37 : Rule :=
  ⟨⟨"供电企业对特定用户中止供电", .ban, "影响其他用户正常用电"⟩, ⟨"", .ban, "影响社会公共利益或者危害公共安全"⟩⟩
theorem rule_83a6481c4672_37 (a b : Evidence) :
    review check_83a6481c4672_37 a b =
      (interpret check_83a6481c4672_37.first.mode .yes, interpret check_83a6481c4672_37.second.mode .yes) ↔
      (a.applies check_83a6481c4672_37.first = .yes ∧ a.occurrence check_83a6481c4672_37.first = .yes) ∧
      (b.applies check_83a6481c4672_37.second = .yes ∧ b.occurrence check_83a6481c4672_37.second = .yes) :=
  review_iff check_83a6481c4672_37 a b
example : tests check_83a6481c4672_37 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十三条（节选）　高等院校、研究开发机构等事业单位的科技人员经所在单位同意，可以在企业兼职从事科技成果转化，并按规定获得奖励和报酬，也可以带科研项目和科技成果离岗或者在岗创业。
同句分段核对可选行为与可选行为
-/
def check_5b27dbb86639_13 : Rule :=
  ⟨⟨"高等院校、研究开发机构等事业单位的科技人员经所在单位同意，", .option, "在企业兼职从事科技成果转化，并按规定获得奖励和报酬"⟩, ⟨"也", .option, "带科研项目和科技成果离岗或者在岗创业"⟩⟩
theorem rule_5b27dbb86639_13 (a b : Evidence) :
    review check_5b27dbb86639_13 a b =
      (interpret check_5b27dbb86639_13.first.mode .yes, interpret check_5b27dbb86639_13.second.mode .yes) ↔
      (a.applies check_5b27dbb86639_13.first = .yes ∧ a.occurrence check_5b27dbb86639_13.first = .yes) ∧
      (b.applies check_5b27dbb86639_13.second = .yes ∧ b.occurrence check_5b27dbb86639_13.second = .yes) :=
  review_iff check_5b27dbb86639_13 a b
example : tests check_5b27dbb86639_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十一条（节选）　经营者按照国家规定或者向消费者的承诺，承担包修、包换、包退或者其他责任的，应当按照国家规定或者承诺履行，不得故意拖延或者无理拒绝。
同句分段核对义务与禁止
-/
def check_3bcca7453f14_21 : Rule :=
  ⟨⟨"经营者按照国家规定或者向消费者的承诺，承担包修、包换、包退或者其他责任的，", .duty, "按照国家规定或者承诺履行"⟩, ⟨"", .ban, "故意拖延或者无理拒绝"⟩⟩
theorem rule_3bcca7453f14_21 (a b : Evidence) :
    review check_3bcca7453f14_21 a b =
      (interpret check_3bcca7453f14_21.first.mode .yes, interpret check_3bcca7453f14_21.second.mode .yes) ↔
      (a.applies check_3bcca7453f14_21.first = .yes ∧ a.occurrence check_3bcca7453f14_21.first = .yes) ∧
      (b.applies check_3bcca7453f14_21.second = .yes ∧ b.occurrence check_3bcca7453f14_21.second = .yes) :=
  review_iff check_3bcca7453f14_21 a b
example : tests check_3bcca7453f14_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十七条（节选）　消费者和经营者对商品质量或者服务质量有争议的，可以由双方约定的鉴定部门鉴定，也可以由受理申诉的行政部门或者受理投诉的消费者组织委托具备资格的鉴定人鉴定。
同句分段核对可选行为与可选行为
-/
def check_3bcca7453f14_27 : Rule :=
  ⟨⟨"消费者和经营者对商品质量或者服务质量有争议的，", .option, "由双方约定的鉴定部门鉴定"⟩, ⟨"也", .option, "由受理申诉的行政部门或者受理投诉的消费者组织委托具备资格的鉴定人鉴定"⟩⟩
theorem rule_3bcca7453f14_27 (a b : Evidence) :
    review check_3bcca7453f14_27 a b =
      (interpret check_3bcca7453f14_27.first.mode .yes, interpret check_3bcca7453f14_27.second.mode .yes) ↔
      (a.applies check_3bcca7453f14_27.first = .yes ∧ a.occurrence check_3bcca7453f14_27.first = .yes) ∧
      (b.applies check_3bcca7453f14_27.second = .yes ∧ b.occurrence check_3bcca7453f14_27.second = .yes) :=
  review_iff check_3bcca7453f14_27 a b
example : tests check_3bcca7453f14_27 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十三条（节选）　对破坏公共文化设施或者扰乱公共文化服务秩序的行为，公共文化设施管理单位有权劝阻、制止；对经劝阻、制止仍不停止破坏公共文化设施或者扰乱公共文化服务秩序的，公共文化设施管理单位可以停止提供服务。
同句分段核对权利与可选行为
-/
def check_c500cf2f13d9_23 : Rule :=
  ⟨⟨"对破坏公共文化设施或者扰乱公共文化服务秩序的行为，公共文化设施管理单位", .right, "劝阻、制止"⟩, ⟨"对经劝阻、制止仍不停止破坏公共文化设施或者扰乱公共文化服务秩序的，公共文化设施管理单位", .option, "停止提供服务"⟩⟩
theorem rule_c500cf2f13d9_23 (a b : Evidence) :
    review check_c500cf2f13d9_23 a b =
      (interpret check_c500cf2f13d9_23.first.mode .yes, interpret check_c500cf2f13d9_23.second.mode .yes) ↔
      (a.applies check_c500cf2f13d9_23.first = .yes ∧ a.occurrence check_c500cf2f13d9_23.first = .yes) ∧
      (b.applies check_c500cf2f13d9_23.second = .yes ∧ b.occurrence check_c500cf2f13d9_23.second = .yes) :=
  review_iff check_c500cf2f13d9_23 a b
example : tests check_c500cf2f13d9_23 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十四条（节选）　跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施的，以及在公路用地范围内架设、埋设管线、电缆等设施的，应当事先经交通运输主管部门批准，所修建、架设或者埋设的设施应当符合公路工程技术标准的要求。
同句分段核对义务与义务
-/
def check_1db3dfbe6d54_14 : Rule :=
  ⟨⟨"跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施的，以及在公路用地范围内架设、埋设管线、电缆等设施的，", .duty, "事先经交通运输主管部门批准"⟩, ⟨"所修建、架设或者埋设的设施", .duty, "符合公路工程技术标准的要求"⟩⟩
theorem rule_1db3dfbe6d54_14 (a b : Evidence) :
    review check_1db3dfbe6d54_14 a b =
      (interpret check_1db3dfbe6d54_14.first.mode .yes, interpret check_1db3dfbe6d54_14.second.mode .yes) ↔
      (a.applies check_1db3dfbe6d54_14.first = .yes ∧ a.occurrence check_1db3dfbe6d54_14.first = .yes) ∧
      (b.applies check_1db3dfbe6d54_14.second = .yes ∧ b.occurrence check_1db3dfbe6d54_14.second = .yes) :=
  review_iff check_1db3dfbe6d54_14 a b
example : tests check_1db3dfbe6d54_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十五条（节选）　任何组织和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、损坏养老服务设施。
同句分段核对禁止与禁止
-/
def check_89febef5e369_15 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质"⟩, ⟨"", .ban, "侵占、损坏养老服务设施"⟩⟩
theorem rule_89febef5e369_15 (a b : Evidence) :
    review check_89febef5e369_15 a b =
      (interpret check_89febef5e369_15.first.mode .yes, interpret check_89febef5e369_15.second.mode .yes) ↔
      (a.applies check_89febef5e369_15.first = .yes ∧ a.occurrence check_89febef5e369_15.first = .yes) ∧
      (b.applies check_89febef5e369_15.second = .yes ∧ b.occurrence check_89febef5e369_15.second = .yes) :=
  review_iff check_89febef5e369_15 a b
example : tests check_89febef5e369_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十九条（节选）　养老服务主管部门应当建立为老年人志愿服务时间储蓄制度，志愿者可以根据其志愿服务时间储蓄优先享受社会养老服务。
同句分段核对义务与可选行为
-/
def check_89febef5e369_39 : Rule :=
  ⟨⟨"养老服务主管部门", .duty, "建立为老年人志愿服务时间储蓄制度"⟩, ⟨"志愿者", .option, "根据其志愿服务时间储蓄优先享受社会养老服务"⟩⟩
theorem rule_89febef5e369_39 (a b : Evidence) :
    review check_89febef5e369_39 a b =
      (interpret check_89febef5e369_39.first.mode .yes, interpret check_89febef5e369_39.second.mode .yes) ↔
      (a.applies check_89febef5e369_39.first = .yes ∧ a.occurrence check_89febef5e369_39.first = .yes) ∧
      (b.applies check_89febef5e369_39.second = .yes ∧ b.occurrence check_89febef5e369_39.second = .yes) :=
  review_iff check_89febef5e369_39 a b
example : tests check_89febef5e369_39 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十二条（节选）　拖拉机及其挂车的车身或者车厢后部应当喷涂放大的牌号，字样应当端正并保持清晰。
同句分段核对义务与义务
-/
def check_d56eaefacec4_12 : Rule :=
  ⟨⟨"拖拉机及其挂车的车身或者车厢后部", .duty, "喷涂放大的牌号"⟩, ⟨"字样", .duty, "端正并保持清晰"⟩⟩
theorem rule_d56eaefacec4_12 (a b : Evidence) :
    review check_d56eaefacec4_12 a b =
      (interpret check_d56eaefacec4_12.first.mode .yes, interpret check_d56eaefacec4_12.second.mode .yes) ↔
      (a.applies check_d56eaefacec4_12.first = .yes ∧ a.occurrence check_d56eaefacec4_12.first = .yes) ∧
      (b.applies check_d56eaefacec4_12.second = .yes ∧ b.occurrence check_d56eaefacec4_12.second = .yes) :=
  review_iff check_d56eaefacec4_12 a b
example : tests check_d56eaefacec4_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十七条（节选）　拖拉机、联合收割机驾驶操作人员应当接受农业机械驾驶操作专业培训，并参加县级以上人民政府农业机械化主管部门组织的考试；考试合格的，农业机械化主管部门应当在两个工作日内核发相应的驾驶操作证件。
同句分段核对义务与义务
-/
def check_d56eaefacec4_17 : Rule :=
  ⟨⟨"拖拉机、联合收割机驾驶操作人员", .duty, "接受农业机械驾驶操作专业培训，并参加县级以上人民政府农业机械化主管部门组织的考试"⟩, ⟨"考试合格的，农业机械化主管部门", .duty, "在两个工作日内核发相应的驾驶操作证件"⟩⟩
theorem rule_d56eaefacec4_17 (a b : Evidence) :
    review check_d56eaefacec4_17 a b =
      (interpret check_d56eaefacec4_17.first.mode .yes, interpret check_d56eaefacec4_17.second.mode .yes) ↔
      (a.applies check_d56eaefacec4_17.first = .yes ∧ a.occurrence check_d56eaefacec4_17.first = .yes) ∧
      (b.applies check_d56eaefacec4_17.second = .yes ∧ b.occurrence check_d56eaefacec4_17.second = .yes) :=
  review_iff check_d56eaefacec4_17 a b
example : tests check_d56eaefacec4_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十六条（节选）　农村公路可以通过公开招标选择养护单位，也可以实行建设、改造和养护一体化招标确定养护单位。
同句分段核对可选行为与可选行为
-/
def check_3fc55f51e8dd_16 : Rule :=
  ⟨⟨"农村公路", .option, "通过公开招标选择养护单位"⟩, ⟨"也", .option, "实行建设、改造和养护一体化招标确定养护单位"⟩⟩
theorem rule_3fc55f51e8dd_16 (a b : Evidence) :
    review check_3fc55f51e8dd_16 a b =
      (interpret check_3fc55f51e8dd_16.first.mode .yes, interpret check_3fc55f51e8dd_16.second.mode .yes) ↔
      (a.applies check_3fc55f51e8dd_16.first = .yes ∧ a.occurrence check_3fc55f51e8dd_16.first = .yes) ∧
      (b.applies check_3fc55f51e8dd_16.second = .yes ∧ b.occurrence check_3fc55f51e8dd_16.second = .yes) :=
  review_iff check_3fc55f51e8dd_16 a b
example : tests check_3fc55f51e8dd_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十条（节选）　农村公路属性不得擅自变更；确需变更的，应当依法办理变更手续。
同句分段核对禁止与义务
-/
def check_3fc55f51e8dd_20 : Rule :=
  ⟨⟨"农村公路属性", .ban, "擅自变更"⟩, ⟨"确需变更的，", .duty, "依法办理变更手续"⟩⟩
theorem rule_3fc55f51e8dd_20 (a b : Evidence) :
    review check_3fc55f51e8dd_20 a b =
      (interpret check_3fc55f51e8dd_20.first.mode .yes, interpret check_3fc55f51e8dd_20.second.mode .yes) ↔
      (a.applies check_3fc55f51e8dd_20.first = .yes ∧ a.occurrence check_3fc55f51e8dd_20.first = .yes) ∧
      (b.applies check_3fc55f51e8dd_20.second = .yes ∧ b.occurrence check_3fc55f51e8dd_20.second = .yes) :=
  review_iff check_3fc55f51e8dd_20 a b
example : tests check_3fc55f51e8dd_20 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第六条（节选）　各级人民政府应当鼓励劳动者自主创业，有关部门应当简化立项、审批、办证等程序，提高办事效率，为劳动者自主创业提供便利。
同句分段核对义务与义务
-/
def check_5f8ced0e476d_6 : Rule :=
  ⟨⟨"各级人民政府", .duty, "鼓励劳动者自主创业"⟩, ⟨"有关部门", .duty, "简化立项、审批、办证等程序，提高办事效率，为劳动者自主创业提供便利"⟩⟩
theorem rule_5f8ced0e476d_6 (a b : Evidence) :
    review check_5f8ced0e476d_6 a b =
      (interpret check_5f8ced0e476d_6.first.mode .yes, interpret check_5f8ced0e476d_6.second.mode .yes) ↔
      (a.applies check_5f8ced0e476d_6.first = .yes ∧ a.occurrence check_5f8ced0e476d_6.first = .yes) ∧
      (b.applies check_5f8ced0e476d_6.second = .yes ∧ b.occurrence check_5f8ced0e476d_6.second = .yes) :=
  review_iff check_5f8ced0e476d_6 a b
example : tests check_5f8ced0e476d_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十五条（节选）　司法鉴定机构对同一鉴定事项，应当指定或者选择两名司法鉴定人进行鉴定；对复杂、疑难或者特殊鉴定事项，可以指定或者选择多名司法鉴定人进行鉴定。
同句分段核对义务与可选行为
-/
def check_9325cd749710_25 : Rule :=
  ⟨⟨"司法鉴定机构对同一鉴定事项，", .duty, "指定或者选择两名司法鉴定人进行鉴定"⟩, ⟨"对复杂、疑难或者特殊鉴定事项，", .option, "指定或者选择多名司法鉴定人进行鉴定"⟩⟩
theorem rule_9325cd749710_25 (a b : Evidence) :
    review check_9325cd749710_25 a b =
      (interpret check_9325cd749710_25.first.mode .yes, interpret check_9325cd749710_25.second.mode .yes) ↔
      (a.applies check_9325cd749710_25.first = .yes ∧ a.occurrence check_9325cd749710_25.first = .yes) ∧
      (b.applies check_9325cd749710_25.second = .yes ∧ b.occurrence check_9325cd749710_25.second = .yes) :=
  review_iff check_9325cd749710_25 a b
example : tests check_9325cd749710_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十九条（节选）　备案审查工作机构、有关专门委员会、工作委员会在审查中发现规范性文件可能存在本条例第三章第二节规定情形的，可以与制定机关交换意见，制定机关应当在三十日内作出说明并反馈意见。
同句分段核对可选行为与义务
-/
def check_3643bcdc3a72_29 : Rule :=
  ⟨⟨"备案审查工作机构、有关专门委员会、工作委员会在审查中发现规范性文件可能存在本条例第三章第二节规定情形的，", .option, "与制定机关交换意见"⟩, ⟨"制定机关", .duty, "在三十日内作出说明并反馈意见"⟩⟩
theorem rule_3643bcdc3a72_29 (a b : Evidence) :
    review check_3643bcdc3a72_29 a b =
      (interpret check_3643bcdc3a72_29.first.mode .yes, interpret check_3643bcdc3a72_29.second.mode .yes) ↔
      (a.applies check_3643bcdc3a72_29.first = .yes ∧ a.occurrence check_3643bcdc3a72_29.first = .yes) ∧
      (b.applies check_3643bcdc3a72_29.second = .yes ∧ b.occurrence check_3643bcdc3a72_29.second = .yes) :=
  review_iff check_3643bcdc3a72_29 a b
example : tests check_3643bcdc3a72_29 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十一条（节选）　备案审查工作机构应当将审查情况向审查要求或者审查建议提起人进行反馈，并可以向社会公开。
同句分段核对义务与可选行为
-/
def check_3643bcdc3a72_41 : Rule :=
  ⟨⟨"备案审查工作机构", .duty, "将审查情况向审查要求或者审查建议提起人进行反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_3643bcdc3a72_41 (a b : Evidence) :
    review check_3643bcdc3a72_41 a b =
      (interpret check_3643bcdc3a72_41.first.mode .yes, interpret check_3643bcdc3a72_41.second.mode .yes) ↔
      (a.applies check_3643bcdc3a72_41.first = .yes ∧ a.occurrence check_3643bcdc3a72_41.first = .yes) ∧
      (b.applies check_3643bcdc3a72_41.second = .yes ∧ b.occurrence check_3643bcdc3a72_41.second = .yes) :=
  review_iff check_3643bcdc3a72_41 a b
example : tests check_3643bcdc3a72_41 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十四条（节选）　在城镇开发边界外不得进行城镇集中建设，不得设立各类开发区。
同句分段核对禁止与禁止
-/
def check_2621b1950e60_34 : Rule :=
  ⟨⟨"在城镇开发边界外", .ban, "进行城镇集中建设"⟩, ⟨"", .ban, "设立各类开发区"⟩⟩
theorem rule_2621b1950e60_34 (a b : Evidence) :
    review check_2621b1950e60_34 a b =
      (interpret check_2621b1950e60_34.first.mode .yes, interpret check_2621b1950e60_34.second.mode .yes) ↔
      (a.applies check_2621b1950e60_34.first = .yes ∧ a.occurrence check_2621b1950e60_34.first = .yes) ∧
      (b.applies check_2621b1950e60_34.second = .yes ∧ b.occurrence check_2621b1950e60_34.second = .yes) :=
  review_iff check_2621b1950e60_34 a b
example : tests check_2621b1950e60_34 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十一条（节选）　国土空间建设活动应当符合国土空间规划；法律、法规规定需要取得规划许可的，应当依法取得规划许可。
同句分段核对义务与义务
-/
def check_2621b1950e60_41 : Rule :=
  ⟨⟨"国土空间建设活动", .duty, "符合国土空间规划"⟩, ⟨"法律、法规规定需要取得规划许可的，", .duty, "依法取得规划许可"⟩⟩
theorem rule_2621b1950e60_41 (a b : Evidence) :
    review check_2621b1950e60_41 a b =
      (interpret check_2621b1950e60_41.first.mode .yes, interpret check_2621b1950e60_41.second.mode .yes) ↔
      (a.applies check_2621b1950e60_41.first = .yes ∧ a.occurrence check_2621b1950e60_41.first = .yes) ∧
      (b.applies check_2621b1950e60_41.second = .yes ∧ b.occurrence check_2621b1950e60_41.second = .yes) :=
  review_iff check_2621b1950e60_41 a b
example : tests check_2621b1950e60_41 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十六条（节选）　建设单位或者个人应当按照规划条件进行建设；确需变更规划条件的，应当向设区的市、县（市）人民政府自然资源主管部门提出申请。
同句分段核对义务与义务
-/
def check_2621b1950e60_46 : Rule :=
  ⟨⟨"建设单位或者个人", .duty, "按照规划条件进行建设"⟩, ⟨"确需变更规划条件的，", .duty, "向设区的市、县（市）人民政府自然资源主管部门提出申请"⟩⟩
theorem rule_2621b1950e60_46 (a b : Evidence) :
    review check_2621b1950e60_46 a b =
      (interpret check_2621b1950e60_46.first.mode .yes, interpret check_2621b1950e60_46.second.mode .yes) ↔
      (a.applies check_2621b1950e60_46.first = .yes ∧ a.occurrence check_2621b1950e60_46.first = .yes) ∧
      (b.applies check_2621b1950e60_46.second = .yes ∧ b.occurrence check_2621b1950e60_46.second = .yes) :=
  review_iff check_2621b1950e60_46 a b
example : tests check_2621b1950e60_46 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
同句分段核对义务与禁止
-/
def check_2621b1950e60_60 : Rule :=
  ⟨⟨"被监督检查的单位和人员", .duty, "予以配合"⟩, ⟨"", .ban, "妨碍和阻挠依法进行的监督检查活动"⟩⟩
theorem rule_2621b1950e60_60 (a b : Evidence) :
    review check_2621b1950e60_60 a b =
      (interpret check_2621b1950e60_60.first.mode .yes, interpret check_2621b1950e60_60.second.mode .yes) ↔
      (a.applies check_2621b1950e60_60.first = .yes ∧ a.occurrence check_2621b1950e60_60.first = .yes) ∧
      (b.applies check_2621b1950e60_60.second = .yes ∧ b.occurrence check_2621b1950e60_60.second = .yes) :=
  review_iff check_2621b1950e60_60 a b
example : tests check_2621b1950e60_60 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十四条（节选）　任何单位和个人有权对国土空间规划的制定和实施提出意见和建议，有权就涉及其利害关系的国土空间开发保护活动是否符合国土空间规划，向县级以上人民政府自然资源主管部门或者其他有关部门查询。
同句分段核对权利与权利
-/
def check_2621b1950e60_64 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对国土空间规划的制定和实施提出意见和建议"⟩, ⟨"", .right, "就涉及其利害关系的国土空间开发保护活动是否符合国土空间规划，向县级以上人民政府自然资源主管部门或者其他有关部门查询"⟩⟩
theorem rule_2621b1950e60_64 (a b : Evidence) :
    review check_2621b1950e60_64 a b =
      (interpret check_2621b1950e60_64.first.mode .yes, interpret check_2621b1950e60_64.second.mode .yes) ↔
      (a.applies check_2621b1950e60_64.first = .yes ∧ a.occurrence check_2621b1950e60_64.first = .yes) ∧
      (b.applies check_2621b1950e60_64.second = .yes ∧ b.occurrence check_2621b1950e60_64.second = .yes) :=
  review_iff check_2621b1950e60_64 a b
example : tests check_2621b1950e60_64 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十条（节选）　土地利用年度计划包括农用地转用计划指标、耕地保有量计划指标和土地开发整理计划指标等，没有农用地转用计划指标或者超过农用地转用计划指标的，不得批准新增建设用地；节约的农用地转用计划指标，经自治区人民政府自然资源主管部门核准，可以结转下一年度继续使用。
同句分段核对禁止与可选行为
-/
def check_ff1f1d0a0ad6_10 : Rule :=
  ⟨⟨"土地利用年度计划包括农用地转用计划指标、耕地保有量计划指标和土地开发整理计划指标等，没有农用地转用计划指标或者超过农用地转用计划指标的，", .ban, "批准新增建设用地"⟩, ⟨"节约的农用地转用计划指标，经自治区人民政府自然资源主管部门核准，", .option, "结转下一年度继续使用"⟩⟩
theorem rule_ff1f1d0a0ad6_10 (a b : Evidence) :
    review check_ff1f1d0a0ad6_10 a b =
      (interpret check_ff1f1d0a0ad6_10.first.mode .yes, interpret check_ff1f1d0a0ad6_10.second.mode .yes) ↔
      (a.applies check_ff1f1d0a0ad6_10.first = .yes ∧ a.occurrence check_ff1f1d0a0ad6_10.first = .yes) ∧
      (b.applies check_ff1f1d0a0ad6_10.second = .yes ∧ b.occurrence check_ff1f1d0a0ad6_10.second = .yes) :=
  review_iff check_ff1f1d0a0ad6_10 a b
example : tests check_ff1f1d0a0ad6_10 =
    [.breach, .unused, .notSeen, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .breach] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十四条（节选）　上一级人民政府应当与下一级人民政府签订永久基本农田保护责任书，乡（镇）人民政府应当与农村集体经济组织或者村民委员会签订永久基本农田保护责任书，明确保护职责。
同句分段核对义务与义务
-/
def check_ff1f1d0a0ad6_14 : Rule :=
  ⟨⟨"上一级人民政府", .duty, "与下一级人民政府签订永久基本农田保护责任书"⟩, ⟨"乡（镇）人民政府", .duty, "与农村集体经济组织或者村民委员会签订永久基本农田保护责任书，明确保护职责"⟩⟩
theorem rule_ff1f1d0a0ad6_14 (a b : Evidence) :
    review check_ff1f1d0a0ad6_14 a b =
      (interpret check_ff1f1d0a0ad6_14.first.mode .yes, interpret check_ff1f1d0a0ad6_14.second.mode .yes) ↔
      (a.applies check_ff1f1d0a0ad6_14.first = .yes ∧ a.occurrence check_ff1f1d0a0ad6_14.first = .yes) ∧
      (b.applies check_ff1f1d0a0ad6_14.second = .yes ∧ b.occurrence check_ff1f1d0a0ad6_14.second = .yes) :=
  review_iff check_ff1f1d0a0ad6_14 a b
example : tests check_ff1f1d0a0ad6_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十一条（节选）　县级以上人民政府自然资源主管部门应当将土壤环境管理要求纳入国土空间规划，土地利用应当符合土壤环境质量要求。
同句分段核对义务与义务
-/
def check_92d345c53998_11 : Rule :=
  ⟨⟨"县级以上人民政府自然资源主管部门", .duty, "将土壤环境管理要求纳入国土空间规划"⟩, ⟨"土地利用", .duty, "符合土壤环境质量要求"⟩⟩
theorem rule_92d345c53998_11 (a b : Evidence) :
    review check_92d345c53998_11 a b =
      (interpret check_92d345c53998_11.first.mode .yes, interpret check_92d345c53998_11.second.mode .yes) ↔
      (a.applies check_92d345c53998_11.first = .yes ∧ a.occurrence check_92d345c53998_11.first = .yes) ∧
      (b.applies check_92d345c53998_11.second = .yes ∧ b.occurrence check_92d345c53998_11.second = .yes) :=
  review_iff check_92d345c53998_11 a b
example : tests check_92d345c53998_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十五条（节选）　收购入库的储备粮原粮应当为最近粮食生产季生产的新粮，各项指标应当符合国家标准中等（含）以上质量标准、宜存标准和食品安全等标准。
同句分段核对义务与义务
-/
def check_1fdda9137c3d_15 : Rule :=
  ⟨⟨"收购入库的储备粮原粮", .duty, "为最近粮食生产季生产的新粮"⟩, ⟨"各项指标", .duty, "符合国家标准中等（含）以上质量标准、宜存标准和食品安全等标准"⟩⟩
theorem rule_1fdda9137c3d_15 (a b : Evidence) :
    review check_1fdda9137c3d_15 a b =
      (interpret check_1fdda9137c3d_15.first.mode .yes, interpret check_1fdda9137c3d_15.second.mode .yes) ↔
      (a.applies check_1fdda9137c3d_15.first = .yes ∧ a.occurrence check_1fdda9137c3d_15.first = .yes) ∧
      (b.applies check_1fdda9137c3d_15.second = .yes ∧ b.occurrence check_1fdda9137c3d_15.second = .yes) :=
  review_iff check_1fdda9137c3d_15 a b
example : tests check_1fdda9137c3d_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十五条（节选）　承储主体应当加强对储备粮仓储设施的日常维护和修缮，各级财政部门应当给予适当支持。
同句分段核对义务与义务
-/
def check_1fdda9137c3d_25 : Rule :=
  ⟨⟨"承储主体", .duty, "加强对储备粮仓储设施的日常维护和修缮"⟩, ⟨"各级财政部门", .duty, "给予适当支持"⟩⟩
theorem rule_1fdda9137c3d_25 (a b : Evidence) :
    review check_1fdda9137c3d_25 a b =
      (interpret check_1fdda9137c3d_25.first.mode .yes, interpret check_1fdda9137c3d_25.second.mode .yes) ↔
      (a.applies check_1fdda9137c3d_25.first = .yes ∧ a.occurrence check_1fdda9137c3d_25.first = .yes) ∧
      (b.applies check_1fdda9137c3d_25.second = .yes ∧ b.occurrence check_1fdda9137c3d_25.second = .yes) :=
  review_iff check_1fdda9137c3d_25 a b
example : tests check_1fdda9137c3d_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十九条（节选）　储备粮原粮承储主体，应当在原粮轮换结束后及时组织验收，县级以上人民政府粮食和储备行政管理、财政等部门及农业发展银行应当对轮换情况进行监督检查。
同句分段核对义务与义务
-/
def check_1fdda9137c3d_29 : Rule :=
  ⟨⟨"储备粮原粮承储主体，", .duty, "在原粮轮换结束后及时组织验收"⟩, ⟨"县级以上人民政府粮食和储备行政管理、财政等部门及农业发展银行", .duty, "对轮换情况进行监督检查"⟩⟩
theorem rule_1fdda9137c3d_29 (a b : Evidence) :
    review check_1fdda9137c3d_29 a b =
      (interpret check_1fdda9137c3d_29.first.mode .yes, interpret check_1fdda9137c3d_29.second.mode .yes) ↔
      (a.applies check_1fdda9137c3d_29.first = .yes ∧ a.occurrence check_1fdda9137c3d_29.first = .yes) ∧
      (b.applies check_1fdda9137c3d_29.second = .yes ∧ b.occurrence check_1fdda9137c3d_29.second = .yes) :=
  review_iff check_1fdda9137c3d_29 a b
example : tests check_1fdda9137c3d_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十条（节选）　有关部门接到举报后，应当及时查处；举报事项属于其他部门职责范围的，应当及时移送其他部门处理。
同句分段核对义务与义务
-/
def check_1fdda9137c3d_40 : Rule :=
  ⟨⟨"有关部门接到举报后，", .duty, "及时查处"⟩, ⟨"举报事项属于其他部门职责范围的，", .duty, "及时移送其他部门处理"⟩⟩
theorem rule_1fdda9137c3d_40 (a b : Evidence) :
    review check_1fdda9137c3d_40 a b =
      (interpret check_1fdda9137c3d_40.first.mode .yes, interpret check_1fdda9137c3d_40.second.mode .yes) ↔
      (a.applies check_1fdda9137c3d_40.first = .yes ∧ a.occurrence check_1fdda9137c3d_40.first = .yes) ∧
      (b.applies check_1fdda9137c3d_40.second = .yes ∧ b.occurrence check_1fdda9137c3d_40.second = .yes) :=
  review_iff check_1fdda9137c3d_40 a b
example : tests check_1fdda9137c3d_40 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十三条（节选）　任何单位和个人不得非法向企业收取费用，不得无偿占用或者强迫压价购买开发企业的商品房。
同句分段核对禁止与禁止
-/
def check_e556c6cd0450_13 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法向企业收取费用"⟩, ⟨"", .ban, "无偿占用或者强迫压价购买开发企业的商品房"⟩⟩
theorem rule_e556c6cd0450_13 (a b : Evidence) :
    review check_e556c6cd0450_13 a b =
      (interpret check_e556c6cd0450_13.first.mode .yes, interpret check_e556c6cd0450_13.second.mode .yes) ↔
      (a.applies check_e556c6cd0450_13.first = .yes ∧ a.occurrence check_e556c6cd0450_13.first = .yes) ∧
      (b.applies check_e556c6cd0450_13.second = .yes ∧ b.occurrence check_e556c6cd0450_13.second = .yes) :=
  review_iff check_e556c6cd0450_13 a b
example : tests check_e556c6cd0450_13 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十条（节选）　房地产开发企业可以自行销售商品房，也可以委托依法成立的房地产中介服务机构销售商品房。
同句分段核对可选行为与可选行为
-/
def check_e556c6cd0450_30 : Rule :=
  ⟨⟨"房地产开发企业", .option, "自行销售商品房"⟩, ⟨"也", .option, "委托依法成立的房地产中介服务机构销售商品房"⟩⟩
theorem rule_e556c6cd0450_30 (a b : Evidence) :
    review check_e556c6cd0450_30 a b =
      (interpret check_e556c6cd0450_30.first.mode .yes, interpret check_e556c6cd0450_30.second.mode .yes) ↔
      (a.applies check_e556c6cd0450_30.first = .yes ∧ a.occurrence check_e556c6cd0450_30.first = .yes) ∧
      (b.applies check_e556c6cd0450_30.second = .yes ∧ b.occurrence check_e556c6cd0450_30.second = .yes) :=
  review_iff check_e556c6cd0450_30 a b
example : tests check_e556c6cd0450_30 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十一条（节选）　未取得商品房预售许可证的，不得有任何性质预售行为，不得向预购人收取任何预定性质的费用。
同句分段核对禁止与禁止
-/
def check_e556c6cd0450_31 : Rule :=
  ⟨⟨"未取得商品房预售许可证的，", .ban, "有任何性质预售行为"⟩, ⟨"", .ban, "向预购人收取任何预定性质的费用"⟩⟩
theorem rule_e556c6cd0450_31 (a b : Evidence) :
    review check_e556c6cd0450_31 a b =
      (interpret check_e556c6cd0450_31.first.mode .yes, interpret check_e556c6cd0450_31.second.mode .yes) ↔
      (a.applies check_e556c6cd0450_31.first = .yes ∧ a.occurrence check_e556c6cd0450_31.first = .yes) ∧
      (b.applies check_e556c6cd0450_31.second = .yes ∧ b.occurrence check_e556c6cd0450_31.second = .yes) :=
  review_iff check_e556c6cd0450_31 a b
example : tests check_e556c6cd0450_31 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十五条（节选）　房地产开发企业、房地产中介服务机构不得进行虚假广告宣传，商品房预售广告中必须载明商品房预售许可证的文号。
同句分段核对禁止与义务
-/
def check_e556c6cd0450_35 : Rule :=
  ⟨⟨"房地产开发企业、房地产中介服务机构", .ban, "进行虚假广告宣传"⟩, ⟨"商品房预售广告中", .duty, "载明商品房预售许可证的文号"⟩⟩
theorem rule_e556c6cd0450_35 (a b : Evidence) :
    review check_e556c6cd0450_35 a b =
      (interpret check_e556c6cd0450_35.first.mode .yes, interpret check_e556c6cd0450_35.second.mode .yes) ↔
      (a.applies check_e556c6cd0450_35.first = .yes ∧ a.occurrence check_e556c6cd0450_35.first = .yes) ∧
      (b.applies check_e556c6cd0450_35.second = .yes ∧ b.occurrence check_e556c6cd0450_35.second = .yes) :=
  review_iff check_e556c6cd0450_35 a b
example : tests check_e556c6cd0450_35 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十四条（节选）　城市绿化工程的设计应当委托持有相应资格证书的单位承担，设计方案应当以适应本地区自然条件的植物造景为主，实行乔木和灌木、常绿树和落叶树、树木和花草、平面绿化和立体绿化相结合，并适当配置泉、石、雕塑等景物。
同句分段核对义务与义务
-/
def check_b31bf001f97b_14 : Rule :=
  ⟨⟨"城市绿化工程的设计", .duty, "委托持有相应资格证书的单位承担"⟩, ⟨"设计方案", .duty, "以适应本地区自然条件的植物造景为主，实行乔木和灌木、常绿树和落叶树、树木和花草、平面绿化和立体绿化相结合，并适当配置泉、石、雕塑等景物"⟩⟩
theorem rule_b31bf001f97b_14 (a b : Evidence) :
    review check_b31bf001f97b_14 a b =
      (interpret check_b31bf001f97b_14.first.mode .yes, interpret check_b31bf001f97b_14.second.mode .yes) ↔
      (a.applies check_b31bf001f97b_14.first = .yes ∧ a.occurrence check_b31bf001f97b_14.first = .yes) ∧
      (b.applies check_b31bf001f97b_14.second = .yes ∧ b.occurrence check_b31bf001f97b_14.second = .yes) :=
  review_iff check_b31bf001f97b_14 a b
example : tests check_b31bf001f97b_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十四条（节选）　凡建有综合管廊的区域，改建、扩建管线的，应当纳入综合管廊；其他管线应当根据规划逐步迁入综合管廊。
同句分段核对义务与义务
-/
def check_fbf0b50c0bdb_24 : Rule :=
  ⟨⟨"凡建有综合管廊的区域，改建、扩建管线的，", .duty, "纳入综合管廊"⟩, ⟨"其他管线", .duty, "根据规划逐步迁入综合管廊"⟩⟩
theorem rule_fbf0b50c0bdb_24 (a b : Evidence) :
    review check_fbf0b50c0bdb_24 a b =
      (interpret check_fbf0b50c0bdb_24.first.mode .yes, interpret check_fbf0b50c0bdb_24.second.mode .yes) ↔
      (a.applies check_fbf0b50c0bdb_24.first = .yes ∧ a.occurrence check_fbf0b50c0bdb_24.first = .yes) ∧
      (b.applies check_fbf0b50c0bdb_24.second = .yes ∧ b.occurrence check_fbf0b50c0bdb_24.second = .yes) :=
  review_iff check_fbf0b50c0bdb_24 a b
example : tests check_fbf0b50c0bdb_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十一条（节选）　任何单位和个人不得擅自迁移、变更地下管线；确需迁移、变更的，应当依法办理相关手续。
同句分段核对禁止与义务
-/
def check_fbf0b50c0bdb_31 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自迁移、变更地下管线"⟩, ⟨"确需迁移、变更的，", .duty, "依法办理相关手续"⟩⟩
theorem rule_fbf0b50c0bdb_31 (a b : Evidence) :
    review check_fbf0b50c0bdb_31 a b =
      (interpret check_fbf0b50c0bdb_31.first.mode .yes, interpret check_fbf0b50c0bdb_31.second.mode .yes) ↔
      (a.applies check_fbf0b50c0bdb_31.first = .yes ∧ a.occurrence check_fbf0b50c0bdb_31.first = .yes) ∧
      (b.applies check_fbf0b50c0bdb_31.second = .yes ∧ b.occurrence check_fbf0b50c0bdb_31.second = .yes) :=
  review_iff check_fbf0b50c0bdb_31 a b
example : tests check_fbf0b50c0bdb_31 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十四条（节选）　县级以上人民代表大会代表、人民代表大会常务委员会组成人员中的妇女比例应当符合国家和自治区的有关规定，其中应当有适当数量的少数民族妇女。
同句分段核对义务与义务
-/
def check_16696bd43dac_14 : Rule :=
  ⟨⟨"县级以上人民代表大会代表、人民代表大会常务委员会组成人员中的妇女比例", .duty, "符合国家和自治区的有关规定"⟩, ⟨"其中", .duty, "有适当数量的少数民族妇女"⟩⟩
theorem rule_16696bd43dac_14 (a b : Evidence) :
    review check_16696bd43dac_14 a b =
      (interpret check_16696bd43dac_14.first.mode .yes, interpret check_16696bd43dac_14.second.mode .yes) ↔
      (a.applies check_16696bd43dac_14.first = .yes ∧ a.occurrence check_16696bd43dac_14.first = .yes) ∧
      (b.applies check_16696bd43dac_14.second = .yes ∧ b.occurrence check_16696bd43dac_14.second = .yes) :=
  review_iff check_16696bd43dac_14 a b
example : tests check_16696bd43dac_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十四条（节选）　离婚或者丧偶的妇女有权处分依法分割、继承所得的财产，任何组织和个人不得干涉。
同句分段核对权利与禁止
-/
def check_16696bd43dac_34 : Rule :=
  ⟨⟨"离婚或者丧偶的妇女", .right, "处分依法分割、继承所得的财产"⟩, ⟨"任何组织和个人", .ban, "干涉"⟩⟩
theorem rule_16696bd43dac_34 (a b : Evidence) :
    review check_16696bd43dac_34 a b =
      (interpret check_16696bd43dac_34.first.mode .yes, interpret check_16696bd43dac_34.second.mode .yes) ↔
      (a.applies check_16696bd43dac_34.first = .yes ∧ a.occurrence check_16696bd43dac_34.first = .yes) ∧
      (b.applies check_16696bd43dac_34.second = .yes ∧ b.occurrence check_16696bd43dac_34.second = .yes) :=
  review_iff check_16696bd43dac_34 a b
example : tests check_16696bd43dac_34 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）。
同句分段核对禁止与禁止
-/
def check_cb084507879e_3 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "强制公民信仰宗教或者不信仰宗教"⟩, ⟨"", .ban, "歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）"⟩⟩
theorem rule_cb084507879e_3 (a b : Evidence) :
    review check_cb084507879e_3 a b =
      (interpret check_cb084507879e_3.first.mode .yes, interpret check_cb084507879e_3.second.mode .yes) ↔
      (a.applies check_cb084507879e_3.first = .yes ∧ a.occurrence check_cb084507879e_3.first = .yes) ∧
      (b.applies check_cb084507879e_3.second = .yes ∧ b.occurrence check_cb084507879e_3.second = .yes) :=
  review_iff check_cb084507879e_3 a b
example : tests check_cb084507879e_3 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六条（节选）　各宗教应当巩固宗教制度民主改革成果，不得恢复宗教封建特权。
同句分段核对义务与禁止
-/
def check_cb084507879e_6 : Rule :=
  ⟨⟨"各宗教", .duty, "巩固宗教制度民主改革成果"⟩, ⟨"", .ban, "恢复宗教封建特权"⟩⟩
theorem rule_cb084507879e_6 (a b : Evidence) :
    review check_cb084507879e_6 a b =
      (interpret check_cb084507879e_6.first.mode .yes, interpret check_cb084507879e_6.second.mode .yes) ↔
      (a.applies check_cb084507879e_6.first = .yes ∧ a.occurrence check_cb084507879e_6.first = .yes) ∧
      (b.applies check_cb084507879e_6.second = .yes ∧ b.occurrence check_cb084507879e_6.second = .yes) :=
  review_iff check_cb084507879e_6 a b
example : tests check_cb084507879e_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十八条（节选）　宗教活动场所经批准建设完工并验收合格后，应当按照国家有关规定向县级人民政府宗教事务部门申请登记；未办理登记手续的，不得组织、举行宗教活动。
同句分段核对义务与禁止
-/
def check_cb084507879e_18 : Rule :=
  ⟨⟨"宗教活动场所经批准建设完工并验收合格后，", .duty, "按照国家有关规定向县级人民政府宗教事务部门申请登记"⟩, ⟨"未办理登记手续的，", .ban, "组织、举行宗教活动"⟩⟩
theorem rule_cb084507879e_18 (a b : Evidence) :
    review check_cb084507879e_18 a b =
      (interpret check_cb084507879e_18.first.mode .yes, interpret check_cb084507879e_18.second.mode .yes) ↔
      (a.applies check_cb084507879e_18.first = .yes ∧ a.occurrence check_cb084507879e_18.first = .yes) ∧
      (b.applies check_cb084507879e_18.second = .yes ∧ b.occurrence check_cb084507879e_18.second = .yes) :=
  review_iff check_cb084507879e_18 a b
example : tests check_cb084507879e_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十一条（节选）　宗教活动场所陈列物应当符合本宗教教义教规，不得出现损害国家利益和社会公共利益的内容。
同句分段核对义务与禁止
-/
def check_cb084507879e_21 : Rule :=
  ⟨⟨"宗教活动场所陈列物", .duty, "符合本宗教教义教规"⟩, ⟨"", .ban, "出现损害国家利益和社会公共利益的内容"⟩⟩
theorem rule_cb084507879e_21 (a b : Evidence) :
    review check_cb084507879e_21 a b =
      (interpret check_cb084507879e_21.first.mode .yes, interpret check_cb084507879e_21.second.mode .yes) ↔
      (a.applies check_cb084507879e_21.first = .yes ∧ a.occurrence check_cb084507879e_21.first = .yes) ∧
      (b.applies check_cb084507879e_21.second = .yes ∧ b.occurrence check_cb084507879e_21.second = .yes) :=
  review_iff check_cb084507879e_21 a b
example : tests check_cb084507879e_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十八条（节选）　在宗教活动场所内改建或者新建建筑物，应当由宗教活动场所向所在地县级人民政府宗教事务部门提出申请，县级人民政府宗教事务部门应当征求自然资源、住房城乡建设、文化旅游等有关部门以及所在地乡（镇）人民政府、街道办事处的意见。
同句分段核对义务与义务
-/
def check_cb084507879e_28 : Rule :=
  ⟨⟨"在宗教活动场所内改建或者新建建筑物，", .duty, "由宗教活动场所向所在地县级人民政府宗教事务部门提出申请"⟩, ⟨"县级人民政府宗教事务部门", .duty, "征求自然资源、住房城乡建设、文化旅游等有关部门以及所在地乡（镇）人民政府、街道办事处的意见"⟩⟩
theorem rule_cb084507879e_28 (a b : Evidence) :
    review check_cb084507879e_28 a b =
      (interpret check_cb084507879e_28.first.mode .yes, interpret check_cb084507879e_28.second.mode .yes) ↔
      (a.applies check_cb084507879e_28.first = .yes ∧ a.occurrence check_cb084507879e_28.first = .yes) ∧
      (b.applies check_cb084507879e_28.second = .yes ∧ b.occurrence check_cb084507879e_28.second = .yes) :=
  review_iff check_cb084507879e_28 a b
example : tests check_cb084507879e_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十二条（节选）　景区内有宗教活动场所的，景区管理组织应当为宗教活动场所开展正常宗教活动提供便利，不得干涉宗教活动场所的正常宗教活动和内部事务。
同句分段核对义务与禁止
-/
def check_cb084507879e_32 : Rule :=
  ⟨⟨"景区内有宗教活动场所的，景区管理组织", .duty, "为宗教活动场所开展正常宗教活动提供便利"⟩, ⟨"", .ban, "干涉宗教活动场所的正常宗教活动和内部事务"⟩⟩
theorem rule_cb084507879e_32 (a b : Evidence) :
    review check_cb084507879e_32 a b =
      (interpret check_cb084507879e_32.first.mode .yes, interpret check_cb084507879e_32.second.mode .yes) ↔
      (a.applies check_cb084507879e_32.first = .yes ∧ a.occurrence check_cb084507879e_32.first = .yes) ∧
      (b.applies check_cb084507879e_32.second = .yes ∧ b.occurrence check_cb084507879e_32.second = .yes) :=
  review_iff check_cb084507879e_32 a b
example : tests check_cb084507879e_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十条（节选）　举行宗教活动按照“谁组织、谁负责”和小型、就地、从简、安全、有序的原则进行，不得影响社会秩序、生产秩序和生活秩序，不得损害公民身体健康。
同句分段核对禁止与禁止
-/
def check_cb084507879e_40 : Rule :=
  ⟨⟨"举行宗教活动按照“谁组织、谁负责”和小型、就地、从简、安全、有序的原则进行，", .ban, "影响社会秩序、生产秩序和生活秩序"⟩, ⟨"", .ban, "损害公民身体健康"⟩⟩
theorem rule_cb084507879e_40 (a b : Evidence) :
    review check_cb084507879e_40 a b =
      (interpret check_cb084507879e_40.first.mode .yes, interpret check_cb084507879e_40.second.mode .yes) ↔
      (a.applies check_cb084507879e_40.first = .yes ∧ a.occurrence check_cb084507879e_40.first = .yes) ∧
      (b.applies check_cb084507879e_40.second = .yes ∧ b.occurrence check_cb084507879e_40.second = .yes) :=
  review_iff check_cb084507879e_40 a b
example : tests check_cb084507879e_40 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十五条（节选）　任何组织或者个人不得在宗教活动场所外设立乜贴箱、功德箱、奉献箱等宗教设施，不得在宗教活动场所外传教、布道和散发宗教类出版物、印刷品或者音像制品。
同句分段核对禁止与禁止
-/
def check_cb084507879e_45 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "在宗教活动场所外设立乜贴箱、功德箱、奉献箱等宗教设施"⟩, ⟨"", .ban, "在宗教活动场所外传教、布道和散发宗教类出版物、印刷品或者音像制品"⟩⟩
theorem rule_cb084507879e_45 (a b : Evidence) :
    review check_cb084507879e_45 a b =
      (interpret check_cb084507879e_45.first.mode .yes, interpret check_cb084507879e_45.second.mode .yes) ↔
      (a.applies check_cb084507879e_45.first = .yes ∧ a.occurrence check_cb084507879e_45.first = .yes) ∧
      (b.applies check_cb084507879e_45.second = .yes ∧ b.occurrence check_cb084507879e_45.second = .yes) :=
  review_iff check_cb084507879e_45 a b
example : tests check_cb084507879e_45 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十六条（节选）　任何组织或者个人不得销售、复制和散发非法印制或者非法进境的宗教类出版物、印刷品以及音像制品，不得在网上经销、发送宗教内部资料性出版物。
同句分段核对禁止与禁止
-/
def check_cb084507879e_46 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "销售、复制和散发非法印制或者非法进境的宗教类出版物、印刷品以及音像制品"⟩, ⟨"", .ban, "在网上经销、发送宗教内部资料性出版物"⟩⟩
theorem rule_cb084507879e_46 (a b : Evidence) :
    review check_cb084507879e_46 a b =
      (interpret check_cb084507879e_46.first.mode .yes, interpret check_cb084507879e_46.second.mode .yes) ↔
      (a.applies check_cb084507879e_46.first = .yes ∧ a.occurrence check_cb084507879e_46.first = .yes) ∧
      (b.applies check_cb084507879e_46.second = .yes ∧ b.occurrence check_cb084507879e_46.second = .yes) :=
  review_iff check_cb084507879e_46 a b
example : tests check_cb084507879e_46 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十条（节选）　转载转发宗教信息的，应当注明转载转发来源及发布时间等要素，不得转载未经审核发布的互联网宗教信息。
同句分段核对义务与禁止
-/
def check_cb084507879e_50 : Rule :=
  ⟨⟨"转载转发宗教信息的，", .duty, "注明转载转发来源及发布时间等要素"⟩, ⟨"", .ban, "转载未经审核发布的互联网宗教信息"⟩⟩
theorem rule_cb084507879e_50 (a b : Evidence) :
    review check_cb084507879e_50 a b =
      (interpret check_cb084507879e_50.first.mode .yes, interpret check_cb084507879e_50.second.mode .yes) ↔
      (a.applies check_cb084507879e_50.first = .yes ∧ a.occurrence check_cb084507879e_50.first = .yes) ∧
      (b.applies check_cb084507879e_50.second = .yes ∧ b.occurrence check_cb084507879e_50.second = .yes) :=
  review_iff check_cb084507879e_50 a b
example : tests check_cb084507879e_50 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十四条（节选）　宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同句分段核对义务与禁止
-/
def check_cb084507879e_54 : Rule :=
  ⟨⟨"宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入", .duty, "用于与其宗旨相符的活动以及公益慈善事业"⟩, ⟨"", .ban, "用于分配"⟩⟩
theorem rule_cb084507879e_54 (a b : Evidence) :
    review check_cb084507879e_54 a b =
      (interpret check_cb084507879e_54.first.mode .yes, interpret check_cb084507879e_54.second.mode .yes) ↔
      (a.applies check_cb084507879e_54.first = .yes ∧ a.occurrence check_cb084507879e_54.first = .yes) ∧
      (b.applies check_cb084507879e_54.second = .yes ∧ b.occurrence check_cb084507879e_54.second = .yes) :=
  review_iff check_cb084507879e_54 a b
example : tests check_cb084507879e_54 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十一条（节选）　各政党、各人民团体和选民或者代表依法推荐的代表候选人，都应当列入代表候选人名单，选举委员会或者人民代表大会主席团不得调换、增减。
同句分段核对义务与禁止
-/
def check_da67b11b6fa3_31 : Rule :=
  ⟨⟨"各政党、各人民团体和选民或者代表依法推荐的代表候选人，都", .duty, "列入代表候选人名单"⟩, ⟨"选举委员会或者人民代表大会主席团", .ban, "调换、增减"⟩⟩
theorem rule_da67b11b6fa3_31 (a b : Evidence) :
    review check_da67b11b6fa3_31 a b =
      (interpret check_da67b11b6fa3_31.first.mode .yes, interpret check_da67b11b6fa3_31.second.mode .yes) ↔
      (a.applies check_da67b11b6fa3_31.first = .yes ∧ a.occurrence check_da67b11b6fa3_31.first = .yes) ∧
      (b.applies check_da67b11b6fa3_31.second = .yes ∧ b.occurrence check_da67b11b6fa3_31.second = .yes) :=
  review_iff check_da67b11b6fa3_31 a b
example : tests check_da67b11b6fa3_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十一条（节选）　农产品标识标注应当准确、清晰、显著，使用文字应当规范。
同句分段核对义务与义务
-/
def check_06422e514f3a_31 : Rule :=
  ⟨⟨"农产品标识标注", .duty, "准确、清晰、显著"⟩, ⟨"使用文字", .duty, "规范"⟩⟩
theorem rule_06422e514f3a_31 (a b : Evidence) :
    review check_06422e514f3a_31 a b =
      (interpret check_06422e514f3a_31.first.mode .yes, interpret check_06422e514f3a_31.second.mode .yes) ↔
      (a.applies check_06422e514f3a_31.first = .yes ∧ a.occurrence check_06422e514f3a_31.first = .yes) ∧
      (b.applies check_06422e514f3a_31.second = .yes ∧ b.occurrence check_06422e514f3a_31.second = .yes) :=
  review_iff check_06422e514f3a_31 a b
example : tests check_06422e514f3a_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十一条（节选）　主任会议也可将审议意见研究处理情况的报告提请常务委员会会议审议，必要时，常务委员会可以组织开展跟踪监督或者跟踪检查，也可以委托本级人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查。
同句分段核对可选行为与可选行为
-/
def check_b4591d5a5cb1_51 : Rule :=
  ⟨⟨"主任会议也可将审议意见研究处理情况的报告提请常务委员会会议审议，必要时，常务委员会", .option, "组织开展跟踪监督或者跟踪检查"⟩, ⟨"也", .option, "委托本级人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查"⟩⟩
theorem rule_b4591d5a5cb1_51 (a b : Evidence) :
    review check_b4591d5a5cb1_51 a b =
      (interpret check_b4591d5a5cb1_51.first.mode .yes, interpret check_b4591d5a5cb1_51.second.mode .yes) ↔
      (a.applies check_b4591d5a5cb1_51.first = .yes ∧ a.occurrence check_b4591d5a5cb1_51.first = .yes) ∧
      (b.applies check_b4591d5a5cb1_51.second = .yes ∧ b.occurrence check_b4591d5a5cb1_51.second = .yes) :=
  review_iff check_b4591d5a5cb1_51 a b
example : tests check_b4591d5a5cb1_51 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十七条（节选）　居民委员会应当提前将会议时间、地点和拟讨论的事项等通知会议组成人员；遇有特殊情况的，可以临时通知。
同句分段核对义务与可选行为
-/
def check_db5c74670888_17 : Rule :=
  ⟨⟨"居民委员会", .duty, "提前将会议时间、地点和拟讨论的事项等通知会议组成人员"⟩, ⟨"遇有特殊情况的，", .option, "临时通知"⟩⟩
theorem rule_db5c74670888_17 (a b : Evidence) :
    review check_db5c74670888_17 a b =
      (interpret check_db5c74670888_17.first.mode .yes, interpret check_db5c74670888_17.second.mode .yes) ↔
      (a.applies check_db5c74670888_17.first = .yes ∧ a.occurrence check_db5c74670888_17.first = .yes) ∧
      (b.applies check_db5c74670888_17.second = .yes ∧ b.occurrence check_db5c74670888_17.second = .yes) :=
  review_iff check_db5c74670888_17 a b
example : tests check_db5c74670888_17 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第八条（节选）　企业、事业单位、社会组织的主要负责人不得兼任本单位工会主席、副主席，其近亲属不得作为本单位基层工会委员会成员。
同句分段核对禁止与禁止
-/
def check_14a8966173ab_8 : Rule :=
  ⟨⟨"企业、事业单位、社会组织的主要负责人", .ban, "兼任本单位工会主席、副主席"⟩, ⟨"其近亲属", .ban, "作为本单位基层工会委员会成员"⟩⟩
theorem rule_14a8966173ab_8 (a b : Evidence) :
    review check_14a8966173ab_8 a b =
      (interpret check_14a8966173ab_8.first.mode .yes, interpret check_14a8966173ab_8.second.mode .yes) ↔
      (a.applies check_14a8966173ab_8.first = .yes ∧ a.occurrence check_14a8966173ab_8.first = .yes) ∧
      (b.applies check_14a8966173ab_8.second = .yes ∧ b.occurrence check_14a8966173ab_8.second = .yes) :=
  review_iff check_14a8966173ab_8 a b
example : tests check_14a8966173ab_8 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十四条（节选）　上级工会可以派员帮助和指导用人单位的职工组建工会，任何单位和个人不得阻挠。
同句分段核对可选行为与禁止
-/
def check_14a8966173ab_14 : Rule :=
  ⟨⟨"上级工会", .option, "派员帮助和指导用人单位的职工组建工会"⟩, ⟨"任何单位和个人", .ban, "阻挠"⟩⟩
theorem rule_14a8966173ab_14 (a b : Evidence) :
    review check_14a8966173ab_14 a b =
      (interpret check_14a8966173ab_14.first.mode .yes, interpret check_14a8966173ab_14.second.mode .yes) ↔
      (a.applies check_14a8966173ab_14.first = .yes ∧ a.occurrence check_14a8966173ab_14.first = .yes) ∧
      (b.applies check_14a8966173ab_14.second = .yes ∧ b.occurrence check_14a8966173ab_14.second = .yes) :=
  review_iff check_14a8966173ab_14 a b
example : tests check_14a8966173ab_14 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十五条（节选）　任何组织和个人不得随意撤销、合并工会组织，不得将工会组织及其工作机构归属于其他部门。
同句分段核对禁止与禁止
-/
def check_14a8966173ab_15 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "随意撤销、合并工会组织"⟩, ⟨"", .ban, "将工会组织及其工作机构归属于其他部门"⟩⟩
theorem rule_14a8966173ab_15 (a b : Evidence) :
    review check_14a8966173ab_15 a b =
      (interpret check_14a8966173ab_15.first.mode .yes, interpret check_14a8966173ab_15.second.mode .yes) ↔
      (a.applies check_14a8966173ab_15.first = .yes ∧ a.occurrence check_14a8966173ab_15.first = .yes) ∧
      (b.applies check_14a8966173ab_15.second = .yes ∧ b.occurrence check_14a8966173ab_15.second = .yes) :=
  review_iff check_14a8966173ab_15 a b
example : tests check_14a8966173ab_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十三条（节选）　企业、事业单位、社会组织研究决定改制、解散、申请破产以及经营方面的重大问题，或者制定重要规章制度时，应当听取工会的意见，并通过职工代表大会或者其他形式听取职工的意见和建议；召开会议讨论有关工资、福利、劳动安全卫生、工作时间、休息休假、女职工保护和社会保险等涉及职工切身利益的问题，必须有工会代表参加。
同句分段核对义务与义务
-/
def check_14a8966173ab_33 : Rule :=
  ⟨⟨"企业、事业单位、社会组织研究决定改制、解散、申请破产以及经营方面的重大问题，或者制定重要规章制度时，", .duty, "听取工会的意见，并通过职工代表大会或者其他形式听取职工的意见和建议"⟩, ⟨"召开会议讨论有关工资、福利、劳动安全卫生、工作时间、休息休假、女职工保护和社会保险等涉及职工切身利益的问题，", .duty, "有工会代表参加"⟩⟩
theorem rule_14a8966173ab_33 (a b : Evidence) :
    review check_14a8966173ab_33 a b =
      (interpret check_14a8966173ab_33.first.mode .yes, interpret check_14a8966173ab_33.second.mode .yes) ↔
      (a.applies check_14a8966173ab_33.first = .yes ∧ a.occurrence check_14a8966173ab_33.first = .yes) ∧
      (b.applies check_14a8966173ab_33.second = .yes ∧ b.occurrence check_14a8966173ab_33.second = .yes) :=
  review_iff check_14a8966173ab_33 a b
example : tests check_14a8966173ab_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十七条（节选）　召集村民代表会议，应当提前五日将会议时间、地点和拟讨论的事项等通知会议组成人员；遇有特殊情况的，可以临时通知。
同句分段核对义务与可选行为
-/
def check_9726ff218fbc_17 : Rule :=
  ⟨⟨"召集村民代表会议，", .duty, "提前五日将会议时间、地点和拟讨论的事项等通知会议组成人员"⟩, ⟨"遇有特殊情况的，", .option, "临时通知"⟩⟩
theorem rule_9726ff218fbc_17 (a b : Evidence) :
    review check_9726ff218fbc_17 a b =
      (interpret check_9726ff218fbc_17.first.mode .yes, interpret check_9726ff218fbc_17.second.mode .yes) ↔
      (a.applies check_9726ff218fbc_17.first = .yes ∧ a.occurrence check_9726ff218fbc_17.first = .yes) ∧
      (b.applies check_9726ff218fbc_17.second = .yes ∧ b.occurrence check_9726ff218fbc_17.second = .yes) :=
  review_iff check_9726ff218fbc_17 a b
example : tests check_9726ff218fbc_17 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十六条（节选）　各级人民政府和农村基层组织应当组织和扶持农村残疾人从事种植业、养殖业、手工业和其他形式的生产劳动，有关部门应当在生产服务、技术指导、农用物资供应、农副产品购销和信贷等方面给予帮助。
同句分段核对义务与义务
-/
def check_fba39083c630_26 : Rule :=
  ⟨⟨"各级人民政府和农村基层组织", .duty, "组织和扶持农村残疾人从事种植业、养殖业、手工业和其他形式的生产劳动"⟩, ⟨"有关部门", .duty, "在生产服务、技术指导、农用物资供应、农副产品购销和信贷等方面给予帮助"⟩⟩
theorem rule_fba39083c630_26 (a b : Evidence) :
    review check_fba39083c630_26 a b =
      (interpret check_fba39083c630_26.first.mode .yes, interpret check_fba39083c630_26.second.mode .yes) ↔
      (a.applies check_fba39083c630_26.first = .yes ∧ a.occurrence check_fba39083c630_26.first = .yes) ∧
      (b.applies check_fba39083c630_26.second = .yes ∧ b.occurrence check_fba39083c630_26.second = .yes) :=
  review_iff check_fba39083c630_26 a b
example : tests check_fba39083c630_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第八条（节选）　水土保持设施应当与主体工程同时施工、同时投产使用；水土保持设施未经验收或者验收不合格的，生产建设项目不得投产使用。
同句分段核对义务与禁止
-/
def check_3d1da0e2e8d2_8 : Rule :=
  ⟨⟨"水土保持设施", .duty, "与主体工程同时施工、同时投产使用"⟩, ⟨"水土保持设施未经验收或者验收不合格的，生产建设项目", .ban, "投产使用"⟩⟩
theorem rule_3d1da0e2e8d2_8 (a b : Evidence) :
    review check_3d1da0e2e8d2_8 a b =
      (interpret check_3d1da0e2e8d2_8.first.mode .yes, interpret check_3d1da0e2e8d2_8.second.mode .yes) ↔
      (a.applies check_3d1da0e2e8d2_8.first = .yes ∧ a.occurrence check_3d1da0e2e8d2_8.first = .yes) ∧
      (b.applies check_3d1da0e2e8d2_8.second = .yes ∧ b.occurrence check_3d1da0e2e8d2_8.second = .yes) :=
  review_iff check_3d1da0e2e8d2_8 a b
example : tests check_3d1da0e2e8d2_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十三条（节选）　水资源规划应当向社会公开，规划的执行情况应当接受社会监督。
同句分段核对义务与义务
-/
def check_0422c44dafe8_13 : Rule :=
  ⟨⟨"水资源规划", .duty, "向社会公开"⟩, ⟨"规划的执行情况", .duty, "接受社会监督"⟩⟩
theorem rule_0422c44dafe8_13 (a b : Evidence) :
    review check_0422c44dafe8_13 a b =
      (interpret check_0422c44dafe8_13.first.mode .yes, interpret check_0422c44dafe8_13.second.mode .yes) ↔
      (a.applies check_0422c44dafe8_13.first = .yes ∧ a.occurrence check_0422c44dafe8_13.first = .yes) ∧
      (b.applies check_0422c44dafe8_13.second = .yes ∧ b.occurrence check_0422c44dafe8_13.second = .yes) :=
  review_iff check_0422c44dafe8_13 a b
example : tests check_0422c44dafe8_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十条（节选）　因疏干排水、施工降水或者过度开采等活动导致地下水水位下降、水体污染、水源枯竭或者地面塌陷，采矿单位或者建设单位应当采取补救措施；造成他人损失的，应当依法给予补偿。
同句分段核对义务与义务
-/
def check_0422c44dafe8_30 : Rule :=
  ⟨⟨"因疏干排水、施工降水或者过度开采等活动导致地下水水位下降、水体污染、水源枯竭或者地面塌陷，采矿单位或者建设单位", .duty, "采取补救措施"⟩, ⟨"造成他人损失的，", .duty, "依法给予补偿"⟩⟩
theorem rule_0422c44dafe8_30 (a b : Evidence) :
    review check_0422c44dafe8_30 a b =
      (interpret check_0422c44dafe8_30.first.mode .yes, interpret check_0422c44dafe8_30.second.mode .yes) ↔
      (a.applies check_0422c44dafe8_30.first = .yes ∧ a.occurrence check_0422c44dafe8_30.first = .yes) ∧
      (b.applies check_0422c44dafe8_30.second = .yes ∧ b.occurrence check_0422c44dafe8_30.second = .yes) :=
  review_iff check_0422c44dafe8_30 a b
example : tests check_0422c44dafe8_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十条（节选）　钻井作业应当执行钻井工程设计要求，钻开油（气）层前必须检查井控装备、钻井液和防火、防硫等措施。
同句分段核对义务与义务
-/
def check_0e915245e41b_20 : Rule :=
  ⟨⟨"钻井作业", .duty, "执行钻井工程设计要求"⟩, ⟨"钻开油（气）层前", .duty, "检查井控装备、钻井液和防火、防硫等措施"⟩⟩
theorem rule_0e915245e41b_20 (a b : Evidence) :
    review check_0e915245e41b_20 a b =
      (interpret check_0e915245e41b_20.first.mode .yes, interpret check_0e915245e41b_20.second.mode .yes) ↔
      (a.applies check_0e915245e41b_20.first = .yes ∧ a.occurrence check_0e915245e41b_20.first = .yes) ∧
      (b.applies check_0e915245e41b_20.second = .yes ∧ b.occurrence check_0e915245e41b_20.second = .yes) :=
  review_iff check_0e915245e41b_20 a b
example : tests check_0e915245e41b_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十四条（节选）　冶金行业应当实施高炉、焦炉、转炉煤气和有害固体等废弃物的回收利用；化工、冶金、建材和纺织等行业应当开发使用余热利用、冷凝水回收和锅炉压差发电等能源循环利用技术。
同句分段核对义务与义务
-/
def check_cc38368cd389_14 : Rule :=
  ⟨⟨"冶金行业", .duty, "实施高炉、焦炉、转炉煤气和有害固体等废弃物的回收利用"⟩, ⟨"化工、冶金、建材和纺织等行业", .duty, "开发使用余热利用、冷凝水回收和锅炉压差发电等能源循环利用技术"⟩⟩
theorem rule_cc38368cd389_14 (a b : Evidence) :
    review check_cc38368cd389_14 a b =
      (interpret check_cc38368cd389_14.first.mode .yes, interpret check_cc38368cd389_14.second.mode .yes) ↔
      (a.applies check_cc38368cd389_14.first = .yes ∧ a.occurrence check_cc38368cd389_14.first = .yes) ∧
      (b.applies check_cc38368cd389_14.second = .yes ∧ b.occurrence check_cc38368cd389_14.second = .yes) :=
  review_iff check_cc38368cd389_14 a b
example : tests check_cc38368cd389_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十一条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位会同集会、游行、示威的负责人协商解决，并可以将申请举行的日期推迟五日。
同句分段核对可选行为与可选行为
-/
def check_a9b58b671801_11 : Rule :=
  ⟨⟨"申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，", .option, "通知有关机关或者单位会同集会、游行、示威的负责人协商解决"⟩, ⟨"并", .option, "将申请举行的日期推迟五日"⟩⟩
theorem rule_a9b58b671801_11 (a b : Evidence) :
    review check_a9b58b671801_11 a b =
      (interpret check_a9b58b671801_11.first.mode .yes, interpret check_a9b58b671801_11.second.mode .yes) ↔
      (a.applies check_a9b58b671801_11.first = .yes ∧ a.occurrence check_a9b58b671801_11.first = .yes) ∧
      (b.applies check_a9b58b671801_11.second = .yes ∧ b.occurrence check_a9b58b671801_11.second = .yes) :=
  review_iff check_a9b58b671801_11 a b
example : tests check_a9b58b671801_11 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十五条（节选）　被审计单位应当建立健全内部审计制度；内部审计工作应当接受审计机关的业务指导和监督。
同句分段核对义务与义务
-/
def check_4fb2fbdb2a09_25 : Rule :=
  ⟨⟨"被审计单位", .duty, "建立健全内部审计制度"⟩, ⟨"内部审计工作", .duty, "接受审计机关的业务指导和监督"⟩⟩
theorem rule_4fb2fbdb2a09_25 (a b : Evidence) :
    review check_4fb2fbdb2a09_25 a b =
      (interpret check_4fb2fbdb2a09_25.first.mode .yes, interpret check_4fb2fbdb2a09_25.second.mode .yes) ↔
      (a.applies check_4fb2fbdb2a09_25.first = .yes ∧ a.occurrence check_4fb2fbdb2a09_25.first = .yes) ∧
      (b.applies check_4fb2fbdb2a09_25.second = .yes ∧ b.occurrence check_4fb2fbdb2a09_25.second = .yes) :=
  review_iff check_4fb2fbdb2a09_25 a b
example : tests check_4fb2fbdb2a09_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十八条（节选）　审计机关进行审计时，有权检查被审计单位的财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料和资产，有权对被审计单位信息系统的安全性、可靠性、经济性进行检查。
同句分段核对权利与权利
-/
def check_4fb2fbdb2a09_28 : Rule :=
  ⟨⟨"审计机关进行审计时，", .right, "检查被审计单位的财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料和资产"⟩, ⟨"", .right, "对被审计单位信息系统的安全性、可靠性、经济性进行检查"⟩⟩
theorem rule_4fb2fbdb2a09_28 (a b : Evidence) :
    review check_4fb2fbdb2a09_28 a b =
      (interpret check_4fb2fbdb2a09_28.first.mode .yes, interpret check_4fb2fbdb2a09_28.second.mode .yes) ↔
      (a.applies check_4fb2fbdb2a09_28.first = .yes ∧ a.occurrence check_4fb2fbdb2a09_28.first = .yes) ∧
      (b.applies check_4fb2fbdb2a09_28.second = .yes ∧ b.occurrence check_4fb2fbdb2a09_28.second = .yes) :=
  review_iff check_4fb2fbdb2a09_28 a b
example : tests check_4fb2fbdb2a09_28 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十三条（节选）　审计机关可以向本级人民政府有关部门和下级人民政府通报审计结果，可以向社会公布审计结果。
同句分段核对可选行为与可选行为
-/
def check_4fb2fbdb2a09_33 : Rule :=
  ⟨⟨"审计机关", .option, "向本级人民政府有关部门和下级人民政府通报审计结果"⟩, ⟨"", .option, "向社会公布审计结果"⟩⟩
theorem rule_4fb2fbdb2a09_33 (a b : Evidence) :
    review check_4fb2fbdb2a09_33 a b =
      (interpret check_4fb2fbdb2a09_33.first.mode .yes, interpret check_4fb2fbdb2a09_33.second.mode .yes) ↔
      (a.applies check_4fb2fbdb2a09_33.first = .yes ∧ a.occurrence check_4fb2fbdb2a09_33.first = .yes) ∧
      (b.applies check_4fb2fbdb2a09_33.second = .yes ∧ b.occurrence check_4fb2fbdb2a09_33.second = .yes) :=
  review_iff check_4fb2fbdb2a09_33 a b
example : tests check_4fb2fbdb2a09_33 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十三条（节选）　在岩画文物保护单位的保护范围和建设控制地带内污染岩画及其环境的设施、场所，应当由产生污染的单位在规定期限内治理；对危害岩画安全及破坏其历史风貌的建筑物、构筑物，应当依法进行改造或者拆除。
同句分段核对义务与义务
-/
def check_67b64eb1b442_13 : Rule :=
  ⟨⟨"在岩画文物保护单位的保护范围和建设控制地带内污染岩画及其环境的设施、场所，", .duty, "由产生污染的单位在规定期限内治理"⟩, ⟨"对危害岩画安全及破坏其历史风貌的建筑物、构筑物，", .duty, "依法进行改造或者拆除"⟩⟩
theorem rule_67b64eb1b442_13 (a b : Evidence) :
    review check_67b64eb1b442_13 a b =
      (interpret check_67b64eb1b442_13.first.mode .yes, interpret check_67b64eb1b442_13.second.mode .yes) ↔
      (a.applies check_67b64eb1b442_13.first = .yes ∧ a.occurrence check_67b64eb1b442_13.first = .yes) ∧
      (b.applies check_67b64eb1b442_13.second = .yes ∧ b.occurrence check_67b64eb1b442_13.second = .yes) :=
  review_iff check_67b64eb1b442_13 a b
example : tests check_67b64eb1b442_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十一条（节选）　经批准在岩画保护范围内进行道路、供电、供水、防洪、通讯等公共建设工程项目，施工单位不得危及岩画安全，不得破坏与岩画共存的自然环境风貌。
同句分段核对禁止与禁止
-/
def check_67b64eb1b442_21 : Rule :=
  ⟨⟨"经批准在岩画保护范围内进行道路、供电、供水、防洪、通讯等公共建设工程项目，施工单位", .ban, "危及岩画安全"⟩, ⟨"", .ban, "破坏与岩画共存的自然环境风貌"⟩⟩
theorem rule_67b64eb1b442_21 (a b : Evidence) :
    review check_67b64eb1b442_21 a b =
      (interpret check_67b64eb1b442_21.first.mode .yes, interpret check_67b64eb1b442_21.second.mode .yes) ↔
      (a.applies check_67b64eb1b442_21.first = .yes ∧ a.occurrence check_67b64eb1b442_21.first = .yes) ∧
      (b.applies check_67b64eb1b442_21.second = .yes ∧ b.occurrence check_67b64eb1b442_21.second = .yes) :=
  review_iff check_67b64eb1b442_21 a b
example : tests check_67b64eb1b442_21 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十九条（节选）　岩画文物保护单位、岩画博物馆取得的事业性收入，应当用于岩画的保护，任何单位和个人不得侵占、挪用。
同句分段核对义务与禁止
-/
def check_67b64eb1b442_29 : Rule :=
  ⟨⟨"岩画文物保护单位、岩画博物馆取得的事业性收入，", .duty, "用于岩画的保护"⟩, ⟨"任何单位和个人", .ban, "侵占、挪用"⟩⟩
theorem rule_67b64eb1b442_29 (a b : Evidence) :
    review check_67b64eb1b442_29 a b =
      (interpret check_67b64eb1b442_29.first.mode .yes, interpret check_67b64eb1b442_29.second.mode .yes) ↔
      (a.applies check_67b64eb1b442_29.first = .yes ∧ a.occurrence check_67b64eb1b442_29.first = .yes) ∧
      (b.applies check_67b64eb1b442_29.second = .yes ∧ b.occurrence check_67b64eb1b442_29.second = .yes) :=
  review_iff check_67b64eb1b442_29 a b
example : tests check_67b64eb1b442_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十七条（节选）　任何单位和个人不得妨碍市容环境卫生作业企业的正常工作，不得侵害市容环境卫生作业企业及其人员的合法权益。
同句分段核对禁止与禁止
-/
def check_788d88d6087e_37 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "妨碍市容环境卫生作业企业的正常工作"⟩, ⟨"", .ban, "侵害市容环境卫生作业企业及其人员的合法权益"⟩⟩
theorem rule_788d88d6087e_37 (a b : Evidence) :
    review check_788d88d6087e_37 a b =
      (interpret check_788d88d6087e_37.first.mode .yes, interpret check_788d88d6087e_37.second.mode .yes) ↔
      (a.applies check_788d88d6087e_37.first = .yes ∧ a.occurrence check_788d88d6087e_37.first = .yes) ∧
      (b.applies check_788d88d6087e_37.second = .yes ∧ b.occurrence check_788d88d6087e_37.second = .yes) :=
  review_iff check_788d88d6087e_37 a b
example : tests check_788d88d6087e_37 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十四条（节选）　建筑工程恢复施工时，应当向发证机关报告；中止施工满一年的工程恢复施工前，建设单位应当报发证机关核验施工许可证。
同句分段核对义务与义务
-/
def check_270a545e5fe5_14 : Rule :=
  ⟨⟨"建筑工程恢复施工时，", .duty, "向发证机关报告"⟩, ⟨"中止施工满一年的工程恢复施工前，建设单位", .duty, "报发证机关核验施工许可证"⟩⟩
theorem rule_270a545e5fe5_14 (a b : Evidence) :
    review check_270a545e5fe5_14 a b =
      (interpret check_270a545e5fe5_14.first.mode .yes, interpret check_270a545e5fe5_14.second.mode .yes) ↔
      (a.applies check_270a545e5fe5_14.first = .yes ∧ a.occurrence check_270a545e5fe5_14.first = .yes) ∧
      (b.applies check_270a545e5fe5_14.second = .yes ∧ b.occurrence check_270a545e5fe5_14.second = .yes) :=
  review_iff check_270a545e5fe5_14 a b
example : tests check_270a545e5fe5_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十一条（节选）　建筑工程的发包单位可以将建筑工程的勘察、设计、施工、设备采购一并发包给一个工程总承包单位，也可以将建筑工程勘察、设计、施工、设备采购的一项或者多项发包给一个工程总承包单位。
同句分段核对可选行为与可选行为
-/
def check_270a545e5fe5_21 : Rule :=
  ⟨⟨"建筑工程的发包单位", .option, "将建筑工程的勘察、设计、施工、设备采购一并发包给一个工程总承包单位"⟩, ⟨"也", .option, "将建筑工程勘察、设计、施工、设备采购的一项或者多项发包给一个工程总承包单位"⟩⟩
theorem rule_270a545e5fe5_21 (a b : Evidence) :
    review check_270a545e5fe5_21 a b =
      (interpret check_270a545e5fe5_21.first.mode .yes, interpret check_270a545e5fe5_21.second.mode .yes) ↔
      (a.applies check_270a545e5fe5_21.first = .yes ∧ a.occurrence check_270a545e5fe5_21.first = .yes) ∧
      (b.applies check_270a545e5fe5_21.second = .yes ∧ b.occurrence check_270a545e5fe5_21.second = .yes) :=
  review_iff check_270a545e5fe5_21 a b
example : tests check_270a545e5fe5_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
