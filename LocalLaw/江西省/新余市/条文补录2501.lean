import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十八条（节选）　仙女湖湖畔、码头、湖内岛屿、景点沿途等地点应当合理配置防渗漏的垃圾箱、厕所等设施，
办理程度核对
-/
def check_2b5c4e9dd3b9_18 : Rule := ⟨"仙女湖湖畔、码头、湖内岛屿、景点沿途等地点", .quality, "合理", "配置防渗漏的垃圾箱、厕所等设施"⟩
theorem rule_2b5c4e9dd3b9_18 (e : Evidence) :
    review check_2b5c4e9dd3b9_18 e = .met ↔ fulfilled check_2b5c4e9dd3b9_18 e :=
  met_iff check_2b5c4e9dd3b9_18 e
example : tests check_2b5c4e9dd3b9_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第三条（节选）　城乡供水应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_869dfc596e89_3 : Rule := ⟨"城乡供水", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_869dfc596e89_3 (e : Evidence) :
    review check_869dfc596e89_3 e = .met ↔ fulfilled check_869dfc596e89_3 e :=
  met_iff check_869dfc596e89_3 e
example : tests check_869dfc596e89_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第九条（节选）　发展改革、教体、财政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、水利、农业农村、文广旅、卫生健康、应急管理、市场监督管理等成员单位应当按照各自职责做好爱国卫生工作。
行动与明示依据核对
-/
def check_433548f44201_9 : Rule := ⟨"发展改革、教体、财政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、水利、农业农村、文广旅、卫生健康、应急管理、市场监督管理等成员单位", .reference, "按照各自职责", "做好爱国卫生工作"⟩
theorem rule_433548f44201_9 (e : Evidence) :
    review check_433548f44201_9 e = .met ↔ fulfilled check_433548f44201_9 e :=
  met_iff check_433548f44201_9 e
example : tests check_433548f44201_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
