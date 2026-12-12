import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第十条（节选）　禁止养犬区是指机关办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园等区域。
直接禁止行为
-/
def check_30107d6f4044_10 : Rule := ⟨.direct, "", "", "养犬区是指机关办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园等区域"⟩
theorem rule_30107d6f4044_10 (e : Evidence) :
    review check_30107d6f4044_10 e = .conflict ↔ conflictFacts check_30107d6f4044_10 e :=
  conflict_iff check_30107d6f4044_10 e
example : tests check_30107d6f4044_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第十一条（节选）　严格管理区内，不得饲养、繁殖、经营禁养犬只。
直接禁止行为
-/
def check_30107d6f4044_11 : Rule := ⟨.direct, "严格管理区内，", "", "饲养、繁殖、经营禁养犬只"⟩
theorem rule_30107d6f4044_11 (e : Evidence) :
    review check_30107d6f4044_11 e = .conflict ↔ conflictFacts check_30107d6f4044_11 e :=
  conflict_iff check_30107d6f4044_11 e
example : tests check_30107d6f4044_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十七条（节选）　领养人不得销售、屠杀、遗弃领养犬只。
直接禁止行为
-/
def check_30107d6f4044_37 : Rule := ⟨.direct, "领养人", "", "销售、屠杀、遗弃领养犬只"⟩
theorem rule_30107d6f4044_37 (e : Evidence) :
    review check_30107d6f4044_37 e = .conflict ↔ conflictFacts check_30107d6f4044_37 e :=
  conflict_iff check_30107d6f4044_37 e
example : tests check_30107d6f4044_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第四十二条（节选）　禁止在居民小区、商住楼内设立从事犬只养殖、销售、诊疗、培训、展览、表演等活动场所。
直接禁止行为
-/
def check_30107d6f4044_42 : Rule := ⟨.direct, "", "", "在居民小区、商住楼内设立从事犬只养殖、销售、诊疗、培训、展览、表演等活动场所"⟩
theorem rule_30107d6f4044_42 (e : Evidence) :
    review check_30107d6f4044_42 e = .conflict ↔ conflictFacts check_30107d6f4044_42 e :=
  conflict_iff check_30107d6f4044_42 e
example : tests check_30107d6f4044_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二十五条（节选）　禁止在古树名木保护范围内新建、扩建建（构）筑物。
直接禁止行为
-/
def check_a498fa4a2b5b_25 : Rule := ⟨.direct, "", "", "在古树名木保护范围内新建、扩建建（构）筑物"⟩
theorem rule_a498fa4a2b5b_25 (e : Evidence) :
    review check_a498fa4a2b5b_25 e = .conflict ↔ conflictFacts check_a498fa4a2b5b_25 e :=
  conflict_iff check_a498fa4a2b5b_25 e
example : tests check_a498fa4a2b5b_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十六条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_a55d12502045_16 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_a55d12502045_16 (e : Evidence) :
    review check_a55d12502045_16 e = .conflict ↔ conflictFacts check_a55d12502045_16 e :=
  conflict_iff check_a55d12502045_16 e
example : tests check_a55d12502045_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
