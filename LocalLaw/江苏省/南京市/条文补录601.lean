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

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十条（节选）　保护名录公布后，应当以南京历史文化名城保护规划为依据，及时编制历史文化街区、名镇、名村、传统村落、古镇、古村、历史地段等的保护规划以及历史建筑的保护图则。
分句条件义务
-/
def check_9c6f3c48c5e0_20 : Branch := ⟨.d, "保护名录公布后", "", "以南京历史文化名城保护规划为依据，及时编制历史文化街区、名镇、名村、传统村落、古镇、古村、历史地段等的保护规划以及历史建筑的保护图则", ""⟩
theorem rule_9c6f3c48c5e0_20 (e) :
    evaluate check_9c6f3c48c5e0_20 e = .opposed ↔ Violated check_9c6f3c48c5e0_20 e :=
  conflict_iff _ _
example : tests check_9c6f3c48c5e0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十四条（节选）　详细规划修编时，不得擅自修改保护规划确定的保护要求。
分句条件禁止
-/
def check_9c6f3c48c5e0_24 : Branch := ⟨.b, "详细规划修编时", "", "擅自修改保护规划确定的保护要求", ""⟩
theorem rule_9c6f3c48c5e0_24 (e) :
    evaluate check_9c6f3c48c5e0_24 e = .opposed ↔ Violated check_9c6f3c48c5e0_24 e :=
  conflict_iff _ _
example : tests check_9c6f3c48c5e0_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十五条（节选）　使用权人、管理人不明或者有异议的，区人民政府、江北新区管理机构应当及时指定保护责任人；
分句条件义务
-/
def check_9c6f3c48c5e0_25 : Branch := ⟨.d, "使用权人、管理人不明或者有异议的", "区人民政府、江北新区管理机构", "及时指定保护责任人", ""⟩
theorem rule_9c6f3c48c5e0_25 (e) :
    evaluate check_9c6f3c48c5e0_25 e = .opposed ↔ Violated check_9c6f3c48c5e0_25 e :=
  conflict_iff _ _
example : tests check_9c6f3c48c5e0_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第二十四条（节选）　利用城墙举办展览展示等活动的，应当在活动举办十五日前，向市文化遗产保护行政主管部门依法办理相关审批手续；
分句条件义务
-/
def check_36ace71d0dac_24 : Branch := ⟨.d, "利用城墙举办展览展示等活动的", "", "在活动举办十五日前，向市文化遗产保护行政主管部门依法办理相关审批手续", ""⟩
theorem rule_36ace71d0dac_24 (e) :
    evaluate check_36ace71d0dac_24 e = .opposed ↔ Violated check_36ace71d0dac_24 e :=
  conflict_iff _ _
example : tests check_36ace71d0dac_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第三十三条（节选）　拆除以城砖为建筑材料的建（构）筑物的，施工单位应当将城砖集中保护，不得损坏。
条件下的义务与禁止
-/
def check_36ace71d0dac_33 : Branch := ⟨.db, "拆除以城砖为建筑材料的建（构）筑物的", "施工单位", "将城砖集中保护", "损坏"⟩
theorem rule_36ace71d0dac_33 (e) :
    evaluate check_36ace71d0dac_33 e = .opposed ↔ Violated check_36ace71d0dac_33 e :=
  conflict_iff _ _
example : tests check_36ace71d0dac_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第十五条（节选）　在核发建设工程规划许可证前，应当就项目的总体方案和学校单体建设方案征求教育行政主管部门意见。
分句条件义务
-/
def check_2b08650ee011_15 : Branch := ⟨.d, "在核发建设工程规划许可证前", "", "就项目的总体方案和学校单体建设方案征求教育行政主管部门意见", ""⟩
theorem rule_2b08650ee011_15 (e) :
    evaluate check_2b08650ee011_15 e = .opposed ↔ Violated check_2b08650ee011_15 e :=
  conflict_iff _ _
example : tests check_2b08650ee011_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十四条（节选）　因公共利益确需收回中小学、幼儿园用地的，应当按照先建后拆的原则，就近补偿建设或者异地重新建设中小学、幼儿园；
分句条件义务
-/
def check_2b08650ee011_24 : Branch := ⟨.d, "因公共利益确需收回中小学、幼儿园用地的", "", "按照先建后拆的原则，就近补偿建设或者异地重新建设中小学、幼儿园", ""⟩
theorem rule_2b08650ee011_24 (e) :
    evaluate check_2b08650ee011_24 e = .opposed ↔ Violated check_2b08650ee011_24 e :=
  conflict_iff _ _
example : tests check_2b08650ee011_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十条（节选）　治理后仍不符合风景区保护要求的，应当迁出风景区。
分句条件义务
-/
def check_df2e58e35d50_10 : Branch := ⟨.d, "治理后仍不符合风景区保护要求的", "", "迁出风景区", ""⟩
theorem rule_df2e58e35d50_10 (e) :
    evaluate check_df2e58e35d50_10 e = .opposed ↔ Violated check_df2e58e35d50_10 e :=
  conflict_iff _ _
example : tests check_df2e58e35d50_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第二十条（节选）　在风景区内设置户外广告载体、标牌、标语的，应当经风景区管理机构同意，并办理有关手续。
条件下的两项义务
-/
def check_df2e58e35d50_20 : Branch := ⟨.dd, "在风景区内设置户外广告载体、标牌、标语的", "", "经风景区管理机构同意", "办理有关手续"⟩
theorem rule_df2e58e35d50_20 (e) :
    evaluate check_df2e58e35d50_20 e = .opposed ↔ Violated check_df2e58e35d50_20 e :=
  conflict_iff _ _
example : tests check_df2e58e35d50_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十四条（节选）　意见未采纳的，应当向代表作出说明。
分句条件义务
-/
def check_7790d977aa8b_54 : Branch := ⟨.d, "意见未采纳的", "", "向代表作出说明", ""⟩
theorem rule_7790d977aa8b_54 (e) :
    evaluate check_7790d977aa8b_54 e = .opposed ↔ Violated check_7790d977aa8b_54 e :=
  conflict_iff _ _
example : tests check_7790d977aa8b_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第六条（节选）　国资监管机构和政府有关部门应当维护企业依法享有的权利，不得干预企业正常经营活动。
义务与禁止
-/
def check_7eb19cb50f17_6 : Branch := ⟨.db, "", "国资监管机构和政府有关部门", "维护企业依法享有的权利", "干预企业正常经营活动"⟩
theorem rule_7eb19cb50f17_6 (e) :
    evaluate check_7eb19cb50f17_6 e = .opposed ↔ Violated check_7eb19cb50f17_6 e :=
  conflict_iff _ _
example : tests check_7eb19cb50f17_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第四十七条（节选）　原物业服务企业不得以业主欠交物业费等为由拒绝办理交接，不得以任何理由阻挠新物业服务企业进场服务。
两项禁止
-/
def check_0d36b2fd5de1_47 : Branch := ⟨.bb, "", "原物业服务企业", "以业主欠交物业费等为由拒绝办理交接", "以任何理由阻挠新物业服务企业进场服务"⟩
theorem rule_0d36b2fd5de1_47 (e) :
    evaluate check_0d36b2fd5de1_47 e = .opposed ↔ Violated check_0d36b2fd5de1_47 e :=
  conflict_iff _ _
example : tests check_0d36b2fd5de1_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第十二条（节选）　单位合并、分立或者产权发生变更时，原单位应当为职工补缴欠缴的住房公积金；
分句条件义务
-/
def check_3bb4f3e4859a_12 : Branch := ⟨.d, "单位合并、分立或者产权发生变更时", "原单位", "为职工补缴欠缴的住房公积金", ""⟩
theorem rule_3bb4f3e4859a_12 (e) :
    evaluate check_3bb4f3e4859a_12 e = .opposed ↔ Violated check_3bb4f3e4859a_12 e :=
  conflict_iff _ _
example : tests check_3bb4f3e4859a_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第十一条（节选）　未中止的，市、区人民政府或者江北新区管理机构应当责令其中止。
分句条件义务
-/
def check_74cb355ed501_11 : Branch := ⟨.d, "未中止的", "市、区人民政府或者江北新区管理机构", "责令其中止", ""⟩
theorem rule_74cb355ed501_11 (e) :
    evaluate check_74cb355ed501_11 e = .opposed ↔ Violated check_74cb355ed501_11 e :=
  conflict_iff _ _
example : tests check_74cb355ed501_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第十七条（节选）　有关部门在监督检查中发现违法违规行为的，应当及时作出处理；
分句条件义务
-/
def check_74cb355ed501_17 : Branch := ⟨.d, "有关部门在监督检查中发现违法违规行为的", "", "及时作出处理", ""⟩
theorem rule_74cb355ed501_17 (e) :
    evaluate check_74cb355ed501_17 e = .opposed ↔ Violated check_74cb355ed501_17 e :=
  conflict_iff _ _
example : tests check_74cb355ed501_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十五条（节选）　尚未实行一户一表、水表出户的，市、区人民政府和江北新区管理机构应当制定改造计划，并组织实施。
条件下的两项义务
-/
def check_489c86034bc0_15 : Branch := ⟨.dd, "尚未实行一户一表、水表出户的", "市、区人民政府和江北新区管理机构", "制定改造计划", "组织实施"⟩
theorem rule_489c86034bc0_15 (e) :
    evaluate check_489c86034bc0_15 e = .opposed ↔ Violated check_489c86034bc0_15 e :=
  conflict_iff _ _
example : tests check_489c86034bc0_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十六条（节选）　有关人员应当遵守协议约定，不得泄露本单位的技术秘密或者从事与原单位相同的技术转移活动。
义务与禁止
-/
def check_69fd8b4c0f87_46 : Branch := ⟨.db, "", "有关人员", "遵守协议约定", "泄露本单位的技术秘密或者从事与原单位相同的技术转移活动"⟩
theorem rule_69fd8b4c0f87_46 (e) :
    evaluate check_69fd8b4c0f87_46 e = .opposed ↔ Violated check_69fd8b4c0f87_46 e :=
  conflict_iff _ _
example : tests check_69fd8b4c0f87_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第二十四条（节选）　不符合条件的，应当书面说明理由。
分句条件义务
-/
def check_ea838167428b_24 : Branch := ⟨.d, "不符合条件的", "", "书面说明理由", ""⟩
theorem rule_ea838167428b_24 (e) :
    evaluate check_ea838167428b_24 e = .opposed ↔ Violated check_ea838167428b_24 e :=
  conflict_iff _ _
example : tests check_ea838167428b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第六十九条（节选）　运输管理机构执法人员发现公共客运从业人员违法行为的，应当当场纠正，并依法处理。
条件下的两项义务
-/
def check_ea838167428b_69 : Branch := ⟨.dd, "运输管理机构执法人员发现公共客运从业人员违法行为的", "", "当场纠正", "依法处理"⟩
theorem rule_ea838167428b_69 (e) :
    evaluate check_ea838167428b_69 e = .opposed ↔ Violated check_ea838167428b_69 e :=
  conflict_iff _ _
example : tests check_ea838167428b_69 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十条（节选）　在其他公路上设置平面交叉道口或者与公路搭接的，应当经交通、公安部门批准，并按照公路工程技术规范的要求设计、修建。
条件下的两项义务
-/
def check_62b28c224f87_10 : Branch := ⟨.dd, "在其他公路上设置平面交叉道口或者与公路搭接的", "", "经交通、公安部门批准", "按照公路工程技术规范的要求设计、修建"⟩
theorem rule_62b28c224f87_10 (e) :
    evaluate check_62b28c224f87_10 e = .opposed ↔ Violated check_62b28c224f87_10 e :=
  conflict_iff _ _
example : tests check_62b28c224f87_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十四条（节选）　未办理变更或者报废手续的，任何单位和个人不得占用；
分句条件禁止
-/
def check_62b28c224f87_14 : Branch := ⟨.b, "未办理变更或者报废手续的", "任何单位和个人", "占用", ""⟩
theorem rule_62b28c224f87_14 (e) :
    evaluate check_62b28c224f87_14 e = .opposed ↔ Violated check_62b28c224f87_14 e :=
  conflict_iff _ _
example : tests check_62b28c224f87_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第七条（节选）　经由道路运输烟花爆竹的，应当经公安机关许可，并遵守有关法律法规的规定。
条件下的两项义务
-/
def check_25494bda036b_7 : Branch := ⟨.dd, "经由道路运输烟花爆竹的", "", "经公安机关许可", "遵守有关法律法规的规定"⟩
theorem rule_25494bda036b_7 (e) :
    evaluate check_25494bda036b_7 e = .opposed ↔ Violated check_25494bda036b_7 e :=
  conflict_iff _ _
example : tests check_25494bda036b_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第三十二条（节选）　养犬行为被多次举报、处罚或者所养犬只伤人的，应当进行重点监督管理；
分句条件义务
-/
def check_7856588b0f28_32 : Branch := ⟨.d, "养犬行为被多次举报、处罚或者所养犬只伤人的", "", "进行重点监督管理", ""⟩
theorem rule_7856588b0f28_32 (e) :
    evaluate check_7856588b0f28_32 e = .opposed ↔ Violated check_7856588b0f28_32 e :=
  conflict_iff _ _
example : tests check_7856588b0f28_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第十四条（节选）　已建成住宅项目无养老服务设施或者养老服务设施未达到规划要求和建设标准的，所在地区人民政府和江北新区管理机构应当按照每百户不少于十五平方米的标准，通过新建、改建、购买、置换、租赁等方式配置。
分句条件义务
-/
def check_bec7f38206cb_14 : Branch := ⟨.d, "已建成住宅项目无养老服务设施或者养老服务设施未达到规划要求和建设标准的", "所在地区人民政府和江北新区管理机构", "按照每百户不少于十五平方米的标准，通过新建、改建、购买、置换、租赁等方式配置", ""⟩
theorem rule_bec7f38206cb_14 (e) :
    evaluate check_bec7f38206cb_14 e = .opposed ↔ Violated check_bec7f38206cb_14 e :=
  conflict_iff _ _
example : tests check_bec7f38206cb_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第十九条（节选）　任何单位和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施用途，不得侵占、损害或者擅自拆除养老服务设施。
两项禁止
-/
def check_bec7f38206cb_19 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变养老服务设施建设用地用途或者养老服务设施用途", "侵占、损害或者擅自拆除养老服务设施"⟩
theorem rule_bec7f38206cb_19 (e) :
    evaluate check_bec7f38206cb_19 e = .opposed ↔ Violated check_bec7f38206cb_19 e :=
  conflict_iff _ _
example : tests check_bec7f38206cb_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十五条（节选）　新建住宅项目配套建设的养老服务设施和社区办公服务用房调整为养老服务设施的，应当提供给公益性养老服务组织运营，并预留一定比例的特困老年人床位。
条件下的两项义务
-/
def check_bec7f38206cb_55 : Branch := ⟨.dd, "新建住宅项目配套建设的养老服务设施和社区办公服务用房调整为养老服务设施的", "", "提供给公益性养老服务组织运营", "预留一定比例的特困老年人床位"⟩
theorem rule_bec7f38206cb_55 (e) :
    evaluate check_bec7f38206cb_55 e = .opposed ↔ Violated check_bec7f38206cb_55 e :=
  conflict_iff _ _
example : tests check_bec7f38206cb_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第二十二条（节选）　确需占用的，应当报有管辖权限的行政主管部门批准。
分句条件义务
-/
def check_48671c1c494c_22 : Branch := ⟨.d, "确需占用的", "", "报有管辖权限的行政主管部门批准", ""⟩
theorem rule_48671c1c494c_22 (e) :
    evaluate check_48671c1c494c_22 e = .opposed ↔ Violated check_48671c1c494c_22 e :=
  conflict_iff _ _
example : tests check_48671c1c494c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十七条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_6e31a4b6b7a9_17 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_6e31a4b6b7a9_17 (e) :
    evaluate check_6e31a4b6b7a9_17 e = .opposed ↔ Violated check_6e31a4b6b7a9_17 e :=
  conflict_iff _ _
example : tests check_6e31a4b6b7a9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第五十条（节选）　涉及老年人、妇女、未成年人和残疾人等特殊群体权益的，应当听取有关群体和组织的意见。
分句条件义务
-/
def check_6e31a4b6b7a9_50 : Branch := ⟨.d, "涉及老年人、妇女、未成年人和残疾人等特殊群体权益的", "", "听取有关群体和组织的意见", ""⟩
theorem rule_6e31a4b6b7a9_50 (e) :
    evaluate check_6e31a4b6b7a9_50 e = .opposed ↔ Violated check_6e31a4b6b7a9_50 e :=
  conflict_iff _ _
example : tests check_6e31a4b6b7a9_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十四条（节选）　地方性法规施行后，法规实施单位应当按照规定，向常务委员会书面报告法规年度实施情况。
分句条件义务
-/
def check_6e31a4b6b7a9_74 : Branch := ⟨.d, "地方性法规施行后", "法规实施单位", "按照规定，向常务委员会书面报告法规年度实施情况", ""⟩
theorem rule_6e31a4b6b7a9_74 (e) :
    evaluate check_6e31a4b6b7a9_74 e = .opposed ↔ Violated check_6e31a4b6b7a9_74 e :=
  conflict_iff _ _
example : tests check_6e31a4b6b7a9_74 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十四条（节选）　南朝陵墓石刻有使用人的，使用人应当科学合理使用，并依法修缮、保养。
条件下的两项义务
-/
def check_d871679cdd1c_14 : Branch := ⟨.dd, "南朝陵墓石刻有使用人的", "使用人", "科学合理使用", "依法修缮、保养"⟩
theorem rule_d871679cdd1c_14 (e) :
    evaluate check_d871679cdd1c_14 e = .opposed ↔ Violated check_d871679cdd1c_14 e :=
  conflict_iff _ _
example : tests check_d871679cdd1c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十七条（节选）　市场经营者、场内经营者应当接受有关行政主管部门的执法监督，不得拒绝和阻碍行政执法人员依法执行公务。
义务与禁止
-/
def check_6b0c94a089c5_27 : Branch := ⟨.db, "", "市场经营者、场内经营者", "接受有关行政主管部门的执法监督", "拒绝和阻碍行政执法人员依法执行公务"⟩
theorem rule_6b0c94a089c5_27 (e) :
    evaluate check_6b0c94a089c5_27 e = .opposed ↔ Violated check_6b0c94a089c5_27 e :=
  conflict_iff _ _
example : tests check_6b0c94a089c5_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第四十一条（节选）　污染土壤属于固体废物的，应当按照规定开展危险废物鉴别工作；
分句条件义务
-/
def check_121b064c85d5_41 : Branch := ⟨.d, "污染土壤属于固体废物的", "", "按照规定开展危险废物鉴别工作", ""⟩
theorem rule_121b064c85d5_41 (e) :
    evaluate check_121b064c85d5_41 e = .opposed ↔ Violated check_121b064c85d5_41 e :=
  conflict_iff _ _
example : tests check_121b064c85d5_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十六条（节选）　农用地转为建设用地的，应当办理农用地转用审批手续；
分句条件义务
-/
def check_569a40208a01_26 : Branch := ⟨.d, "农用地转为建设用地的", "", "办理农用地转用审批手续", ""⟩
theorem rule_569a40208a01_26 (e) :
    evaluate check_569a40208a01_26 e = .opposed ↔ Violated check_569a40208a01_26 e :=
  conflict_iff _ _
example : tests check_569a40208a01_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十一条（节选）　确需保留使用的，应当在有效期内按照规定办理有关审批手续。
分句条件义务
-/
def check_569a40208a01_41 : Branch := ⟨.d, "确需保留使用的", "", "在有效期内按照规定办理有关审批手续", ""⟩
theorem rule_569a40208a01_41 (e) :
    evaluate check_569a40208a01_41 e = .opposed ↔ Violated check_569a40208a01_41 e :=
  conflict_iff _ _
example : tests check_569a40208a01_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十四条（节选）　被监督检查的单位或者个人应当积极配合，不得以任何形式妨碍或者阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_569a40208a01_54 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "积极配合", "以任何形式妨碍或者阻挠依法进行的监督检查活动"⟩
theorem rule_569a40208a01_54 (e) :
    evaluate check_569a40208a01_54 e = .opposed ↔ Violated check_569a40208a01_54 e :=
  conflict_iff _ _
example : tests check_569a40208a01_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十五条（节选）　依法申请考古调查、勘探的，应当按照规定缴纳考古勘探费用；
分句条件义务
-/
def check_e5fb432bb24b_15 : Branch := ⟨.d, "依法申请考古调查、勘探的", "", "按照规定缴纳考古勘探费用", ""⟩
theorem rule_e5fb432bb24b_15 (e) :
    evaluate check_e5fb432bb24b_15 e = .opposed ↔ Violated check_e5fb432bb24b_15 e :=
  conflict_iff _ _
example : tests check_e5fb432bb24b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十六条（节选）　移动或者拆除地名标志的，应当经设置单位同意，并报县、区地名主管部门备案后实施。
条件下的两项义务
-/
def check_607306b04582_26 : Branch := ⟨.dd, "移动或者拆除地名标志的", "", "经设置单位同意", "报县、区地名主管部门备案后实施"⟩
theorem rule_607306b04582_26 (e) :
    evaluate check_607306b04582_26 e = .opposed ↔ Violated check_607306b04582_26 e :=
  conflict_iff _ _
example : tests check_607306b04582_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十六条（节选）　未被启用的，应当采取挂牌立碑等措施加以保护。
分句条件义务
-/
def check_607306b04582_36 : Branch := ⟨.d, "未被启用的", "", "采取挂牌立碑等措施加以保护", ""⟩
theorem rule_607306b04582_36 (e) :
    evaluate check_607306b04582_36 e = .opposed ↔ Violated check_607306b04582_36 e :=
  conflict_iff _ _
example : tests check_607306b04582_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十七条（节选）　委托他人申请的，应当同时提交户主的委托书。
分句条件义务
-/
def check_70a9780dd790_17 : Branch := ⟨.d, "委托他人申请的", "", "同时提交户主的委托书", ""⟩
theorem rule_70a9780dd790_17 (e) :
    evaluate check_70a9780dd790_17 e = .opposed ↔ Violated check_70a9780dd790_17 e :=
  conflict_iff _ _
example : tests check_70a9780dd790_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二十条（节选）　区、县民政部门对决定不予批准的，应当书面通知申请人，并说明理由。
条件下的两项义务
-/
def check_70a9780dd790_20 : Branch := ⟨.dd, "区、县民政部门对决定不予批准的", "", "书面通知申请人", "说明理由"⟩
theorem rule_70a9780dd790_20 (e) :
    evaluate check_70a9780dd790_20 e = .opposed ↔ Violated check_70a9780dd790_20 e :=
  conflict_iff _ _
example : tests check_70a9780dd790_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二十五条（节选）　最低生活保障对象在享受最低生活保障待遇期间家庭收入增加或者家庭人员减少的，应当在一个月内报告原受理申请的社区居民委员会、村民委员会或者管理机关，不得继续领取或者多领取最低生活保障金。
条件下的义务与禁止
-/
def check_70a9780dd790_25 : Branch := ⟨.db, "最低生活保障对象在享受最低生活保障待遇期间家庭收入增加或者家庭人员减少的", "", "在一个月内报告原受理申请的社区居民委员会、村民委员会或者管理机关", "继续领取或者多领取最低生活保障金"⟩
theorem rule_70a9780dd790_25 (e) :
    evaluate check_70a9780dd790_25 e = .opposed ↔ Violated check_70a9780dd790_25 e :=
  conflict_iff _ _
example : tests check_70a9780dd790_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十二条（节选）　不属于其管辖的，应当在二个工作日内将案件材料移送负有查处职责的机关处理；
分句条件义务
-/
def check_d8a6dd6de064_22 : Branch := ⟨.d, "不属于其管辖的", "", "在二个工作日内将案件材料移送负有查处职责的机关处理", ""⟩
theorem rule_d8a6dd6de064_22 (e) :
    evaluate check_d8a6dd6de064_22 e = .opposed ↔ Violated check_d8a6dd6de064_22 e :=
  conflict_iff _ _
example : tests check_d8a6dd6de064_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十五条（节选）　实施强制拆除前，应当制定工作方案和应急预案，并确定公安机关、违法建设所在地的街道办事处、镇人民政府以及有关配合单位的职责。
条件下的两项义务
-/
def check_d8a6dd6de064_25 : Branch := ⟨.dd, "实施强制拆除前", "", "制定工作方案和应急预案", "确定公安机关、违法建设所在地的街道办事处、镇人民政府以及有关配合单位的职责"⟩
theorem rule_d8a6dd6de064_25 (e) :
    evaluate check_d8a6dd6de064_25 e = .opposed ↔ Violated check_d8a6dd6de064_25 e :=
  conflict_iff _ _
example : tests check_d8a6dd6de064_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十七条（节选）　作出处理决定后，应当及时通报移送部门。
分句条件义务
-/
def check_d8a6dd6de064_67 : Branch := ⟨.d, "作出处理决定后", "", "及时通报移送部门", ""⟩
theorem rule_d8a6dd6de064_67 (e) :
    evaluate check_d8a6dd6de064_67 e = .opposed ↔ Violated check_d8a6dd6de064_67 e :=
  conflict_iff _ _
example : tests check_d8a6dd6de064_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十九条（节选）　城市管理相关部门查处违法行为需要查询有关资料的，有关部门应当配合，不得收费。
条件下的义务与禁止
-/
def check_d8a6dd6de064_69 : Branch := ⟨.db, "城市管理相关部门查处违法行为需要查询有关资料的", "有关部门", "配合", "收费"⟩
theorem rule_d8a6dd6de064_69 (e) :
    evaluate check_d8a6dd6de064_69 e = .opposed ↔ Violated check_d8a6dd6de064_69 e :=
  conflict_iff _ _
example : tests check_d8a6dd6de064_69 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十五条（节选）　设计方案确需改变时，应当报原审批机关批准，并不得减少绿化指标。
条件下的义务与禁止
-/
def check_6b6011b9f5ed_15 : Branch := ⟨.db, "设计方案确需改变时", "", "报原审批机关批准", "减少绿化指标"⟩
theorem rule_6b6011b9f5ed_15 (e) :
    evaluate check_6b6011b9f5ed_15 e = .opposed ↔ Violated check_6b6011b9f5ed_15 e :=
  conflict_iff _ _
example : tests check_6b6011b9f5ed_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十七条（节选）　城市绿化工程和建设工程项目附属绿化工程竣工后，建设单位应当依法组织验收，并将绿化工程的竣工验收资料报送绿化行政主管部门备案。
条件下的两项义务
-/
def check_6b6011b9f5ed_17 : Branch := ⟨.dd, "城市绿化工程和建设工程项目附属绿化工程竣工后", "建设单位", "依法组织验收", "将绿化工程的竣工验收资料报送绿化行政主管部门备案"⟩
theorem rule_6b6011b9f5ed_17 (e) :
    evaluate check_6b6011b9f5ed_17 e = .opposed ↔ Violated check_6b6011b9f5ed_17 e :=
  conflict_iff _ _
example : tests check_6b6011b9f5ed_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十条（节选）　半年内未开工建设的建设项目用地具备绿化条件的，土地使用权人或者建设单位应当按照绿化行政主管部门的要求，进行简易绿化。
分句条件义务
-/
def check_6b6011b9f5ed_20 : Branch := ⟨.d, "半年内未开工建设的建设项目用地具备绿化条件的", "土地使用权人或者建设单位", "按照绿化行政主管部门的要求，进行简易绿化", ""⟩
theorem rule_6b6011b9f5ed_20 (e) :
    evaluate check_6b6011b9f5ed_20 e = .opposed ↔ Violated check_6b6011b9f5ed_20 e :=
  conflict_iff _ _
example : tests check_6b6011b9f5ed_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十四条（节选）　认种、认养单位和个人不得在其认种、认养的绿地内种植其他植物或者建设建（构）筑物，不得改变绿地的性质和用途。
两项禁止
-/
def check_6b6011b9f5ed_24 : Branch := ⟨.bb, "", "认种、认养单位和个人", "在其认种、认养的绿地内种植其他植物或者建设建（构）筑物", "改变绿地的性质和用途"⟩
theorem rule_6b6011b9f5ed_24 (e) :
    evaluate check_6b6011b9f5ed_24 e = .opposed ↔ Violated check_6b6011b9f5ed_24 e :=
  conflict_iff _ _
example : tests check_6b6011b9f5ed_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第四十五条（节选）　被监督检查的单位和个人应当配合，不得妨碍和阻挠监督检查活动。
义务与禁止
-/
def check_6b6011b9f5ed_45 : Branch := ⟨.db, "", "被监督检查的单位和个人", "配合", "妨碍和阻挠监督检查活动"⟩
theorem rule_6b6011b9f5ed_45 (e) :
    evaluate check_6b6011b9f5ed_45 e = .opposed ↔ Violated check_6b6011b9f5ed_45 e :=
  conflict_iff _ _
example : tests check_6b6011b9f5ed_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十九条（节选）　挖掘单位和个人应当按照批准的范围、时间等要求进行施工，不得擅自扩大挖掘范围和延长挖掘时间。
义务与禁止
-/
def check_bb4c8abab332_19 : Branch := ⟨.db, "", "挖掘单位和个人", "按照批准的范围、时间等要求进行施工", "擅自扩大挖掘范围和延长挖掘时间"⟩
theorem rule_bb4c8abab332_19 (e) :
    evaluate check_bb4c8abab332_19 e = .opposed ↔ Violated check_bb4c8abab332_19 e :=
  conflict_iff _ _
example : tests check_bb4c8abab332_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十八条（节选）　纳入排污许可管理未取得排污许可证的，不得排放大气污染物。
分句条件禁止
-/
def check_7be9f2a3a457_18 : Branch := ⟨.b, "纳入排污许可管理未取得排污许可证的", "", "排放大气污染物", ""⟩
theorem rule_7be9f2a3a457_18 (e) :
    evaluate check_7be9f2a3a457_18 e = .opposed ↔ Violated check_7be9f2a3a457_18 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第二十条（节选）　大气污染防治设施因维修、故障等原因不能正常使用的，企业事业单位和其他生产经营者应当立即采取限产停产等措施，并报告生态环境主管部门。
条件下的两项义务
-/
def check_7be9f2a3a457_20 : Branch := ⟨.dd, "大气污染防治设施因维修、故障等原因不能正常使用的", "企业事业单位和其他生产经营者", "立即采取限产停产等措施", "报告生态环境主管部门"⟩
theorem rule_7be9f2a3a457_20 (e) :
    evaluate check_7be9f2a3a457_20 e = .opposed ↔ Violated check_7be9f2a3a457_20 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第二十九条（节选）　属于特种设备的，应当委托具有相应资质的检验检测单位进行定期检测。
分句条件义务
-/
def check_7be9f2a3a457_29 : Branch := ⟨.d, "属于特种设备的", "", "委托具有相应资质的检验检测单位进行定期检测", ""⟩
theorem rule_7be9f2a3a457_29 (e) :
    evaluate check_7be9f2a3a457_29 e = .opposed ↔ Violated check_7be9f2a3a457_29 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十条（节选）　石油化工等排放挥发性有机物的企业在检修时，应当在生产装置系统停运、倒空、清洗过程中采取有效措施，减少挥发性有机物排放量。
分句条件义务
-/
def check_7be9f2a3a457_30 : Branch := ⟨.d, "石油化工等排放挥发性有机物的企业在检修时", "", "在生产装置系统停运、倒空、清洗过程中采取有效措施，减少挥发性有机物排放量", ""⟩
theorem rule_7be9f2a3a457_30 (e) :
    evaluate check_7be9f2a3a457_30 e = .opposed ↔ Violated check_7be9f2a3a457_30 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十一条（节选）　逾期未完成整改的，应当限产、停产或者关闭。
分句条件义务
-/
def check_7be9f2a3a457_31 : Branch := ⟨.d, "逾期未完成整改的", "", "限产、停产或者关闭", ""⟩
theorem rule_7be9f2a3a457_31 (e) :
    evaluate check_7be9f2a3a457_31 e = .opposed ↔ Violated check_7be9f2a3a457_31 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十二条（节选）　公安机关交通管理部门在办理机动车注册登记、定期检验时，应当依法查验机动车污染物排放检验情况，协同生态环境主管部门进行机动车排气污染防治监督。
分句条件义务
-/
def check_7be9f2a3a457_32 : Branch := ⟨.d, "公安机关交通管理部门在办理机动车注册登记、定期检验时", "", "依法查验机动车污染物排放检验情况，协同生态环境主管部门进行机动车排气污染防治监督", ""⟩
theorem rule_7be9f2a3a457_32 (e) :
    evaluate check_7be9f2a3a457_32 e = .opposed ↔ Violated check_7be9f2a3a457_32 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十五条（节选）　有关部门、国有企业在采购设备或者机械时，应当在招标文件中明确要求市政工程机械、企业内部机械、港口码头作业机械等满足本市执行的排放标准，优先使用清洁低碳能源机械。
分句条件义务
-/
def check_7be9f2a3a457_35 : Branch := ⟨.d, "有关部门、国有企业在采购设备或者机械时", "", "在招标文件中明确要求市政工程机械、企业内部机械、港口码头作业机械等满足本市执行的排放标准，优先使用清洁低碳能源机械", ""⟩
theorem rule_7be9f2a3a457_35 (e) :
    evaluate check_7be9f2a3a457_35 e = .opposed ↔ Violated check_7be9f2a3a457_35 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖。
分句条件义务
-/
def check_7be9f2a3a457_40 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_7be9f2a3a457_40 (e) :
    evaluate check_7be9f2a3a457_40 e = .opposed ↔ Violated check_7be9f2a3a457_40 e :=
  conflict_iff _ _
example : tests check_7be9f2a3a457_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十三条（节选）　市相关行政主管部门组织编制专项规划涉及风景名胜区的，应当征求秦淮区人民政府的意见，并与风景名胜区总体规划、专项规划相衔接。
条件下的两项义务
-/
def check_76c6519fcf02_13 : Branch := ⟨.dd, "市相关行政主管部门组织编制专项规划涉及风景名胜区的", "", "征求秦淮区人民政府的意见", "与风景名胜区总体规划、专项规划相衔接"⟩
theorem rule_76c6519fcf02_13 (e) :
    evaluate check_76c6519fcf02_13 e = .opposed ↔ Violated check_76c6519fcf02_13 e :=
  conflict_iff _ _
example : tests check_76c6519fcf02_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十七条（节选）　确需迁移、改造的，应当报相关行政主管部门审批；
分句条件义务
-/
def check_76c6519fcf02_17 : Branch := ⟨.d, "确需迁移、改造的", "", "报相关行政主管部门审批", ""⟩
theorem rule_76c6519fcf02_17 (e) :
    evaluate check_76c6519fcf02_17 e = .opposed ↔ Violated check_76c6519fcf02_17 e :=
  conflict_iff _ _
example : tests check_76c6519fcf02_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十八条（节选）　需要变化色彩的，应当采用慢速渐变形式。
分句条件义务
-/
def check_76c6519fcf02_48 : Branch := ⟨.d, "需要变化色彩的", "", "采用慢速渐变形式", ""⟩
theorem rule_76c6519fcf02_48 (e) :
    evaluate check_76c6519fcf02_48 e = .opposed ↔ Violated check_76c6519fcf02_48 e :=
  conflict_iff _ _
example : tests check_76c6519fcf02_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十四条（节选）　见义勇为人员因负伤造成长期医疗费用负担较重或者见义勇为烈士的配偶、子女、父母有重大疾病的，市、区人民政府应当将其纳入社会救助范围；
分句条件义务
-/
def check_7f7dfbdd987e_24 : Branch := ⟨.d, "见义勇为人员因负伤造成长期医疗费用负担较重或者见义勇为烈士的配偶、子女、父母有重大疾病的", "市、区人民政府", "将其纳入社会救助范围", ""⟩
theorem rule_7f7dfbdd987e_24 (e) :
    evaluate check_7f7dfbdd987e_24 e = .opposed ↔ Violated check_7f7dfbdd987e_24 e :=
  conflict_iff _ _
example : tests check_7f7dfbdd987e_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十七条（节选）　符合农村五保供养条件的，应当纳入农村五保范围。
分句条件义务
-/
def check_7f7dfbdd987e_27 : Branch := ⟨.d, "符合农村五保供养条件的", "", "纳入农村五保范围", ""⟩
theorem rule_7f7dfbdd987e_27 (e) :
    evaluate check_7f7dfbdd987e_27 e = .opposed ↔ Violated check_7f7dfbdd987e_27 e :=
  conflict_iff _ _
example : tests check_7f7dfbdd987e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十四条（节选）　施行生育手术、特殊检查或者特殊治疗时，应当征得妇女本人同意；
分句条件义务
-/
def check_b4f23f7b5c93_14 : Branch := ⟨.d, "施行生育手术、特殊检查或者特殊治疗时", "", "征得妇女本人同意", ""⟩
theorem rule_b4f23f7b5c93_14 (e) :
    evaluate check_b4f23f7b5c93_14 e = .opposed ↔ Violated check_b4f23f7b5c93_14 e :=
  conflict_iff _ _
example : tests check_b4f23f7b5c93_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十八条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_b4f23f7b5c93_48 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_b4f23f7b5c93_48 (e) :
    evaluate check_b4f23f7b5c93_48 e = .opposed ↔ Violated check_b4f23f7b5c93_48 e :=
  conflict_iff _ _
example : tests check_b4f23f7b5c93_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十六条（节选）　建设工程施工单位通过租赁设备的方式将施工作业或者工程发包给设备租赁单位的，建设工程施工单位应当承担安全生产管理职责，不得将依法由其承担的安全生产责任转移给设备租赁单位。
条件下的义务与禁止
-/
def check_6ccc1caf355f_36 : Branch := ⟨.db, "建设工程施工单位通过租赁设备的方式将施工作业或者工程发包给设备租赁单位的", "建设工程施工单位", "承担安全生产管理职责", "将依法由其承担的安全生产责任转移给设备租赁单位"⟩
theorem rule_6ccc1caf355f_36 (e) :
    evaluate check_6ccc1caf355f_36 e = .opposed ↔ Violated check_6ccc1caf355f_36 e :=
  conflict_iff _ _
example : tests check_6ccc1caf355f_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第十三条（节选）　家政服务机构应当向消费者和家政服务人员如实告知订立合同的有关事项，不得故意隐瞒与订立合同有关的重要事实或者提供虚假信息。
义务与禁止
-/
def check_592ed8f3fb06_13 : Branch := ⟨.db, "", "家政服务机构", "向消费者和家政服务人员如实告知订立合同的有关事项", "故意隐瞒与订立合同有关的重要事实或者提供虚假信息"⟩
theorem rule_592ed8f3fb06_13 (e) :
    evaluate check_592ed8f3fb06_13 e = .opposed ↔ Violated check_592ed8f3fb06_13 e :=
  conflict_iff _ _
example : tests check_592ed8f3fb06_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十条（节选）　律师担任党代表、人大代表和政协委员的，应当自觉提高政治能力和履职能力，发挥自身优势积极履行职责。
分句条件义务
-/
def check_b837f99564d0_10 : Branch := ⟨.d, "律师担任党代表、人大代表和政协委员的", "", "自觉提高政治能力和履职能力，发挥自身优势积极履行职责", ""⟩
theorem rule_b837f99564d0_10 (e) :
    evaluate check_b837f99564d0_10 e = .opposed ↔ Violated check_b837f99564d0_10 e :=
  conflict_iff _ _
example : tests check_b837f99564d0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十四条（节选）　律师在调查取证时，有关部门和单位及其经办人员应当给予配合和协助；
分句条件义务
-/
def check_b837f99564d0_34 : Branch := ⟨.d, "律师在调查取证时", "有关部门和单位及其经办人员", "给予配合和协助", ""⟩
theorem rule_b837f99564d0_34 (e) :
    evaluate check_b837f99564d0_34 e = .opposed ↔ Violated check_b837f99564d0_34 e :=
  conflict_iff _ _
example : tests check_b837f99564d0_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第四十一条（节选）　司法行政部门、律师协会调查核实律师执业权利维护有关情况的，有关单位应当予以配合、协助，并提供相关材料。
条件下的两项义务
-/
def check_b837f99564d0_41 : Branch := ⟨.dd, "司法行政部门、律师协会调查核实律师执业权利维护有关情况的", "有关单位", "予以配合、协助", "提供相关材料"⟩
theorem rule_b837f99564d0_41 (e) :
    evaluate check_b837f99564d0_41 e = .opposed ↔ Violated check_b837f99564d0_41 e :=
  conflict_iff _ _
example : tests check_b837f99564d0_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十七条（节选）　对不能提供志愿服务的，应当说明原因。
分句条件义务
-/
def check_da3237635d9a_17 : Branch := ⟨.d, "对不能提供志愿服务的", "", "说明原因", ""⟩
theorem rule_da3237635d9a_17 (e) :
    evaluate check_da3237635d9a_17 e = .opposed ↔ Violated check_da3237635d9a_17 e :=
  conflict_iff _ _
example : tests check_da3237635d9a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十四条（节选）　涉及共用部位的，应当提供经共用人同意的证明材料；
分句条件义务
-/
def check_6d2f56e34b06_14 : Branch := ⟨.d, "涉及共用部位的", "", "提供经共用人同意的证明材料", ""⟩
theorem rule_6d2f56e34b06_14 (e) :
    evaluate check_6d2f56e34b06_14 e = .opposed ↔ Violated check_6d2f56e34b06_14 e :=
  conflict_iff _ _
example : tests check_6d2f56e34b06_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十六条（节选）　工程结束后，房屋使用安全责任人应当组织设计、施工等单位进行竣工验收，并将验收结果报告区房屋安全行政主管部门。
条件下的两项义务
-/
def check_6d2f56e34b06_16 : Branch := ⟨.dd, "工程结束后", "房屋使用安全责任人", "组织设计、施工等单位进行竣工验收", "将验收结果报告区房屋安全行政主管部门"⟩
theorem rule_6d2f56e34b06_16 (e) :
    evaluate check_6d2f56e34b06_16 e = .opposed ↔ Violated check_6d2f56e34b06_16 e :=
  conflict_iff _ _
example : tests check_6d2f56e34b06_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第二十七条（节选）　经鉴定为危险房屋的，房屋安全鉴定单位应当及时将鉴定报告告知房屋使用安全责任人，并报送房屋所在地的区房屋安全行政主管部门。
条件下的两项义务
-/
def check_6d2f56e34b06_27 : Branch := ⟨.dd, "经鉴定为危险房屋的", "房屋安全鉴定单位", "及时将鉴定报告告知房屋使用安全责任人", "报送房屋所在地的区房屋安全行政主管部门"⟩
theorem rule_6d2f56e34b06_27 (e) :
    evaluate check_6d2f56e34b06_27 e = .opposed ↔ Violated check_6d2f56e34b06_27 e :=
  conflict_iff _ _
example : tests check_6d2f56e34b06_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第四十四条（节选）　幕墙使用期满十年的，应当在期满后半年内进行安全性能检查和评估，且以后每三年检查和评估一次。
分句条件义务
-/
def check_6d2f56e34b06_44 : Branch := ⟨.d, "幕墙使用期满十年的", "", "在期满后半年内进行安全性能检查和评估，且以后每三年检查和评估一次", ""⟩
theorem rule_6d2f56e34b06_44 (e) :
    evaluate check_6d2f56e34b06_44 e = .opposed ↔ Violated check_6d2f56e34b06_44 e :=
  conflict_iff _ _
example : tests check_6d2f56e34b06_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第四十六条（节选）　被监督检查单位和个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_6c0d80ebec7c_46 : Branch := ⟨.db, "", "被监督检查单位和个人", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_6c0d80ebec7c_46 (e) :
    evaluate check_6c0d80ebec7c_46 e = .opposed ↔ Violated check_6c0d80ebec7c_46 e :=
  conflict_iff _ _
example : tests check_6c0d80ebec7c_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十四条（节选）　对其中属于违法行为的，应当及时告知行政执法部门，并协助调查。
条件下的两项义务
-/
def check_df0d94c62513_44 : Branch := ⟨.dd, "对其中属于违法行为的", "", "及时告知行政执法部门", "协助调查"⟩
theorem rule_df0d94c62513_44 (e) :
    evaluate check_df0d94c62513_44 e = .opposed ↔ Violated check_df0d94c62513_44 e :=
  conflict_iff _ _
example : tests check_df0d94c62513_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第九条（节选）　从事南京风光一日游业务的，应当具备旅行社经营资格，并报市旅游管理部门备案。
条件下的两项义务
-/
def check_8467310cf4b0_9 : Branch := ⟨.dd, "从事南京风光一日游业务的", "", "具备旅行社经营资格", "报市旅游管理部门备案"⟩
theorem rule_8467310cf4b0_9 (e) :
    evaluate check_8467310cf4b0_9 e = .opposed ↔ Violated check_8467310cf4b0_9 e :=
  conflict_iff _ _
example : tests check_8467310cf4b0_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第二十二条（节选）　旅游景区、景点经营者应当执行国家价格法律、法规，不得强制旅游者购买套票。
义务与禁止
-/
def check_8467310cf4b0_22 : Branch := ⟨.db, "", "旅游景区、景点经营者", "执行国家价格法律、法规", "强制旅游者购买套票"⟩
theorem rule_8467310cf4b0_22 (e) :
    evaluate check_8467310cf4b0_22 e = .opposed ↔ Violated check_8467310cf4b0_22 e :=
  conflict_iff _ _
example : tests check_8467310cf4b0_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第二十三条（节选）　相关旅游区域发生自然灾害、疾病流行或者其他可能危及旅游者人身和财产安全情形的，市旅游行政主管部门应当依据有关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息。
分句条件义务
-/
def check_f4392cc579cb_23 : Branch := ⟨.d, "相关旅游区域发生自然灾害、疾病流行或者其他可能危及旅游者人身和财产安全情形的", "市旅游行政主管部门", "依据有关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息", ""⟩
theorem rule_f4392cc579cb_23 (e) :
    evaluate check_f4392cc579cb_23 e = .opposed ↔ Violated check_f4392cc579cb_23 e :=
  conflict_iff _ _
example : tests check_f4392cc579cb_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第二十八条（节选）　网络交易平台为旅游经营者提供交易服务的，应当核实旅游经营者的营业执照和业务经营许可证等信息；
分句条件义务
-/
def check_f4392cc579cb_28 : Branch := ⟨.d, "网络交易平台为旅游经营者提供交易服务的", "", "核实旅游经营者的营业执照和业务经营许可证等信息", ""⟩
theorem rule_f4392cc579cb_28 (e) :
    evaluate check_f4392cc579cb_28 e = .opposed ↔ Violated check_f4392cc579cb_28 e :=
  conflict_iff _ _
example : tests check_f4392cc579cb_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第五十八条（节选）　任何单位和个人发现弃婴（儿）、被拐卖未成年人、流浪未成年人的，应当及时向公安机关报案，不得自行收留或者处置。
条件下的义务与禁止
-/
def check_5e2eff7eb2ce_58 : Branch := ⟨.db, "任何单位和个人发现弃婴（儿）、被拐卖未成年人、流浪未成年人的", "", "及时向公安机关报案", "自行收留或者处置"⟩
theorem rule_5e2eff7eb2ce_58 (e) :
    evaluate check_5e2eff7eb2ce_58 e = .opposed ↔ Violated check_5e2eff7eb2ce_58 e :=
  conflict_iff _ _
example : tests check_5e2eff7eb2ce_58 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十条（节选）　儿童福利机构接收弃婴（儿）、被拐卖未成年人后，应当在媒体上发布寻亲公告，公告期六十日。
分句条件义务
-/
def check_5e2eff7eb2ce_60 : Branch := ⟨.d, "儿童福利机构接收弃婴（儿）、被拐卖未成年人后", "", "在媒体上发布寻亲公告，公告期六十日", ""⟩
theorem rule_5e2eff7eb2ce_60 (e) :
    evaluate check_5e2eff7eb2ce_60 e = .opposed ↔ Violated check_5e2eff7eb2ce_60 e :=
  conflict_iff _ _
example : tests check_5e2eff7eb2ce_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十五条（节选）　任何人在利用地方国家档案馆保存的档案时，不得涂改、伪造、损毁、丢失档案；
分句条件禁止
-/
def check_9e9aaedc9ae2_25 : Branch := ⟨.b, "任何人在利用地方国家档案馆保存的档案时", "", "涂改、伪造、损毁、丢失档案", ""⟩
theorem rule_9e9aaedc9ae2_25 (e) :
    evaluate check_9e9aaedc9ae2_25 e = .opposed ↔ Violated check_9e9aaedc9ae2_25 e :=
  conflict_iff _ _
example : tests check_9e9aaedc9ae2_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十一条（节选）　当地人民政府或者森林消防指挥部接到报告后，必须立即组织扑救，并逐级上报。
条件下的两项义务
-/
def check_70f6535ed6b5_21 : Branch := ⟨.dd, "当地人民政府或者森林消防指挥部接到报告后", "", "立即组织扑救", "逐级上报"⟩
theorem rule_70f6535ed6b5_21 (e) :
    evaluate check_70f6535ed6b5_21 e = .opposed ↔ Violated check_70f6535ed6b5_21 e :=
  conflict_iff _ _
example : tests check_70f6535ed6b5_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三条（节选）　任何组织和个人不得歧视残疾人，不得侵害残疾人的公民权利和人格尊严。
两项禁止
-/
def check_b6dd69a2af10_3 : Branch := ⟨.bb, "", "任何组织和个人", "歧视残疾人", "侵害残疾人的公民权利和人格尊严"⟩
theorem rule_b6dd69a2af10_3 (e) :
    evaluate check_b6dd69a2af10_3 e = .opposed ↔ Violated check_b6dd69a2af10_3 e :=
  conflict_iff _ _
example : tests check_b6dd69a2af10_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十二条（节选）　用人单位应当为残疾职工提供适合其身体状况的劳动条件和劳动保护，不得在招用、转正、晋级、职称评定、培训进修、劳动报酬、生活福利、休息休假、社会保险等方面歧视残疾职工。
义务与禁止
-/
def check_b6dd69a2af10_32 : Branch := ⟨.db, "", "用人单位", "为残疾职工提供适合其身体状况的劳动条件和劳动保护", "在招用、转正、晋级、职称评定、培训进修、劳动报酬、生活福利、休息休假、社会保险等方面歧视残疾职工"⟩
theorem rule_b6dd69a2af10_32 (e) :
    evaluate check_b6dd69a2af10_32 e = .opposed ↔ Violated check_b6dd69a2af10_32 e :=
  conflict_iff _ _
example : tests check_b6dd69a2af10_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十条（节选）　对具备可再生能源利用、工业余热利用以及集中供热等条件的民用建筑工程项目进行可行性研究时，应当对能源利用条件进行评估，并根据评估报告在工程设计中确定能源利用方式。
条件下的两项义务
-/
def check_4ac63fd6c002_10 : Branch := ⟨.dd, "对具备可再生能源利用、工业余热利用以及集中供热等条件的民用建筑工程项目进行可行性研究时", "", "对能源利用条件进行评估", "根据评估报告在工程设计中确定能源利用方式"⟩
theorem rule_4ac63fd6c002_10 (e) :
    evaluate check_4ac63fd6c002_10 e = .opposed ↔ Violated check_4ac63fd6c002_10 e :=
  conflict_iff _ _
example : tests check_4ac63fd6c002_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第十八条（节选）　水库管理单位应当严格执行水库汛期调度运用计划，不得擅自超限蓄水。
义务与禁止
-/
def check_92795730f937_18 : Branch := ⟨.db, "", "水库管理单位", "严格执行水库汛期调度运用计划", "擅自超限蓄水"⟩
theorem rule_92795730f937_18 (e) :
    evaluate check_92795730f937_18 e = .opposed ↔ Violated check_92795730f937_18 e :=
  conflict_iff _ _
example : tests check_92795730f937_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第三十九条（节选）　发现重大安全隐患时，应当按照有关规定报告。
分句条件义务
-/
def check_92795730f937_39 : Branch := ⟨.d, "发现重大安全隐患时", "", "按照有关规定报告", ""⟩
theorem rule_92795730f937_39 (e) :
    evaluate check_92795730f937_39 e = .opposed ↔ Violated check_92795730f937_39 e :=
  conflict_iff _ _
example : tests check_92795730f937_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三十二条（节选）　出现地面沉降、塌陷等地质环境灾害时，水务主管部门或者规划和自然资源主管部门应当按照职责，要求有关单位停止开采地下水。
分句条件义务
-/
def check_ef787242ea2c_32 : Branch := ⟨.d, "出现地面沉降、塌陷等地质环境灾害时", "水务主管部门或者规划和自然资源主管部门", "按照职责，要求有关单位停止开采地下水", ""⟩
theorem rule_ef787242ea2c_32 (e) :
    evaluate check_ef787242ea2c_32 e = .opposed ↔ Violated check_ef787242ea2c_32 e :=
  conflict_iff _ _
example : tests check_ef787242ea2c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三十五条（节选）　改变地貌、损坏植被或者损害水土保持设施的，应当恢复原状或者赔偿；
分句条件义务
-/
def check_ef787242ea2c_35 : Branch := ⟨.d, "改变地貌、损坏植被或者损害水土保持设施的", "", "恢复原状或者赔偿", ""⟩
theorem rule_ef787242ea2c_35 (e) :
    evaluate check_ef787242ea2c_35 e = .opposed ↔ Violated check_ef787242ea2c_35 e :=
  conflict_iff _ _
example : tests check_ef787242ea2c_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十二条（节选）　市有关行政主管部门编制相关专项规划涉及汤山旅游资源的，应当与汤山旅游资源保护规划相协调，并征求江宁区人民政府意见。
条件下的两项义务
-/
def check_4e05b612cca1_12 : Branch := ⟨.dd, "市有关行政主管部门编制相关专项规划涉及汤山旅游资源的", "", "与汤山旅游资源保护规划相协调", "征求江宁区人民政府意见"⟩
theorem rule_4e05b612cca1_12 (e) :
    evaluate check_4e05b612cca1_12 e = .opposed ↔ Violated check_4e05b612cca1_12 e :=
  conflict_iff _ _
example : tests check_4e05b612cca1_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第十九条（节选）　任何单位和个人应当对所知悉的流动人口信息依法予以保密，不得违法披露、提供或者使用。
义务与禁止
-/
def check_7554387f4172_19 : Branch := ⟨.db, "", "任何单位和个人", "对所知悉的流动人口信息依法予以保密", "违法披露、提供或者使用"⟩
theorem rule_7554387f4172_19 (e) :
    evaluate check_7554387f4172_19 e = .opposed ↔ Violated check_7554387f4172_19 e :=
  conflict_iff _ _
example : tests check_7554387f4172_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十七条（节选）　确需改变用途的，应当征得有关部门和消防救援机构的同意。
分句条件义务
-/
def check_46663b52e1c9_27 : Branch := ⟨.d, "确需改变用途的", "", "征得有关部门和消防救援机构的同意", ""⟩
theorem rule_46663b52e1c9_27 (e) :
    evaluate check_46663b52e1c9_27 e = .opposed ↔ Violated check_46663b52e1c9_27 e :=
  conflict_iff _ _
example : tests check_46663b52e1c9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十三条（节选）　既有建筑改造利用适用现行国家工程建设消防技术标准存在空间、结构等客观条件限制的，应当符合省有关部门制定的消防技术要点，并不得低于原建造、改造时的国家工程建设消防技术标准；
条件下的义务与禁止
-/
def check_46663b52e1c9_33 : Branch := ⟨.db, "既有建筑改造利用适用现行国家工程建设消防技术标准存在空间、结构等客观条件限制的", "", "符合省有关部门制定的消防技术要点", "低于原建造、改造时的国家工程建设消防技术标准"⟩
theorem rule_46663b52e1c9_33 (e) :
    evaluate check_46663b52e1c9_33 e = .opposed ↔ Violated check_46663b52e1c9_33 e :=
  conflict_iff _ _
example : tests check_46663b52e1c9_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第二十六条（节选）　水质受污染达不到渔业水质标准的，应当限期治理；
分句条件义务
-/
def check_1e05d82c6c55_26 : Branch := ⟨.d, "水质受污染达不到渔业水质标准的", "", "限期治理", ""⟩
theorem rule_1e05d82c6c55_26 (e) :
    evaluate check_1e05d82c6c55_26 e = .opposed ↔ Violated check_1e05d82c6c55_26 e :=
  conflict_iff _ _
example : tests check_1e05d82c6c55_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第三十二条（节选）　渔业水域遭受突发性污染时，渔业行政主管部门应当按照规定权限及时发布水产品安全信息，采取在规定的区域和期限内禁捕水产品等应急处置措施。
分句条件义务
-/
def check_1e05d82c6c55_32 : Branch := ⟨.d, "渔业水域遭受突发性污染时", "渔业行政主管部门", "按照规定权限及时发布水产品安全信息，采取在规定的区域和期限内禁捕水产品等应急处置措施", ""⟩
theorem rule_1e05d82c6c55_32 (e) :
    evaluate check_1e05d82c6c55_32 e = .opposed ↔ Violated check_1e05d82c6c55_32 e :=
  conflict_iff _ _
example : tests check_1e05d82c6c55_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第十二条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当严格执行湿地保护规划，不得违反规划批准建设项目或者从事其他开发建设活动。
义务与禁止
-/
def check_917950f65257_12 : Branch := ⟨.db, "", "市、区人民政府和江北新区管理机构及其有关部门", "严格执行湿地保护规划", "违反规划批准建设项目或者从事其他开发建设活动"⟩
theorem rule_917950f65257_12 (e) :
    evaluate check_917950f65257_12 e = .opposed ↔ Violated check_917950f65257_12 e :=
  conflict_iff _ _
example : tests check_917950f65257_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十四条（节选）　确需引进的，应当进行科学评估，并依法取得批准。
条件下的两项义务
-/
def check_917950f65257_34 : Branch := ⟨.dd, "确需引进的", "", "进行科学评估", "依法取得批准"⟩
theorem rule_917950f65257_34 (e) :
    evaluate check_917950f65257_34 e = .opposed ↔ Violated check_917950f65257_34 e :=
  conflict_iff _ _
example : tests check_917950f65257_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二十五条（节选）　燃气燃烧器具、燃气泄漏报警器和燃气泄漏安全保护装置及其附属设施生产单位、销售单位在本市提供安装维修服务的，应当配备相应的安装维修人员负责售后安装维修服务，并在本市首次开展业务前将售后安装维修服务基础信息书面告知燃气主管部门。
条件下的两项义务
-/
def check_13a148e8e314_25 : Branch := ⟨.dd, "燃气燃烧器具、燃气泄漏报警器和燃气泄漏安全保护装置及其附属设施生产单位、销售单位在本市提供安装维修服务的", "", "配备相应的安装维修人员负责售后安装维修服务", "在本市首次开展业务前将售后安装维修服务基础信息书面告知燃气主管部门"⟩
theorem rule_13a148e8e314_25 (e) :
    evaluate check_13a148e8e314_25 e = .opposed ↔ Violated check_13a148e8e314_25 e :=
  conflict_iff _ _
example : tests check_13a148e8e314_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第三十四条（节选）　燃气经营者或者有关部门接到事故或者事故隐患报告后，应当立即处理，不得推诿。
条件下的义务与禁止
-/
def check_13a148e8e314_34 : Branch := ⟨.db, "燃气经营者或者有关部门接到事故或者事故隐患报告后", "", "立即处理", "推诿"⟩
theorem rule_13a148e8e314_34 (e) :
    evaluate check_13a148e8e314_34 e = .opposed ↔ Violated check_13a148e8e314_34 e :=
  conflict_iff _ _
example : tests check_13a148e8e314_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十四条（节选）　已有的生活垃圾分类收集设施不符合标准和规范的，应当逐步予以改造；
分句条件义务
-/
def check_ed9d801dc2e4_14 : Branch := ⟨.d, "已有的生活垃圾分类收集设施不符合标准和规范的", "", "逐步予以改造", ""⟩
theorem rule_ed9d801dc2e4_14 (e) :
    evaluate check_ed9d801dc2e4_14 e = .opposed ↔ Violated check_ed9d801dc2e4_14 e :=
  conflict_iff _ _
example : tests check_ed9d801dc2e4_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十五条（节选）　申请人违反承诺的，相关部门应当依法对审批服务决定作出撤销等处理，并将该申请人列为失信主体。
条件下的两项义务
-/
def check_515e0fb155dc_45 : Branch := ⟨.dd, "申请人违反承诺的", "相关部门", "依法对审批服务决定作出撤销等处理", "将该申请人列为失信主体"⟩
theorem rule_515e0fb155dc_45 (e) :
    evaluate check_515e0fb155dc_45 e = .opposed ↔ Violated check_515e0fb155dc_45 e :=
  conflict_iff _ _
example : tests check_515e0fb155dc_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第五十四条（节选）　查询他人非公开信息的，应当提供本人有效身份证件和被查询人的书面授权材料，并按照约定的用途使用。
条件下的两项义务
-/
def check_515e0fb155dc_54 : Branch := ⟨.dd, "查询他人非公开信息的", "", "提供本人有效身份证件和被查询人的书面授权材料", "按照约定的用途使用"⟩
theorem rule_515e0fb155dc_54 (e) :
    evaluate check_515e0fb155dc_54 e = .opposed ↔ Violated check_515e0fb155dc_54 e :=
  conflict_iff _ _
example : tests check_515e0fb155dc_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十二条（节选）　任何组织和个人不得利用网络从事危害国家安全、扰乱社会秩序、侵害他人合法权益等活动，不得制造、散布、传播政治谣言。
两项禁止
-/
def check_5567adcc145b_12 : Branch := ⟨.bb, "", "任何组织和个人", "利用网络从事危害国家安全、扰乱社会秩序、侵害他人合法权益等活动", "制造、散布、传播政治谣言"⟩
theorem rule_5567adcc145b_12 (e) :
    evaluate check_5567adcc145b_12 e = .opposed ↔ Violated check_5567adcc145b_12 e :=
  conflict_iff _ _
example : tests check_5567adcc145b_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十二条（节选）　对平安建设、公共安全保障落实不到位或者存在重大安全风险隐患的，本级人民政府或者上级人民政府有关部门应当对其挂牌督办。
分句条件义务
-/
def check_5567adcc145b_62 : Branch := ⟨.d, "对平安建设、公共安全保障落实不到位或者存在重大安全风险隐患的", "本级人民政府或者上级人民政府有关部门", "对其挂牌督办", ""⟩
theorem rule_5567adcc145b_62 (e) :
    evaluate check_5567adcc145b_62 e = .opposed ↔ Violated check_5567adcc145b_62 e :=
  conflict_iff _ _
example : tests check_5567adcc145b_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十条（节选）　桥梁、隧道建设前，应当征询管线产权、管理单位意见，并预留管线所需要的空间。
条件下的两项义务
-/
def check_6713cf1183f8_10 : Branch := ⟨.dd, "桥梁、隧道建设前", "", "征询管线产权、管理单位意见", "预留管线所需要的空间"⟩
theorem rule_6713cf1183f8_10 (e) :
    evaluate check_6713cf1183f8_10 e = .opposed ↔ Violated check_6713cf1183f8_10 e :=
  conflict_iff _ _
example : tests check_6713cf1183f8_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十四条（节选）　属于江北新区直管区、共建区范围的，应当报经江北新区管理机构批准。
分句条件义务
-/
def check_6713cf1183f8_14 : Branch := ⟨.d, "属于江北新区直管区、共建区范围的", "", "报经江北新区管理机构批准", ""⟩
theorem rule_6713cf1183f8_14 (e) :
    evaluate check_6713cf1183f8_14 e = .opposed ↔ Violated check_6713cf1183f8_14 e :=
  conflict_iff _ _
example : tests check_6713cf1183f8_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第二十八条（节选）　与建（构）筑物、道路或者其他主体工程一并建设的，应当一并办理施工许可手续。
分句条件义务
-/
def check_6713cf1183f8_28 : Branch := ⟨.d, "与建（构）筑物、道路或者其他主体工程一并建设的", "", "一并办理施工许可手续", ""⟩
theorem rule_6713cf1183f8_28 (e) :
    evaluate check_6713cf1183f8_28 e = .opposed ↔ Violated check_6713cf1183f8_28 e :=
  conflict_iff _ _
example : tests check_6713cf1183f8_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第十条（节选）　市有关部门编制专项规划涉及景区的，应当与景区规划相协调，并征求浦口区人民政府意见。
条件下的两项义务
-/
def check_f727755933b9_10 : Branch := ⟨.dd, "市有关部门编制专项规划涉及景区的", "", "与景区规划相协调", "征求浦口区人民政府意见"⟩
theorem rule_f727755933b9_10 (e) :
    evaluate check_f727755933b9_10 e = .opposed ↔ Violated check_f727755933b9_10 e :=
  conflict_iff _ _
example : tests check_f727755933b9_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第八条（节选）　市航道规划确需修改的，应当符合水运功能定位、综合交通运输体系发展的要求，并按照原审批程序报经批准。
条件下的两项义务
-/
def check_24d951f38b16_8 : Branch := ⟨.dd, "市航道规划确需修改的", "", "符合水运功能定位、综合交通运输体系发展的要求", "按照原审批程序报经批准"⟩
theorem rule_24d951f38b16_8 (e) :
    evaluate check_24d951f38b16_8 e = .opposed ↔ Violated check_24d951f38b16_8 e :=
  conflict_iff _ _
example : tests check_24d951f38b16_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十六条（节选）　整治河道涉及航道的，应当兼顾航运的需要，并事先征求航道管理机构的意见。
条件下的两项义务
-/
def check_24d951f38b16_16 : Branch := ⟨.dd, "整治河道涉及航道的", "", "兼顾航运的需要", "事先征求航道管理机构的意见"⟩
theorem rule_24d951f38b16_16 (e) :
    evaluate check_24d951f38b16_16 e = .opposed ↔ Violated check_24d951f38b16_16 e :=
  conflict_iff _ _
example : tests check_24d951f38b16_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十一条（节选）　因工程建设需要在航道上临时设置堤坝、围堰、护桩、沉箱和墩台等碍航设施的，建设单位或者施工单位应当在施工作业前，与航道管理机构签订航道使用和清除障碍合同。
分句条件义务
-/
def check_24d951f38b16_31 : Branch := ⟨.d, "因工程建设需要在航道上临时设置堤坝、围堰、护桩、沉箱和墩台等碍航设施的", "建设单位或者施工单位", "在施工作业前，与航道管理机构签订航道使用和清除障碍合同", ""⟩
theorem rule_24d951f38b16_31 (e) :
    evaluate check_24d951f38b16_31 e = .opposed ↔ Violated check_24d951f38b16_31 e :=
  conflict_iff _ _
example : tests check_24d951f38b16_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十三条（节选）　损坏驳岸、护坡等航道设施的，应当按照规定予以修复或者赔偿；
分句条件义务
-/
def check_24d951f38b16_33 : Branch := ⟨.d, "损坏驳岸、护坡等航道设施的", "", "按照规定予以修复或者赔偿", ""⟩
theorem rule_24d951f38b16_33 (e) :
    evaluate check_24d951f38b16_33 e = .opposed ↔ Violated check_24d951f38b16_33 e :=
  conflict_iff _ _
example : tests check_24d951f38b16_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第四十二条（节选）　交通运输行政主管部门及其航道管理机构工作人员在实施监督检查时，有关单位和个人应当配合，不得阻挠。
条件下的义务与禁止
-/
def check_24d951f38b16_42 : Branch := ⟨.db, "交通运输行政主管部门及其航道管理机构工作人员在实施监督检查时", "有关单位和个人", "配合", "阻挠"⟩
theorem rule_24d951f38b16_42 (e) :
    evaluate check_24d951f38b16_42 e = .opposed ↔ Violated check_24d951f38b16_42 e :=
  conflict_iff _ _
example : tests check_24d951f38b16_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十八条（节选）　符合法律、法规规定的撤销或者吊销情形的，市交通运输行政主管部门应当依据相关法律、法规的有关规定撤销或者吊销网约车驾驶员证、网约车运输证。
分句条件义务
-/
def check_e3b6f3942ad4_28 : Branch := ⟨.d, "符合法律、法规规定的撤销或者吊销情形的", "市交通运输行政主管部门", "依据相关法律、法规的有关规定撤销或者吊销网约车驾驶员证、网约车运输证", ""⟩
theorem rule_e3b6f3942ad4_28 (e) :
    evaluate check_e3b6f3942ad4_28 e = .opposed ↔ Violated check_e3b6f3942ad4_28 e :=
  conflict_iff _ _
example : tests check_e3b6f3942ad4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第四十一条（节选）　行人横过道路时，应当走人行横道或者过街设施，不得跨越道路隔离设施或者在车行道内停留、嬉闹。
条件下的义务与禁止
-/
def check_e3b6f3942ad4_41 : Branch := ⟨.db, "行人横过道路时", "", "走人行横道或者过街设施", "跨越道路隔离设施或者在车行道内停留、嬉闹"⟩
theorem rule_e3b6f3942ad4_41 (e) :
    evaluate check_e3b6f3942ad4_41 e = .opposed ↔ Violated check_e3b6f3942ad4_41 e :=
  conflict_iff _ _
example : tests check_e3b6f3942ad4_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第四十九条（节选）　医疗机构应当及时救治道路交通事故受伤人员，不得因抢救费用未及时支付而拖延救治。
义务与禁止
-/
def check_e3b6f3942ad4_49 : Branch := ⟨.db, "", "医疗机构", "及时救治道路交通事故受伤人员", "因抢救费用未及时支付而拖延救治"⟩
theorem rule_e3b6f3942ad4_49 (e) :
    evaluate check_e3b6f3942ad4_49 e = .opposed ↔ Violated check_e3b6f3942ad4_49 e :=
  conflict_iff _ _
example : tests check_e3b6f3942ad4_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十四条（节选）　登记机构应当及时办理，不得以任何理由拒绝或者拖延。
义务与禁止
-/
def check_54df3155a453_14 : Branch := ⟨.db, "", "登记机构", "及时办理", "以任何理由拒绝或者拖延"⟩
theorem rule_54df3155a453_14 (e) :
    evaluate check_54df3155a453_14 e = .opposed ↔ Violated check_54df3155a453_14 e :=
  conflict_iff _ _
example : tests check_54df3155a453_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十二条（节选）　业主委员会作出决策前，应当在住宅区显著位置公示七日，征求业主意见。
分句条件义务
-/
def check_263f170233a2_12 : Branch := ⟨.d, "业主委员会作出决策前", "", "在住宅区显著位置公示七日，征求业主意见", ""⟩
theorem rule_263f170233a2_12 (e) :
    evaluate check_263f170233a2_12 e = .opposed ↔ Violated check_263f170233a2_12 e :=
  conflict_iff _ _
example : tests check_263f170233a2_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十一条（节选）　经营快递业务的企业从业人员在提供快递服务时，应当穿着具有企业专用标识的服装，并佩戴工号牌。
条件下的两项义务
-/
def check_263f170233a2_21 : Branch := ⟨.dd, "经营快递业务的企业从业人员在提供快递服务时", "", "穿着具有企业专用标识的服装", "佩戴工号牌"⟩
theorem rule_263f170233a2_21 (e) :
    evaluate check_263f170233a2_21 e = .opposed ↔ Violated check_263f170233a2_21 e :=
  conflict_iff _ _
example : tests check_263f170233a2_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十七条（节选）　邮政企业、快递企业应当确保用户信息安全，不得出售或者泄露服务过程中知悉的用户信息。
义务与禁止
-/
def check_263f170233a2_37 : Branch := ⟨.db, "", "邮政企业、快递企业", "确保用户信息安全", "出售或者泄露服务过程中知悉的用户信息"⟩
theorem rule_263f170233a2_37 (e) :
    evaluate check_263f170233a2_37 e = .opposed ↔ Violated check_263f170233a2_37 e :=
  conflict_iff _ _
example : tests check_263f170233a2_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第四十条（节选）　遇到重大服务阻断时，邮政企业、快递企业应当及时告知用户，并向市邮政管理部门和其他有关部门报告。
条件下的两项义务
-/
def check_263f170233a2_40 : Branch := ⟨.dd, "遇到重大服务阻断时", "邮政企业、快递企业", "及时告知用户", "向市邮政管理部门和其他有关部门报告"⟩
theorem rule_263f170233a2_40 (e) :
    evaluate check_263f170233a2_40 e = .opposed ↔ Violated check_263f170233a2_40 e :=
  conflict_iff _ _
example : tests check_263f170233a2_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十一条（节选）　临时占用长江岸线范围内水域或者使用土地的，应当依法向有审批权限的行政主管部门申请办理审批手续，明确占用或者使用的期限、范围、用途、方式、恢复措施等内容。
分句条件义务
-/
def check_44474dc3f795_21 : Branch := ⟨.d, "临时占用长江岸线范围内水域或者使用土地的", "", "依法向有审批权限的行政主管部门申请办理审批手续，明确占用或者使用的期限、范围、用途、方式、恢复措施等内容", ""⟩
theorem rule_44474dc3f795_21 (e) :
    evaluate check_44474dc3f795_21 e = .opposed ↔ Violated check_44474dc3f795_21 e :=
  conflict_iff _ _
example : tests check_44474dc3f795_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第九条（节选）　确需变更的，应当按照原批准程序报请批准。
分句条件义务
-/
def check_0bd80b8b2bd0_9 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序报请批准", ""⟩
theorem rule_0bd80b8b2bd0_9 (e) :
    evaluate check_0bd80b8b2bd0_9 e = .opposed ↔ Violated check_0bd80b8b2bd0_9 e :=
  conflict_iff _ _
example : tests check_0bd80b8b2bd0_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十四条（节选）　验收不合格的，运营管理单位应当在市交通运输行政主管部门规定期限内进行养护维修。
分句条件义务
-/
def check_0bd80b8b2bd0_24 : Branch := ⟨.d, "验收不合格的", "运营管理单位", "在市交通运输行政主管部门规定期限内进行养护维修", ""⟩
theorem rule_0bd80b8b2bd0_24 (e) :
    evaluate check_0bd80b8b2bd0_24 e = .opposed ↔ Violated check_0bd80b8b2bd0_24 e :=
  conflict_iff _ _
example : tests check_0bd80b8b2bd0_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十一条（节选）　车辆载运不可解体物品超过长江桥梁隧道限制标准确需驶上（入）长江桥梁隧道的，应当经市交通运输行政主管部门批准，并按照要求采取有效防护措施；
条件下的两项义务
-/
def check_0bd80b8b2bd0_31 : Branch := ⟨.dd, "车辆载运不可解体物品超过长江桥梁隧道限制标准确需驶上（入）长江桥梁隧道的", "", "经市交通运输行政主管部门批准", "按照要求采取有效防护措施"⟩
theorem rule_0bd80b8b2bd0_31 (e) :
    evaluate check_0bd80b8b2bd0_31 e = .opposed ↔ Violated check_0bd80b8b2bd0_31 e :=
  conflict_iff _ _
example : tests check_0bd80b8b2bd0_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第四十九条（节选）　交通运输、公安、水务等行政主管部门依法在长江桥梁隧道及其安全保护区进行监督检查时，有关单位和个人应当予以配合，不得阻挠。
条件下的义务与禁止
-/
def check_0bd80b8b2bd0_49 : Branch := ⟨.db, "交通运输、公安、水务等行政主管部门依法在长江桥梁隧道及其安全保护区进行监督检查时", "有关单位和个人", "予以配合", "阻挠"⟩
theorem rule_0bd80b8b2bd0_49 (e) :
    evaluate check_0bd80b8b2bd0_49 e = .opposed ↔ Violated check_0bd80b8b2bd0_49 e :=
  conflict_iff _ _
example : tests check_0bd80b8b2bd0_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第七条（节选）　管理堤段尚未划定的，市、区人民政府应当及时划定；
分句条件义务
-/
def check_4a06e3ccb353_7 : Branch := ⟨.d, "管理堤段尚未划定的", "市、区人民政府", "及时划定", ""⟩
theorem rule_4a06e3ccb353_7 (e) :
    evaluate check_4a06e3ccb353_7 e = .opposed ↔ Violated check_4a06e3ccb353_7 e :=
  conflict_iff _ _
example : tests check_4a06e3ccb353_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十六条（节选）　建设跨堤、穿堤、临堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施的，应当符合防洪标准、岸线规划、航运要求和其他技术要求，不得危及防洪堤安全、影响河势稳定、妨碍行洪畅通；
条件下的义务与禁止
-/
def check_4a06e3ccb353_16 : Branch := ⟨.db, "建设跨堤、穿堤、临堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施的", "", "符合防洪标准、岸线规划、航运要求和其他技术要求", "危及防洪堤安全、影响河势稳定、妨碍行洪畅通"⟩
theorem rule_4a06e3ccb353_16 (e) :
    evaluate check_4a06e3ccb353_16 e = .opposed ↔ Violated check_4a06e3ccb353_16 e :=
  conflict_iff _ _
example : tests check_4a06e3ccb353_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十八条（节选）　在防洪堤管理范围内建设工程设施的，应当接受水行政主管部门的监督检查，并如实提供有关情况和资料。
条件下的两项义务
-/
def check_4a06e3ccb353_18 : Branch := ⟨.dd, "在防洪堤管理范围内建设工程设施的", "", "接受水行政主管部门的监督检查", "如实提供有关情况和资料"⟩
theorem rule_4a06e3ccb353_18 (e) :
    evaluate check_4a06e3ccb353_18 e = .opposed ↔ Violated check_4a06e3ccb353_18 e :=
  conflict_iff _ _
example : tests check_4a06e3ccb353_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十条（节选）　造成损坏的，应当负责修复；
分句条件义务
-/
def check_4a06e3ccb353_20 : Branch := ⟨.d, "造成损坏的", "", "负责修复", ""⟩
theorem rule_4a06e3ccb353_20 (e) :
    evaluate check_4a06e3ccb353_20 e = .opposed ↔ Violated check_4a06e3ccb353_20 e :=
  conflict_iff _ _
example : tests check_4a06e3ccb353_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十八条（节选）　市急救中心、急救网络医院、急救站（点）因故停业、中断提供院前医疗急救服务的，应当至少于停业、中断服务前两个月向市卫生健康行政主管部门报告；
分句条件义务
-/
def check_fffddb5d76b9_18 : Branch := ⟨.d, "市急救中心、急救网络医院、急救站（点）因故停业、中断提供院前医疗急救服务的", "", "至少于停业、中断服务前两个月向市卫生健康行政主管部门报告", ""⟩
theorem rule_fffddb5d76b9_18 (e) :
    evaluate check_fffddb5d76b9_18 e = .opposed ↔ Violated check_fffddb5d76b9_18 e :=
  conflict_iff _ _
example : tests check_fffddb5d76b9_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十条（节选）　患者被送至医疗机构后，急救人员应当及时与接诊医生、护士交接患者病情、初步诊疗和用药情况等信息，并按照规定填写、保存病情交接单。
条件下的两项义务
-/
def check_fffddb5d76b9_30 : Branch := ⟨.dd, "患者被送至医疗机构后", "急救人员", "及时与接诊医生、护士交接患者病情、初步诊疗和用药情况等信息", "按照规定填写、保存病情交接单"⟩
theorem rule_fffddb5d76b9_30 (e) :
    evaluate check_fffddb5d76b9_30 e = .opposed ↔ Violated check_fffddb5d76b9_30 e :=
  conflict_iff _ _
example : tests check_fffddb5d76b9_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十九条（节选）　未经同意擅自进行的，陵园管理机构应当劝阻并制止；
分句条件义务
-/
def check_3cadbf8f573a_19 : Branch := ⟨.d, "未经同意擅自进行的", "陵园管理机构", "劝阻并制止", ""⟩
theorem rule_3cadbf8f573a_19 (e) :
    evaluate check_3cadbf8f573a_19 e = .opposed ↔ Violated check_3cadbf8f573a_19 e :=
  conflict_iff _ _
example : tests check_3cadbf8f573a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第三十条（节选）　保护单位、代表性传承人被举报或者被发现不履行义务的，文化行政主管部门应当及时组织评估；
分句条件义务
-/
def check_d17ffa001aa2_30 : Branch := ⟨.d, "保护单位、代表性传承人被举报或者被发现不履行义务的", "文化行政主管部门", "及时组织评估", ""⟩
theorem rule_d17ffa001aa2_30 (e) :
    evaluate check_d17ffa001aa2_30 e = .opposed ↔ Violated check_d17ffa001aa2_30 e :=
  conflict_iff _ _
example : tests check_d17ffa001aa2_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
