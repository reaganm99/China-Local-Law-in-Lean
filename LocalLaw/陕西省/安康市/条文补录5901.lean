import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第三条（节选）　反餐饮浪费是全社会的共同责任，遵循多措并举、精准施策、科学管理、社会共治的原则，
多项原则分项复核
-/
def check_c455d5cc0af8_3 : Rule :=
  ⟨"反餐饮浪费是全社会的共同责任，", "遵循", "多措并举", "精准施策", ["科学管理", "社会共治"]⟩
theorem rule_c455d5cc0af8_3 (e : Evidence) :
    review check_c455d5cc0af8_3 e = .met ↔ confirmed check_c455d5cc0af8_3 e :=
  met_iff check_c455d5cc0af8_3 e
example : tests check_c455d5cc0af8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第三条（节选）　暴雨灾害预警与响应工作应当坚持人民至上、生命至上，遵循科学防御、以防为主、防抗救结合的原则，
多项原则分项复核
-/
def check_4936727d4114_3 : Rule :=
  ⟨"暴雨灾害预警与响应工作应当坚持人民至上、生命至上，", "遵循", "科学防御", "以防为主", ["防抗救结合"]⟩
theorem rule_4936727d4114_3 (e : Evidence) :
    review check_4936727d4114_3 e = .met ↔ confirmed check_4936727d4114_3 e :=
  met_iff check_4936727d4114_3 e
example : tests check_4936727d4114_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第三条（节选）　凤堰梯田的保护与利用坚持科学规划、严格管理、保护优先、合理开发、活态传承、永续利用的原则。
多项原则分项复核
-/
def check_f31e7a2909a0_3 : Rule :=
  ⟨"凤堰梯田的保护与利用", "坚持", "科学规划", "严格管理", ["保护优先", "合理开发", "活态传承", "永续利用"]⟩
theorem rule_f31e7a2909a0_3 (e : Evidence) :
    review check_f31e7a2909a0_3 e = .met ↔ confirmed check_f31e7a2909a0_3 e :=
  met_iff check_f31e7a2909a0_3 e
example : tests check_f31e7a2909a0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第四条（节选）　红色文化遗存保护利用应当坚持中国共产党的领导，实行党委领导、政府负责、部门协同、社会参与的工作机制，坚持科学规划、保护为主、分类管理、有效利用的原则，
多项原则分项复核
-/
def check_279066df337a_4 : Rule :=
  ⟨"红色文化遗存保护利用应当坚持中国共产党的领导，实行党委领导、政府负责、部门协同、社会参与的工作机制，", "坚持", "科学规划", "保护为主", ["分类管理", "有效利用"]⟩
theorem rule_279066df337a_4 (e : Evidence) :
    review check_279066df337a_4 e = .met ↔ confirmed check_279066df337a_4 e :=
  met_iff check_279066df337a_4 e
example : tests check_279066df337a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
