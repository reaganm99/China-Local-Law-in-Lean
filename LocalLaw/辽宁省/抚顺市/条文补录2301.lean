import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第九条（节选）　企业、工商户经营高危险性体育项目的，应当在工商行政管理部门依法办理相关登记手续后，向县级以上体育主管部门申请行政许可，并依法接受体育主管部门的监督检查。
并列依据核对
-/
def check_cb23beb2c0ac_9 : Rule := ⟨"企业、工商户经营高危险性体育项目的，", "在工商行政管理部门依法办理相关登记手续后，向县级以上体育主管部门申请行政许可", .legalBasis "依法", "接受体育主管部门的监督检查"⟩
theorem rule_cb23beb2c0ac_9 (e : Evidence) :
    review check_cb23beb2c0ac_9 e = .met ↔ fulfilled check_cb23beb2c0ac_9 e :=
  met_iff check_cb23beb2c0ac_9 e
example : tests check_cb23beb2c0ac_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十三条（节选）　经营者对可能危及消费者人身安全的体育经营项目，应当就其安全要求、设施的使用做出说明，设立醒目的警示标志，并采取有效措施防止危害发生。
并列行为核对
-/
def check_cb23beb2c0ac_13 : Rule := ⟨"经营者对可能危及消费者人身安全的体育经营项目，", "就其安全要求、设施的使用做出说明，设立醒目的警示标志", .none, "采取有效措施防止危害发生"⟩
theorem rule_cb23beb2c0ac_13 (e : Evidence) :
    review check_cb23beb2c0ac_13 e = .met ↔ fulfilled check_cb23beb2c0ac_13 e :=
  met_iff check_cb23beb2c0ac_13 e
example : tests check_cb23beb2c0ac_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_b5313527971d_36 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_b5313527971d_36 (e : Evidence) :
    review check_b5313527971d_36 e = .met ↔ fulfilled check_b5313527971d_36 e :=
  met_iff check_b5313527971d_36 e
example : tests check_b5313527971d_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第八条（节选）　生态环境主管部门和其他依法行使噪声监督管理权的部门，应当设置噪声污染举报电话、电子邮箱，并向社会公布，
并列公开核对
-/
def check_eddb072bf372_8 : Rule := ⟨"生态环境主管部门和其他依法行使噪声监督管理权的部门，", "设置噪声污染举报电话、电子邮箱", .audience "向社会", "公布"⟩
theorem rule_eddb072bf372_8 (e : Evidence) :
    review check_eddb072bf372_8 e = .met ↔ fulfilled check_eddb072bf372_8 e :=
  met_iff check_eddb072bf372_8 e
example : tests check_eddb072bf372_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第三条（节选）　城市供水应当优先保证城市生活用水，并保障城市发展用水的需要。
并列行为核对
-/
def check_80292d0d0b18_3 : Rule := ⟨"城市供水", "优先保证城市生活用水", .none, "保障城市发展用水的需要"⟩
theorem rule_80292d0d0b18_3 (e : Evidence) :
    review check_80292d0d0b18_3 e = .met ↔ fulfilled check_80292d0d0b18_3 e :=
  met_iff check_80292d0d0b18_3 e
example : tests check_80292d0d0b18_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十四条（节选）　自建供水工程管道及其附属设施需与城市公共供水管网连接的，应当经供水企业同意，报市城市供水、用水行政主管部门和卫生行政主管部门批准，并在管道连接处采取必要的防护措施。
并列行为核对
-/
def check_80292d0d0b18_14 : Rule := ⟨"自建供水工程管道及其附属设施需与城市公共供水管网连接的，", "经供水企业同意，报市城市供水、用水行政主管部门和卫生行政主管部门批准", .none, "在管道连接处采取必要的防护措施"⟩
theorem rule_80292d0d0b18_14 (e : Evidence) :
    review check_80292d0d0b18_14 e = .met ↔ fulfilled check_80292d0d0b18_14 e :=
  met_iff check_80292d0d0b18_14 e
example : tests check_80292d0d0b18_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十四条（节选）　工程竣工后应当在规定期限内拆除临时建筑物、构筑物，并清理平整场地。
并列行为核对
-/
def check_f03b27fc5762_14 : Rule := ⟨"工程竣工后", "在规定期限内拆除临时建筑物、构筑物", .none, "清理平整场地"⟩
theorem rule_f03b27fc5762_14 (e : Evidence) :
    review check_f03b27fc5762_14 e = .met ↔ fulfilled check_f03b27fc5762_14 e :=
  met_iff check_f03b27fc5762_14 e
example : tests check_f03b27fc5762_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十七条（节选）　集贸市场应当按照规定的时间、地点和范围经营，并保持环境整洁和经营设施的完好。
并列行为核对
-/
def check_f03b27fc5762_17 : Rule := ⟨"集贸市场", "按照规定的时间、地点和范围经营", .none, "保持环境整洁和经营设施的完好"⟩
theorem rule_f03b27fc5762_17 (e : Evidence) :
    review check_f03b27fc5762_17 e = .met ↔ fulfilled check_f03b27fc5762_17 e :=
  met_iff check_f03b27fc5762_17 e
example : tests check_f03b27fc5762_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十条（节选）　生活垃圾和生产经营产生的垃圾，应当按照规定的时间、地点、方式倾倒，并逐步实行分类收集。
并列行为核对
-/
def check_06e405dce61d_20 : Rule := ⟨"生活垃圾和生产经营产生的垃圾，", "按照规定的时间、地点、方式倾倒", .none, "逐步实行分类收集"⟩
theorem rule_06e405dce61d_20 (e : Evidence) :
    review check_06e405dce61d_20 e = .met ↔ fulfilled check_06e405dce61d_20 e :=
  met_iff check_06e405dce61d_20 e
example : tests check_06e405dce61d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十三条（节选）　排放建筑垃圾、自管住宅的生活垃圾和生产经营中产生的垃圾应当到区环境卫生行政管理部门办理手续，并按照指定的地点排放。
并列行为核对
-/
def check_06e405dce61d_23 : Rule := ⟨"排放建筑垃圾、自管住宅的生活垃圾和生产经营中产生的垃圾", "到区环境卫生行政管理部门办理手续", .none, "按照指定的地点排放"⟩
theorem rule_06e405dce61d_23 (e : Evidence) :
    review check_06e405dce61d_23 e = .met ↔ fulfilled check_06e405dce61d_23 e :=
  met_iff check_06e405dce61d_23 e
example : tests check_06e405dce61d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十条（节选）　承担城市道路设计、施工的单位，应当具有相应的资质等级，并按照资质等级承担相应的城市道路的设计、施工任务。
并列行为核对
-/
def check_2a502540e6cd_10 : Rule := ⟨"承担城市道路设计、施工的单位，", "具有相应的资质等级", .none, "按照资质等级承担相应的城市道路的设计、施工任务"⟩
theorem rule_2a502540e6cd_10 (e : Evidence) :
    review check_2a502540e6cd_10 e = .met ↔ fulfilled check_2a502540e6cd_10 e :=
  met_iff check_2a502540e6cd_10 e
example : tests check_2a502540e6cd_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十六条（节选）　城市道路养护、维修的施工单位应当严格执行城市道路养护、维修的有关技术规范，确保养护、维修工程质量，并在规定期限内修复竣工。
并列行为核对
-/
def check_2a502540e6cd_16 : Rule := ⟨"城市道路养护、维修的施工单位", "严格执行城市道路养护、维修的有关技术规范，确保养护、维修工程质量", .none, "在规定期限内修复竣工"⟩
theorem rule_2a502540e6cd_16 (e : Evidence) :
    review check_2a502540e6cd_16 e = .met ↔ fulfilled check_2a502540e6cd_16 e :=
  met_iff check_2a502540e6cd_16 e
example : tests check_2a502540e6cd_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第八条（节选）　矿山应当实施分区作业，并按照国家和省有关规定实施矿山生态环境保护与恢复治理，
并列行为核对
-/
def check_b6e44c453ae2_8 : Rule := ⟨"矿山", "实施分区作业", .none, "按照国家和省有关规定实施矿山生态环境保护与恢复治理"⟩
theorem rule_b6e44c453ae2_8 (e : Evidence) :
    review check_b6e44c453ae2_8 e = .met ↔ fulfilled check_b6e44c453ae2_8 e :=
  met_iff check_b6e44c453ae2_8 e
example : tests check_b6e44c453ae2_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十二条（节选）　志愿服务经费、物质应当专项用于志愿服务事项，按资助捐赠者意愿依法发放、使用并向其通报有关情况，
并列行为核对
-/
def check_50f6d1ab0b4c_22 : Rule := ⟨"志愿服务经费、物质", "专项用于志愿服务事项，按资助捐赠者意愿依法发放、使用", .none, "向其通报有关情况"⟩
theorem rule_50f6d1ab0b4c_22 (e : Evidence) :
    review check_50f6d1ab0b4c_22 e = .met ↔ fulfilled check_50f6d1ab0b4c_22 e :=
  met_iff check_50f6d1ab0b4c_22 e
example : tests check_50f6d1ab0b4c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第八条（节选）　在技术交易活动中，出让方必须是所提供技术的合法拥有者，并保证其所提供技术的真实性；
并列行为核对
-/
def check_c890c1d4b3fe_8 : Rule := ⟨"在技术交易活动中，出让方", "是所提供技术的合法拥有者", .none, "保证其所提供技术的真实性"⟩
theorem rule_c890c1d4b3fe_8 (e : Evidence) :
    review check_c890c1d4b3fe_8 e = .met ↔ fulfilled check_c890c1d4b3fe_8 e :=
  met_iff check_c890c1d4b3fe_8 e
example : tests check_c890c1d4b3fe_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十二条（节选）　排水户应当安装水质自动监测装置，并确保正常运行。
并列行为核对
-/
def check_dab99ad0a425_22 : Rule := ⟨"排水户", "安装水质自动监测装置", .none, "确保正常运行"⟩
theorem rule_dab99ad0a425_22 (e : Evidence) :
    review check_dab99ad0a425_22 e = .met ↔ fulfilled check_dab99ad0a425_22 e :=
  met_iff check_dab99ad0a425_22 e
example : tests check_dab99ad0a425_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十条（节选）　经依法批准开山采石的，应当采取有利于水土保持的生产工艺，提高石材利用率，并设立弃渣场，
并列行为核对
-/
def check_6a6006ead327_10 : Rule := ⟨"经依法批准开山采石的，", "采取有利于水土保持的生产工艺，提高石材利用率", .none, "设立弃渣场"⟩
theorem rule_6a6006ead327_10 (e : Evidence) :
    review check_6a6006ead327_10 e = .met ↔ fulfilled check_6a6006ead327_10 e :=
  met_iff check_6a6006ead327_10 e
example : tests check_6a6006ead327_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第六条（节选）　河道整治规划，应当服从流域综合规划，并符合城市总体规划。
并列行为核对
-/
def check_7bc2d5dfc859_6 : Rule := ⟨"河道整治规划，", "服从流域综合规划", .none, "符合城市总体规划"⟩
theorem rule_7bc2d5dfc859_6 (e : Evidence) :
    review check_7bc2d5dfc859_6 e = .met ↔ fulfilled check_7bc2d5dfc859_6 e :=
  met_iff check_7bc2d5dfc859_6 e
example : tests check_7bc2d5dfc859_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十条（节选）　水行政主管部门对河道整治的重点工程项目，应当通过公开招标确定施工单位，对工程质量进行监督、检查并组织验收。
并列行为核对
-/
def check_7bc2d5dfc859_10 : Rule := ⟨"水行政主管部门对河道整治的重点工程项目，", "通过公开招标确定施工单位，对工程质量进行监督、检查", .none, "组织验收"⟩
theorem rule_7bc2d5dfc859_10 (e : Evidence) :
    review check_7bc2d5dfc859_10 e = .met ↔ fulfilled check_7bc2d5dfc859_10 e :=
  met_iff check_7bc2d5dfc859_10 e
example : tests check_7bc2d5dfc859_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十条（节选）　业主委员会任期届满60日前，应当组织召开业主大会会议完成换届选举，并告知物业所在地的街道办事处、乡镇人民政府。
并列行为核对
-/
def check_59f22f234ef8_20 : Rule := ⟨"业主委员会任期届满60日前，", "组织召开业主大会会议完成换届选举", .none, "告知物业所在地的街道办事处、乡镇人民政府"⟩
theorem rule_59f22f234ef8_20 (e : Evidence) :
    review check_59f22f234ef8_20 e = .met ↔ fulfilled check_59f22f234ef8_20 e :=
  met_iff check_59f22f234ef8_20 e
example : tests check_59f22f234ef8_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十四条（节选）　建设单位在房屋交付时，应当向购房人提供住宅质量保证书和住宅使用说明书，并按照国家规定的保修期限和保修范围，
并列行为核对
-/
def check_59f22f234ef8_34 : Rule := ⟨"建设单位在房屋交付时，", "向购房人提供住宅质量保证书和住宅使用说明书", .none, "按照国家规定的保修期限和保修范围"⟩
theorem rule_59f22f234ef8_34 (e : Evidence) :
    review check_59f22f234ef8_34 e = .met ↔ fulfilled check_59f22f234ef8_34 e :=
  met_iff check_59f22f234ef8_34 e
example : tests check_59f22f234ef8_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十六条（节选）　市、县（区）人民政府应当加快厨余垃圾集中处理设施建设，提高处理能力，并按照集中与分散处理相结合的原则，
并列行为核对
-/
def check_5bd3e7a2b4f3_26 : Rule := ⟨"市、县（区）人民政府", "加快厨余垃圾集中处理设施建设，提高处理能力", .none, "按照集中与分散处理相结合的原则"⟩
theorem rule_5bd3e7a2b4f3_26 (e : Evidence) :
    review check_5bd3e7a2b4f3_26 e = .met ↔ fulfilled check_5bd3e7a2b4f3_26 e :=
  met_iff check_5bd3e7a2b4f3_26 e
example : tests check_5bd3e7a2b4f3_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第九条（节选）　在本市行政区域内从事矿产资源开采的，应当依法办理登记手续，取得采矿许可证，并委托具有相应资质的单位编制矿山地质环境保护与综合治理方案，
并列行为核对
-/
def check_c77d50ab62f6_9 : Rule := ⟨"在本市行政区域内从事矿产资源开采的，", "依法办理登记手续，取得采矿许可证", .none, "委托具有相应资质的单位编制矿山地质环境保护与综合治理方案"⟩
theorem rule_c77d50ab62f6_9 (e : Evidence) :
    review check_c77d50ab62f6_9 e = .met ↔ fulfilled check_c77d50ab62f6_9 e :=
  met_iff check_c77d50ab62f6_9 e
example : tests check_c77d50ab62f6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二十一条（节选）　具有节能检验测试资格的单位，应当按照市节能主管部门下达的节能检验测试计划进行节能检验测试，持证上岗并严格执行检验测试技术规程和有关技术标准。
并列行为核对
-/
def check_8cf206011961_21 : Rule := ⟨"具有节能检验测试资格的单位，", "按照市节能主管部门下达的节能检验测试计划进行节能检验测试，持证上岗", .none, "严格执行检验测试技术规程和有关技术标准"⟩
theorem rule_8cf206011961_21 (e : Evidence) :
    review check_8cf206011961_21 e = .met ↔ fulfilled check_8cf206011961_21 e :=
  met_iff check_8cf206011961_21 e
example : tests check_8cf206011961_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第十八条（节选）　执收单位对罚没物品应当填写省财政部门印制的罚没物品清单，并建立登记、核收、保管、交接、注销制度。
并列行为核对
-/
def check_4b58b5f2d0f0_18 : Rule := ⟨"执收单位对罚没物品", "填写省财政部门印制的罚没物品清单", .none, "建立登记、核收、保管、交接、注销制度"⟩
theorem rule_4b58b5f2d0f0_18 (e : Evidence) :
    review check_4b58b5f2d0f0_18 e = .met ↔ fulfilled check_4b58b5f2d0f0_18 e :=
  met_iff check_4b58b5f2d0f0_18 e
example : tests check_4b58b5f2d0f0_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
