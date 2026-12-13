import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第二十二条（节选）　公共人力资源服务机构应当免费提供下列服务：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和人才政策法规咨询；（四）对就业困难人员实施就业援助；（五）就业登记、失业登记等事务办理；（六）高等学校、中等职业学校、技工学校毕业生接收手续办理；（七）流动人员人事档案管理；（八）市、区人民政府确定的其他服务。
按项核对办理要求
-/
def check_c217686a9158_22 : Rule :=
  ⟨"公共人力资源服务机构应当免费提供下列服务：", .duty, ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和人才政策法规咨询", "对就业困难人员实施就业援助", "就业登记、失业登记等事务办理", "高等学校、中等职业学校、技工学校毕业生接收手续办理", "流动人员人事档案管理", "市、区人民政府确定的其他服务"]⟩
theorem rule_c217686a9158_22 (i : Nat) (e : Evidence) :
    review check_c217686a9158_22 i e = positive check_c217686a9158_22.mode ↔
    e.scope check_c217686a9158_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c217686a9158_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c217686a9158_22 i e
example : tests check_c217686a9158_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十一条（节选）　承办单位对代表提出的建议，应当分别按以下情况办理：（一）对所提建议已经解决或者部分解决的，明确答复代表；（二）对所提建议已经制定办理计划的，先将计划内容答复代表，该建议事项解决后，再次答复代表；（三）所提建议因条件限制或者其他原因无法解决的，在答复时作出明确的说明。
按项核对办理要求
-/
def check_17f5b6d06518_31 : Rule :=
  ⟨"承办单位对代表提出的建议，应当分别按以下情况办理：", .duty, ["对所提建议已经解决或者部分解决的，明确答复代表", "对所提建议已经制定办理计划的，先将计划内容答复代表，该建议事项解决后，再次答复代表", "所提建议因条件限制或者其他原因无法解决的，在答复时作出明确的说明"]⟩
theorem rule_17f5b6d06518_31 (i : Nat) (e : Evidence) :
    review check_17f5b6d06518_31 i e = positive check_17f5b6d06518_31.mode ↔
    e.scope check_17f5b6d06518_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17f5b6d06518_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17f5b6d06518_31 i e
example : tests check_17f5b6d06518_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十九条（节选）　人民调解委员会按照下列程序调解民间纠纷：（一）核对当事人和代理人身份；（二）由当事人陈述纠纷事实、主张和理由，并提供证据；（三）询问当事人和证人，核对有关证据，查明事实，分清责任；（四）规劝、疏导当事人，协商调解方案；（五）宣布调解结果。
按项核对办理规定
-/
def check_48547aa4c076_29 : Rule :=
  ⟨"人民调解委员会按照下列程序调解民间纠纷：", .standard, ["核对当事人和代理人身份", "由当事人陈述纠纷事实、主张和理由，并提供证据", "询问当事人和证人，核对有关证据，查明事实，分清责任", "规劝、疏导当事人，协商调解方案", "宣布调解结果"]⟩
theorem rule_48547aa4c076_29 (i : Nat) (e : Evidence) :
    review check_48547aa4c076_29 i e = positive check_48547aa4c076_29.mode ↔
    e.scope check_48547aa4c076_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48547aa4c076_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48547aa4c076_29 i e
example : tests check_48547aa4c076_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十五条（节选）　依法设立的技术交易所或者中介机构可以从事下列科技成果转化活动：（一）介绍、推荐先进、实用、成熟、可靠的科技成果；（二）提供与科技成果转化相关的经济、技术、人才和其他信息；（三）进行科技成果转化中的技术贸易活动；（四）为科技成果转化提供咨询等服务。
按项核对可选方式
-/
def check_ce65f8a77d3f_15 : Rule :=
  ⟨"依法设立的技术交易所或者中介机构可以从事下列科技成果转化活动：", .option, ["介绍、推荐先进、实用、成熟、可靠的科技成果", "提供与科技成果转化相关的经济、技术、人才和其他信息", "进行科技成果转化中的技术贸易活动", "为科技成果转化提供咨询等服务"]⟩
theorem rule_ce65f8a77d3f_15 (i : Nat) (e : Evidence) :
    review check_ce65f8a77d3f_15 i e = positive check_ce65f8a77d3f_15.mode ↔
    e.scope check_ce65f8a77d3f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce65f8a77d3f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce65f8a77d3f_15 i e
example : tests check_ce65f8a77d3f_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十二条（节选）　在历史文化风貌街区保护范围内进行建设活动，应当符合历史文化风貌街区保护规划、修建性详细规划和下列规定：（一）延续和保持街区空间格局和建筑原有的立面、色彩；（二）新建、扩建建（构）筑物不得破坏街区原有历史文化风貌和空间格局，对现有建（构）筑物进行改建时，应当保持或者恢复其历史文化风貌；（三）对现有道路进行改建时，应当保持或者恢复其原有的道路格局和景观特征；（四）不得新建工业企业，现有妨碍历史文化风貌街区保护的工业企业应当限期迁出。
按项核对办理要求
-/
def check_a8199ea501d2_22 : Rule :=
  ⟨"在历史文化风貌街区保护范围内进行建设活动，应当符合历史文化风貌街区保护规划、修建性详细规划和下列规定：", .duty, ["延续和保持街区空间格局和建筑原有的立面、色彩", "新建、扩建建（构）筑物不得破坏街区原有历史文化风貌和空间格局，对现有建（构）筑物进行改建时，应当保持或者恢复其历史文化风貌", "对现有道路进行改建时，应当保持或者恢复其原有的道路格局和景观特征", "不得新建工业企业，现有妨碍历史文化风貌街区保护的工业企业应当限期迁出"]⟩
theorem rule_a8199ea501d2_22 (i : Nat) (e : Evidence) :
    review check_a8199ea501d2_22 i e = positive check_a8199ea501d2_22.mode ↔
    e.scope check_a8199ea501d2_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8199ea501d2_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8199ea501d2_22 i e
example : tests check_a8199ea501d2_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十三条（节选）　在历史文化风貌街区建设控制地带内进行建设活动，应当符合历史文化风貌街区保护规划、修建性详细规划和下列规定：（一）新、扩、改建建（构）筑物时，应当在高度、体量、色彩、建筑风格等方面与历史文化风貌相协调；（二）新、扩、改建道路时，不得破坏街区传统格局和历史文化风貌；（三）限期迁出并禁止新建对环境有污染的企业。
按项核对办理要求
-/
def check_a8199ea501d2_23 : Rule :=
  ⟨"在历史文化风貌街区建设控制地带内进行建设活动，应当符合历史文化风貌街区保护规划、修建性详细规划和下列规定：", .duty, ["新、扩、改建建（构）筑物时，应当在高度、体量、色彩、建筑风格等方面与历史文化风貌相协调", "新、扩、改建道路时，不得破坏街区传统格局和历史文化风貌", "限期迁出并禁止新建对环境有污染的企业"]⟩
theorem rule_a8199ea501d2_23 (i : Nat) (e : Evidence) :
    review check_a8199ea501d2_23 i e = positive check_a8199ea501d2_23.mode ↔
    e.scope check_a8199ea501d2_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8199ea501d2_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8199ea501d2_23 i e
example : tests check_a8199ea501d2_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第八条（节选）　本市对古树、名木和古树后续资源按照下列规定实行分级保护：（一）树龄在三百年以上的古树，或者特别珍贵稀有，具有重要历史价值和纪念意义、重要科研价值的名木，实行一级保护；（二）树龄在一百年以上三百年以下的古树以及其他名木，实行二级保护；（三）古树后续资源实行三级保护。
按项核对办理规定
-/
def check_c600f3dcce7b_8 : Rule :=
  ⟨"本市对古树、名木和古树后续资源按照下列规定实行分级保护：", .standard, ["树龄在三百年以上的古树，或者特别珍贵稀有，具有重要历史价值和纪念意义、重要科研价值的名木，实行一级保护", "树龄在一百年以上三百年以下的古树以及其他名木，实行二级保护", "古树后续资源实行三级保护"]⟩
theorem rule_c600f3dcce7b_8 (i : Nat) (e : Evidence) :
    review check_c600f3dcce7b_8 i e = positive check_c600f3dcce7b_8.mode ↔
    e.scope check_c600f3dcce7b_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c600f3dcce7b_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c600f3dcce7b_8 i e
example : tests check_c600f3dcce7b_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四十五条（节选）　下列建设项目，建设单位或者个人应当按照规定申请办理建设工程规划许可证：（一）新建建（构）筑物；（二）建筑物规模、立面以及建（构）筑物使用性质等原建设工程规划许可内容发生变化的建（构）筑物改（扩）建工程；（三）新建、改（扩）建交通工程、管线工程。
按项核对办理要求
-/
def check_052e8e0f0cf3_45 : Rule :=
  ⟨"下列建设项目，建设单位或者个人应当按照规定申请办理建设工程规划许可证：", .duty, ["新建建（构）筑物", "建筑物规模、立面以及建（构）筑物使用性质等原建设工程规划许可内容发生变化的建（构）筑物改（扩）建工程", "新建、改（扩）建交通工程、管线工程"]⟩
theorem rule_052e8e0f0cf3_45 (i : Nat) (e : Evidence) :
    review check_052e8e0f0cf3_45 i e = positive check_052e8e0f0cf3_45.mode ↔
    e.scope check_052e8e0f0cf3_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_052e8e0f0cf3_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_052e8e0f0cf3_45 i e
example : tests check_052e8e0f0cf3_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三十二条（节选）　禁止下列侵占、毁损城市公共客运交通服务设施或者影响其使用功能的行为：（一）擅自迁移、挤占；（二）污损、涂改、覆盖、毁坏；（三）在公共汽车和电车车站沿道路前后三十米内（以车站站牌为准）路段停放其他车辆、设置摊点、摆放物品，妨碍公共汽车和电车停靠、通行；（四）在电车触线网、馈线网上悬挂、架设宣传标语、广告牌及其他物品；（五）其他危及安全的行为。
按项核对明列禁止
-/
def check_1af9c50b099a_32 : Rule :=
  ⟨"禁止下列侵占、毁损城市公共客运交通服务设施或者影响其使用功能的行为：", .ban, ["擅自迁移、挤占", "污损、涂改、覆盖、毁坏", "在公共汽车和电车车站沿道路前后三十米内（以车站站牌为准）路段停放其他车辆、设置摊点、摆放物品，妨碍公共汽车和电车停靠、通行", "在电车触线网、馈线网上悬挂、架设宣传标语、广告牌及其他物品", "其他危及安全的行为"]⟩
theorem rule_1af9c50b099a_32 (i : Nat) (e : Evidence) :
    review check_1af9c50b099a_32 i e = positive check_1af9c50b099a_32.mode ↔
    e.scope check_1af9c50b099a_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1af9c50b099a_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1af9c50b099a_32 i e
example : tests check_1af9c50b099a_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十九条（节选）　设立城市桥梁、隧道安全保护区，其范围按照下列规定划定：（一）中型以上及特殊结构城市桥梁安全保护区为桥下空间、桥梁垂直投影面外侧五十米范围内的陆域和二百米范围内的水域；（二）小型城市桥梁安全保护区为桥下空间和桥梁垂直投影面外侧十米范围内的区域；（三）城市隧道安全保护区为城市隧道陆地段上方垂直区域和结构边线外侧五十米范围内的陆域、水中段上方垂直区域和结构边线外侧二百米范围内的水域。
按项核对办理规定
-/
def check_3bfa5491c2b0_19 : Rule :=
  ⟨"设立城市桥梁、隧道安全保护区，其范围按照下列规定划定：", .standard, ["中型以上及特殊结构城市桥梁安全保护区为桥下空间、桥梁垂直投影面外侧五十米范围内的陆域和二百米范围内的水域", "小型城市桥梁安全保护区为桥下空间和桥梁垂直投影面外侧十米范围内的区域", "城市隧道安全保护区为城市隧道陆地段上方垂直区域和结构边线外侧五十米范围内的陆域、水中段上方垂直区域和结构边线外侧二百米范围内的水域"]⟩
theorem rule_3bfa5491c2b0_19 (i : Nat) (e : Evidence) :
    review check_3bfa5491c2b0_19 i e = positive check_3bfa5491c2b0_19.mode ↔
    e.scope check_3bfa5491c2b0_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bfa5491c2b0_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bfa5491c2b0_19 i e
example : tests check_3bfa5491c2b0_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十条（节选）　移栽、砍伐树木，按照下列权限审批：（一）移栽、砍伐城市道路、公园绿地的树木不足五十株的，由市绿化主管部门批准；（二）移栽、砍伐城市道路、公园绿地的树木五十株以上的，由市绿化主管部门提出审核意见，报市人民政府批准；（三）移栽、砍伐城市道路、公园绿地以外的树木，胸径不足二十厘米，并且因同一事由移栽、砍伐数量少于二十株的，由区绿化主管部门批准；（四）移栽、砍伐城市道路、公园绿地以外的树木，胸径在二十厘米以上的，或者因同一事由移栽、砍伐数量在二十株以上的，由区绿化主管部门提出审核意见，报区人民政府批准。
按项核对办理规定
-/
def check_141d63126827_40 : Rule :=
  ⟨"移栽、砍伐树木，按照下列权限审批：", .standard, ["移栽、砍伐城市道路、公园绿地的树木不足五十株的，由市绿化主管部门批准", "移栽、砍伐城市道路、公园绿地的树木五十株以上的，由市绿化主管部门提出审核意见，报市人民政府批准", "移栽、砍伐城市道路、公园绿地以外的树木，胸径不足二十厘米，并且因同一事由移栽、砍伐数量少于二十株的，由区绿化主管部门批准", "移栽、砍伐城市道路、公园绿地以外的树木，胸径在二十厘米以上的，或者因同一事由移栽、砍伐数量在二十株以上的，由区绿化主管部门提出审核意见，报区人民政府批准"]⟩
theorem rule_141d63126827_40 (i : Nat) (e : Evidence) :
    review check_141d63126827_40 i e = positive check_141d63126827_40.mode ↔
    e.scope check_141d63126827_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_141d63126827_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_141d63126827_40 i e
example : tests check_141d63126827_40 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十八条（节选）　节水监管机构应当及时掌握非居民用水户执行计划用水的情况，对初次超计划用水的，应当查清事实，并按照下列规定处理：（一）确因生产经营和事业发展等原因造成超计划用水的，应当主动增加其用水计划；（二）因设备陈旧、管网老化等原因造成超计划用水的，应当下达书面通知，给予其合理的整改期限，并指导其进行整改；（三）因管理不善等原因造成超计划用水的，应当下达书面通知责令其限期进行整改。
按项核对办理要求
-/
def check_6282b8a740fe_18 : Rule :=
  ⟨"节水监管机构应当及时掌握非居民用水户执行计划用水的情况，对初次超计划用水的，应当查清事实，并按照下列规定处理：", .duty, ["确因生产经营和事业发展等原因造成超计划用水的，应当主动增加其用水计划", "因设备陈旧、管网老化等原因造成超计划用水的，应当下达书面通知，给予其合理的整改期限，并指导其进行整改", "因管理不善等原因造成超计划用水的，应当下达书面通知责令其限期进行整改"]⟩
theorem rule_6282b8a740fe_18 (i : Nat) (e : Evidence) :
    review check_6282b8a740fe_18 i e = positive check_6282b8a740fe_18.mode ↔
    e.scope check_6282b8a740fe_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6282b8a740fe_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6282b8a740fe_18 i e
example : tests check_6282b8a740fe_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第七条（节选）　市、区人民政府有关主管部门应当按照下列规定负责基本生态控制线管理工作：（一）城乡规划主管部门负责组织基本生态控制线的划定、调整工作，组织编制基本生态控制线范围内控制性详细规划、乡规划、村庄规划，依法对基本生态控制线范围内的建设项目实施规划管理；（二）土地管理部门负责基本生态控制线范围内的土地管理工作，依法查处违法用地行为；（三）发展改革主管部门负责基本生态控制线范围内的项目投资管理以及生态补偿的统筹协调工作；（四）园林和林业主管部门负责基本生态控制线范围内林地、绿地、山体、湿地、自然保护区保护管理工作，组织实施绿化建设，并依法查处相关违法行为；（五）水行政主管部门负责基本生态控制线范围内江河湖库渠等水资源的保护管理工作，并依法查处相关违法行为；（六）环境保护主管部门负责基本生态控制线范围内的环境保护工作，并依法查处相关违法行为；（七）财政主管部门负责基本生态控制线保护资金的管理工作；（八）农业主管部门负责基本生态控制线范围内农业产业发展、新农村建设的统筹协调和指导工作；（九）建设主管部门负责基本生态控制线范围内村镇建设的管理工作；（十）城市综合管理部门负责查处基本生态控制线范围内违法建设，加强巡查工作，防止基本生态控制线范围内出现新的违法建设；（十一）交通、文物、旅游等部门按照各自职责，负责基本生态控制线管理的相关工作。
按项核对办理要求
-/
def check_2d0221cc7fc0_7 : Rule :=
  ⟨"市、区人民政府有关主管部门应当按照下列规定负责基本生态控制线管理工作：", .duty, ["城乡规划主管部门负责组织基本生态控制线的划定、调整工作，组织编制基本生态控制线范围内控制性详细规划、乡规划、村庄规划，依法对基本生态控制线范围内的建设项目实施规划管理", "土地管理部门负责基本生态控制线范围内的土地管理工作，依法查处违法用地行为", "发展改革主管部门负责基本生态控制线范围内的项目投资管理以及生态补偿的统筹协调工作", "园林和林业主管部门负责基本生态控制线范围内林地、绿地、山体、湿地、自然保护区保护管理工作，组织实施绿化建设，并依法查处相关违法行为", "水行政主管部门负责基本生态控制线范围内江河湖库渠等水资源的保护管理工作，并依法查处相关违法行为", "环境保护主管部门负责基本生态控制线范围内的环境保护工作，并依法查处相关违法行为", "财政主管部门负责基本生态控制线保护资金的管理工作", "农业主管部门负责基本生态控制线范围内农业产业发展、新农村建设的统筹协调和指导工作", "建设主管部门负责基本生态控制线范围内村镇建设的管理工作", "城市综合管理部门负责查处基本生态控制线范围内违法建设，加强巡查工作，防止基本生态控制线范围内出现新的违法建设", "交通、文物、旅游等部门按照各自职责，负责基本生态控制线管理的相关工作"]⟩
theorem rule_2d0221cc7fc0_7 (i : Nat) (e : Evidence) :
    review check_2d0221cc7fc0_7 i e = positive check_2d0221cc7fc0_7.mode ↔
    e.scope check_2d0221cc7fc0_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d0221cc7fc0_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d0221cc7fc0_7 i e
example : tests check_2d0221cc7fc0_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四条（节选）　多元化解纠纷应当坚持党委领导、政府主导、司法推动、社会协同、公众参与、法治保障的工作机制，并遵循下列原则：（一）尊重当事人意愿；（二）遵守法律法规，尊重公序良俗；（三）公平公正，诚实守信；（四）预防与化解相结合；（五）属地管理与谁主管谁负责相结合，多方协调联动。
按项核对办理要求
-/
def check_a15f76180be2_4 : Rule :=
  ⟨"多元化解纠纷应当坚持党委领导、政府主导、司法推动、社会协同、公众参与、法治保障的工作机制，并遵循下列原则：", .duty, ["尊重当事人意愿", "遵守法律法规，尊重公序良俗", "公平公正，诚实守信", "预防与化解相结合", "属地管理与谁主管谁负责相结合，多方协调联动"]⟩
theorem rule_a15f76180be2_4 (i : Nat) (e : Evidence) :
    review check_a15f76180be2_4 i e = positive check_a15f76180be2_4.mode ↔
    e.scope check_a15f76180be2_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a15f76180be2_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a15f76180be2_4 i e
example : tests check_a15f76180be2_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十五条（节选）　对下列中小企业，税务部门应当落实国家扶持中小企业发展的税收优惠政策，并提供指导和帮助：（一）失业人员创立的中小企业；（二）当年吸纳失业人员达到国家规定比例的中小企业；（三）安置残疾人员达到国家规定比例的中小企业；（四）符合国家支持和鼓励发展政策的高新技术中小企业；（五）国家规定享受优惠政策的其他中小企业。
按项核对办理要求
-/
def check_c73a0e131120_15 : Rule :=
  ⟨"对下列中小企业，税务部门应当落实国家扶持中小企业发展的税收优惠政策，并提供指导和帮助：", .duty, ["失业人员创立的中小企业", "当年吸纳失业人员达到国家规定比例的中小企业", "安置残疾人员达到国家规定比例的中小企业", "符合国家支持和鼓励发展政策的高新技术中小企业", "国家规定享受优惠政策的其他中小企业"]⟩
theorem rule_c73a0e131120_15 (i : Nat) (e : Evidence) :
    review check_c73a0e131120_15 i e = positive check_c73a0e131120_15.mode ↔
    e.scope check_c73a0e131120_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c73a0e131120_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c73a0e131120_15 i e
example : tests check_c73a0e131120_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第九条（节选）　下列工会经审会应当设立经审办：（一）市、区总工会经审会；（二）独立管理经费的市属产业、行业工会经审会；（三）其他需要单独设立经审办的工会经审会。
按项核对办理要求
-/
def check_c6bac84f89d1_9 : Rule :=
  ⟨"下列工会经审会应当设立经审办：", .duty, ["市、区总工会经审会", "独立管理经费的市属产业、行业工会经审会", "其他需要单独设立经审办的工会经审会"]⟩
theorem rule_c6bac84f89d1_9 (i : Nat) (e : Evidence) :
    review check_c6bac84f89d1_9 i e = positive check_c6bac84f89d1_9.mode ↔
    e.scope check_c6bac84f89d1_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6bac84f89d1_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6bac84f89d1_9 i e
example : tests check_c6bac84f89d1_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第三条（节选）　汉剧保护传承对象，包括下列具有历史、文学、艺术价值的汉剧传统文化表现形式，以及相关的实物、场所等：（一）汉剧的代表性剧目、剧本、音乐、曲（乐）谱、表演技艺，以及作为汉剧载体的语言、习俗等传统文化表现样式；（二）与汉剧相关的行头、乐器、道具等实物，以及制作和使用技艺；（三）与汉剧相关的文献档案、影音资料、场地场所、建筑设施；（四）与汉剧相关的其他需要保护传承的对象。
按项核对列明范围
-/
def check_2113465f2545_3 : Rule :=
  ⟨"汉剧保护传承对象，包括下列具有历史、文学、艺术价值的汉剧传统文化表现形式，以及相关的实物、场所等：", .includeItem, ["汉剧的代表性剧目、剧本、音乐、曲（乐）谱、表演技艺，以及作为汉剧载体的语言、习俗等传统文化表现样式", "与汉剧相关的行头、乐器、道具等实物，以及制作和使用技艺", "与汉剧相关的文献档案、影音资料、场地场所、建筑设施", "与汉剧相关的其他需要保护传承的对象"]⟩
theorem rule_2113465f2545_3 (i : Nat) (e : Evidence) :
    review check_2113465f2545_3 i e = positive check_2113465f2545_3.mode ↔
    e.scope check_2113465f2545_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2113465f2545_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2113465f2545_3 i e
example : tests check_2113465f2545_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十五条（节选）　文化主管部门应当会同旅游主管部门通过下列方式推动汉剧与旅游深度融合发展，优化资源配置，发挥社会力量和市场机制作用：（一）鼓励和支持培育汉剧旅游品牌，推出具有汉剧艺术特色的旅游演艺项目、沉浸式体验场景和主题旅游线路、研学旅游产品；（二）鼓励和支持汉剧院团创新演出观念，结合现有剧场、历史建筑、旅游景区、公共文化服务场馆等场所打造演艺新空间；（三）组织汉剧院团结合会展、赛事、节庆、民俗等活动，展示展演汉剧艺术；（四）鼓励开发具有汉剧艺术特色和市场潜力的文化创意产品与服务；（五）其他推动汉剧与旅游融合的方式。
按项核对办理要求
-/
def check_2113465f2545_25 : Rule :=
  ⟨"文化主管部门应当会同旅游主管部门通过下列方式推动汉剧与旅游深度融合发展，优化资源配置，发挥社会力量和市场机制作用：", .duty, ["鼓励和支持培育汉剧旅游品牌，推出具有汉剧艺术特色的旅游演艺项目、沉浸式体验场景和主题旅游线路、研学旅游产品", "鼓励和支持汉剧院团创新演出观念，结合现有剧场、历史建筑、旅游景区、公共文化服务场馆等场所打造演艺新空间", "组织汉剧院团结合会展、赛事、节庆、民俗等活动，展示展演汉剧艺术", "鼓励开发具有汉剧艺术特色和市场潜力的文化创意产品与服务", "其他推动汉剧与旅游融合的方式"]⟩
theorem rule_2113465f2545_25 (i : Nat) (e : Evidence) :
    review check_2113465f2545_25 i e = positive check_2113465f2545_25.mode ↔
    e.scope check_2113465f2545_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2113465f2545_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2113465f2545_25 i e
example : tests check_2113465f2545_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第三十二条（节选）　业主委员会委员应当为本物业管理区域内符合下列条件的自然人业主或者单位业主授权的代表：（一）具有完全民事行为能力；（二）遵纪守法、公正廉洁、热心公益事业、责任心强；（三）具备履行职责的健康条件和相应的时间；（四）法律、法规规定的其他条件。
按项核对办理要求
-/
def check_e20e554c4e88_32 : Rule :=
  ⟨"业主委员会委员应当为本物业管理区域内符合下列条件的自然人业主或者单位业主授权的代表：", .duty, ["具有完全民事行为能力", "遵纪守法、公正廉洁、热心公益事业、责任心强", "具备履行职责的健康条件和相应的时间", "法律、法规规定的其他条件"]⟩
theorem rule_e20e554c4e88_32 (i : Nat) (e : Evidence) :
    review check_e20e554c4e88_32 i e = positive check_e20e554c4e88_32.mode ↔
    e.scope check_e20e554c4e88_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e20e554c4e88_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e20e554c4e88_32 i e
example : tests check_e20e554c4e88_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十三条（节选）　对见义勇为人员应当给予下列奖励：（一）颁发奖金；（二）法律、法规、规章规定的其他奖励。
按项核对办理要求
-/
def check_1de8a7f27c28_13 : Rule :=
  ⟨"对见义勇为人员应当给予下列奖励：", .duty, ["颁发奖金", "法律、法规、规章规定的其他奖励"]⟩
theorem rule_1de8a7f27c28_13 (i : Nat) (e : Evidence) :
    review check_1de8a7f27c28_13 i e = positive check_1de8a7f27c28_13.mode ↔
    e.scope check_1de8a7f27c28_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1de8a7f27c28_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1de8a7f27c28_13 i e
example : tests check_1de8a7f27c28_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十三条（节选）　轨道交通规划控制区沿线建设项目按照下列规定处理：（一）先于轨道交通项目进行建设的工程项目，其地上、地下结构（含围护结构）后退轨道交通规划控制区边界不足五米的，规划主管部门在作出规划许可决定前应当告知轨道交通建设单位，由轨道交通建设单位组织技术审查，并在十五个工作日内提出回复意见。（二）后于轨道交通项目进行建设的工程项目，其地上、地下结构（含围护结构）后退轨道交通规划控制区边界不足十五米的，规划主管部门在作出规划许可决定前应当告知轨道交通建设单位，由轨道交通建设单位组织技术审查，并在十五个工作日内提出回复意见。
按项核对办理规定
-/
def check_172e9ad8f38b_13 : Rule :=
  ⟨"轨道交通规划控制区沿线建设项目按照下列规定处理：", .standard, ["先于轨道交通项目进行建设的工程项目，其地上、地下结构（含围护结构）后退轨道交通规划控制区边界不足五米的，规划主管部门在作出规划许可决定前应当告知轨道交通建设单位，由轨道交通建设单位组织技术审查，并在十五个工作日内提出回复意见", "后于轨道交通项目进行建设的工程项目，其地上、地下结构（含围护结构）后退轨道交通规划控制区边界不足十五米的，规划主管部门在作出规划许可决定前应当告知轨道交通建设单位，由轨道交通建设单位组织技术审查，并在十五个工作日内提出回复意见"]⟩
theorem rule_172e9ad8f38b_13 (i : Nat) (e : Evidence) :
    review check_172e9ad8f38b_13 i e = positive check_172e9ad8f38b_13.mode ↔
    e.scope check_172e9ad8f38b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_172e9ad8f38b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_172e9ad8f38b_13 i e
example : tests check_172e9ad8f38b_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五十条（节选）　在建和运营的轨道交通按照下列标准划定安全保护区：（一）地下车站与隧道外边线外侧五十米内；（二）地面和高架车站以及线路轨道外边线外侧三十米内；（三）出入口、通风亭、变电站等建（构）筑物外边线和车辆基地用地范围外侧十米内；（四）水底隧道结构外边线外侧一百五十米内。
按项核对办理规定
-/
def check_172e9ad8f38b_50 : Rule :=
  ⟨"在建和运营的轨道交通按照下列标准划定安全保护区：", .standard, ["地下车站与隧道外边线外侧五十米内", "地面和高架车站以及线路轨道外边线外侧三十米内", "出入口、通风亭、变电站等建（构）筑物外边线和车辆基地用地范围外侧十米内", "水底隧道结构外边线外侧一百五十米内"]⟩
theorem rule_172e9ad8f38b_50 (i : Nat) (e : Evidence) :
    review check_172e9ad8f38b_50 i e = positive check_172e9ad8f38b_50.mode ↔
    e.scope check_172e9ad8f38b_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_172e9ad8f38b_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_172e9ad8f38b_50 i e
example : tests check_172e9ad8f38b_50 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十四条（节选）　文化主管部门应当按照下列规定对非物质文化遗产代表性项目及其代表性传承人实行分级保护：（一）对国家级非物质文化遗产代表性项目实行重点保护，编制专项计划，配套单项扶持资金，设立专题展示场所或者博物馆，为国家级代表性传承人设立工作室，并对其授徒传艺给予补贴。（二）对省级非物质文化遗产代表性项目可以设立专题展示场所或者博物馆，可以为省级代表性传承人设立工作室。（三）对市、区级非物质文化遗产代表性项目和代表性传承人按照项目保护规划实行保护。
按项核对办理要求
-/
def check_4d444733aee1_14 : Rule :=
  ⟨"文化主管部门应当按照下列规定对非物质文化遗产代表性项目及其代表性传承人实行分级保护：", .duty, ["对国家级非物质文化遗产代表性项目实行重点保护，编制专项计划，配套单项扶持资金，设立专题展示场所或者博物馆，为国家级代表性传承人设立工作室，并对其授徒传艺给予补贴", "对省级非物质文化遗产代表性项目可以设立专题展示场所或者博物馆，可以为省级代表性传承人设立工作室", "对市、区级非物质文化遗产代表性项目和代表性传承人按照项目保护规划实行保护"]⟩
theorem rule_4d444733aee1_14 (i : Nat) (e : Evidence) :
    review check_4d444733aee1_14 i e = positive check_4d444733aee1_14.mode ↔
    e.scope check_4d444733aee1_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d444733aee1_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d444733aee1_14 i e
example : tests check_4d444733aee1_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第十五条（节选）　市财政部门应当在市人民代表大会举行会议的三十日前，向财政经济委员会、预算工作委员会提交市本级预算草案初步方案，并会同市人民政府其他相关部门提供下列材料：（一）一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算收支表及其编制依据和相关说明；（二）市级各部门预算表、预算绩效目标表及其编制依据和相关说明；（三）市财政部门开展部门预算审核情况的报告；（四）重点支出安排的政策依据、支出方向、规模及绩效目标等情况；（五）政府投资计划和重大投资项目预算表及其说明；（六）税收返还和转移支付安排情况；（七）政府债务情况；（八）当年预算执行及预算绩效管理情况；（九）其他与预算相关的重要资料。
按项核对办理要求
-/
def check_335eeeeaddca_15 : Rule :=
  ⟨"市财政部门应当在市人民代表大会举行会议的三十日前，向财政经济委员会、预算工作委员会提交市本级预算草案初步方案，并会同市人民政府其他相关部门提供下列材料：", .duty, ["一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算收支表及其编制依据和相关说明", "市级各部门预算表、预算绩效目标表及其编制依据和相关说明", "市财政部门开展部门预算审核情况的报告", "重点支出安排的政策依据、支出方向、规模及绩效目标等情况", "政府投资计划和重大投资项目预算表及其说明", "税收返还和转移支付安排情况", "政府债务情况", "当年预算执行及预算绩效管理情况", "其他与预算相关的重要资料"]⟩
theorem rule_335eeeeaddca_15 (i : Nat) (e : Evidence) :
    review check_335eeeeaddca_15 i e = positive check_335eeeeaddca_15.mode ↔
    e.scope check_335eeeeaddca_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_335eeeeaddca_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_335eeeeaddca_15 i e
example : tests check_335eeeeaddca_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二十三条（节选）　市人大常委会对预算执行情况重点监督下列内容：（一）市人民代表大会及其常务委员会关于预算的决议、决定的执行情况；（二）预算收入执行情况及依法征收情况；（三）预算支出执行情况及支出政策实施情况；（四）重点支出和重大投资项目资金的拨付、使用和绩效情况；（五）部门预算的执行和绩效管理情况；（六）政府性基金收支情况，国有资本的运营和保值、增值情况，社会保险基金运行管理情况；（七）政府债务的规模、结构、使用、偿还等情况；（八）上级财政转移支付资金的安排和使用及向下级财政转移支付情况；（九）结转、结余资金的管理使用情况；（十）预备费、预算周转金的使用情况；（十一）其他与预算执行相关的重要事项。
按项核对审议与决定事项
-/
def check_335eeeeaddca_23 : Rule :=
  ⟨"市人大常委会对预算执行情况重点监督下列内容：", .agenda, ["市人民代表大会及其常务委员会关于预算的决议、决定的执行情况", "预算收入执行情况及依法征收情况", "预算支出执行情况及支出政策实施情况", "重点支出和重大投资项目资金的拨付、使用和绩效情况", "部门预算的执行和绩效管理情况", "政府性基金收支情况，国有资本的运营和保值、增值情况，社会保险基金运行管理情况", "政府债务的规模、结构、使用、偿还等情况", "上级财政转移支付资金的安排和使用及向下级财政转移支付情况", "结转、结余资金的管理使用情况", "预备费、预算周转金的使用情况", "其他与预算执行相关的重要事项"]⟩
theorem rule_335eeeeaddca_23 (i : Nat) (e : Evidence) :
    review check_335eeeeaddca_23 i e = positive check_335eeeeaddca_23.mode ↔
    e.scope check_335eeeeaddca_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_335eeeeaddca_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_335eeeeaddca_23 i e
example : tests check_335eeeeaddca_23 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第四十二条（节选）　审计工作报告应当重点报告以下内容：（一）上一年度市级预算执行和决算草案、重要政策实施、财政资金绩效的审计情况；（二）审计查出的问题及产生的原因；（三）改进工作的建议。
按项核对办理要求
-/
def check_335eeeeaddca_42 : Rule :=
  ⟨"审计工作报告应当重点报告以下内容：", .duty, ["上一年度市级预算执行和决算草案、重要政策实施、财政资金绩效的审计情况", "审计查出的问题及产生的原因", "改进工作的建议"]⟩
theorem rule_335eeeeaddca_42 (i : Nat) (e : Evidence) :
    review check_335eeeeaddca_42 i e = positive check_335eeeeaddca_42.mode ↔
    e.scope check_335eeeeaddca_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_335eeeeaddca_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_335eeeeaddca_42 i e
example : tests check_335eeeeaddca_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第六条（节选）　鼓励台湾同胞投资者在本市投资下列产业和项目：（一）新兴产业、高新技术产业；（二）先进制造业、现代服务业；（三）改造产品性能、降低消耗、扩大生产规模、提高经济效益的先进技术项目；（四）能源、交通、城市公用事业等基础设施项目；（五）农业、林业、畜牧业、水产业开发项目和农业基础设施建设项目；（六）出口创汇型项目；（七）环境保护和资源综合开发利用项目；（八）国家和本省、市鼓励投资的其他产业和项目。
按项核对政策支持
-/
def check_22888001b60e_6 : Rule :=
  ⟨"鼓励台湾同胞投资者在本市投资下列产业和项目：", .support, ["新兴产业、高新技术产业", "先进制造业、现代服务业", "改造产品性能、降低消耗、扩大生产规模、提高经济效益的先进技术项目", "能源、交通、城市公用事业等基础设施项目", "农业、林业、畜牧业、水产业开发项目和农业基础设施建设项目", "出口创汇型项目", "环境保护和资源综合开发利用项目", "国家和本省、市鼓励投资的其他产业和项目"]⟩
theorem rule_22888001b60e_6 (i : Nat) (e : Evidence) :
    review check_22888001b60e_6 i e = positive check_22888001b60e_6.mode ↔
    e.scope check_22888001b60e_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_22888001b60e_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_22888001b60e_6 i e
example : tests check_22888001b60e_6 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
