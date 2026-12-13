import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第十条（节选）　城市新建区域应当综合采用生态措施与工程措施，加强水系保护与修复，依托建筑物、道路、广场和非人防工程的停车场等，建造雨水花园、下沉式绿地、人工湿地、生态驳岸等海绵城市设施，保持雨水径流特征与开发建设前基本一致。
应为事项正反记录核对
-/
def check_71817b51683f_10 : Rule :=
  ⟨"城市新建区域", .duty, "综合采用生态措施与工程措施，加强水系保护与修复，依托建筑物、道路、广场和非人防工程的停车场等，建造雨水花园、下沉式绿地、人工湿地、生态驳岸等海绵城市设施，保持雨水径流特征与开发建设前基本一致"⟩
theorem rule_71817b51683f_10 (e : Evidence) :
    (review check_71817b51683f_10 e = present check_71817b51683f_10.mode ↔ eligible check_71817b51683f_10 e ∧
      e.confirms check_71817b51683f_10.conduct = .yes ∧ e.refutes check_71817b51683f_10.conduct = .no) ∧
    (review check_71817b51683f_10 e = absent check_71817b51683f_10.mode ↔ eligible check_71817b51683f_10 e ∧
      e.confirms check_71817b51683f_10.conduct = .no ∧ e.refutes check_71817b51683f_10.conduct = .yes) ∧
    (review check_71817b51683f_10 e = .conflict ↔ eligible check_71817b51683f_10 e ∧
      e.confirms check_71817b51683f_10.conduct = .yes ∧ e.refutes check_71817b51683f_10.conduct = .yes) :=
  outcomes check_71817b51683f_10 e
example : tests check_71817b51683f_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
