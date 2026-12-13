import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四十一条（节选）　违反本条例第二十五条第二款规定，在城市道路或者其他公共场所停放废弃机动车的，由公安机关交通管理部门或者城市管理部门将废弃机动车拖移至不妨碍交通的地点或者本部门指定的地点。
分句明示条件·完整前件与指定办理分支
-/
def check_ee8032f9c823_41 : Rule :=
  ⟨"违反本条例第二十五条第二款规定，在城市道路或者其他公共场所停放废弃机动车的", "由公安机关交通管理部门或者城市管理部门将废弃机动车拖移至不妨碍交通的地点或者本部门指定的地点", .assignment⟩
theorem rule_ee8032f9c823_41 (e : Evidence) :
    applyRule check_ee8032f9c823_41 e = result check_ee8032f9c823_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee8032f9c823_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee8032f9c823_41.response = .yes :=
  triggered_iff check_ee8032f9c823_41 e
example : tests check_ee8032f9c823_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二条（节选）　法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_485532ed9ccc_2 : Rule :=
  ⟨"法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_485532ed9ccc_2 (e : Evidence) :
    applyRule check_485532ed9ccc_2 e = result check_485532ed9ccc_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_485532ed9ccc_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_485532ed9ccc_2.response = .yes :=
  triggered_iff check_485532ed9ccc_2 e
example : tests check_485532ed9ccc_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
