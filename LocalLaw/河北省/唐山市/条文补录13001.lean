import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二十六条（节选）　古树名木保护范围内不得新建、改建、扩建建筑物、构筑物，城市道路建设不得影响古树名木的保护管理。
同句分段核对禁止与禁止
-/
def check_5a6112abb562_26 : Rule :=
  ⟨⟨"古树名木保护范围内", .ban, "新建、改建、扩建建筑物、构筑物"⟩, ⟨"城市道路建设", .ban, "影响古树名木的保护管理"⟩⟩
theorem rule_5a6112abb562_26 (a b : Evidence) :
    review check_5a6112abb562_26 a b =
      (interpret check_5a6112abb562_26.first.mode .yes, interpret check_5a6112abb562_26.second.mode .yes) ↔
      (a.applies check_5a6112abb562_26.first = .yes ∧ a.occurrence check_5a6112abb562_26.first = .yes) ∧
      (b.applies check_5a6112abb562_26.second = .yes ∧ b.occurrence check_5a6112abb562_26.second = .yes) :=
  review_iff check_5a6112abb562_26 a b
example : tests check_5a6112abb562_26 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第三十八条（节选）　在城市道路照明电缆线路附近水平或者垂直施工作业，危及线路安全的，施工单位应当按照城市照明设施维护单位要求，采取保护措施后方可作业，工程施工后应当将城市照明设施恢复至安全状态。
同句分段核对义务与义务
-/
def check_935e61382b9c_38 : Rule :=
  ⟨⟨"在城市道路照明电缆线路附近水平或者垂直施工作业，危及线路安全的，施工单位", .duty, "按照城市照明设施维护单位要求，采取保护措施后方可作业"⟩, ⟨"工程施工后", .duty, "将城市照明设施恢复至安全状态"⟩⟩
theorem rule_935e61382b9c_38 (a b : Evidence) :
    review check_935e61382b9c_38 a b =
      (interpret check_935e61382b9c_38.first.mode .yes, interpret check_935e61382b9c_38.second.mode .yes) ↔
      (a.applies check_935e61382b9c_38.first = .yes ∧ a.occurrence check_935e61382b9c_38.first = .yes) ∧
      (b.applies check_935e61382b9c_38.second = .yes ∧ b.occurrence check_935e61382b9c_38.second = .yes) :=
  review_iff check_935e61382b9c_38 a b
example : tests check_935e61382b9c_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
