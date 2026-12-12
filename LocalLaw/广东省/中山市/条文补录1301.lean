import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十七条（节选）　禁止在失信惩戒措施清单外违法违规实施惩戒措施。
直接禁止行为
-/
def check_29b4573f3cc0_47 : Rule := ⟨.direct, "", "", "在失信惩戒措施清单外违法违规实施惩戒措施"⟩
theorem rule_29b4573f3cc0_47 (e : Evidence) :
    review check_29b4573f3cc0_47 e = .conflict ↔ conflictFacts check_29b4573f3cc0_47 e :=
  conflict_iff check_29b4573f3cc0_47 e
example : tests check_29b4573f3cc0_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第十条（节选）　禁止向生活垃圾收集设施投放工业固体废物。
直接禁止行为
-/
def check_1d254aee1dd1_10 : Rule := ⟨.direct, "", "", "向生活垃圾收集设施投放工业固体废物"⟩
theorem rule_1d254aee1dd1_10 (e : Evidence) :
    review check_1d254aee1dd1_10 e = .conflict ↔ conflictFacts check_1d254aee1dd1_10 e :=
  conflict_iff check_1d254aee1dd1_10 e
example : tests check_1d254aee1dd1_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第二十九条（节选）　禁止损坏环境卫生设施。
直接禁止行为
-/
def check_1efbe0267573_29 : Rule := ⟨.direct, "", "", "损坏环境卫生设施"⟩
theorem rule_1efbe0267573_29 (e : Evidence) :
    review check_1efbe0267573_29 e = .conflict ↔ conflictFacts check_1efbe0267573_29 e :=
  conflict_iff check_1efbe0267573_29 e
example : tests check_1efbe0267573_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十四条（节选）　在雨水、污水分流地区，不得将污水排入公共雨水管网。
直接禁止行为
-/
def check_90f6773ccffc_24 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入公共雨水管网"⟩
theorem rule_90f6773ccffc_24 (e : Evidence) :
    review check_90f6773ccffc_24 e = .conflict ↔ conflictFacts check_90f6773ccffc_24 e :=
  conflict_iff check_90f6773ccffc_24 e
example : tests check_90f6773ccffc_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第三十五条（节选）　禁止向内河涌排放、倾倒工业废渣、城镇垃圾和其他废弃物。
直接禁止行为
-/
def check_a0789d8a85d8_35 : Rule := ⟨.direct, "", "", "向内河涌排放、倾倒工业废渣、城镇垃圾和其他废弃物"⟩
theorem rule_a0789d8a85d8_35 (e : Evidence) :
    review check_a0789d8a85d8_35 e = .conflict ↔ conflictFacts check_a0789d8a85d8_35 e :=
  conflict_iff check_a0789d8a85d8_35 e
example : tests check_a0789d8a85d8_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
