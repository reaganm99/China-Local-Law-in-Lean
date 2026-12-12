import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十二条（节选）　实行排污许可重点管理和其他法定的应当披露生态环境信息的企业事业单位和其他生产经营者应当按照国家和省有关规定，向社会及时、真实、准确、完整披露污染物排放信息、温室气体排放信息等生态环境信息。
两类引用要求核对
-/
def check_69e1f0ff1adc_12 : Rule :=
  ⟨"实行排污许可重点管理和其他法定的应当披露生态环境信息的企业事业单位和其他生产经营者应当", "按照国家和省有关规定", .national, (some .provincial), "向社会及时、真实、准确、完整披露污染物排放信息、温室气体排放信息等生态环境信息"⟩
theorem rule_69e1f0ff1adc_12 (e : Evidence) :
    review check_69e1f0ff1adc_12 e = .conforms ↔ aligned check_69e1f0ff1adc_12 e :=
  aligned_iff check_69e1f0ff1adc_12 e
example : tests check_69e1f0ff1adc_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
