import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第二十条（节选）　各级人民政府及有关部门不得在招商引资过程中对用地、奖补、环保、能耗、规划等违规承诺；
直接禁止行为
-/
def check_1135e221887c_20 : Rule := ⟨.direct, "各级人民政府及有关部门", "", "在招商引资过程中对用地、奖补、环保、能耗、规划等违规承诺"⟩
theorem rule_1135e221887c_20 (e : Evidence) :
    review check_1135e221887c_20 e = .conflict ↔ conflictFacts check_1135e221887c_20 e :=
  conflict_iff check_1135e221887c_20 e
example : tests check_1135e221887c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第三条（节选）　重点管理区内，个人不得饲养烈性犬只、禁养的大型犬只；
直接禁止行为
-/
def check_816d71ce1a18_3 : Rule := ⟨.direct, "重点管理区内，个人", "", "饲养烈性犬只、禁养的大型犬只"⟩
theorem rule_816d71ce1a18_3 (e : Evidence) :
    review check_816d71ce1a18_3 e = .conflict ↔ conflictFacts check_816d71ce1a18_3 e :=
  conflict_iff check_816d71ce1a18_3 e
example : tests check_816d71ce1a18_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第十九条（节选）　禁止携带烈性犬只、禁养的大型犬只进入重点管理区遛犬。
直接禁止行为
-/
def check_816d71ce1a18_19 : Rule := ⟨.direct, "", "", "携带烈性犬只、禁养的大型犬只进入重点管理区遛犬"⟩
theorem rule_816d71ce1a18_19 (e : Evidence) :
    review check_816d71ce1a18_19 e = .conflict ↔ conflictFacts check_816d71ce1a18_19 e :=
  conflict_iff check_816d71ce1a18_19 e
example : tests check_816d71ce1a18_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第二十三条（节选）　鼓励养犬协会、动物保护组织等社会组织开展犬只的收留、领养工作，收留、领养的犬只不得用于经营性活动。
直接禁止行为
-/
def check_816d71ce1a18_23 : Rule := ⟨.direct, "鼓励养犬协会、动物保护组织等社会组织开展犬只的收留、领养工作，收留、领养的犬只", "", "用于经营性活动"⟩
theorem rule_816d71ce1a18_23 (e : Evidence) :
    review check_816d71ce1a18_23 e = .conflict ↔ conflictFacts check_816d71ce1a18_23 e :=
  conflict_iff check_816d71ce1a18_23 e
example : tests check_816d71ce1a18_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十三条（节选）　禁止利用养老机构的场地、建筑物、设施开展与养老服务无关的活动。
直接禁止行为
-/
def check_9fdd23174186_33 : Rule := ⟨.direct, "", "", "利用养老机构的场地、建筑物、设施开展与养老服务无关的活动"⟩
theorem rule_9fdd23174186_33 (e : Evidence) :
    review check_9fdd23174186_33 e = .conflict ↔ conflictFacts check_9fdd23174186_33 e :=
  conflict_iff check_9fdd23174186_33 e
example : tests check_9fdd23174186_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十九条（节选）　禁止在车行道内拦乘机动车、发放广告、兜售物品等。
直接禁止行为
-/
def check_7a374cbff06e_19 : Rule := ⟨.direct, "", "", "在车行道内拦乘机动车、发放广告、兜售物品等"⟩
theorem rule_7a374cbff06e_19 (e : Evidence) :
    review check_7a374cbff06e_19 e = .conflict ↔ conflictFacts check_7a374cbff06e_19 e :=
  conflict_iff check_7a374cbff06e_19 e
example : tests check_7a374cbff06e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十三条（节选）　禁止从建筑物、构筑物向外抛掷物品。
直接禁止行为
-/
def check_7a374cbff06e_23 : Rule := ⟨.direct, "", "", "从建筑物、构筑物向外抛掷物品"⟩
theorem rule_7a374cbff06e_23 (e : Evidence) :
    review check_7a374cbff06e_23 e = .conflict ↔ conflictFacts check_7a374cbff06e_23 e :=
  conflict_iff check_7a374cbff06e_23 e
example : tests check_7a374cbff06e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十五条（节选）　餐饮、住宿等经营服务单位不得主动向消费者提供一次性用品。
直接禁止行为
-/
def check_4bf8addc7eae_15 : Rule := ⟨.direct, "餐饮、住宿等经营服务单位", "", "主动向消费者提供一次性用品"⟩
theorem rule_4bf8addc7eae_15 (e : Evidence) :
    review check_4bf8addc7eae_15 e = .conflict ↔ conflictFacts check_4bf8addc7eae_15 e :=
  conflict_iff check_4bf8addc7eae_15 e
example : tests check_4bf8addc7eae_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第十九条（节选）　任何组织或者个人不得设置影响电梯维护保养、检验检测、应急救援等工作的设施或者障碍物；
直接禁止行为
-/
def check_65c545c4f346_19 : Rule := ⟨.direct, "任何组织或者个人", "", "设置影响电梯维护保养、检验检测、应急救援等工作的设施或者障碍物"⟩
theorem rule_65c545c4f346_19 (e : Evidence) :
    review check_65c545c4f346_19 e = .conflict ↔ conflictFacts check_65c545c4f346_19 e :=
  conflict_iff check_65c545c4f346_19 e
example : tests check_65c545c4f346_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十一条（节选）　在风景名胜区和外围保护地带内，禁止建设破坏视线走廊和景观、污染环境、妨碍游览的建筑物、构筑物以及其他设施。
直接禁止行为
-/
def check_0d0b2a2ed124_11 : Rule := ⟨.direct, "在风景名胜区和外围保护地带内，", "", "建设破坏视线走廊和景观、污染环境、妨碍游览的建筑物、构筑物以及其他设施"⟩
theorem rule_0d0b2a2ed124_11 (e : Evidence) :
    review check_0d0b2a2ed124_11 e = .conflict ↔ conflictFacts check_0d0b2a2ed124_11 e :=
  conflict_iff check_0d0b2a2ed124_11 e
example : tests check_0d0b2a2ed124_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十八条（节选）　禁止擅自进入未开发开放区域进行游览、探险等影响风景名胜区资源安全和人身安全的活动。
擅自行为限制
-/
def check_0d0b2a2ed124_28 : Rule := ⟨.unilateral, "", "擅自", "进入未开发开放区域进行游览、探险等影响风景名胜区资源安全和人身安全的活动"⟩
theorem rule_0d0b2a2ed124_28 (e : Evidence) :
    review check_0d0b2a2ed124_28 e = .conflict ↔ conflictFacts check_0d0b2a2ed124_28 e :=
  conflict_iff check_0d0b2a2ed124_28 e
example : tests check_0d0b2a2ed124_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第十八条（节选）　未纳入院前医疗急救体系的车辆不得使用院前医疗急救标志。
直接禁止行为
-/
def check_c13008f716c7_18 : Rule := ⟨.direct, "未纳入院前医疗急救体系的车辆", "", "使用院前医疗急救标志"⟩
theorem rule_c13008f716c7_18 (e : Evidence) :
    review check_c13008f716c7_18 e = .conflict ↔ conflictFacts check_c13008f716c7_18 e :=
  conflict_iff check_c13008f716c7_18 e
example : tests check_c13008f716c7_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
