import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三条（节选）　城市绿地的保护应当坚持以人为本、生态优先、源头控制、全面监管的原则。
多项原则分项复核
-/
def check_bd5ad874cf01_3 : Rule :=
  ⟨"城市绿地的保护应当", "坚持", "以人为本", "生态优先", ["源头控制", "全面监管"]⟩
theorem rule_bd5ad874cf01_3 (e : Evidence) :
    review check_bd5ad874cf01_3 e = .met ↔ confirmed check_bd5ad874cf01_3 e :=
  met_iff check_bd5ad874cf01_3 e
example : tests check_bd5ad874cf01_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第三条（节选）　大运河文化遗产保护遵循科学规划、分级管理、保护优先、活化传承、合理利用的原则。
多项原则分项复核
-/
def check_d5a0f0e57234_3 : Rule :=
  ⟨"大运河文化遗产保护", "遵循", "科学规划", "分级管理", ["保护优先", "活化传承", "合理利用"]⟩
theorem rule_d5a0f0e57234_3 (e : Evidence) :
    review check_d5a0f0e57234_3 e = .met ↔ confirmed check_d5a0f0e57234_3 e :=
  met_iff check_d5a0f0e57234_3 e
example : tests check_d5a0f0e57234_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第三条（节选）　工业固体废物污染环境防治坚持预防为主、防治结合、综合利用、全程监管、损害担责的原则，
多项原则分项复核
-/
def check_ba91a7143633_3 : Rule :=
  ⟨"工业固体废物污染环境防治", "坚持", "预防为主", "防治结合", ["综合利用", "全程监管", "损害担责"]⟩
theorem rule_ba91a7143633_3 (e : Evidence) :
    review check_ba91a7143633_3 e = .met ↔ confirmed check_ba91a7143633_3 e :=
  met_iff check_ba91a7143633_3 e
example : tests check_ba91a7143633_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第四条（节选）　文明行为促进工作应当坚持党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作原则。
多项原则分项复核
-/
def check_8c9cd573149f_4 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "党委统一领导", "政府组织实施", ["各方分工负责", "社会积极参与的工作"]⟩
theorem rule_8c9cd573149f_4 (e : Evidence) :
    review check_8c9cd573149f_4 e = .met ↔ confirmed check_8c9cd573149f_4 e :=
  met_iff check_8c9cd573149f_4 e
example : tests check_8c9cd573149f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第三条（节选）　酒产区地下水保护坚持统筹规划、源头治理、生态优先、从严保护、节约利用的原则。
多项原则分项复核
-/
def check_ec398fad8ef5_3 : Rule :=
  ⟨"酒产区地下水保护", "坚持", "统筹规划", "源头治理", ["生态优先", "从严保护", "节约利用"]⟩
theorem rule_ec398fad8ef5_3 (e : Evidence) :
    review check_ec398fad8ef5_3 e = .met ↔ confirmed check_ec398fad8ef5_3 e :=
  met_iff check_ec398fad8ef5_3 e
example : tests check_ec398fad8ef5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十四条（节选）　酒产区地下水的取用应当坚持节水优先、从严控制、合理开采、优化利用的原则，
多项原则分项复核
-/
def check_ec398fad8ef5_14 : Rule :=
  ⟨"酒产区地下水的取用应当", "坚持", "节水优先", "从严控制", ["合理开采", "优化利用"]⟩
theorem rule_ec398fad8ef5_14 (e : Evidence) :
    review check_ec398fad8ef5_14 e = .met ↔ confirmed check_ec398fad8ef5_14 e :=
  met_iff check_ec398fad8ef5_14 e
example : tests check_ec398fad8ef5_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第三条（节选）　湿地保护遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则。
多项原则分项复核
-/
def check_9c2b30aeec61_3 : Rule :=
  ⟨"湿地保护", "遵循", "保护优先", "严格管理", ["系统治理", "科学修复", "合理利用"]⟩
theorem rule_9c2b30aeec61_3 (e : Evidence) :
    review check_9c2b30aeec61_3 e = .met ↔ confirmed check_9c2b30aeec61_3 e :=
  met_iff check_9c2b30aeec61_3 e
example : tests check_9c2b30aeec61_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十三条（节选）　实施守信激励应当遵循合法、公开、公平原则。
多项原则分项复核
-/
def check_5079ded6f420_33 : Rule :=
  ⟨"实施守信激励应当", "遵循", "合法", "公开", ["公平"]⟩
theorem rule_5079ded6f420_33 (e : Evidence) :
    review check_5079ded6f420_33 e = .met ↔ confirmed check_5079ded6f420_33 e :=
  met_iff check_5079ded6f420_33 e
example : tests check_5079ded6f420_33 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
