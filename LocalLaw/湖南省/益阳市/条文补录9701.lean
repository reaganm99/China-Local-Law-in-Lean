import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文节选
第十三条（节选）　在政府投资建设的城乡社区综合服务设施、场地设置服务网点，符合条件的，可以减免租赁费用。
可选事项正反记录核对
-/
def check_4e949b3e656c_13 : Rule :=
  ⟨"在政府投资建设的城乡社区综合服务设施、场地设置服务网点，符合条件的，", .choice, "减免租赁费用"⟩
theorem rule_4e949b3e656c_13 (e : Evidence) :
    (review check_4e949b3e656c_13 e = present check_4e949b3e656c_13.mode ↔ eligible check_4e949b3e656c_13 e ∧
      e.confirms check_4e949b3e656c_13.conduct = .yes ∧ e.refutes check_4e949b3e656c_13.conduct = .no) ∧
    (review check_4e949b3e656c_13 e = absent check_4e949b3e656c_13.mode ↔ eligible check_4e949b3e656c_13 e ∧
      e.confirms check_4e949b3e656c_13.conduct = .no ∧ e.refutes check_4e949b3e656c_13.conduct = .yes) ∧
    (review check_4e949b3e656c_13 e = .conflict ↔ eligible check_4e949b3e656c_13 e ∧
      e.confirms check_4e949b3e656c_13.conduct = .yes ∧ e.refutes check_4e949b3e656c_13.conduct = .yes) :=
  outcomes check_4e949b3e656c_13 e
example : tests check_4e949b3e656c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十一条（节选）　国家机关、企业事业单位、社会团体及其他组织应当将文明行为规范纳入本单位职业规范要求，将文明行为培训纳入本单位岗位培训内容，对本单位在文明行为方面表现特别突出的工作人员进行表彰奖励。
应为事项正反记录核对
-/
def check_9c19719dea49_21 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体及其他组织", .duty, "将文明行为规范纳入本单位职业规范要求，将文明行为培训纳入本单位岗位培训内容，对本单位在文明行为方面表现特别突出的工作人员进行表彰奖励"⟩
theorem rule_9c19719dea49_21 (e : Evidence) :
    (review check_9c19719dea49_21 e = present check_9c19719dea49_21.mode ↔ eligible check_9c19719dea49_21 e ∧
      e.confirms check_9c19719dea49_21.conduct = .yes ∧ e.refutes check_9c19719dea49_21.conduct = .no) ∧
    (review check_9c19719dea49_21 e = absent check_9c19719dea49_21.mode ↔ eligible check_9c19719dea49_21 e ∧
      e.confirms check_9c19719dea49_21.conduct = .no ∧ e.refutes check_9c19719dea49_21.conduct = .yes) ∧
    (review check_9c19719dea49_21 e = .conflict ↔ eligible check_9c19719dea49_21 e ∧
      e.confirms check_9c19719dea49_21.conduct = .yes ∧ e.refutes check_9c19719dea49_21.conduct = .yes) :=
  outcomes check_9c19719dea49_21 e
example : tests check_9c19719dea49_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十一条（节选）　向资江流域工业集聚区污水集中处理设施管网排放工业废水的单位，应当按照国家有关规定进行预处理，保证其进入集中处理设施管网的水质达到国家和本省规定的纳管标准。
应为事项正反记录核对
-/
def check_3903067399c5_11 : Rule :=
  ⟨"向资江流域工业集聚区污水集中处理设施管网排放工业废水的单位，", .duty, "按照国家有关规定进行预处理，保证其进入集中处理设施管网的水质达到国家和本省规定的纳管标准"⟩
theorem rule_3903067399c5_11 (e : Evidence) :
    (review check_3903067399c5_11 e = present check_3903067399c5_11.mode ↔ eligible check_3903067399c5_11 e ∧
      e.confirms check_3903067399c5_11.conduct = .yes ∧ e.refutes check_3903067399c5_11.conduct = .no) ∧
    (review check_3903067399c5_11 e = absent check_3903067399c5_11.mode ↔ eligible check_3903067399c5_11 e ∧
      e.confirms check_3903067399c5_11.conduct = .no ∧ e.refutes check_3903067399c5_11.conduct = .yes) ∧
    (review check_3903067399c5_11 e = .conflict ↔ eligible check_3903067399c5_11 e ∧
      e.confirms check_3903067399c5_11.conduct = .yes ∧ e.refutes check_3903067399c5_11.conduct = .yes) :=
  outcomes check_3903067399c5_11 e
example : tests check_3903067399c5_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
