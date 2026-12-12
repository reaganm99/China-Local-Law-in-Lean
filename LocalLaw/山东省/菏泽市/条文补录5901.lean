import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三条（节选）　制定和实施城乡规划，应当围绕打造中国牡丹城、鲁苏豫皖四省交界的区域性中心城市、黄淮平原生态田园城市和山东省现代产业特色基地，突出武术之乡、书画之乡、戏曲之乡、民间艺术之乡的历史文化风貌，坚持以人为本、城乡统筹、因地制宜、合理布局、节约用地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_9565b474d907_3 : Rule :=
  ⟨"制定和实施城乡规划，应当围绕打造中国牡丹城、鲁苏豫皖四省交界的区域性中心城市、黄淮平原生态田园城市和山东省现代产业特色基地，突出武术之乡、书画之乡、戏曲之乡、民间艺术之乡的历史文化风貌，", "坚持", "以人为本", "城乡统筹", ["因地制宜", "合理布局", "节约用地", "集约发展和先规划后建设"]⟩
theorem rule_9565b474d907_3 (e : Evidence) :
    review check_9565b474d907_3 e = .met ↔ confirmed check_9565b474d907_3 e :=
  met_iff check_9565b474d907_3 e
example : tests check_9565b474d907_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四十三条（节选）　建筑垃圾处置实行减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
多项原则分项复核
-/
def check_8a8b041c14cb_43 : Rule :=
  ⟨"建筑垃圾处置", "实行", "减量化", "资源化", ["无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_8a8b041c14cb_43 (e : Evidence) :
    review check_8a8b041c14cb_43 e = .met ↔ confirmed check_8a8b041c14cb_43 e :=
  met_iff check_8a8b041c14cb_43 e
example : tests check_8a8b041c14cb_43 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合，遵循以人为本、社会共治、奖惩结合、统筹推进的原则，
多项原则分项复核
-/
def check_a34fb5399ec2_3 : Rule :=
  ⟨"文明行为促进工作应当坚持法治和德治相结合，", "遵循", "以人为本", "社会共治", ["奖惩结合", "统筹推进"]⟩
theorem rule_a34fb5399ec2_3 (e : Evidence) :
    review check_a34fb5399ec2_3 e = .met ↔ confirmed check_a34fb5399ec2_3 e :=
  met_iff check_a34fb5399ec2_3 e
example : tests check_a34fb5399ec2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三条（节选）　牡丹产业发展工作应当遵循新发展理念，坚持政府引导、市场主导、文化引领、科技赋能、因地制宜、融合发展的原则，
多项原则分项复核
-/
def check_9b63ffe859fa_3 : Rule :=
  ⟨"牡丹产业发展工作应当遵循新发展理念，", "坚持", "政府引导", "市场主导", ["文化引领", "科技赋能", "因地制宜", "融合发展"]⟩
theorem rule_9b63ffe859fa_3 (e : Evidence) :
    review check_9b63ffe859fa_3 e = .met ↔ confirmed check_9b63ffe859fa_3 e :=
  met_iff check_9b63ffe859fa_3 e
example : tests check_9b63ffe859fa_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第四条（节选）　餐厨废弃物管理应当遵循减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_e7f621587c86_4 : Rule :=
  ⟨"餐厨废弃物管理应当", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_e7f621587c86_4 (e : Evidence) :
    review check_e7f621587c86_4 e = .met ↔ confirmed check_e7f621587c86_4 e :=
  met_iff check_e7f621587c86_4 e
example : tests check_e7f621587c86_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第三条（节选）　黄河水资源节约集约利用应当坚持以水定城、以水定地、以水定人、以水定产，遵循节水优先、总量管控、分级管理、统筹高效的原则，
多项原则分项复核
-/
def check_dcde4a77fc55_3 : Rule :=
  ⟨"黄河水资源节约集约利用应当坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "节水优先", "总量管控", ["分级管理", "统筹高效"]⟩
theorem rule_dcde4a77fc55_3 (e : Evidence) :
    review check_dcde4a77fc55_3 e = .met ↔ confirmed check_dcde4a77fc55_3 e :=
  met_iff check_dcde4a77fc55_3 e
example : tests check_dcde4a77fc55_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
