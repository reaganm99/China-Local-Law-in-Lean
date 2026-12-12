import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十五条（节选）　主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_e412f7978218_25 : Rule := ⟨.may, some "主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_e412f7978218_25 (x : Request) :
    basis check_e412f7978218_25 x = .allowed ↔ established check_e412f7978218_25 x :=
  basis_iff check_e412f7978218_25 x
example : tests check_e412f7978218_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第五十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_e412f7978218_55 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_e412f7978218_55 (x : Request) :
    basis check_e412f7978218_55 x = .allowed ↔ established check_e412f7978218_55 x :=
  basis_iff check_e412f7978218_55 x
example : tests check_e412f7978218_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第十条（节选）　任何单位和个人有权劝阻和举报违法养犬行为。
主体权利行使
-/
def check_839a5fcdf7d8_10 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻和举报违法养犬行为"⟩
theorem rule_839a5fcdf7d8_10 (x : Request) :
    basis check_839a5fcdf7d8_10 x = .entitled ↔ established check_839a5fcdf7d8_10 x :=
  basis_iff check_839a5fcdf7d8_10 x
example : tests check_839a5fcdf7d8_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十三条（节选）　相邻行政村集中配置一处能够满足需求的，可以集中配置；
条件许可行为
-/
def check_30d928cca349_13 : Rule := ⟨.may, some "相邻行政村集中配置一处能够满足需求的", none, "集中配置"⟩
theorem rule_30d928cca349_13 (x : Request) :
    basis check_30d928cca349_13 x = .allowed ↔ established check_30d928cca349_13 x :=
  basis_iff check_30d928cca349_13 x
example : tests check_30d928cca349_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十六条（节选）　市、县（市、区）人民政府可以安排资金用于老旧住宅小区加装电梯的补助。
主体许可行为
-/
def check_30d928cca349_16 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "安排资金用于老旧住宅小区加装电梯的补助"⟩
theorem rule_30d928cca349_16 (x : Request) :
    basis check_30d928cca349_16 x = .allowed ↔ established check_30d928cca349_16 x :=
  basis_iff check_30d928cca349_16 x
example : tests check_30d928cca349_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文节选
第七条（节选）　任何单位和个人有权劝阻或者举报违法经营、燃放烟花爆竹行为。
主体权利行使
-/
def check_270a9c4cfc08_7 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻或者举报违法经营、燃放烟花爆竹行为"⟩
theorem rule_270a9c4cfc08_7 (x : Request) :
    basis check_270a9c4cfc08_7 x = .entitled ↔ established check_270a9c4cfc08_7 x :=
  basis_iff check_270a9c4cfc08_7 x
example : tests check_270a9c4cfc08_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第十五条（节选）　街道办事处、乡（镇）人民政府、居（村）民委员会可以派代表列席业主大会会议。
主体许可行为
-/
def check_515ba591fc22_15 : Rule := ⟨.may, none, some "街道办事处、乡（镇）人民政府、居（村）民委员会", "派代表列席业主大会会议"⟩
theorem rule_515ba591fc22_15 (x : Request) :
    basis check_515ba591fc22_15 x = .allowed ↔ established check_515ba591fc22_15 x :=
  basis_iff check_515ba591fc22_15 x
example : tests check_515ba591fc22_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十七条（节选）　逾期未改正的，可以处一千元以上一万元以下的罚款。
条件许可行为
-/
def check_515ba591fc22_57 : Rule := ⟨.may, some "逾期未改正的", none, "处一千元以上一万元以下的罚款"⟩
theorem rule_515ba591fc22_57 (x : Request) :
    basis check_515ba591fc22_57 x = .allowed ↔ established check_515ba591fc22_57 x :=
  basis_iff check_515ba591fc22_57 x
example : tests check_515ba591fc22_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第十三条（节选）　在规定期限内未达到整改要求的，相关部门可以决定缓拨、减拨、停拨或者追回生态保护补偿资金。
条件许可行为
-/
def check_e73df4ca2105_13 : Rule := ⟨.may, some "在规定期限内未达到整改要求的", some "相关部门", "决定缓拨、减拨、停拨或者追回生态保护补偿资金"⟩
theorem rule_e73df4ca2105_13 (x : Request) :
    basis check_e73df4ca2105_13 x = .allowed ↔ established check_e73df4ca2105_13 x :=
  basis_iff check_e73df4ca2105_13 x
example : tests check_e73df4ca2105_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
