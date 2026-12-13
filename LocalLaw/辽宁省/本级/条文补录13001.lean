import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十四条（节选）　主席团或者代表联合提名均应当以书面形式提出候选人，提名人应当如实介绍所提名的候选人的情况，并对代表提出的问题作必要的说明。
同句分段核对义务与义务
-/
def check_43e1d2b81e64_44 : Rule :=
  ⟨⟨"主席团或者代表联合提名均", .duty, "以书面形式提出候选人"⟩, ⟨"提名人", .duty, "如实介绍所提名的候选人的情况，并对代表提出的问题作必要的说明"⟩⟩
theorem rule_43e1d2b81e64_44 (a b : Evidence) :
    review check_43e1d2b81e64_44 a b =
      (interpret check_43e1d2b81e64_44.first.mode .yes, interpret check_43e1d2b81e64_44.second.mode .yes) ↔
      (a.applies check_43e1d2b81e64_44.first = .yes ∧ a.occurrence check_43e1d2b81e64_44.first = .yes) ∧
      (b.applies check_43e1d2b81e64_44.second = .yes ∧ b.occurrence check_43e1d2b81e64_44.second = .yes) :=
  review_iff check_43e1d2b81e64_44 a b
example : tests check_43e1d2b81e64_44 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二十五条（节选）　企业和公众依法享有获取政务信息的权利，并有权咨询有关情况以及查阅、复制有关资料，政府有关部门应当依法提供免费查询服务。
同句分段核对权利与义务
-/
def check_40647c718fb4_25 : Rule :=
  ⟨⟨"企业和公众依法享有获取政务信息的权利，并", .right, "咨询有关情况以及查阅、复制有关资料"⟩, ⟨"政府有关部门", .duty, "依法提供免费查询服务"⟩⟩
theorem rule_40647c718fb4_25 (a b : Evidence) :
    review check_40647c718fb4_25 a b =
      (interpret check_40647c718fb4_25.first.mode .yes, interpret check_40647c718fb4_25.second.mode .yes) ↔
      (a.applies check_40647c718fb4_25.first = .yes ∧ a.occurrence check_40647c718fb4_25.first = .yes) ∧
      (b.applies check_40647c718fb4_25.second = .yes ∧ b.occurrence check_40647c718fb4_25.second = .yes) :=
  review_iff check_40647c718fb4_25 a b
example : tests check_40647c718fb4_25 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十二条（节选）　农业研究开发机构的布局应当逐步按自然区划调整设置，其科学研究、技术开发、推广服务工作应当与生产发展紧密结合。
同句分段核对义务与义务
-/
def check_6624395082bc_32 : Rule :=
  ⟨⟨"农业研究开发机构的布局", .duty, "逐步按自然区划调整设置"⟩, ⟨"其科学研究、技术开发、推广服务工作", .duty, "与生产发展紧密结合"⟩⟩
theorem rule_6624395082bc_32 (a b : Evidence) :
    review check_6624395082bc_32 a b =
      (interpret check_6624395082bc_32.first.mode .yes, interpret check_6624395082bc_32.second.mode .yes) ↔
      (a.applies check_6624395082bc_32.first = .yes ∧ a.occurrence check_6624395082bc_32.first = .yes) ∧
      (b.applies check_6624395082bc_32.second = .yes ∧ b.occurrence check_6624395082bc_32.second = .yes) :=
  review_iff check_6624395082bc_32 a b
example : tests check_6624395082bc_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十二条（节选）　主要林木品种在推广应用前应当通过国家级或者省级审定，申请者可以直接申请省级审定或者国家级审定。
同句分段核对义务与可选行为
-/
def check_ad0f5e45c51b_12 : Rule :=
  ⟨⟨"主要林木品种在推广应用前", .duty, "通过国家级或者省级审定"⟩, ⟨"申请者", .option, "直接申请省级审定或者国家级审定"⟩⟩
theorem rule_ad0f5e45c51b_12 (a b : Evidence) :
    review check_ad0f5e45c51b_12 a b =
      (interpret check_ad0f5e45c51b_12.first.mode .yes, interpret check_ad0f5e45c51b_12.second.mode .yes) ↔
      (a.applies check_ad0f5e45c51b_12.first = .yes ∧ a.occurrence check_ad0f5e45c51b_12.first = .yes) ∧
      (b.applies check_ad0f5e45c51b_12.second = .yes ∧ b.occurrence check_ad0f5e45c51b_12.second = .yes) :=
  review_iff check_ad0f5e45c51b_12 a b
example : tests check_ad0f5e45c51b_12 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十九条（节选）　在架空线路下和地下电（光）缆线路上，电信业务经营者对新植危及电信线路安全的树木，可以无偿修剪、截干或者伐除；对原有危及电信线路安全的树木，经有关部门批准可以修剪、截干或者伐除，并按有关规定给予补偿。
同句分段核对可选行为与可选行为
-/
def check_d7c453eee350_39 : Rule :=
  ⟨⟨"在架空线路下和地下电（光）缆线路上，电信业务经营者对新植危及电信线路安全的树木，", .option, "无偿修剪、截干或者伐除"⟩, ⟨"对原有危及电信线路安全的树木，经有关部门批准", .option, "修剪、截干或者伐除，并按有关规定给予补偿"⟩⟩
theorem rule_d7c453eee350_39 (a b : Evidence) :
    review check_d7c453eee350_39 a b =
      (interpret check_d7c453eee350_39.first.mode .yes, interpret check_d7c453eee350_39.second.mode .yes) ↔
      (a.applies check_d7c453eee350_39.first = .yes ∧ a.occurrence check_d7c453eee350_39.first = .yes) ∧
      (b.applies check_d7c453eee350_39.second = .yes ∧ b.occurrence check_d7c453eee350_39.second = .yes) :=
  review_iff check_d7c453eee350_39 a b
example : tests check_d7c453eee350_39 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十四条（节选）　生产、销售定量盛装、包装的商品，必须在盛装、包装物上标明内装商品的净量值，商品标识的计量偏差必须符合国家有关规定。
同句分段核对义务与义务
-/
def check_f7b27afeea21_24 : Rule :=
  ⟨⟨"生产、销售定量盛装、包装的商品，", .duty, "在盛装、包装物上标明内装商品的净量值"⟩, ⟨"商品标识的计量偏差", .duty, "符合国家有关规定"⟩⟩
theorem rule_f7b27afeea21_24 (a b : Evidence) :
    review check_f7b27afeea21_24 a b =
      (interpret check_f7b27afeea21_24.first.mode .yes, interpret check_f7b27afeea21_24.second.mode .yes) ↔
      (a.applies check_f7b27afeea21_24.first = .yes ∧ a.occurrence check_f7b27afeea21_24.first = .yes) ∧
      (b.applies check_f7b27afeea21_24.second = .yes ∧ b.occurrence check_f7b27afeea21_24.second = .yes) :=
  review_iff check_f7b27afeea21_24 a b
example : tests check_f7b27afeea21_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
