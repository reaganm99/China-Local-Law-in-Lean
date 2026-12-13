import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第六十条（节选）　其他管理人接受委托，在住宅物业管理区域为业主提供物业服务的，适用本条例有关物业服务企业的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_2af68e9d832a_60 : Rule :=
  ⟨"其他管理人接受委托，在住宅物业管理区域为业主提供物业服务的", "适用本条例有关物业服务企业的规定", .referral⟩
theorem rule_2af68e9d832a_60 (e : Evidence) :
    applyRule check_2af68e9d832a_60 e = result check_2af68e9d832a_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2af68e9d832a_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2af68e9d832a_60.response = .yes :=
  triggered_iff check_2af68e9d832a_60 e
example : tests check_2af68e9d832a_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第二十四条（节选）　因应急抢险造成他人合法权益损失的，由房屋所在地县级人民政府组织修复或者给予补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_e2a012d66b7d_24 : Rule :=
  ⟨"因应急抢险造成他人合法权益损失的", "由房屋所在地县级人民政府组织修复或者给予补偿", .assignment⟩
theorem rule_e2a012d66b7d_24 (e : Evidence) :
    applyRule check_e2a012d66b7d_24 e = result check_e2a012d66b7d_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2a012d66b7d_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2a012d66b7d_24.response = .yes :=
  triggered_iff check_e2a012d66b7d_24 e
example : tests check_e2a012d66b7d_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十三条（节选）　停车供求矛盾突出的住宅小区，周边道路具备夜间等时段性停车条件，符合安全管理和通行要求的，业主大会、业主委员会或者居（村）民委员会可以向公安机关交通管理部门提出设置时段性道路临时停车泊位的申请，公安机关交通管理等部门按照本条例第二十四条第一款的规定设置。
分句明示条件·完整前件与可选分支
-/
def check_ce0b4a0c23b1_23 : Rule :=
  ⟨"停车供求矛盾突出的住宅小区，周边道路具备夜间等时段性停车条件，符合安全管理和通行要求的", "业主大会、业主委员会或者居（村）民委员会可以向公安机关交通管理部门提出设置时段性道路临时停车泊位的申请，公安机关交通管理等部门按照本条例第二十四条第一款的规定设置", .option⟩
theorem rule_ce0b4a0c23b1_23 (e : Evidence) :
    applyRule check_ce0b4a0c23b1_23 e = result check_ce0b4a0c23b1_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce0b4a0c23b1_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce0b4a0c23b1_23.response = .yes :=
  triggered_iff check_ce0b4a0c23b1_23 e
example : tests check_ce0b4a0c23b1_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第四十六条（节选）　违反本条例规定，有关行政主管部门以及街道办事处已经依照法律、法规予以行政处罚的，风景区管理机构不再处罚。
分句明示条件·完整前件与排除分支
-/
def check_a3db6795d574_46 : Rule :=
  ⟨"违反本条例规定，有关行政主管部门以及街道办事处已经依照法律、法规予以行政处罚的", "风景区管理机构不再处罚", .exclusion⟩
theorem rule_a3db6795d574_46 (e : Evidence) :
    applyRule check_a3db6795d574_46 e = result check_a3db6795d574_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3db6795d574_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3db6795d574_46.response = .yes :=
  triggered_iff check_a3db6795d574_46 e
example : tests check_a3db6795d574_46 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第五十四条（节选）　违反本条例第三十三条第一款规定，乘客无票、持无效车票或者无效乘车证件乘车的，由轨道交通经营单位按照线网最高票价补收票款；
分句明示条件·完整前件与指定办理分支
-/
def check_512384e65fdf_54 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，乘客无票、持无效车票或者无效乘车证件乘车的", "由轨道交通经营单位按照线网最高票价补收票款", .assignment⟩
theorem rule_512384e65fdf_54 (e : Evidence) :
    applyRule check_512384e65fdf_54 e = result check_512384e65fdf_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_512384e65fdf_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_512384e65fdf_54.response = .yes :=
  triggered_iff check_512384e65fdf_54 e
example : tests check_512384e65fdf_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第五十六条（节选）　违反本条例第四十三条、第四十四条规定，危害轨道交通设施设备安全或者运营安全的，轨道交通经营单位应当劝阻和制止；
分句明示条件·完整前件与应办分支
-/
def check_512384e65fdf_56 : Rule :=
  ⟨"违反本条例第四十三条、第四十四条规定，危害轨道交通设施设备安全或者运营安全的", "轨道交通经营单位应当劝阻和制止", .duty⟩
theorem rule_512384e65fdf_56 (e : Evidence) :
    applyRule check_512384e65fdf_56 e = result check_512384e65fdf_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_512384e65fdf_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_512384e65fdf_56.response = .yes :=
  triggered_iff check_512384e65fdf_56 e
example : tests check_512384e65fdf_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
