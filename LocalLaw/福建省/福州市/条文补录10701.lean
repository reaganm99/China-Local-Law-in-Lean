import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第十三条（节选）　政府采购应当在同等条件下优先选择具有自主专利技术的产品。
主语或事项与履行记录
-/
def check_d30c9db2523d_13 : Rule :=
  ⟨"政府采购", .subject, "应当在同等条件下优先选择具有自主专利技术的产品"⟩
theorem rule_d30c9db2523d_13 (e : Evidence) :
    review check_d30c9db2523d_13 e = .supports ↔ e.scope check_d30c9db2523d_13.lead = .yes ∧
      e.subject check_d30c9db2523d_13.lead = .yes ∧ frameMatches check_d30c9db2523d_13 e = .yes ∧ e.excepted = .no ∧
      found check_d30c9db2523d_13 e true = true ∧ found check_d30c9db2523d_13 e false = false :=
  support_iff check_d30c9db2523d_13 e
example : tests check_d30c9db2523d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十八条（节选）　财政经济委员会或者计划和预算审查委员会进行审查时，有关部门负责人应当到会，听取意见，回答询问。
办理场合与履行记录
-/
def check_89354d4785b3_38 : Rule :=
  ⟨"财政经济委员会或者计划和预算审查委员会进行审查时，有关部门负责人", .event, "应当到会，听取意见，回答询问"⟩
theorem rule_89354d4785b3_38 (e : Evidence) :
    review check_89354d4785b3_38 e = .supports ↔ e.scope check_89354d4785b3_38.lead = .yes ∧
      e.subject check_89354d4785b3_38.lead = .yes ∧ frameMatches check_89354d4785b3_38 e = .yes ∧ e.excepted = .no ∧
      found check_89354d4785b3_38 e true = true ∧ found check_89354d4785b3_38 e false = false :=
  support_iff check_89354d4785b3_38 e
example : tests check_89354d4785b3_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十一条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_89354d4785b3_61 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_89354d4785b3_61 (e : Evidence) :
    review check_89354d4785b3_61 e = .supports ↔ e.scope check_89354d4785b3_61.lead = .yes ∧
      e.subject check_89354d4785b3_61.lead = .yes ∧ frameMatches check_89354d4785b3_61 e = .yes ∧ e.excepted = .no ∧
      found check_89354d4785b3_61 e true = true ∧ found check_89354d4785b3_61 e false = false :=
  support_iff check_89354d4785b3_61 e
example : tests check_89354d4785b3_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第四条（节选）　中学、小学、幼儿园的设置规模，应当按照规划技术规范，根据所居住的适龄儿童、少年数量和分布状况合理确定。
主语或事项与履行记录
-/
def check_1979440c2432_4 : Rule :=
  ⟨"中学、小学、幼儿园的设置规模，", .subject, "应当按照规划技术规范，根据所居住的适龄儿童、少年数量和分布状况合理确定"⟩
theorem rule_1979440c2432_4 (e : Evidence) :
    review check_1979440c2432_4 e = .supports ↔ e.scope check_1979440c2432_4.lead = .yes ∧
      e.subject check_1979440c2432_4.lead = .yes ∧ frameMatches check_1979440c2432_4 e = .yes ∧ e.excepted = .no ∧
      found check_1979440c2432_4 e true = true ∧ found check_1979440c2432_4 e false = false :=
  support_iff check_1979440c2432_4 e
example : tests check_1979440c2432_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十条（节选）　民办学校的校名应当表明其所在行政区域、办学层次、类别或者特色。
主语或事项与履行记录
-/
def check_03b79c1e8901_10 : Rule :=
  ⟨"民办学校的校名", .subject, "应当表明其所在行政区域、办学层次、类别或者特色"⟩
theorem rule_03b79c1e8901_10 (e : Evidence) :
    review check_03b79c1e8901_10 e = .supports ↔ e.scope check_03b79c1e8901_10.lead = .yes ∧
      e.subject check_03b79c1e8901_10.lead = .yes ∧ frameMatches check_03b79c1e8901_10 e = .yes ∧ e.excepted = .no ∧
      found check_03b79c1e8901_10 e true = true ∧ found check_03b79c1e8901_10 e false = false :=
  support_iff check_03b79c1e8901_10 e
example : tests check_03b79c1e8901_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第三条（节选）　园林绿化的规划和建设，应当坚持科学规划、合理布局、生态优先、植护并重，实行绿化建设与城市建设、环境治理相结合，普遍绿化与重点提高相结合的原则。
主语或事项与履行记录
-/
def check_29311054c9b5_3 : Rule :=
  ⟨"园林绿化的规划和建设，", .subject, "应当坚持科学规划、合理布局、生态优先、植护并重，实行绿化建设与城市建设、环境治理相结合，普遍绿化与重点提高相结合的原则"⟩
theorem rule_29311054c9b5_3 (e : Evidence) :
    review check_29311054c9b5_3 e = .supports ↔ e.scope check_29311054c9b5_3.lead = .yes ∧
      e.subject check_29311054c9b5_3.lead = .yes ∧ frameMatches check_29311054c9b5_3 e = .yes ∧ e.excepted = .no ∧
      found check_29311054c9b5_3 e true = true ∧ found check_29311054c9b5_3 e false = false :=
  support_iff check_29311054c9b5_3 e
example : tests check_29311054c9b5_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十条（节选）　开发利用温泉，必须因地制宜，采用合理工艺，提高凿井质量，采取保温措施，提高温泉利用价值。
主语或事项与履行记录
-/
def check_dd06532b5e90_10 : Rule :=
  ⟨"开发利用温泉，", .subject, "必须因地制宜，采用合理工艺，提高凿井质量，采取保温措施，提高温泉利用价值"⟩
theorem rule_dd06532b5e90_10 (e : Evidence) :
    review check_dd06532b5e90_10 e = .supports ↔ e.scope check_dd06532b5e90_10.lead = .yes ∧
      e.subject check_dd06532b5e90_10.lead = .yes ∧ frameMatches check_dd06532b5e90_10 e = .yes ∧ e.excepted = .no ∧
      found check_dd06532b5e90_10 e true = true ∧ found check_dd06532b5e90_10 e false = false :=
  support_iff check_dd06532b5e90_10 e
example : tests check_dd06532b5e90_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三十一条（节选）　城市公共供水管道和与其连接的用户自建户外管道及其附属设施，应当经供水企业查验合格后移交统一管理。
主语或事项与履行记录
-/
def check_d57f67a8d2c5_31 : Rule :=
  ⟨"城市公共供水管道和与其连接的用户自建户外管道及其附属设施，", .subject, "应当经供水企业查验合格后移交统一管理"⟩
theorem rule_d57f67a8d2c5_31 (e : Evidence) :
    review check_d57f67a8d2c5_31 e = .supports ↔ e.scope check_d57f67a8d2c5_31.lead = .yes ∧
      e.subject check_d57f67a8d2c5_31.lead = .yes ∧ frameMatches check_d57f67a8d2c5_31 e = .yes ∧ e.excepted = .no ∧
      found check_d57f67a8d2c5_31 e true = true ∧ found check_d57f67a8d2c5_31 e false = false :=
  support_iff check_d57f67a8d2c5_31 e
example : tests check_d57f67a8d2c5_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十四条（节选）　自建的起公共排水作用的排水设施，应当允许相邻排水户接入使用，接入的排水户应承担相应的建设费用。
主语或事项与履行记录
-/
def check_148c18c0bd02_14 : Rule :=
  ⟨"自建的起公共排水作用的排水设施，", .subject, "应当允许相邻排水户接入使用，接入的排水户应承担相应的建设费用"⟩
theorem rule_148c18c0bd02_14 (e : Evidence) :
    review check_148c18c0bd02_14 e = .supports ↔ e.scope check_148c18c0bd02_14.lead = .yes ∧
      e.subject check_148c18c0bd02_14.lead = .yes ∧ frameMatches check_148c18c0bd02_14 e = .yes ∧ e.excepted = .no ∧
      found check_148c18c0bd02_14 e true = true ∧ found check_148c18c0bd02_14 e false = false :=
  support_iff check_148c18c0bd02_14 e
example : tests check_148c18c0bd02_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第九条（节选）　船舶应当守听国际遇险、安全和呼叫频道，保持通信畅通。
主语或事项与履行记录
-/
def check_229fb5a4feb6_9 : Rule :=
  ⟨"船舶", .subject, "应当守听国际遇险、安全和呼叫频道，保持通信畅通"⟩
theorem rule_229fb5a4feb6_9 (e : Evidence) :
    review check_229fb5a4feb6_9 e = .supports ↔ e.scope check_229fb5a4feb6_9.lead = .yes ∧
      e.subject check_229fb5a4feb6_9.lead = .yes ∧ frameMatches check_229fb5a4feb6_9 e = .yes ∧ e.excepted = .no ∧
      found check_229fb5a4feb6_9 e true = true ∧ found check_229fb5a4feb6_9 e false = false :=
  support_iff check_229fb5a4feb6_9 e
example : tests check_229fb5a4feb6_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三条（节选）　生活垃圾应当分类投放、分类收集、分类运输、分类处置。
主语或事项与履行记录
-/
def check_f7489d76a3d3_3 : Rule :=
  ⟨"生活垃圾", .subject, "应当分类投放、分类收集、分类运输、分类处置"⟩
theorem rule_f7489d76a3d3_3 (e : Evidence) :
    review check_f7489d76a3d3_3 e = .supports ↔ e.scope check_f7489d76a3d3_3.lead = .yes ∧
      e.subject check_f7489d76a3d3_3.lead = .yes ∧ frameMatches check_f7489d76a3d3_3 e = .yes ∧ e.excepted = .no ∧
      found check_f7489d76a3d3_3 e true = true ∧ found check_f7489d76a3d3_3 e false = false :=
  support_iff check_f7489d76a3d3_3 e
example : tests check_f7489d76a3d3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十三条（节选）　本市开展文明单位、文明社区、文明校园、文明村镇、文明家庭等精神文明创建活动以及卫生单位、卫生社区（村）等卫生创建活动，应当将生活垃圾源头减量、分类的情况纳入评选标准。
主语或事项与履行记录
-/
def check_f7489d76a3d3_43 : Rule :=
  ⟨"本市开展文明单位、文明社区、文明校园、文明村镇、文明家庭等精神文明创建活动以及卫生单位、卫生社区（村）等卫生创建活动，", .subject, "应当将生活垃圾源头减量、分类的情况纳入评选标准"⟩
theorem rule_f7489d76a3d3_43 (e : Evidence) :
    review check_f7489d76a3d3_43 e = .supports ↔ e.scope check_f7489d76a3d3_43.lead = .yes ∧
      e.subject check_f7489d76a3d3_43.lead = .yes ∧ frameMatches check_f7489d76a3d3_43 e = .yes ∧ e.excepted = .no ∧
      found check_f7489d76a3d3_43 e true = true ∧ found check_f7489d76a3d3_43 e false = false :=
  support_iff check_f7489d76a3d3_43 e
example : tests check_f7489d76a3d3_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十一条（节选）　各单位报送的统计资料，必须经本单位领导人或者统计负责人审核签署。
主语或事项与履行记录
-/
def check_92a800910462_11 : Rule :=
  ⟨"各单位报送的统计资料，", .subject, "必须经本单位领导人或者统计负责人审核签署"⟩
theorem rule_92a800910462_11 (e : Evidence) :
    review check_92a800910462_11 e = .supports ↔ e.scope check_92a800910462_11.lead = .yes ∧
      e.subject check_92a800910462_11.lead = .yes ∧ frameMatches check_92a800910462_11 e = .yes ∧ e.excepted = .no ∧
      found check_92a800910462_11 e true = true ∧ found check_92a800910462_11 e false = false :=
  support_iff check_92a800910462_11 e
example : tests check_92a800910462_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第九条（节选）　市开放大学应当整合老年数字教育资源，建立老年数字教育服务平台，开展线上老年教育活动。
主语或事项与履行记录
-/
def check_d7bf4fdee09a_9 : Rule :=
  ⟨"市开放大学", .subject, "应当整合老年数字教育资源，建立老年数字教育服务平台，开展线上老年教育活动"⟩
theorem rule_d7bf4fdee09a_9 (e : Evidence) :
    review check_d7bf4fdee09a_9 e = .supports ↔ e.scope check_d7bf4fdee09a_9.lead = .yes ∧
      e.subject check_d7bf4fdee09a_9.lead = .yes ∧ frameMatches check_d7bf4fdee09a_9 e = .yes ∧ e.excepted = .no ∧
      found check_d7bf4fdee09a_9 e true = true ∧ found check_d7bf4fdee09a_9 e false = false :=
  support_iff check_d7bf4fdee09a_9 e
example : tests check_d7bf4fdee09a_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第二十七条（节选）　风景名胜区的地形、地貌、水体等自然景观应当严格保护。
主语或事项与履行记录
-/
def check_f0449ff03fe0_27 : Rule :=
  ⟨"风景名胜区的地形、地貌、水体等自然景观", .subject, "应当严格保护"⟩
theorem rule_f0449ff03fe0_27 (e : Evidence) :
    review check_f0449ff03fe0_27 e = .supports ↔ e.scope check_f0449ff03fe0_27.lead = .yes ∧
      e.subject check_f0449ff03fe0_27.lead = .yes ∧ frameMatches check_f0449ff03fe0_27 e = .yes ∧ e.excepted = .no ∧
      found check_f0449ff03fe0_27 e true = true ∧ found check_f0449ff03fe0_27 e false = false :=
  support_iff check_f0449ff03fe0_27 e
example : tests check_f0449ff03fe0_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十八条（节选）　在第十七条规定范围外，在机场净空保护区域内施放、系留距离地面高度超过100米的升空物体，必须经当地空中交通管理部门批准。
主语或事项与履行记录
-/
def check_e74110da441e_18 : Rule :=
  ⟨"在第十七条规定范围外，在机场净空保护区域内施放、系留距离地面高度超过100米的升空物体，", .subject, "必须经当地空中交通管理部门批准"⟩
theorem rule_e74110da441e_18 (e : Evidence) :
    review check_e74110da441e_18 e = .supports ↔ e.scope check_e74110da441e_18.lead = .yes ∧
      e.subject check_e74110da441e_18.lead = .yes ∧ frameMatches check_e74110da441e_18 e = .yes ∧ e.excepted = .no ∧
      found check_e74110da441e_18 e true = true ∧ found check_e74110da441e_18 e false = false :=
  support_iff check_e74110da441e_18 e
example : tests check_e74110da441e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
