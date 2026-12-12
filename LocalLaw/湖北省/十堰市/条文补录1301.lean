import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十三条（节选）　丹江口水库和汉江流域的饮用水水源保护区、自然保护地等区域内，禁止从事畜禽养殖。
直接禁止行为
-/
def check_2fa121d39c19_13 : Rule := ⟨.direct, "丹江口水库和汉江流域的饮用水水源保护区、自然保护地等区域内，", "", "从事畜禽养殖"⟩
theorem rule_2fa121d39c19_13 (e : Evidence) :
    review check_2fa121d39c19_13 e = .conflict ↔ conflictFacts check_2fa121d39c19_13 e :=
  conflict_iff check_2fa121d39c19_13 e
example : tests check_2fa121d39c19_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第三十二条（节选）　禁止在现场动用明火、开关电器、拨打电话等。
直接禁止行为
-/
def check_0a8b83b4af27_32 : Rule := ⟨.direct, "", "", "在现场动用明火、开关电器、拨打电话等"⟩
theorem rule_0a8b83b4af27_32 (e : Evidence) :
    review check_0a8b83b4af27_32 e = .conflict ↔ conflictFacts check_0a8b83b4af27_32 e :=
  conflict_iff check_0a8b83b4af27_32 e
example : tests check_0a8b83b4af27_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第八条（节选）　禁止在生态保护红线区内从事破坏或者可能损害生态环境的开发建设活动。
直接禁止行为
-/
def check_c55f873407d4_8 : Rule := ⟨.direct, "", "", "在生态保护红线区内从事破坏或者可能损害生态环境的开发建设活动"⟩
theorem rule_c55f873407d4_8 (e : Evidence) :
    review check_c55f873407d4_8 e = .conflict ↔ conflictFacts check_c55f873407d4_8 e :=
  conflict_iff check_c55f873407d4_8 e
example : tests check_c55f873407d4_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
