import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第七条（节选）　对侵犯职工合法权益的，职工有权申请调解、劳动仲裁和提起诉讼，工会应当为职工提供法律服务。
同句分段核对权利与义务
-/
def check_7cbb41a6faf5_7 : Rule :=
  ⟨⟨"对侵犯职工合法权益的，职工", .right, "申请调解、劳动仲裁和提起诉讼"⟩, ⟨"工会", .duty, "为职工提供法律服务"⟩⟩
theorem rule_7cbb41a6faf5_7 (a b : Evidence) :
    review check_7cbb41a6faf5_7 a b =
      (interpret check_7cbb41a6faf5_7.first.mode .yes, interpret check_7cbb41a6faf5_7.second.mode .yes) ↔
      (a.applies check_7cbb41a6faf5_7.first = .yes ∧ a.occurrence check_7cbb41a6faf5_7.first = .yes) ∧
      (b.applies check_7cbb41a6faf5_7.second = .yes ∧ b.occurrence check_7cbb41a6faf5_7.second = .yes) :=
  review_iff check_7cbb41a6faf5_7 a b
example : tests check_7cbb41a6faf5_7 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十五条（节选）　国有及国有控股企业的董事会、监事会和经理（厂长）应当尊重职工（代表）大会的决定，不得作出与职工（代表）大会在其职权范围内依法作出的决定相抵触的决定。
同句分段核对义务与禁止
-/
def check_7cbb41a6faf5_15 : Rule :=
  ⟨⟨"国有及国有控股企业的董事会、监事会和经理（厂长）", .duty, "尊重职工（代表）大会的决定"⟩, ⟨"", .ban, "作出与职工（代表）大会在其职权范围内依法作出的决定相抵触的决定"⟩⟩
theorem rule_7cbb41a6faf5_15 (a b : Evidence) :
    review check_7cbb41a6faf5_15 a b =
      (interpret check_7cbb41a6faf5_15.first.mode .yes, interpret check_7cbb41a6faf5_15.second.mode .yes) ↔
      (a.applies check_7cbb41a6faf5_15.first = .yes ∧ a.occurrence check_7cbb41a6faf5_15.first = .yes) ∧
      (b.applies check_7cbb41a6faf5_15.second = .yes ∧ b.occurrence check_7cbb41a6faf5_15.second = .yes) :=
  review_iff check_7cbb41a6faf5_15 a b
example : tests check_7cbb41a6faf5_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第九条（节选）　编制中小学校、幼儿园布局专项规划，应当广泛征求专家、公众和有关部门的意见；必要时，应当进行听证。
同句分段核对义务与义务
-/
def check_9ad8c88dbd6b_9 : Rule :=
  ⟨⟨"编制中小学校、幼儿园布局专项规划，", .duty, "广泛征求专家、公众和有关部门的意见"⟩, ⟨"必要时，", .duty, "进行听证"⟩⟩
theorem rule_9ad8c88dbd6b_9 (a b : Evidence) :
    review check_9ad8c88dbd6b_9 a b =
      (interpret check_9ad8c88dbd6b_9.first.mode .yes, interpret check_9ad8c88dbd6b_9.second.mode .yes) ↔
      (a.applies check_9ad8c88dbd6b_9.first = .yes ∧ a.occurrence check_9ad8c88dbd6b_9.first = .yes) ∧
      (b.applies check_9ad8c88dbd6b_9.second = .yes ∧ b.occurrence check_9ad8c88dbd6b_9.second = .yes) :=
  review_iff check_9ad8c88dbd6b_9 a b
example : tests check_9ad8c88dbd6b_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十一条（节选）　当事人对地质矿产行政主管部门作出的具体行政行为不服的，可以依法申请复议，也可以依法直接向人民法院起诉。
同句分段核对可选行为与可选行为
-/
def check_5a6081d19124_31 : Rule :=
  ⟨⟨"当事人对地质矿产行政主管部门作出的具体行政行为不服的，", .option, "依法申请复议"⟩, ⟨"也", .option, "依法直接向人民法院起诉"⟩⟩
theorem rule_5a6081d19124_31 (a b : Evidence) :
    review check_5a6081d19124_31 a b =
      (interpret check_5a6081d19124_31.first.mode .yes, interpret check_5a6081d19124_31.second.mode .yes) ↔
      (a.applies check_5a6081d19124_31.first = .yes ∧ a.occurrence check_5a6081d19124_31.first = .yes) ∧
      (b.applies check_5a6081d19124_31.second = .yes ∧ b.occurrence check_5a6081d19124_31.second = .yes) :=
  review_iff check_5a6081d19124_31 a b
example : tests check_5a6081d19124_31 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十四条（节选）　热经营企业不得擅自停业、歇业；确需停业、歇业的，应当在当年供热开始之日六个月前向供热行政主管部门提出申请。
同句分段核对禁止与义务
-/
def check_1a591a385af0_24 : Rule :=
  ⟨⟨"热经营企业", .ban, "擅自停业、歇业"⟩, ⟨"确需停业、歇业的，", .duty, "在当年供热开始之日六个月前向供热行政主管部门提出申请"⟩⟩
theorem rule_1a591a385af0_24 (a b : Evidence) :
    review check_1a591a385af0_24 a b =
      (interpret check_1a591a385af0_24.first.mode .yes, interpret check_1a591a385af0_24.second.mode .yes) ↔
      (a.applies check_1a591a385af0_24.first = .yes ∧ a.occurrence check_1a591a385af0_24.first = .yes) ∧
      (b.applies check_1a591a385af0_24.second = .yes ∧ b.occurrence check_1a591a385af0_24.second = .yes) :=
  review_iff check_1a591a385af0_24 a b
example : tests check_1a591a385af0_24 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十五条（节选）　向热生产企业、热经营企业供应水、电、燃气等单位，应当保障供应，不得擅自中断。
同句分段核对义务与禁止
-/
def check_1a591a385af0_25 : Rule :=
  ⟨⟨"向热生产企业、热经营企业供应水、电、燃气等单位，", .duty, "保障供应"⟩, ⟨"", .ban, "擅自中断"⟩⟩
theorem rule_1a591a385af0_25 (a b : Evidence) :
    review check_1a591a385af0_25 a b =
      (interpret check_1a591a385af0_25.first.mode .yes, interpret check_1a591a385af0_25.second.mode .yes) ↔
      (a.applies check_1a591a385af0_25.first = .yes ∧ a.occurrence check_1a591a385af0_25.first = .yes) ∧
      (b.applies check_1a591a385af0_25.second = .yes ∧ b.occurrence check_1a591a385af0_25.second = .yes) :=
  review_iff check_1a591a385af0_25 a b
example : tests check_1a591a385af0_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十七条（节选）　供热期间热生产企业、热经营企业应当按照合同约定连续稳定供热，不得擅自中断或者停止供热。
同句分段核对义务与禁止
-/
def check_1a591a385af0_27 : Rule :=
  ⟨⟨"供热期间热生产企业、热经营企业", .duty, "按照合同约定连续稳定供热"⟩, ⟨"", .ban, "擅自中断或者停止供热"⟩⟩
theorem rule_1a591a385af0_27 (a b : Evidence) :
    review check_1a591a385af0_27 a b =
      (interpret check_1a591a385af0_27.first.mode .yes, interpret check_1a591a385af0_27.second.mode .yes) ↔
      (a.applies check_1a591a385af0_27.first = .yes ∧ a.occurrence check_1a591a385af0_27.first = .yes) ∧
      (b.applies check_1a591a385af0_27.second = .yes ∧ b.occurrence check_1a591a385af0_27.second = .yes) :=
  review_iff check_1a591a385af0_27 a b
example : tests check_1a591a385af0_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
