import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十七条（节选）　专门委员会向常务委员会作议案审议结果的报告，由相关负责人在全体会议上作报告，时间一般不超过十分钟，也可以作书面报告。
可选行为记录
-/
def check_8c9aadab148a_27 : Rule :=
  ⟨"专门委员会向常务委员会作议案审议结果的报告，由相关负责人在全体会议上作报告，时间一般不超过十分钟，也", "作书面报告", .ordinary⟩
theorem rule_8c9aadab148a_27 (e : Evidence) :
    (review check_8c9aadab148a_27 e = success check_8c9aadab148a_27.mode ↔
      e.scope check_8c9aadab148a_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c9aadab148a_27 e = .yes ∧ e.actionRecord check_8c9aadab148a_27.action = .yes) ∧
    (review check_8c9aadab148a_27 e = .unused ↔
      e.scope check_8c9aadab148a_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c9aadab148a_27 e, unused_iff check_8c9aadab148a_27 e⟩
example : tests check_8c9aadab148a_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十八条（节选）　提议案机关或者提案人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_8c9aadab148a_28 : Rule :=
  ⟨"提议案机关或者提案人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_8c9aadab148a_28 (e : Evidence) :
    (review check_8c9aadab148a_28 e = success check_8c9aadab148a_28.mode ↔
      e.scope check_8c9aadab148a_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c9aadab148a_28 e = .yes ∧ e.actionRecord check_8c9aadab148a_28.action = .yes) ∧
    (review check_8c9aadab148a_28 e = .unused ↔
      e.scope check_8c9aadab148a_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c9aadab148a_28 e, unused_iff check_8c9aadab148a_28 e⟩
example : tests check_8c9aadab148a_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十五条（节选）　主任会议可以决定将报告交有关专门委员会审议，提出意见。
可选行为记录
-/
def check_8c9aadab148a_35 : Rule :=
  ⟨"主任会议", "决定将报告交有关专门委员会审议，提出意见", .ordinary⟩
theorem rule_8c9aadab148a_35 (e : Evidence) :
    (review check_8c9aadab148a_35 e = success check_8c9aadab148a_35.mode ↔
      e.scope check_8c9aadab148a_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c9aadab148a_35 e = .yes ∧ e.actionRecord check_8c9aadab148a_35.action = .yes) ∧
    (review check_8c9aadab148a_35 e = .unused ↔
      e.scope check_8c9aadab148a_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c9aadab148a_35 e, unused_iff check_8c9aadab148a_35 e⟩
example : tests check_8c9aadab148a_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十六条（节选）　市人民政府向常务委员会作报告，由其负责人到会报告，也可以委托有关部门或者单位主要负责人到会报告。
可选委托记录
-/
def check_8c9aadab148a_36 : Rule :=
  ⟨"市人民政府向常务委员会作报告，由其负责人到会报告，也", "委托有关部门或者单位主要负责人到会报告", .delegate⟩
theorem rule_8c9aadab148a_36 (e : Evidence) :
    (review check_8c9aadab148a_36 e = success check_8c9aadab148a_36.mode ↔
      e.scope check_8c9aadab148a_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c9aadab148a_36 e = .yes ∧ e.actionRecord check_8c9aadab148a_36.action = .yes) ∧
    (review check_8c9aadab148a_36 e = .unused ↔
      e.scope check_8c9aadab148a_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c9aadab148a_36 e, unused_iff check_8c9aadab148a_36 e⟩
example : tests check_8c9aadab148a_36 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十二条（节选）　根据常务委员会工作计划或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并向常务委员会会议或者主任会议提出报告。
可选行为记录
-/
def check_8c9aadab148a_42 : Rule :=
  ⟨"根据常务委员会工作计划或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并向常务委员会会议或者主任会议提出报告", .ordinary⟩
theorem rule_8c9aadab148a_42 (e : Evidence) :
    (review check_8c9aadab148a_42 e = success check_8c9aadab148a_42.mode ↔
      e.scope check_8c9aadab148a_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c9aadab148a_42 e = .yes ∧ e.actionRecord check_8c9aadab148a_42.action = .yes) ∧
    (review check_8c9aadab148a_42 e = .unused ↔
      e.scope check_8c9aadab148a_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c9aadab148a_42 e, unused_iff check_8c9aadab148a_42 e⟩
example : tests check_8c9aadab148a_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第五十二条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_8c9aadab148a_52 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_8c9aadab148a_52 (e : Evidence) :
    (review check_8c9aadab148a_52 e = success check_8c9aadab148a_52.mode ↔
      e.scope check_8c9aadab148a_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c9aadab148a_52 e = .yes ∧ e.actionRecord check_8c9aadab148a_52.action = .yes) ∧
    (review check_8c9aadab148a_52 e = .unused ↔
      e.scope check_8c9aadab148a_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c9aadab148a_52 e, unused_iff check_8c9aadab148a_52 e⟩
example : tests check_8c9aadab148a_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十六条（节选）　列入年度立法计划的法规项目，由提案人负责组织起草，提案人也可以委托有关组织、专家、学者起草法规草案。
可选委托记录
-/
def check_d7404f1a78c8_16 : Rule :=
  ⟨"列入年度立法计划的法规项目，由提案人负责组织起草，提案人也", "委托有关组织、专家、学者起草法规草案", .delegate⟩
theorem rule_d7404f1a78c8_16 (e : Evidence) :
    (review check_d7404f1a78c8_16 e = success check_d7404f1a78c8_16.mode ↔
      e.scope check_d7404f1a78c8_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d7404f1a78c8_16 e = .yes ∧ e.actionRecord check_d7404f1a78c8_16.action = .yes) ∧
    (review check_d7404f1a78c8_16 e = .unused ↔
      e.scope check_d7404f1a78c8_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d7404f1a78c8_16 e, unused_iff check_d7404f1a78c8_16 e⟩
example : tests check_d7404f1a78c8_16 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

end LocalLaw.Supplement
