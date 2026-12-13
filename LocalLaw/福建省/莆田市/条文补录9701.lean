import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三条（节选）　因公共利益、自然环境变化等情况，需要调整东圳库区范围的，市人民政府应当充分论证，按照程序报省人民政府批准，并向社会公布。
应为事项正反记录核对
-/
def check_e06f906e2bcf_3 : Rule :=
  ⟨"因公共利益、自然环境变化等情况，需要调整东圳库区范围的，市人民政府", .duty, "充分论证，按照程序报省人民政府批准，并向社会公布"⟩
theorem rule_e06f906e2bcf_3 (e : Evidence) :
    (review check_e06f906e2bcf_3 e = present check_e06f906e2bcf_3.mode ↔ eligible check_e06f906e2bcf_3 e ∧
      e.confirms check_e06f906e2bcf_3.conduct = .yes ∧ e.refutes check_e06f906e2bcf_3.conduct = .no) ∧
    (review check_e06f906e2bcf_3 e = absent check_e06f906e2bcf_3.mode ↔ eligible check_e06f906e2bcf_3 e ∧
      e.confirms check_e06f906e2bcf_3.conduct = .no ∧ e.refutes check_e06f906e2bcf_3.conduct = .yes) ∧
    (review check_e06f906e2bcf_3 e = .conflict ↔ eligible check_e06f906e2bcf_3 e ∧
      e.confirms check_e06f906e2bcf_3.conduct = .yes ∧ e.refutes check_e06f906e2bcf_3.conduct = .yes) :=
  outcomes check_e06f906e2bcf_3 e
example : tests check_e06f906e2bcf_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十七条（节选）　闲置土地和超过三个月未开工的建设用地，土地使用权人和建设单位应当对未进行铺装或者遮盖的裸露地面进行绿化。
应为事项正反记录核对
-/
def check_11ff289ebeb2_17 : Rule :=
  ⟨"闲置土地和超过三个月未开工的建设用地，土地使用权人和建设单位", .duty, "对未进行铺装或者遮盖的裸露地面进行绿化"⟩
theorem rule_11ff289ebeb2_17 (e : Evidence) :
    (review check_11ff289ebeb2_17 e = present check_11ff289ebeb2_17.mode ↔ eligible check_11ff289ebeb2_17 e ∧
      e.confirms check_11ff289ebeb2_17.conduct = .yes ∧ e.refutes check_11ff289ebeb2_17.conduct = .no) ∧
    (review check_11ff289ebeb2_17 e = absent check_11ff289ebeb2_17.mode ↔ eligible check_11ff289ebeb2_17 e ∧
      e.confirms check_11ff289ebeb2_17.conduct = .no ∧ e.refutes check_11ff289ebeb2_17.conduct = .yes) ∧
    (review check_11ff289ebeb2_17 e = .conflict ↔ eligible check_11ff289ebeb2_17 e ∧
      e.confirms check_11ff289ebeb2_17.conduct = .yes ∧ e.refutes check_11ff289ebeb2_17.conduct = .yes) :=
  outcomes check_11ff289ebeb2_17 e
example : tests check_11ff289ebeb2_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十六条（节选）　市人民政府应当根据本市文明行为促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域，制定工作方案，并向社会公布。
应为事项正反记录核对
-/
def check_cbbd90c03a4a_26 : Rule :=
  ⟨"市人民政府", .duty, "根据本市文明行为促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域，制定工作方案，并向社会公布"⟩
theorem rule_cbbd90c03a4a_26 (e : Evidence) :
    (review check_cbbd90c03a4a_26 e = present check_cbbd90c03a4a_26.mode ↔ eligible check_cbbd90c03a4a_26 e ∧
      e.confirms check_cbbd90c03a4a_26.conduct = .yes ∧ e.refutes check_cbbd90c03a4a_26.conduct = .no) ∧
    (review check_cbbd90c03a4a_26 e = absent check_cbbd90c03a4a_26.mode ↔ eligible check_cbbd90c03a4a_26 e ∧
      e.confirms check_cbbd90c03a4a_26.conduct = .no ∧ e.refutes check_cbbd90c03a4a_26.conduct = .yes) ∧
    (review check_cbbd90c03a4a_26 e = .conflict ↔ eligible check_cbbd90c03a4a_26 e ∧
      e.confirms check_cbbd90c03a4a_26.conduct = .yes ∧ e.refutes check_cbbd90c03a4a_26.conduct = .yes) :=
  outcomes check_cbbd90c03a4a_26 e
example : tests check_cbbd90c03a4a_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十条（节选）　生态环境主管部门应当负责本行政区域内流域排污口的设置管理，建立档案资料，明确排污口责任主体，依法拆除或者关闭违法排污口。
应为事项正反记录核对
-/
def check_e0ba4add2a02_20 : Rule :=
  ⟨"生态环境主管部门", .duty, "负责本行政区域内流域排污口的设置管理，建立档案资料，明确排污口责任主体，依法拆除或者关闭违法排污口"⟩
theorem rule_e0ba4add2a02_20 (e : Evidence) :
    (review check_e0ba4add2a02_20 e = present check_e0ba4add2a02_20.mode ↔ eligible check_e0ba4add2a02_20 e ∧
      e.confirms check_e0ba4add2a02_20.conduct = .yes ∧ e.refutes check_e0ba4add2a02_20.conduct = .no) ∧
    (review check_e0ba4add2a02_20 e = absent check_e0ba4add2a02_20.mode ↔ eligible check_e0ba4add2a02_20 e ∧
      e.confirms check_e0ba4add2a02_20.conduct = .no ∧ e.refutes check_e0ba4add2a02_20.conduct = .yes) ∧
    (review check_e0ba4add2a02_20 e = .conflict ↔ eligible check_e0ba4add2a02_20 e ∧
      e.confirms check_e0ba4add2a02_20.conduct = .yes ∧ e.refutes check_e0ba4add2a02_20.conduct = .yes) :=
  outcomes check_e0ba4add2a02_20 e
example : tests check_e0ba4add2a02_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十条（节选）　单位和个人应当将生产、生活的污水排入污水管网。
应为事项正反记录核对
-/
def check_684a47b083b5_20 : Rule :=
  ⟨"单位和个人", .duty, "将生产、生活的污水排入污水管网"⟩
theorem rule_684a47b083b5_20 (e : Evidence) :
    (review check_684a47b083b5_20 e = present check_684a47b083b5_20.mode ↔ eligible check_684a47b083b5_20 e ∧
      e.confirms check_684a47b083b5_20.conduct = .yes ∧ e.refutes check_684a47b083b5_20.conduct = .no) ∧
    (review check_684a47b083b5_20 e = absent check_684a47b083b5_20.mode ↔ eligible check_684a47b083b5_20 e ∧
      e.confirms check_684a47b083b5_20.conduct = .no ∧ e.refutes check_684a47b083b5_20.conduct = .yes) ∧
    (review check_684a47b083b5_20 e = .conflict ↔ eligible check_684a47b083b5_20 e ∧
      e.confirms check_684a47b083b5_20.conduct = .yes ∧ e.refutes check_684a47b083b5_20.conduct = .yes) :=
  outcomes check_684a47b083b5_20 e
example : tests check_684a47b083b5_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
