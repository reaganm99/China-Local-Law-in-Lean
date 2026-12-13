import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十七条（节选）　国家公园管理机构应当会同有关部门为访客及其他进入人员提供必要的救助服务，救助服务可以委托专业救助组织实施。
同句分段核对义务与可选行为
-/
def check_498efbd5e64d_37 : Rule :=
  ⟨⟨"国家公园管理机构", .duty, "会同有关部门为访客及其他进入人员提供必要的救助服务"⟩, ⟨"救助服务", .option, "委托专业救助组织实施"⟩⟩
theorem rule_498efbd5e64d_37 (a b : Evidence) :
    review check_498efbd5e64d_37 a b =
      (interpret check_498efbd5e64d_37.first.mode .yes, interpret check_498efbd5e64d_37.second.mode .yes) ↔
      (a.applies check_498efbd5e64d_37.first = .yes ∧ a.occurrence check_498efbd5e64d_37.first = .yes) ∧
      (b.applies check_498efbd5e64d_37.second = .yes ∧ b.occurrence check_498efbd5e64d_37.second = .yes) :=
  review_iff check_498efbd5e64d_37 a b
example : tests check_498efbd5e64d_37 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十八条（节选）　在确保文物安全的前提下，各级各类与东坡文化相关的文物保护单位应当尽可能向社会开放，具备条件的文物建筑可以作为博物馆、陈列馆等公共文化设施。
同句分段核对义务与可选行为
-/
def check_bdd693a2f082_18 : Rule :=
  ⟨⟨"在确保文物安全的前提下，各级各类与东坡文化相关的文物保护单位", .duty, "尽可能向社会开放"⟩, ⟨"具备条件的文物建筑", .option, "作为博物馆、陈列馆等公共文化设施"⟩⟩
theorem rule_bdd693a2f082_18 (a b : Evidence) :
    review check_bdd693a2f082_18 a b =
      (interpret check_bdd693a2f082_18.first.mode .yes, interpret check_bdd693a2f082_18.second.mode .yes) ↔
      (a.applies check_bdd693a2f082_18.first = .yes ∧ a.occurrence check_bdd693a2f082_18.first = .yes) ∧
      (b.applies check_bdd693a2f082_18.second = .yes ∧ b.occurrence check_bdd693a2f082_18.second = .yes) :=
  review_iff check_bdd693a2f082_18 a b
example : tests check_bdd693a2f082_18 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十七条（节选）　任何单位和个人有权对校外托管机构的违法行为进行投诉、举报，接到投诉、举报的部门应当按照规定及时处理。
同句分段核对权利与义务
-/
def check_07ca87ca45ce_17 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对校外托管机构的违法行为进行投诉、举报"⟩, ⟨"接到投诉、举报的部门", .duty, "按照规定及时处理"⟩⟩
theorem rule_07ca87ca45ce_17 (a b : Evidence) :
    review check_07ca87ca45ce_17 a b =
      (interpret check_07ca87ca45ce_17.first.mode .yes, interpret check_07ca87ca45ce_17.second.mode .yes) ↔
      (a.applies check_07ca87ca45ce_17.first = .yes ∧ a.occurrence check_07ca87ca45ce_17.first = .yes) ∧
      (b.applies check_07ca87ca45ce_17.second = .yes ∧ b.occurrence check_07ca87ca45ce_17.second = .yes) :=
  review_iff check_07ca87ca45ce_17 a b
example : tests check_07ca87ca45ce_17 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十二条（节选）　任何单位和个人有权向海上搜救机构投诉、举报海上搜救工作中的违法行为，海上搜救机构应当向社会公布投诉举报方式。
同句分段核对权利与义务
-/
def check_40a5c8f5e54a_42 : Rule :=
  ⟨⟨"任何单位和个人", .right, "向海上搜救机构投诉、举报海上搜救工作中的违法行为"⟩, ⟨"海上搜救机构", .duty, "向社会公布投诉举报方式"⟩⟩
theorem rule_40a5c8f5e54a_42 (a b : Evidence) :
    review check_40a5c8f5e54a_42 a b =
      (interpret check_40a5c8f5e54a_42.first.mode .yes, interpret check_40a5c8f5e54a_42.second.mode .yes) ↔
      (a.applies check_40a5c8f5e54a_42.first = .yes ∧ a.occurrence check_40a5c8f5e54a_42.first = .yes) ∧
      (b.applies check_40a5c8f5e54a_42.second = .yes ∧ b.occurrence check_40a5c8f5e54a_42.second = .yes) :=
  review_iff check_40a5c8f5e54a_42 a b
example : tests check_40a5c8f5e54a_42 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十八条（节选）　湿地保护和管理应当妥善处理与当地经济建设和村（居）民生产生活的关系，对因湿地保护需要实施搬迁或者限制生产的村（居）民应当做好补偿、安置等相关工作。
同句分段核对义务与义务
-/
def check_5ff4e28f3b90_18 : Rule :=
  ⟨⟨"湿地保护和管理", .duty, "妥善处理与当地经济建设和村（居）民生产生活的关系"⟩, ⟨"对因湿地保护需要实施搬迁或者限制生产的村（居）民", .duty, "做好补偿、安置等相关工作"⟩⟩
theorem rule_5ff4e28f3b90_18 (a b : Evidence) :
    review check_5ff4e28f3b90_18 a b =
      (interpret check_5ff4e28f3b90_18.first.mode .yes, interpret check_5ff4e28f3b90_18.second.mode .yes) ↔
      (a.applies check_5ff4e28f3b90_18.first = .yes ∧ a.occurrence check_5ff4e28f3b90_18.first = .yes) ∧
      (b.applies check_5ff4e28f3b90_18.second = .yes ∧ b.occurrence check_5ff4e28f3b90_18.second = .yes) :=
  review_iff check_5ff4e28f3b90_18 a b
example : tests check_5ff4e28f3b90_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第十七条（节选）　市、县、自治县人民政府统计机构未按规定查处管辖范围内的统计违法行为的，省人民政府统计机构应当责令其查处，必要时可以直接查处。
同句分段核对义务与可选行为
-/
def check_e80af3bbafce_17 : Rule :=
  ⟨⟨"市、县、自治县人民政府统计机构未按规定查处管辖范围内的统计违法行为的，省人民政府统计机构", .duty, "责令其查处"⟩, ⟨"必要时", .option, "直接查处"⟩⟩
theorem rule_e80af3bbafce_17 (a b : Evidence) :
    review check_e80af3bbafce_17 a b =
      (interpret check_e80af3bbafce_17.first.mode .yes, interpret check_e80af3bbafce_17.second.mode .yes) ↔
      (a.applies check_e80af3bbafce_17.first = .yes ∧ a.occurrence check_e80af3bbafce_17.first = .yes) ∧
      (b.applies check_e80af3bbafce_17.second = .yes ∧ b.occurrence check_e80af3bbafce_17.second = .yes) :=
  review_iff check_e80af3bbafce_17 a b
example : tests check_e80af3bbafce_17 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十条（节选）　申请办理国际船舶登记应当先行取得船舶识别号、中文名称和英文名称，英文名称可以使用英文单词。
同句分段核对义务与可选行为
-/
def check_b4a055744cc3_10 : Rule :=
  ⟨⟨"申请办理国际船舶登记", .duty, "先行取得船舶识别号、中文名称和英文名称"⟩, ⟨"英文名称", .option, "使用英文单词"⟩⟩
theorem rule_b4a055744cc3_10 (a b : Evidence) :
    review check_b4a055744cc3_10 a b =
      (interpret check_b4a055744cc3_10.first.mode .yes, interpret check_b4a055744cc3_10.second.mode .yes) ↔
      (a.applies check_b4a055744cc3_10.first = .yes ∧ a.occurrence check_b4a055744cc3_10.first = .yes) ∧
      (b.applies check_b4a055744cc3_10.second = .yes ∧ b.occurrence check_b4a055744cc3_10.second = .yes) :=
  review_iff check_b4a055744cc3_10 a b
example : tests check_b4a055744cc3_10 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
