import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十二条（节选）　禁止随意弃置或者将大件垃圾投放至生活垃圾收集转运设施。
直接禁止行为
-/
def check_d3b3ec594ca7_22 : Rule := ⟨.direct, "", "", "随意弃置或者将大件垃圾投放至生活垃圾收集转运设施"⟩
theorem rule_d3b3ec594ca7_22 (e : Evidence) :
    review check_d3b3ec594ca7_22 e = .conflict ↔ conflictFacts check_d3b3ec594ca7_22 e :=
  conflict_iff check_d3b3ec594ca7_22 e
example : tests check_d3b3ec594ca7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第九条（节选）　能够通过政务共享信息系统获取的材料，政务服务部门不得要求企业重复提供。
直接禁止行为
-/
def check_d43d648e1cc1_9 : Rule := ⟨.direct, "能够通过政务共享信息系统获取的材料，政务服务部门", "", "要求企业重复提供"⟩
theorem rule_d43d648e1cc1_9 (e : Evidence) :
    review check_d43d648e1cc1_9 e = .conflict ↔ conflictFacts check_d43d648e1cc1_9 e :=
  conflict_iff check_d43d648e1cc1_9 e
example : tests check_d43d648e1cc1_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门、单位和经济区管理机构不得向企业作出违法违规的政策承诺。
直接禁止行为
-/
def check_d43d648e1cc1_19 : Rule := ⟨.direct, "市、县（区）人民政府及其有关部门、单位和经济区管理机构", "", "向企业作出违法违规的政策承诺"⟩
theorem rule_d43d648e1cc1_19 (e : Evidence) :
    review check_d43d648e1cc1_19 e = .conflict ↔ conflictFacts check_d43d648e1cc1_19 e :=
  conflict_iff check_d43d648e1cc1_19 e
example : tests check_d43d648e1cc1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十九条（节选）　其他车辆不得占用出租车临时停靠点。
直接禁止行为
-/
def check_489506208185_29 : Rule := ⟨.direct, "其他车辆", "", "占用出租车临时停靠点"⟩
theorem rule_489506208185_29 (e : Evidence) :
    review check_489506208185_29 e = .conflict ↔ conflictFacts check_489506208185_29 e :=
  conflict_iff check_489506208185_29 e
example : tests check_489506208185_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
