import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第三十一条（节选）　法律援助机构核查申请人的经济困难状况，可以通过在线核查、现场核查、协助核查等方式调查核实，或者由申请人进行个人诚信承诺。
可选行为记录
-/
def check_722b769ff7dd_31 : Rule :=
  ⟨"法律援助机构核查申请人的经济困难状况，", "通过在线核查、现场核查、协助核查等方式调查核实，或者由申请人进行个人诚信承诺", .ordinary⟩
theorem rule_722b769ff7dd_31 (e : Evidence) :
    (review check_722b769ff7dd_31 e = success check_722b769ff7dd_31.mode ↔
      e.scope check_722b769ff7dd_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_722b769ff7dd_31 e = .yes ∧ e.actionRecord check_722b769ff7dd_31.action = .yes) ∧
    (review check_722b769ff7dd_31 e = .unused ↔
      e.scope check_722b769ff7dd_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_722b769ff7dd_31 e, unused_iff check_722b769ff7dd_31 e⟩
example : tests check_722b769ff7dd_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第三十九条（节选）　根据监督检查需要，负责社会保险基金监督的行政部门可以通过购买服务的方式委托会计师事务所、鉴定机构等社会专业机构开展论证、鉴定等。
可选行为记录
-/
def check_1f31acfacfe0_39 : Rule :=
  ⟨"根据监督检查需要，负责社会保险基金监督的行政部门", "通过购买服务的方式委托会计师事务所、鉴定机构等社会专业机构开展论证、鉴定等", .ordinary⟩
theorem rule_1f31acfacfe0_39 (e : Evidence) :
    (review check_1f31acfacfe0_39 e = success check_1f31acfacfe0_39.mode ↔
      e.scope check_1f31acfacfe0_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1f31acfacfe0_39 e = .yes ∧ e.actionRecord check_1f31acfacfe0_39.action = .yes) ∧
    (review check_1f31acfacfe0_39 e = .unused ↔
      e.scope check_1f31acfacfe0_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1f31acfacfe0_39 e, unused_iff check_1f31acfacfe0_39 e⟩
example : tests check_1f31acfacfe0_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十九条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织因履行法定职责需要，可以通过共享方式获得相关公共信用信息。
可选行为记录
-/
def check_f33edbcd2fa9_19 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织因履行法定职责需要，", "通过共享方式获得相关公共信用信息", .ordinary⟩
theorem rule_f33edbcd2fa9_19 (e : Evidence) :
    (review check_f33edbcd2fa9_19 e = success check_f33edbcd2fa9_19.mode ↔
      e.scope check_f33edbcd2fa9_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f33edbcd2fa9_19 e = .yes ∧ e.actionRecord check_f33edbcd2fa9_19.action = .yes) ∧
    (review check_f33edbcd2fa9_19 e = .unused ↔
      e.scope check_f33edbcd2fa9_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f33edbcd2fa9_19 e, unused_iff check_f33edbcd2fa9_19 e⟩
example : tests check_f33edbcd2fa9_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
