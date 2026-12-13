import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十七条（节选）　国家机关组成人员在市人民代表大会会议期间辞职或者被罢免的，适用本规则的公布程序。
完整前件与适用依据分支
-/
def check_212099df0f53_67 : Rule :=
  ⟨"国家机关组成人员在市人民代表大会会议期间辞职或者被罢免的", "适用本规则的公布程序", .referral⟩
theorem rule_212099df0f53_67 (e : Evidence) :
    applyRule check_212099df0f53_67 e = result check_212099df0f53_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_212099df0f53_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_212099df0f53_67.response = .yes :=
  triggered_iff check_212099df0f53_67 e
example : tests check_212099df0f53_67 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第十九条（节选）　用人单位未按规定参加社会保险和缴纳社会保险费的，依照有关法律、法规处理。
完整前件与适用依据分支
-/
def check_2b221d147d5a_19 : Rule :=
  ⟨"用人单位未按规定参加社会保险和缴纳社会保险费的", "依照有关法律、法规处理", .referral⟩
theorem rule_2b221d147d5a_19 (e : Evidence) :
    applyRule check_2b221d147d5a_19 e = result check_2b221d147d5a_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b221d147d5a_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b221d147d5a_19.response = .yes :=
  triggered_iff check_2b221d147d5a_19 e
example : tests check_2b221d147d5a_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十三条（节选）　违反本条例第十二条第三款、第三十条、第三十三条规定，殡葬服务单位不执行政府定价标准或者未公布收费标准的，由物价主管部门依据《中华人民共和国价格法》查处。
完整前件与指定办理分支
-/
def check_e2dbbb55ca39_43 : Rule :=
  ⟨"违反本条例第十二条第三款、第三十条、第三十三条规定，殡葬服务单位不执行政府定价标准或者未公布收费标准的", "由物价主管部门依据《中华人民共和国价格法》查处", .assignment⟩
theorem rule_e2dbbb55ca39_43 (e : Evidence) :
    applyRule check_e2dbbb55ca39_43 e = result check_e2dbbb55ca39_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2dbbb55ca39_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2dbbb55ca39_43.response = .yes :=
  triggered_iff check_e2dbbb55ca39_43 e
example : tests check_e2dbbb55ca39_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
