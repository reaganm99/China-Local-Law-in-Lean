import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化、便利化原则，
多项原则分项复核
-/
def check_e2b28ad575cd_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化", "便利化"]⟩
theorem rule_e2b28ad575cd_3 (e : Evidence) :
    review check_e2b28ad575cd_3 e = .met ↔ confirmed check_e2b28ad575cd_3 e :=
  met_iff check_e2b28ad575cd_3 e
example : tests check_e2b28ad575cd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第四条（节选）　农贸市场建设和管理遵循统一规划、合理布局、规范管理、市场运营、政府扶持的原则，
多项原则分项复核
-/
def check_7783ed141a44_4 : Rule :=
  ⟨"农贸市场建设和管理", "遵循", "统一规划", "合理布局", ["规范管理", "市场运营", "政府扶持"]⟩
theorem rule_7783ed141a44_4 (e : Evidence) :
    review check_7783ed141a44_4 e = .met ↔ confirmed check_7783ed141a44_4 e :=
  met_iff check_7783ed141a44_4 e
example : tests check_7783ed141a44_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十九条（节选）　农贸市场经营活动应当遵循自愿、公平、诚实信用、文明经营原则。
多项原则分项复核
-/
def check_7783ed141a44_19 : Rule :=
  ⟨"农贸市场经营活动应当", "遵循", "自愿", "公平", ["诚实信用", "文明经营"]⟩
theorem rule_7783ed141a44_19 (e : Evidence) :
    review check_7783ed141a44_19 e = .met ↔ confirmed check_7783ed141a44_19 e :=
  met_iff check_7783ed141a44_19 e
example : tests check_7783ed141a44_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第三条（节选）　建筑垃圾处置管理遵循减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_5652cb56fbaf_3 : Rule :=
  ⟨"建筑垃圾处置管理", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_5652cb56fbaf_3 (e : Evidence) :
    review check_5652cb56fbaf_3 e = .met ↔ confirmed check_5652cb56fbaf_3 e :=
  met_iff check_5652cb56fbaf_3 e
example : tests check_5652cb56fbaf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第三条（节选）　安岳石刻保护工作，应当坚持科学规划、保护为主、合理利用、分级负责的原则，
多项原则分项复核
-/
def check_6ddd552e21a3_3 : Rule :=
  ⟨"安岳石刻保护工作，应当", "坚持", "科学规划", "保护为主", ["合理利用", "分级负责"]⟩
theorem rule_6ddd552e21a3_3 (e : Evidence) :
    review check_6ddd552e21a3_3 e = .met ↔ confirmed check_6ddd552e21a3_3 e :=
  met_iff check_6ddd552e21a3_3 e
example : tests check_6ddd552e21a3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第十八条（节选）　安岳石刻的利用，坚持保证安全、综合利用、弘扬文化、规范管理原则，
多项原则分项复核
-/
def check_6ddd552e21a3_18 : Rule :=
  ⟨"安岳石刻的利用，", "坚持", "保证安全", "综合利用", ["弘扬文化", "规范管理"]⟩
theorem rule_6ddd552e21a3_18 (e : Evidence) :
    review check_6ddd552e21a3_18 e = .met ↔ confirmed check_6ddd552e21a3_18 e :=
  met_iff check_6ddd552e21a3_18 e
example : tests check_6ddd552e21a3_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第三条（节选）　文明行为促进工作坚持以人为本、德法兼治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_8467c397cbfe_3 : Rule :=
  ⟨"文明行为促进工作", "坚持", "以人为本", "德法兼治", ["奖惩结合", "系统推进"]⟩
theorem rule_8467c397cbfe_3 (e : Evidence) :
    review check_8467c397cbfe_3 e = .met ↔ confirmed check_8467c397cbfe_3 e :=
  met_iff check_8467c397cbfe_3 e
example : tests check_8467c397cbfe_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第三条（节选）　物业管理应当遵循公开、公平、公正、诚信原则，
多项原则分项复核
-/
def check_8a1feecfd901_3 : Rule :=
  ⟨"物业管理应当", "遵循", "公开", "公平", ["公正", "诚信"]⟩
theorem rule_8a1feecfd901_3 (e : Evidence) :
    review check_8a1feecfd901_3 e = .met ↔ confirmed check_8a1feecfd901_3 e :=
  met_iff check_8a1feecfd901_3 e
example : tests check_8a1feecfd901_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
