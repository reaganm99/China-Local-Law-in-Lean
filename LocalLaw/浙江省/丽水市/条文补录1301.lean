import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第十四条（节选）　禁止个人饲养烈性犬。
直接禁止行为
-/
def check_839a5fcdf7d8_14 : Rule := ⟨.direct, "", "", "个人饲养烈性犬"⟩
theorem rule_839a5fcdf7d8_14 (e : Evidence) :
    review check_839a5fcdf7d8_14 e = .conflict ↔ conflictFacts check_839a5fcdf7d8_14 e :=
  conflict_iff check_839a5fcdf7d8_14 e
example : tests check_839a5fcdf7d8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第二十五条（节选）　禁止设立犬只养殖场所。
直接禁止行为
-/
def check_839a5fcdf7d8_25 : Rule := ⟨.direct, "", "", "设立犬只养殖场所"⟩
theorem rule_839a5fcdf7d8_25 (e : Evidence) :
    review check_839a5fcdf7d8_25 e = .conflict ↔ conflictFacts check_839a5fcdf7d8_25 e :=
  conflict_iff check_839a5fcdf7d8_25 e
example : tests check_839a5fcdf7d8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第十六条（节选）　遗址保护范围和建设控制地带内，不得葬坟、修墓（含立碑）。
直接禁止行为
-/
def check_81adc6cd3826_16 : Rule := ⟨.direct, "遗址保护范围和建设控制地带内，", "", "葬坟、修墓（含立碑）"⟩
theorem rule_81adc6cd3826_16 (e : Evidence) :
    review check_81adc6cd3826_16 e = .conflict ↔ conflictFacts check_81adc6cd3826_16 e :=
  conflict_iff check_81adc6cd3826_16 e
example : tests check_81adc6cd3826_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十六条（节选）　禁止以歪曲、贬损、丑化等方式利用革命遗址。
直接禁止行为
-/
def check_73fbb7c1012e_26 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等方式利用革命遗址"⟩
theorem rule_73fbb7c1012e_26 (e : Evidence) :
    review check_73fbb7c1012e_26 e = .conflict ↔ conflictFacts check_73fbb7c1012e_26 e :=
  conflict_iff check_73fbb7c1012e_26 e
example : tests check_73fbb7c1012e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
