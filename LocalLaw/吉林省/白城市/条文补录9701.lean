import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第二十四条（节选）　产生生活垃圾的单位和个人，应当按照规定的时间、地点等要求，将生活垃圾投入指定的垃圾容器或者收集场所内。
应为事项正反记录核对
-/
def check_0a0afbdea6a5_24 : Rule :=
  ⟨"产生生活垃圾的单位和个人，", .duty, "按照规定的时间、地点等要求，将生活垃圾投入指定的垃圾容器或者收集场所内"⟩
theorem rule_0a0afbdea6a5_24 (e : Evidence) :
    (review check_0a0afbdea6a5_24 e = present check_0a0afbdea6a5_24.mode ↔ eligible check_0a0afbdea6a5_24 e ∧
      e.confirms check_0a0afbdea6a5_24.conduct = .yes ∧ e.refutes check_0a0afbdea6a5_24.conduct = .no) ∧
    (review check_0a0afbdea6a5_24 e = absent check_0a0afbdea6a5_24.mode ↔ eligible check_0a0afbdea6a5_24 e ∧
      e.confirms check_0a0afbdea6a5_24.conduct = .no ∧ e.refutes check_0a0afbdea6a5_24.conduct = .yes) ∧
    (review check_0a0afbdea6a5_24 e = .conflict ↔ eligible check_0a0afbdea6a5_24 e ∧
      e.confirms check_0a0afbdea6a5_24.conduct = .yes ∧ e.refutes check_0a0afbdea6a5_24.conduct = .yes) :=
  outcomes check_0a0afbdea6a5_24 e
example : tests check_0a0afbdea6a5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十四条（节选）　市人民政府应当根据本市文明行为促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域，并制定相应的工作方案向社会公布。
应为事项正反记录核对
-/
def check_54c40e0d3ebe_24 : Rule :=
  ⟨"市人民政府", .duty, "根据本市文明行为促进工作的现状和目标，确定依照本条例实施重点治理的时段和区域，并制定相应的工作方案向社会公布"⟩
theorem rule_54c40e0d3ebe_24 (e : Evidence) :
    (review check_54c40e0d3ebe_24 e = present check_54c40e0d3ebe_24.mode ↔ eligible check_54c40e0d3ebe_24 e ∧
      e.confirms check_54c40e0d3ebe_24.conduct = .yes ∧ e.refutes check_54c40e0d3ebe_24.conduct = .no) ∧
    (review check_54c40e0d3ebe_24 e = absent check_54c40e0d3ebe_24.mode ↔ eligible check_54c40e0d3ebe_24 e ∧
      e.confirms check_54c40e0d3ebe_24.conduct = .no ∧ e.refutes check_54c40e0d3ebe_24.conduct = .yes) ∧
    (review check_54c40e0d3ebe_24 e = .conflict ↔ eligible check_54c40e0d3ebe_24 e ∧
      e.confirms check_54c40e0d3ebe_24.conduct = .yes ∧ e.refutes check_54c40e0d3ebe_24.conduct = .yes) :=
  outcomes check_54c40e0d3ebe_24 e
example : tests check_54c40e0d3ebe_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
