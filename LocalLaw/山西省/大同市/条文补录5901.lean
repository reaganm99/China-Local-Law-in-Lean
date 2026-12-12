import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十四条（节选）　市人民代表大会常务委员会根据年度执法检查计划，按照精干、效能的原则，
并列原则分项复核
-/
def check_d204bd00ac2f_34 : Rule :=
  ⟨"市人民代表大会常务委员会根据年度执法检查计划，", "按照", "精干", "效能", []⟩
theorem rule_d204bd00ac2f_34 (e : Evidence) :
    review check_d204bd00ac2f_34 e = .met ↔ confirmed check_d204bd00ac2f_34 e :=
  met_iff check_d204bd00ac2f_34 e
example : tests check_d204bd00ac2f_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第五条（节选）　再生资源回收管理坚持统筹规划、总量控制、合理布局的原则，
多项原则分项复核
-/
def check_b32ac3500a45_5 : Rule :=
  ⟨"再生资源回收管理", "坚持", "统筹规划", "总量控制", ["合理布局"]⟩
theorem rule_b32ac3500a45_5 (e : Evidence) :
    review check_b32ac3500a45_5 e = .met ↔ confirmed check_b32ac3500a45_5 e :=
  met_iff check_b32ac3500a45_5 e
example : tests check_b32ac3500a45_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三条（节选）　农村公路养护管理坚持政府领导、统筹规划、行业管理、分级负责、管养分离和保障投入的原则。
多项原则分项复核
-/
def check_fdc9dd0261d6_3 : Rule :=
  ⟨"农村公路养护管理", "坚持", "政府领导", "统筹规划", ["行业管理", "分级负责", "管养分离和保障投入"]⟩
theorem rule_fdc9dd0261d6_3 (e : Evidence) :
    review check_fdc9dd0261d6_3 e = .met ↔ confirmed check_fdc9dd0261d6_3 e :=
  met_iff check_fdc9dd0261d6_3 e
example : tests check_fdc9dd0261d6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十条（节选）　优先使用地表水，合理利用外调水，加大利用再生水，控制利用地下水，遵循上蓄、中滞、下排的原则，
多项原则分项复核
-/
def check_d55b51104188_10 : Rule :=
  ⟨"优先使用地表水，合理利用外调水，加大利用再生水，控制利用地下水，", "遵循", "上蓄", "中滞", ["下排"]⟩
theorem rule_d55b51104188_10 (e : Evidence) :
    review check_d55b51104188_10 e = .met ↔ confirmed check_d55b51104188_10 e :=
  met_iff check_d55b51104188_10 e
example : tests check_d55b51104188_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、社会共治、奖惩并举、系统推进的原则，
多项原则分项复核
-/
def check_bfb042dda410_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "社会共治", ["奖惩并举", "系统推进"]⟩
theorem rule_bfb042dda410_3 (e : Evidence) :
    review check_bfb042dda410_3 e = .met ↔ confirmed check_bfb042dda410_3 e :=
  met_iff check_bfb042dda410_3 e
example : tests check_bfb042dda410_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第四条（节选）　村务公开应当坚持为民主决策、民主管理和民主监督服务的原则，
并列原则分项复核
-/
def check_6b9f14cb7402_4 : Rule :=
  ⟨"村务公开应当", "坚持", "为民主决策", "民主管理和民主监督服务", []⟩
theorem rule_6b9f14cb7402_4 (e : Evidence) :
    review check_6b9f14cb7402_4 e = .met ↔ confirmed check_6b9f14cb7402_4 e :=
  met_iff check_6b9f14cb7402_4 e
example : tests check_6b9f14cb7402_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第三条（节选）　气象设施和探测环境保护实行分类保护、分级管理的原则。
并列原则分项复核
-/
def check_1559e72d6e75_3 : Rule :=
  ⟨"气象设施和探测环境保护", "实行", "分类保护", "分级管理", []⟩
theorem rule_1559e72d6e75_3 (e : Evidence) :
    review check_1559e72d6e75_3 e = .met ↔ confirmed check_1559e72d6e75_3 e :=
  met_iff check_1559e72d6e75_3 e
example : tests check_1559e72d6e75_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第四条（节选）　餐厨废弃物的治理，实行属地管理、统一收运、集中处置，遵循减量化、资源化、无害化的原则。
多项原则分项复核
-/
def check_484ceb686cc5_4 : Rule :=
  ⟨"餐厨废弃物的治理，实行属地管理、统一收运、集中处置，", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_484ceb686cc5_4 (e : Evidence) :
    review check_484ceb686cc5_4 e = .met ↔ confirmed check_484ceb686cc5_4 e :=
  met_iff check_484ceb686cc5_4 e
example : tests check_484ceb686cc5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第三条（节选）　大同火山群保护应当以保护地质遗迹为重点，坚持积极保护、科学规划、合理利用的原则。
多项原则分项复核
-/
def check_1fa4be074cf1_3 : Rule :=
  ⟨"大同火山群保护应当以保护地质遗迹为重点，", "坚持", "积极保护", "科学规划", ["合理利用"]⟩
theorem rule_1fa4be074cf1_3 (e : Evidence) :
    review check_1fa4be074cf1_3 e = .met ↔ confirmed check_1fa4be074cf1_3 e :=
  met_iff check_1fa4be074cf1_3 e
example : tests check_1fa4be074cf1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第四条（节选）　恒山风景名胜区的保护，应当符合国务院批准的《恒山风景名胜区总体规划》，遵守科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_3c85cd6c83a1_4 : Rule :=
  ⟨"恒山风景名胜区的保护，应当符合国务院批准的《恒山风景名胜区总体规划》，", "遵守", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_3c85cd6c83a1_4 (e : Evidence) :
    review check_3c85cd6c83a1_4 e = .met ↔ confirmed check_3c85cd6c83a1_4 e :=
  met_iff check_3c85cd6c83a1_4 e
example : tests check_3c85cd6c83a1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
