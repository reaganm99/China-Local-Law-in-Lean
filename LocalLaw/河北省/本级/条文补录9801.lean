import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第五条（节选）　常务委员会主任缺位时，由主任会议提名任免。
办理事项与权限核对
-/
def check_ed6cacded8fd_5 : Rule :=
  ⟨"常务委员会主任缺位时，", "主任会议", none, "提名任免", false⟩
theorem rule_ed6cacded8fd_5 (e : Evidence) :
    review check_ed6cacded8fd_5 e = seen check_ed6cacded8fd_5 ↔
    e.scope check_ed6cacded8fd_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ed6cacded8fd_5.principal = .yes ∧ e.competent check_ed6cacded8fd_5.principal check_ed6cacded8fd_5.act = .yes ∧
    partnerStatus check_ed6cacded8fd_5 e = .yes ∧ e.recorded check_ed6cacded8fd_5.act = .yes :=
  seen_iff check_ed6cacded8fd_5 e
example : tests check_ed6cacded8fd_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第八条（节选）　企业开展民主管理活动所需费用由本企业管理费列支。
办理事项与权限核对
-/
def check_0137303619b7_8 : Rule :=
  ⟨"企业开展民主管理活动所需费用", "本企业", none, "管理费列支", false⟩
theorem rule_0137303619b7_8 (e : Evidence) :
    review check_0137303619b7_8 e = seen check_0137303619b7_8 ↔
    e.scope check_0137303619b7_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0137303619b7_8.principal = .yes ∧ e.competent check_0137303619b7_8.principal check_0137303619b7_8.act = .yes ∧
    partnerStatus check_0137303619b7_8 e = .yes ∧ e.recorded check_0137303619b7_8.act = .yes :=
  seen_iff check_0137303619b7_8 e
example : tests check_0137303619b7_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十七条（节选）　职工代表大会议题和议案由工会与企业协商确定，并在会议召开七日前以书面形式送达职工代表。
办理事项与权限核对
-/
def check_0137303619b7_37 : Rule :=
  ⟨"职工代表大会议题和议案", "工会与企业", none, "协商确定，并在会议召开七日前以书面形式送达职工代表", false⟩
theorem rule_0137303619b7_37 (e : Evidence) :
    review check_0137303619b7_37 e = seen check_0137303619b7_37 ↔
    e.scope check_0137303619b7_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0137303619b7_37.principal = .yes ∧ e.competent check_0137303619b7_37.principal check_0137303619b7_37.act = .yes ∧
    partnerStatus check_0137303619b7_37 e = .yes ∧ e.recorded check_0137303619b7_37.act = .yes :=
  seen_iff check_0137303619b7_37 e
example : tests check_0137303619b7_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十六条（节选）　股份合作终止时，入股的土地承包经营权继续由原承包人行使。
办理事项与权限核对
-/
def check_178af47c225c_26 : Rule :=
  ⟨"股份合作终止时，入股的土地承包经营权继续", "原承包人", none, "行使", false⟩
theorem rule_178af47c225c_26 (e : Evidence) :
    review check_178af47c225c_26 e = seen check_178af47c225c_26 ↔
    e.scope check_178af47c225c_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_178af47c225c_26.principal = .yes ∧ e.competent check_178af47c225c_26.principal check_178af47c225c_26.act = .yes ∧
    partnerStatus check_178af47c225c_26 e = .yes ∧ e.recorded check_178af47c225c_26.act = .yes :=
  seen_iff check_178af47c225c_26 e
example : tests check_178af47c225c_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二十九条（节选）　用人单位未为农民工办理工伤保险的，农民工发生工伤，由用人单位依照法律规定的工伤保险待遇支付费用。
办理事项与权限核对
-/
def check_452f45bcf5e9_29 : Rule :=
  ⟨"用人单位未为农民工办理工伤保险的，农民工发生工伤，", "用人单位", none, "依照法律规定的工伤保险待遇支付费用", false⟩
theorem rule_452f45bcf5e9_29 (e : Evidence) :
    review check_452f45bcf5e9_29 e = seen check_452f45bcf5e9_29 ↔
    e.scope check_452f45bcf5e9_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_452f45bcf5e9_29.principal = .yes ∧ e.competent check_452f45bcf5e9_29.principal check_452f45bcf5e9_29.act = .yes ∧
    partnerStatus check_452f45bcf5e9_29 e = .yes ∧ e.recorded check_452f45bcf5e9_29.act = .yes :=
  seen_iff check_452f45bcf5e9_29 e
example : tests check_452f45bcf5e9_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第八条（节选）　在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位或者个人，由人民政府给予奖励。
办理事项与权限核对
-/
def check_ee9f3207d4c1_8 : Rule :=
  ⟨"在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位或者个人，", "人民政府", none, "给予奖励", false⟩
theorem rule_ee9f3207d4c1_8 (e : Evidence) :
    review check_ee9f3207d4c1_8 e = seen check_ee9f3207d4c1_8 ↔
    e.scope check_ee9f3207d4c1_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ee9f3207d4c1_8.principal = .yes ∧ e.competent check_ee9f3207d4c1_8.principal check_ee9f3207d4c1_8.act = .yes ∧
    partnerStatus check_ee9f3207d4c1_8 e = .yes ∧ e.recorded check_ee9f3207d4c1_8.act = .yes :=
  seen_iff check_ee9f3207d4c1_8 e
example : tests check_ee9f3207d4c1_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第十一条（节选）　残疾人办理《中华人民共和国残疾人证》所需的费用由县级以上人民政府负担。
办理事项与权限核对
-/
def check_cfdf99c13294_11 : Rule :=
  ⟨"残疾人办理《中华人民共和国残疾人证》所需的费用", "县级以上人民政府", none, "负担", false⟩
theorem rule_cfdf99c13294_11 (e : Evidence) :
    review check_cfdf99c13294_11 e = seen check_cfdf99c13294_11 ↔
    e.scope check_cfdf99c13294_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cfdf99c13294_11.principal = .yes ∧ e.competent check_cfdf99c13294_11.principal check_cfdf99c13294_11.act = .yes ∧
    partnerStatus check_cfdf99c13294_11 e = .yes ∧ e.recorded check_cfdf99c13294_11.act = .yes :=
  seen_iff check_cfdf99c13294_11 e
example : tests check_cfdf99c13294_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十六条（节选）　《工会劳动法律监督问询函》《工会劳动法律监督意见书》和《工会劳动法律监督建议书》的样式由河北省总工会统一制订。
办理事项与权限核对
-/
def check_2d720dfe8d41_36 : Rule :=
  ⟨"《工会劳动法律监督问询函》《工会劳动法律监督意见书》和《工会劳动法律监督建议书》的样式", "河北省总工会", none, "统一制订", false⟩
theorem rule_2d720dfe8d41_36 (e : Evidence) :
    review check_2d720dfe8d41_36 e = seen check_2d720dfe8d41_36 ↔
    e.scope check_2d720dfe8d41_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2d720dfe8d41_36.principal = .yes ∧ e.competent check_2d720dfe8d41_36.principal check_2d720dfe8d41_36.act = .yes ∧
    partnerStatus check_2d720dfe8d41_36 e = .yes ∧ e.recorded check_2d720dfe8d41_36.act = .yes :=
  seen_iff check_2d720dfe8d41_36 e
example : tests check_2d720dfe8d41_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十五条（节选）　村留有一定数额的备用现金，其数额由乡农经管理机构根据有关规定和各村实际情况确定。
办理事项与权限核对
-/
def check_59bcded3f42a_15 : Rule :=
  ⟨"村留有一定数额的备用现金，其数额", "乡农经管理机构", none, "根据有关规定和各村实际情况确定", false⟩
theorem rule_59bcded3f42a_15 (e : Evidence) :
    review check_59bcded3f42a_15 e = seen check_59bcded3f42a_15 ↔
    e.scope check_59bcded3f42a_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_59bcded3f42a_15.principal = .yes ∧ e.competent check_59bcded3f42a_15.principal check_59bcded3f42a_15.act = .yes ∧
    partnerStatus check_59bcded3f42a_15 e = .yes ∧ e.recorded check_59bcded3f42a_15.act = .yes :=
  seen_iff check_59bcded3f42a_15 e
example : tests check_59bcded3f42a_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二十五条（节选）　具体办法由省人民政府按照国家规定另行制定。
办理事项与权限核对
-/
def check_02a90266dee8_25 : Rule :=
  ⟨"具体办法", "省人民政府", none, "按照国家规定另行制定", false⟩
theorem rule_02a90266dee8_25 (e : Evidence) :
    review check_02a90266dee8_25 e = seen check_02a90266dee8_25 ↔
    e.scope check_02a90266dee8_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_02a90266dee8_25.principal = .yes ∧ e.competent check_02a90266dee8_25.principal check_02a90266dee8_25.act = .yes ∧
    partnerStatus check_02a90266dee8_25 e = .yes ∧ e.recorded check_02a90266dee8_25.act = .yes :=
  seen_iff check_02a90266dee8_25 e
example : tests check_02a90266dee8_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第八条（节选）　参与赌博，一场赌资在一百元以下的，由本人所在单位、基层群众性自治组织给予批评教育。
办理事项与权限核对
-/
def check_993d59fb52a0_8 : Rule :=
  ⟨"参与赌博，一场赌资在一百元以下的，", "本人所在单位、基层群众性自治组织", none, "给予批评教育", false⟩
theorem rule_993d59fb52a0_8 (e : Evidence) :
    review check_993d59fb52a0_8 e = seen check_993d59fb52a0_8 ↔
    e.scope check_993d59fb52a0_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_993d59fb52a0_8.principal = .yes ∧ e.competent check_993d59fb52a0_8.principal check_993d59fb52a0_8.act = .yes ∧
    partnerStatus check_993d59fb52a0_8 e = .yes ∧ e.recorded check_993d59fb52a0_8.act = .yes :=
  seen_iff check_993d59fb52a0_8 e
example : tests check_993d59fb52a0_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三十六条（节选）　在科普工作中，对贡献突出或者捐资数额较大的集体和个人，由人民政府给予表彰或者奖励。
办理事项与权限核对
-/
def check_a84fe293e96d_36 : Rule :=
  ⟨"在科普工作中，对贡献突出或者捐资数额较大的集体和个人，", "人民政府", none, "给予表彰或者奖励", false⟩
theorem rule_a84fe293e96d_36 (e : Evidence) :
    review check_a84fe293e96d_36 e = seen check_a84fe293e96d_36 ↔
    e.scope check_a84fe293e96d_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a84fe293e96d_36.principal = .yes ∧ e.competent check_a84fe293e96d_36.principal check_a84fe293e96d_36.act = .yes ∧
    partnerStatus check_a84fe293e96d_36 e = .yes ∧ e.recorded check_a84fe293e96d_36.act = .yes :=
  seen_iff check_a84fe293e96d_36 e
example : tests check_a84fe293e96d_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十条（节选）　农村集体经济组织采伐林木，由县级林业主管部门依照有关规定审核发放采伐许可证。
办理事项与权限核对
-/
def check_9227b2ae6c0c_20 : Rule :=
  ⟨"农村集体经济组织采伐林木，", "县级林业主管部门", none, "依照有关规定审核发放采伐许可证", false⟩
theorem rule_9227b2ae6c0c_20 (e : Evidence) :
    review check_9227b2ae6c0c_20 e = seen check_9227b2ae6c0c_20 ↔
    e.scope check_9227b2ae6c0c_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9227b2ae6c0c_20.principal = .yes ∧ e.competent check_9227b2ae6c0c_20.principal check_9227b2ae6c0c_20.act = .yes ∧
    partnerStatus check_9227b2ae6c0c_20 e = .yes ∧ e.recorded check_9227b2ae6c0c_20.act = .yes :=
  seen_iff check_9227b2ae6c0c_20 e
example : tests check_9227b2ae6c0c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第三十二条（节选）　出租汽车服务规范、车型、车容车貌、专用设施以及年度审验制度由所在地设区的市、县级人民政府交通运输主管部门制定。
办理事项与权限核对
-/
def check_58bf283e4050_32 : Rule :=
  ⟨"出租汽车服务规范、车型、车容车貌、专用设施以及年度审验制度", "所在地设区的市、县级人民政府交通运输主管部门", none, "制定", false⟩
theorem rule_58bf283e4050_32 (e : Evidence) :
    review check_58bf283e4050_32 e = seen check_58bf283e4050_32 ↔
    e.scope check_58bf283e4050_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_58bf283e4050_32.principal = .yes ∧ e.competent check_58bf283e4050_32.principal check_58bf283e4050_32.act = .yes ∧
    partnerStatus check_58bf283e4050_32 e = .yes ∧ e.recorded check_58bf283e4050_32.act = .yes :=
  seen_iff check_58bf283e4050_32 e
example : tests check_58bf283e4050_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
