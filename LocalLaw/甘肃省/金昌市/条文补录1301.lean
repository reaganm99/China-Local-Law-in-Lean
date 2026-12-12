import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第五条（节选）　严格管理区内，禁止繁殖、饲养、经营禁养犬。
直接禁止行为
-/
def check_2f4a81e183ee_5 : Rule := ⟨.direct, "严格管理区内，", "", "繁殖、饲养、经营禁养犬"⟩
theorem rule_2f4a81e183ee_5 (e : Evidence) :
    review check_2f4a81e183ee_5 e = .conflict ↔ conflictFacts check_2f4a81e183ee_5 e :=
  conflict_iff check_2f4a81e183ee_5 e
example : tests check_2f4a81e183ee_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第三十三条（节选）　禁止在居民小区设立犬只养殖、销售、培训、展览、表演等场所。
直接禁止行为
-/
def check_2f4a81e183ee_33 : Rule := ⟨.direct, "", "", "在居民小区设立犬只养殖、销售、培训、展览、表演等场所"⟩
theorem rule_2f4a81e183ee_33 (e : Evidence) :
    review check_2f4a81e183ee_33 e = .conflict ↔ conflictFacts check_2f4a81e183ee_33 e :=
  conflict_iff check_2f4a81e183ee_33 e
example : tests check_2f4a81e183ee_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第四十条（节选）　城市建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽。
直接禁止行为
-/
def check_70b5883bd33c_40 : Rule := ⟨.direct, "城市建成区内", "", "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽"⟩
theorem rule_70b5883bd33c_40 (e : Evidence) :
    review check_70b5883bd33c_40 e = .conflict ↔ conflictFacts check_70b5883bd33c_40 e :=
  conflict_iff check_70b5883bd33c_40 e
example : tests check_70b5883bd33c_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
