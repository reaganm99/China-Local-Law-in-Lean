import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十条（节选）　市人民代表大会常务委员会主任会议根据代表提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定。
可选行为记录
-/
def check_c55ad1cb84af_10 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据代表提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定", .ordinary⟩
theorem rule_c55ad1cb84af_10 (e : Evidence) :
    (review check_c55ad1cb84af_10 e = success check_c55ad1cb84af_10.mode ↔
      e.scope check_c55ad1cb84af_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c55ad1cb84af_10 e = .yes ∧ e.actionRecord check_c55ad1cb84af_10.action = .yes) ∧
    (review check_c55ad1cb84af_10 e = .unused ↔
      e.scope check_c55ad1cb84af_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c55ad1cb84af_10 e, unused_iff check_c55ad1cb84af_10 e⟩
example : tests check_c55ad1cb84af_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十四条（节选）　会议举行前可以组织代表研读讨论地方性法规草案。
可选行为记录
-/
def check_c55ad1cb84af_14 : Rule :=
  ⟨"会议举行前", "组织代表研读讨论地方性法规草案", .ordinary⟩
theorem rule_c55ad1cb84af_14 (e : Evidence) :
    (review check_c55ad1cb84af_14 e = success check_c55ad1cb84af_14.mode ↔
      e.scope check_c55ad1cb84af_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c55ad1cb84af_14 e = .yes ∧ e.actionRecord check_c55ad1cb84af_14.action = .yes) ∧
    (review check_c55ad1cb84af_14 e = .unused ↔
      e.scope check_c55ad1cb84af_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c55ad1cb84af_14 e, unused_iff check_c55ad1cb84af_14 e⟩
example : tests check_c55ad1cb84af_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十五条（节选）　代表团根据便于议事的原则，可以分设若干代表小组，代表小组会议推选小组召集人。
可选行为记录
-/
def check_c55ad1cb84af_15 : Rule :=
  ⟨"代表团根据便于议事的原则，", "分设若干代表小组，代表小组会议推选小组召集人", .ordinary⟩
theorem rule_c55ad1cb84af_15 (e : Evidence) :
    (review check_c55ad1cb84af_15 e = success check_c55ad1cb84af_15.mode ↔
      e.scope check_c55ad1cb84af_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c55ad1cb84af_15 e = .yes ∧ e.actionRecord check_c55ad1cb84af_15.action = .yes) ∧
    (review check_c55ad1cb84af_15 e = .unused ↔
      e.scope check_c55ad1cb84af_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c55ad1cb84af_15 e, unused_iff check_c55ad1cb84af_15 e⟩
example : tests check_c55ad1cb84af_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十五条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_c55ad1cb84af_55 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_c55ad1cb84af_55 (e : Evidence) :
    (review check_c55ad1cb84af_55 e = success check_c55ad1cb84af_55.mode ↔
      e.scope check_c55ad1cb84af_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c55ad1cb84af_55 e = .yes ∧ e.actionRecord check_c55ad1cb84af_55.action = .yes) ∧
    (review check_c55ad1cb84af_55 e = .unused ↔
      e.scope check_c55ad1cb84af_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c55ad1cb84af_55 e, unused_iff check_c55ad1cb84af_55 e⟩
example : tests check_c55ad1cb84af_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六十一条（节选）　主席团成员、代表团团长或者代表团推选的代表在主席团每次会议上的发言，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
可选行为记录
-/
def check_c55ad1cb84af_61 : Rule :=
  ⟨"主席团成员、代表团团长或者代表团推选的代表在主席团每次会议上的发言，每人", "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟", .ordinary⟩
theorem rule_c55ad1cb84af_61 (e : Evidence) :
    (review check_c55ad1cb84af_61 e = success check_c55ad1cb84af_61.mode ↔
      e.scope check_c55ad1cb84af_61.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c55ad1cb84af_61 e = .yes ∧ e.actionRecord check_c55ad1cb84af_61.action = .yes) ∧
    (review check_c55ad1cb84af_61 e = .unused ↔
      e.scope check_c55ad1cb84af_61.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c55ad1cb84af_61 e, unused_iff check_c55ad1cb84af_61 e⟩
example : tests check_c55ad1cb84af_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第十六条（节选）　分期开发建设的住宅小区可以根据开发建设的进度，对符合交付条件的住宅小区分期进行承接查验，分期办理交接手续。
可选行为记录
-/
def check_09efb66b2d87_16 : Rule :=
  ⟨"分期开发建设的住宅小区", "根据开发建设的进度，对符合交付条件的住宅小区分期进行承接查验，分期办理交接手续", .ordinary⟩
theorem rule_09efb66b2d87_16 (e : Evidence) :
    (review check_09efb66b2d87_16 e = success check_09efb66b2d87_16.mode ↔
      e.scope check_09efb66b2d87_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_09efb66b2d87_16 e = .yes ∧ e.actionRecord check_09efb66b2d87_16.action = .yes) ∧
    (review check_09efb66b2d87_16 e = .unused ↔
      e.scope check_09efb66b2d87_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_09efb66b2d87_16 e, unused_iff check_09efb66b2d87_16 e⟩
example : tests check_09efb66b2d87_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四十条（节选）　物业服务合同纠纷可以通过协商、调解、仲裁或者诉讼等方式解决。
可选行为记录
-/
def check_09efb66b2d87_40 : Rule :=
  ⟨"物业服务合同纠纷", "通过协商、调解、仲裁或者诉讼等方式解决", .ordinary⟩
theorem rule_09efb66b2d87_40 (e : Evidence) :
    (review check_09efb66b2d87_40 e = success check_09efb66b2d87_40.mode ↔
      e.scope check_09efb66b2d87_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_09efb66b2d87_40 e = .yes ∧ e.actionRecord check_09efb66b2d87_40.action = .yes) ∧
    (review check_09efb66b2d87_40 e = .unused ↔
      e.scope check_09efb66b2d87_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_09efb66b2d87_40 e, unused_iff check_09efb66b2d87_40 e⟩
example : tests check_09efb66b2d87_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第三条（节选）　重点养犬管理区内的农村地区，经旗县区人民政府决定，可以按照一般养犬管理区进行管理。
可选行为记录
-/
def check_56534298c201_3 : Rule :=
  ⟨"重点养犬管理区内的农村地区，经旗县区人民政府决定，", "按照一般养犬管理区进行管理", .ordinary⟩
theorem rule_56534298c201_3 (e : Evidence) :
    (review check_56534298c201_3 e = success check_56534298c201_3.mode ↔
      e.scope check_56534298c201_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_56534298c201_3 e = .yes ∧ e.actionRecord check_56534298c201_3.action = .yes) ∧
    (review check_56534298c201_3 e = .unused ↔
      e.scope check_56534298c201_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_56534298c201_3 e, unused_iff check_56534298c201_3 e⟩
example : tests check_56534298c201_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十四条（节选）　博物馆可以依法将数字化、智能化成果用于陈列展览、文化创意、产品开发、科学研究等。
可选行为记录
-/
def check_088866b86a31_24 : Rule :=
  ⟨"博物馆", "依法将数字化、智能化成果用于陈列展览、文化创意、产品开发、科学研究等", .ordinary⟩
theorem rule_088866b86a31_24 (e : Evidence) :
    (review check_088866b86a31_24 e = success check_088866b86a31_24.mode ↔
      e.scope check_088866b86a31_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_088866b86a31_24 e = .yes ∧ e.actionRecord check_088866b86a31_24.action = .yes) ∧
    (review check_088866b86a31_24 e = .unused ↔
      e.scope check_088866b86a31_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_088866b86a31_24 e, unused_iff check_088866b86a31_24 e⟩
example : tests check_088866b86a31_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十一条（节选）　工会主席、副主席、委员按照《中国工会章程》民主选举产生，实行任期制，可以连选连任。
可选行为记录
-/
def check_267bdf562330_11 : Rule :=
  ⟨"工会主席、副主席、委员按照《中国工会章程》民主选举产生，实行任期制，", "连选连任", .ordinary⟩
theorem rule_267bdf562330_11 (e : Evidence) :
    (review check_267bdf562330_11 e = success check_267bdf562330_11.mode ↔
      e.scope check_267bdf562330_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_267bdf562330_11 e = .yes ∧ e.actionRecord check_267bdf562330_11.action = .yes) ∧
    (review check_267bdf562330_11 e = .unused ↔
      e.scope check_267bdf562330_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_267bdf562330_11 e, unused_iff check_267bdf562330_11 e⟩
example : tests check_267bdf562330_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十二条（节选）　技术要求复杂的工程建设项目、货物采购项目以及服务采购项目，一般可以采用综合评估法。
可选行为记录
-/
def check_ec59706402f5_32 : Rule :=
  ⟨"技术要求复杂的工程建设项目、货物采购项目以及服务采购项目，一般", "采用综合评估法", .ordinary⟩
theorem rule_ec59706402f5_32 (e : Evidence) :
    (review check_ec59706402f5_32 e = success check_ec59706402f5_32.mode ↔
      e.scope check_ec59706402f5_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ec59706402f5_32 e = .yes ∧ e.actionRecord check_ec59706402f5_32.action = .yes) ∧
    (review check_ec59706402f5_32 e = .unused ↔
      e.scope check_ec59706402f5_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ec59706402f5_32 e, unused_iff check_ec59706402f5_32 e⟩
example : tests check_ec59706402f5_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第三十九条（节选）　行政机关或者法律法规授权的具有行政管理职能的组织，对与履行行政管理职责有关的民事纠纷或者行政争议，可以根据当事人的申请，依法进行行政调解。
可选行为记录
-/
def check_926fa9078f70_39 : Rule :=
  ⟨"行政机关或者法律法规授权的具有行政管理职能的组织，对与履行行政管理职责有关的民事纠纷或者行政争议，", "根据当事人的申请，依法进行行政调解", .ordinary⟩
theorem rule_926fa9078f70_39 (e : Evidence) :
    (review check_926fa9078f70_39 e = success check_926fa9078f70_39.mode ↔
      e.scope check_926fa9078f70_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_926fa9078f70_39 e = .yes ∧ e.actionRecord check_926fa9078f70_39.action = .yes) ∧
    (review check_926fa9078f70_39 e = .unused ↔
      e.scope check_926fa9078f70_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_926fa9078f70_39 e, unused_iff check_926fa9078f70_39 e⟩
example : tests check_926fa9078f70_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十二条（节选）　开发区可以将设计、建设、运营、招商、服务等事项按照市场化原则委托给专业公司或者专业团队，根据成果、成效等建立业绩考核激励体系。
可选行为记录
-/
def check_0cf026b22bab_12 : Rule :=
  ⟨"开发区", "将设计、建设、运营、招商、服务等事项按照市场化原则委托给专业公司或者专业团队，根据成果、成效等建立业绩考核激励体系", .ordinary⟩
theorem rule_0cf026b22bab_12 (e : Evidence) :
    (review check_0cf026b22bab_12 e = success check_0cf026b22bab_12.mode ↔
      e.scope check_0cf026b22bab_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0cf026b22bab_12 e = .yes ∧ e.actionRecord check_0cf026b22bab_12.action = .yes) ∧
    (review check_0cf026b22bab_12 e = .unused ↔
      e.scope check_0cf026b22bab_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0cf026b22bab_12 e, unused_iff check_0cf026b22bab_12 e⟩
example : tests check_0cf026b22bab_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
