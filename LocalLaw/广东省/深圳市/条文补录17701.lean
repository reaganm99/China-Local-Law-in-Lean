import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第九条（节选）　市规划和自然资源部门应当根据城市发展和城市规划，组织编制建筑物配建停车位标准，并应当征求市公安交管、住房建设、交通运输等相关部门或者单位的意见，报市人民政府批准后实施。
相邻行为分别核对义务与义务
-/
def check_e77d893e5646_9 : Rule :=
  ⟨⟨"市规划和自然资源部门", .duty, "根据城市发展和城市规划，组织编制建筑物配建停车位标准"⟩, ⟨"并", .duty, "征求市公安交管、住房建设、交通运输等相关部门或者单位的意见，报市人民政府批准后实施"⟩⟩
theorem rule_e77d893e5646_9 (a b : Evidence) :
    review check_e77d893e5646_9 a b =
      (interpret check_e77d893e5646_9.first.mode .yes, interpret check_e77d893e5646_9.second.mode .yes) ↔
      (a.applies check_e77d893e5646_9.first = .yes ∧ a.occurrence check_e77d893e5646_9.first = .yes) ∧
      (b.applies check_e77d893e5646_9.second = .yes ∧ b.occurrence check_e77d893e5646_9.second = .yes) :=
  review_iff check_e77d893e5646_9 a b
example : tests check_e77d893e5646_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十三条（节选）　员工患病或者非因工负伤停止工作进行医疗，在国家规定的医疗期内的，用人单位应当按照不低于本人正常工作时间工资的百分之六十支付员工病伤假期工资，但是不得低于本市最低工资标准的百分之八十。
相邻行为分别核对义务与禁止
-/
def check_6ddc9235b69d_23 : Rule :=
  ⟨⟨"员工患病或者非因工负伤停止工作进行医疗，在国家规定的医疗期内的，用人单位", .duty, "按照不低于本人正常工作时间工资的百分之六十支付员工病伤假期工资"⟩, ⟨"但是", .ban, "低于本市最低工资标准的百分之八十"⟩⟩
theorem rule_6ddc9235b69d_23 (a b : Evidence) :
    review check_6ddc9235b69d_23 a b =
      (interpret check_6ddc9235b69d_23.first.mode .yes, interpret check_6ddc9235b69d_23.second.mode .yes) ↔
      (a.applies check_6ddc9235b69d_23.first = .yes ∧ a.occurrence check_6ddc9235b69d_23.first = .yes) ∧
      (b.applies check_6ddc9235b69d_23.second = .yes ∧ b.occurrence check_6ddc9235b69d_23.second = .yes) :=
  review_iff check_6ddc9235b69d_23 a b
example : tests check_6ddc9235b69d_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
