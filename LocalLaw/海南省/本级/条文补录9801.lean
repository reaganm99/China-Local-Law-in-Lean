import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十四条（节选）　预备会议由上次会议的主席团主持。
办理事项与权限核对
-/
def check_3763467d367c_14 : Rule :=
  ⟨"预备会议", "上次会议的主席团", none, "主持", false⟩
theorem rule_3763467d367c_14 (e : Evidence) :
    review check_3763467d367c_14 e = seen check_3763467d367c_14 ↔
    e.scope check_3763467d367c_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3763467d367c_14.principal = .yes ∧ e.competent check_3763467d367c_14.principal check_3763467d367c_14.act = .yes ∧
    partnerStatus check_3763467d367c_14 e = .yes ∧ e.recorded check_3763467d367c_14.act = .yes :=
  seen_iff check_3763467d367c_14 e
example : tests check_3763467d367c_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十八条（节选）　乡镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由本级人民代表大会主席团交有关机关和组织研究办理并在规定的时间内负责答复。
办理事项与权限核对
-/
def check_3763467d367c_18 : Rule :=
  ⟨"乡镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，", "本级人民代表大会主席团交有关机关和组织", none, "研究办理并在规定的时间内负责答复", false⟩
theorem rule_3763467d367c_18 (e : Evidence) :
    review check_3763467d367c_18 e = seen check_3763467d367c_18 ↔
    e.scope check_3763467d367c_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3763467d367c_18.principal = .yes ∧ e.competent check_3763467d367c_18.principal check_3763467d367c_18.act = .yes ∧
    partnerStatus check_3763467d367c_18 e = .yes ∧ e.recorded check_3763467d367c_18.act = .yes :=
  seen_iff check_3763467d367c_18 e
example : tests check_3763467d367c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十七条（节选）　省人民代表大会会议选举产生的省人民检察院检察长，经全国人民代表大会常务委员会批准任命后，在省人大常委会会议上进行宪法宣誓，宣誓仪式由省人大常委会主任会议组织。
办理事项与权限核对
-/
def check_172da9795a45_17 : Rule :=
  ⟨"省人民代表大会会议选举产生的省人民检察院检察长，经全国人民代表大会常务委员会批准任命后，在省人大常委会会议上进行宪法宣誓，宣誓仪式", "省人大常委会主任会议", none, "组织", false⟩
theorem rule_172da9795a45_17 (e : Evidence) :
    review check_172da9795a45_17 e = seen check_172da9795a45_17 ↔
    e.scope check_172da9795a45_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_172da9795a45_17.principal = .yes ∧ e.competent check_172da9795a45_17.principal check_172da9795a45_17.act = .yes ∧
    partnerStatus check_172da9795a45_17 e = .yes ∧ e.recorded check_172da9795a45_17.act = .yes :=
  seen_iff check_172da9795a45_17 e
example : tests check_172da9795a45_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第七条（节选）　常务委员会会议期间，需要临时调整议程的，由主任会议提请常务委员会全体会议决定。
办理事项与权限核对
-/
def check_03894ebd38e9_7 : Rule :=
  ⟨"常务委员会会议期间，需要临时调整议程的，", "主任会议", none, "提请常务委员会全体会议决定", false⟩
theorem rule_03894ebd38e9_7 (e : Evidence) :
    review check_03894ebd38e9_7 e = seen check_03894ebd38e9_7 ↔
    e.scope check_03894ebd38e9_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_03894ebd38e9_7.principal = .yes ∧ e.competent check_03894ebd38e9_7.principal check_03894ebd38e9_7.act = .yes ∧
    partnerStatus check_03894ebd38e9_7 e = .yes ∧ e.recorded check_03894ebd38e9_7.act = .yes :=
  seen_iff check_03894ebd38e9_7 e
example : tests check_03894ebd38e9_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第十四条（节选）　具体任期由职工代表大会根据本单位的实际情况确定。
办理事项与权限核对
-/
def check_3d9a3046d31d_14 : Rule :=
  ⟨"具体任期", "职工代表大会", none, "根据本单位的实际情况确定", false⟩
theorem rule_3d9a3046d31d_14 (e : Evidence) :
    review check_3d9a3046d31d_14 e = seen check_3d9a3046d31d_14 ↔
    e.scope check_3d9a3046d31d_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3d9a3046d31d_14.principal = .yes ∧ e.competent check_3d9a3046d31d_14.principal check_3d9a3046d31d_14.act = .yes ∧
    partnerStatus check_3d9a3046d31d_14 e = .yes ∧ e.recorded check_3d9a3046d31d_14.act = .yes :=
  seen_iff check_3d9a3046d31d_14 e
example : tests check_3d9a3046d31d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二十七条（节选）　本规定关于对农产品进行无害化处理或者予以监督销毁的费用，由责任人承担。
办理事项与权限核对
-/
def check_bd1d39290ad4_27 : Rule :=
  ⟨"本规定关于对农产品进行无害化处理或者予以监督销毁的费用，", "责任人", none, "承担", false⟩
theorem rule_bd1d39290ad4_27 (e : Evidence) :
    review check_bd1d39290ad4_27 e = seen check_bd1d39290ad4_27 ↔
    e.scope check_bd1d39290ad4_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bd1d39290ad4_27.principal = .yes ∧ e.competent check_bd1d39290ad4_27.principal check_bd1d39290ad4_27.act = .yes ∧
    partnerStatus check_bd1d39290ad4_27 e = .yes ∧ e.recorded check_bd1d39290ad4_27.act = .yes :=
  seen_iff check_bd1d39290ad4_27 e
example : tests check_bd1d39290ad4_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十九条（节选）　具体办法由省人民政府制定。
办理事项与权限核对
-/
def check_cd9f468901c0_19 : Rule :=
  ⟨"具体办法", "省人民政府", none, "制定", false⟩
theorem rule_cd9f468901c0_19 (e : Evidence) :
    review check_cd9f468901c0_19 e = seen check_cd9f468901c0_19 ↔
    e.scope check_cd9f468901c0_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cd9f468901c0_19.principal = .yes ∧ e.competent check_cd9f468901c0_19.principal check_cd9f468901c0_19.act = .yes ∧
    partnerStatus check_cd9f468901c0_19 e = .yes ∧ e.recorded check_cd9f468901c0_19.act = .yes :=
  seen_iff check_cd9f468901c0_19 e
example : tests check_cd9f468901c0_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十八条（节选）　土地权属争议调查处理时，勘测土地界线需要依法缴纳费用的，由申请人承担。
办理事项与权限核对
-/
def check_21ef2179a007_48 : Rule :=
  ⟨"土地权属争议调查处理时，勘测土地界线需要依法缴纳费用的，", "申请人", none, "承担", false⟩
theorem rule_21ef2179a007_48 (e : Evidence) :
    review check_21ef2179a007_48 e = seen check_21ef2179a007_48 ↔
    e.scope check_21ef2179a007_48.context = .yes ∧ e.linked = .yes ∧
    e.actor check_21ef2179a007_48.principal = .yes ∧ e.competent check_21ef2179a007_48.principal check_21ef2179a007_48.act = .yes ∧
    partnerStatus check_21ef2179a007_48 e = .yes ∧ e.recorded check_21ef2179a007_48.act = .yes :=
  seen_iff check_21ef2179a007_48 e
example : tests check_21ef2179a007_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十六条（节选）　具体办法由所在地人民政府规定。
办理事项与权限核对
-/
def check_42f4603e0bfc_16 : Rule :=
  ⟨"具体办法", "所在地人民政府", none, "规定", false⟩
theorem rule_42f4603e0bfc_16 (e : Evidence) :
    review check_42f4603e0bfc_16 e = seen check_42f4603e0bfc_16 ↔
    e.scope check_42f4603e0bfc_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_42f4603e0bfc_16.principal = .yes ∧ e.competent check_42f4603e0bfc_16.principal check_42f4603e0bfc_16.act = .yes ∧
    partnerStatus check_42f4603e0bfc_16 e = .yes ∧ e.recorded check_42f4603e0bfc_16.act = .yes :=
  seen_iff check_42f4603e0bfc_16 e
example : tests check_42f4603e0bfc_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十五条（节选）　从业人员享受生育津贴待遇所需的参保缴费时限，由省人民政府制定。
办理事项与权限核对
-/
def check_fb8c9920aa3f_15 : Rule :=
  ⟨"从业人员享受生育津贴待遇所需的参保缴费时限，", "省人民政府", none, "制定", false⟩
theorem rule_fb8c9920aa3f_15 (e : Evidence) :
    review check_fb8c9920aa3f_15 e = seen check_fb8c9920aa3f_15 ↔
    e.scope check_fb8c9920aa3f_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fb8c9920aa3f_15.principal = .yes ∧ e.competent check_fb8c9920aa3f_15.principal check_fb8c9920aa3f_15.act = .yes ∧
    partnerStatus check_fb8c9920aa3f_15 e = .yes ∧ e.recorded check_fb8c9920aa3f_15.act = .yes :=
  seen_iff check_fb8c9920aa3f_15 e
example : tests check_fb8c9920aa3f_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第十五条（节选）　缴费标准由省人民政府按照当地建筑工程实际造价确定。
办理事项与权限核对
-/
def check_a51a2802384c_15 : Rule :=
  ⟨"缴费标准", "省人民政府", none, "按照当地建筑工程实际造价确定", false⟩
theorem rule_a51a2802384c_15 (e : Evidence) :
    review check_a51a2802384c_15 e = seen check_a51a2802384c_15 ↔
    e.scope check_a51a2802384c_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a51a2802384c_15.principal = .yes ∧ e.competent check_a51a2802384c_15.principal check_a51a2802384c_15.act = .yes ∧
    partnerStatus check_a51a2802384c_15 e = .yes ∧ e.recorded check_a51a2802384c_15.act = .yes :=
  seen_iff check_a51a2802384c_15 e
example : tests check_a51a2802384c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第十二条（节选）　残疾人就业保障金具体征收、使用、管理办法由省人民政府根据国家有关规定另行制定。
办理事项与权限核对
-/
def check_557cbf929148_12 : Rule :=
  ⟨"残疾人就业保障金具体征收、使用、管理办法", "省人民政府", none, "根据国家有关规定另行制定", false⟩
theorem rule_557cbf929148_12 (e : Evidence) :
    review check_557cbf929148_12 e = seen check_557cbf929148_12 ↔
    e.scope check_557cbf929148_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_557cbf929148_12.principal = .yes ∧ e.competent check_557cbf929148_12.principal check_557cbf929148_12.act = .yes ∧
    partnerStatus check_557cbf929148_12 e = .yes ∧ e.recorded check_557cbf929148_12.act = .yes :=
  seen_iff check_557cbf929148_12 e
example : tests check_557cbf929148_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第六条（节选）　村民委员会的选举经费从村集体经济收益中列支，确有困难的，由乡级以上人民政府给予补助。
办理事项与权限核对
-/
def check_95be9d924bec_6 : Rule :=
  ⟨"村民委员会的选举经费从村集体经济收益中列支，确有困难的，", "乡级以上人民政府", none, "给予补助", false⟩
theorem rule_95be9d924bec_6 (e : Evidence) :
    review check_95be9d924bec_6 e = seen check_95be9d924bec_6 ↔
    e.scope check_95be9d924bec_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_95be9d924bec_6.principal = .yes ∧ e.competent check_95be9d924bec_6.principal check_95be9d924bec_6.act = .yes ∧
    partnerStatus check_95be9d924bec_6 e = .yes ∧ e.recorded check_95be9d924bec_6.act = .yes :=
  seen_iff check_95be9d924bec_6 e
example : tests check_95be9d924bec_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第五条（节选）　永久基本农田具体数量指标由省、市、县、自治县人民政府根据国土空间规划逐级分解下达至乡镇一级。
办理事项与权限核对
-/
def check_64607af8c7d6_5 : Rule :=
  ⟨"永久基本农田具体数量指标", "省、市、县、自治县人民政府", none, "根据国土空间规划逐级分解下达至乡镇一级", false⟩
theorem rule_64607af8c7d6_5 (e : Evidence) :
    review check_64607af8c7d6_5 e = seen check_64607af8c7d6_5 ↔
    e.scope check_64607af8c7d6_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_64607af8c7d6_5.principal = .yes ∧ e.competent check_64607af8c7d6_5.principal check_64607af8c7d6_5.act = .yes ∧
    partnerStatus check_64607af8c7d6_5 e = .yes ∧ e.recorded check_64607af8c7d6_5.act = .yes :=
  seen_iff check_64607af8c7d6_5 e
example : tests check_64607af8c7d6_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十一条（节选）　县级以上红十字会在储存、转运、使用救灾物资过程中所产生的费用，由本级人民政府予以补助。
办理事项与权限核对
-/
def check_71b23470f524_21 : Rule :=
  ⟨"县级以上红十字会在储存、转运、使用救灾物资过程中所产生的费用，", "本级人民政府", none, "予以补助", false⟩
theorem rule_71b23470f524_21 (e : Evidence) :
    review check_71b23470f524_21 e = seen check_71b23470f524_21 ↔
    e.scope check_71b23470f524_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_71b23470f524_21.principal = .yes ∧ e.competent check_71b23470f524_21.principal check_71b23470f524_21.act = .yes ∧
    partnerStatus check_71b23470f524_21 e = .yes ∧ e.recorded check_71b23470f524_21.act = .yes :=
  seen_iff check_71b23470f524_21 e
example : tests check_71b23470f524_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第八条（节选）　具体规定由海事管理机构会同省人民政府生态环境、交通运输等主管部门另行制定。
会同办理事项与权限核对
-/
def check_3ea86ae5dc84_8 : Rule :=
  ⟨"具体规定", "海事管理机构", some "省人民政府生态环境、交通运输等主管部门", "另行制定", false⟩
theorem rule_3ea86ae5dc84_8 (e : Evidence) :
    review check_3ea86ae5dc84_8 e = seen check_3ea86ae5dc84_8 ↔
    e.scope check_3ea86ae5dc84_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3ea86ae5dc84_8.principal = .yes ∧ e.competent check_3ea86ae5dc84_8.principal check_3ea86ae5dc84_8.act = .yes ∧
    partnerStatus check_3ea86ae5dc84_8 e = .yes ∧ e.recorded check_3ea86ae5dc84_8.act = .yes :=
  seen_iff check_3ea86ae5dc84_8 e
example : tests check_3ea86ae5dc84_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二十五条（节选）　集体协商会议由双方首席代表共同主持。
办理事项与权限核对
-/
def check_c4ae13643224_25 : Rule :=
  ⟨"集体协商会议", "双方首席代表", none, "共同主持", false⟩
theorem rule_c4ae13643224_25 (e : Evidence) :
    review check_c4ae13643224_25 e = seen check_c4ae13643224_25 ↔
    e.scope check_c4ae13643224_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c4ae13643224_25.principal = .yes ∧ e.competent check_c4ae13643224_25.principal check_c4ae13643224_25.act = .yes ∧
    partnerStatus check_c4ae13643224_25 e = .yes ∧ e.recorded check_c4ae13643224_25.act = .yes :=
  seen_iff check_c4ae13643224_25 e
example : tests check_c4ae13643224_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
