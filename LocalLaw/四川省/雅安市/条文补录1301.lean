import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第八条（节选）　独立停车场不得擅自停止使用或者挪作他用。
擅自行为限制
-/
def check_27469e382ad1_8 : Rule := ⟨.unilateral, "独立停车场", "擅自", "停止使用或者挪作他用"⟩
theorem rule_27469e382ad1_8 (e : Evidence) :
    review check_27469e382ad1_8 e = .conflict ↔ conflictFacts check_27469e382ad1_8 e :=
  conflict_iff check_27469e382ad1_8 e
example : tests check_27469e382ad1_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十六条（节选）　饲养家禽家畜或者宠物不得影响新村聚居点的容貌秩序、环境卫生和周围居民正常生活。
直接禁止行为
-/
def check_4242d7f52e37_26 : Rule := ⟨.direct, "饲养家禽家畜或者宠物", "", "影响新村聚居点的容貌秩序、环境卫生和周围居民正常生活"⟩
theorem rule_4242d7f52e37_26 (e : Evidence) :
    review check_4242d7f52e37_26 e = .conflict ↔ conflictFacts check_4242d7f52e37_26 e :=
  conflict_iff check_4242d7f52e37_26 e
example : tests check_4242d7f52e37_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
