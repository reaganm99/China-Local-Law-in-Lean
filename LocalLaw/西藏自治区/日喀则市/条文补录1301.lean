import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第二十一条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立各类开发区和城市新区。
直接禁止行为
-/
def check_0ad143170747_21 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立各类开发区和城市新区"⟩
theorem rule_0ad143170747_21 (e : Evidence) :
    review check_0ad143170747_21 e = .conflict ↔ conflictFacts check_0ad143170747_21 e :=
  conflict_iff check_0ad143170747_21 e
example : tests check_0ad143170747_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第三十九条（节选）　禁止在批准临时使用土地上建设永久性建筑物、构筑物和其他永久性设施；
直接禁止行为
-/
def check_0ad143170747_39 : Rule := ⟨.direct, "", "", "在批准临时使用土地上建设永久性建筑物、构筑物和其他永久性设施"⟩
theorem rule_0ad143170747_39 (e : Evidence) :
    review check_0ad143170747_39 e = .conflict ↔ conflictFacts check_0ad143170747_39 e :=
  conflict_iff check_0ad143170747_39 e
example : tests check_0ad143170747_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十一条（节选）　批准建成或者投入使用的停车场，不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_1dd3474418d0_11 : Rule := ⟨.unilateral, "批准建成或者投入使用的停车场，", "擅自", "停止使用或者改作他用"⟩
theorem rule_1dd3474418d0_11 (e : Evidence) :
    review check_1dd3474418d0_11 e = .conflict ↔ conflictFacts check_1dd3474418d0_11 e :=
  conflict_iff check_1dd3474418d0_11 e
example : tests check_1dd3474418d0_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二十二条（节选）　在饮用水水源保护区内，禁止一切污染水质的活动。
直接禁止行为
-/
def check_ce05725505c1_22 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "一切污染水质的活动"⟩
theorem rule_ce05725505c1_22 (e : Evidence) :
    review check_ce05725505c1_22 e = .conflict ↔ conflictFacts check_ce05725505c1_22 e :=
  conflict_iff check_ce05725505c1_22 e
example : tests check_ce05725505c1_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十五条（节选）　具有转输功能的自建排水设施，不得妨碍上游雨水、污水的排放；
直接禁止行为
-/
def check_923ae85274b8_15 : Rule := ⟨.direct, "具有转输功能的自建排水设施，", "", "妨碍上游雨水、污水的排放"⟩
theorem rule_923ae85274b8_15 (e : Evidence) :
    review check_923ae85274b8_15 e = .conflict ↔ conflictFacts check_923ae85274b8_15 e :=
  conflict_iff check_923ae85274b8_15 e
example : tests check_923ae85274b8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第二十六条（节选）　市、县（区）中心城区、地段等人员密集区域禁止饲养大型犬或者烈性犬。
直接禁止行为
-/
def check_9595ac088bfd_26 : Rule := ⟨.direct, "市、县（区）中心城区、地段等人员密集区域", "", "饲养大型犬或者烈性犬"⟩
theorem rule_9595ac088bfd_26 (e : Evidence) :
    review check_9595ac088bfd_26 e = .conflict ↔ conflictFacts check_9595ac088bfd_26 e :=
  conflict_iff check_9595ac088bfd_26 e
example : tests check_9595ac088bfd_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第八条（节选）　厨房、卫生间、阳台、过道、地下储藏室、车库等非居住空间，不得单独出租用于居住。
直接禁止行为
-/
def check_9213a3460b02_8 : Rule := ⟨.direct, "厨房、卫生间、阳台、过道、地下储藏室、车库等非居住空间，", "", "单独出租用于居住"⟩
theorem rule_9213a3460b02_8 (e : Evidence) :
    review check_9213a3460b02_8 e = .conflict ↔ conflictFacts check_9213a3460b02_8 e :=
  conflict_iff check_9213a3460b02_8 e
example : tests check_9213a3460b02_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十二条（节选）　禁止在禁渔区、禁渔期进行捕捞。
直接禁止行为
-/
def check_9b3688ca4533_22 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞"⟩
theorem rule_9b3688ca4533_22 (e : Evidence) :
    review check_9b3688ca4533_22 e = .conflict ↔ conflictFacts check_9b3688ca4533_22 e :=
  conflict_iff check_9b3688ca4533_22 e
example : tests check_9b3688ca4533_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十四条（节选）　禁止在水土流失严重、生态脆弱的区域开展基础设施建设、矿产资源开发等可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_9b3688ca4533_24 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展基础设施建设、矿产资源开发等可能造成水土流失的生产建设活动"⟩
theorem rule_9b3688ca4533_24 (e : Evidence) :
    review check_9b3688ca4533_24 e = .conflict ↔ conflictFacts check_9b3688ca4533_24 e :=
  conflict_iff check_9b3688ca4533_24 e
example : tests check_9b3688ca4533_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十八条（节选）　禁止在流域河湖管理范围内倾倒、填埋、堆放、弃置、处理、贮存固体废物。
直接禁止行为
-/
def check_9b3688ca4533_38 : Rule := ⟨.direct, "", "", "在流域河湖管理范围内倾倒、填埋、堆放、弃置、处理、贮存固体废物"⟩
theorem rule_9b3688ca4533_38 (e : Evidence) :
    review check_9b3688ca4533_38 e = .conflict ↔ conflictFacts check_9b3688ca4533_38 e :=
  conflict_iff check_9b3688ca4533_38 e
example : tests check_9b3688ca4533_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十六条（节选）　任何公民、法人和其他组织不得冒用非物质文化遗产代表性项目的代表性传承人的名义开展传承、传播活动。
直接禁止行为
-/
def check_42c965811658_16 : Rule := ⟨.direct, "任何公民、法人和其他组织", "", "冒用非物质文化遗产代表性项目的代表性传承人的名义开展传承、传播活动"⟩
theorem rule_42c965811658_16 (e : Evidence) :
    review check_42c965811658_16 e = .conflict ↔ conflictFacts check_42c965811658_16 e :=
  conflict_iff check_42c965811658_16 e
example : tests check_42c965811658_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
