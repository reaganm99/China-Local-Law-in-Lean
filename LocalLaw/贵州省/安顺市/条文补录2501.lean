import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十七条（节选）　县级以上人民政府对本行政区域内具有重要历史、文化、艺术、科学价值的亚鲁王非物质文化遗产组成部分的实物和场所，应当按照规定提供维护经费。
行动与明示依据核对
-/
def check_4ffdf117a502_17 : Rule := ⟨"县级以上人民政府对本行政区域内具有重要历史、文化、艺术、科学价值的亚鲁王非物质文化遗产组成部分的实物和场所，", .reference, "按照规定", "提供维护经费"⟩
theorem rule_4ffdf117a502_17 (e : Evidence) :
    review check_4ffdf117a502_17 e = .met ↔ fulfilled check_4ffdf117a502_17 e :=
  met_iff check_4ffdf117a502_17 e
example : tests check_4ffdf117a502_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第十五条（节选）　城镇道路绿化应当按照相关的规划建设标准进行，
行动与明示依据核对
-/
def check_f5f96acfdd47_15 : Rule := ⟨"城镇道路绿化", .reference, "按照相关的规划", "建设标准进行"⟩
theorem rule_f5f96acfdd47_15 (e : Evidence) :
    review check_f5f96acfdd47_15 e = .met ↔ fulfilled check_f5f96acfdd47_15 e :=
  met_iff check_f5f96acfdd47_15 e
example : tests check_f5f96acfdd47_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第二十八条（节选）　城镇绿化用水应当优先使用再生水、雨水等非常规水源，
行动优先性核对
-/
def check_f5f96acfdd47_28 : Rule := ⟨"城镇绿化用水", .priority, "优先", "使用再生水、雨水等非常规水源"⟩
theorem rule_f5f96acfdd47_28 (e : Evidence) :
    review check_f5f96acfdd47_28 e = .met ↔ fulfilled check_f5f96acfdd47_28 e :=
  met_iff check_f5f96acfdd47_28 e
example : tests check_f5f96acfdd47_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第三十五条（节选）　县级人民政府住房和城乡建设主管部门，应当依法组织乡村建筑工匠进行技能和安全生产教育培训。
行动合法性核对
-/
def check_e20c5a812fd7_35 : Rule := ⟨"县级人民政府住房和城乡建设主管部门，", .lawful, "依法", "组织乡村建筑工匠进行技能和安全生产教育培训"⟩
theorem rule_e20c5a812fd7_35 (e : Evidence) :
    review check_e20c5a812fd7_35 e = .met ↔ fulfilled check_e20c5a812fd7_35 e :=
  met_iff check_e20c5a812fd7_35 e
example : tests check_e20c5a812fd7_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第二十四条（节选）　景区应当充分利用智慧文旅综合服务云平台，
办理程度核对
-/
def check_e8b59fe22a8a_24 : Rule := ⟨"景区", .quality, "充分", "利用智慧文旅综合服务云平台"⟩
theorem rule_e8b59fe22a8a_24 (e : Evidence) :
    review check_e8b59fe22a8a_24 e = .met ↔ fulfilled check_e8b59fe22a8a_24 e :=
  met_iff check_e8b59fe22a8a_24 e
example : tests check_e8b59fe22a8a_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
