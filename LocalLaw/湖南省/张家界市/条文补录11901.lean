import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文节选
第三条（节选）　春节、元宵、清明、劳动节、中元、国庆等节假日及春耕备耕、秋收冬种和预报有高温、干旱、大风天气等特殊时段，市、县（区）人民政府可以根据气象等级和防火需要规定森林特别防火期，并同时发布封山禁火令。
选项中的两项关联记录
-/
def check_5ce60a540aba_3 : Rule :=
  ⟨"春节、元宵、清明、劳动节、中元、国庆等节假日及春耕备耕、秋收冬种和预报有高温、干旱、大风天气等特殊时段，市、县（区）人民政府可以根据气象等级和防火需要规定森林特别防火期，并同时发布封山禁火令。", .option, "根据气象等级和防火需要规定森林特别防火期", "同时发布封山禁火令"⟩
theorem rule_5ce60a540aba_3 (e : Evidence)
    (hs : e.scope check_5ce60a540aba_3.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_5ce60a540aba_3 e = .optionTaken ↔
      e.recorded check_5ce60a540aba_3.first = .yes ∧ e.recorded check_5ce60a540aba_3.second = .yes :=
  complete_iff check_5ce60a540aba_3 e hs hm
example : tests check_5ce60a540aba_3 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
