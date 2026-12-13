import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第十三条（节选）　推荐、认定、考核和复查反映创新能力的荣誉称号，应当把是否拥有自主专利、是否制定并实施专利制度作为主要条件之一；授予或者推荐授予技术、产品荣誉称号，应当重点审查其是否具有自主专利。
同句分段核对义务与义务
-/
def check_9e9baa383560_13 : Rule :=
  ⟨⟨"推荐、认定、考核和复查反映创新能力的荣誉称号，", .duty, "把是否拥有自主专利、是否制定并实施专利制度作为主要条件之一"⟩, ⟨"授予或者推荐授予技术、产品荣誉称号，", .duty, "重点审查其是否具有自主专利"⟩⟩
theorem rule_9e9baa383560_13 (a b : Evidence) :
    review check_9e9baa383560_13 a b =
      (interpret check_9e9baa383560_13.first.mode .yes, interpret check_9e9baa383560_13.second.mode .yes) ↔
      (a.applies check_9e9baa383560_13.first = .yes ∧ a.occurrence check_9e9baa383560_13.first = .yes) ∧
      (b.applies check_9e9baa383560_13.second = .yes ∧ b.occurrence check_9e9baa383560_13.second = .yes) :=
  review_iff check_9e9baa383560_13 a b
example : tests check_9e9baa383560_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十一条（节选）　经市或者县（市）、上街区人民政府批准，在确保城市公共汽车客运设施用地功能及规模的基础上，可以依法对城市公共汽车客运设施用地进行综合开发，其收益应当用于城市公共汽车客运基础设施建设和运营。
同句分段核对可选行为与义务
-/
def check_30f08d120002_11 : Rule :=
  ⟨⟨"经市或者县（市）、上街区人民政府批准，在确保城市公共汽车客运设施用地功能及规模的基础上，", .option, "依法对城市公共汽车客运设施用地进行综合开发"⟩, ⟨"其收益", .duty, "用于城市公共汽车客运基础设施建设和运营"⟩⟩
theorem rule_30f08d120002_11 (a b : Evidence) :
    review check_30f08d120002_11 a b =
      (interpret check_30f08d120002_11.first.mode .yes, interpret check_30f08d120002_11.second.mode .yes) ↔
      (a.applies check_30f08d120002_11.first = .yes ∧ a.occurrence check_30f08d120002_11.first = .yes) ∧
      (b.applies check_30f08d120002_11.second = .yes ∧ b.occurrence check_30f08d120002_11.second = .yes) :=
  review_iff check_30f08d120002_11 a b
example : tests check_30f08d120002_11 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十二条（节选）　市区内设置的废旧物品临时回收站（点）不得露天存放物品，并保证周围环境的卫生、整洁，当日回收的物品必须在当日二十时至二十四时内运离回收站（点）。
同句分段核对禁止与义务
-/
def check_6c397e3ba8c3_32 : Rule :=
  ⟨⟨"市区内设置的废旧物品临时回收站（点）", .ban, "露天存放物品，并保证周围环境的卫生、整洁"⟩, ⟨"当日回收的物品", .duty, "在当日二十时至二十四时内运离回收站（点）"⟩⟩
theorem rule_6c397e3ba8c3_32 (a b : Evidence) :
    review check_6c397e3ba8c3_32 a b =
      (interpret check_6c397e3ba8c3_32.first.mode .yes, interpret check_6c397e3ba8c3_32.second.mode .yes) ↔
      (a.applies check_6c397e3ba8c3_32.first = .yes ∧ a.occurrence check_6c397e3ba8c3_32.first = .yes) ∧
      (b.applies check_6c397e3ba8c3_32.second = .yes ∧ b.occurrence check_6c397e3ba8c3_32.second = .yes) :=
  review_iff check_6c397e3ba8c3_32 a b
example : tests check_6c397e3ba8c3_32 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十条（节选）　驾驶自行车、电动自行车、残疾人机动轮椅车等非机动车，应当在非机动车车道内行驶；在没有划设非机动车道的道路上，应当靠车行道的右侧行驶。
同句分段核对义务与义务
-/
def check_aa2dbb1b1725_20 : Rule :=
  ⟨⟨"驾驶自行车、电动自行车、残疾人机动轮椅车等非机动车，", .duty, "在非机动车车道内行驶"⟩, ⟨"在没有划设非机动车道的道路上，", .duty, "靠车行道的右侧行驶"⟩⟩
theorem rule_aa2dbb1b1725_20 (a b : Evidence) :
    review check_aa2dbb1b1725_20 a b =
      (interpret check_aa2dbb1b1725_20.first.mode .yes, interpret check_aa2dbb1b1725_20.second.mode .yes) ↔
      (a.applies check_aa2dbb1b1725_20.first = .yes ∧ a.occurrence check_aa2dbb1b1725_20.first = .yes) ∧
      (b.applies check_aa2dbb1b1725_20.second = .yes ∧ b.occurrence check_aa2dbb1b1725_20.second = .yes) :=
  review_iff check_aa2dbb1b1725_20 a b
example : tests check_aa2dbb1b1725_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
