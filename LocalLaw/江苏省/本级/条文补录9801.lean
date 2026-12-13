import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第五条（节选）　专门委员会与常务委员会的办事机构、工作机构之间在工作运行中的有关问题，由省人民代表大会常务委员会秘书长协调。
办理事项与权限核对
-/
def check_e2fabd448f96_5 : Rule :=
  ⟨"专门委员会与常务委员会的办事机构、工作机构之间在工作运行中的有关问题，", "省人民代表大会常务委员会秘书长", none, "协调", false⟩
theorem rule_e2fabd448f96_5 (e : Evidence) :
    review check_e2fabd448f96_5 e = seen check_e2fabd448f96_5 ↔
    e.scope check_e2fabd448f96_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e2fabd448f96_5.principal = .yes ∧ e.competent check_e2fabd448f96_5.principal check_e2fabd448f96_5.act = .yes ∧
    partnerStatus check_e2fabd448f96_5 e = .yes ∧ e.recorded check_e2fabd448f96_5.act = .yes :=
  seen_iff check_e2fabd448f96_5 e
example : tests check_e2fabd448f96_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十三条（节选）　主席团通过的代表议案处理意见的报告，由大会秘书处印发会议。
办理事项与权限核对
-/
def check_c1245f747905_13 : Rule :=
  ⟨"主席团通过的代表议案处理意见的报告，", "大会秘书处", none, "印发会议", false⟩
theorem rule_c1245f747905_13 (e : Evidence) :
    review check_c1245f747905_13 e = seen check_c1245f747905_13 ↔
    e.scope check_c1245f747905_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c1245f747905_13.principal = .yes ∧ e.competent check_c1245f747905_13.principal check_c1245f747905_13.act = .yes ∧
    partnerStatus check_c1245f747905_13 e = .yes ∧ e.recorded check_c1245f747905_13.act = .yes :=
  seen_iff check_c1245f747905_13 e
example : tests check_c1245f747905_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十五条（节选）　交省人民代表大会常务委员会审议的代表议案，由常务委员会主任会议交省人民代表大会有关专门委员会、常务委员会有关工作机构审议、研究。
办理事项与权限核对
-/
def check_c1245f747905_15 : Rule :=
  ⟨"交省人民代表大会常务委员会审议的代表议案，", "常务委员会主任会议交省人民代表大会有关专门委员会、常务委员会有关工作机构", none, "审议、研究", false⟩
theorem rule_c1245f747905_15 (e : Evidence) :
    review check_c1245f747905_15 e = seen check_c1245f747905_15 ↔
    e.scope check_c1245f747905_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c1245f747905_15.principal = .yes ∧ e.competent check_c1245f747905_15.principal check_c1245f747905_15.act = .yes ∧
    partnerStatus check_c1245f747905_15 e = .yes ∧ e.recorded check_c1245f747905_15.act = .yes :=
  seen_iff check_c1245f747905_15 e
example : tests check_c1245f747905_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第二十五条（节选）　省工艺美术大师、省工艺美术名人存在严重违纪违法行为、影响恶劣，或者隐瞒情况、弄虚作假骗取称号等情形的，由省工业和信息化部门按照规定收回证书。
办理事项与权限核对
-/
def check_3a6dba065945_25 : Rule :=
  ⟨"省工艺美术大师、省工艺美术名人存在严重违纪违法行为、影响恶劣，或者隐瞒情况、弄虚作假骗取称号等情形的，", "省工业和信息化部门", none, "按照规定收回证书", false⟩
theorem rule_3a6dba065945_25 (e : Evidence) :
    review check_3a6dba065945_25 e = seen check_3a6dba065945_25 ↔
    e.scope check_3a6dba065945_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3a6dba065945_25.principal = .yes ∧ e.competent check_3a6dba065945_25.principal check_3a6dba065945_25.act = .yes ∧
    partnerStatus check_3a6dba065945_25 e = .yes ∧ e.recorded check_3a6dba065945_25.act = .yes :=
  seen_iff check_3a6dba065945_25 e
example : tests check_3a6dba065945_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第三条（节选）　从事法医类、物证类、声像资料以及由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他司法鉴定业务的鉴定人和鉴定机构实行登记管理制度。
办理事项与权限核对
-/
def check_8fa0cd95c18d_3 : Rule :=
  ⟨"从事法医类、物证类、声像资料以及", "国务院司法行政部门商最高人民法院、最高人民检察院", none, "确定的其他司法鉴定业务的鉴定人和鉴定机构实行登记管理制度", false⟩
theorem rule_8fa0cd95c18d_3 (e : Evidence) :
    review check_8fa0cd95c18d_3 e = seen check_8fa0cd95c18d_3 ↔
    e.scope check_8fa0cd95c18d_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8fa0cd95c18d_3.principal = .yes ∧ e.competent check_8fa0cd95c18d_3.principal check_8fa0cd95c18d_3.act = .yes ∧
    partnerStatus check_8fa0cd95c18d_3 e = .yes ∧ e.recorded check_8fa0cd95c18d_3.act = .yes :=
  seen_iff check_8fa0cd95c18d_3 e
example : tests check_8fa0cd95c18d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第八条（节选）　在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位和个人，由地方人民政府给予奖励。
办理事项与权限核对
-/
def check_9ab3ca9b6267_8 : Rule :=
  ⟨"在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位和个人，", "地方人民政府", none, "给予奖励", false⟩
theorem rule_9ab3ca9b6267_8 (e : Evidence) :
    review check_9ab3ca9b6267_8 e = seen check_9ab3ca9b6267_8 ↔
    e.scope check_9ab3ca9b6267_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9ab3ca9b6267_8.principal = .yes ∧ e.competent check_9ab3ca9b6267_8.principal check_9ab3ca9b6267_8.act = .yes ∧
    partnerStatus check_9ab3ca9b6267_8 e = .yes ∧ e.recorded check_9ab3ca9b6267_8.act = .yes :=
  seen_iff check_9ab3ca9b6267_8 e
example : tests check_9ab3ca9b6267_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第二十一条（节选）　地名标志设置和管理所需经费，由地名标志设置单位、管理单位承担。
办理事项与权限核对
-/
def check_fb58d434371f_21 : Rule :=
  ⟨"地名标志设置和管理所需经费，", "地名标志设置单位、管理单位", none, "承担", false⟩
theorem rule_fb58d434371f_21 (e : Evidence) :
    review check_fb58d434371f_21 e = seen check_fb58d434371f_21 ↔
    e.scope check_fb58d434371f_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fb58d434371f_21.principal = .yes ∧ e.competent check_fb58d434371f_21.principal check_fb58d434371f_21.act = .yes ∧
    partnerStatus check_fb58d434371f_21 e = .yes ∧ e.recorded check_fb58d434371f_21.act = .yes :=
  seen_iff check_fb58d434371f_21 e
example : tests check_fb58d434371f_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第二十六条（节选）　房地产抵押需要价格评估的，由房地产价格评估机构进行价格评估。
办理事项与权限核对
-/
def check_6f9de4c4238f_26 : Rule :=
  ⟨"房地产抵押需要价格评估的，", "房地产价格评估机构", none, "进行价格评估", false⟩
theorem rule_6f9de4c4238f_26 (e : Evidence) :
    review check_6f9de4c4238f_26 e = seen check_6f9de4c4238f_26 ↔
    e.scope check_6f9de4c4238f_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6f9de4c4238f_26.principal = .yes ∧ e.competent check_6f9de4c4238f_26.principal check_6f9de4c4238f_26.act = .yes ∧
    partnerStatus check_6f9de4c4238f_26 e = .yes ∧ e.recorded check_6f9de4c4238f_26.act = .yes :=
  seen_iff check_6f9de4c4238f_26 e
example : tests check_6f9de4c4238f_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十二条（节选）　具体办法由省发展改革、生态环境、工业和信息化、财政等部门按照国家要求制定。
办理事项与权限核对
-/
def check_30fd59594ff7_32 : Rule :=
  ⟨"具体办法", "省发展改革、生态环境、工业和信息化、财政等部门", none, "按照国家要求制定", false⟩
theorem rule_30fd59594ff7_32 (e : Evidence) :
    review check_30fd59594ff7_32 e = seen check_30fd59594ff7_32 ↔
    e.scope check_30fd59594ff7_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_30fd59594ff7_32.principal = .yes ∧ e.competent check_30fd59594ff7_32.principal check_30fd59594ff7_32.act = .yes ∧
    partnerStatus check_30fd59594ff7_32 e = .yes ∧ e.recorded check_30fd59594ff7_32.act = .yes :=
  seen_iff check_30fd59594ff7_32 e
example : tests check_30fd59594ff7_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十五条（节选）　见义勇为称号评定的具体办法，由省人民政府制定。
办理事项与权限核对
-/
def check_2e4bcff4c1f2_15 : Rule :=
  ⟨"见义勇为称号评定的具体办法，", "省人民政府", none, "制定", false⟩
theorem rule_2e4bcff4c1f2_15 (e : Evidence) :
    review check_2e4bcff4c1f2_15 e = seen check_2e4bcff4c1f2_15 ↔
    e.scope check_2e4bcff4c1f2_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2e4bcff4c1f2_15.principal = .yes ∧ e.competent check_2e4bcff4c1f2_15.principal check_2e4bcff4c1f2_15.act = .yes ∧
    partnerStatus check_2e4bcff4c1f2_15 e = .yes ∧ e.recorded check_2e4bcff4c1f2_15.act = .yes :=
  seen_iff check_2e4bcff4c1f2_15 e
example : tests check_2e4bcff4c1f2_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十一条（节选）　具体办法由省人力资源社会保障部门会同省农业技术推广部门制定。
会同办理事项与权限核对
-/
def check_ca67efd60384_31 : Rule :=
  ⟨"具体办法", "省人力资源社会保障部门", some "省农业技术推广部门", "制定", false⟩
theorem rule_ca67efd60384_31 (e : Evidence) :
    review check_ca67efd60384_31 e = seen check_ca67efd60384_31 ↔
    e.scope check_ca67efd60384_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ca67efd60384_31.principal = .yes ∧ e.competent check_ca67efd60384_31.principal check_ca67efd60384_31.act = .yes ∧
    partnerStatus check_ca67efd60384_31 e = .yes ∧ e.recorded check_ca67efd60384_31.act = .yes :=
  seen_iff check_ca67efd60384_31 e
example : tests check_ca67efd60384_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第三十二条（节选）　《工会劳动法律监督证》《工会劳动法律监督意见书》和《工会劳动法律监督建议书》的格式文本由省总工会统一制订。
办理事项与权限核对
-/
def check_9ceba6c05c3d_32 : Rule :=
  ⟨"《工会劳动法律监督证》《工会劳动法律监督意见书》和《工会劳动法律监督建议书》的格式文本", "省总工会", none, "统一制订", false⟩
theorem rule_9ceba6c05c3d_32 (e : Evidence) :
    review check_9ceba6c05c3d_32 e = seen check_9ceba6c05c3d_32 ↔
    e.scope check_9ceba6c05c3d_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9ceba6c05c3d_32.principal = .yes ∧ e.competent check_9ceba6c05c3d_32.principal check_9ceba6c05c3d_32.act = .yes ∧
    partnerStatus check_9ceba6c05c3d_32 e = .yes ∧ e.recorded check_9ceba6c05c3d_32.act = .yes :=
  seen_iff check_9ceba6c05c3d_32 e
example : tests check_9ceba6c05c3d_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三十六条（节选）　审计期限的规定由省人民政府制定。
办理事项与权限核对
-/
def check_1c8035c2d78a_36 : Rule :=
  ⟨"审计期限的规定", "省人民政府", none, "制定", false⟩
theorem rule_1c8035c2d78a_36 (e : Evidence) :
    review check_1c8035c2d78a_36 e = seen check_1c8035c2d78a_36 ↔
    e.scope check_1c8035c2d78a_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1c8035c2d78a_36.principal = .yes ∧ e.competent check_1c8035c2d78a_36.principal check_1c8035c2d78a_36.act = .yes ∧
    partnerStatus check_1c8035c2d78a_36 e = .yes ∧ e.recorded check_1c8035c2d78a_36.act = .yes :=
  seen_iff check_1c8035c2d78a_36 e
example : tests check_1c8035c2d78a_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第十一条（节选）　机动车维修记录格式由省交通运输主管部门统一规定。
办理事项与权限核对
-/
def check_dfc0bd9a91ff_11 : Rule :=
  ⟨"机动车维修记录格式", "省交通运输主管部门", none, "统一规定", false⟩
theorem rule_dfc0bd9a91ff_11 (e : Evidence) :
    review check_dfc0bd9a91ff_11 e = seen check_dfc0bd9a91ff_11 ↔
    e.scope check_dfc0bd9a91ff_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dfc0bd9a91ff_11.principal = .yes ∧ e.competent check_dfc0bd9a91ff_11.principal check_dfc0bd9a91ff_11.act = .yes ∧
    partnerStatus check_dfc0bd9a91ff_11 e = .yes ∧ e.recorded check_dfc0bd9a91ff_11.act = .yes :=
  seen_iff check_dfc0bd9a91ff_11 e
example : tests check_dfc0bd9a91ff_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第六十六条（节选）　工矿企业自建自用的燃气设施的安全监督管理，由县级以上地方人民政府确定的部门负责实施。
办理事项与权限核对
-/
def check_bd58f25bb91e_66 : Rule :=
  ⟨"工矿企业自建自用的燃气设施的安全监督管理，", "县级以上地方人民政府", none, "确定的部门负责实施", false⟩
theorem rule_bd58f25bb91e_66 (e : Evidence) :
    review check_bd58f25bb91e_66 e = seen check_bd58f25bb91e_66 ↔
    e.scope check_bd58f25bb91e_66.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bd58f25bb91e_66.principal = .yes ∧ e.competent check_bd58f25bb91e_66.principal check_bd58f25bb91e_66.act = .yes ∧
    partnerStatus check_bd58f25bb91e_66 e = .yes ∧ e.recorded check_bd58f25bb91e_66.act = .yes :=
  seen_iff check_bd58f25bb91e_66 e
example : tests check_bd58f25bb91e_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十九条（节选）　备案的引种品种在使用过程中出现不可克服的严重缺陷等情形不宜继续推广、销售的，或者发现以欺骗、伪造试验数据等不正当方式备案的，由省人民政府农业、林业主管部门撤销引种备案，并发布公告。
办理事项与权限核对
-/
def check_29db3561825c_19 : Rule :=
  ⟨"备案的引种品种在使用过程中出现不可克服的严重缺陷等情形不宜继续推广、销售的，或者发现以欺骗、伪造试验数据等不正当方式备案的，", "省人民政府农业、林业主管部门", none, "撤销引种备案，并发布公告", false⟩
theorem rule_29db3561825c_19 (e : Evidence) :
    review check_29db3561825c_19 e = seen check_29db3561825c_19 ↔
    e.scope check_29db3561825c_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_29db3561825c_19.principal = .yes ∧ e.competent check_29db3561825c_19.principal check_29db3561825c_19.act = .yes ∧
    partnerStatus check_29db3561825c_19 e = .yes ∧ e.recorded check_29db3561825c_19.act = .yes :=
  seen_iff check_29db3561825c_19 e
example : tests check_29db3561825c_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十条（节选）　其他河道入海河口的整治规划由设区的市、县水行政主管部门制定。
办理事项与权限核对
-/
def check_3744af96fb70_10 : Rule :=
  ⟨"其他河道入海河口的整治规划", "设区的市、县水行政主管部门", none, "制定", false⟩
theorem rule_3744af96fb70_10 (e : Evidence) :
    review check_3744af96fb70_10 e = seen check_3744af96fb70_10 ↔
    e.scope check_3744af96fb70_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3744af96fb70_10.principal = .yes ∧ e.competent check_3744af96fb70_10.principal check_3744af96fb70_10.act = .yes ∧
    partnerStatus check_3744af96fb70_10 e = .yes ∧ e.recorded check_3744af96fb70_10.act = .yes :=
  seen_iff check_3744af96fb70_10 e
example : tests check_3744af96fb70_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十九条（节选）　高速公路与其他等级公路或者城市道路管理范围的分界，由省交通运输部门会同有关部门和单位划定，并在分界点设置分界标志。
会同办理事项与权限核对
-/
def check_c88e4faede7c_19 : Rule :=
  ⟨"高速公路与其他等级公路或者城市道路管理范围的分界，", "省交通运输部门", some "有关部门和单位", "划定，并在分界点设置分界标志", false⟩
theorem rule_c88e4faede7c_19 (e : Evidence) :
    review check_c88e4faede7c_19 e = seen check_c88e4faede7c_19 ↔
    e.scope check_c88e4faede7c_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c88e4faede7c_19.principal = .yes ∧ e.competent check_c88e4faede7c_19.principal check_c88e4faede7c_19.act = .yes ∧
    partnerStatus check_c88e4faede7c_19 e = .yes ∧ e.recorded check_c88e4faede7c_19.act = .yes :=
  seen_iff check_c88e4faede7c_19 e
example : tests check_c88e4faede7c_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十九条（节选）　省、设区的市地方性法规、地方政府规章部分条款适用需要在示范区作出调整的，由省、示范区所在地设区的市人民代表大会常务委员会、人民政府依照法定程序作出决定。
办理事项与权限核对
-/
def check_b469cd6bb122_59 : Rule :=
  ⟨"省、设区的市地方性法规、地方政府规章部分条款适用需要在示范区作出调整的，", "省、示范区所在地设区的市人民代表大会常务委员会、人民政府", none, "依照法定程序作出决定", false⟩
theorem rule_b469cd6bb122_59 (e : Evidence) :
    review check_b469cd6bb122_59 e = seen check_b469cd6bb122_59 ↔
    e.scope check_b469cd6bb122_59.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b469cd6bb122_59.principal = .yes ∧ e.competent check_b469cd6bb122_59.principal check_b469cd6bb122_59.act = .yes ∧
    partnerStatus check_b469cd6bb122_59 e = .yes ∧ e.recorded check_b469cd6bb122_59.act = .yes :=
  seen_iff check_b469cd6bb122_59 e
example : tests check_b469cd6bb122_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
