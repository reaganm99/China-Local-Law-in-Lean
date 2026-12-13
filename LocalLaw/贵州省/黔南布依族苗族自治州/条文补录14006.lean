import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十七条（节选）　依法征收已建成的幼儿园建设用地的，应当先建设后征收或先安置后征收。
完整前件与应办分支
-/
def check_25a9e8f2d5c8_17 : Rule :=
  ⟨"依法征收已建成的幼儿园建设用地的", "应当先建设后征收或先安置后征收", .duty⟩
theorem rule_25a9e8f2d5c8_17 (e : Evidence) :
    applyRule check_25a9e8f2d5c8_17 e = result check_25a9e8f2d5c8_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25a9e8f2d5c8_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25a9e8f2d5c8_17.response = .yes :=
  triggered_iff check_25a9e8f2d5c8_17 e
example : tests check_25a9e8f2d5c8_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十八条（节选）　原有面积低于本条例第七条第三项规定标准的，应当优先补足幼儿园建设用地。
完整前件与应办分支
-/
def check_25a9e8f2d5c8_18 : Rule :=
  ⟨"原有面积低于本条例第七条第三项规定标准的", "应当优先补足幼儿园建设用地", .duty⟩
theorem rule_25a9e8f2d5c8_18 (e : Evidence) :
    applyRule check_25a9e8f2d5c8_18 e = result check_25a9e8f2d5c8_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25a9e8f2d5c8_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25a9e8f2d5c8_18.response = .yes :=
  triggered_iff check_25a9e8f2d5c8_18 e
example : tests check_25a9e8f2d5c8_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二十条（节选）　中小学在职教师、其他工作人员违反本条例第十三条第二款规定的，由教育行政部门依法予以查处。
完整前件与指定办理分支
-/
def check_058ec2872ee9_20 : Rule :=
  ⟨"中小学在职教师、其他工作人员违反本条例第十三条第二款规定的", "由教育行政部门依法予以查处", .assignment⟩
theorem rule_058ec2872ee9_20 (e : Evidence) :
    applyRule check_058ec2872ee9_20 e = result check_058ec2872ee9_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_058ec2872ee9_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_058ec2872ee9_20.response = .yes :=
  triggered_iff check_058ec2872ee9_20 e
example : tests check_058ec2872ee9_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十九条（节选）　水书文化代表性项目的代表性传承人无正当理由不履行义务，或者故意改变、歪曲、贬损水书文化的，由文化主管部门依法取消其资格。
完整前件与指定办理分支
-/
def check_73beec086c2f_19 : Rule :=
  ⟨"水书文化代表性项目的代表性传承人无正当理由不履行义务，或者故意改变、歪曲、贬损水书文化的", "由文化主管部门依法取消其资格", .assignment⟩
theorem rule_73beec086c2f_19 (e : Evidence) :
    applyRule check_73beec086c2f_19 e = result check_73beec086c2f_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73beec086c2f_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73beec086c2f_19.response = .yes :=
  triggered_iff check_73beec086c2f_19 e
example : tests check_73beec086c2f_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
