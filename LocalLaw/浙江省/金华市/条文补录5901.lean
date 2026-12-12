import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第三条（节选）　金华两头乌产业发展坚持经济效益、社会效益和生态效益相统一，遵循市场主导、政府引导、保护利用、品牌引领、产业融合、生态发展的原则。
多项原则分项复核
-/
def check_97f0a9cbc776_3 : Rule :=
  ⟨"金华两头乌产业发展坚持经济效益、社会效益和生态效益相统一，", "遵循", "市场主导", "政府引导", ["保护利用", "品牌引领", "产业融合", "生态发展"]⟩
theorem rule_97f0a9cbc776_3 (e : Evidence) :
    review check_97f0a9cbc776_3 e = .met ↔ confirmed check_97f0a9cbc776_3 e :=
  met_iff check_97f0a9cbc776_3 e
example : tests check_97f0a9cbc776_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第四条（节选）　红色资源保护利用遵循尊重史实、分类保护、合理利用、传承弘扬的原则，
多项原则分项复核
-/
def check_c75a32c3a4b7_4 : Rule :=
  ⟨"红色资源保护利用", "遵循", "尊重史实", "分类保护", ["合理利用", "传承弘扬"]⟩
theorem rule_c75a32c3a4b7_4 (e : Evidence) :
    review check_c75a32c3a4b7_4 e = .met ↔ confirmed check_c75a32c3a4b7_4 e :=
  met_iff check_c75a32c3a4b7_4 e
example : tests check_c75a32c3a4b7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第三条（节选）　轨道交通运营管理应当遵循以人为本、科学规范、安全高效、优质便捷的原则。
多项原则分项复核
-/
def check_f0df844969d1_3 : Rule :=
  ⟨"轨道交通运营管理应当", "遵循", "以人为本", "科学规范", ["安全高效", "优质便捷"]⟩
theorem rule_f0df844969d1_3 (e : Evidence) :
    review check_f0df844969d1_3 e = .met ↔ confirmed check_f0df844969d1_3 e :=
  met_iff check_f0df844969d1_3 e
example : tests check_f0df844969d1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
