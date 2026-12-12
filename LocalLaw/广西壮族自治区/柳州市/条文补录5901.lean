import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三条（节选）　柳州螺蛳粉产业发展坚持科学规划、政府引导、市场主导、质量保障、品牌引领、融合发展的原则，
多项原则分项复核
-/
def check_5515cb2c5de3_3 : Rule :=
  ⟨"柳州螺蛳粉产业发展", "坚持", "科学规划", "政府引导", ["市场主导", "质量保障", "品牌引领", "融合发展"]⟩
theorem rule_5515cb2c5de3_3 (e : Evidence) :
    review check_5515cb2c5de3_3 e = .met ↔ confirmed check_5515cb2c5de3_3 e :=
  met_iff check_5515cb2c5de3_3 e
example : tests check_5515cb2c5de3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第四条（节选）　餐厨垃圾管理遵循减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_fc52fb5af7e9_4 : Rule :=
  ⟨"餐厨垃圾管理", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_fc52fb5af7e9_4 (e : Evidence) :
    review check_fc52fb5af7e9_4 e = .met ↔ confirmed check_fc52fb5af7e9_4 e :=
  met_iff check_fc52fb5af7e9_4 e
example : tests check_fc52fb5af7e9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
