import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十四条（节选）　列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案向社会公布，征求意见。
可选行为记录
-/
def check_b5313527971d_34 : Rule :=
  ⟨"列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，", "将地方性法规草案向社会公布，征求意见", .ordinary⟩
theorem rule_b5313527971d_34 (e : Evidence) :
    (review check_b5313527971d_34 e = success check_b5313527971d_34.mode ↔
      e.scope check_b5313527971d_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b5313527971d_34 e = .yes ∧ e.actionRecord check_b5313527971d_34.action = .yes) ∧
    (review check_b5313527971d_34 e = .unused ↔
      e.scope check_b5313527971d_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b5313527971d_34 e, unused_iff check_b5313527971d_34 e⟩
example : tests check_b5313527971d_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第五十条（节选）　抚顺县、清原满族自治县、新宾满族自治县可以根据本地区实际情况参照本条例执行。
可选行为记录
-/
def check_80292d0d0b18_50 : Rule :=
  ⟨"抚顺县、清原满族自治县、新宾满族自治县", "根据本地区实际情况参照本条例执行", .ordinary⟩
theorem rule_80292d0d0b18_50 (e : Evidence) :
    (review check_80292d0d0b18_50 e = success check_80292d0d0b18_50.mode ↔
      e.scope check_80292d0d0b18_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_80292d0d0b18_50 e = .yes ∧ e.actionRecord check_80292d0d0b18_50.action = .yes) ∧
    (review check_80292d0d0b18_50 e = .unused ↔
      e.scope check_80292d0d0b18_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_80292d0d0b18_50 e, unused_iff check_80292d0d0b18_50 e⟩
example : tests check_80292d0d0b18_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第二十一条（节选）　市人民政府可以根据气象变化情况，决定提前或者延长供热，并给予供热单位相应补偿。
可选行为记录
-/
def check_8169b94bbb00_21 : Rule :=
  ⟨"市人民政府", "根据气象变化情况，决定提前或者延长供热，并给予供热单位相应补偿", .ordinary⟩
theorem rule_8169b94bbb00_21 (e : Evidence) :
    (review check_8169b94bbb00_21 e = success check_8169b94bbb00_21.mode ↔
      e.scope check_8169b94bbb00_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8169b94bbb00_21 e = .yes ∧ e.actionRecord check_8169b94bbb00_21.action = .yes) ∧
    (review check_8169b94bbb00_21 e = .unused ↔
      e.scope check_8169b94bbb00_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8169b94bbb00_21 e, unused_iff check_8169b94bbb00_21 e⟩
example : tests check_8169b94bbb00_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四十六条（节选）　抚顺县、清原满族自治县、新宾满族自治县可以根据本地区实际情况参照本条例执行。
可选行为记录
-/
def check_8169b94bbb00_46 : Rule :=
  ⟨"抚顺县、清原满族自治县、新宾满族自治县", "根据本地区实际情况参照本条例执行", .ordinary⟩
theorem rule_8169b94bbb00_46 (e : Evidence) :
    (review check_8169b94bbb00_46 e = success check_8169b94bbb00_46.mode ↔
      e.scope check_8169b94bbb00_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8169b94bbb00_46 e = .yes ∧ e.actionRecord check_8169b94bbb00_46.action = .yes) ∧
    (review check_8169b94bbb00_46 e = .unused ↔
      e.scope check_8169b94bbb00_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8169b94bbb00_46 e, unused_iff check_8169b94bbb00_46 e⟩
example : tests check_8169b94bbb00_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第十三条（节选）　技术的拥有者可以将其技术作价向技术交易的另一方投资入股。
可选行为记录
-/
def check_c890c1d4b3fe_13 : Rule :=
  ⟨"技术的拥有者", "将其技术作价向技术交易的另一方投资入股", .ordinary⟩
theorem rule_c890c1d4b3fe_13 (e : Evidence) :
    (review check_c890c1d4b3fe_13 e = success check_c890c1d4b3fe_13.mode ↔
      e.scope check_c890c1d4b3fe_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c890c1d4b3fe_13 e = .yes ∧ e.actionRecord check_c890c1d4b3fe_13.action = .yes) ∧
    (review check_c890c1d4b3fe_13 e = .unused ↔
      e.scope check_c890c1d4b3fe_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c890c1d4b3fe_13 e, unused_iff check_c890c1d4b3fe_13 e⟩
example : tests check_c890c1d4b3fe_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
