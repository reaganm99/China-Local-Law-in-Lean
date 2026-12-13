import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十条（节选）　国家市场准入负面清单以外的领域，各类市场主体均可以依法平等进入。
可选行为记录
-/
def check_2395f509a9ed_10 : Rule :=
  ⟨"国家市场准入负面清单以外的领域，各类市场主体均", "依法平等进入", .ordinary⟩
theorem rule_2395f509a9ed_10 (e : Evidence) :
    (review check_2395f509a9ed_10 e = success check_2395f509a9ed_10.mode ↔
      e.scope check_2395f509a9ed_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2395f509a9ed_10 e = .yes ∧ e.actionRecord check_2395f509a9ed_10.action = .yes) ∧
    (review check_2395f509a9ed_10 e = .unused ↔
      e.scope check_2395f509a9ed_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2395f509a9ed_10 e, unused_iff check_2395f509a9ed_10 e⟩
example : tests check_2395f509a9ed_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十四条（节选）　地方性法规施行前，该行政措施可以继续实施。
可选行为记录
-/
def check_7b2fa61a8f39_14 : Rule :=
  ⟨"地方性法规施行前，该行政措施", "继续实施", .ordinary⟩
theorem rule_7b2fa61a8f39_14 (e : Evidence) :
    (review check_7b2fa61a8f39_14 e = success check_7b2fa61a8f39_14.mode ↔
      e.scope check_7b2fa61a8f39_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7b2fa61a8f39_14 e = .yes ∧ e.actionRecord check_7b2fa61a8f39_14.action = .yes) ∧
    (review check_7b2fa61a8f39_14 e = .unused ↔
      e.scope check_7b2fa61a8f39_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7b2fa61a8f39_14 e, unused_iff check_7b2fa61a8f39_14 e⟩
example : tests check_7b2fa61a8f39_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第七十条（节选）　重要立法项目可以由常务委员会和市人民政府分管领导共同担任组长，组织实施地方性法规草案起草工作，协调解决立法中的重大问题和重要事项。
可选行为记录
-/
def check_7b2fa61a8f39_70 : Rule :=
  ⟨"重要立法项目", "由常务委员会和市人民政府分管领导共同担任组长，组织实施地方性法规草案起草工作，协调解决立法中的重大问题和重要事项", .ordinary⟩
theorem rule_7b2fa61a8f39_70 (e : Evidence) :
    (review check_7b2fa61a8f39_70 e = success check_7b2fa61a8f39_70.mode ↔
      e.scope check_7b2fa61a8f39_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7b2fa61a8f39_70 e = .yes ∧ e.actionRecord check_7b2fa61a8f39_70.action = .yes) ∧
    (review check_7b2fa61a8f39_70 e = .unused ↔
      e.scope check_7b2fa61a8f39_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7b2fa61a8f39_70 e, unused_iff check_7b2fa61a8f39_70 e⟩
example : tests check_7b2fa61a8f39_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二十七条（节选）　古建筑可以依法作为资产向银行抵押贷款。
可选行为记录
-/
def check_4b4dd3722bfd_27 : Rule :=
  ⟨"古建筑", "依法作为资产向银行抵押贷款", .ordinary⟩
theorem rule_4b4dd3722bfd_27 (e : Evidence) :
    (review check_4b4dd3722bfd_27 e = success check_4b4dd3722bfd_27.mode ↔
      e.scope check_4b4dd3722bfd_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4b4dd3722bfd_27 e = .yes ∧ e.actionRecord check_4b4dd3722bfd_27.action = .yes) ∧
    (review check_4b4dd3722bfd_27 e = .unused ↔
      e.scope check_4b4dd3722bfd_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4b4dd3722bfd_27 e, unused_iff check_4b4dd3722bfd_27 e⟩
example : tests check_4b4dd3722bfd_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第十七条（节选）　物业服务合同中可以就生活垃圾分类投放服务内容进行约定。
可选行为记录
-/
def check_bf401be61809_17 : Rule :=
  ⟨"物业服务合同中", "就生活垃圾分类投放服务内容进行约定", .ordinary⟩
theorem rule_bf401be61809_17 (e : Evidence) :
    (review check_bf401be61809_17 e = success check_bf401be61809_17.mode ↔
      e.scope check_bf401be61809_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bf401be61809_17 e = .yes ∧ e.actionRecord check_bf401be61809_17.action = .yes) ∧
    (review check_bf401be61809_17 e = .unused ↔
      e.scope check_bf401be61809_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bf401be61809_17 e, unused_iff check_bf401be61809_17 e⟩
example : tests check_bf401be61809_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
