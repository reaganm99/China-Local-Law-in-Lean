import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十六条（节选）　城市绿化行政主管部门应当结合本区域地理气候特征，制定立体绿化和开放式绿化的技术规范，对立体绿化和开放式绿化进行指导和服务。
应为事项正反记录核对
-/
def check_4ab6886f219c_16 : Rule :=
  ⟨"城市绿化行政主管部门", .duty, "结合本区域地理气候特征，制定立体绿化和开放式绿化的技术规范，对立体绿化和开放式绿化进行指导和服务"⟩
theorem rule_4ab6886f219c_16 (e : Evidence) :
    (review check_4ab6886f219c_16 e = present check_4ab6886f219c_16.mode ↔ eligible check_4ab6886f219c_16 e ∧
      e.confirms check_4ab6886f219c_16.conduct = .yes ∧ e.refutes check_4ab6886f219c_16.conduct = .no) ∧
    (review check_4ab6886f219c_16 e = absent check_4ab6886f219c_16.mode ↔ eligible check_4ab6886f219c_16 e ∧
      e.confirms check_4ab6886f219c_16.conduct = .no ∧ e.refutes check_4ab6886f219c_16.conduct = .yes) ∧
    (review check_4ab6886f219c_16 e = .conflict ↔ eligible check_4ab6886f219c_16 e ∧
      e.confirms check_4ab6886f219c_16.conduct = .yes ∧ e.refutes check_4ab6886f219c_16.conduct = .yes) :=
  outcomes check_4ab6886f219c_16 e
example : tests check_4ab6886f219c_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十九条（节选）　确需旧井更新的，应当报主管部门批准，取得水权和机井指标，回填原井。
应为事项正反记录核对
-/
def check_4e54edfe860c_19 : Rule :=
  ⟨"确需旧井更新的，", .duty, "报主管部门批准，取得水权和机井指标，回填原井"⟩
theorem rule_4e54edfe860c_19 (e : Evidence) :
    (review check_4e54edfe860c_19 e = present check_4e54edfe860c_19.mode ↔ eligible check_4e54edfe860c_19 e ∧
      e.confirms check_4e54edfe860c_19.conduct = .yes ∧ e.refutes check_4e54edfe860c_19.conduct = .no) ∧
    (review check_4e54edfe860c_19 e = absent check_4e54edfe860c_19.mode ↔ eligible check_4e54edfe860c_19 e ∧
      e.confirms check_4e54edfe860c_19.conduct = .no ∧ e.refutes check_4e54edfe860c_19.conduct = .yes) ∧
    (review check_4e54edfe860c_19 e = .conflict ↔ eligible check_4e54edfe860c_19 e ∧
      e.confirms check_4e54edfe860c_19.conduct = .yes ∧ e.refutes check_4e54edfe860c_19.conduct = .yes) :=
  outcomes check_4e54edfe860c_19 e
example : tests check_4e54edfe860c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十七条（节选）　在对防风固沙林网、林带进行抚育更新性质的采伐之前，必须在其附近预先形成接替林网和林带。
应为事项正反记录核对
-/
def check_39c0eee88c4c_17 : Rule :=
  ⟨"在对防风固沙林网、林带进行抚育更新性质的采伐之前，", .duty, "在其附近预先形成接替林网和林带"⟩
theorem rule_39c0eee88c4c_17 (e : Evidence) :
    (review check_39c0eee88c4c_17 e = present check_39c0eee88c4c_17.mode ↔ eligible check_39c0eee88c4c_17 e ∧
      e.confirms check_39c0eee88c4c_17.conduct = .yes ∧ e.refutes check_39c0eee88c4c_17.conduct = .no) ∧
    (review check_39c0eee88c4c_17 e = absent check_39c0eee88c4c_17.mode ↔ eligible check_39c0eee88c4c_17 e ∧
      e.confirms check_39c0eee88c4c_17.conduct = .no ∧ e.refutes check_39c0eee88c4c_17.conduct = .yes) ∧
    (review check_39c0eee88c4c_17 e = .conflict ↔ eligible check_39c0eee88c4c_17 e ∧
      e.confirms check_39c0eee88c4c_17.conduct = .yes ∧ e.refutes check_39c0eee88c4c_17.conduct = .yes) :=
  outcomes check_39c0eee88c4c_17 e
example : tests check_39c0eee88c4c_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
