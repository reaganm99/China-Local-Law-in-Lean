import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第十二条（节选）　涉企经营许可事项实行清单化管理，禁止违法设定和实施行政许可。
直接禁止行为
-/
def check_99ca78556179_12 : Rule := ⟨.direct, "涉企经营许可事项实行清单化管理，", "", "违法设定和实施行政许可"⟩
theorem rule_99ca78556179_12 (e : Evidence) :
    review check_99ca78556179_12 e = .conflict ↔ conflictFacts check_99ca78556179_12 e :=
  conflict_iff check_99ca78556179_12 e
example : tests check_99ca78556179_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第十二条（节选）　重点管理区内实行养犬登记制度，禁止饲养大型犬、烈性犬。
直接禁止行为
-/
def check_19c6fb9332c4_12 : Rule := ⟨.direct, "重点管理区内实行养犬登记制度，", "", "饲养大型犬、烈性犬"⟩
theorem rule_19c6fb9332c4_12 (e : Evidence) :
    review check_19c6fb9332c4_12 e = .conflict ↔ conflictFacts check_19c6fb9332c4_12 e :=
  conflict_iff check_19c6fb9332c4_12 e
example : tests check_19c6fb9332c4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第十七条（节选）　不可移动南孔文化资源实行原址保护，不得擅自迁移、拆除。
擅自行为限制
-/
def check_a7216d840af1_17 : Rule := ⟨.unilateral, "不可移动南孔文化资源实行原址保护，", "擅自", "迁移、拆除"⟩
theorem rule_a7216d840af1_17 (e : Evidence) :
    review check_a7216d840af1_17 e = .conflict ↔ conflictFacts check_a7216d840af1_17 e :=
  conflict_iff check_a7216d840af1_17 e
example : tests check_a7216d840af1_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第二十六条（节选）　禁止电动自行车进入乘客电梯轿厢。
直接禁止行为
-/
def check_1fa2ea23285b_26 : Rule := ⟨.direct, "", "", "电动自行车进入乘客电梯轿厢"⟩
theorem rule_1fa2ea23285b_26 (e : Evidence) :
    review check_1fa2ea23285b_26 e = .conflict ↔ conflictFacts check_1fa2ea23285b_26 e :=
  conflict_iff check_1fa2ea23285b_26 e
example : tests check_1fa2ea23285b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
