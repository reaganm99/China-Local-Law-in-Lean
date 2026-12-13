import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十三条（节选）　主任会议根据工作需要，可以委托常务委员会办公厅或者常务委员会有关工作机构拟订议案草案并向常务委员会会议作说明。
可选委托记录
-/
def check_07f4f70e32f7_13 : Rule :=
  ⟨"主任会议根据工作需要，", "委托常务委员会办公厅或者常务委员会有关工作机构拟订议案草案并向常务委员会会议作说明", .delegate⟩
theorem rule_07f4f70e32f7_13 (e : Evidence) :
    (review check_07f4f70e32f7_13 e = success check_07f4f70e32f7_13.mode ↔
      e.scope check_07f4f70e32f7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_07f4f70e32f7_13 e = .yes ∧ e.actionRecord check_07f4f70e32f7_13.action = .yes) ∧
    (review check_07f4f70e32f7_13 e = .unused ↔
      e.scope check_07f4f70e32f7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_07f4f70e32f7_13 e, unused_iff check_07f4f70e32f7_13 e⟩
example : tests check_07f4f70e32f7_13 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十二条（节选）　常务委员会会议审议议案付表决前，如果有重大问题需要进一步研究的，经主任会议决定，可以暂不付表决，交市人民代表大会有关专门委员会审议或者有关部门研究，提出审议报告或者意见。
暂缓表决记录
-/
def check_07f4f70e32f7_22 : Rule :=
  ⟨"常务委员会会议审议议案付表决前，如果有重大问题需要进一步研究的，经主任会议决定，", "暂不付表决，交市人民代表大会有关专门委员会审议或者有关部门研究，提出审议报告或者意见", .deferVote⟩
theorem rule_07f4f70e32f7_22 (e : Evidence) :
    (review check_07f4f70e32f7_22 e = success check_07f4f70e32f7_22.mode ↔
      e.scope check_07f4f70e32f7_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_07f4f70e32f7_22 e = .yes ∧ e.actionRecord check_07f4f70e32f7_22.action = .yes) ∧
    (review check_07f4f70e32f7_22 e = .unused ↔
      e.scope check_07f4f70e32f7_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_07f4f70e32f7_22 e, unused_iff check_07f4f70e32f7_22 e⟩
example : tests check_07f4f70e32f7_22 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十六条（节选）　管理中心在保证住房公积金提取和贷款的前提下，经管委会批准，可以将住房公积金用于购买国债。
可选行为记录
-/
def check_f9e05c0efb2a_36 : Rule :=
  ⟨"管理中心在保证住房公积金提取和贷款的前提下，经管委会批准，", "将住房公积金用于购买国债", .ordinary⟩
theorem rule_f9e05c0efb2a_36 (e : Evidence) :
    (review check_f9e05c0efb2a_36 e = success check_f9e05c0efb2a_36.mode ↔
      e.scope check_f9e05c0efb2a_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f9e05c0efb2a_36 e = .yes ∧ e.actionRecord check_f9e05c0efb2a_36.action = .yes) ∧
    (review check_f9e05c0efb2a_36 e = .unused ↔
      e.scope check_f9e05c0efb2a_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f9e05c0efb2a_36 e, unused_iff check_f9e05c0efb2a_36 e⟩
example : tests check_f9e05c0efb2a_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十二条（节选）　工会劳动法律监督委员会一般由同级工会工作人员、工会会员代表、职工代表组成，根据需要也可以聘请社会有关方面代表、专家、学者参加。
可选行为记录
-/
def check_e02a24ca1f51_12 : Rule :=
  ⟨"工会劳动法律监督委员会一般由同级工会工作人员、工会会员代表、职工代表组成，根据需要也", "聘请社会有关方面代表、专家、学者参加", .ordinary⟩
theorem rule_e02a24ca1f51_12 (e : Evidence) :
    (review check_e02a24ca1f51_12 e = success check_e02a24ca1f51_12.mode ↔
      e.scope check_e02a24ca1f51_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e02a24ca1f51_12 e = .yes ∧ e.actionRecord check_e02a24ca1f51_12.action = .yes) ∧
    (review check_e02a24ca1f51_12 e = .unused ↔
      e.scope check_e02a24ca1f51_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e02a24ca1f51_12 e, unused_iff check_e02a24ca1f51_12 e⟩
example : tests check_e02a24ca1f51_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十三条（节选）　粉煤灰排放单位对取用符合国家或者行业标准的成品粉煤灰的单位或者个人，根据用灰者利益大于排灰者利益的原则，按照加工成本和质量，可以适当收取费用。
可选行为记录
-/
def check_9c8449e245f8_13 : Rule :=
  ⟨"粉煤灰排放单位对取用符合国家或者行业标准的成品粉煤灰的单位或者个人，根据用灰者利益大于排灰者利益的原则，按照加工成本和质量，", "适当收取费用", .ordinary⟩
theorem rule_9c8449e245f8_13 (e : Evidence) :
    (review check_9c8449e245f8_13 e = success check_9c8449e245f8_13.mode ↔
      e.scope check_9c8449e245f8_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9c8449e245f8_13 e = .yes ∧ e.actionRecord check_9c8449e245f8_13.action = .yes) ∧
    (review check_9c8449e245f8_13 e = .unused ↔
      e.scope check_9c8449e245f8_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9c8449e245f8_13 e, unused_iff check_9c8449e245f8_13 e⟩
example : tests check_9c8449e245f8_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
