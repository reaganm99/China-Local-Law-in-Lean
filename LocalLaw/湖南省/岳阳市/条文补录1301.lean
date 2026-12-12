import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十九条（节选）　禁止在九华山、火庙山、文庙山、白鹤山取土等破坏山体风貌的行为；
直接禁止行为
-/
def check_6327cbbf263b_19 : Rule := ⟨.direct, "", "", "在九华山、火庙山、文庙山、白鹤山取土等破坏山体风貌的行为"⟩
theorem rule_6327cbbf263b_19 (e : Evidence) :
    review check_6327cbbf263b_19 e = .conflict ↔ conflictFacts check_6327cbbf263b_19 e :=
  conflict_iff check_6327cbbf263b_19 e
example : tests check_6327cbbf263b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十六条（节选）　禁止任何单位和个人进入核心区从事与保护区保护和管理无关的活动。
直接禁止行为
-/
def check_6c24c17b7428_26 : Rule := ⟨.direct, "", "", "任何单位和个人进入核心区从事与保护区保护和管理无关的活动"⟩
theorem rule_6c24c17b7428_26 (e : Evidence) :
    review check_6c24c17b7428_26 e = .conflict ↔ conflictFacts check_6c24c17b7428_26 e :=
  conflict_iff check_6c24c17b7428_26 e
example : tests check_6c24c17b7428_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三十二条（节选）　严禁开设与保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_6c24c17b7428_32 : Rule := ⟨.direct, "", "", "开设与保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_6c24c17b7428_32 (e : Evidence) :
    review check_6c24c17b7428_32 e = .conflict ↔ conflictFacts check_6c24c17b7428_32 e :=
  conflict_iff check_6c24c17b7428_32 e
example : tests check_6c24c17b7428_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三十四条（节选）　实验区内不得建设污染环境、破坏资源或者景观的生产设施；
直接禁止行为
-/
def check_6c24c17b7428_34 : Rule := ⟨.direct, "实验区内", "", "建设污染环境、破坏资源或者景观的生产设施"⟩
theorem rule_6c24c17b7428_34 (e : Evidence) :
    review check_6c24c17b7428_34 e = .conflict ↔ conflictFacts check_6c24c17b7428_34 e :=
  conflict_iff check_6c24c17b7428_34 e
example : tests check_6c24c17b7428_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第六条（节选）　重点管理区内不得饲养、携带烈性犬、大型犬等禁养犬只。
直接禁止行为
-/
def check_76c4aca612f7_6 : Rule := ⟨.direct, "重点管理区内", "", "饲养、携带烈性犬、大型犬等禁养犬只"⟩
theorem rule_76c4aca612f7_6 (e : Evidence) :
    review check_76c4aca612f7_6 e = .conflict ↔ conflictFacts check_76c4aca612f7_6 e :=
  conflict_iff check_76c4aca612f7_6 e
example : tests check_76c4aca612f7_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十四条（节选）　在运输过程中不得遗撒、泄漏物料。
直接禁止行为
-/
def check_0aa6eda68f80_24 : Rule := ⟨.direct, "在运输过程中", "", "遗撒、泄漏物料"⟩
theorem rule_0aa6eda68f80_24 (e : Evidence) :
    review check_0aa6eda68f80_24 e = .conflict ↔ conflictFacts check_0aa6eda68f80_24 e :=
  conflict_iff check_0aa6eda68f80_24 e
example : tests check_0aa6eda68f80_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
