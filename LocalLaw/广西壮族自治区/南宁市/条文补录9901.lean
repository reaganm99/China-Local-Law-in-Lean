import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十七条（节选）　开发区项目用地可以根据国家供地政策以及项目投资方向、规模、科技含量等状况予以优先安排。
可选行为记录
-/
def check_da0d7566ae59_27 : Rule :=
  ⟨"开发区项目用地", "根据国家供地政策以及项目投资方向、规模、科技含量等状况予以优先安排", .ordinary⟩
theorem rule_da0d7566ae59_27 (e : Evidence) :
    (review check_da0d7566ae59_27 e = success check_da0d7566ae59_27.mode ↔
      e.scope check_da0d7566ae59_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da0d7566ae59_27 e = .yes ∧ e.actionRecord check_da0d7566ae59_27.action = .yes) ∧
    (review check_da0d7566ae59_27 e = .unused ↔
      e.scope check_da0d7566ae59_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da0d7566ae59_27 e, unused_iff check_da0d7566ae59_27 e⟩
example : tests check_da0d7566ae59_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第二十六条（节选）　死者亲属因特殊困难，向殡葬服务单位申请并经殡葬管理机构批准，可以减少部分殡仪服务项目的收费。
可选行为记录
-/
def check_cb2c1575f409_26 : Rule :=
  ⟨"死者亲属因特殊困难，向殡葬服务单位申请并经殡葬管理机构批准，", "减少部分殡仪服务项目的收费", .ordinary⟩
theorem rule_cb2c1575f409_26 (e : Evidence) :
    (review check_cb2c1575f409_26 e = success check_cb2c1575f409_26.mode ↔
      e.scope check_cb2c1575f409_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cb2c1575f409_26 e = .yes ∧ e.actionRecord check_cb2c1575f409_26.action = .yes) ∧
    (review check_cb2c1575f409_26 e = .unused ↔
      e.scope check_cb2c1575f409_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cb2c1575f409_26 e, unused_iff check_cb2c1575f409_26 e⟩
example : tests check_cb2c1575f409_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第十条（节选）　合理利用区和管理服务区可以开展不损害湿地生态系统功能的湿地旅游、经营服务等活动。
可选行为记录
-/
def check_c5f3aacb4d97_10 : Rule :=
  ⟨"合理利用区和管理服务区", "开展不损害湿地生态系统功能的湿地旅游、经营服务等活动", .ordinary⟩
theorem rule_c5f3aacb4d97_10 (e : Evidence) :
    (review check_c5f3aacb4d97_10 e = success check_c5f3aacb4d97_10.mode ↔
      e.scope check_c5f3aacb4d97_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c5f3aacb4d97_10 e = .yes ∧ e.actionRecord check_c5f3aacb4d97_10.action = .yes) ∧
    (review check_c5f3aacb4d97_10 e = .unused ↔
      e.scope check_c5f3aacb4d97_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c5f3aacb4d97_10 e, unused_iff check_c5f3aacb4d97_10 e⟩
example : tests check_c5f3aacb4d97_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
