import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第九条（节选）　人大代表联络站工作人员由站长、副站长、联络员等组成，工作人员应当保持稳定。
应为事项正反记录核对
-/
def check_599152f2ac93_9 : Rule :=
  ⟨"人大代表联络站工作人员由站长、副站长、联络员等组成，工作人员", .duty, "保持稳定"⟩
theorem rule_599152f2ac93_9 (e : Evidence) :
    (review check_599152f2ac93_9 e = present check_599152f2ac93_9.mode ↔ eligible check_599152f2ac93_9 e ∧
      e.confirms check_599152f2ac93_9.conduct = .yes ∧ e.refutes check_599152f2ac93_9.conduct = .no) ∧
    (review check_599152f2ac93_9 e = absent check_599152f2ac93_9.mode ↔ eligible check_599152f2ac93_9 e ∧
      e.confirms check_599152f2ac93_9.conduct = .no ∧ e.refutes check_599152f2ac93_9.conduct = .yes) ∧
    (review check_599152f2ac93_9 e = .conflict ↔ eligible check_599152f2ac93_9 e ∧
      e.confirms check_599152f2ac93_9.conduct = .yes ∧ e.refutes check_599152f2ac93_9.conduct = .yes) :=
  outcomes check_599152f2ac93_9 e
example : tests check_599152f2ac93_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第十条（节选）　公共数据主管部门应当依据《浙江省公共数据条例》的规定共享数据。
应为事项正反记录核对
-/
def check_99ca78556179_10 : Rule :=
  ⟨"公共数据主管部门", .duty, "依据《浙江省公共数据条例》的规定共享数据"⟩
theorem rule_99ca78556179_10 (e : Evidence) :
    (review check_99ca78556179_10 e = present check_99ca78556179_10.mode ↔ eligible check_99ca78556179_10 e ∧
      e.confirms check_99ca78556179_10.conduct = .yes ∧ e.refutes check_99ca78556179_10.conduct = .no) ∧
    (review check_99ca78556179_10 e = absent check_99ca78556179_10.mode ↔ eligible check_99ca78556179_10 e ∧
      e.confirms check_99ca78556179_10.conduct = .no ∧ e.refutes check_99ca78556179_10.conduct = .yes) ∧
    (review check_99ca78556179_10 e = .conflict ↔ eligible check_99ca78556179_10 e ∧
      e.confirms check_99ca78556179_10.conduct = .yes ∧ e.refutes check_99ca78556179_10.conduct = .yes) :=
  outcomes check_99ca78556179_10 e
example : tests check_99ca78556179_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十五条（节选）　建房村民依法易地新建住房的，应当在办理宅基地用地审批时与村民委员会或者村集体经济组织签订原宅基地上的建筑物处置协议，明确拆除、收储等处置方式和时限，依法退还原宅基地。
应为事项正反记录核对
-/
def check_b7005fb61a04_35 : Rule :=
  ⟨"建房村民依法易地新建住房的，", .duty, "在办理宅基地用地审批时与村民委员会或者村集体经济组织签订原宅基地上的建筑物处置协议，明确拆除、收储等处置方式和时限，依法退还原宅基地"⟩
theorem rule_b7005fb61a04_35 (e : Evidence) :
    (review check_b7005fb61a04_35 e = present check_b7005fb61a04_35.mode ↔ eligible check_b7005fb61a04_35 e ∧
      e.confirms check_b7005fb61a04_35.conduct = .yes ∧ e.refutes check_b7005fb61a04_35.conduct = .no) ∧
    (review check_b7005fb61a04_35 e = absent check_b7005fb61a04_35.mode ↔ eligible check_b7005fb61a04_35 e ∧
      e.confirms check_b7005fb61a04_35.conduct = .no ∧ e.refutes check_b7005fb61a04_35.conduct = .yes) ∧
    (review check_b7005fb61a04_35 e = .conflict ↔ eligible check_b7005fb61a04_35 e ∧
      e.confirms check_b7005fb61a04_35.conduct = .yes ∧ e.refutes check_b7005fb61a04_35.conduct = .yes) :=
  outcomes check_b7005fb61a04_35 e
example : tests check_b7005fb61a04_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_d830d133f043_47 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_d830d133f043_47 (e : Evidence) :
    (review check_d830d133f043_47 e = present check_d830d133f043_47.mode ↔ eligible check_d830d133f043_47 e ∧
      e.confirms check_d830d133f043_47.conduct = .yes ∧ e.refutes check_d830d133f043_47.conduct = .no) ∧
    (review check_d830d133f043_47 e = absent check_d830d133f043_47.mode ↔ eligible check_d830d133f043_47 e ∧
      e.confirms check_d830d133f043_47.conduct = .no ∧ e.refutes check_d830d133f043_47.conduct = .yes) ∧
    (review check_d830d133f043_47 e = .conflict ↔ eligible check_d830d133f043_47 e ∧
      e.confirms check_d830d133f043_47.conduct = .yes ∧ e.refutes check_d830d133f043_47.conduct = .yes) :=
  outcomes check_d830d133f043_47 e
example : tests check_d830d133f043_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十五条（节选）　国际花园城市促进工作应当主动融入共同富裕先行和省域现代化先行发展战略，充分结合浙闽赣皖四省边际现代产业、人才科创、数字变革、开放开发、交通物流、全域旅游、文化文明、公共服务、社会治理、绿色生态等重点工作，推进改革创新。
应为事项正反记录核对
-/
def check_6479b605db2b_45 : Rule :=
  ⟨"国际花园城市促进工作", .duty, "主动融入共同富裕先行和省域现代化先行发展战略，充分结合浙闽赣皖四省边际现代产业、人才科创、数字变革、开放开发、交通物流、全域旅游、文化文明、公共服务、社会治理、绿色生态等重点工作，推进改革创新"⟩
theorem rule_6479b605db2b_45 (e : Evidence) :
    (review check_6479b605db2b_45 e = present check_6479b605db2b_45.mode ↔ eligible check_6479b605db2b_45 e ∧
      e.confirms check_6479b605db2b_45.conduct = .yes ∧ e.refutes check_6479b605db2b_45.conduct = .no) ∧
    (review check_6479b605db2b_45 e = absent check_6479b605db2b_45.mode ↔ eligible check_6479b605db2b_45 e ∧
      e.confirms check_6479b605db2b_45.conduct = .no ∧ e.refutes check_6479b605db2b_45.conduct = .yes) ∧
    (review check_6479b605db2b_45 e = .conflict ↔ eligible check_6479b605db2b_45 e ∧
      e.confirms check_6479b605db2b_45.conduct = .yes ∧ e.refutes check_6479b605db2b_45.conduct = .yes) :=
  outcomes check_6479b605db2b_45 e
example : tests check_6479b605db2b_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三条（节选）　居家养老服务应当以老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠、就近便利、科技支撑的原则。
应为事项正反记录核对
-/
def check_e7d352b9b692_3 : Rule :=
  ⟨"居家养老服务", .duty, "以老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠、就近便利、科技支撑的原则"⟩
theorem rule_e7d352b9b692_3 (e : Evidence) :
    (review check_e7d352b9b692_3 e = present check_e7d352b9b692_3.mode ↔ eligible check_e7d352b9b692_3 e ∧
      e.confirms check_e7d352b9b692_3.conduct = .yes ∧ e.refutes check_e7d352b9b692_3.conduct = .no) ∧
    (review check_e7d352b9b692_3 e = absent check_e7d352b9b692_3.mode ↔ eligible check_e7d352b9b692_3 e ∧
      e.confirms check_e7d352b9b692_3.conduct = .no ∧ e.refutes check_e7d352b9b692_3.conduct = .yes) ∧
    (review check_e7d352b9b692_3 e = .conflict ↔ eligible check_e7d352b9b692_3 e ∧
      e.confirms check_e7d352b9b692_3.conduct = .yes ∧ e.refutes check_e7d352b9b692_3.conduct = .yes) :=
  outcomes check_e7d352b9b692_3 e
example : tests check_e7d352b9b692_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
