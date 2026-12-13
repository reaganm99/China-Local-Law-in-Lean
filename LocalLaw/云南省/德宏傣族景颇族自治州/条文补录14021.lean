import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十八条（节选）　村民住宅应当建设卫生厕所，新建、扩建、改建住房应当配套建设污水收集处理池。
同句分段核对义务与义务
-/
def check_15fd050bfd24_18 : Rule :=
  ⟨⟨"村民住宅", .duty, "建设卫生厕所"⟩, ⟨"新建、扩建、改建住房", .duty, "配套建设污水收集处理池"⟩⟩
theorem rule_15fd050bfd24_18 (a b : Evidence) :
    review check_15fd050bfd24_18 a b =
      (interpret check_15fd050bfd24_18.first.mode .yes, interpret check_15fd050bfd24_18.second.mode .yes) ↔
      (a.applies check_15fd050bfd24_18.first = .yes ∧ a.occurrence check_15fd050bfd24_18.first = .yes) ∧
      (b.applies check_15fd050bfd24_18.second = .yes ∧ b.occurrence check_15fd050bfd24_18.second = .yes) :=
  review_iff check_15fd050bfd24_18 a b
example : tests check_15fd050bfd24_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十五条（节选）　县（市）人民政府应当建立与网格员业绩挂钩的绩效奖励和工作补助机制，对10联户网格员可以按照规定发放工作补助。
同句分段核对义务与可选行为
-/
def check_689f1197be44_25 : Rule :=
  ⟨⟨"县（市）人民政府", .duty, "建立与网格员业绩挂钩的绩效奖励和工作补助机制"⟩, ⟨"对10联户网格员", .option, "按照规定发放工作补助"⟩⟩
theorem rule_689f1197be44_25 (a b : Evidence) :
    review check_689f1197be44_25 a b =
      (interpret check_689f1197be44_25.first.mode .yes, interpret check_689f1197be44_25.second.mode .yes) ↔
      (a.applies check_689f1197be44_25.first = .yes ∧ a.occurrence check_689f1197be44_25.first = .yes) ∧
      (b.applies check_689f1197be44_25.second = .yes ∧ b.occurrence check_689f1197be44_25.second = .yes) :=
  review_iff check_689f1197be44_25 a b
example : tests check_689f1197be44_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十七条（节选）　在监督工作中，可以听取本村乡贤能人、热心村民、法律顾问的意见建议，也可以聘请具有审计、法律等相关专业知识的人员或者委托专业鉴定机构、中介机构等开展监督。
同句分段核对可选行为与可选行为
-/
def check_cbceb2a9c5d9_17 : Rule :=
  ⟨⟨"在监督工作中，", .option, "听取本村乡贤能人、热心村民、法律顾问的意见建议"⟩, ⟨"也", .option, "聘请具有审计、法律等相关专业知识的人员或者委托专业鉴定机构、中介机构等开展监督"⟩⟩
theorem rule_cbceb2a9c5d9_17 (a b : Evidence) :
    review check_cbceb2a9c5d9_17 a b =
      (interpret check_cbceb2a9c5d9_17.first.mode .yes, interpret check_cbceb2a9c5d9_17.second.mode .yes) ↔
      (a.applies check_cbceb2a9c5d9_17.first = .yes ∧ a.occurrence check_cbceb2a9c5d9_17.first = .yes) ∧
      (b.applies check_cbceb2a9c5d9_17.second = .yes ∧ b.occurrence check_cbceb2a9c5d9_17.second = .yes) :=
  review_iff check_cbceb2a9c5d9_17 a b
example : tests check_cbceb2a9c5d9_17 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十六条（节选）　对非物质文化遗产代表性项目的利用，应当尊重其原真形式和文化内涵，不得歪曲、贬损、滥用和过度开发。
同句分段核对义务与禁止
-/
def check_1e943acc02a0_26 : Rule :=
  ⟨⟨"对非物质文化遗产代表性项目的利用，", .duty, "尊重其原真形式和文化内涵"⟩, ⟨"", .ban, "歪曲、贬损、滥用和过度开发"⟩⟩
theorem rule_1e943acc02a0_26 (a b : Evidence) :
    review check_1e943acc02a0_26 a b =
      (interpret check_1e943acc02a0_26.first.mode .yes, interpret check_1e943acc02a0_26.second.mode .yes) ↔
      (a.applies check_1e943acc02a0_26.first = .yes ∧ a.occurrence check_1e943acc02a0_26.first = .yes) ∧
      (b.applies check_1e943acc02a0_26.second = .yes ∧ b.occurrence check_1e943acc02a0_26.second = .yes) :=
  review_iff check_1e943acc02a0_26 a b
example : tests check_1e943acc02a0_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
