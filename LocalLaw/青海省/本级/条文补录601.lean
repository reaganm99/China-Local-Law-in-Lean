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

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十一条（节选）　涉及重大公共利益或者重大利害关系的，应当进行听证。
分句条件义务
-/
def check_ca7e241896f9_11 : Branch := ⟨.d, "涉及重大公共利益或者重大利害关系的", "", "进行听证", ""⟩
theorem rule_ca7e241896f9_11 (e) :
    evaluate check_ca7e241896f9_11 e = .opposed ↔ Violated check_ca7e241896f9_11 e :=
  conflict_iff _ _
example : tests check_ca7e241896f9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十三条（节选）　口头答复的，受质询机关的负责人应当到会答复；
分句条件义务
-/
def check_9b97a36c3f65_23 : Branch := ⟨.d, "口头答复的", "受质询机关的负责人", "到会答复", ""⟩
theorem rule_9b97a36c3f65_23 (e) :
    evaluate check_9b97a36c3f65_23 e = .opposed ↔ Violated check_9b97a36c3f65_23 e :=
  conflict_iff _ _
example : tests check_9b97a36c3f65_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十五条（节选）　担任乡镇人民政府职务的，应当向本级人民代表大会辞去主席、副主席的职务。
分句条件义务
-/
def check_9b97a36c3f65_25 : Branch := ⟨.d, "担任乡镇人民政府职务的", "", "向本级人民代表大会辞去主席、副主席的职务", ""⟩
theorem rule_9b97a36c3f65_25 (e) :
    evaluate check_9b97a36c3f65_25 e = .opposed ↔ Violated check_9b97a36c3f65_25 e :=
  conflict_iff _ _
example : tests check_9b97a36c3f65_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第四十三条（节选）　在大会闭会期间，应当报告乡、民族乡、镇人民代表大会，并印发人民代表大会下一次会议。
条件下的两项义务
-/
def check_9b97a36c3f65_43 : Branch := ⟨.dd, "在大会闭会期间", "", "报告乡、民族乡、镇人民代表大会", "印发人民代表大会下一次会议"⟩
theorem rule_9b97a36c3f65_43 (e) :
    evaluate check_9b97a36c3f65_43 e = .opposed ↔ Violated check_9b97a36c3f65_43 e :=
  conflict_iff _ _
example : tests check_9b97a36c3f65_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十五条（节选）　因病或者其他特殊原因不能出席的，应当通过常务委员会办公厅向常务委员会主任或者主持日常工作的副主任书面请假。
分句条件义务
-/
def check_e2000a668a9f_15 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "通过常务委员会办公厅向常务委员会主任或者主持日常工作的副主任书面请假", ""⟩
theorem rule_e2000a668a9f_15 (e) :
    evaluate check_e2000a668a9f_15 e = .opposed ↔ Violated check_e2000a668a9f_15 e :=
  conflict_iff _ _
example : tests check_e2000a668a9f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_e2000a668a9f_20 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_e2000a668a9f_20 (e) :
    evaluate check_e2000a668a9f_20 e = .opposed ↔ Violated check_e2000a668a9f_20 e :=
  conflict_iff _ _
example : tests check_e2000a668a9f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十条（节选）　没有设司法所的，应当通过司法助理员向县级司法行政机关备案。
分句条件义务
-/
def check_b40bb51e2733_10 : Branch := ⟨.d, "没有设司法所的", "", "通过司法助理员向县级司法行政机关备案", ""⟩
theorem rule_b40bb51e2733_10 (e) :
    evaluate check_b40bb51e2733_10 e = .opposed ↔ Violated check_b40bb51e2733_10 e :=
  conflict_iff _ _
example : tests check_b40bb51e2733_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十一条（节选）　当事人应当自觉履行调解协议，不得擅自变更或者解除调解协议。
义务与禁止
-/
def check_b40bb51e2733_31 : Branch := ⟨.db, "", "当事人", "自觉履行调解协议", "擅自变更或者解除调解协议"⟩
theorem rule_b40bb51e2733_31 (e) :
    evaluate check_b40bb51e2733_31 e = .opposed ↔ Violated check_b40bb51e2733_31 e :=
  conflict_iff _ _
example : tests check_b40bb51e2733_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十一条（节选）　职工代表和职工董事、职工监事以及工会工作人员不同意恢复工作的，其所在企业应当给予本人年收入两倍的赔偿，并依法支付违法解除劳动合同的赔偿金。
条件下的两项义务
-/
def check_33061315807e_41 : Branch := ⟨.dd, "职工代表和职工董事、职工监事以及工会工作人员不同意恢复工作的", "其所在企业", "给予本人年收入两倍的赔偿", "依法支付违法解除劳动合同的赔偿金"⟩
theorem rule_33061315807e_41 (e) :
    evaluate check_33061315807e_41 e = .opposed ↔ Violated check_33061315807e_41 e :=
  conflict_iff _ _
example : tests check_33061315807e_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第八条（节选）　各级人民政府和有关部门应当严格执行全国统一的市场准入负面清单制度，不得另行制定市场准入性质的负面清单。
义务与禁止
-/
def check_b0874dab98fa_8 : Branch := ⟨.db, "", "各级人民政府和有关部门", "严格执行全国统一的市场准入负面清单制度", "另行制定市场准入性质的负面清单"⟩
theorem rule_b0874dab98fa_8 (e) :
    evaluate check_b0874dab98fa_8 e = .opposed ↔ Violated check_b0874dab98fa_8 e :=
  conflict_iff _ _
example : tests check_b0874dab98fa_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第三十条（节选）　实行区域评估的，政府相关部门应当在项目立项、核准、备案阶段，告知建设单位相关建设要求。
分句条件义务
-/
def check_b0874dab98fa_30 : Branch := ⟨.d, "实行区域评估的", "政府相关部门", "在项目立项、核准、备案阶段，告知建设单位相关建设要求", ""⟩
theorem rule_b0874dab98fa_30 (e) :
    evaluate check_b0874dab98fa_30 e = .opposed ↔ Violated check_b0874dab98fa_30 e :=
  conflict_iff _ _
example : tests check_b0874dab98fa_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第三十九条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，县级以上人民政府应当根据遭受突发事件影响的市场主体损失情况，制定救助、补贴、减免、安置等措施并组织实施。
分句条件义务
-/
def check_b0874dab98fa_39 : Branch := ⟨.d, "发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时", "县级以上人民政府", "根据遭受突发事件影响的市场主体损失情况，制定救助、补贴、减免、安置等措施并组织实施", ""⟩
theorem rule_b0874dab98fa_39 (e) :
    evaluate check_b0874dab98fa_39 e = .opposed ↔ Violated check_b0874dab98fa_39 e :=
  conflict_iff _ _
example : tests check_b0874dab98fa_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第二十四条（节选）　任何组织和个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民或者不信仰宗教的公民。
两项禁止
-/
def check_6692b44af5fb_24 : Branch := ⟨.bb, "", "任何组织和个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民或者不信仰宗教的公民"⟩
theorem rule_6692b44af5fb_24 (e) :
    evaluate check_6692b44af5fb_24 e = .opposed ↔ Violated check_6692b44af5fb_24 e :=
  conflict_iff _ _
example : tests check_6692b44af5fb_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第二十五条（节选）　任何组织和个人不得利用宗教干预国家行政、司法、教育、文化、生育政策等制度实施，不得利用宗教妨碍社会秩序、工作秩序和公民生产生活。
两项禁止
-/
def check_6692b44af5fb_25 : Branch := ⟨.bb, "", "任何组织和个人", "利用宗教干预国家行政、司法、教育、文化、生育政策等制度实施", "利用宗教妨碍社会秩序、工作秩序和公民生产生活"⟩
theorem rule_6692b44af5fb_25 (e) :
    evaluate check_6692b44af5fb_25 e = .opposed ↔ Violated check_6692b44af5fb_25 e :=
  conflict_iff _ _
example : tests check_6692b44af5fb_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第九条（节选）　任何单位和个人不得侵占他人科技成果，不得泄露科技成果转化活动涉及的国家秘密和商业秘密。
两项禁止
-/
def check_ea0b539ec18d_9 : Branch := ⟨.bb, "", "任何单位和个人", "侵占他人科技成果", "泄露科技成果转化活动涉及的国家秘密和商业秘密"⟩
theorem rule_ea0b539ec18d_9 (e) :
    evaluate check_ea0b539ec18d_9 e = .opposed ↔ Violated check_ea0b539ec18d_9 e :=
  conflict_iff _ _
example : tests check_ea0b539ec18d_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十六条（节选）　学校应当按照法律法规规定开齐开足体育课，不得占用或者变相占用体育课程时间。
义务与禁止
-/
def check_525242599ec7_16 : Branch := ⟨.db, "", "学校", "按照法律法规规定开齐开足体育课", "占用或者变相占用体育课程时间"⟩
theorem rule_525242599ec7_16 (e) :
    evaluate check_525242599ec7_16 e = .opposed ↔ Violated check_525242599ec7_16 e :=
  conflict_iff _ _
example : tests check_525242599ec7_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第五条（节选）　未经许可，不得以任何形式从事出版物批发、零售业务。
分句条件禁止
-/
def check_4a241f85d914_5 : Branch := ⟨.b, "未经许可", "", "以任何形式从事出版物批发、零售业务", ""⟩
theorem rule_4a241f85d914_5 (e) :
    evaluate check_4a241f85d914_5 e = .opposed ↔ Violated check_4a241f85d914_5 e :=
  conflict_iff _ _
example : tests check_4a241f85d914_5 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第十一条（节选）　变更其他事项的，应当到原发证机关办理变更手续。
分句条件义务
-/
def check_4a241f85d914_11 : Branch := ⟨.d, "变更其他事项的", "", "到原发证机关办理变更手续", ""⟩
theorem rule_4a241f85d914_11 (e) :
    evaluate check_4a241f85d914_11 e = .opposed ↔ Violated check_4a241f85d914_11 e :=
  conflict_iff _ _
example : tests check_4a241f85d914_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第十七条（节选）　通过信息网络批发、零售出版物的，应当提供真实准确的出版物名称、内容、价格、运费、配送方式、支付形式、退换货方式等主要信息，并将信息网络交易平台内出版物发行交易记录至少保存两年。
条件下的两项义务
-/
def check_4a241f85d914_17 : Branch := ⟨.dd, "通过信息网络批发、零售出版物的", "", "提供真实准确的出版物名称、内容、价格、运费、配送方式、支付形式、退换货方式等主要信息", "将信息网络交易平台内出版物发行交易记录至少保存两年"⟩
theorem rule_4a241f85d914_17 (e) :
    evaluate check_4a241f85d914_17 e = .opposed ↔ Violated check_4a241f85d914_17 e :=
  conflict_iff _ _
example : tests check_4a241f85d914_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二十条（节选）　发现违法案件不属于劳动保障监察事项的，应当及时移送有关部门处理；
分句条件义务
-/
def check_8f6298c8bfef_20 : Branch := ⟨.d, "发现违法案件不属于劳动保障监察事项的", "", "及时移送有关部门处理", ""⟩
theorem rule_8f6298c8bfef_20 (e) :
    evaluate check_8f6298c8bfef_20 e = .opposed ↔ Violated check_8f6298c8bfef_20 e :=
  conflict_iff _ _
example : tests check_8f6298c8bfef_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第八条（节选）　可可西里自然遗产地规划经批准后，应当向社会公布，接受公众监督。
分句条件义务
-/
def check_a5cdea476cfb_8 : Branch := ⟨.d, "可可西里自然遗产地规划经批准后", "", "向社会公布，接受公众监督", ""⟩
theorem rule_a5cdea476cfb_8 (e) :
    evaluate check_a5cdea476cfb_8 e = .opposed ↔ Violated check_a5cdea476cfb_8 e :=
  conflict_iff _ _
example : tests check_a5cdea476cfb_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十三条（节选）　被征收人选择房屋产权调换的，市、县级人民政府应当提供用于产权调换的房屋，并与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价。
条件下的两项义务
-/
def check_4379b9a28128_33 : Branch := ⟨.dd, "被征收人选择房屋产权调换的", "市、县级人民政府", "提供用于产权调换的房屋", "与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价"⟩
theorem rule_4379b9a28128_33 (e) :
    evaluate check_4379b9a28128_33 e = .opposed ↔ Violated check_4379b9a28128_33 e :=
  conflict_iff _ _
example : tests check_4379b9a28128_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十九条（节选）　非农业建设依法占用永久基本农田的，建设单位应当按照规定标准对所占用耕地耕作层的土壤进行剥离，剥离的耕作层土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良。
分句条件义务
-/
def check_97e01ac587f5_19 : Branch := ⟨.d, "非农业建设依法占用永久基本农田的", "建设单位", "按照规定标准对所占用耕地耕作层的土壤进行剥离，剥离的耕作层土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良", ""⟩
theorem rule_97e01ac587f5_19 (e) :
    evaluate check_97e01ac587f5_19 e = .opposed ↔ Violated check_97e01ac587f5_19 e :=
  conflict_iff _ _
example : tests check_97e01ac587f5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十六条（节选）　承租人将租赁房屋的部分或者全部再行转租时，必须征得出租人书面同意，并向房产行政主管部门办理登记备案手续。
条件下的两项义务
-/
def check_fbe7b8f32a14_26 : Branch := ⟨.dd, "承租人将租赁房屋的部分或者全部再行转租时", "", "征得出租人书面同意", "向房产行政主管部门办理登记备案手续"⟩
theorem rule_fbe7b8f32a14_26 (e) :
    evaluate check_fbe7b8f32a14_26 e = .opposed ↔ Violated check_fbe7b8f32a14_26 e :=
  conflict_iff _ _
example : tests check_fbe7b8f32a14_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第二十五条（节选）　未经有审批权的生态环境主管部门审查或者审查后未予批准的，建设单位不得开工建设。
分句条件禁止
-/
def check_938f4dc14bcd_25 : Branch := ⟨.b, "未经有审批权的生态环境主管部门审查或者审查后未予批准的", "建设单位", "开工建设", ""⟩
theorem rule_938f4dc14bcd_25 (e) :
    evaluate check_938f4dc14bcd_25 e = .opposed ↔ Violated check_938f4dc14bcd_25 e :=
  conflict_iff _ _
example : tests check_938f4dc14bcd_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十一条（节选）　工业生产企业排放硫化物和氮氧化物等气态污染物和粉尘的，应当执行国家和省相关排放标准；
分句条件义务
-/
def check_938f4dc14bcd_31 : Branch := ⟨.d, "工业生产企业排放硫化物和氮氧化物等气态污染物和粉尘的", "", "执行国家和省相关排放标准", ""⟩
theorem rule_938f4dc14bcd_31 (e) :
    evaluate check_938f4dc14bcd_31 e = .opposed ↔ Violated check_938f4dc14bcd_31 e :=
  conflict_iff _ _
example : tests check_938f4dc14bcd_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十四条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖。
分句条件义务
-/
def check_938f4dc14bcd_34 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_938f4dc14bcd_34 (e) :
    evaluate check_938f4dc14bcd_34 e = .opposed ↔ Violated check_938f4dc14bcd_34 e :=
  conflict_iff _ _
example : tests check_938f4dc14bcd_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十八条（节选）　运输煤炭、水泥、垃圾、渣土、砂石、泥浆等易撒漏扬散物质的，应当使用符合国家和本省有关技术规定的密闭运输车辆，并按照规定的时间、区域和线路行驶。
条件下的两项义务
-/
def check_938f4dc14bcd_38 : Branch := ⟨.dd, "运输煤炭、水泥、垃圾、渣土、砂石、泥浆等易撒漏扬散物质的", "", "使用符合国家和本省有关技术规定的密闭运输车辆", "按照规定的时间、区域和线路行驶"⟩
theorem rule_938f4dc14bcd_38 (e) :
    evaluate check_938f4dc14bcd_38 e = .opposed ↔ Violated check_938f4dc14bcd_38 e :=
  conflict_iff _ _
example : tests check_938f4dc14bcd_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第二十条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_4a0c77326696_20 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_4a0c77326696_20 (e) :
    evaluate check_4a0c77326696_20 e = .opposed ↔ Violated check_4a0c77326696_20 e :=
  conflict_iff _ _
example : tests check_4a0c77326696_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第二十四条（节选）　采用新工艺、新技术、新材料或者使用新设施、新设备的，应当对从业人员进行专门的安全生产教育和培训。
分句条件义务
-/
def check_4a0c77326696_24 : Branch := ⟨.d, "采用新工艺、新技术、新材料或者使用新设施、新设备的", "", "对从业人员进行专门的安全生产教育和培训", ""⟩
theorem rule_4a0c77326696_24 (e) :
    evaluate check_4a0c77326696_24 e = .opposed ↔ Violated check_4a0c77326696_24 e :=
  conflict_iff _ _
example : tests check_4a0c77326696_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三十七条（节选）　任何单位和个人不得改变建设工程的合理工期，不得降低安全标准。
两项禁止
-/
def check_4a0c77326696_37 : Branch := ⟨.bb, "", "任何单位和个人", "改变建设工程的合理工期", "降低安全标准"⟩
theorem rule_4a0c77326696_37 (e) :
    evaluate check_4a0c77326696_37 e = .opposed ↔ Violated check_4a0c77326696_37 e :=
  conflict_iff _ _
example : tests check_4a0c77326696_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）。
两项禁止
-/
def check_f3c20823b84a_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）"⟩
theorem rule_f3c20823b84a_3 (e) :
    evaluate check_f3c20823b84a_3 e = .opposed ↔ Violated check_f3c20823b84a_3 e :=
  conflict_iff _ _
example : tests check_f3c20823b84a_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三十九条（节选）　本省宗教教职人员到省外或者省外宗教教职人员到本省主持宗教活动、进修学经的，应当经本省宗教团体同意，并报省人民政府宗教事务部门备案。
条件下的两项义务
-/
def check_f3c20823b84a_39 : Branch := ⟨.dd, "本省宗教教职人员到省外或者省外宗教教职人员到本省主持宗教活动、进修学经的", "", "经本省宗教团体同意", "报省人民政府宗教事务部门备案"⟩
theorem rule_f3c20823b84a_39 (e) :
    evaluate check_f3c20823b84a_39 e = .opposed ↔ Violated check_f3c20823b84a_39 e :=
  conflict_iff _ _
example : tests check_f3c20823b84a_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十六条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_f3c20823b84a_56 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_f3c20823b84a_56 (e) :
    evaluate check_f3c20823b84a_56 e = .opposed ↔ Violated check_f3c20823b84a_56 e :=
  conflict_iff _ _
example : tests check_f3c20823b84a_56 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第六条（节选）　县级以上人民政府应当将农村牧区土地承包管理工作经费列入本级财政预算，不得向农牧民收取。
义务与禁止
-/
def check_3f743455ffc4_6 : Branch := ⟨.db, "", "县级以上人民政府", "将农村牧区土地承包管理工作经费列入本级财政预算", "向农牧民收取"⟩
theorem rule_3f743455ffc4_6 (e) :
    evaluate check_3f743455ffc4_6 e = .opposed ↔ Violated check_3f743455ffc4_6 e :=
  conflict_iff _ _
example : tests check_3f743455ffc4_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十条（节选）　承包方暂时不能耕种的，应当委托他人代耕；
分句条件义务
-/
def check_3f743455ffc4_20 : Branch := ⟨.d, "承包方暂时不能耕种的", "", "委托他人代耕", ""⟩
theorem rule_3f743455ffc4_20 (e) :
    evaluate check_3f743455ffc4_20 e = .opposed ↔ Violated check_3f743455ffc4_20 e :=
  conflict_iff _ _
example : tests check_3f743455ffc4_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三十条（节选）　采取转让方式流转的，应当经发包方同意；
分句条件义务
-/
def check_3f743455ffc4_30 : Branch := ⟨.d, "采取转让方式流转的", "", "经发包方同意", ""⟩
theorem rule_3f743455ffc4_30 (e) :
    evaluate check_3f743455ffc4_30 e = .opposed ↔ Violated check_3f743455ffc4_30 e :=
  conflict_iff _ _
example : tests check_3f743455ffc4_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第八条（节选）　人民政府、人民法院和人民检察院向本级人民代表大会常务委员会要求报告专项工作的，应当在每年十一月底前，向常务委员会提出下一年度专项工作报告的议题建议。
分句条件义务
-/
def check_29cdf146ee94_8 : Branch := ⟨.d, "人民政府、人民法院和人民检察院向本级人民代表大会常务委员会要求报告专项工作的", "", "在每年十一月底前，向常务委员会提出下一年度专项工作报告的议题建议", ""⟩
theorem rule_29cdf146ee94_8 (e) :
    evaluate check_29cdf146ee94_8 e = .opposed ↔ Violated check_29cdf146ee94_8 e :=
  conflict_iff _ _
example : tests check_29cdf146ee94_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十三条（节选）　报告内容涉及重大、综合事项的，应当由人民政府负责人报告。
分句条件义务
-/
def check_29cdf146ee94_13 : Branch := ⟨.d, "报告内容涉及重大、综合事项的", "", "由人民政府负责人报告", ""⟩
theorem rule_29cdf146ee94_13 (e) :
    evaluate check_29cdf146ee94_13 e = .opposed ↔ Violated check_29cdf146ee94_13 e :=
  conflict_iff _ _
example : tests check_29cdf146ee94_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十五条（节选）　常务委员会对专项工作报告作出决议的，报告机关应当按照决议要求的期限，将执行决议情况向常务委员会报告。
分句条件义务
-/
def check_29cdf146ee94_15 : Branch := ⟨.d, "常务委员会对专项工作报告作出决议的", "报告机关", "按照决议要求的期限，将执行决议情况向常务委员会报告", ""⟩
theorem rule_29cdf146ee94_15 (e) :
    evaluate check_29cdf146ee94_15 e = .opposed ↔ Violated check_29cdf146ee94_15 e :=
  conflict_iff _ _
example : tests check_29cdf146ee94_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十九条（节选）　经济运行发生重大变化时，人民政府应当及时向本级人民代表大会常务委员会报告，并作出说明。
条件下的两项义务
-/
def check_29cdf146ee94_19 : Branch := ⟨.dd, "经济运行发生重大变化时", "人民政府", "及时向本级人民代表大会常务委员会报告", "作出说明"⟩
theorem rule_29cdf146ee94_19 (e) :
    evaluate check_29cdf146ee94_19 e = .opposed ↔ Violated check_29cdf146ee94_19 e :=
  conflict_iff _ _
example : tests check_29cdf146ee94_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十二条（节选）　居民委员会讨论与其有关的问题时，上述单位应当派代表参加，并遵守居民委员会通过的有关决定。
条件下的两项义务
-/
def check_2e3d8934cd13_22 : Branch := ⟨.dd, "居民委员会讨论与其有关的问题时", "上述单位", "派代表参加", "遵守居民委员会通过的有关决定"⟩
theorem rule_2e3d8934cd13_22 (e) :
    evaluate check_2e3d8934cd13_22 e = .opposed ↔ Violated check_2e3d8934cd13_22 e :=
  conflict_iff _ _
example : tests check_2e3d8934cd13_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第八条（节选）　排放情况有重大改变的，必须按时限要求重新申报。
分句条件义务
-/
def check_3bce4ed058a1_8 : Branch := ⟨.d, "排放情况有重大改变的", "", "按时限要求重新申报", ""⟩
theorem rule_3bce4ed058a1_8 (e) :
    evaluate check_3bce4ed058a1_8 e = .opposed ↔ Violated check_3bce4ed058a1_8 e :=
  conflict_iff _ _
example : tests check_3bce4ed058a1_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十一条（节选）　其大气污染防治设施确需拆除或者闲置以及因故障、检修等无法正常运行的，应当及时向当地环境保护行政主管部门报告，并采取有效措施以减轻污染。
条件下的两项义务
-/
def check_3bce4ed058a1_11 : Branch := ⟨.dd, "其大气污染防治设施确需拆除或者闲置以及因故障、检修等无法正常运行的", "", "及时向当地环境保护行政主管部门报告", "采取有效措施以减轻污染"⟩
theorem rule_3bce4ed058a1_11 (e) :
    evaluate check_3bce4ed058a1_11 e = .opposed ↔ Violated check_3bce4ed058a1_11 e :=
  conflict_iff _ _
example : tests check_3bce4ed058a1_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位在培养、选拔和任用干部时，必须坚持男女平等的原则，并有适当数量的妇女担任领导成员。
条件下的两项义务
-/
def check_dfad5a081c20_9 : Branch := ⟨.dd, "国家机关、社会团体、企业事业单位在培养、选拔和任用干部时", "", "坚持男女平等的原则", "有适当数量的妇女担任领导成员"⟩
theorem rule_dfad5a081c20_9 (e) :
    evaluate check_dfad5a081c20_9 e = .opposed ↔ Violated check_dfad5a081c20_9 e :=
  conflict_iff _ _
example : tests check_dfad5a081c20_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十三条（节选）　父母或者其他法定监护人必须保证适龄女性儿童少年接受并完成义务教育，不得迫使女性儿童少年辍学。
义务与禁止
-/
def check_dfad5a081c20_13 : Branch := ⟨.db, "", "父母或者其他法定监护人", "保证适龄女性儿童少年接受并完成义务教育", "迫使女性儿童少年辍学"⟩
theorem rule_dfad5a081c20_13 (e) :
    evaluate check_dfad5a081c20_13 e = .opposed ↔ Violated check_dfad5a081c20_13 e :=
  conflict_iff _ _
example : tests check_dfad5a081c20_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十六条（节选）　在制定村民自治章程、村规民约或者讨论决定农村集体经济组织各项权益事项时，不得以妇女未婚、已婚、离婚、丧偶等为由，侵害妇女在农村集体经济组织中的财产权益。
分句条件禁止
-/
def check_dfad5a081c20_26 : Branch := ⟨.b, "在制定村民自治章程、村规民约或者讨论决定农村集体经济组织各项权益事项时", "", "以妇女未婚、已婚、离婚、丧偶等为由，侵害妇女在农村集体经济组织中的财产权益", ""⟩
theorem rule_dfad5a081c20_26 (e) :
    evaluate check_dfad5a081c20_26 e = .opposed ↔ Violated check_dfad5a081c20_26 e :=
  conflict_iff _ _
example : tests check_dfad5a081c20_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十三条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_caa763980188_13 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_caa763980188_13 (e) :
    evaluate check_caa763980188_13 e = .opposed ↔ Violated check_caa763980188_13 e :=
  conflict_iff _ _
example : tests check_caa763980188_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十七条（节选）　任何组织和个人不得侵占、挪用、任意调拨工会的财产、经费和国家拨给工会使用的不动产，不得将工会的财产、经费和国家拨给工会使用的不动产作为所在单位的资产予以查封、扣押或者作其他违法处理。
两项禁止
-/
def check_caa763980188_47 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、挪用、任意调拨工会的财产、经费和国家拨给工会使用的不动产", "将工会的财产、经费和国家拨给工会使用的不动产作为所在单位的资产予以查封、扣押或者作其他违法处理"⟩
theorem rule_caa763980188_47 (e) :
    evaluate check_caa763980188_47 e = .opposed ↔ Violated check_caa763980188_47 e :=
  conflict_iff _ _
example : tests check_caa763980188_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十八条（节选）　确需易地重建的，政府或者有关单位应当确保迁建所需土地和资金补偿。
分句条件义务
-/
def check_caa763980188_48 : Branch := ⟨.d, "确需易地重建的", "政府或者有关单位", "确保迁建所需土地和资金补偿", ""⟩
theorem rule_caa763980188_48 (e) :
    evaluate check_caa763980188_48 e = .opposed ↔ Violated check_caa763980188_48 e :=
  conflict_iff _ _
example : tests check_caa763980188_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十三条（节选）　招标人不得向投标人提出招标文件以外的其他要求，不得将投标人先行垫资等其他要求作为评标中标条件。
两项禁止
-/
def check_d9776e78a871_13 : Branch := ⟨.bb, "", "招标人", "向投标人提出招标文件以外的其他要求", "将投标人先行垫资等其他要求作为评标中标条件"⟩
theorem rule_d9776e78a871_13 (e) :
    evaluate check_d9776e78a871_13 e = .opposed ↔ Violated check_d9776e78a871_13 e :=
  conflict_iff _ _
example : tests check_d9776e78a871_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十六条（节选）　公示期满后，招标人应当向中标人发出中标通知书，同时通知未中标人。
分句条件义务
-/
def check_d9776e78a871_26 : Branch := ⟨.d, "公示期满后", "招标人", "向中标人发出中标通知书，同时通知未中标人", ""⟩
theorem rule_d9776e78a871_26 (e) :
    evaluate check_d9776e78a871_26 e = .opposed ↔ Violated check_d9776e78a871_26 e :=
  conflict_iff _ _
example : tests check_d9776e78a871_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十三条（节选）　任何单位或者个人不得私自发掘地下和水域中的文物，不得阻挠依法进行的考古发掘工作。
两项禁止
-/
def check_b050fcd417b2_23 : Branch := ⟨.bb, "", "任何单位或者个人", "私自发掘地下和水域中的文物", "阻挠依法进行的考古发掘工作"⟩
theorem rule_b050fcd417b2_23 (e) :
    evaluate check_b050fcd417b2_23 e = .opposed ↔ Violated check_b050fcd417b2_23 e :=
  conflict_iff _ _
example : tests check_b050fcd417b2_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十六条（节选）　利用文物保护单位拍摄电影、电视和其他音像制品以及举办大型活动的，拍摄单位或者举办单位应当制定文物保护方案，并按照审批权限报文物行政部门批准。
条件下的两项义务
-/
def check_b050fcd417b2_46 : Branch := ⟨.dd, "利用文物保护单位拍摄电影、电视和其他音像制品以及举办大型活动的", "拍摄单位或者举办单位", "制定文物保护方案", "按照审批权限报文物行政部门批准"⟩
theorem rule_b050fcd417b2_46 (e) :
    evaluate check_b050fcd417b2_46 e = .opposed ↔ Violated check_b050fcd417b2_46 e :=
  conflict_iff _ _
example : tests check_b050fcd417b2_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十条（节选）　经医学检查认为不宜生育的，医疗保健机构应当向当事人说明情况，提出医学意见。
分句条件义务
-/
def check_6fb228e6e27c_20 : Branch := ⟨.d, "经医学检查认为不宜生育的", "医疗保健机构", "向当事人说明情况，提出医学意见", ""⟩
theorem rule_6fb228e6e27c_20 (e) :
    evaluate check_6fb228e6e27c_20 e = .opposed ↔ Violated check_6fb228e6e27c_20 e :=
  conflict_iff _ _
example : tests check_6fb228e6e27c_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十三条（节选）　用人单位应当遵守国家有关女职工劳动保护的规定，不得损害女职工在孕期、产期和哺乳期的合法权益。
义务与禁止
-/
def check_6fb228e6e27c_23 : Branch := ⟨.db, "", "用人单位", "遵守国家有关女职工劳动保护的规定", "损害女职工在孕期、产期和哺乳期的合法权益"⟩
theorem rule_6fb228e6e27c_23 (e) :
    evaluate check_6fb228e6e27c_23 e = .opposed ↔ Violated check_6fb228e6e27c_23 e :=
  conflict_iff _ _
example : tests check_6fb228e6e27c_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十六条（节选）　生产建设项目竣工验收前，生产建设单位应当向水土保持方案审批部门申请验收水土保持设施；
分句条件义务
-/
def check_c2d07e3a94ca_16 : Branch := ⟨.d, "生产建设项目竣工验收前", "生产建设单位", "向水土保持方案审批部门申请验收水土保持设施", ""⟩
theorem rule_c2d07e3a94ca_16 (e) :
    evaluate check_c2d07e3a94ca_16 e = .opposed ↔ Violated check_c2d07e3a94ca_16 e :=
  conflict_iff _ _
example : tests check_c2d07e3a94ca_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十七条（节选）　确需废弃的，应当堆放在水土保持方案确定的专门存放地，不得向专门存放地以外的区域倾倒。
条件下的义务与禁止
-/
def check_c2d07e3a94ca_17 : Branch := ⟨.db, "确需废弃的", "", "堆放在水土保持方案确定的专门存放地", "向专门存放地以外的区域倾倒"⟩
theorem rule_c2d07e3a94ca_17 (e) :
    evaluate check_c2d07e3a94ca_17 e = .opposed ↔ Violated check_c2d07e3a94ca_17 e :=
  conflict_iff _ _
example : tests check_c2d07e3a94ca_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第四十三条（节选）　县级以上人民政府或者上级水行政管理部门发现下级人民政府或者下级水行政管理部门在工作中有违法或者失职行为的，应当责令其限期改正，并依法追究有关人员的责任。
条件下的两项义务
-/
def check_df3cae04d503_43 : Branch := ⟨.dd, "县级以上人民政府或者上级水行政管理部门发现下级人民政府或者下级水行政管理部门在工作中有违法或者失职行为的", "", "责令其限期改正", "依法追究有关人员的责任"⟩
theorem rule_df3cae04d503_43 (e) :
    evaluate check_df3cae04d503_43 e = .opposed ↔ Violated check_df3cae04d503_43 e :=
  conflict_iff _ _
example : tests check_df3cae04d503_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第三十七条（节选）　渔政监督管理机构作出行政处罚决定时，应当填写处罚决定书；
分句条件义务
-/
def check_a0f29f0a6fec_37 : Branch := ⟨.d, "渔政监督管理机构作出行政处罚决定时", "", "填写处罚决定书", ""⟩
theorem rule_a0f29f0a6fec_37 (e) :
    evaluate check_a0f29f0a6fec_37 e = .opposed ↔ Violated check_a0f29f0a6fec_37 e :=
  conflict_iff _ _
example : tests check_a0f29f0a6fec_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十五条（节选）　公民献血时，应当出示本人居民身份证等有效证件，并按照规定如实登记。
条件下的两项义务
-/
def check_cb302f924219_15 : Branch := ⟨.dd, "公民献血时", "", "出示本人居民身份证等有效证件", "按照规定如实登记"⟩
theorem rule_cb302f924219_15 (e) :
    evaluate check_cb302f924219_15 e = .opposed ↔ Violated check_cb302f924219_15 e :=
  conflict_iff _ _
example : tests check_cb302f924219_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十一条（节选）　矿山企业发生重伤事故后，应当在24小时内向矿山企业主管部门、安全生产监督管理部门报告；
分句条件义务
-/
def check_92ee84967417_31 : Branch := ⟨.d, "矿山企业发生重伤事故后", "", "在24小时内向矿山企业主管部门、安全生产监督管理部门报告", ""⟩
theorem rule_92ee84967417_31 (e) :
    evaluate check_92ee84967417_31 e = .opposed ↔ Violated check_92ee84967417_31 e :=
  conflict_iff _ _
example : tests check_92ee84967417_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十八条（节选）　任何组织和个人不得冒用、滥用、篡改红十字标志和名称，不得利用红十字标志和名称或者容易导致混淆的标志和名称牟利。
两项禁止
-/
def check_47495c5b81e5_18 : Branch := ⟨.bb, "", "任何组织和个人", "冒用、滥用、篡改红十字标志和名称", "利用红十字标志和名称或者容易导致混淆的标志和名称牟利"⟩
theorem rule_47495c5b81e5_18 (e) :
    evaluate check_47495c5b81e5_18 e = .opposed ↔ Violated check_47495c5b81e5_18 e :=
  conflict_iff _ _
example : tests check_47495c5b81e5_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第十三条（节选）　公民、法人和其他组织应当配合节能主管部门或者省节能监察机构依法开展节能监督检查，不得阻碍或者拒绝接受节能监督检查。
义务与禁止
-/
def check_c7cf16e358ea_13 : Branch := ⟨.db, "", "公民、法人和其他组织", "配合节能主管部门或者省节能监察机构依法开展节能监督检查", "阻碍或者拒绝接受节能监督检查"⟩
theorem rule_c7cf16e358ea_13 (e) :
    evaluate check_c7cf16e358ea_13 e = .opposed ↔ Violated check_c7cf16e358ea_13 e :=
  conflict_iff _ _
example : tests check_c7cf16e358ea_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第三十条（节选）　建设单位组织竣工验收时，应当对建筑节能工程进行专项检验，并在工程竣工验收报告中注明建筑节能的落实情况；
条件下的两项义务
-/
def check_c7cf16e358ea_30 : Branch := ⟨.dd, "建设单位组织竣工验收时", "", "对建筑节能工程进行专项检验", "在工程竣工验收报告中注明建筑节能的落实情况"⟩
theorem rule_c7cf16e358ea_30 (e) :
    evaluate check_c7cf16e358ea_30 e = .opposed ↔ Violated check_c7cf16e358ea_30 e :=
  conflict_iff _ _
example : tests check_c7cf16e358ea_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第三十一条（节选）　房地产开发企业在销售房屋时，应当按照国家规定在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明所售房屋的能源消耗指标、节能措施、保温隔热工程保修期等信息，并对其真实性、准确性负责。
条件下的两项义务
-/
def check_c7cf16e358ea_31 : Branch := ⟨.dd, "房地产开发企业在销售房屋时", "", "按照国家规定在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明所售房屋的能源消耗指标、节能措施、保温隔热工程保修期等信息", "对其真实性、准确性负责"⟩
theorem rule_c7cf16e358ea_31 (e) :
    evaluate check_c7cf16e358ea_31 e = .opposed ↔ Violated check_c7cf16e358ea_31 e :=
  conflict_iff _ _
example : tests check_c7cf16e358ea_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十六条（节选）　因建设使用国家所有草原的，应当依法办理审核审批手续，并向草原承包经营者给予补偿。
条件下的两项义务
-/
def check_d4ff5d87c899_36 : Branch := ⟨.dd, "因建设使用国家所有草原的", "", "依法办理审核审批手续", "向草原承包经营者给予补偿"⟩
theorem rule_d4ff5d87c899_36 (e) :
    evaluate check_d4ff5d87c899_36 e = .opposed ↔ Violated check_d4ff5d87c899_36 e :=
  conflict_iff _ _
example : tests check_d4ff5d87c899_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十七条（节选）　机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_066e86fbdc3a_37 : Branch := ⟨.d, "机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_066e86fbdc3a_37 (e) :
    evaluate check_066e86fbdc3a_37 e = .opposed ↔ Violated check_066e86fbdc3a_37 e :=
  conflict_iff _ _
example : tests check_066e86fbdc3a_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十三条（节选）　结案后，办案单位应当及时送交当地野生动物行政主管部门按国家有关规定处理。
分句条件义务
-/
def check_af9bf155eacf_13 : Branch := ⟨.d, "结案后", "办案单位", "及时送交当地野生动物行政主管部门按国家有关规定处理", ""⟩
theorem rule_af9bf155eacf_13 (e) :
    evaluate check_af9bf155eacf_13 e = .opposed ↔ Violated check_af9bf155eacf_13 e :=
  conflict_iff _ _
example : tests check_af9bf155eacf_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十三条（节选）　赠送、交换驯养繁殖的野生动物及其产品的，必须按其保护级别报林业部或者省野生动物行政主管部门批准；
分句条件义务
-/
def check_af9bf155eacf_23 : Branch := ⟨.d, "赠送、交换驯养繁殖的野生动物及其产品的", "", "按其保护级别报林业部或者省野生动物行政主管部门批准", ""⟩
theorem rule_af9bf155eacf_23 (e) :
    evaluate check_af9bf155eacf_23 e = .opposed ↔ Violated check_af9bf155eacf_23 e :=
  conflict_iff _ _
example : tests check_af9bf155eacf_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十四条（节选）　人民法院、人民检察院在办理涉及未成年人案件时，应当对未成年人的父母或者其他监护人提供家庭教育指导，督促其履行家庭教育责任。
分句条件义务
-/
def check_640598eb8fb8_34 : Branch := ⟨.d, "人民法院、人民检察院在办理涉及未成年人案件时", "", "对未成年人的父母或者其他监护人提供家庭教育指导，督促其履行家庭教育责任", ""⟩
theorem rule_640598eb8fb8_34 (e) :
    evaluate check_640598eb8fb8_34 e = .opposed ↔ Violated check_640598eb8fb8_34 e :=
  conflict_iff _ _
example : tests check_640598eb8fb8_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十条（节选）　房屋建筑工程、市政建设工程立项后，建设单位应当按照分级管理权限，向工程所在地县级以上人民政府建设行政管理部门报建。
分句条件义务
-/
def check_37664d9b87a1_10 : Branch := ⟨.d, "房屋建筑工程、市政建设工程立项后", "建设单位", "按照分级管理权限，向工程所在地县级以上人民政府建设行政管理部门报建", ""⟩
theorem rule_37664d9b87a1_10 (e) :
    evaluate check_37664d9b87a1_10 e = .opposed ↔ Violated check_37664d9b87a1_10 e :=
  conflict_iff _ _
example : tests check_37664d9b87a1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十五条（节选）　房屋建筑工程、市政建设工程开工前，建设单位应当按照国家和省有关规定，到工程所在地县级以上人民政府建设行政管理部门申请领取施工许可证。
分句条件义务
-/
def check_37664d9b87a1_15 : Branch := ⟨.d, "房屋建筑工程、市政建设工程开工前", "建设单位", "按照国家和省有关规定，到工程所在地县级以上人民政府建设行政管理部门申请领取施工许可证", ""⟩
theorem rule_37664d9b87a1_15 (e) :
    evaluate check_37664d9b87a1_15 e = .opposed ↔ Violated check_37664d9b87a1_15 e :=
  conflict_iff _ _
example : tests check_37664d9b87a1_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第八条（节选）　政府有关部门接到举报、投诉后，应当及时查处，并将处理结果告知举报人、投诉人。
条件下的两项义务
-/
def check_a8790f13aa39_8 : Branch := ⟨.dd, "政府有关部门接到举报、投诉后", "", "及时查处", "将处理结果告知举报人、投诉人"⟩
theorem rule_a8790f13aa39_8 (e) :
    evaluate check_a8790f13aa39_8 e = .opposed ↔ Violated check_a8790f13aa39_8 e :=
  conflict_iff _ _
example : tests check_a8790f13aa39_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十二条（节选）　户外广告设置期满后，应当自行拆除或者更换；
分句条件义务
-/
def check_0466b24a3275_22 : Branch := ⟨.d, "户外广告设置期满后", "", "自行拆除或者更换", ""⟩
theorem rule_0466b24a3275_22 (e) :
    evaluate check_0466b24a3275_22 e = .opposed ↔ Violated check_0466b24a3275_22 e :=
  conflict_iff _ _
example : tests check_0466b24a3275_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十条（节选）　编制或者调整国民经济和社会发展规划、土地利用总体规划、城乡规划以及其他涉及旅游的专项规划时，有关部门应当考虑旅游业发展实际需求，并征求本级人民政府文化和旅游主管部门意见。
条件下的两项义务
-/
def check_6b7d01b36648_10 : Branch := ⟨.dd, "编制或者调整国民经济和社会发展规划、土地利用总体规划、城乡规划以及其他涉及旅游的专项规划时", "有关部门", "考虑旅游业发展实际需求", "征求本级人民政府文化和旅游主管部门意见"⟩
theorem rule_6b7d01b36648_10 (e) :
    evaluate check_6b7d01b36648_10 e = .opposed ↔ Violated check_6b7d01b36648_10 e :=
  conflict_iff _ _
example : tests check_6b7d01b36648_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十一条（节选）　在规划报送批准前，应当通过召开论证会、评审会和公开征求意见等方式，听取有关部门、专家学者和社会公众的意见。
分句条件义务
-/
def check_6b7d01b36648_11 : Branch := ⟨.d, "在规划报送批准前", "", "通过召开论证会、评审会和公开征求意见等方式，听取有关部门、专家学者和社会公众的意见", ""⟩
theorem rule_6b7d01b36648_11 (e) :
    evaluate check_6b7d01b36648_11 e = .opposed ↔ Violated check_6b7d01b36648_11 e :=
  conflict_iff _ _
example : tests check_6b7d01b36648_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十二条（节选）　确需变更或者调整的，应当报原审批机关批准。
分句条件义务
-/
def check_6b7d01b36648_12 : Branch := ⟨.d, "确需变更或者调整的", "", "报原审批机关批准", ""⟩
theorem rule_6b7d01b36648_12 (e) :
    evaluate check_6b7d01b36648_12 e = .opposed ↔ Violated check_6b7d01b36648_12 e :=
  conflict_iff _ _
example : tests check_6b7d01b36648_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十三条（节选）　利用人文资源开发旅游项目的，应当保持其传统格局、历史风貌和民族特色，不得擅自改建、扩建、拆迁；
条件下的义务与禁止
-/
def check_6b7d01b36648_13 : Branch := ⟨.db, "利用人文资源开发旅游项目的", "", "保持其传统格局、历史风貌和民族特色", "擅自改建、扩建、拆迁"⟩
theorem rule_6b7d01b36648_13 (e) :
    evaluate check_6b7d01b36648_13 e = .opposed ↔ Violated check_6b7d01b36648_13 e :=
  conflict_iff _ _
example : tests check_6b7d01b36648_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十七条（节选）　通过互联网经营旅行社业务的，应当依法取得旅行社业务经营许可证，并在显要位置登载营业执照及相关资质信息。
条件下的两项义务
-/
def check_6b7d01b36648_37 : Branch := ⟨.dd, "通过互联网经营旅行社业务的", "", "依法取得旅行社业务经营许可证", "在显要位置登载营业执照及相关资质信息"⟩
theorem rule_6b7d01b36648_37 (e) :
    evaluate check_6b7d01b36648_37 e = .opposed ↔ Violated check_6b7d01b36648_37 e :=
  conflict_iff _ _
example : tests check_6b7d01b36648_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十九条（节选）　学校按照规定对未成年学生实施教育惩戒或者处分的，应当听取未成年学生及其父母或者其他监护人的陈述和申辩；
分句条件义务
-/
def check_d6fcc620bbf9_19 : Branch := ⟨.d, "学校按照规定对未成年学生实施教育惩戒或者处分的", "", "听取未成年学生及其父母或者其他监护人的陈述和申辩", ""⟩
theorem rule_d6fcc620bbf9_19 (e) :
    evaluate check_d6fcc620bbf9_19 e = .opposed ↔ Violated check_d6fcc620bbf9_19 e :=
  conflict_iff _ _
example : tests check_d6fcc620bbf9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十一条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_d6fcc620bbf9_31 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_d6fcc620bbf9_31 (e) :
    evaluate check_d6fcc620bbf9_31 e = .opposed ↔ Violated check_d6fcc620bbf9_31 e :=
  conflict_iff _ _
example : tests check_d6fcc620bbf9_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十四条（节选）　任何组织和个人不得以恐吓、诱骗或者收买等方式迫使、引诱未成年人表演恐怖暴力、淫秽色情、迷信邪教、奢靡浪费、低俗恶搞等节目，不得利用未成年人非法从事营利活动。
两项禁止
-/
def check_d6fcc620bbf9_34 : Branch := ⟨.bb, "", "任何组织和个人", "以恐吓、诱骗或者收买等方式迫使、引诱未成年人表演恐怖暴力、淫秽色情、迷信邪教、奢靡浪费、低俗恶搞等节目", "利用未成年人非法从事营利活动"⟩
theorem rule_d6fcc620bbf9_34 (e) :
    evaluate check_d6fcc620bbf9_34 e = .opposed ↔ Violated check_d6fcc620bbf9_34 e :=
  conflict_iff _ _
example : tests check_d6fcc620bbf9_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四十九条（节选）　对没有完成义务教育的，应当保证其继续接受义务教育。
分句条件义务
-/
def check_d6fcc620bbf9_49 : Branch := ⟨.d, "对没有完成义务教育的", "", "保证其继续接受义务教育", ""⟩
theorem rule_d6fcc620bbf9_49 (e) :
    evaluate check_d6fcc620bbf9_49 e = .opposed ↔ Violated check_d6fcc620bbf9_49 e :=
  conflict_iff _ _
example : tests check_d6fcc620bbf9_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第四十八条（节选）　造成村集体财产损失的，直接责任人应当依法承担赔偿责任。
分句条件义务
-/
def check_a93a589f7836_48 : Branch := ⟨.d, "造成村集体财产损失的", "直接责任人", "依法承担赔偿责任", ""⟩
theorem rule_a93a589f7836_48 (e) :
    evaluate check_a93a589f7836_48 e = .opposed ↔ Violated check_a93a589f7836_48 e :=
  conflict_iff _ _
example : tests check_a93a589f7836_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十二条（节选）　经检测不符合质量安全标准的，应当及时采取管控措施，且不得销售。
条件下的义务与禁止
-/
def check_bc22e5c01edd_22 : Branch := ⟨.db, "经检测不符合质量安全标准的", "", "及时采取管控措施", "销售"⟩
theorem rule_bc22e5c01edd_22 (e) :
    evaluate check_bc22e5c01edd_22 e = .opposed ↔ Violated check_bc22e5c01edd_22 e :=
  conflict_iff _ _
example : tests check_bc22e5c01edd_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第十七条（节选）　普通高级中学、完全中学、中等职业技术学校、高等院校、成人教育机构必须招收符合国家规定的录取条件的残疾考生入学，不得以残疾为由在入学、升学、学位授予等方面歧视残疾人。
义务与禁止
-/
def check_73df013f4bfe_17 : Branch := ⟨.db, "", "普通高级中学、完全中学、中等职业技术学校、高等院校、成人教育机构", "招收符合国家规定的录取条件的残疾考生入学", "以残疾为由在入学、升学、学位授予等方面歧视残疾人"⟩
theorem rule_73df013f4bfe_17 (e) :
    evaluate check_73df013f4bfe_17 e = .opposed ↔ Violated check_73df013f4bfe_17 e :=
  conflict_iff _ _
example : tests check_73df013f4bfe_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第二十七条（节选）　用人单位应当为残疾职工提供适合其身体状况的劳动条件和劳动保护，不得在晋职、晋级、职称评定、劳动报酬、社会保险、生活福利等方面歧视残疾职工。
义务与禁止
-/
def check_73df013f4bfe_27 : Branch := ⟨.db, "", "用人单位", "为残疾职工提供适合其身体状况的劳动条件和劳动保护", "在晋职、晋级、职称评定、劳动报酬、社会保险、生活福利等方面歧视残疾职工"⟩
theorem rule_73df013f4bfe_27 (e) :
    evaluate check_73df013f4bfe_27 e = .opposed ↔ Violated check_73df013f4bfe_27 e :=
  conflict_iff _ _
example : tests check_73df013f4bfe_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十条（节选）　航班发生延误或者取消时，机场管理机构、航空运输企业应当及时公开发布有关航班延误或者取消的信息、原因及补救措施；
分句条件义务
-/
def check_a87929740bc3_30 : Branch := ⟨.d, "航班发生延误或者取消时", "机场管理机构、航空运输企业", "及时公开发布有关航班延误或者取消的信息、原因及补救措施", ""⟩
theorem rule_a87929740bc3_30 (e) :
    evaluate check_a87929740bc3_30 e = .opposed ↔ Violated check_a87929740bc3_30 e :=
  conflict_iff _ _
example : tests check_a87929740bc3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十六条（节选）　无法消除的，应当通报机场所在地无线电管理机构。
分句条件义务
-/
def check_a87929740bc3_46 : Branch := ⟨.d, "无法消除的", "", "通报机场所在地无线电管理机构", ""⟩
theorem rule_a87929740bc3_46 (e) :
    evaluate check_a87929740bc3_46 e = .opposed ↔ Violated check_a87929740bc3_46 e :=
  conflict_iff _ _
example : tests check_a87929740bc3_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十条（节选）　有关组织和个人应当予以配合，不得拒绝、阻挠。
义务与禁止
-/
def check_88d50fc3e043_10 : Branch := ⟨.db, "", "有关组织和个人", "予以配合", "拒绝、阻挠"⟩
theorem rule_88d50fc3e043_10 (e) :
    evaluate check_88d50fc3e043_10 e = .opposed ↔ Violated check_88d50fc3e043_10 e :=
  conflict_iff _ _
example : tests check_88d50fc3e043_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第三十三条（节选）　未经审核或者经审核不符合要求的，不得作为行政处罚的证据。
分句条件禁止
-/
def check_673cae17021f_33 : Branch := ⟨.b, "未经审核或者经审核不符合要求的", "", "作为行政处罚的证据", ""⟩
theorem rule_673cae17021f_33 (e) :
    evaluate check_673cae17021f_33 e = .opposed ↔ Violated check_673cae17021f_33 e :=
  conflict_iff _ _
example : tests check_673cae17021f_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第十九条（节选）　对不听劝阻、制止的，应当及时向消防救援机构或者公安派出所报告。
分句条件义务
-/
def check_355d2b53d59e_19 : Branch := ⟨.d, "对不听劝阻、制止的", "", "及时向消防救援机构或者公安派出所报告", ""⟩
theorem rule_355d2b53d59e_19 (e) :
    evaluate check_355d2b53d59e_19 e = .opposed ↔ Violated check_355d2b53d59e_19 e :=
  conflict_iff _ _
example : tests check_355d2b53d59e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二十条（节选）　管理人或者使用人应当保障疏散通道、安全出口和消防车辆通道畅通，不得设置影响消防设施使用的阻隔设施。
义务与禁止
-/
def check_355d2b53d59e_20 : Branch := ⟨.db, "", "管理人或者使用人", "保障疏散通道、安全出口和消防车辆通道畅通", "设置影响消防设施使用的阻隔设施"⟩
theorem rule_355d2b53d59e_20 (e) :
    evaluate check_355d2b53d59e_20 e = .opposed ↔ Violated check_355d2b53d59e_20 e :=
  conflict_iff _ _
example : tests check_355d2b53d59e_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二十五条（节选）　农村、牧区利用河流、水库、涝池等作为消防水源的，应当设置便于消防车和水泵取水的设施。
分句条件义务
-/
def check_355d2b53d59e_25 : Branch := ⟨.d, "农村、牧区利用河流、水库、涝池等作为消防水源的", "", "设置便于消防车和水泵取水的设施", ""⟩
theorem rule_355d2b53d59e_25 (e) :
    evaluate check_355d2b53d59e_25 e = .opposed ↔ Violated check_355d2b53d59e_25 e :=
  conflict_iff _ _
example : tests check_355d2b53d59e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十五条（节选）　湟水流域沿河餐饮服务经营者应当安装油水分离器或者隔油池等污染防治设施，不得随意倾倒污水或者将污水直接排入水体。
义务与禁止
-/
def check_886bc59cec07_45 : Branch := ⟨.db, "", "湟水流域沿河餐饮服务经营者", "安装油水分离器或者隔油池等污染防治设施", "随意倾倒污水或者将污水直接排入水体"⟩
theorem rule_886bc59cec07_45 (e) :
    evaluate check_886bc59cec07_45 e = .opposed ↔ Violated check_886bc59cec07_45 e :=
  conflict_iff _ _
example : tests check_886bc59cec07_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第十八条（节选）　涉及一般湿地的，应当按照管理权限，征求县级以上人民政府授权部门的意见；
分句条件义务
-/
def check_5b2da4494e73_18 : Branch := ⟨.d, "涉及一般湿地的", "", "按照管理权限，征求县级以上人民政府授权部门的意见", ""⟩
theorem rule_5b2da4494e73_18 (e) :
    evaluate check_5b2da4494e73_18 e = .opposed ↔ Violated check_5b2da4494e73_18 e :=
  conflict_iff _ _
example : tests check_5b2da4494e73_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第二十一条（节选）　没有条件恢复、重建的，应当缴纳湿地恢复费。
分句条件义务
-/
def check_5b2da4494e73_21 : Branch := ⟨.d, "没有条件恢复、重建的", "", "缴纳湿地恢复费", ""⟩
theorem rule_5b2da4494e73_21 (e) :
    evaluate check_5b2da4494e73_21 e = .opposed ↔ Violated check_5b2da4494e73_21 e :=
  conflict_iff _ _
example : tests check_5b2da4494e73_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第三十八条（节选）　有关部门履行监督检查职责时，相关单位和个人应当予以配合，不得拒绝、阻碍。
条件下的义务与禁止
-/
def check_5b2da4494e73_38 : Branch := ⟨.db, "有关部门履行监督检查职责时", "相关单位和个人", "予以配合", "拒绝、阻碍"⟩
theorem rule_5b2da4494e73_38 (e) :
    evaluate check_5b2da4494e73_38 e = .opposed ↔ Violated check_5b2da4494e73_38 e :=
  conflict_iff _ _
example : tests check_5b2da4494e73_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第八条（节选）　物业设施设备共用的，应当划分为一个物业管理区域；
分句条件义务
-/
def check_e5747f0801cf_8 : Branch := ⟨.d, "物业设施设备共用的", "", "划分为一个物业管理区域", ""⟩
theorem rule_e5747f0801cf_8 (e) :
    evaluate check_e5747f0801cf_8 e = .opposed ↔ Violated check_e5747f0801cf_8 e :=
  conflict_iff _ _
example : tests check_e5747f0801cf_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五十八条（节选）　专业经营单位不得对符合条件的用户无正当理由拒绝服务或者停止服务，不得强制物业服务企业代收有关费用或者提供无偿服务。
两项禁止
-/
def check_e5747f0801cf_58 : Branch := ⟨.bb, "", "专业经营单位", "对符合条件的用户无正当理由拒绝服务或者停止服务", "强制物业服务企业代收有关费用或者提供无偿服务"⟩
theorem rule_e5747f0801cf_58 (e) :
    evaluate check_e5747f0801cf_58 e = .opposed ↔ Violated check_e5747f0801cf_58 e :=
  conflict_iff _ _
example : tests check_e5747f0801cf_58 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十七条（节选）　因维修物业或者公共利益确需临时占用、挖掘道路、场地的，应当征得业主委员会和物业服务企业的同意，并在约定期限内恢复原状。
条件下的两项义务
-/
def check_e5747f0801cf_67 : Branch := ⟨.dd, "因维修物业或者公共利益确需临时占用、挖掘道路、场地的", "", "征得业主委员会和物业服务企业的同意", "在约定期限内恢复原状"⟩
theorem rule_e5747f0801cf_67 (e) :
    evaluate check_e5747f0801cf_67 e = .opposed ↔ Violated check_e5747f0801cf_67 e :=
  conflict_iff _ _
example : tests check_e5747f0801cf_67 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第六十三条（节选）　有关部门接到举报后，应当及时处理，并将处理结果告知举报人。
条件下的两项义务
-/
def check_d11045ed66cf_63 : Branch := ⟨.dd, "有关部门接到举报后", "", "及时处理", "将处理结果告知举报人"⟩
theorem rule_d11045ed66cf_63 (e) :
    evaluate check_d11045ed66cf_63 e = .opposed ↔ Violated check_d11045ed66cf_63 e :=
  conflict_iff _ _
example : tests check_d11045ed66cf_63 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第八条（节选）　任何单位和个人不得阻碍依法进行的电信设施建设，不得破坏电信设施、危害电信设施安全。
两项禁止
-/
def check_78c568db1442_8 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍依法进行的电信设施建设", "破坏电信设施、危害电信设施安全"⟩
theorem rule_78c568db1442_8 (e) :
    evaluate check_78c568db1442_8 e = .opposed ↔ Violated check_78c568db1442_8 e :=
  conflict_iff _ _
example : tests check_78c568db1442_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十五条（节选）　不具备共享条件的，应当通过技术改造、扩建等方式实现共享。
分句条件义务
-/
def check_78c568db1442_15 : Branch := ⟨.d, "不具备共享条件的", "", "通过技术改造、扩建等方式实现共享", ""⟩
theorem rule_78c568db1442_15 (e) :
    evaluate check_78c568db1442_15 e = .opposed ↔ Violated check_78c568db1442_15 e :=
  conflict_iff _ _
example : tests check_78c568db1442_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十条（节选）　民用建筑物产权人或者使用人应当为电信业务经营者提供平等的接入和使用条件，不得阻止或者妨碍电信业务经营者依法提供的电信服务。
义务与禁止
-/
def check_78c568db1442_20 : Branch := ⟨.db, "", "民用建筑物产权人或者使用人", "为电信业务经营者提供平等的接入和使用条件", "阻止或者妨碍电信业务经营者依法提供的电信服务"⟩
theorem rule_78c568db1442_20 (e) :
    evaluate check_78c568db1442_20 e = .opposed ↔ Violated check_78c568db1442_20 e :=
  conflict_iff _ _
example : tests check_78c568db1442_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十三条（节选）　电信设施建设确需穿越公路、铁路、城市轨道、桥梁、隧道、河道、耕地、林地、草原时，应当事先征得相关管理部门和权利人的同意，并依法办理相关手续。
条件下的两项义务
-/
def check_78c568db1442_23 : Branch := ⟨.dd, "电信设施建设确需穿越公路、铁路、城市轨道、桥梁、隧道、河道、耕地、林地、草原时", "", "事先征得相关管理部门和权利人的同意", "依法办理相关手续"⟩
theorem rule_78c568db1442_23 (e) :
    evaluate check_78c568db1442_23 e = .opposed ↔ Violated check_78c568db1442_23 e :=
  conflict_iff _ _
example : tests check_78c568db1442_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十四条（节选）　施工结束后，应当将施工过程中损坏的建筑物、林地、绿地、道路等予以恢复；
分句条件义务
-/
def check_78c568db1442_24 : Branch := ⟨.d, "施工结束后", "", "将施工过程中损坏的建筑物、林地、绿地、道路等予以恢复", ""⟩
theorem rule_78c568db1442_24 (e) :
    evaluate check_78c568db1442_24 e = .opposed ↔ Violated check_78c568db1442_24 e :=
  conflict_iff _ _
example : tests check_78c568db1442_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三十一条（节选）　电信设施产权人需要进入电信设施所在场所进行维护和管理等活动时，场所产权人或者使用人应当予以配合，不得收取费用。
条件下的义务与禁止
-/
def check_78c568db1442_31 : Branch := ⟨.db, "电信设施产权人需要进入电信设施所在场所进行维护和管理等活动时", "场所产权人或者使用人", "予以配合", "收取费用"⟩
theorem rule_78c568db1442_31 (e) :
    evaluate check_78c568db1442_31 e = .opposed ↔ Violated check_78c568db1442_31 e :=
  conflict_iff _ _
example : tests check_78c568db1442_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第十五条（节选）　电梯经营单位销售电梯时，应当查验电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明等技术资料和文件，并做好检查验收和销售记录。
条件下的两项义务
-/
def check_f59bb485620d_15 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "查验电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明等技术资料和文件", "做好检查验收和销售记录"⟩
theorem rule_f59bb485620d_15 (e) :
    evaluate check_f59bb485620d_15 e = .opposed ↔ Violated check_f59bb485620d_15 e :=
  conflict_iff _ _
example : tests check_f59bb485620d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第二十七条（节选）　采矿权申请人在提出采矿权申请前，应当根据经省矿产储量审批管理机构评审、认定并合法取得的地质勘查储量报告，向地质矿产主管部门申请划定矿区范围。
分句条件义务
-/
def check_06a1ef19c08b_27 : Branch := ⟨.d, "采矿权申请人在提出采矿权申请前", "", "根据经省矿产储量审批管理机构评审、认定并合法取得的地质勘查储量报告，向地质矿产主管部门申请划定矿区范围", ""⟩
theorem rule_06a1ef19c08b_27 (e) :
    evaluate check_06a1ef19c08b_27 e = .opposed ↔ Violated check_06a1ef19c08b_27 e :=
  conflict_iff _ _
example : tests check_06a1ef19c08b_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十九条（节选）　发现驾驶人员有吸毒行为的，应当停止其驾驶行为，并向公安机关和有关主管部门报告。
条件下的两项义务
-/
def check_dc3f6704bba5_29 : Branch := ⟨.dd, "发现驾驶人员有吸毒行为的", "", "停止其驾驶行为", "向公安机关和有关主管部门报告"⟩
theorem rule_dc3f6704bba5_29 (e) :
    evaluate check_dc3f6704bba5_29 e = .opposed ↔ Violated check_dc3f6704bba5_29 e :=
  conflict_iff _ _
example : tests check_dc3f6704bba5_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十一条（节选）　对成绩突出的，应当破格评聘相应的专业技术职务（职称）。
分句条件义务
-/
def check_522700cae99f_41 : Branch := ⟨.d, "对成绩突出的", "", "破格评聘相应的专业技术职务（职称）", ""⟩
theorem rule_522700cae99f_41 (e) :
    evaluate check_522700cae99f_41 e = .opposed ↔ Violated check_522700cae99f_41 e :=
  conflict_iff _ _
example : tests check_522700cae99f_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第八条（节选）　各级人民政府应当保障统计机构、统计人员依法独立行使统计调查、统计报告、统计监督职权，不得将统计机构作为完成地方经济社会发展目标的责任单位。
义务与禁止
-/
def check_2cfdc4feda78_8 : Branch := ⟨.db, "", "各级人民政府", "保障统计机构、统计人员依法独立行使统计调查、统计报告、统计监督职权", "将统计机构作为完成地方经济社会发展目标的责任单位"⟩
theorem rule_2cfdc4feda78_8 (e) :
    evaluate check_2cfdc4feda78_8 e = .opposed ↔ Violated check_2cfdc4feda78_8 e :=
  conflict_iff _ _
example : tests check_2cfdc4feda78_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十条（节选）　任何执法机关不得下达罚没收入指标，也不得以收取保证金、抵押金等形式变相实施罚没处罚。
两项禁止
-/
def check_0ae117306670_10 : Branch := ⟨.bb, "", "任何执法机关", "下达罚没收入指标", "以收取保证金、抵押金等形式变相实施罚没处罚"⟩
theorem rule_0ae117306670_10 (e) :
    evaluate check_0ae117306670_10 e = .opposed ↔ Violated check_0ae117306670_10 e :=
  conflict_iff _ _
example : tests check_0ae117306670_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十条（节选）　未经乘客同意，不得搭乘其他乘客；
分句条件禁止
-/
def check_2b44766a6920_20 : Branch := ⟨.b, "未经乘客同意", "", "搭乘其他乘客", ""⟩
theorem rule_2b44766a6920_20 (e) :
    evaluate check_2b44766a6920_20 e = .opposed ↔ Violated check_2b44766a6920_20 e :=
  conflict_iff _ _
example : tests check_2b44766a6920_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第三十一条（节选）　经营快递业务的企业收取快件时，应当在快递运单详细填写快件的重量、资费等信息，并在显著位置注明时限、保价及赔偿条款等保障用户权益的内容。
条件下的两项义务
-/
def check_66dc5d6ff3a0_31 : Branch := ⟨.dd, "经营快递业务的企业收取快件时", "", "在快递运单详细填写快件的重量、资费等信息", "在显著位置注明时限、保价及赔偿条款等保障用户权益的内容"⟩
theorem rule_66dc5d6ff3a0_31 (e) :
    evaluate check_66dc5d6ff3a0_31 e = .opposed ↔ Violated check_66dc5d6ff3a0_31 e :=
  conflict_iff _ _
example : tests check_66dc5d6ff3a0_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第三十七条（节选）　经营快递业务的企业接受网络购物、电视购物和邮购等经营者委托提供快递服务的，应当与委托方签订安全保障协议，并向邮政管理部门备案。
条件下的两项义务
-/
def check_66dc5d6ff3a0_37 : Branch := ⟨.dd, "经营快递业务的企业接受网络购物、电视购物和邮购等经营者委托提供快递服务的", "", "与委托方签订安全保障协议", "向邮政管理部门备案"⟩
theorem rule_66dc5d6ff3a0_37 (e) :
    evaluate check_66dc5d6ff3a0_37 e = .opposed ↔ Violated check_66dc5d6ff3a0_37 e :=
  conflict_iff _ _
example : tests check_66dc5d6ff3a0_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第三十八条（节选）　发生交通事故的，公安机关交通管理部门应当协助保护车载邮件和快件，并通知企业及时转送邮件和快件。
条件下的两项义务
-/
def check_66dc5d6ff3a0_38 : Branch := ⟨.dd, "发生交通事故的", "公安机关交通管理部门", "协助保护车载邮件和快件", "通知企业及时转送邮件和快件"⟩
theorem rule_66dc5d6ff3a0_38 (e) :
    evaluate check_66dc5d6ff3a0_38 e = .opposed ↔ Violated check_66dc5d6ff3a0_38 e :=
  conflict_iff _ _
example : tests check_66dc5d6ff3a0_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第四十七条（节选）　任何单位和个人不得擅自生产邮政用品用具，不得冒用、盗用生产监制证书；
两项禁止
-/
def check_66dc5d6ff3a0_47 : Branch := ⟨.bb, "", "任何单位和个人", "擅自生产邮政用品用具", "冒用、盗用生产监制证书"⟩
theorem rule_66dc5d6ff3a0_47 (e) :
    evaluate check_66dc5d6ff3a0_47 e = .opposed ↔ Violated check_66dc5d6ff3a0_47 e :=
  conflict_iff _ _
example : tests check_66dc5d6ff3a0_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十九条（节选）　有关部门接到投诉举报后，应当及时核实、处理，并对投诉举报人的相关信息予以保密。
条件下的两项义务
-/
def check_3080f840915f_19 : Branch := ⟨.dd, "有关部门接到投诉举报后", "", "及时核实、处理", "对投诉举报人的相关信息予以保密"⟩
theorem rule_3080f840915f_19 (e) :
    evaluate check_3080f840915f_19 e = .opposed ↔ Violated check_3080f840915f_19 e :=
  conflict_iff _ _
example : tests check_3080f840915f_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十八条（节选）　不能增建抗干扰设施的，应当新建地震监测设施。
分句条件义务
-/
def check_53400582515a_18 : Branch := ⟨.d, "不能增建抗干扰设施的", "", "新建地震监测设施", ""⟩
theorem rule_53400582515a_18 (e) :
    evaluate check_53400582515a_18 e = .opposed ↔ Violated check_53400582515a_18 e :=
  conflict_iff _ _
example : tests check_53400582515a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十三条（节选）　执收单位或者受委托单位应当按照规定征收非税收入，不得多征、少征、不征或者擅自缓征、减征、免征。
义务与禁止
-/
def check_a90a90ede142_13 : Branch := ⟨.db, "", "执收单位或者受委托单位", "按照规定征收非税收入", "多征、少征、不征或者擅自缓征、减征、免征"⟩
theorem rule_a90a90ede142_13 (e) :
    evaluate check_a90a90ede142_13 e = .opposed ↔ Violated check_a90a90ede142_13 e :=
  conflict_iff _ _
example : tests check_a90a90ede142_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十四条（节选）　执收单位或者受委托单位不得隐匿、转移、截留、坐支、挪用、私分或者变相私分所收款项，不得将所收款项存入非税收入过渡性账户和非税收入账户以外的账户。
两项禁止
-/
def check_a90a90ede142_14 : Branch := ⟨.bb, "", "执收单位或者受委托单位", "隐匿、转移、截留、坐支、挪用、私分或者变相私分所收款项", "将所收款项存入非税收入过渡性账户和非税收入账户以外的账户"⟩
theorem rule_a90a90ede142_14 (e) :
    evaluate check_a90a90ede142_14 e = .opposed ↔ Violated check_a90a90ede142_14 e :=
  conflict_iff _ _
example : tests check_a90a90ede142_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十条（节选）　决算草案未获得通过的，本级人民政府应当依法重新编制决算草案，提请下一次本级人民代表大会常务委员会会议审查和批准。
分句条件义务
-/
def check_0da8de37db15_40 : Branch := ⟨.d, "决算草案未获得通过的", "本级人民政府", "依法重新编制决算草案，提请下一次本级人民代表大会常务委员会会议审查和批准", ""⟩
theorem rule_0da8de37db15_40 (e) :
    evaluate check_0da8de37db15_40 e = .opposed ↔ Violated check_0da8de37db15_40 e :=
  conflict_iff _ _
example : tests check_0da8de37db15_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十七条（节选）　县级以上人民政府审计机关在制定年度审计项目计划时，应当征求本级人民代表大会财政经济委员会的意见，并将计划正式文本抄送本级人民代表大会财政经济委员会。
条件下的两项义务
-/
def check_0da8de37db15_47 : Branch := ⟨.dd, "县级以上人民政府审计机关在制定年度审计项目计划时", "", "征求本级人民代表大会财政经济委员会的意见", "将计划正式文本抄送本级人民代表大会财政经济委员会"⟩
theorem rule_0da8de37db15_47 (e) :
    evaluate check_0da8de37db15_47 e = .opposed ↔ Violated check_0da8de37db15_47 e :=
  conflict_iff _ _
example : tests check_0da8de37db15_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第八条（节选）　各部门、各单位在公开预算决算信息时，应当按照规定同步公开预算绩效管理相关信息，接受社会监督。
分句条件义务
-/
def check_90d2ae39de53_8 : Branch := ⟨.d, "各部门、各单位在公开预算决算信息时", "", "按照规定同步公开预算绩效管理相关信息，接受社会监督", ""⟩
theorem rule_90d2ae39de53_8 (e) :
    evaluate check_90d2ae39de53_8 e = .opposed ↔ Violated check_90d2ae39de53_8 e :=
  conflict_iff _ _
example : tests check_90d2ae39de53_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第十四条（节选）　有效期届满需继续生产经营的，食品小作坊生产经营者应当在有效期届满三十日前，持延续申请书、食品小作坊许可证到原许可部门提出申请。
分句条件义务
-/
def check_356f829d330f_14 : Branch := ⟨.d, "有效期届满需继续生产经营的", "食品小作坊生产经营者", "在有效期届满三十日前，持延续申请书、食品小作坊许可证到原许可部门提出申请", ""⟩
theorem rule_356f829d330f_14 (e) :
    evaluate check_356f829d330f_14 e = .opposed ↔ Violated check_356f829d330f_14 e :=
  conflict_iff _ _
example : tests check_356f829d330f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第四十条（节选）　任何组织或者个人不得隐瞒、谎报、缓报食品安全事故，不得隐匿、伪造、毁灭有关证据。
两项禁止
-/
def check_356f829d330f_40 : Branch := ⟨.bb, "", "任何组织或者个人", "隐瞒、谎报、缓报食品安全事故", "隐匿、伪造、毁灭有关证据"⟩
theorem rule_356f829d330f_40 (e) :
    evaluate check_356f829d330f_40 e = .opposed ↔ Violated check_356f829d330f_40 e :=
  conflict_iff _ _
example : tests check_356f829d330f_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三十六条（节选）　对不属于本部门职责范围的，应当及时移交有关部门依法查处。
分句条件义务
-/
def check_138ffd036f79_36 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交有关部门依法查处", ""⟩
theorem rule_138ffd036f79_36 (e) :
    evaluate check_138ffd036f79_36 e = .opposed ↔ Violated check_138ffd036f79_36 e :=
  conflict_iff _ _
example : tests check_138ffd036f79_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十九条（节选）　高速公路收费年限、收费标准等发生变化的，应当经省人民政府批准，并及时向社会公告。
条件下的两项义务
-/
def check_32250ed8d37c_29 : Branch := ⟨.dd, "高速公路收费年限、收费标准等发生变化的", "", "经省人民政府批准", "及时向社会公告"⟩
theorem rule_32250ed8d37c_29 (e) :
    evaluate check_32250ed8d37c_29 e = .opposed ↔ Violated check_32250ed8d37c_29 e :=
  conflict_iff _ _
example : tests check_32250ed8d37c_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十四条（节选）　高速公路经营者对事故车辆实施清障救援时，应当将车辆拖至与当事人商定的地点；
分句条件义务
-/
def check_32250ed8d37c_44 : Branch := ⟨.d, "高速公路经营者对事故车辆实施清障救援时", "", "将车辆拖至与当事人商定的地点", ""⟩
theorem rule_32250ed8d37c_44 (e) :
    evaluate check_32250ed8d37c_44 e = .opposed ↔ Violated check_32250ed8d37c_44 e :=
  conflict_iff _ _
example : tests check_32250ed8d37c_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
