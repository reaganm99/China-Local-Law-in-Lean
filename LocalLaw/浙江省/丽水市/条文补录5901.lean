import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第三条（节选）　大窑龙泉窑遗址的保护遵循保护第一、传承优先、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_81adc6cd3826_3 : Rule :=
  ⟨"大窑龙泉窑遗址的保护", "遵循", "保护第一", "传承优先", ["合理利用", "加强管理"]⟩
theorem rule_81adc6cd3826_3 (e : Evidence) :
    review check_81adc6cd3826_3 e = .met ↔ confirmed check_81adc6cd3826_3 e :=
  met_iff check_81adc6cd3826_3 e
example : tests check_81adc6cd3826_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第三条（节选）　扬尘污染防治应当坚持预防为主、防治结合、损害担责的原则，
多项原则分项复核
-/
def check_dcc52cd1a220_3 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "预防为主", "防治结合", ["损害担责"]⟩
theorem rule_dcc52cd1a220_3 (e : Evidence) :
    review check_dcc52cd1a220_3 e = .met ↔ confirmed check_dcc52cd1a220_3 e :=
  met_iff check_dcc52cd1a220_3 e
example : tests check_dcc52cd1a220_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第三条（节选）　文明行为促进工作应当以引导、鼓励、教育与处罚相结合，坚持党的领导、政府主导、社会协同、全民参与的工作原则。
多项原则分项复核
-/
def check_7526da03158f_3 : Rule :=
  ⟨"文明行为促进工作应当以引导、鼓励、教育与处罚相结合，", "坚持", "党的领导", "政府主导", ["社会协同", "全民参与的工作"]⟩
theorem rule_7526da03158f_3 (e : Evidence) :
    review check_7526da03158f_3 e = .met ↔ confirmed check_7526da03158f_3 e :=
  met_iff check_7526da03158f_3 e
example : tests check_7526da03158f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第四条（节选）　革命遗址保护、管理和利用应当遵循保护为主、统筹管理、合理利用的原则，
多项原则分项复核
-/
def check_73fbb7c1012e_4 : Rule :=
  ⟨"革命遗址保护、管理和利用应当", "遵循", "保护为主", "统筹管理", ["合理利用"]⟩
theorem rule_73fbb7c1012e_4 (e : Evidence) :
    review check_73fbb7c1012e_4 e = .met ↔ confirmed check_73fbb7c1012e_4 e :=
  met_iff check_73fbb7c1012e_4 e
example : tests check_73fbb7c1012e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
