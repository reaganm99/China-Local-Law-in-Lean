import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十四条（节选）　历史文化名镇、名村保护范围内的历史建筑可以通过保留其原有用地性质的方式流转。
可选行为记录
-/
def check_584f3ba643b1_44 : Rule :=
  ⟨"历史文化名镇、名村保护范围内的历史建筑", "通过保留其原有用地性质的方式流转", .ordinary⟩
theorem rule_584f3ba643b1_44 (e : Evidence) :
    (review check_584f3ba643b1_44 e = success check_584f3ba643b1_44.mode ↔
      e.scope check_584f3ba643b1_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_584f3ba643b1_44 e = .yes ∧ e.actionRecord check_584f3ba643b1_44.action = .yes) ∧
    (review check_584f3ba643b1_44 e = .unused ↔
      e.scope check_584f3ba643b1_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_584f3ba643b1_44 e, unused_iff check_584f3ba643b1_44 e⟩
example : tests check_584f3ba643b1_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第八条（节选）　台湾同胞投资者可以用可自由兑换的货币、机器设备或者其他实物、工业产权、非专利技术，以及从境内投资企业中分得的利润、股息或者其他合法收益等作为投资。
可选行为记录
-/
def check_3009c9eba3c9_8 : Rule :=
  ⟨"台湾同胞投资者", "用可自由兑换的货币、机器设备或者其他实物、工业产权、非专利技术，以及从境内投资企业中分得的利润、股息或者其他合法收益等作为投资", .ordinary⟩
theorem rule_3009c9eba3c9_8 (e : Evidence) :
    (review check_3009c9eba3c9_8 e = success check_3009c9eba3c9_8.mode ↔
      e.scope check_3009c9eba3c9_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3009c9eba3c9_8 e = .yes ∧ e.actionRecord check_3009c9eba3c9_8.action = .yes) ∧
    (review check_3009c9eba3c9_8 e = .unused ↔
      e.scope check_3009c9eba3c9_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3009c9eba3c9_8 e, unused_iff check_3009c9eba3c9_8 e⟩
example : tests check_3009c9eba3c9_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十五条（节选）　既有建筑改造的建筑退线、建筑间距、日照时间、绿地率、机动车停车位数量等无法达到现行标准和规范的，在保障公共安全的前提下，经物业权利人依法表决同意，可以对相关标准和规范进行适应性优化，按照不低于现状条件进行改造。
可选行为记录
-/
def check_f29068d5e79f_45 : Rule :=
  ⟨"既有建筑改造的建筑退线、建筑间距、日照时间、绿地率、机动车停车位数量等无法达到现行标准和规范的，在保障公共安全的前提下，经物业权利人依法表决同意，", "对相关标准和规范进行适应性优化，按照不低于现状条件进行改造", .ordinary⟩
theorem rule_f29068d5e79f_45 (e : Evidence) :
    (review check_f29068d5e79f_45 e = success check_f29068d5e79f_45.mode ↔
      e.scope check_f29068d5e79f_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f29068d5e79f_45 e = .yes ∧ e.actionRecord check_f29068d5e79f_45.action = .yes) ∧
    (review check_f29068d5e79f_45 e = .unused ↔
      e.scope check_f29068d5e79f_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f29068d5e79f_45 e, unused_iff check_f29068d5e79f_45 e⟩
example : tests check_f29068d5e79f_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三十四条（节选）　科普工作者获得的县级以上科普工作奖励、指导学生参加县级以上科技类竞赛获得的奖励、完成并获验收通过的受委托科普活动项目等，可以作为工作业绩考核的依据。
可选行为记录
-/
def check_60c958db5407_34 : Rule :=
  ⟨"科普工作者获得的县级以上科普工作奖励、指导学生参加县级以上科技类竞赛获得的奖励、完成并获验收通过的受委托科普活动项目等，", "作为工作业绩考核的依据", .ordinary⟩
theorem rule_60c958db5407_34 (e : Evidence) :
    (review check_60c958db5407_34 e = success check_60c958db5407_34.mode ↔
      e.scope check_60c958db5407_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_60c958db5407_34 e = .yes ∧ e.actionRecord check_60c958db5407_34.action = .yes) ∧
    (review check_60c958db5407_34 e = .unused ↔
      e.scope check_60c958db5407_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_60c958db5407_34 e, unused_iff check_60c958db5407_34 e⟩
example : tests check_60c958db5407_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第十五条（节选）　教育、劳动行政部门和其他有关行政部门及其委托的行业组织，可以对职业教育校企合作项目及其实施情况进行检查、评估，检查、评估结果作为政府专项资金资助或奖励的依据。
可选行为记录
-/
def check_e16403980e23_15 : Rule :=
  ⟨"教育、劳动行政部门和其他有关行政部门及其委托的行业组织，", "对职业教育校企合作项目及其实施情况进行检查、评估，检查、评估结果作为政府专项资金资助或奖励的依据", .ordinary⟩
theorem rule_e16403980e23_15 (e : Evidence) :
    (review check_e16403980e23_15 e = success check_e16403980e23_15.mode ↔
      e.scope check_e16403980e23_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e16403980e23_15 e = .yes ∧ e.actionRecord check_e16403980e23_15.action = .yes) ∧
    (review check_e16403980e23_15 e = .unused ↔
      e.scope check_e16403980e23_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e16403980e23_15 e, unused_iff check_e16403980e23_15 e⟩
example : tests check_e16403980e23_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
