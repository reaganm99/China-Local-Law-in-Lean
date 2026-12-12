import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第二十条（节选）　禁止未依法取得排污许可证或者违反排污许可证规定排放水污染物。
直接禁止行为
-/
def check_5322ac292f95_20 : Rule := ⟨.direct, "", "", "未依法取得排污许可证或者违反排污许可证规定排放水污染物"⟩
theorem rule_5322ac292f95_20 (e : Evidence) :
    review check_5322ac292f95_20 e = .conflict ↔ conflictFacts check_5322ac292f95_20 e :=
  conflict_iff check_5322ac292f95_20 e
example : tests check_5322ac292f95_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第三十条（节选）　禁止在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品。
直接禁止行为
-/
def check_5322ac292f95_30 : Rule := ⟨.direct, "", "", "在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品"⟩
theorem rule_5322ac292f95_30 (e : Evidence) :
    review check_5322ac292f95_30 e = .conflict ↔ conflictFacts check_5322ac292f95_30 e :=
  conflict_iff check_5322ac292f95_30 e
example : tests check_5322ac292f95_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
