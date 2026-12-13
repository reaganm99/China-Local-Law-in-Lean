import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_3fd52927ae36_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_3fd52927ae36_6 (e : Evidence) :
    (review check_3fd52927ae36_6 e = present check_3fd52927ae36_6.mode ↔ eligible check_3fd52927ae36_6 e ∧
      e.confirms check_3fd52927ae36_6.conduct = .yes ∧ e.refutes check_3fd52927ae36_6.conduct = .no) ∧
    (review check_3fd52927ae36_6 e = absent check_3fd52927ae36_6.mode ↔ eligible check_3fd52927ae36_6 e ∧
      e.confirms check_3fd52927ae36_6.conduct = .no ∧ e.refutes check_3fd52927ae36_6.conduct = .yes) ∧
    (review check_3fd52927ae36_6 e = .conflict ↔ eligible check_3fd52927ae36_6 e ∧
      e.confirms check_3fd52927ae36_6.conduct = .yes ∧ e.refutes check_3fd52927ae36_6.conduct = .yes) :=
  outcomes check_3fd52927ae36_6 e
example : tests check_3fd52927ae36_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第三条（节选）　华侨华人文化交流合作促进工作应当坚持团结统一的中华民族是海内外中华儿女共同的根、博大精深的中华文化是海内外中华儿女共同的魂、实现中华民族伟大复兴是海内外中华儿女共同的梦的新时代侨务工作主线，推动华侨华人参与本市社会经济文化建设。
应为事项正反记录核对
-/
def check_145441482432_3 : Rule :=
  ⟨"华侨华人文化交流合作促进工作", .duty, "坚持团结统一的中华民族是海内外中华儿女共同的根、博大精深的中华文化是海内外中华儿女共同的魂、实现中华民族伟大复兴是海内外中华儿女共同的梦的新时代侨务工作主线，推动华侨华人参与本市社会经济文化建设"⟩
theorem rule_145441482432_3 (e : Evidence) :
    (review check_145441482432_3 e = present check_145441482432_3.mode ↔ eligible check_145441482432_3 e ∧
      e.confirms check_145441482432_3.conduct = .yes ∧ e.refutes check_145441482432_3.conduct = .no) ∧
    (review check_145441482432_3 e = absent check_145441482432_3.mode ↔ eligible check_145441482432_3 e ∧
      e.confirms check_145441482432_3.conduct = .no ∧ e.refutes check_145441482432_3.conduct = .yes) ∧
    (review check_145441482432_3 e = .conflict ↔ eligible check_145441482432_3 e ∧
      e.confirms check_145441482432_3.conduct = .yes ∧ e.refutes check_145441482432_3.conduct = .yes) :=
  outcomes check_145441482432_3 e
example : tests check_145441482432_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第二十六条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
应为事项正反记录核对
-/
def check_0e2108622560_26 : Rule :=
  ⟨"因特殊情况不能避开的，", .duty, "尽可能实施原址保护"⟩
theorem rule_0e2108622560_26 (e : Evidence) :
    (review check_0e2108622560_26 e = present check_0e2108622560_26.mode ↔ eligible check_0e2108622560_26 e ∧
      e.confirms check_0e2108622560_26.conduct = .yes ∧ e.refutes check_0e2108622560_26.conduct = .no) ∧
    (review check_0e2108622560_26 e = absent check_0e2108622560_26.mode ↔ eligible check_0e2108622560_26 e ∧
      e.confirms check_0e2108622560_26.conduct = .no ∧ e.refutes check_0e2108622560_26.conduct = .yes) ∧
    (review check_0e2108622560_26 e = .conflict ↔ eligible check_0e2108622560_26 e ∧
      e.confirms check_0e2108622560_26.conduct = .yes ∧ e.refutes check_0e2108622560_26.conduct = .yes) :=
  outcomes check_0e2108622560_26 e
example : tests check_0e2108622560_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十九条（节选）　设置大型户外广告设施应当在规定位置标明规划点位编号、设施设置人及其联系方式等辨别标识。
应为事项正反记录核对
-/
def check_4b2525276af1_19 : Rule :=
  ⟨"设置大型户外广告设施", .duty, "在规定位置标明规划点位编号、设施设置人及其联系方式等辨别标识"⟩
theorem rule_4b2525276af1_19 (e : Evidence) :
    (review check_4b2525276af1_19 e = present check_4b2525276af1_19.mode ↔ eligible check_4b2525276af1_19 e ∧
      e.confirms check_4b2525276af1_19.conduct = .yes ∧ e.refutes check_4b2525276af1_19.conduct = .no) ∧
    (review check_4b2525276af1_19 e = absent check_4b2525276af1_19.mode ↔ eligible check_4b2525276af1_19 e ∧
      e.confirms check_4b2525276af1_19.conduct = .no ∧ e.refutes check_4b2525276af1_19.conduct = .yes) ∧
    (review check_4b2525276af1_19 e = .conflict ↔ eligible check_4b2525276af1_19 e ∧
      e.confirms check_4b2525276af1_19.conduct = .yes ∧ e.refutes check_4b2525276af1_19.conduct = .yes) :=
  outcomes check_4b2525276af1_19 e
example : tests check_4b2525276af1_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十条（节选）　依法设置的户外广告设施，任何单位和个人不得非法占用、拆除、涂改和损坏。
禁止事项正反记录核对
-/
def check_4b2525276af1_20 : Rule :=
  ⟨"依法设置的户外广告设施，任何单位和个人", .ban, "非法占用、拆除、涂改和损坏"⟩
theorem rule_4b2525276af1_20 (e : Evidence) :
    (review check_4b2525276af1_20 e = present check_4b2525276af1_20.mode ↔ eligible check_4b2525276af1_20 e ∧
      e.confirms check_4b2525276af1_20.conduct = .yes ∧ e.refutes check_4b2525276af1_20.conduct = .no) ∧
    (review check_4b2525276af1_20 e = absent check_4b2525276af1_20.mode ↔ eligible check_4b2525276af1_20 e ∧
      e.confirms check_4b2525276af1_20.conduct = .no ∧ e.refutes check_4b2525276af1_20.conduct = .yes) ∧
    (review check_4b2525276af1_20 e = .conflict ↔ eligible check_4b2525276af1_20 e ∧
      e.confirms check_4b2525276af1_20.conduct = .yes ∧ e.refutes check_4b2525276af1_20.conduct = .yes) :=
  outcomes check_4b2525276af1_20 e
example : tests check_4b2525276af1_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四十五条（节选）　市精神文明建设办公室应当结合群众性精神文明创建活动工作周期制定不文明行为重点治理清单和治理方案。
应为事项正反记录核对
-/
def check_a3288ac936e8_45 : Rule :=
  ⟨"市精神文明建设办公室", .duty, "结合群众性精神文明创建活动工作周期制定不文明行为重点治理清单和治理方案"⟩
theorem rule_a3288ac936e8_45 (e : Evidence) :
    (review check_a3288ac936e8_45 e = present check_a3288ac936e8_45.mode ↔ eligible check_a3288ac936e8_45 e ∧
      e.confirms check_a3288ac936e8_45.conduct = .yes ∧ e.refutes check_a3288ac936e8_45.conduct = .no) ∧
    (review check_a3288ac936e8_45 e = absent check_a3288ac936e8_45.mode ↔ eligible check_a3288ac936e8_45 e ∧
      e.confirms check_a3288ac936e8_45.conduct = .no ∧ e.refutes check_a3288ac936e8_45.conduct = .yes) ∧
    (review check_a3288ac936e8_45 e = .conflict ↔ eligible check_a3288ac936e8_45 e ∧
      e.confirms check_a3288ac936e8_45.conduct = .yes ∧ e.refutes check_a3288ac936e8_45.conduct = .yes) :=
  outcomes check_a3288ac936e8_45 e
example : tests check_a3288ac936e8_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
