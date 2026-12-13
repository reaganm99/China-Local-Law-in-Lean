import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十三条（节选）　超过三百户的住宅小区，可以以幢、单元为单位推选业主代表，业主代表经书面委托可以代表本片区业主参加业主大会会议。
同句分段核对可选行为与可选行为
-/
def check_098003c0081d_13 : Rule :=
  ⟨⟨"超过三百户的住宅小区，", .option, "以幢、单元为单位推选业主代表"⟩, ⟨"业主代表经书面委托", .option, "代表本片区业主参加业主大会会议"⟩⟩
theorem rule_098003c0081d_13 (a b : Evidence) :
    review check_098003c0081d_13 a b =
      (interpret check_098003c0081d_13.first.mode .yes, interpret check_098003c0081d_13.second.mode .yes) ↔
      (a.applies check_098003c0081d_13.first = .yes ∧ a.occurrence check_098003c0081d_13.first = .yes) ∧
      (b.applies check_098003c0081d_13.second = .yes ∧ b.occurrence check_098003c0081d_13.second = .yes) :=
  review_iff check_098003c0081d_13 a b
example : tests check_098003c0081d_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十九条（节选）　对经依法认定的违法建设，住房城乡建设部门不得通过综合竣工验收备案，不得办理房屋租赁备案。
同句分段核对禁止与禁止
-/
def check_6ac9d1651f08_29 : Rule :=
  ⟨⟨"对经依法认定的违法建设，住房城乡建设部门", .ban, "通过综合竣工验收备案"⟩, ⟨"", .ban, "办理房屋租赁备案"⟩⟩
theorem rule_6ac9d1651f08_29 (a b : Evidence) :
    review check_6ac9d1651f08_29 a b =
      (interpret check_6ac9d1651f08_29.first.mode .yes, interpret check_6ac9d1651f08_29.second.mode .yes) ↔
      (a.applies check_6ac9d1651f08_29.first = .yes ∧ a.occurrence check_6ac9d1651f08_29.first = .yes) ∧
      (b.applies check_6ac9d1651f08_29.second = .yes ∧ b.occurrence check_6ac9d1651f08_29.second = .yes) :=
  review_iff check_6ac9d1651f08_29 a b
example : tests check_6ac9d1651f08_29 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
