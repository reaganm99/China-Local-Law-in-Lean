import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十三条（节选）　道路绿化应当符合交通通行、道路照明、电力运行、管线安全等规范要求。
规定要求核对
-/
def check_e36e2f459f74_13 : Rule := ⟨.provisions, "道路绿化", "符合", "交通通行、道路照明、电力运行、管线安全等规范要求", []⟩
theorem rule_e36e2f459f74_13 (e : Evidence) :
    review check_e36e2f459f74_13 e = .unmet ↔ gap check_e36e2f459f74_13 e :=
  gap_iff check_e36e2f459f74_13 e
example : tests check_e36e2f459f74_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第二十一条（节选）　在传统村落保护范围内，设置户外广告、标语牌、指路牌、橱窗等应当符合传统村落保护发展规划的要求，
规划方案核对
-/
def check_7e4f1afb9755_21 : Rule := ⟨.planning, "在传统村落保护范围内，设置户外广告、标语牌、指路牌、橱窗等", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_7e4f1afb9755_21 (e : Evidence) :
    review check_7e4f1afb9755_21 e = .unmet ↔ gap check_7e4f1afb9755_21 e :=
  gap_iff check_7e4f1afb9755_21 e
example : tests check_7e4f1afb9755_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第四条（节选）　停车场的规划、建设、使用和管理应当坚持政府主导、统筹规划、配套建设、规范管理、便民高效的原则。
并列原则核对
-/
def check_4110ab6fce75_4 : Rule := ⟨.principles, "停车场的规划、建设、使用和管理", "坚持", "政府主导", ["统筹规划", "配套建设", "规范管理", "便民高效"]⟩
theorem rule_4110ab6fce75_4 (e : Evidence) :
    review check_4110ab6fce75_4 e = .unmet ↔ gap check_4110ab6fce75_4 e :=
  gap_iff check_4110ab6fce75_4 e
example : tests check_4110ab6fce75_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第二十二条（节选）　经营者、消费者及其他人员进入农贸市场，应当遵守农贸市场管理规定，
规定要求核对
-/
def check_9e8259f8f749_22 : Rule := ⟨.provisions, "经营者、消费者及其他人员进入农贸市场，", "遵守", "农贸市场管理规定", []⟩
theorem rule_9e8259f8f749_22 (e : Evidence) :
    review check_9e8259f8f749_22 e = .unmet ↔ gap check_9e8259f8f749_22 e :=
  gap_iff check_9e8259f8f749_22 e
example : tests check_9e8259f8f749_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第十二条（节选）　在历史文化街区保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_c2d1111a3d47_12 : Rule := ⟨.planning, "在历史文化街区保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_c2d1111a3d47_12 (e : Evidence) :
    review check_c2d1111a3d47_12 e = .unmet ↔ gap check_c2d1111a3d47_12 e :=
  gap_iff check_c2d1111a3d47_12 e
example : tests check_c2d1111a3d47_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第十五条（节选）　在历史文化街区建设控制地带范围内的新建建筑物、构筑物，应当符合保护规划的建设控制要求，
规定要求核对
-/
def check_c2d1111a3d47_15 : Rule := ⟨.provisions, "在历史文化街区建设控制地带范围内的新建建筑物、构筑物，", "符合", "保护规划的建设控制要求", []⟩
theorem rule_c2d1111a3d47_15 (e : Evidence) :
    review check_c2d1111a3d47_15 e = .unmet ↔ gap check_c2d1111a3d47_15 e :=
  gap_iff check_c2d1111a3d47_15 e
example : tests check_c2d1111a3d47_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
