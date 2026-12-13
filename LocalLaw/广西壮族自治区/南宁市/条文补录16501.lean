import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二十二条（节选）　对确认患有狂犬病的，检测机构应当报告农业农村行政主管部门，农业农村行政主管部门应当对患病犬只依法采取扑灭措施，并进行无害化处理。
并列分句核对义务与义务
-/
def check_858182c09009_22 : Rule :=
  ⟨⟨"对确认患有狂犬病的，检测机构", .duty, "报告农业农村行政主管部门"⟩, ⟨"农业农村行政主管部门", .duty, "对患病犬只依法采取扑灭措施，并进行无害化处理"⟩⟩
theorem rule_858182c09009_22 (a b : Evidence) :
    review check_858182c09009_22 a b =
      (interpret check_858182c09009_22.first.mode .yes, interpret check_858182c09009_22.second.mode .yes) ↔
      (a.applies check_858182c09009_22.first = .yes ∧ a.occurrence check_858182c09009_22.first = .yes) ∧
      (b.applies check_858182c09009_22.second = .yes ∧ b.occurrence check_858182c09009_22.second = .yes) :=
  review_iff check_858182c09009_22 a b
example : tests check_858182c09009_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
