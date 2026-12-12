import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十八条（节选）　市有关部门和单位可以按照各自职责制定并公布相应类别儿童友好单元建设指引和管理办法。
主体许可行为
-/
def check_004aaa24975e_18 : Rule := ⟨.may, none, some "市有关部门和单位", "按照各自职责制定并公布相应类别儿童友好单元建设指引和管理办法"⟩
theorem rule_004aaa24975e_18 (x : Request) :
    basis check_004aaa24975e_18 x = .allowed ↔ established check_004aaa24975e_18 x :=
  basis_iff check_004aaa24975e_18 x
example : tests check_004aaa24975e_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十一条（节选）　县（市、区）体育行政部门可以选聘具有一定组织能力、群众基础较好、热爱全民健身事业的人员担任基层体育委员。
主体许可行为
-/
def check_3a8e44e9d056_31 : Rule := ⟨.may, none, some "县（市、区）体育行政部门", "选聘具有一定组织能力、群众基础较好、热爱全民健身事业的人员担任基层体育委员"⟩
theorem rule_3a8e44e9d056_31 (x : Request) :
    basis check_3a8e44e9d056_31 x = .allowed ↔ established check_3a8e44e9d056_31 x :=
  basis_iff check_3a8e44e9d056_31 x
example : tests check_3a8e44e9d056_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十一条（节选）　本市各级人民政府及其有关部门可以采取政府购买服务、项目补贴、以奖代补等措施,引导社会力量参与公益性阅读服务活动。
主体许可行为
-/
def check_880459fb8959_21 : Rule := ⟨.may, none, some "本市各级人民政府及其有关部门", "采取政府购买服务、项目补贴、以奖代补等措施,引导社会力量参与公益性阅读服务活动"⟩
theorem rule_880459fb8959_21 (x : Request) :
    basis check_880459fb8959_21 x = .allowed ↔ established check_880459fb8959_21 x :=
  basis_iff check_880459fb8959_21 x
example : tests check_880459fb8959_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第五十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_e2036c93dbaf_53 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_e2036c93dbaf_53 (x : Request) :
    basis check_e2036c93dbaf_53 x = .allowed ↔ established check_e2036c93dbaf_53 x :=
  basis_iff check_e2036c93dbaf_53 x
example : tests check_e2036c93dbaf_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第七条（节选）　捐资、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_ef31bf28e3d3_7 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_ef31bf28e3d3_7 (x : Request) :
    basis check_ef31bf28e3d3_7 x = .allowed ↔ established check_ef31bf28e3d3_7 x :=
  basis_iff check_ef31bf28e3d3_7 x
example : tests check_ef31bf28e3d3_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第二十一条（节选）　因树木生长影响管线、交通设施安全的，管线或者交通设施管理单位可以按照兼顾设施安全使用和树木正常生长的原则组织修剪。
条件许可行为
-/
def check_ef31bf28e3d3_21 : Rule := ⟨.may, some "因树木生长影响管线、交通设施安全的", some "管线或者交通设施管理单位", "按照兼顾设施安全使用和树木正常生长的原则组织修剪"⟩
theorem rule_ef31bf28e3d3_21 (x : Request) :
    basis check_ef31bf28e3d3_21 x = .allowed ↔ established check_ef31bf28e3d3_21 x :=
  basis_iff check_ef31bf28e3d3_21 x
example : tests check_ef31bf28e3d3_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十七条（节选）　约定的家政服务履行完毕或者终止后，家政服务消费者可以在家政服务管理平台上进行服务质量评价。
条件许可行为
-/
def check_a77f55251856_17 : Rule := ⟨.may, some "约定的家政服务履行完毕或者终止后", some "家政服务消费者", "在家政服务管理平台上进行服务质量评价"⟩
theorem rule_a77f55251856_17 (x : Request) :
    basis check_a77f55251856_17 x = .allowed ↔ established check_a77f55251856_17 x :=
  basis_iff check_a77f55251856_17 x
example : tests check_a77f55251856_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十二条（节选）　相邻行政村集中配置一处能够满足需求的，可以集中配置；
条件许可行为
-/
def check_bbae76bc49ab_12 : Rule := ⟨.may, some "相邻行政村集中配置一处能够满足需求的", none, "集中配置"⟩
theorem rule_bbae76bc49ab_12 (x : Request) :
    basis check_bbae76bc49ab_12 x = .allowed ↔ established check_bbae76bc49ab_12 x :=
  basis_iff check_bbae76bc49ab_12 x
example : tests check_bbae76bc49ab_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第五条（节选）　任何单位和个人有权对不文明行为进行劝阻、制止、举报、投诉。
主体权利行使
-/
def check_32d176ff7408_5 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为进行劝阻、制止、举报、投诉"⟩
theorem rule_32d176ff7408_5 (x : Request) :
    basis check_32d176ff7408_5 x = .entitled ↔ established check_32d176ff7408_5 x :=
  basis_iff check_32d176ff7408_5 x
example : tests check_32d176ff7408_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第二十条（节选）　因不文明行为受到行政处罚的，可以同时通报其所在单位或者村民（居民）委员会、社区组织。
条件许可行为
-/
def check_32d176ff7408_20 : Rule := ⟨.may, some "因不文明行为受到行政处罚的", none, "同时通报其所在单位或者村民（居民）委员会、社区组织"⟩
theorem rule_32d176ff7408_20 (x : Request) :
    basis check_32d176ff7408_20 x = .allowed ↔ established check_32d176ff7408_20 x :=
  basis_iff check_32d176ff7408_20 x
example : tests check_32d176ff7408_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十七条（节选）　自然资源和规划主管部门可以依法推动研发与工业、仓储、办公、商业等用途在同一宗地中混合布局、综合利用。
主体许可行为
-/
def check_d245458ab8c0_17 : Rule := ⟨.may, none, some "自然资源和规划主管部门", "依法推动研发与工业、仓储、办公、商业等用途在同一宗地中混合布局、综合利用"⟩
theorem rule_d245458ab8c0_17 (x : Request) :
    basis check_d245458ab8c0_17 x = .allowed ↔ established check_d245458ab8c0_17 x :=
  basis_iff check_d245458ab8c0_17 x
example : tests check_d245458ab8c0_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第二十条（节选）　街道办事处、乡镇人民政府、社区（村）党组织、社区居民委员会、村民委员会可以派代表列席业主大会会议。
主体许可行为
-/
def check_a02c5e47175c_20 : Rule := ⟨.may, none, some "街道办事处、乡镇人民政府、社区（村）党组织、社区居民委员会、村民委员会", "派代表列席业主大会会议"⟩
theorem rule_a02c5e47175c_20 (x : Request) :
    basis check_a02c5e47175c_20 x = .allowed ↔ established check_a02c5e47175c_20 x :=
  basis_iff check_a02c5e47175c_20 x
example : tests check_a02c5e47175c_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
