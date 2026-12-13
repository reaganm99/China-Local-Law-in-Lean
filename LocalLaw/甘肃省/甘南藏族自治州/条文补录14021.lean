import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第八条（节选）　任何单位或者个人不得擅自变更用途，不得分割、转让、抵押。
同句分段核对禁止与禁止
-/
def check_594403bd1123_8 : Rule :=
  ⟨⟨"任何单位或者个人", .ban, "擅自变更用途"⟩, ⟨"", .ban, "分割、转让、抵押"⟩⟩
theorem rule_594403bd1123_8 (a b : Evidence) :
    review check_594403bd1123_8 a b =
      (interpret check_594403bd1123_8.first.mode .yes, interpret check_594403bd1123_8.second.mode .yes) ↔
      (a.applies check_594403bd1123_8.first = .yes ∧ a.occurrence check_594403bd1123_8.first = .yes) ∧
      (b.applies check_594403bd1123_8.second = .yes ∧ b.occurrence check_594403bd1123_8.second = .yes) :=
  review_iff check_594403bd1123_8 a b
example : tests check_594403bd1123_8 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十五条（节选）　业主大会或者业主委员会每半年可以对物业服务人服务质量、履行合同情况进行满意度测评，测评结果可以作为业主共同决定解聘物业服务人的参考。
同句分段核对可选行为与可选行为
-/
def check_594403bd1123_25 : Rule :=
  ⟨⟨"业主大会或者业主委员会每半年", .option, "对物业服务人服务质量、履行合同情况进行满意度测评"⟩, ⟨"测评结果", .option, "作为业主共同决定解聘物业服务人的参考"⟩⟩
theorem rule_594403bd1123_25 (a b : Evidence) :
    review check_594403bd1123_25 a b =
      (interpret check_594403bd1123_25.first.mode .yes, interpret check_594403bd1123_25.second.mode .yes) ↔
      (a.applies check_594403bd1123_25.first = .yes ∧ a.occurrence check_594403bd1123_25.first = .yes) ∧
      (b.applies check_594403bd1123_25.second = .yes ∧ b.occurrence check_594403bd1123_25.second = .yes) :=
  review_iff check_594403bd1123_25 a b
example : tests check_594403bd1123_25 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十八条（节选）　专业单位不能直供到户的，应当与物业服务人签订委托管理合同，专业单位、物业服务人不得向业主加价。
同句分段核对义务与禁止
-/
def check_594403bd1123_28 : Rule :=
  ⟨⟨"专业单位不能直供到户的，", .duty, "与物业服务人签订委托管理合同"⟩, ⟨"专业单位、物业服务人", .ban, "向业主加价"⟩⟩
theorem rule_594403bd1123_28 (a b : Evidence) :
    review check_594403bd1123_28 a b =
      (interpret check_594403bd1123_28.first.mode .yes, interpret check_594403bd1123_28.second.mode .yes) ↔
      (a.applies check_594403bd1123_28.first = .yes ∧ a.occurrence check_594403bd1123_28.first = .yes) ∧
      (b.applies check_594403bd1123_28.second = .yes ∧ b.occurrence check_594403bd1123_28.second = .yes) :=
  review_iff check_594403bd1123_28 a b
example : tests check_594403bd1123_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十二条（节选）　对破坏公共文化设施或者扰乱公共文化服务秩序的，公共文化设施管理单位工作人员有权予以劝阻、制止；经劝阻、制止无效的，可以停止为其提供服务。
同句分段核对权利与可选行为
-/
def check_0d34c929c5ad_22 : Rule :=
  ⟨⟨"对破坏公共文化设施或者扰乱公共文化服务秩序的，公共文化设施管理单位工作人员", .right, "予以劝阻、制止"⟩, ⟨"经劝阻、制止无效的，", .option, "停止为其提供服务"⟩⟩
theorem rule_0d34c929c5ad_22 (a b : Evidence) :
    review check_0d34c929c5ad_22 a b =
      (interpret check_0d34c929c5ad_22.first.mode .yes, interpret check_0d34c929c5ad_22.second.mode .yes) ↔
      (a.applies check_0d34c929c5ad_22.first = .yes ∧ a.occurrence check_0d34c929c5ad_22.first = .yes) ∧
      (b.applies check_0d34c929c5ad_22.second = .yes ∧ b.occurrence check_0d34c929c5ad_22.second = .yes) :=
  review_iff check_0d34c929c5ad_22 a b
example : tests check_0d34c929c5ad_22 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第七条（节选）　自治州、合作市人民政府林业和草原主管部门、城市管理综合行政执法部门应当向社会公布受理投诉和举报的电话、信箱或者电子邮箱，接到投诉、举报后应当及时调查处理。
同句分段核对义务与义务
-/
def check_7ff6ed31e8b0_7 : Rule :=
  ⟨⟨"自治州、合作市人民政府林业和草原主管部门、城市管理综合行政执法部门", .duty, "向社会公布受理投诉和举报的电话、信箱或者电子邮箱"⟩, ⟨"接到投诉、举报后", .duty, "及时调查处理"⟩⟩
theorem rule_7ff6ed31e8b0_7 (a b : Evidence) :
    review check_7ff6ed31e8b0_7 a b =
      (interpret check_7ff6ed31e8b0_7.first.mode .yes, interpret check_7ff6ed31e8b0_7.second.mode .yes) ↔
      (a.applies check_7ff6ed31e8b0_7.first = .yes ∧ a.occurrence check_7ff6ed31e8b0_7.first = .yes) ∧
      (b.applies check_7ff6ed31e8b0_7.second = .yes ∧ b.occurrence check_7ff6ed31e8b0_7.second = .yes) :=
  review_iff check_7ff6ed31e8b0_7 a b
example : tests check_7ff6ed31e8b0_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十四条（节选）　林木、林地的所有者和使用者应当依法保护和合理利用林木、林地，不得非法改变林地用途和毁坏林木、林地。
同句分段核对义务与禁止
-/
def check_7ff6ed31e8b0_24 : Rule :=
  ⟨⟨"林木、林地的所有者和使用者", .duty, "依法保护和合理利用林木、林地"⟩, ⟨"", .ban, "非法改变林地用途和毁坏林木、林地"⟩⟩
theorem rule_7ff6ed31e8b0_24 (a b : Evidence) :
    review check_7ff6ed31e8b0_24 a b =
      (interpret check_7ff6ed31e8b0_24.first.mode .yes, interpret check_7ff6ed31e8b0_24.second.mode .yes) ↔
      (a.applies check_7ff6ed31e8b0_24.first = .yes ∧ a.occurrence check_7ff6ed31e8b0_24.first = .yes) ∧
      (b.applies check_7ff6ed31e8b0_24.second = .yes ∧ b.occurrence check_7ff6ed31e8b0_24.second = .yes) :=
  review_iff check_7ff6ed31e8b0_24 a b
example : tests check_7ff6ed31e8b0_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第四条（节选）　经县（市）人民政府批准的供热专项规划，任何单位和个人不得擅自变更；确需变更的，应当报原批准机关批准。
同句分段核对禁止与义务
-/
def check_8b75c0677101_4 : Rule :=
  ⟨⟨"经县（市）人民政府批准的供热专项规划，任何单位和个人", .ban, "擅自变更"⟩, ⟨"确需变更的，", .duty, "报原批准机关批准"⟩⟩
theorem rule_8b75c0677101_4 (a b : Evidence) :
    review check_8b75c0677101_4 a b =
      (interpret check_8b75c0677101_4.first.mode .yes, interpret check_8b75c0677101_4.second.mode .yes) ↔
      (a.applies check_8b75c0677101_4.first = .yes ∧ a.occurrence check_8b75c0677101_4.first = .yes) ∧
      (b.applies check_8b75c0677101_4.second = .yes ∧ b.occurrence check_8b75c0677101_4.second = .yes) :=
  review_iff check_8b75c0677101_4 a b
example : tests check_8b75c0677101_4 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第八条（节选）　建设项目配套供热设施应当与建设项目工程同步设计、同步施工、同步验收，验收时应当有供热单位参加。
同句分段核对义务与义务
-/
def check_8b75c0677101_8 : Rule :=
  ⟨⟨"建设项目配套供热设施", .duty, "与建设项目工程同步设计、同步施工、同步验收"⟩, ⟨"验收时", .duty, "有供热单位参加"⟩⟩
theorem rule_8b75c0677101_8 (a b : Evidence) :
    review check_8b75c0677101_8 a b =
      (interpret check_8b75c0677101_8.first.mode .yes, interpret check_8b75c0677101_8.second.mode .yes) ↔
      (a.applies check_8b75c0677101_8.first = .yes ∧ a.occurrence check_8b75c0677101_8.first = .yes) ∧
      (b.applies check_8b75c0677101_8.second = .yes ∧ b.occurrence check_8b75c0677101_8.second = .yes) :=
  review_iff check_8b75c0677101_8 a b
example : tests check_8b75c0677101_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十八条（节选）　自治州、县（市）人民政府应当建立完善集中供热单位财政补贴机制，财政、审计部门应当加强对补贴资金使用管理情况的检查、审计和监督。
同句分段核对义务与义务
-/
def check_8b75c0677101_28 : Rule :=
  ⟨⟨"自治州、县（市）人民政府", .duty, "建立完善集中供热单位财政补贴机制"⟩, ⟨"财政、审计部门", .duty, "加强对补贴资金使用管理情况的检查、审计和监督"⟩⟩
theorem rule_8b75c0677101_28 (a b : Evidence) :
    review check_8b75c0677101_28 a b =
      (interpret check_8b75c0677101_28.first.mode .yes, interpret check_8b75c0677101_28.second.mode .yes) ↔
      (a.applies check_8b75c0677101_28.first = .yes ∧ a.occurrence check_8b75c0677101_28.first = .yes) ∧
      (b.applies check_8b75c0677101_28.second = .yes ∧ b.occurrence check_8b75c0677101_28.second = .yes) :=
  review_iff check_8b75c0677101_28 a b
example : tests check_8b75c0677101_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十三条（节选）　自治州、洮河流域县（市）人民政府应当将洮河流域生态保护和绿色发展工作纳入国民经济和社会发展规划，编制国民经济和社会发展规划应当与洮河流域资源环境承载能力相适应。
同句分段核对义务与义务
-/
def check_276f5d20afaa_13 : Rule :=
  ⟨⟨"自治州、洮河流域县（市）人民政府", .duty, "将洮河流域生态保护和绿色发展工作纳入国民经济和社会发展规划"⟩, ⟨"编制国民经济和社会发展规划", .duty, "与洮河流域资源环境承载能力相适应"⟩⟩
theorem rule_276f5d20afaa_13 (a b : Evidence) :
    review check_276f5d20afaa_13 a b =
      (interpret check_276f5d20afaa_13.first.mode .yes, interpret check_276f5d20afaa_13.second.mode .yes) ↔
      (a.applies check_276f5d20afaa_13.first = .yes ∧ a.occurrence check_276f5d20afaa_13.first = .yes) ∧
      (b.applies check_276f5d20afaa_13.second = .yes ∧ b.occurrence check_276f5d20afaa_13.second = .yes) :=
  review_iff check_276f5d20afaa_13 a b
example : tests check_276f5d20afaa_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十八条（节选）　洮河流域县（市）人民政府水行政主管部门应当严格管理河道采砂活动，在洮河干流及支流河道从事采砂活动的单位和个人应当向洮河流域县（市）人民政府水行政主管部门申请河道采砂许可证，并接受水行政主管部门的监督管理。
同句分段核对义务与义务
-/
def check_276f5d20afaa_28 : Rule :=
  ⟨⟨"洮河流域县（市）人民政府水行政主管部门", .duty, "严格管理河道采砂活动"⟩, ⟨"在洮河干流及支流河道从事采砂活动的单位和个人", .duty, "向洮河流域县（市）人民政府水行政主管部门申请河道采砂许可证，并接受水行政主管部门的监督管理"⟩⟩
theorem rule_276f5d20afaa_28 (a b : Evidence) :
    review check_276f5d20afaa_28 a b =
      (interpret check_276f5d20afaa_28.first.mode .yes, interpret check_276f5d20afaa_28.second.mode .yes) ↔
      (a.applies check_276f5d20afaa_28.first = .yes ∧ a.occurrence check_276f5d20afaa_28.first = .yes) ∧
      (b.applies check_276f5d20afaa_28.second = .yes ∧ b.occurrence check_276f5d20afaa_28.second = .yes) :=
  review_iff check_276f5d20afaa_28 a b
example : tests check_276f5d20afaa_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第五十二条（节选）　自治州、县（市）人民政府文化和旅游主管部门应当会同有关部门依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查，及时发现并督促纠正存在的问题，监督检查结果应当依法向社会公布。
同句分段核对义务与义务
-/
def check_730c99375a64_52 : Rule :=
  ⟨⟨"自治州、县（市）人民政府文化和旅游主管部门", .duty, "会同有关部门依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查，及时发现并督促纠正存在的问题"⟩, ⟨"监督检查结果", .duty, "依法向社会公布"⟩⟩
theorem rule_730c99375a64_52 (a b : Evidence) :
    review check_730c99375a64_52 a b =
      (interpret check_730c99375a64_52.first.mode .yes, interpret check_730c99375a64_52.second.mode .yes) ↔
      (a.applies check_730c99375a64_52.first = .yes ∧ a.occurrence check_730c99375a64_52.first = .yes) ∧
      (b.applies check_730c99375a64_52.second = .yes ∧ b.occurrence check_730c99375a64_52.second = .yes) :=
  review_iff check_730c99375a64_52 a b
example : tests check_730c99375a64_52 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
