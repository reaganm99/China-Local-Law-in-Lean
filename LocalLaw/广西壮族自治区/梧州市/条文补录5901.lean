import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第三条（节选）　城市绿化应当遵循以人为本、生态优先、因地制宜、科学规划的原则，
多项原则分项复核
-/
def check_2f3a3e84ee96_3 : Rule :=
  ⟨"城市绿化应当", "遵循", "以人为本", "生态优先", ["因地制宜", "科学规划"]⟩
theorem rule_2f3a3e84ee96_3 (e : Evidence) :
    review check_2f3a3e84ee96_3 e = .met ↔ confirmed check_2f3a3e84ee96_3 e :=
  met_iff check_2f3a3e84ee96_3 e
example : tests check_2f3a3e84ee96_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三条（节选）　六堡茶文化保护应当弘扬社会主义核心价值观，遵循重点保护、活态传承、促进发展、合理利用的原则。
多项原则分项复核
-/
def check_679791455ea8_3 : Rule :=
  ⟨"六堡茶文化保护应当弘扬社会主义核心价值观，", "遵循", "重点保护", "活态传承", ["促进发展", "合理利用"]⟩
theorem rule_679791455ea8_3 (e : Evidence) :
    review check_679791455ea8_3 e = .met ↔ confirmed check_679791455ea8_3 e :=
  met_iff check_679791455ea8_3 e
example : tests check_679791455ea8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第四条（节选）　农贸市场建设、管理工作实行统一领导、科学规划、属地管理、分级负责、分工合作原则。
多项原则分项复核
-/
def check_9ea75464c5aa_4 : Rule :=
  ⟨"农贸市场建设、管理工作", "实行", "统一领导", "科学规划", ["属地管理", "分级负责", "分工合作"]⟩
theorem rule_9ea75464c5aa_4 (e : Evidence) :
    review check_9ea75464c5aa_4 e = .met ↔ confirmed check_9ea75464c5aa_4 e :=
  met_iff check_9ea75464c5aa_4 e
example : tests check_9ea75464c5aa_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第三条（节选）　文化旅游发展应当弘扬中华优秀传统文化，彰显岭南历史文化特色，发挥国家森林城市、国家园林城市以及六堡茶、骑楼、狮舞等品牌效应，坚持以文塑旅、以旅彰文、创新发展、全域共建、惠及民生的原则，
多项原则分项复核
-/
def check_45404e6a94eb_3 : Rule :=
  ⟨"文化旅游发展应当弘扬中华优秀传统文化，彰显岭南历史文化特色，发挥国家森林城市、国家园林城市以及六堡茶、骑楼、狮舞等品牌效应，", "坚持", "以文塑旅", "以旅彰文", ["创新发展", "全域共建", "惠及民生"]⟩
theorem rule_45404e6a94eb_3 (e : Evidence) :
    review check_45404e6a94eb_3 e = .met ↔ confirmed check_45404e6a94eb_3 e :=
  met_iff check_45404e6a94eb_3 e
example : tests check_45404e6a94eb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第四条（节选）　红色文化遗存的保护、管理、传承和利用，必须坚持中国共产党的领导，坚持尊重史实、科学认定、属地管理、分级保护、合理运用、强化教育、永续传承的原则，
多项原则分项复核
-/
def check_63389f3fca5b_4 : Rule :=
  ⟨"红色文化遗存的保护、管理、传承和利用，必须坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["属地管理", "分级保护", "合理运用", "强化教育", "永续传承"]⟩
theorem rule_63389f3fca5b_4 (e : Evidence) :
    review check_63389f3fca5b_4 e = .met ↔ confirmed check_63389f3fca5b_4 e :=
  met_iff check_63389f3fca5b_4 e
example : tests check_63389f3fca5b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第三条（节选）　餐厨垃圾的治理实行减量化、资源化、无害化和谁产生、谁负责的原则。
多项原则分项复核
-/
def check_5656dd855527_3 : Rule :=
  ⟨"餐厨垃圾的治理", "实行", "减量化", "资源化", ["无害化和谁产生", "谁负责"]⟩
theorem rule_5656dd855527_3 (e : Evidence) :
    review check_5656dd855527_3 e = .met ↔ confirmed check_5656dd855527_3 e :=
  met_iff check_5656dd855527_3 e
example : tests check_5656dd855527_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
