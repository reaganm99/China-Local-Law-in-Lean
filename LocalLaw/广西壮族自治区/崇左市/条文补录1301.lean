import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第二十条（节选）　本市城市建成区、县人民政府所在地镇建成区原则上不得设置用于销售食用农产品的临时经营场所。
直接禁止行为
-/
def check_c26643a69b90_20 : Rule := ⟨.direct, "本市城市建成区、县人民政府所在地镇建成区原则上", "", "设置用于销售食用农产品的临时经营场所"⟩
theorem rule_c26643a69b90_20 (e : Evidence) :
    review check_c26643a69b90_20 e = .conflict ↔ conflictFacts check_c26643a69b90_20 e :=
  conflict_iff check_c26643a69b90_20 e
example : tests check_c26643a69b90_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第十三条（节选）　禁止向道路、桥梁、公共场地、公共绿地、农田、渠道、河流、水库等非指定场地倾倒、堆放建筑垃圾。
直接禁止行为
-/
def check_7f7b2673f39b_13 : Rule := ⟨.direct, "", "", "向道路、桥梁、公共场地、公共绿地、农田、渠道、河流、水库等非指定场地倾倒、堆放建筑垃圾"⟩
theorem rule_7f7b2673f39b_13 (e : Evidence) :
    review check_7f7b2673f39b_13 e = .conflict ↔ conflictFacts check_7f7b2673f39b_13 e :=
  conflict_iff check_7f7b2673f39b_13 e
example : tests check_7f7b2673f39b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十三条（节选）　禁止在白头叶猴栖息地范围内的水体丢弃农药、农药包装物或者清洗施药器械。
直接禁止行为
-/
def check_719c4c6a3d9c_23 : Rule := ⟨.direct, "", "", "在白头叶猴栖息地范围内的水体丢弃农药、农药包装物或者清洗施药器械"⟩
theorem rule_719c4c6a3d9c_23 (e : Evidence) :
    review check_719c4c6a3d9c_23 e = .conflict ↔ conflictFacts check_719c4c6a3d9c_23 e :=
  conflict_iff check_719c4c6a3d9c_23 e
example : tests check_719c4c6a3d9c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
