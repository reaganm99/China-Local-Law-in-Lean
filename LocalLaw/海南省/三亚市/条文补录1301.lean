import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十八条（节选）　禁止携带烈性犬、大型犬等具有攻击性或者恐吓性的动物进入公园。
直接禁止行为
-/
def check_e0227a6c11db_28 : Rule := ⟨.direct, "", "", "携带烈性犬、大型犬等具有攻击性或者恐吓性的动物进入公园"⟩
theorem rule_e0227a6c11db_28 (e : Evidence) :
    review check_e0227a6c11db_28 e = .conflict ↔ conflictFacts check_e0227a6c11db_28 e :=
  conflict_iff check_e0227a6c11db_28 e
example : tests check_e0227a6c11db_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第二十八条（节选）　禁止在市区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家畜家禽。
直接禁止行为
-/
def check_d457c7ee24ad_28 : Rule := ⟨.direct, "", "", "在市区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家畜家禽"⟩
theorem rule_d457c7ee24ad_28 (e : Evidence) :
    review check_d457c7ee24ad_28 e = .conflict ↔ conflictFacts check_d457c7ee24ad_28 e :=
  conflict_iff check_d457c7ee24ad_28 e
example : tests check_d457c7ee24ad_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第二十九条（节选）　禁止在室内公共场所和公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所吸烟（含电子烟）。
直接禁止行为
-/
def check_d457c7ee24ad_29 : Rule := ⟨.direct, "", "", "在室内公共场所和公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所吸烟（含电子烟）"⟩
theorem rule_d457c7ee24ad_29 (e : Evidence) :
    review check_d457c7ee24ad_29 e = .conflict ↔ conflictFacts check_d457c7ee24ad_29 e :=
  conflict_iff check_d457c7ee24ad_29 e
example : tests check_d457c7ee24ad_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
