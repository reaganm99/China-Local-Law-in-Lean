import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十二条（节选）　鼓励志愿者通过国务院民政部门指定的志愿服务信息系统自行注册，也可以通过志愿服务组织进行注册。
可选行为记录
-/
def check_f4a13763b3db_12 : Rule :=
  ⟨"鼓励志愿者通过国务院民政部门指定的志愿服务信息系统自行注册，也", "通过志愿服务组织进行注册", .ordinary⟩
theorem rule_f4a13763b3db_12 (e : Evidence) :
    (review check_f4a13763b3db_12 e = success check_f4a13763b3db_12.mode ↔
      e.scope check_f4a13763b3db_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f4a13763b3db_12 e = .yes ∧ e.actionRecord check_f4a13763b3db_12.action = .yes) ∧
    (review check_f4a13763b3db_12 e = .unused ↔
      e.scope check_f4a13763b3db_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f4a13763b3db_12 e, unused_iff check_f4a13763b3db_12 e⟩
example : tests check_f4a13763b3db_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第十七条（节选）　集体协商主要采取会议形式，也可以采取书面形式。
可选行为记录
-/
def check_eb56fef7b0da_17 : Rule :=
  ⟨"集体协商主要采取会议形式，也", "采取书面形式", .ordinary⟩
theorem rule_eb56fef7b0da_17 (e : Evidence) :
    (review check_eb56fef7b0da_17 e = success check_eb56fef7b0da_17.mode ↔
      e.scope check_eb56fef7b0da_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb56fef7b0da_17 e = .yes ∧ e.actionRecord check_eb56fef7b0da_17.action = .yes) ∧
    (review check_eb56fef7b0da_17 e = .unused ↔
      e.scope check_eb56fef7b0da_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb56fef7b0da_17 e, unused_iff check_eb56fef7b0da_17 e⟩
example : tests check_eb56fef7b0da_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十四条（节选）　集体合同或者专项集体合同期满前三个月内，双方均可以向对方提出重新订立或者续订的要求。
可选行为记录
-/
def check_eb56fef7b0da_24 : Rule :=
  ⟨"集体合同或者专项集体合同期满前三个月内，双方均", "向对方提出重新订立或者续订的要求", .ordinary⟩
theorem rule_eb56fef7b0da_24 (e : Evidence) :
    (review check_eb56fef7b0da_24 e = success check_eb56fef7b0da_24.mode ↔
      e.scope check_eb56fef7b0da_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb56fef7b0da_24 e = .yes ∧ e.actionRecord check_eb56fef7b0da_24.action = .yes) ∧
    (review check_eb56fef7b0da_24 e = .unused ↔
      e.scope check_eb56fef7b0da_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb56fef7b0da_24 e, unused_iff check_eb56fef7b0da_24 e⟩
example : tests check_eb56fef7b0da_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十九条（节选）　用人单位一方协商代表由用人单位代表组织选派并经公示后产生，也可以由本行业或者本区域内用人单位通过民主推举或者授权委托等方式产生。
可选行为记录
-/
def check_eb56fef7b0da_29 : Rule :=
  ⟨"用人单位一方协商代表由用人单位代表组织选派并经公示后产生，也", "由本行业或者本区域内用人单位通过民主推举或者授权委托等方式产生", .ordinary⟩
theorem rule_eb56fef7b0da_29 (e : Evidence) :
    (review check_eb56fef7b0da_29 e = success check_eb56fef7b0da_29.mode ↔
      e.scope check_eb56fef7b0da_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb56fef7b0da_29 e = .yes ∧ e.actionRecord check_eb56fef7b0da_29.action = .yes) ∧
    (review check_eb56fef7b0da_29 e = .unused ↔
      e.scope check_eb56fef7b0da_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb56fef7b0da_29 e, unused_iff check_eb56fef7b0da_29 e⟩
example : tests check_eb56fef7b0da_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
