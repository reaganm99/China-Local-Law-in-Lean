import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十四条（节选）　大研古城内，自行车和人力三轮车等非机动车辆应当下车推行，不得随意停放。
同句分段核对义务与禁止
-/
def check_94c6a4fb732b_24 : Rule :=
  ⟨⟨"大研古城内，自行车和人力三轮车等非机动车辆", .duty, "下车推行"⟩, ⟨"", .ban, "随意停放"⟩⟩
theorem rule_94c6a4fb732b_24 (a b : Evidence) :
    review check_94c6a4fb732b_24 a b =
      (interpret check_94c6a4fb732b_24.first.mode .yes, interpret check_94c6a4fb732b_24.second.mode .yes) ↔
      (a.applies check_94c6a4fb732b_24.first = .yes ∧ a.occurrence check_94c6a4fb732b_24.first = .yes) ∧
      (b.applies check_94c6a4fb732b_24.second = .yes ∧ b.occurrence check_94c6a4fb732b_24.second = .yes) :=
  review_iff check_94c6a4fb732b_24 a b
example : tests check_94c6a4fb732b_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十七条（节选）　招标人应当在评标前24小时内抽取评标专家并组成评标委员会，评标前不得将评标内容告知评标委员会成员。
同句分段核对义务与禁止
-/
def check_9f542fa7761f_27 : Rule :=
  ⟨⟨"招标人", .duty, "在评标前24小时内抽取评标专家并组成评标委员会"⟩, ⟨"评标前", .ban, "将评标内容告知评标委员会成员"⟩⟩
theorem rule_9f542fa7761f_27 (a b : Evidence) :
    review check_9f542fa7761f_27 a b =
      (interpret check_9f542fa7761f_27.first.mode .yes, interpret check_9f542fa7761f_27.second.mode .yes) ↔
      (a.applies check_9f542fa7761f_27.first = .yes ∧ a.occurrence check_9f542fa7761f_27.first = .yes) ∧
      (b.applies check_9f542fa7761f_27.second = .yes ∧ b.occurrence check_9f542fa7761f_27.second = .yes) :=
  review_iff check_9f542fa7761f_27 a b
example : tests check_9f542fa7761f_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十三条（节选）　协商不成的，任何一方可以申请有关部门协调处理，也可以向人民法院起诉。
同句分段核对可选行为与可选行为
-/
def check_b5cedd6ce132_33 : Rule :=
  ⟨⟨"协商不成的，任何一方", .option, "申请有关部门协调处理"⟩, ⟨"也", .option, "向人民法院起诉"⟩⟩
theorem rule_b5cedd6ce132_33 (a b : Evidence) :
    review check_b5cedd6ce132_33 a b =
      (interpret check_b5cedd6ce132_33.first.mode .yes, interpret check_b5cedd6ce132_33.second.mode .yes) ↔
      (a.applies check_b5cedd6ce132_33.first = .yes ∧ a.occurrence check_b5cedd6ce132_33.first = .yes) ∧
      (b.applies check_b5cedd6ce132_33.second = .yes ∧ b.occurrence check_b5cedd6ce132_33.second = .yes) :=
  review_iff check_b5cedd6ce132_33 a b
example : tests check_b5cedd6ce132_33 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
