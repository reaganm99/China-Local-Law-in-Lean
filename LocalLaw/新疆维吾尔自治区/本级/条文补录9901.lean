import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十一条（节选）　自治区人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_f8fbae7d799a_51 : Rule :=
  ⟨"自治区人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_f8fbae7d799a_51 (e : Evidence) :
    (review check_f8fbae7d799a_51 e = success check_f8fbae7d799a_51.mode ↔
      e.scope check_f8fbae7d799a_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f8fbae7d799a_51 e = .yes ∧ e.actionRecord check_f8fbae7d799a_51.action = .yes) ∧
    (review check_f8fbae7d799a_51 e = .unused ↔
      e.scope check_f8fbae7d799a_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f8fbae7d799a_51 e, unused_iff check_f8fbae7d799a_51 e⟩
example : tests check_f8fbae7d799a_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十七条（节选）　经会议主持人许可，发言时间可以适当延长。
可选行为记录
-/
def check_f8fbae7d799a_57 : Rule :=
  ⟨"经会议主持人许可，发言时间", "适当延长", .ordinary⟩
theorem rule_f8fbae7d799a_57 (e : Evidence) :
    (review check_f8fbae7d799a_57 e = success check_f8fbae7d799a_57.mode ↔
      e.scope check_f8fbae7d799a_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f8fbae7d799a_57 e = .yes ∧ e.actionRecord check_f8fbae7d799a_57.action = .yes) ∧
    (review check_f8fbae7d799a_57 e = .unused ↔
      e.scope check_f8fbae7d799a_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f8fbae7d799a_57 e, unused_iff check_f8fbae7d799a_57 e⟩
example : tests check_f8fbae7d799a_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十一条（节选）　行政机关或者法律、法规授权的具有管理社会公共事务职能的组织，对与行政管理有关的民事纠纷，可以根据当事人申请，依照法律法规授权进行裁决。
可选行为记录
-/
def check_ddd6bba47abd_31 : Rule :=
  ⟨"行政机关或者法律、法规授权的具有管理社会公共事务职能的组织，对与行政管理有关的民事纠纷，", "根据当事人申请，依照法律法规授权进行裁决", .ordinary⟩
theorem rule_ddd6bba47abd_31 (e : Evidence) :
    (review check_ddd6bba47abd_31 e = success check_ddd6bba47abd_31.mode ↔
      e.scope check_ddd6bba47abd_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ddd6bba47abd_31 e = .yes ∧ e.actionRecord check_ddd6bba47abd_31.action = .yes) ∧
    (review check_ddd6bba47abd_31 e = .unused ↔
      e.scope check_ddd6bba47abd_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ddd6bba47abd_31 e, unused_iff check_ddd6bba47abd_31 e⟩
example : tests check_ddd6bba47abd_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十七条（节选）　开发区可以与其他区域或者企业采取合作共建、委托管理等方式，建设跨区域合作产业园区或者产业合作联盟，拓展发展空间。
可选行为记录
-/
def check_8dbf4e1cf7ea_37 : Rule :=
  ⟨"开发区", "与其他区域或者企业采取合作共建、委托管理等方式，建设跨区域合作产业园区或者产业合作联盟，拓展发展空间", .ordinary⟩
theorem rule_8dbf4e1cf7ea_37 (e : Evidence) :
    (review check_8dbf4e1cf7ea_37 e = success check_8dbf4e1cf7ea_37.mode ↔
      e.scope check_8dbf4e1cf7ea_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8dbf4e1cf7ea_37 e = .yes ∧ e.actionRecord check_8dbf4e1cf7ea_37.action = .yes) ∧
    (review check_8dbf4e1cf7ea_37 e = .unused ↔
      e.scope check_8dbf4e1cf7ea_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8dbf4e1cf7ea_37 e, unused_iff check_8dbf4e1cf7ea_37 e⟩
example : tests check_8dbf4e1cf7ea_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
