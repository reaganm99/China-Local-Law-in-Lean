import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第八条（节选）　农贸市场不得擅自改变用途。
擅自行为限制
-/
def check_28c996611771_8 : Rule := ⟨.unilateral, "农贸市场", "擅自", "改变用途"⟩
theorem rule_28c996611771_8 (e : Evidence) :
    review check_28c996611771_8 e = .conflict ↔ conflictFacts check_28c996611771_8 e :=
  conflict_iff check_28c996611771_8 e
example : tests check_28c996611771_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二十二条（节选）　甜城湖保护范围内禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
直接禁止行为
-/
def check_5df02355e17d_22 : Rule := ⟨.direct, "甜城湖保护范围内", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_5df02355e17d_22 (e : Evidence) :
    review check_5df02355e17d_22 e = .conflict ↔ conflictFacts check_5df02355e17d_22 e :=
  conflict_iff check_5df02355e17d_22 e
example : tests check_5df02355e17d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二十三条（节选）　甜城湖保护范围内禁止从事采砂活动。
直接禁止行为
-/
def check_5df02355e17d_23 : Rule := ⟨.direct, "甜城湖保护范围内", "", "从事采砂活动"⟩
theorem rule_5df02355e17d_23 (e : Evidence) :
    review check_5df02355e17d_23 e = .conflict ↔ conflictFacts check_5df02355e17d_23 e :=
  conflict_iff check_5df02355e17d_23 e
example : tests check_5df02355e17d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二十四条（节选）　在甜城湖保护范围水域内的船舶，不得向湖区水体排放、倾倒废水、垃圾等废弃物。
直接禁止行为
-/
def check_5df02355e17d_24 : Rule := ⟨.direct, "在甜城湖保护范围水域内的船舶，", "", "向湖区水体排放、倾倒废水、垃圾等废弃物"⟩
theorem rule_5df02355e17d_24 (e : Evidence) :
    review check_5df02355e17d_24 e = .conflict ↔ conflictFacts check_5df02355e17d_24 e :=
  conflict_iff check_5df02355e17d_24 e
example : tests check_5df02355e17d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第二十一条（节选）　复制、拓印、拍摄石窟石刻，不得对石窟石刻造成损害。
直接禁止行为
-/
def check_6023f0a55c06_21 : Rule := ⟨.direct, "复制、拓印、拍摄石窟石刻，", "", "对石窟石刻造成损害"⟩
theorem rule_6023f0a55c06_21 (e : Evidence) :
    review check_6023f0a55c06_21 e = .conflict ↔ conflictFacts check_6023f0a55c06_21 e :=
  conflict_iff check_6023f0a55c06_21 e
example : tests check_6023f0a55c06_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
