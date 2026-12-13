import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十二条（节选）　投资人可以其所有的可用货币估价并可依法转让的股权和债权作价出资，工商行政管理部门依法办理登记。
可选行为记录
-/
def check_735b9808b856_12 : Rule :=
  ⟨"投资人", "其所有的可用货币估价并可依法转让的股权和债权作价出资，工商行政管理部门依法办理登记", .ordinary⟩
theorem rule_735b9808b856_12 (e : Evidence) :
    (review check_735b9808b856_12 e = success check_735b9808b856_12.mode ↔
      e.scope check_735b9808b856_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_735b9808b856_12 e = .yes ∧ e.actionRecord check_735b9808b856_12.action = .yes) ∧
    (review check_735b9808b856_12 e = .unused ↔
      e.scope check_735b9808b856_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_735b9808b856_12 e, unused_iff check_735b9808b856_12 e⟩
example : tests check_735b9808b856_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十九条（节选）　市自然科学基金可以与国家自然科学基金、区人民政府、企业、行业协会等设立联合基金。
可选行为记录
-/
def check_a06ed38236a5_29 : Rule :=
  ⟨"市自然科学基金", "与国家自然科学基金、区人民政府、企业、行业协会等设立联合基金", .ordinary⟩
theorem rule_a06ed38236a5_29 (e : Evidence) :
    (review check_a06ed38236a5_29 e = success check_a06ed38236a5_29.mode ↔
      e.scope check_a06ed38236a5_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a06ed38236a5_29 e = .yes ∧ e.actionRecord check_a06ed38236a5_29.action = .yes) ∧
    (review check_a06ed38236a5_29 e = .unused ↔
      e.scope check_a06ed38236a5_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a06ed38236a5_29 e, unused_iff check_a06ed38236a5_29 e⟩
example : tests check_a06ed38236a5_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十条（节选）　代表人数较多的，也可以在代表团全体会议或者代表小组会议上进行。
可选行为记录
-/
def check_e99c62bae113_20 : Rule :=
  ⟨"代表人数较多的，也", "在代表团全体会议或者代表小组会议上进行", .ordinary⟩
theorem rule_e99c62bae113_20 (e : Evidence) :
    (review check_e99c62bae113_20 e = success check_e99c62bae113_20.mode ↔
      e.scope check_e99c62bae113_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e99c62bae113_20 e = .yes ∧ e.actionRecord check_e99c62bae113_20.action = .yes) ∧
    (review check_e99c62bae113_20 e = .unused ↔
      e.scope check_e99c62bae113_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e99c62bae113_20 e, unused_iff check_e99c62bae113_20 e⟩
example : tests check_e99c62bae113_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十九条（节选）　在农民自愿前提下有偿收回的闲置宅基地、废弃的集体公益性建设用地，可以依法转变为集体经营性建设用地。
可选行为记录
-/
def check_9233738b5baf_59 : Rule :=
  ⟨"在农民自愿前提下有偿收回的闲置宅基地、废弃的集体公益性建设用地，", "依法转变为集体经营性建设用地", .ordinary⟩
theorem rule_9233738b5baf_59 (e : Evidence) :
    (review check_9233738b5baf_59 e = success check_9233738b5baf_59.mode ↔
      e.scope check_9233738b5baf_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9233738b5baf_59 e = .yes ∧ e.actionRecord check_9233738b5baf_59.action = .yes) ∧
    (review check_9233738b5baf_59 e = .unused ↔
      e.scope check_9233738b5baf_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9233738b5baf_59 e, unused_iff check_9233738b5baf_59 e⟩
example : tests check_9233738b5baf_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十六条（节选）　市人大常委会会议表决任免案前，市人大常委会组成人员认为有重大问题需要进一步研究的，经市人大常委会主任会议提出、全体会议同意，可以暂不付表决。
暂缓表决记录
-/
def check_95b0e28bf0f0_16 : Rule :=
  ⟨"市人大常委会会议表决任免案前，市人大常委会组成人员认为有重大问题需要进一步研究的，经市人大常委会主任会议提出、全体会议同意，", "暂不付表决", .deferVote⟩
theorem rule_95b0e28bf0f0_16 (e : Evidence) :
    (review check_95b0e28bf0f0_16 e = success check_95b0e28bf0f0_16.mode ↔
      e.scope check_95b0e28bf0f0_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_95b0e28bf0f0_16 e = .yes ∧ e.actionRecord check_95b0e28bf0f0_16.action = .yes) ∧
    (review check_95b0e28bf0f0_16 e = .unused ↔
      e.scope check_95b0e28bf0f0_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_95b0e28bf0f0_16 e, unused_iff check_95b0e28bf0f0_16 e⟩
example : tests check_95b0e28bf0f0_16 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第二十二条（节选）　本市各区人民代表大会常务委员会可以根据本地区实际情况，参照本规定制定本区讨论、决定重大事项的规定。
可选行为记录
-/
def check_e3ac9ceea7c0_22 : Rule :=
  ⟨"本市各区人民代表大会常务委员会", "根据本地区实际情况，参照本规定制定本区讨论、决定重大事项的规定", .ordinary⟩
theorem rule_e3ac9ceea7c0_22 (e : Evidence) :
    (review check_e3ac9ceea7c0_22 e = success check_e3ac9ceea7c0_22.mode ↔
      e.scope check_e3ac9ceea7c0_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e3ac9ceea7c0_22 e = .yes ∧ e.actionRecord check_e3ac9ceea7c0_22.action = .yes) ∧
    (review check_e3ac9ceea7c0_22 e = .unused ↔
      e.scope check_e3ac9ceea7c0_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e3ac9ceea7c0_22 e, unused_iff check_e3ac9ceea7c0_22 e⟩
example : tests check_e3ac9ceea7c0_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十二条（节选）　常务委员会会议审议议案遇有重大问题需要进一步研究的，经主任会议提出、全体会议同意，可以交有关的专门委员会进一步审议、提出审议报告，或者交有关机关、常务委员会有关工作机构研究，提出报告，再由常务委员会会议审议。
可选行为记录
-/
def check_69b9fa6a7fff_22 : Rule :=
  ⟨"常务委员会会议审议议案遇有重大问题需要进一步研究的，经主任会议提出、全体会议同意，", "交有关的专门委员会进一步审议、提出审议报告，或者交有关机关、常务委员会有关工作机构研究，提出报告，再由常务委员会会议审议", .ordinary⟩
theorem rule_69b9fa6a7fff_22 (e : Evidence) :
    (review check_69b9fa6a7fff_22 e = success check_69b9fa6a7fff_22.mode ↔
      e.scope check_69b9fa6a7fff_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_69b9fa6a7fff_22 e = .yes ∧ e.actionRecord check_69b9fa6a7fff_22.action = .yes) ∧
    (review check_69b9fa6a7fff_22 e = .unused ↔
      e.scope check_69b9fa6a7fff_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_69b9fa6a7fff_22 e, unused_iff check_69b9fa6a7fff_22 e⟩
example : tests check_69b9fa6a7fff_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十五条（节选）　市人民代表大会常务委员会，或者市人民代表大会常务委员会主任会议在常务委员会授权的范围内，根据各代表团提出的意见，可以对主席团和秘书长名单草案、需要临时设立的委员会的成员名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请市人民代表大会预备会议审议。
可选行为记录
-/
def check_0c0e9e376f6f_15 : Rule :=
  ⟨"市人民代表大会常务委员会，或者市人民代表大会常务委员会主任会议在常务委员会授权的范围内，根据各代表团提出的意见，", "对主席团和秘书长名单草案、需要临时设立的委员会的成员名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请市人民代表大会预备会议审议", .ordinary⟩
theorem rule_0c0e9e376f6f_15 (e : Evidence) :
    (review check_0c0e9e376f6f_15 e = success check_0c0e9e376f6f_15.mode ↔
      e.scope check_0c0e9e376f6f_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c0e9e376f6f_15 e = .yes ∧ e.actionRecord check_0c0e9e376f6f_15.action = .yes) ∧
    (review check_0c0e9e376f6f_15 e = .unused ↔
      e.scope check_0c0e9e376f6f_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c0e9e376f6f_15 e, unused_iff check_0c0e9e376f6f_15 e⟩
example : tests check_0c0e9e376f6f_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十五条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_0c0e9e376f6f_55 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_0c0e9e376f6f_55 (e : Evidence) :
    (review check_0c0e9e376f6f_55 e = success check_0c0e9e376f6f_55.mode ↔
      e.scope check_0c0e9e376f6f_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c0e9e376f6f_55 e = .yes ∧ e.actionRecord check_0c0e9e376f6f_55.action = .yes) ∧
    (review check_0c0e9e376f6f_55 e = .unused ↔
      e.scope check_0c0e9e376f6f_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c0e9e376f6f_55 e, unused_iff check_0c0e9e376f6f_55 e⟩
example : tests check_0c0e9e376f6f_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第七条（节选）　重点管理区内的农村地区，经区人民政府决定，可以按照一般管理区进行管理。
可选行为记录
-/
def check_c6ae6edc5ea8_7 : Rule :=
  ⟨"重点管理区内的农村地区，经区人民政府决定，", "按照一般管理区进行管理", .ordinary⟩
theorem rule_c6ae6edc5ea8_7 (e : Evidence) :
    (review check_c6ae6edc5ea8_7 e = success check_c6ae6edc5ea8_7.mode ↔
      e.scope check_c6ae6edc5ea8_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c6ae6edc5ea8_7 e = .yes ∧ e.actionRecord check_c6ae6edc5ea8_7.action = .yes) ∧
    (review check_c6ae6edc5ea8_7 e = .unused ↔
      e.scope check_c6ae6edc5ea8_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c6ae6edc5ea8_7 e, unused_iff check_c6ae6edc5ea8_7 e⟩
example : tests check_c6ae6edc5ea8_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第二十四条（节选）　社会法人股是指法人向企业投资形成的股份，可以向其他法人或者合作股东转让。
可选行为记录
-/
def check_60370634f57d_24 : Rule :=
  ⟨"社会法人股是指法人向企业投资形成的股份，", "向其他法人或者合作股东转让", .ordinary⟩
theorem rule_60370634f57d_24 (e : Evidence) :
    (review check_60370634f57d_24 e = success check_60370634f57d_24.mode ↔
      e.scope check_60370634f57d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_60370634f57d_24 e = .yes ∧ e.actionRecord check_60370634f57d_24.action = .yes) ∧
    (review check_60370634f57d_24 e = .unused ↔
      e.scope check_60370634f57d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_60370634f57d_24 e, unused_iff check_60370634f57d_24 e⟩
example : tests check_60370634f57d_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十三条（节选）　区行政区域内，中央、市属企业事业单位职工人数在总人口中所占比例较大的，由中央、市属企业事业单位组成的单独选区或者联合选区选举产生的每一代表所代表的人口数，可以适当多于所在区每一代表所代表的人口数。
可选行为记录
-/
def check_ca5e1d356da0_23 : Rule :=
  ⟨"区行政区域内，中央、市属企业事业单位职工人数在总人口中所占比例较大的，由中央、市属企业事业单位组成的单独选区或者联合选区选举产生的每一代表所代表的人口数，", "适当多于所在区每一代表所代表的人口数", .ordinary⟩
theorem rule_ca5e1d356da0_23 (e : Evidence) :
    (review check_ca5e1d356da0_23 e = success check_ca5e1d356da0_23.mode ↔
      e.scope check_ca5e1d356da0_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ca5e1d356da0_23 e = .yes ∧ e.actionRecord check_ca5e1d356da0_23.action = .yes) ∧
    (review check_ca5e1d356da0_23 e = .unused ↔
      e.scope check_ca5e1d356da0_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ca5e1d356da0_23 e, unused_iff check_ca5e1d356da0_23 e⟩
example : tests check_ca5e1d356da0_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十七条（节选）　凡本区或者本乡、民族乡、镇的选民都可以被提名为本区或者本乡、民族乡、镇人民代表大会代表候选人。
可选行为记录
-/
def check_ca5e1d356da0_37 : Rule :=
  ⟨"凡本区或者本乡、民族乡、镇的选民都", "被提名为本区或者本乡、民族乡、镇人民代表大会代表候选人", .ordinary⟩
theorem rule_ca5e1d356da0_37 (e : Evidence) :
    (review check_ca5e1d356da0_37 e = success check_ca5e1d356da0_37.mode ↔
      e.scope check_ca5e1d356da0_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ca5e1d356da0_37 e = .yes ∧ e.actionRecord check_ca5e1d356da0_37.action = .yes) ∧
    (review check_ca5e1d356da0_37 e = .unused ↔
      e.scope check_ca5e1d356da0_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ca5e1d356da0_37 e, unused_iff check_ca5e1d356da0_37 e⟩
example : tests check_ca5e1d356da0_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二十二条（节选）　司法鉴定机构、办案机关根据需要可以就复杂、疑难、特殊技术等问题向专家库成员咨询。
可选行为记录
-/
def check_366595abd7c7_22 : Rule :=
  ⟨"司法鉴定机构、办案机关根据需要", "就复杂、疑难、特殊技术等问题向专家库成员咨询", .ordinary⟩
theorem rule_366595abd7c7_22 (e : Evidence) :
    (review check_366595abd7c7_22 e = success check_366595abd7c7_22.mode ↔
      e.scope check_366595abd7c7_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_366595abd7c7_22 e = .yes ∧ e.actionRecord check_366595abd7c7_22.action = .yes) ∧
    (review check_366595abd7c7_22 e = .unused ↔
      e.scope check_366595abd7c7_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_366595abd7c7_22 e, unused_iff check_366595abd7c7_22 e⟩
example : tests check_366595abd7c7_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十四条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_40a96db71e92_74 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_40a96db71e92_74 (e : Evidence) :
    (review check_40a96db71e92_74 e = success check_40a96db71e92_74.mode ↔
      e.scope check_40a96db71e92_74.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_40a96db71e92_74 e = .yes ∧ e.actionRecord check_40a96db71e92_74.action = .yes) ∧
    (review check_40a96db71e92_74 e = .unused ↔
      e.scope check_40a96db71e92_74.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_40a96db71e92_74 e, unused_iff check_40a96db71e92_74 e⟩
example : tests check_40a96db71e92_74 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第十二条（节选）　负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓具体事项作出规定。
可选行为记录
-/
def check_8019fab44716_12 : Rule :=
  ⟨"负责组织宣誓仪式的机关，", "根据本办法并结合实际情况，对宣誓具体事项作出规定", .ordinary⟩
theorem rule_8019fab44716_12 (e : Evidence) :
    (review check_8019fab44716_12 e = success check_8019fab44716_12.mode ↔
      e.scope check_8019fab44716_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8019fab44716_12 e = .yes ∧ e.actionRecord check_8019fab44716_12.action = .yes) ∧
    (review check_8019fab44716_12 e = .unused ↔
      e.scope check_8019fab44716_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8019fab44716_12 e, unused_iff check_8019fab44716_12 e⟩
example : tests check_8019fab44716_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十五条（节选）　对于善本、珍本和不宜外借的馆藏文献信息资料，可以本着保护的原则限制使用。
可选行为记录
-/
def check_f4d13b260f20_25 : Rule :=
  ⟨"对于善本、珍本和不宜外借的馆藏文献信息资料，", "本着保护的原则限制使用", .ordinary⟩
theorem rule_f4d13b260f20_25 (e : Evidence) :
    (review check_f4d13b260f20_25 e = success check_f4d13b260f20_25.mode ↔
      e.scope check_f4d13b260f20_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f4d13b260f20_25 e = .yes ∧ e.actionRecord check_f4d13b260f20_25.action = .yes) ∧
    (review check_f4d13b260f20_25 e = .unused ↔
      e.scope check_f4d13b260f20_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f4d13b260f20_25 e, unused_iff check_f4d13b260f20_25 e⟩
example : tests check_f4d13b260f20_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三十条（节选）　地方金融监督管理部门根据监督管理的规定，可以对地方金融组织的法定代表人、董事、监事和高级管理人员，以及控股股东、实际控制人等进行监管谈话。
可选行为记录
-/
def check_29dd9e4fd8af_30 : Rule :=
  ⟨"地方金融监督管理部门根据监督管理的规定，", "对地方金融组织的法定代表人、董事、监事和高级管理人员，以及控股股东、实际控制人等进行监管谈话", .ordinary⟩
theorem rule_29dd9e4fd8af_30 (e : Evidence) :
    (review check_29dd9e4fd8af_30 e = success check_29dd9e4fd8af_30.mode ↔
      e.scope check_29dd9e4fd8af_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_29dd9e4fd8af_30 e = .yes ∧ e.actionRecord check_29dd9e4fd8af_30.action = .yes) ∧
    (review check_29dd9e4fd8af_30 e = .unused ↔
      e.scope check_29dd9e4fd8af_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_29dd9e4fd8af_30 e, unused_iff check_29dd9e4fd8af_30 e⟩
example : tests check_29dd9e4fd8af_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第七条（节选）　拟实施特许经营的城市基础设施项目，可以由市发展改革部门、市城市基础设施行业主管部门或者区、县人民政府提出。
可选行为记录
-/
def check_fa34ceb6e8d4_7 : Rule :=
  ⟨"拟实施特许经营的城市基础设施项目，", "由市发展改革部门、市城市基础设施行业主管部门或者区、县人民政府提出", .ordinary⟩
theorem rule_fa34ceb6e8d4_7 (e : Evidence) :
    (review check_fa34ceb6e8d4_7 e = success check_fa34ceb6e8d4_7.mode ↔
      e.scope check_fa34ceb6e8d4_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa34ceb6e8d4_7 e = .yes ∧ e.actionRecord check_fa34ceb6e8d4_7.action = .yes) ∧
    (review check_fa34ceb6e8d4_7 e = .unused ↔
      e.scope check_fa34ceb6e8d4_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa34ceb6e8d4_7 e, unused_iff check_fa34ceb6e8d4_7 e⟩
example : tests check_fa34ceb6e8d4_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十一条（节选）　多个相邻或者相近城市更新项目的物业权利人，可以通过合伙、入股等多种方式组成新的物业权利人，统筹集约实施城市更新。
可选行为记录
-/
def check_491eeed24ef3_21 : Rule :=
  ⟨"多个相邻或者相近城市更新项目的物业权利人，", "通过合伙、入股等多种方式组成新的物业权利人，统筹集约实施城市更新", .ordinary⟩
theorem rule_491eeed24ef3_21 (e : Evidence) :
    (review check_491eeed24ef3_21 e = success check_491eeed24ef3_21.mode ↔
      e.scope check_491eeed24ef3_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_491eeed24ef3_21 e = .yes ∧ e.actionRecord check_491eeed24ef3_21.action = .yes) ∧
    (review check_491eeed24ef3_21 e = .unused ↔
      e.scope check_491eeed24ef3_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_491eeed24ef3_21 e, unused_iff check_491eeed24ef3_21 e⟩
example : tests check_491eeed24ef3_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十六条（节选）　农业科研单位和有关学校研究的新品种、新技术、新成果，可以通过农业技术推广机构推广。
可选行为记录
-/
def check_d0c79d6bb059_16 : Rule :=
  ⟨"农业科研单位和有关学校研究的新品种、新技术、新成果，", "通过农业技术推广机构推广", .ordinary⟩
theorem rule_d0c79d6bb059_16 (e : Evidence) :
    (review check_d0c79d6bb059_16 e = success check_d0c79d6bb059_16.mode ↔
      e.scope check_d0c79d6bb059_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d0c79d6bb059_16 e = .yes ∧ e.actionRecord check_d0c79d6bb059_16.action = .yes) ∧
    (review check_d0c79d6bb059_16 e = .unused ↔
      e.scope check_d0c79d6bb059_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d0c79d6bb059_16 e, unused_iff check_d0c79d6bb059_16 e⟩
example : tests check_d0c79d6bb059_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十七条（节选）　在设置出租汽车停靠站的地点，出租汽车可以临时停车上下乘客或者顺序排队等候。
可选行为记录
-/
def check_b63be49b9f98_37 : Rule :=
  ⟨"在设置出租汽车停靠站的地点，出租汽车", "临时停车上下乘客或者顺序排队等候", .ordinary⟩
theorem rule_b63be49b9f98_37 (e : Evidence) :
    (review check_b63be49b9f98_37 e = success check_b63be49b9f98_37.mode ↔
      e.scope check_b63be49b9f98_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b63be49b9f98_37 e = .yes ∧ e.actionRecord check_b63be49b9f98_37.action = .yes) ∧
    (review check_b63be49b9f98_37 e = .unused ↔
      e.scope check_b63be49b9f98_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b63be49b9f98_37 e, unused_iff check_b63be49b9f98_37 e⟩
example : tests check_b63be49b9f98_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十九条（节选）　市、区人民政府加强资金统筹，可以在建筑绿色发展技术研发与示范推广、既有建筑节能绿色化改造、可再生能源开发利用、绿色生态示范区建设等方面给予资金支持。
可选行为记录
-/
def check_869b4067cc8c_49 : Rule :=
  ⟨"市、区人民政府加强资金统筹，", "在建筑绿色发展技术研发与示范推广、既有建筑节能绿色化改造、可再生能源开发利用、绿色生态示范区建设等方面给予资金支持", .ordinary⟩
theorem rule_869b4067cc8c_49 (e : Evidence) :
    (review check_869b4067cc8c_49 e = success check_869b4067cc8c_49.mode ↔
      e.scope check_869b4067cc8c_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_869b4067cc8c_49 e = .yes ∧ e.actionRecord check_869b4067cc8c_49.action = .yes) ∧
    (review check_869b4067cc8c_49 e = .unused ↔
      e.scope check_869b4067cc8c_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_869b4067cc8c_49 e, unused_iff check_869b4067cc8c_49 e⟩
example : tests check_869b4067cc8c_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六十九条（节选）　专业工程行政主管部门可以自行或者委托专业工程质量监督机构，负责专业工程的质量监督行政执法工作。
可选行为记录
-/
def check_635dcb8af2d1_69 : Rule :=
  ⟨"专业工程行政主管部门", "自行或者委托专业工程质量监督机构，负责专业工程的质量监督行政执法工作", .ordinary⟩
theorem rule_635dcb8af2d1_69 (e : Evidence) :
    (review check_635dcb8af2d1_69 e = success check_635dcb8af2d1_69.mode ↔
      e.scope check_635dcb8af2d1_69.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_635dcb8af2d1_69 e = .yes ∧ e.actionRecord check_635dcb8af2d1_69.action = .yes) ∧
    (review check_635dcb8af2d1_69 e = .unused ↔
      e.scope check_635dcb8af2d1_69.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_635dcb8af2d1_69 e, unused_iff check_635dcb8af2d1_69 e⟩
example : tests check_635dcb8af2d1_69 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十六条（节选）　从事与技术开发、技术转让、技术许可相关的技术中介服务的收入，经认定，可以视同技术开发、技术转让、技术许可收入对待，享受国家及本市规定的优惠政策。
可选行为记录
-/
def check_c045ca4c6261_26 : Rule :=
  ⟨"从事与技术开发、技术转让、技术许可相关的技术中介服务的收入，经认定，", "视同技术开发、技术转让、技术许可收入对待，享受国家及本市规定的优惠政策", .ordinary⟩
theorem rule_c045ca4c6261_26 (e : Evidence) :
    (review check_c045ca4c6261_26 e = success check_c045ca4c6261_26.mode ↔
      e.scope check_c045ca4c6261_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c045ca4c6261_26 e = .yes ∧ e.actionRecord check_c045ca4c6261_26.action = .yes) ∧
    (review check_c045ca4c6261_26 e = .unused ↔
      e.scope check_c045ca4c6261_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c045ca4c6261_26 e, unused_iff check_c045ca4c6261_26 e⟩
example : tests check_c045ca4c6261_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十一条（节选）　根据测绘事业发展要求，本市可以依法补充制定地方测绘技术规范和标准。
可选行为记录
-/
def check_c48ba73bd3a9_11 : Rule :=
  ⟨"根据测绘事业发展要求，本市", "依法补充制定地方测绘技术规范和标准", .ordinary⟩
theorem rule_c48ba73bd3a9_11 (e : Evidence) :
    (review check_c48ba73bd3a9_11 e = success check_c48ba73bd3a9_11.mode ↔
      e.scope check_c48ba73bd3a9_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c48ba73bd3a9_11 e = .yes ∧ e.actionRecord check_c48ba73bd3a9_11.action = .yes) ∧
    (review check_c48ba73bd3a9_11 e = .unused ↔
      e.scope check_c48ba73bd3a9_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c48ba73bd3a9_11 e, unused_iff check_c48ba73bd3a9_11 e⟩
example : tests check_c48ba73bd3a9_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第十三条（节选）　老年人可以与赡养人就如何履行赡养义务签订协议，居民委员会、村民委员会和基层老年人群众组织监督协议的执行。
可选行为记录
-/
def check_e5aafec255f5_13 : Rule :=
  ⟨"老年人", "与赡养人就如何履行赡养义务签订协议，居民委员会、村民委员会和基层老年人群众组织监督协议的执行", .ordinary⟩
theorem rule_e5aafec255f5_13 (e : Evidence) :
    (review check_e5aafec255f5_13 e = success check_e5aafec255f5_13.mode ↔
      e.scope check_e5aafec255f5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e5aafec255f5_13 e = .yes ∧ e.actionRecord check_e5aafec255f5_13.action = .yes) ∧
    (review check_e5aafec255f5_13 e = .unused ↔
      e.scope check_e5aafec255f5_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e5aafec255f5_13 e, unused_iff check_e5aafec255f5_13 e⟩
example : tests check_e5aafec255f5_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
