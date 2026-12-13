import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十四条（节选）　全民健身场地设施应当符合国家体育设施建设标准、质量标准、安全标准等，符合无障碍环境建设要求，并充分考虑未成年人、老年人和残疾人的特殊需求。
应为事项正反记录核对
-/
def check_3d0e9796345c_14 : Rule :=
  ⟨"全民健身场地设施", .duty, "符合国家体育设施建设标准、质量标准、安全标准等，符合无障碍环境建设要求，并充分考虑未成年人、老年人和残疾人的特殊需求"⟩
theorem rule_3d0e9796345c_14 (e : Evidence) :
    (review check_3d0e9796345c_14 e = present check_3d0e9796345c_14.mode ↔ eligible check_3d0e9796345c_14 e ∧
      e.confirms check_3d0e9796345c_14.conduct = .yes ∧ e.refutes check_3d0e9796345c_14.conduct = .no) ∧
    (review check_3d0e9796345c_14 e = absent check_3d0e9796345c_14.mode ↔ eligible check_3d0e9796345c_14 e ∧
      e.confirms check_3d0e9796345c_14.conduct = .no ∧ e.refutes check_3d0e9796345c_14.conduct = .yes) ∧
    (review check_3d0e9796345c_14 e = .conflict ↔ eligible check_3d0e9796345c_14 e ∧
      e.confirms check_3d0e9796345c_14.conduct = .yes ∧ e.refutes check_3d0e9796345c_14.conduct = .yes) :=
  outcomes check_3d0e9796345c_14 e
example : tests check_3d0e9796345c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十八条（节选）　农村自建房建设应当先设计后建造，符合国家及本省农村自建住房设计施工规范和标准的有关要求，满足村民居住需求。
应为事项正反记录核对
-/
def check_f22978287496_18 : Rule :=
  ⟨"农村自建房建设", .duty, "先设计后建造，符合国家及本省农村自建住房设计施工规范和标准的有关要求，满足村民居住需求"⟩
theorem rule_f22978287496_18 (e : Evidence) :
    (review check_f22978287496_18 e = present check_f22978287496_18.mode ↔ eligible check_f22978287496_18 e ∧
      e.confirms check_f22978287496_18.conduct = .yes ∧ e.refutes check_f22978287496_18.conduct = .no) ∧
    (review check_f22978287496_18 e = absent check_f22978287496_18.mode ↔ eligible check_f22978287496_18 e ∧
      e.confirms check_f22978287496_18.conduct = .no ∧ e.refutes check_f22978287496_18.conduct = .yes) ∧
    (review check_f22978287496_18 e = .conflict ↔ eligible check_f22978287496_18 e ∧
      e.confirms check_f22978287496_18.conduct = .yes ∧ e.refutes check_f22978287496_18.conduct = .yes) :=
  outcomes check_f22978287496_18 e
example : tests check_f22978287496_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第二十六条（节选）　价格行政主管部门应当根据经济社会发展状况，依照法定程序制定或者调整城市供水价格，报同级人民政府批准后向社会公布。
应为事项正反记录核对
-/
def check_5800c291cb21_26 : Rule :=
  ⟨"价格行政主管部门", .duty, "根据经济社会发展状况，依照法定程序制定或者调整城市供水价格，报同级人民政府批准后向社会公布"⟩
theorem rule_5800c291cb21_26 (e : Evidence) :
    (review check_5800c291cb21_26 e = present check_5800c291cb21_26.mode ↔ eligible check_5800c291cb21_26 e ∧
      e.confirms check_5800c291cb21_26.conduct = .yes ∧ e.refutes check_5800c291cb21_26.conduct = .no) ∧
    (review check_5800c291cb21_26 e = absent check_5800c291cb21_26.mode ↔ eligible check_5800c291cb21_26 e ∧
      e.confirms check_5800c291cb21_26.conduct = .no ∧ e.refutes check_5800c291cb21_26.conduct = .yes) ∧
    (review check_5800c291cb21_26 e = .conflict ↔ eligible check_5800c291cb21_26 e ∧
      e.confirms check_5800c291cb21_26.conduct = .yes ∧ e.refutes check_5800c291cb21_26.conduct = .yes) :=
  outcomes check_5800c291cb21_26 e
example : tests check_5800c291cb21_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十五条（节选）　受委托的单位不得转委托或者变相转委托电梯安装、改造、修理业务。
禁止事项正反记录核对
-/
def check_902c95b2f951_15 : Rule :=
  ⟨"受委托的单位", .ban, "转委托或者变相转委托电梯安装、改造、修理业务"⟩
theorem rule_902c95b2f951_15 (e : Evidence) :
    (review check_902c95b2f951_15 e = present check_902c95b2f951_15.mode ↔ eligible check_902c95b2f951_15 e ∧
      e.confirms check_902c95b2f951_15.conduct = .yes ∧ e.refutes check_902c95b2f951_15.conduct = .no) ∧
    (review check_902c95b2f951_15 e = absent check_902c95b2f951_15.mode ↔ eligible check_902c95b2f951_15 e ∧
      e.confirms check_902c95b2f951_15.conduct = .no ∧ e.refutes check_902c95b2f951_15.conduct = .yes) ∧
    (review check_902c95b2f951_15 e = .conflict ↔ eligible check_902c95b2f951_15 e ∧
      e.confirms check_902c95b2f951_15.conduct = .yes ∧ e.refutes check_902c95b2f951_15.conduct = .yes) :=
  outcomes check_902c95b2f951_15 e
example : tests check_902c95b2f951_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
