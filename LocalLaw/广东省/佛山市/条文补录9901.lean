import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五十八条（节选）　公共收益主要用于补充住宅专项维修资金，也可以按照全体业主的决定使用。
可选行为记录
-/
def check_d79d5dd38fd4_58 : Rule :=
  ⟨"公共收益主要用于补充住宅专项维修资金，也", "按照全体业主的决定使用", .ordinary⟩
theorem rule_d79d5dd38fd4_58 (e : Evidence) :
    (review check_d79d5dd38fd4_58 e = success check_d79d5dd38fd4_58.mode ↔
      e.scope check_d79d5dd38fd4_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d79d5dd38fd4_58 e = .yes ∧ e.actionRecord check_d79d5dd38fd4_58.action = .yes) ∧
    (review check_d79d5dd38fd4_58 e = .unused ↔
      e.scope check_d79d5dd38fd4_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d79d5dd38fd4_58 e, unused_iff check_d79d5dd38fd4_58 e⟩
example : tests check_d79d5dd38fd4_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第七条（节选）　鼓励运用保险机制创新经营性自建房使用安全管理方式，安全责任人可以通过向商业保险公司购买服务等方式，建立商业保险、风险基金等风险管理机制。
可选行为记录
-/
def check_e9b4d559a1b3_7 : Rule :=
  ⟨"鼓励运用保险机制创新经营性自建房使用安全管理方式，安全责任人", "通过向商业保险公司购买服务等方式，建立商业保险、风险基金等风险管理机制", .ordinary⟩
theorem rule_e9b4d559a1b3_7 (e : Evidence) :
    (review check_e9b4d559a1b3_7 e = success check_e9b4d559a1b3_7.mode ↔
      e.scope check_e9b4d559a1b3_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e9b4d559a1b3_7 e = .yes ∧ e.actionRecord check_e9b4d559a1b3_7.action = .yes) ∧
    (review check_e9b4d559a1b3_7 e = .unused ↔
      e.scope check_e9b4d559a1b3_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e9b4d559a1b3_7 e, unused_iff check_e9b4d559a1b3_7 e⟩
example : tests check_e9b4d559a1b3_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
