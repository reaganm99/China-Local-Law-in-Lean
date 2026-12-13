import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十五条（节选）　法规草案应当结构严谨，条理清楚，文字规范、准确、简明。
应为事项正反记录核对
-/
def check_b974e8d83f89_15 : Rule :=
  ⟨"法规草案", .duty, "结构严谨，条理清楚，文字规范、准确、简明"⟩
theorem rule_b974e8d83f89_15 (e : Evidence) :
    (review check_b974e8d83f89_15 e = present check_b974e8d83f89_15.mode ↔ eligible check_b974e8d83f89_15 e ∧
      e.confirms check_b974e8d83f89_15.conduct = .yes ∧ e.refutes check_b974e8d83f89_15.conduct = .no) ∧
    (review check_b974e8d83f89_15 e = absent check_b974e8d83f89_15.mode ↔ eligible check_b974e8d83f89_15 e ∧
      e.confirms check_b974e8d83f89_15.conduct = .no ∧ e.refutes check_b974e8d83f89_15.conduct = .yes) ∧
    (review check_b974e8d83f89_15 e = .conflict ↔ eligible check_b974e8d83f89_15 e ∧
      e.confirms check_b974e8d83f89_15.conduct = .yes ∧ e.refutes check_b974e8d83f89_15.conduct = .yes) :=
  outcomes check_b974e8d83f89_15 e
example : tests check_b974e8d83f89_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十二条（节选）　自然资源主管部门在编制详细规划时，应当会同城市绿化、住房和城乡建设等主管部门，根据城市绿地系统规划确定绿地范围控制线，报同级人民政府批准后向社会公布，接受公众监督。
应为事项正反记录核对
-/
def check_27b322dc3cb1_12 : Rule :=
  ⟨"自然资源主管部门在编制详细规划时，", .duty, "会同城市绿化、住房和城乡建设等主管部门，根据城市绿地系统规划确定绿地范围控制线，报同级人民政府批准后向社会公布，接受公众监督"⟩
theorem rule_27b322dc3cb1_12 (e : Evidence) :
    (review check_27b322dc3cb1_12 e = present check_27b322dc3cb1_12.mode ↔ eligible check_27b322dc3cb1_12 e ∧
      e.confirms check_27b322dc3cb1_12.conduct = .yes ∧ e.refutes check_27b322dc3cb1_12.conduct = .no) ∧
    (review check_27b322dc3cb1_12 e = absent check_27b322dc3cb1_12.mode ↔ eligible check_27b322dc3cb1_12 e ∧
      e.confirms check_27b322dc3cb1_12.conduct = .no ∧ e.refutes check_27b322dc3cb1_12.conduct = .yes) ∧
    (review check_27b322dc3cb1_12 e = .conflict ↔ eligible check_27b322dc3cb1_12 e ∧
      e.confirms check_27b322dc3cb1_12.conduct = .yes ∧ e.refutes check_27b322dc3cb1_12.conduct = .yes) :=
  outcomes check_27b322dc3cb1_12 e
example : tests check_27b322dc3cb1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十四条（节选）　城市绿化主管部门应当会同自然资源、住房和城乡建设等主管部门确定永久保护绿地，报同级人民政府批准后向社会公布，并在永久保护绿地的显著位置设立告示牌。
应为事项正反记录核对
-/
def check_27b322dc3cb1_14 : Rule :=
  ⟨"城市绿化主管部门", .duty, "会同自然资源、住房和城乡建设等主管部门确定永久保护绿地，报同级人民政府批准后向社会公布，并在永久保护绿地的显著位置设立告示牌"⟩
theorem rule_27b322dc3cb1_14 (e : Evidence) :
    (review check_27b322dc3cb1_14 e = present check_27b322dc3cb1_14.mode ↔ eligible check_27b322dc3cb1_14 e ∧
      e.confirms check_27b322dc3cb1_14.conduct = .yes ∧ e.refutes check_27b322dc3cb1_14.conduct = .no) ∧
    (review check_27b322dc3cb1_14 e = absent check_27b322dc3cb1_14.mode ↔ eligible check_27b322dc3cb1_14 e ∧
      e.confirms check_27b322dc3cb1_14.conduct = .no ∧ e.refutes check_27b322dc3cb1_14.conduct = .yes) ∧
    (review check_27b322dc3cb1_14 e = .conflict ↔ eligible check_27b322dc3cb1_14 e ∧
      e.confirms check_27b322dc3cb1_14.conduct = .yes ∧ e.refutes check_27b322dc3cb1_14.conduct = .yes) :=
  outcomes check_27b322dc3cb1_14 e
example : tests check_27b322dc3cb1_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第十九条（节选）　对水质不达标、问题较多的水域应当加密巡查频次。
应为事项正反记录核对
-/
def check_7a4ff55686e5_19 : Rule :=
  ⟨"对水质不达标、问题较多的水域", .duty, "加密巡查频次"⟩
theorem rule_7a4ff55686e5_19 (e : Evidence) :
    (review check_7a4ff55686e5_19 e = present check_7a4ff55686e5_19.mode ↔ eligible check_7a4ff55686e5_19 e ∧
      e.confirms check_7a4ff55686e5_19.conduct = .yes ∧ e.refutes check_7a4ff55686e5_19.conduct = .no) ∧
    (review check_7a4ff55686e5_19 e = absent check_7a4ff55686e5_19.mode ↔ eligible check_7a4ff55686e5_19 e ∧
      e.confirms check_7a4ff55686e5_19.conduct = .no ∧ e.refutes check_7a4ff55686e5_19.conduct = .yes) ∧
    (review check_7a4ff55686e5_19 e = .conflict ↔ eligible check_7a4ff55686e5_19 e ∧
      e.confirms check_7a4ff55686e5_19.conduct = .yes ∧ e.refutes check_7a4ff55686e5_19.conduct = .yes) :=
  outcomes check_7a4ff55686e5_19 e
example : tests check_7a4ff55686e5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十四条（节选）　在二十五度以上陡坡地种植经济林的，应当科学选择树种，合理确定规模，采取水土保持措施，防止造成水土流失。
应为事项正反记录核对
-/
def check_02ca895d971c_14 : Rule :=
  ⟨"在二十五度以上陡坡地种植经济林的，", .duty, "科学选择树种，合理确定规模，采取水土保持措施，防止造成水土流失"⟩
theorem rule_02ca895d971c_14 (e : Evidence) :
    (review check_02ca895d971c_14 e = present check_02ca895d971c_14.mode ↔ eligible check_02ca895d971c_14 e ∧
      e.confirms check_02ca895d971c_14.conduct = .yes ∧ e.refutes check_02ca895d971c_14.conduct = .no) ∧
    (review check_02ca895d971c_14 e = absent check_02ca895d971c_14.mode ↔ eligible check_02ca895d971c_14 e ∧
      e.confirms check_02ca895d971c_14.conduct = .no ∧ e.refutes check_02ca895d971c_14.conduct = .yes) ∧
    (review check_02ca895d971c_14 e = .conflict ↔ eligible check_02ca895d971c_14 e ∧
      e.confirms check_02ca895d971c_14.conduct = .yes ∧ e.refutes check_02ca895d971c_14.conduct = .yes) :=
  outcomes check_02ca895d971c_14 e
example : tests check_02ca895d971c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
