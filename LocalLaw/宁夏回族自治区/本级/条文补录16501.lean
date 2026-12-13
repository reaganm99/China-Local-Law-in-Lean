import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十二条（节选）　审计机关在审计工作中，可以提请公安、财政、自然资源、生态环境、海关、税务、市场监督管理等部门协助，有关部门应当予以协助。
并列分句核对可选行为与义务
-/
def check_4fb2fbdb2a09_32 : Rule :=
  ⟨⟨"审计机关在审计工作中，", .option, "提请公安、财政、自然资源、生态环境、海关、税务、市场监督管理等部门协助"⟩, ⟨"有关部门", .duty, "予以协助"⟩⟩
theorem rule_4fb2fbdb2a09_32 (a b : Evidence) :
    review check_4fb2fbdb2a09_32 a b =
      (interpret check_4fb2fbdb2a09_32.first.mode .yes, interpret check_4fb2fbdb2a09_32.second.mode .yes) ↔
      (a.applies check_4fb2fbdb2a09_32.first = .yes ∧ a.occurrence check_4fb2fbdb2a09_32.first = .yes) ∧
      (b.applies check_4fb2fbdb2a09_32.second = .yes ∧ b.occurrence check_4fb2fbdb2a09_32.second = .yes) :=
  review_iff check_4fb2fbdb2a09_32 a b
example : tests check_4fb2fbdb2a09_32 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十三条（节选）　对可能影响防洪、行洪安全的行为，县级以上人民政府水行政主管部门或者防汛指挥机构在必要时，可以采取应急防洪避险措施，公安、交通等部门应当给予配合。
并列分句核对可选行为与义务
-/
def check_1c7120a31bcb_23 : Rule :=
  ⟨⟨"对可能影响防洪、行洪安全的行为，县级以上人民政府水行政主管部门或者防汛指挥机构在必要时，", .option, "采取应急防洪避险措施"⟩, ⟨"公安、交通等部门", .duty, "给予配合"⟩⟩
theorem rule_1c7120a31bcb_23 (a b : Evidence) :
    review check_1c7120a31bcb_23 a b =
      (interpret check_1c7120a31bcb_23.first.mode .yes, interpret check_1c7120a31bcb_23.second.mode .yes) ↔
      (a.applies check_1c7120a31bcb_23.first = .yes ∧ a.occurrence check_1c7120a31bcb_23.first = .yes) ∧
      (b.applies check_1c7120a31bcb_23.second = .yes ∧ b.occurrence check_1c7120a31bcb_23.second = .yes) :=
  review_iff check_1c7120a31bcb_23 a b
example : tests check_1c7120a31bcb_23 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十六条（节选）　公安机关交通管理部门应当公开办事制度、办事程序，应当建立执法质量考核评议、执法责任制和执法过错追究制度，加强对交通警察执法活动的监督制约，防止和纠正道路交通安全执法中的违法或者不当行为。
并列分句核对义务与义务
-/
def check_50e39f718b2e_76 : Rule :=
  ⟨⟨"公安机关交通管理部门", .duty, "公开办事制度、办事程序"⟩, ⟨"", .duty, "建立执法质量考核评议、执法责任制和执法过错追究制度，加强对交通警察执法活动的监督制约，防止和纠正道路交通安全执法中的违法或者不当行为"⟩⟩
theorem rule_50e39f718b2e_76 (a b : Evidence) :
    review check_50e39f718b2e_76 a b =
      (interpret check_50e39f718b2e_76.first.mode .yes, interpret check_50e39f718b2e_76.second.mode .yes) ↔
      (a.applies check_50e39f718b2e_76.first = .yes ∧ a.occurrence check_50e39f718b2e_76.first = .yes) ∧
      (b.applies check_50e39f718b2e_76.second = .yes ∧ b.occurrence check_50e39f718b2e_76.second = .yes) :=
  review_iff check_50e39f718b2e_76 a b
example : tests check_50e39f718b2e_76 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
