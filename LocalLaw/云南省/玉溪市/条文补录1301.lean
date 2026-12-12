import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十一条（节选）　不得在河道管理范围、饮用水水源保护区、村庄主要道路两侧搭建畜禽养殖棚圈。
直接禁止行为
-/
def check_2d4b794c1475_31 : Rule := ⟨.direct, "", "", "在河道管理范围、饮用水水源保护区、村庄主要道路两侧搭建畜禽养殖棚圈"⟩
theorem rule_2d4b794c1475_31 (e : Evidence) :
    review check_2d4b794c1475_31 e = .conflict ↔ conflictFacts check_2d4b794c1475_31 e :=
  conflict_iff check_2d4b794c1475_31 e
example : tests check_2d4b794c1475_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第十五条（节选）　在保护区内，禁止设置排污口。
直接禁止行为
-/
def check_db6e3f0fe175_15 : Rule := ⟨.direct, "在保护区内，", "", "设置排污口"⟩
theorem rule_db6e3f0fe175_15 (e : Evidence) :
    review check_db6e3f0fe175_15 e = .conflict ↔ conflictFacts check_db6e3f0fe175_15 e :=
  conflict_iff check_db6e3f0fe175_15 e
example : tests check_db6e3f0fe175_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十二条（节选）　禁止以歪曲、贬损、丑化等方式利用革命遗址。
直接禁止行为
-/
def check_5db6512e4cd0_32 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等方式利用革命遗址"⟩
theorem rule_5db6512e4cd0_32 (e : Evidence) :
    review check_5db6512e4cd0_32 e = .conflict ↔ conflictFacts check_5db6512e4cd0_32 e :=
  conflict_iff check_5db6512e4cd0_32 e
example : tests check_5db6512e4cd0_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
