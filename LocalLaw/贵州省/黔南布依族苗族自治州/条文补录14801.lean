import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十一条（节选）　幼儿园建设应当充分考虑通风、采光、日照、安全，保障适龄儿童身心健康和教育教学功能，建筑形式和建筑风格应当符合适龄儿童特点和体现当地民族文化特色。
同句分段核对义务与义务
-/
def check_25a9e8f2d5c8_21 : Rule :=
  ⟨⟨"幼儿园建设", .duty, "充分考虑通风、采光、日照、安全，保障适龄儿童身心健康和教育教学功能"⟩, ⟨"建筑形式和建筑风格", .duty, "符合适龄儿童特点和体现当地民族文化特色"⟩⟩
theorem rule_25a9e8f2d5c8_21 (a b : Evidence) :
    review check_25a9e8f2d5c8_21 a b =
      (interpret check_25a9e8f2d5c8_21.first.mode .yes, interpret check_25a9e8f2d5c8_21.second.mode .yes) ↔
      (a.applies check_25a9e8f2d5c8_21.first = .yes ∧ a.occurrence check_25a9e8f2d5c8_21.first = .yes) ∧
      (b.applies check_25a9e8f2d5c8_21.second = .yes ∧ b.occurrence check_25a9e8f2d5c8_21.second = .yes) :=
  review_iff check_25a9e8f2d5c8_21 a b
example : tests check_25a9e8f2d5c8_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
