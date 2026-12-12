import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六条（节选）　市、区县、镇（街道）总工会、产业工会应当支持、指导和帮助本区域、本行业的企业工会组织职工依法参与企业民主管理，并对企业民主管理工作进行监督。
并列行为核对
-/
def check_450c1c9ee4cc_6 : Rule := ⟨"市、区县、镇（街道）总工会、产业工会", "支持、指导和帮助本区域、本行业的企业工会组织职工依法参与企业民主管理", .none, "对企业民主管理工作进行监督"⟩
theorem rule_450c1c9ee4cc_6 (e : Evidence) :
    review check_450c1c9ee4cc_6 e = .met ↔ fulfilled check_450c1c9ee4cc_6 e :=
  met_iff check_450c1c9ee4cc_6 e
example : tests check_450c1c9ee4cc_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十四条（节选）　市、区县人民政府应当根据国土绿化规划制定年度实施计划,并组织实施。
并列行为核对
-/
def check_4eb250060ce2_14 : Rule := ⟨"市、区县人民政府", "根据国土绿化规划制定年度实施计划,", .none, "组织实施"⟩
theorem rule_4eb250060ce2_14 (e : Evidence) :
    review check_4eb250060ce2_14 e = .met ↔ fulfilled check_4eb250060ce2_14 e :=
  met_iff check_4eb250060ce2_14 e
example : tests check_4eb250060ce2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十八条（节选）　市、区县人民政府应当建立义务植树基地,实行义务植树登记制度,并定期对义务植树完成情况进行检查验收。
并列时效核对
-/
def check_4eb250060ce2_28 : Rule := ⟨"市、区县人民政府", "建立义务植树基地,实行义务植树登记制度,", .timing "定期", "对义务植树完成情况进行检查验收"⟩
theorem rule_4eb250060ce2_28 (e : Evidence) :
    review check_4eb250060ce2_28 e = .met ↔ fulfilled check_4eb250060ce2_28 e :=
  met_iff check_4eb250060ce2_28 e
example : tests check_4eb250060ce2_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第十二条（节选）　市、县、镇人民政府应当每二年组织规划编制单位、有关部门和专家分别对城市、县城、镇总体规划的实施情况进行评估，并采取论证会、听证会等方式征求公众意见，
并列行为核对
-/
def check_06f1855bafa6_12 : Rule := ⟨"市、县、镇人民政府", "每二年组织规划编制单位、有关部门和专家分别对城市、县城、镇总体规划的实施情况进行评估", .none, "采取论证会、听证会等方式征求公众意见"⟩
theorem rule_06f1855bafa6_12 (e : Evidence) :
    review check_06f1855bafa6_12 e = .met ↔ fulfilled check_06f1855bafa6_12 e :=
  met_iff check_06f1855bafa6_12 e
example : tests check_06f1855bafa6_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第二十条（节选）　附着地面建筑进行地下工程建设，应当随地面建筑一并向城乡规划主管部门申请办理有关规划许可。
并列行为核对
-/
def check_06f1855bafa6_20 : Rule := ⟨"附着地面建筑进行地下工程建设，", "随地面建筑一", .none, "向城乡规划主管部门申请办理有关规划许可"⟩
theorem rule_06f1855bafa6_20 (e : Evidence) :
    review check_06f1855bafa6_20 e = .met ↔ fulfilled check_06f1855bafa6_20 e :=
  met_iff check_06f1855bafa6_20 e
example : tests check_06f1855bafa6_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四十二条（节选）　12345政务服务便民热线受理有关居家养老服务的投诉举报，民政、卫生健康、市场监管等有关部门应当按照各自职责核实处理，并将处理情况告知投诉人、举报人。
并列行为核对
-/
def check_027ede070cb1_42 : Rule := ⟨"12345政务服务便民热线受理有关居家养老服务的投诉举报，民政、卫生健康、市场监管等有关部门", "按照各自职责核实处理", .none, "将处理情况告知投诉人、举报人"⟩
theorem rule_027ede070cb1_42 (e : Evidence) :
    review check_027ede070cb1_42 e = .met ↔ fulfilled check_027ede070cb1_42 e :=
  met_iff check_027ede070cb1_42 e
example : tests check_027ede070cb1_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十六条（节选）　从事餐饮、美容美发、洗车、汽车修理等经营活动的企业、个体工商户，应当建设相应的隔油、毛发收集、沉砂等污水预处理设施，并定期清理，
并列时效核对
-/
def check_a706f4520460_26 : Rule := ⟨"从事餐饮、美容美发、洗车、汽车修理等经营活动的企业、个体工商户，", "建设相应的隔油、毛发收集、沉砂等污水预处理设施", .timing "定期", "清理"⟩
theorem rule_a706f4520460_26 (e : Evidence) :
    review check_a706f4520460_26 e = .met ↔ fulfilled check_a706f4520460_26 e :=
  met_iff check_a706f4520460_26 e
example : tests check_a706f4520460_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三十条（节选）　在本市注册的招标代理机构应当按照国家规定的条件、标准和程序组建评标专家库，建立评标专家档案，并按照国家统一的评标专家专业分类标准，
并列行为核对
-/
def check_c4f65ec0abb4_30 : Rule := ⟨"在本市注册的招标代理机构", "按照国家规定的条件、标准和程序组建评标专家库，建立评标专家档案", .none, "按照国家统一的评标专家专业分类标准"⟩
theorem rule_c4f65ec0abb4_30 (e : Evidence) :
    review check_c4f65ec0abb4_30 e = .met ↔ fulfilled check_c4f65ec0abb4_30 e :=
  met_iff check_c4f65ec0abb4_30 e
example : tests check_c4f65ec0abb4_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十条（节选）　房地产开发企业销售商品房，应当向购买人明示所售商品房的能源消耗指标、节能措施和保护要求、保温工程保修期等信息，并在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明。
并列行为核对
-/
def check_9dc7230bb69a_20 : Rule := ⟨"房地产开发企业销售商品房，", "向购买人明示所售商品房的能源消耗指标、节能措施和保护要求、保温工程保修期等信息", .none, "在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明"⟩
theorem rule_9dc7230bb69a_20 (e : Evidence) :
    review check_9dc7230bb69a_20 e = .met ↔ fulfilled check_9dc7230bb69a_20 e :=
  met_iff check_9dc7230bb69a_20 e
example : tests check_9dc7230bb69a_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十七条（节选）　水行政主管部门应当于项目开工建设前督促生产建设单位依法编制水土保持方案并取得批准手续，
并列行为核对
-/
def check_24f50eb6686a_17 : Rule := ⟨"水行政主管部门", "于项目开工建设前督促生产建设单位依法编制水土保持方案", .none, "取得批准手续"⟩
theorem rule_24f50eb6686a_17 (e : Evidence) :
    review check_24f50eb6686a_17 e = .met ↔ fulfilled check_24f50eb6686a_17 e :=
  met_iff check_24f50eb6686a_17 e
example : tests check_24f50eb6686a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十七条（节选）　已经超采的区域，应当严格限制开采，并逐步压减开采量，
并列行为核对
-/
def check_dc53312064fc_27 : Rule := ⟨"已经超采的区域，", "严格限制开采", .none, "逐步压减开采量"⟩
theorem rule_dc53312064fc_27 (e : Evidence) :
    review check_dc53312064fc_27 e = .met ↔ fulfilled check_dc53312064fc_27 e :=
  met_iff check_dc53312064fc_27 e
example : tests check_dc53312064fc_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第十一条（节选）　应当从当地烟草专卖批发企业进货，并接受烟草专卖行政主管部门的监督检查。
并列行为核对
-/
def check_15b5ac0d291c_11 : Rule := ⟨"", "从当地烟草专卖批发企业进货", .none, "接受烟草专卖行政主管部门的监督检查"⟩
theorem rule_15b5ac0d291c_11 (e : Evidence) :
    review check_15b5ac0d291c_11 e = .met ↔ fulfilled check_15b5ac0d291c_11 e :=
  met_iff check_15b5ac0d291c_11 e
example : tests check_15b5ac0d291c_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第十八条（节选）　在水库管理范围内从事开发利用活动的单位和个人，应当依法办理审批手续，并履行保障水库工程安全、维护水生态环境、服从防洪调度的义务。
并列行为核对
-/
def check_8036a5a74981_18 : Rule := ⟨"在水库管理范围内从事开发利用活动的单位和个人，", "依法办理审批手续", .none, "履行保障水库工程安全、维护水生态环境、服从防洪调度的义务"⟩
theorem rule_8036a5a74981_18 (e : Evidence) :
    review check_8036a5a74981_18 e = .met ↔ fulfilled check_8036a5a74981_18 e :=
  met_iff check_8036a5a74981_18 e
example : tests check_8036a5a74981_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十二条（节选）　市、区县人民政府应当加强陶瓷琉璃传统技艺保护传承，积极争取将本市特色陶瓷琉璃非物质文化遗产代表性项目推荐为省级以上非物质文化遗产代表性项目，鼓励和支持符合条件的陶瓷琉璃从业人员申报各级非物质文化遗产代表性项目的代表性传承人，并建立代表性传承人扶持机制。
并列行为核对
-/
def check_d51f1da6bd51_12 : Rule := ⟨"市、区县人民政府", "加强陶瓷琉璃传统技艺保护传承，积极争取将本市特色陶瓷琉璃非物质文化遗产代表性项目推荐为省级以上非物质文化遗产代表性项目，鼓励和支持符合条件的陶瓷琉璃从业人员申报各级非物质文化遗产代表性项目的代表性传承人", .none, "建立代表性传承人扶持机制"⟩
theorem rule_d51f1da6bd51_12 (e : Evidence) :
    review check_d51f1da6bd51_12 e = .met ↔ fulfilled check_d51f1da6bd51_12 e :=
  met_iff check_d51f1da6bd51_12 e
example : tests check_d51f1da6bd51_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
