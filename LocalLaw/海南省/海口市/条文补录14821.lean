import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十六条（节选）　禁止生产、销售或者使用国家明令淘汰的耗水量高的工艺、设备和产品。
直接禁止行为
-/
def check_e7d249ff2f7c_66 : Rule := ⟨.direct, "", "", "生产、销售或者使用国家明令淘汰的耗水量高的工艺、设备和产品"⟩
theorem rule_e7d249ff2f7c_66 (e : Evidence) :
    review check_e7d249ff2f7c_66 e = .conflict ↔ conflictFacts check_e7d249ff2f7c_66 e :=
  conflict_iff check_e7d249ff2f7c_66 e
example : tests check_e7d249ff2f7c_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第九条（节选）　未确定使用管理单位的电梯不得投入使用。
直接禁止行为
-/
def check_fd313632330b_9 : Rule := ⟨.direct, "未确定使用管理单位的电梯", "", "投入使用"⟩
theorem rule_fd313632330b_9 (e : Evidence) :
    review check_fd313632330b_9 e = .conflict ↔ conflictFacts check_fd313632330b_9 e :=
  conflict_iff check_fd313632330b_9 e
example : tests check_fd313632330b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
