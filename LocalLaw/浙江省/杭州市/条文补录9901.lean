import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十条（节选）　人民调解委员会调解民间纠纷，一般在专门设置的调解场所进行，根据需要也可以在便利纠纷当事人的其他场所进行。
可选行为记录
-/
def check_dffff1f9936f_30 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，一般在专门设置的调解场所进行，根据需要也", "在便利纠纷当事人的其他场所进行", .ordinary⟩
theorem rule_dffff1f9936f_30 (e : Evidence) :
    (review check_dffff1f9936f_30 e = success check_dffff1f9936f_30.mode ↔
      e.scope check_dffff1f9936f_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dffff1f9936f_30 e = .yes ∧ e.actionRecord check_dffff1f9936f_30.action = .yes) ∧
    (review check_dffff1f9936f_30 e = .unused ↔
      e.scope check_dffff1f9936f_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dffff1f9936f_30 e, unused_iff check_dffff1f9936f_30 e⟩
example : tests check_dffff1f9936f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十五条（节选）　人民调解委员会实行简易调解的，由一名人民调解员主持，可以即时就地调解，对纠纷当事人进行疏导，促使纠纷当事人化解纠纷，达成口头或者书面调解协议。
可选行为记录
-/
def check_dffff1f9936f_35 : Rule :=
  ⟨"人民调解委员会实行简易调解的，由一名人民调解员主持，", "即时就地调解，对纠纷当事人进行疏导，促使纠纷当事人化解纠纷，达成口头或者书面调解协议", .ordinary⟩
theorem rule_dffff1f9936f_35 (e : Evidence) :
    (review check_dffff1f9936f_35 e = success check_dffff1f9936f_35.mode ↔
      e.scope check_dffff1f9936f_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dffff1f9936f_35 e = .yes ∧ e.actionRecord check_dffff1f9936f_35.action = .yes) ∧
    (review check_dffff1f9936f_35 e = .unused ↔
      e.scope check_dffff1f9936f_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dffff1f9936f_35 e, unused_iff check_dffff1f9936f_35 e⟩
example : tests check_dffff1f9936f_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十七条（节选）　在工资专项集体合同有效期内,经工资集体协商双方协商一致,可以变更或者解除工资专项集体合同。
可选行为记录
-/
def check_e54f0ca5cc62_37 : Rule :=
  ⟨"在工资专项集体合同有效期内,经工资集体协商双方协商一致,", "变更或者解除工资专项集体合同", .ordinary⟩
theorem rule_e54f0ca5cc62_37 (e : Evidence) :
    (review check_e54f0ca5cc62_37 e = success check_e54f0ca5cc62_37.mode ↔
      e.scope check_e54f0ca5cc62_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e54f0ca5cc62_37 e = .yes ∧ e.actionRecord check_e54f0ca5cc62_37.action = .yes) ∧
    (review check_e54f0ca5cc62_37 e = .unused ↔
      e.scope check_e54f0ca5cc62_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e54f0ca5cc62_37 e, unused_iff check_e54f0ca5cc62_37 e⟩
example : tests check_e54f0ca5cc62_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十八条（节选）　经考古发掘、历史研究和价值评估，对大运河遗产沿线及其周边其他具有突出普遍价值的历史遗存，可以依照世界文化遗产申报相关要求和程序，补充列入大运河遗产。
可选行为记录
-/
def check_51c721a75d5f_18 : Rule :=
  ⟨"经考古发掘、历史研究和价值评估，对大运河遗产沿线及其周边其他具有突出普遍价值的历史遗存，", "依照世界文化遗产申报相关要求和程序，补充列入大运河遗产", .ordinary⟩
theorem rule_51c721a75d5f_18 (e : Evidence) :
    (review check_51c721a75d5f_18 e = success check_51c721a75d5f_18.mode ↔
      e.scope check_51c721a75d5f_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_51c721a75d5f_18 e = .yes ∧ e.actionRecord check_51c721a75d5f_18.action = .yes) ∧
    (review check_51c721a75d5f_18 e = .unused ↔
      e.scope check_51c721a75d5f_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_51c721a75d5f_18 e, unused_iff check_51c721a75d5f_18 e⟩
example : tests check_51c721a75d5f_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第八条（节选）　居民委员会按居民的居住状况可以分设若干居民小组。
可选行为记录
-/
def check_ce621314ae84_8 : Rule :=
  ⟨"居民委员会按居民的居住状况", "分设若干居民小组", .ordinary⟩
theorem rule_ce621314ae84_8 (e : Evidence) :
    (review check_ce621314ae84_8 e = success check_ce621314ae84_8.mode ↔
      e.scope check_ce621314ae84_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ce621314ae84_8 e = .yes ∧ e.actionRecord check_ce621314ae84_8.action = .yes) ∧
    (review check_ce621314ae84_8 e = .unused ↔
      e.scope check_ce621314ae84_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ce621314ae84_8 e, unused_iff check_ce621314ae84_8 e⟩
example : tests check_ce621314ae84_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十五条（节选）　居民小组长由居民小组会议推选产生，每届任期三年，可以连选连任。
可选行为记录
-/
def check_ce621314ae84_25 : Rule :=
  ⟨"居民小组长由居民小组会议推选产生，每届任期三年，", "连选连任", .ordinary⟩
theorem rule_ce621314ae84_25 (e : Evidence) :
    (review check_ce621314ae84_25 e = success check_ce621314ae84_25.mode ↔
      e.scope check_ce621314ae84_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ce621314ae84_25 e = .yes ∧ e.actionRecord check_ce621314ae84_25.action = .yes) ∧
    (review check_ce621314ae84_25 e = .unused ↔
      e.scope check_ce621314ae84_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ce621314ae84_25 e, unused_iff check_ce621314ae84_25 e⟩
example : tests check_ce621314ae84_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十四条（节选）　必要时，志愿服务组织和志愿服务对象之间可以就服务内容及要求签订服务协议。
可选行为记录
-/
def check_1798c800d825_14 : Rule :=
  ⟨"必要时，志愿服务组织和志愿服务对象之间", "就服务内容及要求签订服务协议", .ordinary⟩
theorem rule_1798c800d825_14 (e : Evidence) :
    (review check_1798c800d825_14 e = success check_1798c800d825_14.mode ↔
      e.scope check_1798c800d825_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1798c800d825_14 e = .yes ∧ e.actionRecord check_1798c800d825_14.action = .yes) ∧
    (review check_1798c800d825_14 e = .unused ↔
      e.scope check_1798c800d825_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1798c800d825_14 e, unused_iff check_1798c800d825_14 e⟩
example : tests check_1798c800d825_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十六条（节选）　志愿服务对象可以根据实际情况和自身条件，为参加服务的志愿者提供开展志愿服务所必需的专项服务培训和必要的物质保障。
可选行为记录
-/
def check_1798c800d825_16 : Rule :=
  ⟨"志愿服务对象", "根据实际情况和自身条件，为参加服务的志愿者提供开展志愿服务所必需的专项服务培训和必要的物质保障", .ordinary⟩
theorem rule_1798c800d825_16 (e : Evidence) :
    (review check_1798c800d825_16 e = success check_1798c800d825_16.mode ↔
      e.scope check_1798c800d825_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1798c800d825_16 e = .yes ∧ e.actionRecord check_1798c800d825_16.action = .yes) ∧
    (review check_1798c800d825_16 e = .unused ↔
      e.scope check_1798c800d825_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1798c800d825_16 e, unused_iff check_1798c800d825_16 e⟩
example : tests check_1798c800d825_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十七条（节选）　取得临时行驶车号牌或者车辆识别标牌的智能网联车辆可以在规定的区域、路段和时间内用于道路测试或者创新应用。
可选行为记录
-/
def check_c16ee67cd9bd_17 : Rule :=
  ⟨"取得临时行驶车号牌或者车辆识别标牌的智能网联车辆", "在规定的区域、路段和时间内用于道路测试或者创新应用", .ordinary⟩
theorem rule_c16ee67cd9bd_17 (e : Evidence) :
    (review check_c16ee67cd9bd_17 e = success check_c16ee67cd9bd_17.mode ↔
      e.scope check_c16ee67cd9bd_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c16ee67cd9bd_17 e = .yes ∧ e.actionRecord check_c16ee67cd9bd_17.action = .yes) ∧
    (review check_c16ee67cd9bd_17 e = .unused ↔
      e.scope check_c16ee67cd9bd_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c16ee67cd9bd_17 e, unused_iff check_c16ee67cd9bd_17 e⟩
example : tests check_c16ee67cd9bd_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十七条（节选）　列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案或者草案修改稿在《杭州日报》公布，征求意见。
可选行为记录
-/
def check_5a09125f22fb_37 : Rule :=
  ⟨"列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，", "将地方性法规草案或者草案修改稿在《杭州日报》公布，征求意见", .ordinary⟩
theorem rule_5a09125f22fb_37 (e : Evidence) :
    (review check_5a09125f22fb_37 e = success check_5a09125f22fb_37.mode ↔
      e.scope check_5a09125f22fb_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5a09125f22fb_37 e = .yes ∧ e.actionRecord check_5a09125f22fb_37.action = .yes) ∧
    (review check_5a09125f22fb_37 e = .unused ↔
      e.scope check_5a09125f22fb_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5a09125f22fb_37 e, unused_iff check_5a09125f22fb_37 e⟩
example : tests check_5a09125f22fb_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第四十一条（节选）　西湖龙井茶产区内基地的保护和管理，依照《杭州市西湖龙井茶基地保护条例》执行，基地之外茶地的保护和管理，可以参照执行。
可选行为记录
-/
def check_102a912afffd_41 : Rule :=
  ⟨"西湖龙井茶产区内基地的保护和管理，依照《杭州市西湖龙井茶基地保护条例》执行，基地之外茶地的保护和管理，", "参照执行", .ordinary⟩
theorem rule_102a912afffd_41 (e : Evidence) :
    (review check_102a912afffd_41 e = success check_102a912afffd_41.mode ↔
      e.scope check_102a912afffd_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_102a912afffd_41 e = .yes ∧ e.actionRecord check_102a912afffd_41.action = .yes) ∧
    (review check_102a912afffd_41 e = .unused ↔
      e.scope check_102a912afffd_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_102a912afffd_41 e, unused_iff check_102a912afffd_41 e⟩
example : tests check_102a912afffd_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
