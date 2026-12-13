import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第七条（节选）　编制海绵城市建设专项规划应当坚持山水林田湖草一体化保护和系统治理，符合峨眉山、乐山大佛、三江岸线、中心城区绿心等城市及其周边自然生态空间的保护要求，利用岷江、大渡河、青衣江等河湖水系和东风堰、岷江港航电等水工程，合理规划建设海绵城市设施，提升雨洪滞蓄能力，控制雨水径流。
主语或事项与履行记录
-/
def check_0388459e1c40_7 : Rule :=
  ⟨"编制海绵城市建设专项规划", .subject, "应当坚持山水林田湖草一体化保护和系统治理，符合峨眉山、乐山大佛、三江岸线、中心城区绿心等城市及其周边自然生态空间的保护要求，利用岷江、大渡河、青衣江等河湖水系和东风堰、岷江港航电等水工程，合理规划建设海绵城市设施，提升雨洪滞蓄能力，控制雨水径流"⟩
theorem rule_0388459e1c40_7 (e : Evidence) :
    review check_0388459e1c40_7 e = .supports ↔ e.scope check_0388459e1c40_7.lead = .yes ∧
      e.subject check_0388459e1c40_7.lead = .yes ∧ frameMatches check_0388459e1c40_7 e = .yes ∧ e.excepted = .no ∧
      found check_0388459e1c40_7 e true = true ∧ found check_0388459e1c40_7 e false = false :=
  support_iff check_0388459e1c40_7 e
set_option maxRecDepth 4096 in
example : tests check_0388459e1c40_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
