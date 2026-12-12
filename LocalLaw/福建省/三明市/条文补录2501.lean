import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第八条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_098a6b3f1848_8 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_098a6b3f1848_8 (e : Evidence) :
    review check_098a6b3f1848_8 e = .met ↔ fulfilled check_098a6b3f1848_8 e :=
  met_iff check_098a6b3f1848_8 e
example : tests check_098a6b3f1848_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十二条（节选）　建立健全社区共建联创制度，社区精神文明共建理事会应当积极组织各理事单位共同做好社区建设、管理和服务工作。
办理程度核对
-/
def check_1ad5a704dfeb_22 : Rule := ⟨"建立健全社区共建联创制度，社区精神文明共建理事会", .quality, "积极", "组织各理事单位共同做好社区建设、管理和服务工作"⟩
theorem rule_1ad5a704dfeb_22 (e : Evidence) :
    review check_1ad5a704dfeb_22 e = .met ↔ fulfilled check_1ad5a704dfeb_22 e :=
  met_iff check_1ad5a704dfeb_22 e
example : tests check_1ad5a704dfeb_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十六条（节选）　住房和城乡建设、交通运输、水行政等相关部门应当按照职责将海绵城市设施建设纳入建设项目主体工程质量监督管理范围。
行动与明示依据核对
-/
def check_53a1c2d03c6e_16 : Rule := ⟨"住房和城乡建设、交通运输、水行政等相关部门", .reference, "按照职责", "将海绵城市设施建设纳入建设项目主体工程质量监督管理范围"⟩
theorem rule_53a1c2d03c6e_16 (e : Evidence) :
    review check_53a1c2d03c6e_16 e = .met ↔ fulfilled check_53a1c2d03c6e_16 e :=
  met_iff check_53a1c2d03c6e_16 e
example : tests check_53a1c2d03c6e_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
