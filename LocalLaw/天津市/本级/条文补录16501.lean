import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三十条（节选）　国家规定超过一定规模的危险性较大的分部分项工程的风险点位施工过程中，建设单位项目负责人、施工单位负责人和工程监理单位项目负责人应当现场带班，工程监理单位应当进行旁站监理。
并列分句核对义务与义务
-/
def check_a0e88c5e36be_30 : Rule :=
  ⟨⟨"国家规定超过一定规模的危险性较大的分部分项工程的风险点位施工过程中，建设单位项目负责人、施工单位负责人和工程监理单位项目负责人", .duty, "现场带班"⟩, ⟨"工程监理单位", .duty, "进行旁站监理"⟩⟩
theorem rule_a0e88c5e36be_30 (a b : Evidence) :
    review check_a0e88c5e36be_30 a b =
      (interpret check_a0e88c5e36be_30.first.mode .yes, interpret check_a0e88c5e36be_30.second.mode .yes) ↔
      (a.applies check_a0e88c5e36be_30.first = .yes ∧ a.occurrence check_a0e88c5e36be_30.first = .yes) ∧
      (b.applies check_a0e88c5e36be_30.second = .yes ∧ b.occurrence check_a0e88c5e36be_30.second = .yes) :=
  review_iff check_a0e88c5e36be_30 a b
example : tests check_a0e88c5e36be_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第三十条（节选）　风能、太阳能等气候资源开发利用应当符合生态环境保护的要求，项目建设单位应当防止工程实施对生物多样性、候鸟迁徙、区域气候环境以及居民生产生活等的不利影响，做好项目建成后的修复、恢复等工作。
并列分句核对义务与义务
-/
def check_b1d0296d60e2_30 : Rule :=
  ⟨⟨"风能、太阳能等气候资源开发利用", .duty, "符合生态环境保护的要求"⟩, ⟨"项目建设单位", .duty, "防止工程实施对生物多样性、候鸟迁徙、区域气候环境以及居民生产生活等的不利影响，做好项目建成后的修复、恢复等工作"⟩⟩
theorem rule_b1d0296d60e2_30 (a b : Evidence) :
    review check_b1d0296d60e2_30 a b =
      (interpret check_b1d0296d60e2_30.first.mode .yes, interpret check_b1d0296d60e2_30.second.mode .yes) ↔
      (a.applies check_b1d0296d60e2_30.first = .yes ∧ a.occurrence check_b1d0296d60e2_30.first = .yes) ∧
      (b.applies check_b1d0296d60e2_30.second = .yes ∧ b.occurrence check_b1d0296d60e2_30.second = .yes) :=
  review_iff check_b1d0296d60e2_30 a b
example : tests check_b1d0296d60e2_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十五条（节选）　不及时消除隐患可能严重威胁公共安全的，城市管理部门、市公用事业管理部门以及其他有关部门和单位应当依法采取措施，及时组织消除隐患，有关单位和个人应当予以配合。
并列分句核对义务与义务
-/
def check_df29656f29ec_55 : Rule :=
  ⟨⟨"不及时消除隐患可能严重威胁公共安全的，城市管理部门、市公用事业管理部门以及其他有关部门和单位", .duty, "依法采取措施，及时组织消除隐患"⟩, ⟨"有关单位和个人", .duty, "予以配合"⟩⟩
theorem rule_df29656f29ec_55 (a b : Evidence) :
    review check_df29656f29ec_55 a b =
      (interpret check_df29656f29ec_55.first.mode .yes, interpret check_df29656f29ec_55.second.mode .yes) ↔
      (a.applies check_df29656f29ec_55.first = .yes ∧ a.occurrence check_df29656f29ec_55.first = .yes) ∧
      (b.applies check_df29656f29ec_55.second = .yes ∧ b.occurrence check_df29656f29ec_55.second = .yes) :=
  review_iff check_df29656f29ec_55 a b
example : tests check_df29656f29ec_55 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第十四条（节选）　客运经营者和危险货物运输经营者应当统一管理、调度车辆和驾驶人员，统一财务管理，不得允许其他单位或者个人的道路运输车辆挂靠本单位经营。
并列分句核对义务与禁止
-/
def check_b31ded5f9ff3_14 : Rule :=
  ⟨⟨"客运经营者和危险货物运输经营者", .duty, "统一管理、调度车辆和驾驶人员，统一财务管理"⟩, ⟨"", .ban, "允许其他单位或者个人的道路运输车辆挂靠本单位经营"⟩⟩
theorem rule_b31ded5f9ff3_14 (a b : Evidence) :
    review check_b31ded5f9ff3_14 a b =
      (interpret check_b31ded5f9ff3_14.first.mode .yes, interpret check_b31ded5f9ff3_14.second.mode .yes) ↔
      (a.applies check_b31ded5f9ff3_14.first = .yes ∧ a.occurrence check_b31ded5f9ff3_14.first = .yes) ∧
      (b.applies check_b31ded5f9ff3_14.second = .yes ∧ b.occurrence check_b31ded5f9ff3_14.second = .yes) :=
  review_iff check_b31ded5f9ff3_14 a b
example : tests check_b31ded5f9ff3_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
