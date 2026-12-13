import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十七条（节选）　申请人以欺骗、贿赂等不正当手段取得许可的，应当予以撤销。
应为事项正反记录核对
-/
def check_abb49b143a3f_17 : Rule :=
  ⟨"申请人以欺骗、贿赂等不正当手段取得许可的，", .duty, "予以撤销"⟩
theorem rule_abb49b143a3f_17 (e : Evidence) :
    (review check_abb49b143a3f_17 e = present check_abb49b143a3f_17.mode ↔ eligible check_abb49b143a3f_17 e ∧
      e.confirms check_abb49b143a3f_17.conduct = .yes ∧ e.refutes check_abb49b143a3f_17.conduct = .no) ∧
    (review check_abb49b143a3f_17 e = absent check_abb49b143a3f_17.mode ↔ eligible check_abb49b143a3f_17 e ∧
      e.confirms check_abb49b143a3f_17.conduct = .no ∧ e.refutes check_abb49b143a3f_17.conduct = .yes) ∧
    (review check_abb49b143a3f_17 e = .conflict ↔ eligible check_abb49b143a3f_17 e ∧
      e.confirms check_abb49b143a3f_17.conduct = .yes ∧ e.refutes check_abb49b143a3f_17.conduct = .yes) :=
  outcomes check_abb49b143a3f_17 e
example : tests check_abb49b143a3f_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十五条（节选）　产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治以及责任承担等要求。
应为事项正反记录核对
-/
def check_5a84f254ab96_25 : Rule :=
  ⟨"产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治以及责任承担等要求"⟩
theorem rule_5a84f254ab96_25 (e : Evidence) :
    (review check_5a84f254ab96_25 e = present check_5a84f254ab96_25.mode ↔ eligible check_5a84f254ab96_25 e ∧
      e.confirms check_5a84f254ab96_25.conduct = .yes ∧ e.refutes check_5a84f254ab96_25.conduct = .no) ∧
    (review check_5a84f254ab96_25 e = absent check_5a84f254ab96_25.mode ↔ eligible check_5a84f254ab96_25 e ∧
      e.confirms check_5a84f254ab96_25.conduct = .no ∧ e.refutes check_5a84f254ab96_25.conduct = .yes) ∧
    (review check_5a84f254ab96_25 e = .conflict ↔ eligible check_5a84f254ab96_25 e ∧
      e.confirms check_5a84f254ab96_25.conduct = .yes ∧ e.refutes check_5a84f254ab96_25.conduct = .yes) :=
  outcomes check_5a84f254ab96_25 e
example : tests check_5a84f254ab96_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
