import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第四条（节选）　高新区应当坚持市场化、法治化原则，
并列原则分项复核
-/
def check_06886133f445_4 : Rule :=
  ⟨"高新区应当", "坚持", "市场化", "法治化", []⟩
theorem rule_06886133f445_4 (e : Evidence) :
    review check_06886133f445_4 e = .met ↔ confirmed check_06886133f445_4 e :=
  met_iff check_06886133f445_4 e
example : tests check_06886133f445_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三条（节选）　全民健身应当以人民健康为中心，实行党委领导、政府主导、部门协同、社会参与的工作机制，遵循科学文明、共建共享、因地制宜、方便群众、保障安全的原则。
多项原则分项复核
-/
def check_1191758c33a3_3 : Rule :=
  ⟨"全民健身应当以人民健康为中心，实行党委领导、政府主导、部门协同、社会参与的工作机制，", "遵循", "科学文明", "共建共享", ["因地制宜", "方便群众", "保障安全"]⟩
theorem rule_1191758c33a3_3 (e : Evidence) :
    review check_1191758c33a3_3 e = .met ↔ confirmed check_1191758c33a3_3 e :=
  met_iff check_1191758c33a3_3 e
example : tests check_1191758c33a3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十一条（节选）　确实无法执行现行消防技术标准的历史建筑，按照尊重历史、因地制宜、保障安全的原则，
多项原则分项复核
-/
def check_37a0abc9ece6_31 : Rule :=
  ⟨"确实无法执行现行消防技术标准的历史建筑，", "按照", "尊重历史", "因地制宜", ["保障安全"]⟩
theorem rule_37a0abc9ece6_31 (e : Evidence) :
    review check_37a0abc9ece6_31 e = .met ↔ confirmed check_37a0abc9ece6_31 e :=
  met_iff check_37a0abc9ece6_31 e
example : tests check_37a0abc9ece6_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三条（节选）　接诉即办工作坚持以人民为中心，遵循党建引领、改革创新、条块结合、注重实效的原则，
多项原则分项复核
-/
def check_4ef4e43f5313_3 : Rule :=
  ⟨"接诉即办工作坚持以人民为中心，", "遵循", "党建引领", "改革创新", ["条块结合", "注重实效"]⟩
theorem rule_4ef4e43f5313_3 (e : Evidence) :
    review check_4ef4e43f5313_3 e = .met ↔ confirmed check_4ef4e43f5313_3 e :=
  met_iff check_4ef4e43f5313_3 e
example : tests check_4ef4e43f5313_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三十六条（节选）　考核评价遵循实事求是、客观公正、科学合理、全面精细、注重激励的原则，
多项原则分项复核
-/
def check_4ef4e43f5313_36 : Rule :=
  ⟨"考核评价", "遵循", "实事求是", "客观公正", ["科学合理", "全面精细", "注重激励"]⟩
theorem rule_4ef4e43f5313_36 (e : Evidence) :
    review check_4ef4e43f5313_36 e = .met ↔ confirmed check_4ef4e43f5313_36 e :=
  met_iff check_4ef4e43f5313_36 e
example : tests check_4ef4e43f5313_36 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第三条（节选）　河道管理坚持防洪为主、生态优先、科学规划、综合治理、注重保护、合理利用的原则。
多项原则分项复核
-/
def check_75e68386fdae_3 : Rule :=
  ⟨"河道管理", "坚持", "防洪为主", "生态优先", ["科学规划", "综合治理", "注重保护", "合理利用"]⟩
theorem rule_75e68386fdae_3 (e : Evidence) :
    review check_75e68386fdae_3 e = .met ↔ confirmed check_75e68386fdae_3 e :=
  met_iff check_75e68386fdae_3 e
example : tests check_75e68386fdae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第三条（节选）　清西陵保护工作应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_4166e0b9b397_3 : Rule :=
  ⟨"清西陵保护工作应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_4166e0b9b397_3 (e : Evidence) :
    review check_4166e0b9b397_3 e = .met ↔ confirmed check_4166e0b9b397_3 e :=
  met_iff check_4166e0b9b397_3 e
example : tests check_4166e0b9b397_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第十六条（节选）　文物藏品的保护和管理应当遵循安全、科学、规范的原则，
多项原则分项复核
-/
def check_4166e0b9b397_16 : Rule :=
  ⟨"文物藏品的保护和管理应当", "遵循", "安全", "科学", ["规范"]⟩
theorem rule_4166e0b9b397_16 (e : Evidence) :
    review check_4166e0b9b397_16 e = .met ↔ confirmed check_4166e0b9b397_16 e :=
  met_iff check_4166e0b9b397_16 e
example : tests check_4166e0b9b397_16 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第三条（节选）　白石山景区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_0fd1376cb0b7_3 : Rule :=
  ⟨"白石山景区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_0fd1376cb0b7_3 (e : Evidence) :
    review check_0fd1376cb0b7_3 e = .met ↔ confirmed check_0fd1376cb0b7_3 e :=
  met_iff check_0fd1376cb0b7_3 e
example : tests check_0fd1376cb0b7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
