import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第十二条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_68191288a642_12 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_68191288a642_12 (e) :
    evaluate check_68191288a642_12 e = .opposed ↔ Violated check_68191288a642_12 e :=
  conflict_iff _ _
example : tests check_68191288a642_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_68191288a642_23 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_68191288a642_23 (e) :
    evaluate check_68191288a642_23 e = .opposed ↔ Violated check_68191288a642_23 e :=
  conflict_iff _ _
example : tests check_68191288a642_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第二十七条（节选）　涉及多部门协同办理的，应当协调配合，不得推诿扯皮。
条件下的义务与禁止
-/
def check_f5e52353b555_27 : Branch := ⟨.db, "涉及多部门协同办理的", "", "协调配合", "推诿扯皮"⟩
theorem rule_f5e52353b555_27 (e) :
    evaluate check_f5e52353b555_27 e = .opposed ↔ Violated check_f5e52353b555_27 e :=
  conflict_iff _ _
example : tests check_f5e52353b555_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十五条（节选）　同一行政执法部门对同一市场主体实施多项检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_f5e52353b555_35 : Branch := ⟨.d, "同一行政执法部门对同一市场主体实施多项检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_f5e52353b555_35 (e) :
    evaluate check_f5e52353b555_35 e = .opposed ↔ Violated check_f5e52353b555_35 e :=
  conflict_iff _ _
example : tests check_f5e52353b555_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第四十条（节选）　申请办理破产企业注销登记的，税务部门应当即时出具清税文书。
分句条件义务
-/
def check_f5e52353b555_40 : Branch := ⟨.d, "申请办理破产企业注销登记的", "税务部门", "即时出具清税文书", ""⟩
theorem rule_f5e52353b555_40 (e) :
    evaluate check_f5e52353b555_40 e = .opposed ↔ Violated check_f5e52353b555_40 e :=
  conflict_iff _ _
example : tests check_f5e52353b555_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第八条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_8cfeb20a30c7_8 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_8cfeb20a30c7_8 (e) :
    evaluate check_8cfeb20a30c7_8 e = .opposed ↔ Violated check_8cfeb20a30c7_8 e :=
  conflict_iff _ _
example : tests check_8cfeb20a30c7_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十一条（节选）　因施工造成单位或者住宅小区路面、绿植等损坏的，供热管网建设单位应当予以恢复；
分句条件义务
-/
def check_8cfeb20a30c7_11 : Branch := ⟨.d, "因施工造成单位或者住宅小区路面、绿植等损坏的", "供热管网建设单位", "予以恢复", ""⟩
theorem rule_8cfeb20a30c7_11 (e) :
    evaluate check_8cfeb20a30c7_11 e = .opposed ↔ Violated check_8cfeb20a30c7_11 e :=
  conflict_iff _ _
example : tests check_8cfeb20a30c7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第二十条（节选）　发生故障的，应当立即组织抢修；
分句条件义务
-/
def check_8cfeb20a30c7_20 : Branch := ⟨.d, "发生故障的", "", "立即组织抢修", ""⟩
theorem rule_8cfeb20a30c7_20 (e) :
    evaluate check_8cfeb20a30c7_20 e = .opposed ↔ Violated check_8cfeb20a30c7_20 e :=
  conflict_iff _ _
example : tests check_8cfeb20a30c7_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十二条（节选）　采用人工方式清扫的，应当符合市容环境卫生作业规范；
分句条件义务
-/
def check_ae57c8ed8677_22 : Branch := ⟨.d, "采用人工方式清扫的", "", "符合市容环境卫生作业规范", ""⟩
theorem rule_ae57c8ed8677_22 (e) :
    evaluate check_ae57c8ed8677_22 e = .opposed ↔ Violated check_ae57c8ed8677_22 e :=
  conflict_iff _ _
example : tests check_ae57c8ed8677_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十九条（节选）　被检查的企业事业单位和其他生产经营者应当配合，不得弄虚作假或者阻挠拒绝检查。
义务与禁止
-/
def check_ae57c8ed8677_29 : Branch := ⟨.db, "", "被检查的企业事业单位和其他生产经营者", "配合", "弄虚作假或者阻挠拒绝检查"⟩
theorem rule_ae57c8ed8677_29 (e) :
    evaluate check_ae57c8ed8677_29 e = .opposed ↔ Violated check_ae57c8ed8677_29 e :=
  conflict_iff _ _
example : tests check_ae57c8ed8677_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第十五条（节选）　机动车停车让行时，应当安全快速通过；
分句条件义务
-/
def check_ca1911cce052_15 : Branch := ⟨.d, "机动车停车让行时", "", "安全快速通过", ""⟩
theorem rule_ca1911cce052_15 (e) :
    evaluate check_ca1911cce052_15 e = .opposed ↔ Violated check_ca1911cce052_15 e :=
  conflict_iff _ _
example : tests check_ca1911cce052_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第八条（节选）　通过网络经营旅行社业务的，应当依法取得旅行社业务经营许可，并在其网站主页等显著位置标明旅行社业务许可证信息。
条件下的两项义务
-/
def check_d778c271d5ab_8 : Branch := ⟨.dd, "通过网络经营旅行社业务的", "", "依法取得旅行社业务经营许可", "在其网站主页等显著位置标明旅行社业务许可证信息"⟩
theorem rule_d778c271d5ab_8 (e) :
    evaluate check_d778c271d5ab_8 e = .opposed ↔ Violated check_d778c271d5ab_8 e :=
  conflict_iff _ _
example : tests check_d778c271d5ab_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十八条（节选）　劝阻、制止无效的，应当向有关行政部门报告。
分句条件义务
-/
def check_d778c271d5ab_18 : Branch := ⟨.d, "劝阻、制止无效的", "", "向有关行政部门报告", ""⟩
theorem rule_d778c271d5ab_18 (e) :
    evaluate check_d778c271d5ab_18 e = .opposed ↔ Violated check_d778c271d5ab_18 e :=
  conflict_iff _ _
example : tests check_d778c271d5ab_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十一条（节选）　劝阻、制止无效的，应当向有关行政部门报告。
分句条件义务
-/
def check_d778c271d5ab_21 : Branch := ⟨.d, "劝阻、制止无效的", "", "向有关行政部门报告", ""⟩
theorem rule_d778c271d5ab_21 (e) :
    evaluate check_d778c271d5ab_21 e = .opposed ↔ Violated check_d778c271d5ab_21 e :=
  conflict_iff _ _
example : tests check_d778c271d5ab_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第二十二条（节选）　已经建成的公共建筑、公共场所和居民住宅小区未规划建设电动车公共停放设施的，其管理者、经营者或者物业服务人应当划设相对集中的电动车公共停放区域。
分句条件义务
-/
def check_0519e3739ad1_22 : Branch := ⟨.d, "已经建成的公共建筑、公共场所和居民住宅小区未规划建设电动车公共停放设施的", "其管理者、经营者或者物业服务人", "划设相对集中的电动车公共停放区域", ""⟩
theorem rule_0519e3739ad1_22 (e) :
    evaluate check_0519e3739ad1_22 e = .opposed ↔ Violated check_0519e3739ad1_22 e :=
  conflict_iff _ _
example : tests check_0519e3739ad1_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十九条（节选）　禁牧休牧和草畜平衡监督检查人员依法履行监督检查职责时，有关单位和个人应当予以配合，不得拒绝和阻碍监督检查人员依法执行职务。
条件下的义务与禁止
-/
def check_eb9d6bd10dd5_19 : Branch := ⟨.db, "禁牧休牧和草畜平衡监督检查人员依法履行监督检查职责时", "有关单位和个人", "予以配合", "拒绝和阻碍监督检查人员依法执行职务"⟩
theorem rule_eb9d6bd10dd5_19 (e) :
    evaluate check_eb9d6bd10dd5_19 e = .opposed ↔ Violated check_eb9d6bd10dd5_19 e :=
  conflict_iff _ _
example : tests check_eb9d6bd10dd5_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十一条（节选）　确因文物保护需要变更的，应当经原批准机关批准。
分句条件义务
-/
def check_5bf3dd6a2f04_11 : Branch := ⟨.d, "确因文物保护需要变更的", "", "经原批准机关批准", ""⟩
theorem rule_5bf3dd6a2f04_11 (e) :
    evaluate check_5bf3dd6a2f04_11 e = .opposed ↔ Violated check_5bf3dd6a2f04_11 e :=
  conflict_iff _ _
example : tests check_5bf3dd6a2f04_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十一条（节选）　保护规划经批准公布后，应当严格执行，不得擅自变更；
条件下的义务与禁止
-/
def check_f4b4f5e90d3d_11 : Branch := ⟨.db, "保护规划经批准公布后", "", "严格执行", "擅自变更"⟩
theorem rule_f4b4f5e90d3d_11 (e) :
    evaluate check_f4b4f5e90d3d_11 e = .opposed ↔ Violated check_f4b4f5e90d3d_11 e :=
  conflict_iff _ _
example : tests check_f4b4f5e90d3d_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十七条（节选）　被检查单位应当积极配合，不得阻挠、妨碍。
义务与禁止
-/
def check_467676a4929c_17 : Branch := ⟨.db, "", "被检查单位", "积极配合", "阻挠、妨碍"⟩
theorem rule_467676a4929c_17 (e) :
    evaluate check_467676a4929c_17 e = .opposed ↔ Violated check_467676a4929c_17 e :=
  conflict_iff _ _
example : tests check_467676a4929c_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
