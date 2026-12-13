import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第四条（节选）　各级工商、卫生、医药、商检等行政管理部门和各行业主管部门应依照有关法律、法规的规定，在各自职责范围内相互配合，做好产品质量监督工作。
单字义务词与主语或事项与履行记录
-/
def check_8eac5d407c67_4 : Rule :=
  ⟨"各级工商、卫生、医药、商检等行政管理部门和各行业主管部门", .subject, "应依照有关法律、法规的规定，在各自职责范围内相互配合，做好产品质量监督工作"⟩
theorem rule_8eac5d407c67_4 (e : Evidence) :
    review check_8eac5d407c67_4 e = .supports ↔ e.scope check_8eac5d407c67_4.lead = .yes ∧
      e.subject check_8eac5d407c67_4.lead = .yes ∧ frameMatches check_8eac5d407c67_4 e = .yes ∧ e.excepted = .no ∧
      found check_8eac5d407c67_4 e true = true ∧ found check_8eac5d407c67_4 e false = false :=
  support_iff check_8eac5d407c67_4 e
example : tests check_8eac5d407c67_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第八条（节选）　举报机构应在一个月内将复议结果告知举报人。
单字义务词与主语或事项与履行记录
-/
def check_faca61ffbb45_8 : Rule :=
  ⟨"举报机构", .subject, "应在一个月内将复议结果告知举报人"⟩
theorem rule_faca61ffbb45_8 (e : Evidence) :
    review check_faca61ffbb45_8 e = .supports ↔ e.scope check_faca61ffbb45_8.lead = .yes ∧
      e.subject check_faca61ffbb45_8.lead = .yes ∧ frameMatches check_faca61ffbb45_8 e = .yes ∧ e.excepted = .no ∧
      found check_faca61ffbb45_8 e true = true ∧ found check_faca61ffbb45_8 e false = false :=
  support_iff check_faca61ffbb45_8 e
example : tests check_faca61ffbb45_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十八条（节选）　国家机关有关部门受理的举报，应按本条例规定办理。
单字义务词与主语或事项与履行记录
-/
def check_faca61ffbb45_18 : Rule :=
  ⟨"国家机关有关部门受理的举报，", .subject, "应按本条例规定办理"⟩
theorem rule_faca61ffbb45_18 (e : Evidence) :
    review check_faca61ffbb45_18 e = .supports ↔ e.scope check_faca61ffbb45_18.lead = .yes ∧
      e.subject check_faca61ffbb45_18.lead = .yes ∧ frameMatches check_faca61ffbb45_18 e = .yes ∧ e.excepted = .no ∧
      found check_faca61ffbb45_18 e true = true ∧ found check_faca61ffbb45_18 e false = false :=
  support_iff check_faca61ffbb45_18 e
example : tests check_faca61ffbb45_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十五条（节选）　提请任命新设机构人员职务的，须同时附依法批准设立该机构的文件。
单字义务词与前件与履行记录
-/
def check_a81b6e60a31f_15 : Rule :=
  ⟨"提请任命新设机构人员职务的，", .condition, "须同时附依法批准设立该机构的文件"⟩
theorem rule_a81b6e60a31f_15 (e : Evidence) :
    review check_a81b6e60a31f_15 e = .supports ↔ e.scope check_a81b6e60a31f_15.lead = .yes ∧
      e.subject check_a81b6e60a31f_15.lead = .yes ∧ frameMatches check_a81b6e60a31f_15 e = .yes ∧ e.excepted = .no ∧
      found check_a81b6e60a31f_15 e true = true ∧ found check_a81b6e60a31f_15 e false = false :=
  support_iff check_a81b6e60a31f_15 e
example : tests check_a81b6e60a31f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第五条（节选）　台湾同胞投资者以公司、企业、其他经济组织或者个人名义投资须出具法律、法规规定的有关证明文件。
单字义务词与主语或事项与履行记录
-/
def check_96c1fcec6903_5 : Rule :=
  ⟨"台湾同胞投资者以公司、企业、其他经济组织或者个人名义投资", .subject, "须出具法律、法规规定的有关证明文件"⟩
theorem rule_96c1fcec6903_5 (e : Evidence) :
    review check_96c1fcec6903_5 e = .supports ↔ e.scope check_96c1fcec6903_5.lead = .yes ∧
      e.subject check_96c1fcec6903_5.lead = .yes ∧ frameMatches check_96c1fcec6903_5 e = .yes ∧ e.excepted = .no ∧
      found check_96c1fcec6903_5 e true = true ∧ found check_96c1fcec6903_5 e false = false :=
  support_iff check_96c1fcec6903_5 e
example : tests check_96c1fcec6903_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第十五条（节选）　开发经营企业向境外出售房屋时，应经市以上人民政府或其委托的部门批准。
单字义务词与办理场合与履行记录
-/
def check_b412aa7e86aa_15 : Rule :=
  ⟨"开发经营企业向境外出售房屋时，", .event, "应经市以上人民政府或其委托的部门批准"⟩
theorem rule_b412aa7e86aa_15 (e : Evidence) :
    review check_b412aa7e86aa_15 e = .supports ↔ e.scope check_b412aa7e86aa_15.lead = .yes ∧
      e.subject check_b412aa7e86aa_15.lead = .yes ∧ frameMatches check_b412aa7e86aa_15 e = .yes ∧ e.excepted = .no ∧
      found check_b412aa7e86aa_15 e true = true ∧ found check_b412aa7e86aa_15 e false = false :=
  support_iff check_b412aa7e86aa_15 e
example : tests check_b412aa7e86aa_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十一条（节选）　开发经营企业出售房屋时，买卖双方应签订合同，并到县以上不动产登记机构办理不动产转移登记。
单字义务词与办理场合与履行记录
-/
def check_b412aa7e86aa_21 : Rule :=
  ⟨"开发经营企业出售房屋时，买卖双方", .event, "应签订合同，并到县以上不动产登记机构办理不动产转移登记"⟩
theorem rule_b412aa7e86aa_21 (e : Evidence) :
    review check_b412aa7e86aa_21 e = .supports ↔ e.scope check_b412aa7e86aa_21.lead = .yes ∧
      e.subject check_b412aa7e86aa_21.lead = .yes ∧ frameMatches check_b412aa7e86aa_21 e = .yes ∧ e.excepted = .no ∧
      found check_b412aa7e86aa_21 e true = true ∧ found check_b412aa7e86aa_21 e false = false :=
  support_iff check_b412aa7e86aa_21 e
example : tests check_b412aa7e86aa_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第二条（节选）　在我省行政区域及我省管辖的其他海域从事气象探测、预报、服务和气象灾害防御、气候资源利用等活动，应遵守本规定。
单字义务词与主语或事项与履行记录
-/
def check_0a929c6257c0_2 : Rule :=
  ⟨"在我省行政区域及我省管辖的其他海域从事气象探测、预报、服务和气象灾害防御、气候资源利用等活动，", .subject, "应遵守本规定"⟩
theorem rule_0a929c6257c0_2 (e : Evidence) :
    review check_0a929c6257c0_2 e = .supports ↔ e.scope check_0a929c6257c0_2.lead = .yes ∧
      e.subject check_0a929c6257c0_2.lead = .yes ∧ frameMatches check_0a929c6257c0_2 e = .yes ∧ e.excepted = .no ∧
      found check_0a929c6257c0_2 e true = true ∧ found check_0a929c6257c0_2 e false = false :=
  support_iff check_0a929c6257c0_2 e
example : tests check_0a929c6257c0_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十二条（节选）　城市规划、大中型工程建设项目、农业新品种引进、气象能源开发以及非气象主管机构承担的大气环境评价等使用的气象资料，须经县级以上气象主管机构审查、鉴证。
单字义务词与主语或事项与履行记录
-/
def check_0a929c6257c0_12 : Rule :=
  ⟨"城市规划、大中型工程建设项目、农业新品种引进、气象能源开发以及非气象主管机构承担的大气环境评价等使用的气象资料，", .subject, "须经县级以上气象主管机构审查、鉴证"⟩
theorem rule_0a929c6257c0_12 (e : Evidence) :
    review check_0a929c6257c0_12 e = .supports ↔ e.scope check_0a929c6257c0_12.lead = .yes ∧
      e.subject check_0a929c6257c0_12.lead = .yes ∧ frameMatches check_0a929c6257c0_12 e = .yes ∧ e.excepted = .no ∧
      found check_0a929c6257c0_12 e true = true ∧ found check_0a929c6257c0_12 e false = false :=
  support_iff check_0a929c6257c0_12 e
example : tests check_0a929c6257c0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十二条（节选）　开通快速船航线应符合航道和堤围安全的要求，并征求航道和水行政主管部门的意见。
单字义务词与主语或事项与履行记录
-/
def check_07285a1726b2_12 : Rule :=
  ⟨"开通快速船航线", .subject, "应符合航道和堤围安全的要求，并征求航道和水行政主管部门的意见"⟩
theorem rule_07285a1726b2_12 (e : Evidence) :
    review check_07285a1726b2_12 e = .supports ↔ e.scope check_07285a1726b2_12.lead = .yes ∧
      e.subject check_07285a1726b2_12.lead = .yes ∧ frameMatches check_07285a1726b2_12 e = .yes ∧ e.excepted = .no ∧
      found check_07285a1726b2_12 e true = true ∧ found check_07285a1726b2_12 e false = false :=
  support_iff check_07285a1726b2_12 e
example : tests check_07285a1726b2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十八条（节选）　航道变化、助航标志异动和在航道上进行工程施工作业，航道部门应根据需要发布航道通告。
单字义务词与主语或事项与履行记录
-/
def check_07285a1726b2_18 : Rule :=
  ⟨"航道变化、助航标志异动和在航道上进行工程施工作业，航道部门", .subject, "应根据需要发布航道通告"⟩
theorem rule_07285a1726b2_18 (e : Evidence) :
    review check_07285a1726b2_18 e = .supports ↔ e.scope check_07285a1726b2_18.lead = .yes ∧
      e.subject check_07285a1726b2_18.lead = .yes ∧ frameMatches check_07285a1726b2_18 e = .yes ∧ e.excepted = .no ∧
      found check_07285a1726b2_18 e true = true ∧ found check_07285a1726b2_18 e false = false :=
  support_iff check_07285a1726b2_18 e
example : tests check_07285a1726b2_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十条（节选）　在通航河流上新建水利水电工程、引水灌溉工程，建设单位应保证航道和船闸所需通航流量，并事先与航道部门达成流量分配协议。
单字义务词与主语或事项与履行记录
-/
def check_07285a1726b2_20 : Rule :=
  ⟨"在通航河流上新建水利水电工程、引水灌溉工程，建设单位", .subject, "应保证航道和船闸所需通航流量，并事先与航道部门达成流量分配协议"⟩
theorem rule_07285a1726b2_20 (e : Evidence) :
    review check_07285a1726b2_20 e = .supports ↔ e.scope check_07285a1726b2_20.lead = .yes ∧
      e.subject check_07285a1726b2_20.lead = .yes ∧ frameMatches check_07285a1726b2_20 e = .yes ∧ e.excepted = .no ∧
      found check_07285a1726b2_20 e true = true ∧ found check_07285a1726b2_20 e false = false :=
  support_iff check_07285a1726b2_20 e
example : tests check_07285a1726b2_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第五条（节选）　开发区应为投资者创造良好的投资环境，物质文明建设和精神文明建设并举。
单字义务词与主语或事项与履行记录
-/
def check_9c7d64412b9d_5 : Rule :=
  ⟨"开发区", .subject, "应为投资者创造良好的投资环境，物质文明建设和精神文明建设并举"⟩
theorem rule_9c7d64412b9d_5 (e : Evidence) :
    review check_9c7d64412b9d_5 e = .supports ↔ e.scope check_9c7d64412b9d_5.lead = .yes ∧
      e.subject check_9c7d64412b9d_5.lead = .yes ∧ frameMatches check_9c7d64412b9d_5 e = .yes ∧ e.excepted = .no ∧
      found check_9c7d64412b9d_5 e true = true ∧ found check_9c7d64412b9d_5 e false = false :=
  support_iff check_9c7d64412b9d_5 e
example : tests check_9c7d64412b9d_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十九条（节选）　凡在开发区内兴办各类企业，须到开发区工商行政管理部门注册登记，领取营业执照，并到开发区税务机关办理税务登记。
单字义务词与主语或事项与履行记录
-/
def check_9c7d64412b9d_29 : Rule :=
  ⟨"凡在开发区内兴办各类企业，", .subject, "须到开发区工商行政管理部门注册登记，领取营业执照，并到开发区税务机关办理税务登记"⟩
theorem rule_9c7d64412b9d_29 (e : Evidence) :
    review check_9c7d64412b9d_29 e = .supports ↔ e.scope check_9c7d64412b9d_29.lead = .yes ∧
      e.subject check_9c7d64412b9d_29.lead = .yes ∧ frameMatches check_9c7d64412b9d_29 e = .yes ∧ e.excepted = .no ∧
      found check_9c7d64412b9d_29 e true = true ∧ found check_9c7d64412b9d_29 e false = false :=
  support_iff check_9c7d64412b9d_29 e
example : tests check_9c7d64412b9d_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
