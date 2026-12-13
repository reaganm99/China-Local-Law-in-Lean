import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十八条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_b8a7c30951b7_58 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_b8a7c30951b7_58 (e : Evidence) :
    review check_b8a7c30951b7_58 e = seen check_b8a7c30951b7_58 ↔
    e.scope check_b8a7c30951b7_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b8a7c30951b7_58.principal = .yes ∧ e.competent check_b8a7c30951b7_58.principal check_b8a7c30951b7_58.act = .yes ∧
    partnerStatus check_b8a7c30951b7_58 e = .yes ∧ e.recorded check_b8a7c30951b7_58.act = .yes :=
  seen_iff check_b8a7c30951b7_58 e
example : tests check_b8a7c30951b7_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十二条（节选）　新开放口岸或者扩大开放口岸的查验基础设施建成后，由省人民政府口岸主管部门向国家口岸管理部门对新开放口岸或者扩大开放口岸申请国家验收。
办理事项与权限核对
-/
def check_0d599cdc0152_12 : Rule :=
  ⟨"新开放口岸或者扩大开放口岸的查验基础设施建成后，", "省人民政府口岸主管部门", none, "向国家口岸管理部门对新开放口岸或者扩大开放口岸申请国家验收", false⟩
theorem rule_0d599cdc0152_12 (e : Evidence) :
    review check_0d599cdc0152_12 e = seen check_0d599cdc0152_12 ↔
    e.scope check_0d599cdc0152_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0d599cdc0152_12.principal = .yes ∧ e.competent check_0d599cdc0152_12.principal check_0d599cdc0152_12.act = .yes ∧
    partnerStatus check_0d599cdc0152_12 e = .yes ∧ e.recorded check_0d599cdc0152_12.act = .yes :=
  seen_iff check_0d599cdc0152_12 e
example : tests check_0d599cdc0152_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第二十四条（节选）　在诉讼活动中当事人申请进行司法鉴定的，经办案机关同意，由双方当事人协商确定具备资格的司法鉴定机构进行鉴定。
办理事项与权限核对
-/
def check_1e78d0a27883_24 : Rule :=
  ⟨"在诉讼活动中当事人申请进行司法鉴定的，经办案机关同意，", "双方当事人", none, "协商确定具备资格的司法鉴定机构进行鉴定", false⟩
theorem rule_1e78d0a27883_24 (e : Evidence) :
    review check_1e78d0a27883_24 e = seen check_1e78d0a27883_24 ↔
    e.scope check_1e78d0a27883_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1e78d0a27883_24.principal = .yes ∧ e.competent check_1e78d0a27883_24.principal check_1e78d0a27883_24.act = .yes ∧
    partnerStatus check_1e78d0a27883_24 e = .yes ∧ e.recorded check_1e78d0a27883_24.act = .yes :=
  seen_iff check_1e78d0a27883_24 e
example : tests check_1e78d0a27883_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第九条（节选）　地方志的编纂程序由省人民政府负责地方志工作的机构制定。
办理事项与权限核对
-/
def check_d100e2576239_9 : Rule :=
  ⟨"地方志的编纂程序", "省人民政府", none, "负责地方志工作的机构制定", false⟩
theorem rule_d100e2576239_9 (e : Evidence) :
    review check_d100e2576239_9 e = seen check_d100e2576239_9 ↔
    e.scope check_d100e2576239_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d100e2576239_9.principal = .yes ∧ e.competent check_d100e2576239_9.principal check_d100e2576239_9.act = .yes ∧
    partnerStatus check_d100e2576239_9 e = .yes ∧ e.recorded check_d100e2576239_9.act = .yes :=
  seen_iff check_d100e2576239_9 e
example : tests check_d100e2576239_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十九条（节选）　在地热水资源勘查、开采、利用、保护和管理方面做出突出贡献的单位和个人，由县级以上人民政府给予表彰、奖励。
办理事项与权限核对
-/
def check_edc736bcaab6_19 : Rule :=
  ⟨"在地热水资源勘查、开采、利用、保护和管理方面做出突出贡献的单位和个人，", "县级以上人民政府", none, "给予表彰、奖励", false⟩
theorem rule_edc736bcaab6_19 (e : Evidence) :
    review check_edc736bcaab6_19 e = seen check_edc736bcaab6_19 ↔
    e.scope check_edc736bcaab6_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_edc736bcaab6_19.principal = .yes ∧ e.competent check_edc736bcaab6_19.principal check_edc736bcaab6_19.act = .yes ∧
    partnerStatus check_edc736bcaab6_19 e = .yes ∧ e.recorded check_edc736bcaab6_19.act = .yes :=
  seen_iff check_edc736bcaab6_19 e
example : tests check_edc736bcaab6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十九条（节选）　失业保险金发放标准，由省人民政府按照高于当地城市居民最低生活保障标准、低于当地最低工资标准以及失业人员的缴费时间、缴费数额确定。
办理事项与权限核对
-/
def check_5613db692789_19 : Rule :=
  ⟨"失业保险金发放标准，", "省人民政府", none, "按照高于当地城市居民最低生活保障标准、低于当地最低工资标准以及失业人员的缴费时间、缴费数额确定", false⟩
theorem rule_5613db692789_19 (e : Evidence) :
    review check_5613db692789_19 e = seen check_5613db692789_19 ↔
    e.scope check_5613db692789_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5613db692789_19.principal = .yes ∧ e.competent check_5613db692789_19.principal check_5613db692789_19.act = .yes ∧
    partnerStatus check_5613db692789_19 e = .yes ∧ e.recorded check_5613db692789_19.act = .yes :=
  seen_iff check_5613db692789_19 e
example : tests check_5613db692789_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十一条（节选）　所需费用，由有关部门和居民委员会协商解决。
办理事项与权限核对
-/
def check_ec663dc1983d_21 : Rule :=
  ⟨"所需费用，", "有关部门和居民委员会", none, "协商解决", false⟩
theorem rule_ec663dc1983d_21 (e : Evidence) :
    review check_ec663dc1983d_21 e = seen check_ec663dc1983d_21 ↔
    e.scope check_ec663dc1983d_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ec663dc1983d_21.principal = .yes ∧ e.competent check_ec663dc1983d_21.principal check_ec663dc1983d_21.act = .yes ∧
    partnerStatus check_ec663dc1983d_21 e = .yes ∧ e.recorded check_ec663dc1983d_21.act = .yes :=
  seen_iff check_ec663dc1983d_21 e
example : tests check_ec663dc1983d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十三条（节选）　具体评审办法由省人力资源社会保障部门会同省民族事务主管部门制定。
会同办理事项与权限核对
-/
def check_8eb53944d164_13 : Rule :=
  ⟨"具体评审办法", "省人力资源社会保障部门", some "省民族事务主管部门", "制定", false⟩
theorem rule_8eb53944d164_13 (e : Evidence) :
    review check_8eb53944d164_13 e = seen check_8eb53944d164_13 ↔
    e.scope check_8eb53944d164_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8eb53944d164_13.principal = .yes ∧ e.competent check_8eb53944d164_13.principal check_8eb53944d164_13.act = .yes ∧
    partnerStatus check_8eb53944d164_13 e = .yes ∧ e.recorded check_8eb53944d164_13.act = .yes :=
  seen_iff check_8eb53944d164_13 e
example : tests check_8eb53944d164_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十四条（节选）　《工会劳动法律监督员证》《工会劳动法律监督意见书》和《工会劳动法律监督建议书》的样式由省总工会统一制定。
办理事项与权限核对
-/
def check_b1b055269ebd_34 : Rule :=
  ⟨"《工会劳动法律监督员证》《工会劳动法律监督意见书》和《工会劳动法律监督建议书》的样式", "省总工会", none, "统一制定", false⟩
theorem rule_b1b055269ebd_34 (e : Evidence) :
    review check_b1b055269ebd_34 e = seen check_b1b055269ebd_34 ↔
    e.scope check_b1b055269ebd_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b1b055269ebd_34.principal = .yes ∧ e.competent check_b1b055269ebd_34.principal check_b1b055269ebd_34.act = .yes ∧
    partnerStatus check_b1b055269ebd_34 e = .yes ∧ e.recorded check_b1b055269ebd_34.act = .yes :=
  seen_iff check_b1b055269ebd_34 e
example : tests check_b1b055269ebd_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十四条（节选）　建筑工程的施工图抗震审查，由省建设行政主管部门认定的审查机构承担。
办理事项与权限核对
-/
def check_6f45621a6835_24 : Rule :=
  ⟨"建筑工程的施工图抗震审查，", "省建设行政主管部门", none, "认定的审查机构承担", false⟩
theorem rule_6f45621a6835_24 (e : Evidence) :
    review check_6f45621a6835_24 e = seen check_6f45621a6835_24 ↔
    e.scope check_6f45621a6835_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6f45621a6835_24.principal = .yes ∧ e.competent check_6f45621a6835_24.principal check_6f45621a6835_24.act = .yes ∧
    partnerStatus check_6f45621a6835_24 e = .yes ∧ e.recorded check_6f45621a6835_24.act = .yes :=
  seen_iff check_6f45621a6835_24 e
example : tests check_6f45621a6835_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十一条（节选）　具体办法由省人民政府按照国家规定另行制定。
办理事项与权限核对
-/
def check_2d2efe5c1d31_21 : Rule :=
  ⟨"具体办法", "省人民政府", none, "按照国家规定另行制定", false⟩
theorem rule_2d2efe5c1d31_21 (e : Evidence) :
    review check_2d2efe5c1d31_21 e = seen check_2d2efe5c1d31_21 ↔
    e.scope check_2d2efe5c1d31_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2d2efe5c1d31_21.principal = .yes ∧ e.competent check_2d2efe5c1d31_21.principal check_2d2efe5c1d31_21.act = .yes ∧
    partnerStatus check_2d2efe5c1d31_21 e = .yes ∧ e.recorded check_2d2efe5c1d31_21.act = .yes :=
  seen_iff check_2d2efe5c1d31_21 e
example : tests check_2d2efe5c1d31_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第十四条（节选）　开采零星分散的矿产资源，由县级人民政府地质矿产行政主管部门审批并颁发采矿许可证。
办理事项与权限核对
-/
def check_6f9021159113_14 : Rule :=
  ⟨"开采零星分散的矿产资源，", "县级人民政府地质矿产行政主管部门", none, "审批并颁发采矿许可证", false⟩
theorem rule_6f9021159113_14 (e : Evidence) :
    review check_6f9021159113_14 e = seen check_6f9021159113_14 ↔
    e.scope check_6f9021159113_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6f9021159113_14.principal = .yes ∧ e.competent check_6f9021159113_14.principal check_6f9021159113_14.act = .yes ∧
    partnerStatus check_6f9021159113_14 e = .yes ∧ e.recorded check_6f9021159113_14.act = .yes :=
  seen_iff check_6f9021159113_14 e
example : tests check_6f9021159113_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十一条（节选）　地方统计调查项目由县级以上人民政府统计机构和有关部门分别制定或者共同制定。
办理事项与权限核对
-/
def check_db7f0d5d78cf_11 : Rule :=
  ⟨"地方统计调查项目", "县级以上人民政府统计机构和有关部门", none, "分别制定或者共同制定", false⟩
theorem rule_db7f0d5d78cf_11 (e : Evidence) :
    review check_db7f0d5d78cf_11 e = seen check_db7f0d5d78cf_11 ↔
    e.scope check_db7f0d5d78cf_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db7f0d5d78cf_11.principal = .yes ∧ e.competent check_db7f0d5d78cf_11.principal check_db7f0d5d78cf_11.act = .yes ∧
    partnerStatus check_db7f0d5d78cf_11 e = .yes ∧ e.recorded check_db7f0d5d78cf_11.act = .yes :=
  seen_iff check_db7f0d5d78cf_11 e
example : tests check_db7f0d5d78cf_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十条（节选）　职业培训机构设立、变更和终止，由教育、劳动行政部门按照各自的管理权限审批。
办理事项与权限核对
-/
def check_89cfef37425b_10 : Rule :=
  ⟨"职业培训机构设立、变更和终止，", "教育、劳动行政部门", none, "按照各自的管理权限审批", false⟩
theorem rule_89cfef37425b_10 (e : Evidence) :
    review check_89cfef37425b_10 e = seen check_89cfef37425b_10 ↔
    e.scope check_89cfef37425b_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89cfef37425b_10.principal = .yes ∧ e.competent check_89cfef37425b_10.principal check_89cfef37425b_10.act = .yes ∧
    partnerStatus check_89cfef37425b_10 e = .yes ∧ e.recorded check_89cfef37425b_10.act = .yes :=
  seen_iff check_89cfef37425b_10 e
example : tests check_89cfef37425b_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十三条（节选）　大型水库、重要中型水库遇超标准洪水，需要采取非常泄洪措施时，由省防汛指挥机构按照依法经批准的防御洪水方案中规定的批准程序决定。
办理事项与权限核对
-/
def check_2ad8874db37a_23 : Rule :=
  ⟨"大型水库、重要中型水库遇超标准洪水，需要采取非常泄洪措施时，", "省防汛指挥机构", none, "按照依法经批准的防御洪水方案中规定的批准程序决定", false⟩
theorem rule_2ad8874db37a_23 (e : Evidence) :
    review check_2ad8874db37a_23 e = seen check_2ad8874db37a_23 ↔
    e.scope check_2ad8874db37a_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2ad8874db37a_23.principal = .yes ∧ e.competent check_2ad8874db37a_23.principal check_2ad8874db37a_23.act = .yes ∧
    partnerStatus check_2ad8874db37a_23 e = .yes ∧ e.recorded check_2ad8874db37a_23.act = .yes :=
  seen_iff check_2ad8874db37a_23 e
example : tests check_2ad8874db37a_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十四条（节选）　城市防洪工程设施的建设和维护所需投资，由城市人民政府承担。
办理事项与权限核对
-/
def check_2ad8874db37a_24 : Rule :=
  ⟨"城市防洪工程设施的建设和维护所需投资，", "城市人民政府", none, "承担", false⟩
theorem rule_2ad8874db37a_24 (e : Evidence) :
    review check_2ad8874db37a_24 e = seen check_2ad8874db37a_24 ↔
    e.scope check_2ad8874db37a_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2ad8874db37a_24.principal = .yes ∧ e.competent check_2ad8874db37a_24.principal check_2ad8874db37a_24.act = .yes ∧
    partnerStatus check_2ad8874db37a_24 e = .yes ∧ e.recorded check_2ad8874db37a_24.act = .yes :=
  seen_iff check_2ad8874db37a_24 e
example : tests check_2ad8874db37a_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十七条（节选）　阳宗海入湖船舶实行总量控制，由管理机构审批。
办理事项与权限核对
-/
def check_a6c1c93fcfac_27 : Rule :=
  ⟨"阳宗海入湖船舶实行总量控制，", "管理机构", none, "审批", false⟩
theorem rule_a6c1c93fcfac_27 (e : Evidence) :
    review check_a6c1c93fcfac_27 e = seen check_a6c1c93fcfac_27 ↔
    e.scope check_a6c1c93fcfac_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a6c1c93fcfac_27.principal = .yes ∧ e.competent check_a6c1c93fcfac_27.principal check_a6c1c93fcfac_27.act = .yes ∧
    partnerStatus check_a6c1c93fcfac_27 e = .yes ∧ e.recorded check_a6c1c93fcfac_27.act = .yes :=
  seen_iff check_a6c1c93fcfac_27 e
example : tests check_a6c1c93fcfac_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第十二条（节选）　具体方式由财政部门按照方便缴款、运行高效、监督有力的原则确定。
办理事项与权限核对
-/
def check_177328e32259_12 : Rule :=
  ⟨"具体方式", "财政部门", none, "按照方便缴款、运行高效、监督有力的原则确定", false⟩
theorem rule_177328e32259_12 (e : Evidence) :
    review check_177328e32259_12 e = seen check_177328e32259_12 ↔
    e.scope check_177328e32259_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_177328e32259_12.principal = .yes ∧ e.competent check_177328e32259_12.principal check_177328e32259_12.act = .yes ∧
    partnerStatus check_177328e32259_12 e = .yes ∧ e.recorded check_177328e32259_12.act = .yes :=
  seen_iff check_177328e32259_12 e
example : tests check_177328e32259_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十条（节选）　核心景区和其他景区的具体范围由风景名胜区管理机构根据批准的规划划定并设立界桩。
办理事项与权限核对
-/
def check_4527826d65d0_10 : Rule :=
  ⟨"核心景区和其他景区的具体范围", "风景名胜区管理机构", none, "根据批准的规划划定并设立界桩", false⟩
theorem rule_4527826d65d0_10 (e : Evidence) :
    review check_4527826d65d0_10 e = seen check_4527826d65d0_10 ↔
    e.scope check_4527826d65d0_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4527826d65d0_10.principal = .yes ∧ e.competent check_4527826d65d0_10.principal check_4527826d65d0_10.act = .yes ∧
    partnerStatus check_4527826d65d0_10 e = .yes ∧ e.recorded check_4527826d65d0_10.act = .yes :=
  seen_iff check_4527826d65d0_10 e
example : tests check_4527826d65d0_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十七条（节选）　风景名胜区门票价格由价格主管部门按照法定权限审批和公布。
办理事项与权限核对
-/
def check_4527826d65d0_37 : Rule :=
  ⟨"风景名胜区门票价格", "价格主管部门", none, "按照法定权限审批和公布", false⟩
theorem rule_4527826d65d0_37 (e : Evidence) :
    review check_4527826d65d0_37 e = seen check_4527826d65d0_37 ↔
    e.scope check_4527826d65d0_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4527826d65d0_37.principal = .yes ∧ e.competent check_4527826d65d0_37.principal check_4527826d65d0_37.act = .yes ∧
    partnerStatus check_4527826d65d0_37 e = .yes ∧ e.recorded check_4527826d65d0_37.act = .yes :=
  seen_iff check_4527826d65d0_37 e
example : tests check_4527826d65d0_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
