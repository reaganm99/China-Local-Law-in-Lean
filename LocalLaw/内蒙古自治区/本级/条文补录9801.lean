import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十四条（节选）　少数民族代表用民族文字提出的议案，由自治区人民代表大会秘书处负责翻译。
办理事项与权限核对
-/
def check_6e1a6b7767d7_14 : Rule :=
  ⟨"少数民族代表用民族文字提出的议案，", "自治区人民代表大会秘书处", none, "负责翻译", false⟩
theorem rule_6e1a6b7767d7_14 (e : Evidence) :
    review check_6e1a6b7767d7_14 e = seen check_6e1a6b7767d7_14 ↔
    e.scope check_6e1a6b7767d7_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6e1a6b7767d7_14.principal = .yes ∧ e.competent check_6e1a6b7767d7_14.principal check_6e1a6b7767d7_14.act = .yes ∧
    partnerStatus check_6e1a6b7767d7_14 e = .yes ∧ e.recorded check_6e1a6b7767d7_14.act = .yes :=
  seen_iff check_6e1a6b7767d7_14 e
example : tests check_6e1a6b7767d7_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十四条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_da16ed88b4cb_34 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，", "分组会议", none, "进行审议", false⟩
theorem rule_da16ed88b4cb_34 (e : Evidence) :
    review check_da16ed88b4cb_34 e = seen check_da16ed88b4cb_34 ↔
    e.scope check_da16ed88b4cb_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_da16ed88b4cb_34.principal = .yes ∧ e.competent check_da16ed88b4cb_34.principal check_da16ed88b4cb_34.act = .yes ∧
    partnerStatus check_da16ed88b4cb_34 e = .yes ∧ e.recorded check_da16ed88b4cb_34.act = .yes :=
  seen_iff check_da16ed88b4cb_34 e
example : tests check_da16ed88b4cb_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第七条（节选）　常务委员会根据自治区主席提名，决定自治区人民政府秘书长、厅长、委员会主任等政府组成人员的任免，由自治区人民政府报国务院备案。
办理事项与权限核对
-/
def check_297a9f0ac344_7 : Rule :=
  ⟨"常务委员会根据自治区主席提名，决定自治区人民政府秘书长、厅长、委员会主任等政府组成人员的任免，", "自治区人民政府", none, "报国务院备案", false⟩
theorem rule_297a9f0ac344_7 (e : Evidence) :
    review check_297a9f0ac344_7 e = seen check_297a9f0ac344_7 ↔
    e.scope check_297a9f0ac344_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_297a9f0ac344_7.principal = .yes ∧ e.competent check_297a9f0ac344_7.principal check_297a9f0ac344_7.act = .yes ∧
    partnerStatus check_297a9f0ac344_7 e = .yes ∧ e.recorded check_297a9f0ac344_7.act = .yes :=
  seen_iff check_297a9f0ac344_7 e
example : tests check_297a9f0ac344_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第十六条（节选）　决议、决定由自治区人民代表大会常务委员会全体会议表决通过。
办理事项与权限核对
-/
def check_6adf3da2e57b_16 : Rule :=
  ⟨"决议、决定", "自治区人民代表大会常务委员会全体会议", none, "表决通过", false⟩
theorem rule_6adf3da2e57b_16 (e : Evidence) :
    review check_6adf3da2e57b_16 e = seen check_6adf3da2e57b_16 ↔
    e.scope check_6adf3da2e57b_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6adf3da2e57b_16.principal = .yes ∧ e.competent check_6adf3da2e57b_16.principal check_6adf3da2e57b_16.act = .yes ∧
    partnerStatus check_6adf3da2e57b_16 e = .yes ∧ e.recorded check_6adf3da2e57b_16.act = .yes :=
  seen_iff check_6adf3da2e57b_16 e
example : tests check_6adf3da2e57b_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十条（节选）　提交自治区人民代表大会预备会议审议决定的事项，由自治区人民代表大会常务委员会提出。
办理事项与权限核对
-/
def check_f3c0ede61e6b_10 : Rule :=
  ⟨"提交自治区人民代表大会预备会议审议决定的事项，", "自治区人民代表大会常务委员会", none, "提出", false⟩
theorem rule_f3c0ede61e6b_10 (e : Evidence) :
    review check_f3c0ede61e6b_10 e = seen check_f3c0ede61e6b_10 ↔
    e.scope check_f3c0ede61e6b_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3c0ede61e6b_10.principal = .yes ∧ e.competent check_f3c0ede61e6b_10.principal check_f3c0ede61e6b_10.act = .yes ∧
    partnerStatus check_f3c0ede61e6b_10 e = .yes ∧ e.recorded check_f3c0ede61e6b_10.act = .yes :=
  seen_iff check_f3c0ede61e6b_10 e
example : tests check_f3c0ede61e6b_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十二条（节选）　列入会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团审议。
办理事项与权限核对
-/
def check_f3c0ede61e6b_32 : Rule :=
  ⟨"列入会议议程的地方性法规案，大会全体会议听取提案人的说明后，", "各代表团", none, "审议", false⟩
theorem rule_f3c0ede61e6b_32 (e : Evidence) :
    review check_f3c0ede61e6b_32 e = seen check_f3c0ede61e6b_32 ↔
    e.scope check_f3c0ede61e6b_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3c0ede61e6b_32.principal = .yes ∧ e.competent check_f3c0ede61e6b_32.principal check_f3c0ede61e6b_32.act = .yes ∧
    partnerStatus check_f3c0ede61e6b_32 e = .yes ∧ e.recorded check_f3c0ede61e6b_32.act = .yes :=
  seen_iff check_f3c0ede61e6b_32 e
example : tests check_f3c0ede61e6b_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十三条（节选）　自治区人民代表大会代表提出的建议、批评和意见，由自治区人民代表大会常务委员会代表工作机构交有关机关和组织研究办理。
办理事项与权限核对
-/
def check_f3c0ede61e6b_63 : Rule :=
  ⟨"自治区人民代表大会代表提出的建议、批评和意见，", "自治区人民代表大会常务委员会代表工作机构交有关机关和组织", none, "研究办理", false⟩
theorem rule_f3c0ede61e6b_63 (e : Evidence) :
    review check_f3c0ede61e6b_63 e = seen check_f3c0ede61e6b_63 ↔
    e.scope check_f3c0ede61e6b_63.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3c0ede61e6b_63.principal = .yes ∧ e.competent check_f3c0ede61e6b_63.principal check_f3c0ede61e6b_63.act = .yes ∧
    partnerStatus check_f3c0ede61e6b_63 e = .yes ∧ e.recorded check_f3c0ede61e6b_63.act = .yes :=
  seen_iff check_f3c0ede61e6b_63 e
example : tests check_f3c0ede61e6b_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十六条（节选）　自治区人民代表大会选举产生或者通过的国家机构组成人员，由主席团发布公告予以公布。
办理事项与权限核对
-/
def check_f3c0ede61e6b_76 : Rule :=
  ⟨"自治区人民代表大会选举产生或者通过的国家机构组成人员，", "主席团", none, "发布公告予以公布", false⟩
theorem rule_f3c0ede61e6b_76 (e : Evidence) :
    review check_f3c0ede61e6b_76 e = seen check_f3c0ede61e6b_76 ↔
    e.scope check_f3c0ede61e6b_76.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3c0ede61e6b_76.principal = .yes ∧ e.competent check_f3c0ede61e6b_76.principal check_f3c0ede61e6b_76.act = .yes ∧
    partnerStatus check_f3c0ede61e6b_76 e = .yes ∧ e.recorded check_f3c0ede61e6b_76.act = .yes :=
  seen_iff check_f3c0ede61e6b_76 e
example : tests check_f3c0ede61e6b_76 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十七条（节选）　自治区人民代表大会通过的决议、决定由主席团发布公告予以公布。
办理事项与权限核对
-/
def check_f3c0ede61e6b_77 : Rule :=
  ⟨"自治区人民代表大会通过的决议、决定", "主席团", none, "发布公告予以公布", false⟩
theorem rule_f3c0ede61e6b_77 (e : Evidence) :
    review check_f3c0ede61e6b_77 e = seen check_f3c0ede61e6b_77 ↔
    e.scope check_f3c0ede61e6b_77.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3c0ede61e6b_77.principal = .yes ∧ e.competent check_f3c0ede61e6b_77.principal check_f3c0ede61e6b_77.act = .yes ∧
    partnerStatus check_f3c0ede61e6b_77 e = .yes ∧ e.recorded check_f3c0ede61e6b_77.act = .yes :=
  seen_iff check_f3c0ede61e6b_77 e
example : tests check_f3c0ede61e6b_77 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第七条（节选）　公证机构的设立、变更，由所在地人民政府司法行政部门逐级报自治区人民政府司法行政部门批准。
办理事项与权限核对
-/
def check_72f411ea4910_7 : Rule :=
  ⟨"公证机构的设立、变更，", "所在地人民政府司法行政部门逐级报自治区人民政府司法行政部门", none, "批准", false⟩
theorem rule_72f411ea4910_7 (e : Evidence) :
    review check_72f411ea4910_7 e = seen check_72f411ea4910_7 ↔
    e.scope check_72f411ea4910_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_72f411ea4910_7.principal = .yes ∧ e.competent check_72f411ea4910_7.principal check_72f411ea4910_7.act = .yes ∧
    partnerStatus check_72f411ea4910_7 e = .yes ∧ e.recorded check_72f411ea4910_7.act = .yes :=
  seen_iff check_72f411ea4910_7 e
example : tests check_72f411ea4910_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十二条（节选）　基层群众性自治组织指导业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域噪声污染防治要求，由业主共同遵守。
办理事项与权限核对
-/
def check_66d365ca3cf3_32 : Rule :=
  ⟨"基层群众性自治组织指导业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域噪声污染防治要求，", "业主", none, "共同遵守", false⟩
theorem rule_66d365ca3cf3_32 (e : Evidence) :
    review check_66d365ca3cf3_32 e = seen check_66d365ca3cf3_32 ↔
    e.scope check_66d365ca3cf3_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_66d365ca3cf3_32.principal = .yes ∧ e.competent check_66d365ca3cf3_32.principal check_66d365ca3cf3_32.act = .yes ∧
    partnerStatus check_66d365ca3cf3_32 e = .yes ∧ e.recorded check_66d365ca3cf3_32.act = .yes :=
  seen_iff check_66d365ca3cf3_32 e
example : tests check_66d365ca3cf3_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二十一条（节选）　被征收房屋的价值，由具有相应资质的房地产价格评估机构按照住房和城乡建设部《国有土地上房屋征收评估办法》评估确定。
办理事项与权限核对
-/
def check_ffa789dfe62e_21 : Rule :=
  ⟨"被征收房屋的价值，", "具有相应资质的房地产价格评估机构", none, "按照住房和城乡建设部《国有土地上房屋征收评估办法》评估确定", false⟩
theorem rule_ffa789dfe62e_21 (e : Evidence) :
    review check_ffa789dfe62e_21 e = seen check_ffa789dfe62e_21 ↔
    e.scope check_ffa789dfe62e_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ffa789dfe62e_21.principal = .yes ∧ e.competent check_ffa789dfe62e_21.principal check_ffa789dfe62e_21.act = .yes ∧
    partnerStatus check_ffa789dfe62e_21 e = .yes ∧ e.recorded check_ffa789dfe62e_21.act = .yes :=
  seen_iff check_ffa789dfe62e_21 e
example : tests check_ffa789dfe62e_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十五条（节选）　搬迁费和临时安置补助费标准由设区的市人民政府、旗县级人民政府制定，并向社会公布。
办理事项与权限核对
-/
def check_ffa789dfe62e_35 : Rule :=
  ⟨"搬迁费和临时安置补助费标准", "设区的市人民政府、旗县级人民政府", none, "制定，并向社会公布", false⟩
theorem rule_ffa789dfe62e_35 (e : Evidence) :
    review check_ffa789dfe62e_35 e = seen check_ffa789dfe62e_35 ↔
    e.scope check_ffa789dfe62e_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ffa789dfe62e_35.principal = .yes ∧ e.competent check_ffa789dfe62e_35.principal check_ffa789dfe62e_35.act = .yes ∧
    partnerStatus check_ffa789dfe62e_35 e = .yes ∧ e.recorded check_ffa789dfe62e_35.act = .yes :=
  seen_iff check_ffa789dfe62e_35 e
example : tests check_ffa789dfe62e_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三条（节选）　规划区的具体范围由有关人民政府在组织编制的城市总体规划、镇总体规划、苏木乡规划和嘎查村庄规划中划定。
办理事项与权限核对
-/
def check_cb61adabdd67_3 : Rule :=
  ⟨"规划区的具体范围", "有关人民政府在组织", none, "编制的城市总体规划、镇总体规划、苏木乡规划和嘎查村庄规划中划定", false⟩
theorem rule_cb61adabdd67_3 (e : Evidence) :
    review check_cb61adabdd67_3 e = seen check_cb61adabdd67_3 ↔
    e.scope check_cb61adabdd67_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cb61adabdd67_3.principal = .yes ∧ e.competent check_cb61adabdd67_3.principal check_cb61adabdd67_3.act = .yes ∧
    partnerStatus check_cb61adabdd67_3 e = .yes ∧ e.recorded check_cb61adabdd67_3.act = .yes :=
  seen_iff check_cb61adabdd67_3 e
example : tests check_cb61adabdd67_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三十条（节选）　房地产开发项目转让和商品房销售价格由当事人协商议定。
办理事项与权限核对
-/
def check_d7887108c40f_30 : Rule :=
  ⟨"房地产开发项目转让和商品房销售价格", "当事人", none, "协商议定", false⟩
theorem rule_d7887108c40f_30 (e : Evidence) :
    review check_d7887108c40f_30 e = seen check_d7887108c40f_30 ↔
    e.scope check_d7887108c40f_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d7887108c40f_30.principal = .yes ∧ e.competent check_d7887108c40f_30.principal check_d7887108c40f_30.act = .yes ∧
    partnerStatus check_d7887108c40f_30 e = .yes ∧ e.recorded check_d7887108c40f_30.act = .yes :=
  seen_iff check_d7887108c40f_30 e
example : tests check_d7887108c40f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十一条（节选）　具体缴费标准由统筹地区人民政府根据当地经济社会发展水平和居民家庭个人经济负担能力确定和调整。
办理事项与权限核对
-/
def check_0900a18a86fb_21 : Rule :=
  ⟨"具体缴费标准", "统筹地区人民政府", none, "根据当地经济社会发展水平和居民家庭个人经济负担能力确定和调整", false⟩
theorem rule_0900a18a86fb_21 (e : Evidence) :
    review check_0900a18a86fb_21 e = seen check_0900a18a86fb_21 ↔
    e.scope check_0900a18a86fb_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0900a18a86fb_21.principal = .yes ∧ e.competent check_0900a18a86fb_21.principal check_0900a18a86fb_21.act = .yes ∧
    partnerStatus check_0900a18a86fb_21 e = .yes ∧ e.recorded check_0900a18a86fb_21.act = .yes :=
  seen_iff check_0900a18a86fb_21 e
example : tests check_0900a18a86fb_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
