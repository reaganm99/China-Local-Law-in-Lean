import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十条（节选）　新建、扩建的城市供水、排水、二次供水、节约用水工程设施，应当符合国家、行业和地方有关技术标准，并应当与主体工程同时设计、同时施工、同时投入使用。
同句分段核对义务与义务
-/
def check_e7d249ff2f7c_10 : Rule :=
  ⟨⟨"新建、扩建的城市供水、排水、二次供水、节约用水工程设施，", .duty, "符合国家、行业和地方有关技术标准"⟩, ⟨"并", .duty, "与主体工程同时设计、同时施工、同时投入使用"⟩⟩
theorem rule_e7d249ff2f7c_10 (a b : Evidence) :
    review check_e7d249ff2f7c_10 a b =
      (interpret check_e7d249ff2f7c_10.first.mode .yes, interpret check_e7d249ff2f7c_10.second.mode .yes) ↔
      (a.applies check_e7d249ff2f7c_10.first = .yes ∧ a.occurrence check_e7d249ff2f7c_10.first = .yes) ∧
      (b.applies check_e7d249ff2f7c_10.second = .yes ∧ b.occurrence check_e7d249ff2f7c_10.second = .yes) :=
  review_iff check_e7d249ff2f7c_10 a b
example : tests check_e7d249ff2f7c_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第二十五条（节选）　城市供水企业应当保持不间断供水，不得擅自停水。
同句分段核对义务与禁止
-/
def check_e7d249ff2f7c_25 : Rule :=
  ⟨⟨"城市供水企业", .duty, "保持不间断供水"⟩, ⟨"", .ban, "擅自停水"⟩⟩
theorem rule_e7d249ff2f7c_25 (a b : Evidence) :
    review check_e7d249ff2f7c_25 a b =
      (interpret check_e7d249ff2f7c_25.first.mode .yes, interpret check_e7d249ff2f7c_25.second.mode .yes) ↔
      (a.applies check_e7d249ff2f7c_25.first = .yes ∧ a.occurrence check_e7d249ff2f7c_25.first = .yes) ∧
      (b.applies check_e7d249ff2f7c_25.second = .yes ∧ b.occurrence check_e7d249ff2f7c_25.second = .yes) :=
  review_iff check_e7d249ff2f7c_25 a b
example : tests check_e7d249ff2f7c_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十条（节选）　城市供水企业应当按照规定的水价标准和用户实际用水量向用户收取水费，可以委托物业服务单位或其他单位代收水费。
同句分段核对义务与可选行为
-/
def check_e7d249ff2f7c_30 : Rule :=
  ⟨⟨"城市供水企业", .duty, "按照规定的水价标准和用户实际用水量向用户收取水费"⟩, ⟨"", .option, "委托物业服务单位或其他单位代收水费"⟩⟩
theorem rule_e7d249ff2f7c_30 (a b : Evidence) :
    review check_e7d249ff2f7c_30 a b =
      (interpret check_e7d249ff2f7c_30.first.mode .yes, interpret check_e7d249ff2f7c_30.second.mode .yes) ↔
      (a.applies check_e7d249ff2f7c_30.first = .yes ∧ a.occurrence check_e7d249ff2f7c_30.first = .yes) ∧
      (b.applies check_e7d249ff2f7c_30.second = .yes ∧ b.occurrence check_e7d249ff2f7c_30.second = .yes) :=
  review_iff check_e7d249ff2f7c_30 a b
example : tests check_e7d249ff2f7c_30 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十二条（节选）　用户对用水类别、水表计量及水费缴纳有异议的，可以申请城市供水企业查实或校核，城市供水企业应当进行核实并在十日内书面答复用户。
同句分段核对可选行为与义务
-/
def check_e7d249ff2f7c_32 : Rule :=
  ⟨⟨"用户对用水类别、水表计量及水费缴纳有异议的，", .option, "申请城市供水企业查实或校核"⟩, ⟨"城市供水企业", .duty, "进行核实并在十日内书面答复用户"⟩⟩
theorem rule_e7d249ff2f7c_32 (a b : Evidence) :
    review check_e7d249ff2f7c_32 a b =
      (interpret check_e7d249ff2f7c_32.first.mode .yes, interpret check_e7d249ff2f7c_32.second.mode .yes) ↔
      (a.applies check_e7d249ff2f7c_32.first = .yes ∧ a.occurrence check_e7d249ff2f7c_32.first = .yes) ∧
      (b.applies check_e7d249ff2f7c_32.second = .yes ∧ b.occurrence check_e7d249ff2f7c_32.second = .yes) :=
  review_iff check_e7d249ff2f7c_32 a b
example : tests check_e7d249ff2f7c_32 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十二条（节选）　城市污水集中处理单位和有污水处理设施的排水户，应当加强对自有污水处理设施运行情况的管理，不得排放未经处理的污水。
同句分段核对义务与禁止
-/
def check_e7d249ff2f7c_52 : Rule :=
  ⟨⟨"城市污水集中处理单位和有污水处理设施的排水户，", .duty, "加强对自有污水处理设施运行情况的管理"⟩, ⟨"", .ban, "排放未经处理的污水"⟩⟩
theorem rule_e7d249ff2f7c_52 (a b : Evidence) :
    review check_e7d249ff2f7c_52 a b =
      (interpret check_e7d249ff2f7c_52.first.mode .yes, interpret check_e7d249ff2f7c_52.second.mode .yes) ↔
      (a.applies check_e7d249ff2f7c_52.first = .yes ∧ a.occurrence check_e7d249ff2f7c_52.first = .yes) ∧
      (b.applies check_e7d249ff2f7c_52.second = .yes ∧ b.occurrence check_e7d249ff2f7c_52.second = .yes) :=
  review_iff check_e7d249ff2f7c_52 a b
example : tests check_e7d249ff2f7c_52 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
