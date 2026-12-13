import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第七条（节选）　禁止任何单位和个人哄抢、侵占、损坏、挪用、私分、挥霍浪费、平调或者以其他方式非法占用村集体资产。
直接禁止行为
-/
def check_3983896a840e_7 : Rule := ⟨.direct, "", "", "任何单位和个人哄抢、侵占、损坏、挪用、私分、挥霍浪费、平调或者以其他方式非法占用村集体资产"⟩
theorem rule_3983896a840e_7 (e : Evidence) :
    review check_3983896a840e_7 e = .conflict ↔ conflictFacts check_3983896a840e_7 e :=
  conflict_iff check_3983896a840e_7 e
example : tests check_3983896a840e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十五条（节选）　未成年人的父母或者其他监护人实施家庭教育，不得采取殴打、谩骂、恐吓等方式方法。
直接禁止行为
-/
def check_c3fd5a83cc88_15 : Rule := ⟨.direct, "未成年人的父母或者其他监护人实施家庭教育，", "", "采取殴打、谩骂、恐吓等方式方法"⟩
theorem rule_c3fd5a83cc88_15 (e : Evidence) :
    review check_c3fd5a83cc88_15 e = .conflict ↔ conflictFacts check_c3fd5a83cc88_15 e :=
  conflict_iff check_c3fd5a83cc88_15 e
example : tests check_c3fd5a83cc88_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十三条（节选）　未成年人的父母或者其他监护人，不得拒绝或者怠于履行监护职责。
直接禁止行为
-/
def check_7748fcb17c58_13 : Rule := ⟨.direct, "未成年人的父母或者其他监护人，", "", "拒绝或者怠于履行监护职责"⟩
theorem rule_7748fcb17c58_13 (e : Evidence) :
    review check_7748fcb17c58_13 e = .conflict ↔ conflictFacts check_7748fcb17c58_13 e :=
  conflict_iff check_7748fcb17c58_13 e
example : tests check_7748fcb17c58_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
