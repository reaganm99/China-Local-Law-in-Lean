import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十一条（节选）　城市道路的工程设计、施工及工程监理等单位，应当具备与工程规模相应的资质等级，设计、施工、监理应当执行国家和地方制定的技术标准、规范和规程。
同句分段核对义务与义务
-/
def check_683f3652a228_11 : Rule :=
  ⟨⟨"城市道路的工程设计、施工及工程监理等单位，", .duty, "具备与工程规模相应的资质等级"⟩, ⟨"设计、施工、监理", .duty, "执行国家和地方制定的技术标准、规范和规程"⟩⟩
theorem rule_683f3652a228_11 (a b : Evidence) :
    review check_683f3652a228_11 a b =
      (interpret check_683f3652a228_11.first.mode .yes, interpret check_683f3652a228_11.second.mode .yes) ↔
      (a.applies check_683f3652a228_11.first = .yes ∧ a.occurrence check_683f3652a228_11.first = .yes) ∧
      (b.applies check_683f3652a228_11.second = .yes ∧ b.occurrence check_683f3652a228_11.second = .yes) :=
  review_iff check_683f3652a228_11 a b
example : tests check_683f3652a228_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十八条（节选）　对文物保护单位进行修缮的，使用人或者所有人应当将修缮计划和方案报相应的文物行政主管部门批准，批准前应当征求上一级文物行政主管部门的意见。
同句分段核对义务与义务
-/
def check_1205c19a06f3_18 : Rule :=
  ⟨⟨"对文物保护单位进行修缮的，使用人或者所有人", .duty, "将修缮计划和方案报相应的文物行政主管部门批准"⟩, ⟨"批准前", .duty, "征求上一级文物行政主管部门的意见"⟩⟩
theorem rule_1205c19a06f3_18 (a b : Evidence) :
    review check_1205c19a06f3_18 a b =
      (interpret check_1205c19a06f3_18.first.mode .yes, interpret check_1205c19a06f3_18.second.mode .yes) ↔
      (a.applies check_1205c19a06f3_18.first = .yes ∧ a.occurrence check_1205c19a06f3_18.first = .yes) ∧
      (b.applies check_1205c19a06f3_18.second = .yes ∧ b.occurrence check_1205c19a06f3_18.second = .yes) :=
  review_iff check_1205c19a06f3_18 a b
example : tests check_1205c19a06f3_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十五条（节选）　老年人有权依法处理自己的财产，赡养人、扶养人不得因对老年人处理财产的行为有异议而拒绝履行赡养、扶养义务。
同句分段核对权利与禁止
-/
def check_5e3c948f57b0_15 : Rule :=
  ⟨⟨"老年人", .right, "依法处理自己的财产"⟩, ⟨"赡养人、扶养人", .ban, "因对老年人处理财产的行为有异议而拒绝履行赡养、扶养义务"⟩⟩
theorem rule_5e3c948f57b0_15 (a b : Evidence) :
    review check_5e3c948f57b0_15 a b =
      (interpret check_5e3c948f57b0_15.first.mode .yes, interpret check_5e3c948f57b0_15.second.mode .yes) ↔
      (a.applies check_5e3c948f57b0_15.first = .yes ∧ a.occurrence check_5e3c948f57b0_15.first = .yes) ∧
      (b.applies check_5e3c948f57b0_15.second = .yes ∧ b.occurrence check_5e3c948f57b0_15.second = .yes) :=
  review_iff check_5e3c948f57b0_15 a b
example : tests check_5e3c948f57b0_15 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

end LocalLaw.Supplement
