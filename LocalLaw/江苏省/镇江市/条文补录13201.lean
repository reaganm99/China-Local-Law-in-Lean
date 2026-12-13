import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第四十一条（节选）　金山焦山北固山南山风景名胜区内的山体保护，《镇江市金山焦山北固山南山风景名胜区保护条例》另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_f497d4000a5c_41 : Rule :=
  ⟨"金山焦山北固山南山风景名胜区内的山体保护，《镇江市金山焦山北固山南山风景名胜区保护条例》另有规定的", "适用其规定", .referral⟩
theorem rule_f497d4000a5c_41 (e : Evidence) :
    applyRule check_f497d4000a5c_41 e = result check_f497d4000a5c_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f497d4000a5c_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f497d4000a5c_41.response = .yes :=
  triggered_iff check_f497d4000a5c_41 e
example : tests check_f497d4000a5c_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二十四条（节选）　房屋装饰装修需要依法办理规划和施工许可等手续的，适用《中华人民共和国建筑法》等有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_c5fafa6f8ab2_24 : Rule :=
  ⟨"房屋装饰装修需要依法办理规划和施工许可等手续的", "适用《中华人民共和国建筑法》等有关法律、法规的规定", .referral⟩
theorem rule_c5fafa6f8ab2_24 (e : Evidence) :
    applyRule check_c5fafa6f8ab2_24 e = result check_c5fafa6f8ab2_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c5fafa6f8ab2_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c5fafa6f8ab2_24.response = .yes :=
  triggered_iff check_c5fafa6f8ab2_24 e
example : tests check_c5fafa6f8ab2_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三十七条（节选）　违反本条例规定，非法采砂的，依照《中华人民共和国河道管理条例》、国务院《长江河道采砂管理条例》等有关法律、法规的规定予以处理。
完整前件与适用依据分支
-/
def check_6e25e1714a0c_37 : Rule :=
  ⟨"违反本条例规定，非法采砂的", "依照《中华人民共和国河道管理条例》、国务院《长江河道采砂管理条例》等有关法律、法规的规定予以处理", .referral⟩
theorem rule_6e25e1714a0c_37 (e : Evidence) :
    applyRule check_6e25e1714a0c_37 e = result check_6e25e1714a0c_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e25e1714a0c_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e25e1714a0c_37.response = .yes :=
  triggered_iff check_6e25e1714a0c_37 e
example : tests check_6e25e1714a0c_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第三十一条（节选）　违反本条例第十五条第二款、第十六条规定的，依据《中华人民共和国商标法》《中华人民共和国产品质量法》等有关法律法规处理。
完整前件与适用依据分支
-/
def check_f257aa95d353_31 : Rule :=
  ⟨"违反本条例第十五条第二款、第十六条规定的", "依据《中华人民共和国商标法》《中华人民共和国产品质量法》等有关法律法规处理", .referral⟩
theorem rule_f257aa95d353_31 (e : Evidence) :
    applyRule check_f257aa95d353_31 e = result check_f257aa95d353_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f257aa95d353_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f257aa95d353_31.response = .yes :=
  triggered_iff check_f257aa95d353_31 e
example : tests check_f257aa95d353_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
