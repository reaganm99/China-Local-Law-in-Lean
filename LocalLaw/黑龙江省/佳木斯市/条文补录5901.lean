import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第四条（节选）　机动车停车管理服务坚持统筹规划、合理供给、方便公众、科学管理、严格执法的原则。
多项原则分项复核
-/
def check_8f469c6285a3_4 : Rule :=
  ⟨"机动车停车管理服务", "坚持", "统筹规划", "合理供给", ["方便公众", "科学管理", "严格执法"]⟩
theorem rule_8f469c6285a3_4 (e : Evidence) :
    review check_8f469c6285a3_4 e = .met ↔ confirmed check_8f469c6285a3_4 e :=
  met_iff check_8f469c6285a3_4 e
example : tests check_8f469c6285a3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合，倡导与治理相结合，奖励与惩戒相结合，遵循党委领导、政府实施、社会共建、公众参与和法治保障的原则，
多项原则分项复核
-/
def check_13543cb89a2a_3 : Rule :=
  ⟨"文明行为促进工作应当坚持法治和德治相结合，倡导与治理相结合，奖励与惩戒相结合，", "遵循", "党委领导", "政府实施", ["社会共建", "公众参与和法治保障"]⟩
theorem rule_13543cb89a2a_3 (e : Evidence) :
    review check_13543cb89a2a_3 e = .met ↔ confirmed check_13543cb89a2a_3 e :=
  met_iff check_13543cb89a2a_3 e
example : tests check_13543cb89a2a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第四条（节选）　红色文化资源的保护工作应当坚持中国共产党的领导，遵循保护为主、抢救第一、合理利用、加强管理、传承弘扬的原则。
多项原则分项复核
-/
def check_1215724c5a0a_4 : Rule :=
  ⟨"红色文化资源的保护工作应当坚持中国共产党的领导，", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理", "传承弘扬"]⟩
theorem rule_1215724c5a0a_4 (e : Evidence) :
    review check_1215724c5a0a_4 e = .met ↔ confirmed check_1215724c5a0a_4 e :=
  met_iff check_1215724c5a0a_4 e
example : tests check_1215724c5a0a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
