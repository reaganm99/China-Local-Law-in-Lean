import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第二十四条（节选）　项目投入生产、运行前，项目建设单位应当依托项目碳账户自行组织能效碳效验收，验收未达到审查批准要求的项目不得投入生产或者运行。
同句分段核对义务与禁止
-/
def check_4d16a80d1738_24 : Rule :=
  ⟨⟨"项目投入生产、运行前，项目建设单位", .duty, "依托项目碳账户自行组织能效碳效验收"⟩, ⟨"验收未达到审查批准要求的项目", .ban, "投入生产或者运行"⟩⟩
theorem rule_4d16a80d1738_24 (a b : Evidence) :
    review check_4d16a80d1738_24 a b =
      (interpret check_4d16a80d1738_24.first.mode .yes, interpret check_4d16a80d1738_24.second.mode .yes) ↔
      (a.applies check_4d16a80d1738_24.first = .yes ∧ a.occurrence check_4d16a80d1738_24.first = .yes) ∧
      (b.applies check_4d16a80d1738_24.second = .yes ∧ b.occurrence check_4d16a80d1738_24.second = .yes) :=
  review_iff check_4d16a80d1738_24 a b
example : tests check_4d16a80d1738_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
