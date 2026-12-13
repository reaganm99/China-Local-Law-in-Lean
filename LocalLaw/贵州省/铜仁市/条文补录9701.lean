import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十四条（节选）　物业服务人承接物业前，建设单位和物业服务人应当在县级住房和城乡建设、规划主管部门以及街道办事处、乡镇人民政府和业主代表参与下，对物业共用部位、共用设施设备、物业服务用房等开展承接查验。
应为事项正反记录核对
-/
def check_adebd5adb14a_24 : Rule :=
  ⟨"物业服务人承接物业前，建设单位和物业服务人", .duty, "在县级住房和城乡建设、规划主管部门以及街道办事处、乡镇人民政府和业主代表参与下，对物业共用部位、共用设施设备、物业服务用房等开展承接查验"⟩
theorem rule_adebd5adb14a_24 (e : Evidence) :
    (review check_adebd5adb14a_24 e = present check_adebd5adb14a_24.mode ↔ eligible check_adebd5adb14a_24 e ∧
      e.confirms check_adebd5adb14a_24.conduct = .yes ∧ e.refutes check_adebd5adb14a_24.conduct = .no) ∧
    (review check_adebd5adb14a_24 e = absent check_adebd5adb14a_24.mode ↔ eligible check_adebd5adb14a_24 e ∧
      e.confirms check_adebd5adb14a_24.conduct = .no ∧ e.refutes check_adebd5adb14a_24.conduct = .yes) ∧
    (review check_adebd5adb14a_24 e = .conflict ↔ eligible check_adebd5adb14a_24 e ∧
      e.confirms check_adebd5adb14a_24.conduct = .yes ∧ e.refutes check_adebd5adb14a_24.conduct = .yes) :=
  outcomes check_adebd5adb14a_24 e
example : tests check_adebd5adb14a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，市人民政府、各专门委员会可以向常务委员会提出法规解释要求或者提出相关法规案。
可选事项正反记录核对
-/
def check_dfa8fd5d6c45_44 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，市人民政府、各专门委员会", .choice, "向常务委员会提出法规解释要求或者提出相关法规案"⟩
theorem rule_dfa8fd5d6c45_44 (e : Evidence) :
    (review check_dfa8fd5d6c45_44 e = present check_dfa8fd5d6c45_44.mode ↔ eligible check_dfa8fd5d6c45_44 e ∧
      e.confirms check_dfa8fd5d6c45_44.conduct = .yes ∧ e.refutes check_dfa8fd5d6c45_44.conduct = .no) ∧
    (review check_dfa8fd5d6c45_44 e = absent check_dfa8fd5d6c45_44.mode ↔ eligible check_dfa8fd5d6c45_44 e ∧
      e.confirms check_dfa8fd5d6c45_44.conduct = .no ∧ e.refutes check_dfa8fd5d6c45_44.conduct = .yes) ∧
    (review check_dfa8fd5d6c45_44 e = .conflict ↔ eligible check_dfa8fd5d6c45_44 e ∧
      e.confirms check_dfa8fd5d6c45_44.conduct = .yes ∧ e.refutes check_dfa8fd5d6c45_44.conduct = .yes) :=
  outcomes check_dfa8fd5d6c45_44 e
example : tests check_dfa8fd5d6c45_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四十八条（节选）　地方性法规被修改的，应当同时公布新的法规文本。
应为事项正反记录核对
-/
def check_dfa8fd5d6c45_48 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "同时公布新的法规文本"⟩
theorem rule_dfa8fd5d6c45_48 (e : Evidence) :
    (review check_dfa8fd5d6c45_48 e = present check_dfa8fd5d6c45_48.mode ↔ eligible check_dfa8fd5d6c45_48 e ∧
      e.confirms check_dfa8fd5d6c45_48.conduct = .yes ∧ e.refutes check_dfa8fd5d6c45_48.conduct = .no) ∧
    (review check_dfa8fd5d6c45_48 e = absent check_dfa8fd5d6c45_48.mode ↔ eligible check_dfa8fd5d6c45_48 e ∧
      e.confirms check_dfa8fd5d6c45_48.conduct = .no ∧ e.refutes check_dfa8fd5d6c45_48.conduct = .yes) ∧
    (review check_dfa8fd5d6c45_48 e = .conflict ↔ eligible check_dfa8fd5d6c45_48 e ∧
      e.confirms check_dfa8fd5d6c45_48.conduct = .yes ∧ e.refutes check_dfa8fd5d6c45_48.conduct = .yes) :=
  outcomes check_dfa8fd5d6c45_48 e
example : tests check_dfa8fd5d6c45_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十三条（节选）　工程竣工后，应当及时清理施工场地，恢复植被和环境原状。
应为事项正反记录核对
-/
def check_93fc3bbf704f_23 : Rule :=
  ⟨"工程竣工后，", .duty, "及时清理施工场地，恢复植被和环境原状"⟩
theorem rule_93fc3bbf704f_23 (e : Evidence) :
    (review check_93fc3bbf704f_23 e = present check_93fc3bbf704f_23.mode ↔ eligible check_93fc3bbf704f_23 e ∧
      e.confirms check_93fc3bbf704f_23.conduct = .yes ∧ e.refutes check_93fc3bbf704f_23.conduct = .no) ∧
    (review check_93fc3bbf704f_23 e = absent check_93fc3bbf704f_23.mode ↔ eligible check_93fc3bbf704f_23 e ∧
      e.confirms check_93fc3bbf704f_23.conduct = .no ∧ e.refutes check_93fc3bbf704f_23.conduct = .yes) ∧
    (review check_93fc3bbf704f_23 e = .conflict ↔ eligible check_93fc3bbf704f_23 e ∧
      e.confirms check_93fc3bbf704f_23.conduct = .yes ∧ e.refutes check_93fc3bbf704f_23.conduct = .yes) :=
  outcomes check_93fc3bbf704f_23 e
example : tests check_93fc3bbf704f_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
