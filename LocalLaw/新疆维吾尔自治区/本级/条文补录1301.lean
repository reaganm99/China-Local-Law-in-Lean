import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第四条（节选）　寡妇有再结婚的自由，任何人不得以任何借口进行干涉。
直接禁止行为
-/
def check_886bbaeca13d_4 : Rule := ⟨.direct, "寡妇有再结婚的自由，任何人", "", "以任何借口进行干涉"⟩
theorem rule_886bbaeca13d_4 (e : Evidence) :
    review check_886bbaeca13d_4 e = .conflict ↔ conflictFacts check_886bbaeca13d_4 e :=
  conflict_iff check_886bbaeca13d_4 e
example : tests check_886bbaeca13d_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第五条（节选）　禁止买卖婚姻和借婚姻索取财物。
直接禁止行为
-/
def check_886bbaeca13d_5 : Rule := ⟨.direct, "", "", "买卖婚姻和借婚姻索取财物"⟩
theorem rule_886bbaeca13d_5 (e : Evidence) :
    review check_886bbaeca13d_5 e = .conflict ↔ conflictFacts check_886bbaeca13d_5 e :=
  conflict_iff check_886bbaeca13d_5 e
example : tests check_886bbaeca13d_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第六条（节选）　禁止一方用口头或文字通知对方的方法离婚。
直接禁止行为
-/
def check_886bbaeca13d_6 : Rule := ⟨.direct, "", "", "一方用口头或文字通知对方的方法离婚"⟩
theorem rule_886bbaeca13d_6 (e : Evidence) :
    review check_886bbaeca13d_6 e = .conflict ↔ conflictFacts check_886bbaeca13d_6 e :=
  conflict_iff check_886bbaeca13d_6 e
example : tests check_886bbaeca13d_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第七条（节选）　禁止宗教干涉婚姻家庭。
直接禁止行为
-/
def check_886bbaeca13d_7 : Rule := ⟨.direct, "", "", "宗教干涉婚姻家庭"⟩
theorem rule_886bbaeca13d_7 (e : Evidence) :
    review check_886bbaeca13d_7 e = .conflict ↔ conflictFacts check_886bbaeca13d_7 e :=
  conflict_iff check_886bbaeca13d_7 e
example : tests check_886bbaeca13d_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第八条（节选）　禁止未达结婚年龄的男女预先订婚。
直接禁止行为
-/
def check_886bbaeca13d_8 : Rule := ⟨.direct, "", "", "未达结婚年龄的男女预先订婚"⟩
theorem rule_886bbaeca13d_8 (e : Evidence) :
    review check_886bbaeca13d_8 e = .conflict ↔ conflictFacts check_886bbaeca13d_8 e :=
  conflict_iff check_886bbaeca13d_8 e
example : tests check_886bbaeca13d_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
