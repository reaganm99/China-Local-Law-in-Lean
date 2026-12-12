import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十二条（节选）　一般保护的历史建筑，不得改变建筑的外部造型、色彩和重要饰面材料构件。
直接禁止行为
-/
def check_336cf44b95eb_32 : Rule := ⟨.direct, "一般保护的历史建筑，", "", "改变建筑的外部造型、色彩和重要饰面材料构件"⟩
theorem rule_336cf44b95eb_32 (e : Evidence) :
    review check_336cf44b95eb_32 e = .conflict ↔ conflictFacts check_336cf44b95eb_32 e :=
  conflict_iff check_336cf44b95eb_32 e
example : tests check_336cf44b95eb_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十三条（节选）　禁止向饮用水源及河道、湖泊等水域排放污水。
直接禁止行为
-/
def check_873902405857_43 : Rule := ⟨.direct, "", "", "向饮用水源及河道、湖泊等水域排放污水"⟩
theorem rule_873902405857_43 (e : Evidence) :
    review check_873902405857_43 e = .conflict ↔ conflictFacts check_873902405857_43 e :=
  conflict_iff check_873902405857_43 e
example : tests check_873902405857_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十八条（节选）　禁止任何公民、法人和其他组织侵占、破坏列入保护名录的遗址、遗迹、建（构）筑物、实物、资料等彩灯文化资源。
直接禁止行为
-/
def check_0c4a4018ba94_18 : Rule := ⟨.direct, "", "", "任何公民、法人和其他组织侵占、破坏列入保护名录的遗址、遗迹、建（构）筑物、实物、资料等彩灯文化资源"⟩
theorem rule_0c4a4018ba94_18 (e : Evidence) :
    review check_0c4a4018ba94_18 e = .conflict ↔ conflictFacts check_0c4a4018ba94_18 e :=
  conflict_iff check_0c4a4018ba94_18 e
example : tests check_0c4a4018ba94_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
