import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十九条（节选）　规划新建中小学校、幼儿园应当避免在主要干道设置主出入口，校门外侧应当设置人流缓冲区。
同句分段核对义务与义务
-/
def check_2e9d104412a2_19 : Rule :=
  ⟨⟨"规划新建中小学校、幼儿园", .duty, "避免在主要干道设置主出入口"⟩, ⟨"校门外侧", .duty, "设置人流缓冲区"⟩⟩
theorem rule_2e9d104412a2_19 (a b : Evidence) :
    review check_2e9d104412a2_19 a b =
      (interpret check_2e9d104412a2_19.first.mode .yes, interpret check_2e9d104412a2_19.second.mode .yes) ↔
      (a.applies check_2e9d104412a2_19.first = .yes ∧ a.occurrence check_2e9d104412a2_19.first = .yes) ∧
      (b.applies check_2e9d104412a2_19.second = .yes ∧ b.occurrence check_2e9d104412a2_19.second = .yes) :=
  review_iff check_2e9d104412a2_19 a b
example : tests check_2e9d104412a2_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第八条（节选）　经市、县、区人民政府批准，在确保城市公共汽车客运设施用地功能及规模的基础上，可以依法对城市公共汽车客运设施用地进行综合开发，其收益应当用于城市公共汽车客运基础设施建设和运营。
同句分段核对可选行为与义务
-/
def check_a33f5a33cc2b_8 : Rule :=
  ⟨⟨"经市、县、区人民政府批准，在确保城市公共汽车客运设施用地功能及规模的基础上，", .option, "依法对城市公共汽车客运设施用地进行综合开发"⟩, ⟨"其收益", .duty, "用于城市公共汽车客运基础设施建设和运营"⟩⟩
theorem rule_a33f5a33cc2b_8 (a b : Evidence) :
    review check_a33f5a33cc2b_8 a b =
      (interpret check_a33f5a33cc2b_8.first.mode .yes, interpret check_a33f5a33cc2b_8.second.mode .yes) ↔
      (a.applies check_a33f5a33cc2b_8.first = .yes ∧ a.occurrence check_a33f5a33cc2b_8.first = .yes) ∧
      (b.applies check_a33f5a33cc2b_8.second = .yes ∧ b.occurrence check_a33f5a33cc2b_8.second = .yes) :=
  review_iff check_a33f5a33cc2b_8 a b
example : tests check_a33f5a33cc2b_8 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
