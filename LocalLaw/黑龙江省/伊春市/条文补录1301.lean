import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十二条（节选）　附属绿化工程完成的时间，不得晚于主体工程竣工后的下一个绿化季节。
直接禁止行为
-/
def check_e84057daca7b_12 : Rule := ⟨.direct, "附属绿化工程完成的时间，", "", "晚于主体工程竣工后的下一个绿化季节"⟩
theorem rule_e84057daca7b_12 (e : Evidence) :
    review check_e84057daca7b_12 e = .conflict ↔ conflictFacts check_e84057daca7b_12 e :=
  conflict_iff check_e84057daca7b_12 e
example : tests check_e84057daca7b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十六条（节选）　禁止向江河、湖泊、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存废弃食用菌包。
直接禁止行为
-/
def check_104cfee60a20_16 : Rule := ⟨.direct, "", "", "向江河、湖泊、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存废弃食用菌包"⟩
theorem rule_104cfee60a20_16 (e : Evidence) :
    review check_104cfee60a20_16 e = .conflict ↔ conflictFacts check_104cfee60a20_16 e :=
  conflict_iff check_104cfee60a20_16 e
example : tests check_104cfee60a20_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
