import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第五条（节选）　建设单位编制建设工程设计方案应当按照保证基本功能、节约资源、经济实用的原则，
多项原则分项复核
-/
def check_6c7936260416_5 : Rule :=
  ⟨"建设单位编制建设工程设计方案应当", "按照", "保证基本功能", "节约资源", ["经济实用"]⟩
theorem rule_6c7936260416_5 (e : Evidence) :
    review check_6c7936260416_5 e = .met ↔ confirmed check_6c7936260416_5 e :=
  met_iff check_6c7936260416_5 e
example : tests check_6c7936260416_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
