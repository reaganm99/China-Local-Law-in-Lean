import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十六条（节选）　禁止在风景名胜区、地质遗迹保护区、水源保护地、自然保护区、文物保护单位、自然和历史文化遗产区域以及铁路、高速公路及主要交通干道两侧可视范围内开采矿产资源。
直接禁止行为
-/
def check_94a8a79196ed_26 : Rule := ⟨.direct, "", "", "在风景名胜区、地质遗迹保护区、水源保护地、自然保护区、文物保护单位、自然和历史文化遗产区域以及铁路、高速公路及主要交通干道两侧可视范围内开采矿产资源"⟩
theorem rule_94a8a79196ed_26 (e : Evidence) :
    review check_94a8a79196ed_26 e = .conflict ↔ conflictFacts check_94a8a79196ed_26 e :=
  conflict_iff check_94a8a79196ed_26 e
example : tests check_94a8a79196ed_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第十七条（节选）　在大运河世界文化遗产核心区、缓冲区内不得建设危害大运河世界文化遗产安全或者污染大运河世界文化遗产环境的设施。
直接禁止行为
-/
def check_635aa00eeb3c_17 : Rule := ⟨.direct, "在大运河世界文化遗产核心区、缓冲区内", "", "建设危害大运河世界文化遗产安全或者污染大运河世界文化遗产环境的设施"⟩
theorem rule_635aa00eeb3c_17 (e : Evidence) :
    review check_635aa00eeb3c_17 e = .conflict ↔ conflictFacts check_635aa00eeb3c_17 e :=
  conflict_iff check_635aa00eeb3c_17 e
example : tests check_635aa00eeb3c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第二十一条（节选）　禁止在树木、地面、电杆、建筑物、构筑物或者其他设施上任意刻画、涂写、张贴。
直接禁止行为
-/
def check_a1d6f6b3aecc_21 : Rule := ⟨.direct, "", "", "在树木、地面、电杆、建筑物、构筑物或者其他设施上任意刻画、涂写、张贴"⟩
theorem rule_a1d6f6b3aecc_21 (e : Evidence) :
    review check_a1d6f6b3aecc_21 e = .conflict ↔ conflictFacts check_a1d6f6b3aecc_21 e :=
  conflict_iff check_a1d6f6b3aecc_21 e
example : tests check_a1d6f6b3aecc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十五条（节选）　严格控制建设项目占用水域，非基础设施建设项目不得占用依法划定的重要水域。
直接禁止行为
-/
def check_28af1bb4ab61_25 : Rule := ⟨.direct, "严格控制建设项目占用水域，非基础设施建设项目", "", "占用依法划定的重要水域"⟩
theorem rule_28af1bb4ab61_25 (e : Evidence) :
    review check_28af1bb4ab61_25 e = .conflict ↔ conflictFacts check_28af1bb4ab61_25 e :=
  conflict_iff check_28af1bb4ab61_25 e
example : tests check_28af1bb4ab61_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
