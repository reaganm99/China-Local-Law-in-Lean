import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第五条（节选）　任何组织和个人有权对破坏凤凰山公园的行为进行劝阻、制止并向管理机构反映，有权对管理机构不履行保护职责的情况进行投诉、举报。
同句分段核对权利与权利
-/
def check_7f17e2c29315_5 : Rule :=
  ⟨⟨"任何组织和个人", .right, "对破坏凤凰山公园的行为进行劝阻、制止并向管理机构反映"⟩, ⟨"", .right, "对管理机构不履行保护职责的情况进行投诉、举报"⟩⟩
theorem rule_7f17e2c29315_5 (a b : Evidence) :
    review check_7f17e2c29315_5 a b =
      (interpret check_7f17e2c29315_5.first.mode .yes, interpret check_7f17e2c29315_5.second.mode .yes) ↔
      (a.applies check_7f17e2c29315_5.first = .yes ∧ a.occurrence check_7f17e2c29315_5.first = .yes) ∧
      (b.applies check_7f17e2c29315_5.second = .yes ∧ b.occurrence check_7f17e2c29315_5.second = .yes) :=
  review_iff check_7f17e2c29315_5 a b
example : tests check_7f17e2c29315_5 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十八条（节选）　供水、供电等生产经营企业不得为违法建设提供供水、供电服务，其他单位和个人不得私自为违法建设提供水、电接驳。
同句分段核对禁止与禁止
-/
def check_a47651b214d0_18 : Rule :=
  ⟨⟨"供水、供电等生产经营企业", .ban, "为违法建设提供供水、供电服务"⟩, ⟨"其他单位和个人", .ban, "私自为违法建设提供水、电接驳"⟩⟩
theorem rule_a47651b214d0_18 (a b : Evidence) :
    review check_a47651b214d0_18 a b =
      (interpret check_a47651b214d0_18.first.mode .yes, interpret check_a47651b214d0_18.second.mode .yes) ↔
      (a.applies check_a47651b214d0_18.first = .yes ∧ a.occurrence check_a47651b214d0_18.first = .yes) ∧
      (b.applies check_a47651b214d0_18.second = .yes ∧ b.occurrence check_a47651b214d0_18.second = .yes) :=
  review_iff check_a47651b214d0_18 a b
example : tests check_a47651b214d0_18 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
