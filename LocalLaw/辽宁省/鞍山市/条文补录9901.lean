import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十三条（节选）　对提请市人民代表大会常务委员会审议的重大事项，市人民代表大会常务委员会主任会议可以责成市人民代表大会有关的专门委员会或者市人民代表大会常务委员会有关工作机构、办事机构进行调研论证。
可选行为记录
-/
def check_b0c5f2f61d67_13 : Rule :=
  ⟨"对提请市人民代表大会常务委员会审议的重大事项，市人民代表大会常务委员会主任会议", "责成市人民代表大会有关的专门委员会或者市人民代表大会常务委员会有关工作机构、办事机构进行调研论证", .ordinary⟩
theorem rule_b0c5f2f61d67_13 (e : Evidence) :
    (review check_b0c5f2f61d67_13 e = success check_b0c5f2f61d67_13.mode ↔
      e.scope check_b0c5f2f61d67_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b0c5f2f61d67_13 e = .yes ∧ e.actionRecord check_b0c5f2f61d67_13.action = .yes) ∧
    (review check_b0c5f2f61d67_13 e = .unused ↔
      e.scope check_b0c5f2f61d67_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b0c5f2f61d67_13 e, unused_iff check_b0c5f2f61d67_13 e⟩
example : tests check_b0c5f2f61d67_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十五条（节选）　自然人凭合法身份证件和有关证明均可以申办中小企业。
可选行为记录
-/
def check_0463d0d9bf6c_15 : Rule :=
  ⟨"自然人凭合法身份证件和有关证明均", "申办中小企业", .ordinary⟩
theorem rule_0463d0d9bf6c_15 (e : Evidence) :
    (review check_0463d0d9bf6c_15 e = success check_0463d0d9bf6c_15.mode ↔
      e.scope check_0463d0d9bf6c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0463d0d9bf6c_15 e = .yes ∧ e.actionRecord check_0463d0d9bf6c_15.action = .yes) ∧
    (review check_0463d0d9bf6c_15 e = .unused ↔
      e.scope check_0463d0d9bf6c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0463d0d9bf6c_15 e, unused_iff check_0463d0d9bf6c_15 e⟩
example : tests check_0463d0d9bf6c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十一条（节选）　铁路专用线的产权单位或者使用单位在保证自身正常运输的情况下，可以允许其他单位或者个人使用其铁路专用线。
可选行为记录
-/
def check_cb0a7a86f671_11 : Rule :=
  ⟨"铁路专用线的产权单位或者使用单位在保证自身正常运输的情况下，", "允许其他单位或者个人使用其铁路专用线", .ordinary⟩
theorem rule_cb0a7a86f671_11 (e : Evidence) :
    (review check_cb0a7a86f671_11 e = success check_cb0a7a86f671_11.mode ↔
      e.scope check_cb0a7a86f671_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cb0a7a86f671_11 e = .yes ∧ e.actionRecord check_cb0a7a86f671_11.action = .yes) ∧
    (review check_cb0a7a86f671_11 e = .unused ↔
      e.scope check_cb0a7a86f671_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cb0a7a86f671_11 e, unused_iff check_cb0a7a86f671_11 e⟩
example : tests check_cb0a7a86f671_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十六条（节选）　建设单位可以委托供热单位对在保修期内的供热设施进行管理与维修，并承担相关费用。
可选委托记录
-/
def check_320040013689_26 : Rule :=
  ⟨"建设单位", "委托供热单位对在保修期内的供热设施进行管理与维修，并承担相关费用", .delegate⟩
theorem rule_320040013689_26 (e : Evidence) :
    (review check_320040013689_26 e = success check_320040013689_26.mode ↔
      e.scope check_320040013689_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_320040013689_26 e = .yes ∧ e.actionRecord check_320040013689_26.action = .yes) ∧
    (review check_320040013689_26 e = .unused ↔
      e.scope check_320040013689_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_320040013689_26 e, unused_iff check_320040013689_26 e⟩
example : tests check_320040013689_26 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十四条（节选）　科研机构、高等院校的科学技术人员兼职完成的科学技术成果以及在成果转化中做出的贡献，可以在职称评定、政府奖励中予以承认。
可选行为记录
-/
def check_2b88db53c693_24 : Rule :=
  ⟨"科研机构、高等院校的科学技术人员兼职完成的科学技术成果以及在成果转化中做出的贡献，", "在职称评定、政府奖励中予以承认", .ordinary⟩
theorem rule_2b88db53c693_24 (e : Evidence) :
    (review check_2b88db53c693_24 e = success check_2b88db53c693_24.mode ↔
      e.scope check_2b88db53c693_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b88db53c693_24 e = .yes ∧ e.actionRecord check_2b88db53c693_24.action = .yes) ∧
    (review check_2b88db53c693_24 e = .unused ↔
      e.scope check_2b88db53c693_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b88db53c693_24 e, unused_iff check_2b88db53c693_24 e⟩
example : tests check_2b88db53c693_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
