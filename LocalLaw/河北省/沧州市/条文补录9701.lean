import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第二十二条（节选）　本市城市化管理区域以外的乡村区域可以参照本条例对建筑垃圾进行处置管理。
可选事项正反记录核对
-/
def check_449bf207f876_22 : Rule :=
  ⟨"本市城市化管理区域以外的乡村区域", .choice, "参照本条例对建筑垃圾进行处置管理"⟩
theorem rule_449bf207f876_22 (e : Evidence) :
    (review check_449bf207f876_22 e = present check_449bf207f876_22.mode ↔ eligible check_449bf207f876_22 e ∧
      e.confirms check_449bf207f876_22.conduct = .yes ∧ e.refutes check_449bf207f876_22.conduct = .no) ∧
    (review check_449bf207f876_22 e = absent check_449bf207f876_22.mode ↔ eligible check_449bf207f876_22 e ∧
      e.confirms check_449bf207f876_22.conduct = .no ∧ e.refutes check_449bf207f876_22.conduct = .yes) ∧
    (review check_449bf207f876_22 e = .conflict ↔ eligible check_449bf207f876_22 e ∧
      e.confirms check_449bf207f876_22.conduct = .yes ∧ e.refutes check_449bf207f876_22.conduct = .yes) :=
  outcomes check_449bf207f876_22 e
example : tests check_449bf207f876_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第八条（节选）　机关、学校和企事业单位的办公场所，以及商业楼宇、住宅区、工业区等封闭管理场所的物业服务单位，应当为快递从业人员提供临时停车、派送等便利。
应为事项正反记录核对
-/
def check_0f20c2466ad0_8 : Rule :=
  ⟨"机关、学校和企事业单位的办公场所，以及商业楼宇、住宅区、工业区等封闭管理场所的物业服务单位，", .duty, "为快递从业人员提供临时停车、派送等便利"⟩
theorem rule_0f20c2466ad0_8 (e : Evidence) :
    (review check_0f20c2466ad0_8 e = present check_0f20c2466ad0_8.mode ↔ eligible check_0f20c2466ad0_8 e ∧
      e.confirms check_0f20c2466ad0_8.conduct = .yes ∧ e.refutes check_0f20c2466ad0_8.conduct = .no) ∧
    (review check_0f20c2466ad0_8 e = absent check_0f20c2466ad0_8.mode ↔ eligible check_0f20c2466ad0_8 e ∧
      e.confirms check_0f20c2466ad0_8.conduct = .no ∧ e.refutes check_0f20c2466ad0_8.conduct = .yes) ∧
    (review check_0f20c2466ad0_8 e = .conflict ↔ eligible check_0f20c2466ad0_8 e ∧
      e.confirms check_0f20c2466ad0_8.conduct = .yes ∧ e.refutes check_0f20c2466ad0_8.conduct = .yes) :=
  outcomes check_0f20c2466ad0_8 e
example : tests check_0f20c2466ad0_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持政府主导、部门协作、全民参与、预防为主、群防群控、科学治理、社会监督的原则，实现共建共治共享。
应为事项正反记录核对
-/
def check_bb1eab8ac1fa_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，坚持政府主导、部门协作、全民参与、预防为主、群防群控、科学治理、社会监督的原则，实现共建共治共享"⟩
theorem rule_bb1eab8ac1fa_3 (e : Evidence) :
    (review check_bb1eab8ac1fa_3 e = present check_bb1eab8ac1fa_3.mode ↔ eligible check_bb1eab8ac1fa_3 e ∧
      e.confirms check_bb1eab8ac1fa_3.conduct = .yes ∧ e.refutes check_bb1eab8ac1fa_3.conduct = .no) ∧
    (review check_bb1eab8ac1fa_3 e = absent check_bb1eab8ac1fa_3.mode ↔ eligible check_bb1eab8ac1fa_3 e ∧
      e.confirms check_bb1eab8ac1fa_3.conduct = .no ∧ e.refutes check_bb1eab8ac1fa_3.conduct = .yes) ∧
    (review check_bb1eab8ac1fa_3 e = .conflict ↔ eligible check_bb1eab8ac1fa_3 e ∧
      e.confirms check_bb1eab8ac1fa_3.conduct = .yes ∧ e.refutes check_bb1eab8ac1fa_3.conduct = .yes) :=
  outcomes check_bb1eab8ac1fa_3 e
example : tests check_bb1eab8ac1fa_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
