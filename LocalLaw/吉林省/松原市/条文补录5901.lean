import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第四条（节选）　城市供热应当遵循统一规划、分级管理、保障安全、规范服务、促进节能环保和优化资源配置的原则，
多项原则分项复核
-/
def check_940757cafb8c_4 : Rule :=
  ⟨"城市供热应当", "遵循", "统一规划", "分级管理", ["保障安全", "规范服务", "促进节能环保和优化资源配置"]⟩
theorem rule_940757cafb8c_4 (e : Evidence) :
    review check_940757cafb8c_4 e = .met ↔ confirmed check_940757cafb8c_4 e :=
  met_iff check_940757cafb8c_4 e
example : tests check_940757cafb8c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第三条（节选）　建筑垃圾处置实行减量化、资源化、无害化分类处理和谁产生、谁承担处置责任的原则。
多项原则分项复核
-/
def check_3ab3ac688d78_3 : Rule :=
  ⟨"建筑垃圾处置", "实行", "减量化", "资源化", ["无害化分类处理和谁产生", "谁承担处置责任"]⟩
theorem rule_3ab3ac688d78_3 (e : Evidence) :
    review check_3ab3ac688d78_3 e = .met ↔ confirmed check_3ab3ac688d78_3 e :=
  met_iff check_3ab3ac688d78_3 e
example : tests check_3ab3ac688d78_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第三条（节选）　城市绿化的规划、建设、保护和管理实行统一领导、统一规划、分级负责、节约资源和保护生态的原则。
多项原则分项复核
-/
def check_30543a89d603_3 : Rule :=
  ⟨"城市绿化的规划、建设、保护和管理", "实行", "统一领导", "统一规划", ["分级负责", "节约资源和保护生态"]⟩
theorem rule_30543a89d603_3 (e : Evidence) :
    review check_30543a89d603_3 e = .met ↔ confirmed check_30543a89d603_3 e :=
  met_iff check_30543a89d603_3 e
example : tests check_30543a89d603_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第三条（节选）　大气污染防治坚持以人为本、预防为主、防治结合、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_ccb20c851112_3 : Rule :=
  ⟨"大气污染防治", "坚持", "以人为本", "预防为主", ["防治结合", "综合治理", "损害担责"]⟩
theorem rule_ccb20c851112_3 (e : Evidence) :
    review check_ccb20c851112_3 e = .met ↔ confirmed check_ccb20c851112_3 e :=
  met_iff check_ccb20c851112_3 e
example : tests check_ccb20c851112_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
