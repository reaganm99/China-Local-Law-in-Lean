import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十二条（节选）　历史建筑的保护责任人应当承担历史建筑的保护修缮费用。
应为事项正反记录核对
-/
def check_9134ee6f3886_32 : Rule :=
  ⟨"历史建筑的保护责任人", .duty, "承担历史建筑的保护修缮费用"⟩
theorem rule_9134ee6f3886_32 (e : Evidence) :
    (review check_9134ee6f3886_32 e = present check_9134ee6f3886_32.mode ↔ eligible check_9134ee6f3886_32 e ∧
      e.confirms check_9134ee6f3886_32.conduct = .yes ∧ e.refutes check_9134ee6f3886_32.conduct = .no) ∧
    (review check_9134ee6f3886_32 e = absent check_9134ee6f3886_32.mode ↔ eligible check_9134ee6f3886_32 e ∧
      e.confirms check_9134ee6f3886_32.conduct = .no ∧ e.refutes check_9134ee6f3886_32.conduct = .yes) ∧
    (review check_9134ee6f3886_32 e = .conflict ↔ eligible check_9134ee6f3886_32 e ∧
      e.confirms check_9134ee6f3886_32.conduct = .yes ∧ e.refutes check_9134ee6f3886_32.conduct = .yes) :=
  outcomes check_9134ee6f3886_32 e
example : tests check_9134ee6f3886_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十五条（节选）　对取得土地使用权后暂时不能开工的建设用地，建设单位应当依照有关法律、法规对裸露地面进行覆盖或者绿化、铺装、遮盖。
应为事项正反记录核对
-/
def check_ee089d6b8452_15 : Rule :=
  ⟨"对取得土地使用权后暂时不能开工的建设用地，建设单位", .duty, "依照有关法律、法规对裸露地面进行覆盖或者绿化、铺装、遮盖"⟩
theorem rule_ee089d6b8452_15 (e : Evidence) :
    (review check_ee089d6b8452_15 e = present check_ee089d6b8452_15.mode ↔ eligible check_ee089d6b8452_15 e ∧
      e.confirms check_ee089d6b8452_15.conduct = .yes ∧ e.refutes check_ee089d6b8452_15.conduct = .no) ∧
    (review check_ee089d6b8452_15 e = absent check_ee089d6b8452_15.mode ↔ eligible check_ee089d6b8452_15 e ∧
      e.confirms check_ee089d6b8452_15.conduct = .no ∧ e.refutes check_ee089d6b8452_15.conduct = .yes) ∧
    (review check_ee089d6b8452_15 e = .conflict ↔ eligible check_ee089d6b8452_15 e ∧
      e.confirms check_ee089d6b8452_15.conduct = .yes ∧ e.refutes check_ee089d6b8452_15.conduct = .yes) :=
  outcomes check_ee089d6b8452_15 e
example : tests check_ee089d6b8452_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十七条（节选）　职业学校和企业可以通过协议明确职业教育产教融合中产生的科技成果归属。
可选事项正反记录核对
-/
def check_e7f245f3fbe7_27 : Rule :=
  ⟨"职业学校和企业", .choice, "通过协议明确职业教育产教融合中产生的科技成果归属"⟩
theorem rule_e7f245f3fbe7_27 (e : Evidence) :
    (review check_e7f245f3fbe7_27 e = present check_e7f245f3fbe7_27.mode ↔ eligible check_e7f245f3fbe7_27 e ∧
      e.confirms check_e7f245f3fbe7_27.conduct = .yes ∧ e.refutes check_e7f245f3fbe7_27.conduct = .no) ∧
    (review check_e7f245f3fbe7_27 e = absent check_e7f245f3fbe7_27.mode ↔ eligible check_e7f245f3fbe7_27 e ∧
      e.confirms check_e7f245f3fbe7_27.conduct = .no ∧ e.refutes check_e7f245f3fbe7_27.conduct = .yes) ∧
    (review check_e7f245f3fbe7_27 e = .conflict ↔ eligible check_e7f245f3fbe7_27 e ∧
      e.confirms check_e7f245f3fbe7_27.conduct = .yes ∧ e.refutes check_e7f245f3fbe7_27.conduct = .yes) :=
  outcomes check_e7f245f3fbe7_27 e
example : tests check_e7f245f3fbe7_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
