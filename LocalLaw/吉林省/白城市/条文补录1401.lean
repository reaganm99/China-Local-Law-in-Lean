import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四十一条（节选）　新建、改建、扩建的农村污水集中处理设施，应当符合国家和省有关规定，
规定要求核对
-/
def check_b649b4c03e2e_41 : Rule := ⟨.provisions, "新建、改建、扩建的农村污水集中处理设施，", "符合", "国家和省有关规定", []⟩
theorem rule_b649b4c03e2e_41 (e : Evidence) :
    review check_b649b4c03e2e_41 e = .unmet ↔ gap check_b649b4c03e2e_41 e :=
  gap_iff check_b649b4c03e2e_41 e
example : tests check_b649b4c03e2e_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第四条（节选）　农贸市场经营活动应当遵循自愿公平、诚实信用、守法经营、文明经营的原则。
并列原则核对
-/
def check_52ca4ea54e95_4 : Rule := ⟨.principles, "农贸市场经营活动", "遵循", "自愿公平", ["诚实信用", "守法经营", "文明经营"]⟩
theorem rule_52ca4ea54e95_4 (e : Evidence) :
    review check_52ca4ea54e95_4 e = .unmet ↔ gap check_52ca4ea54e95_4 e :=
  gap_iff check_52ca4ea54e95_4 e
example : tests check_52ca4ea54e95_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第四条（节选）　城址的保护应当坚持尊重历史、保护优先、科学规划、合理利用、严格管理的原则，
并列原则核对
-/
def check_ad708deb756c_4 : Rule := ⟨.principles, "城址的保护", "坚持", "尊重历史", ["保护优先", "科学规划", "合理利用", "严格管理"]⟩
theorem rule_ad708deb756c_4 (e : Evidence) :
    review check_ad708deb756c_4 e = .unmet ↔ gap check_ad708deb756c_4 e :=
  gap_iff check_ad708deb756c_4 e
example : tests check_ad708deb756c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第十二条（节选）　城市公园内设置供电、供热、供气、通讯、给排水及其他基础设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_44e3bef40776_12 : Rule := ⟨.provisions, "城市公园内设置供电、供热、供气、通讯、给排水及其他基础设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_44e3bef40776_12 (e : Evidence) :
    review check_44e3bef40776_12 e = .unmet ↔ gap check_44e3bef40776_12 e :=
  gap_iff check_44e3bef40776_12 e
example : tests check_44e3bef40776_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第十一条（节选）　建设项目的绿化用地指标，应当符合绿地系统专项规划规定的绿地率控制要求，
规定要求核对
-/
def check_4759872cec30_11 : Rule := ⟨.provisions, "建设项目的绿化用地指标，", "符合", "绿地系统专项规划规定的绿地率控制要求", []⟩
theorem rule_4759872cec30_11 (e : Evidence) :
    review check_4759872cec30_11 e = .unmet ↔ gap check_4759872cec30_11 e :=
  gap_iff check_4759872cec30_11 e
example : tests check_4759872cec30_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十三条（节选）　老年助餐服务应当遵守食品安全法律法规，
规定要求核对
-/
def check_9cdedb8abc3d_23 : Rule := ⟨.provisions, "老年助餐服务", "遵守", "食品安全法律法规", []⟩
theorem rule_9cdedb8abc3d_23 (e : Evidence) :
    review check_9cdedb8abc3d_23 e = .unmet ↔ gap check_9cdedb8abc3d_23 e :=
  gap_iff check_9cdedb8abc3d_23 e
example : tests check_9cdedb8abc3d_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
