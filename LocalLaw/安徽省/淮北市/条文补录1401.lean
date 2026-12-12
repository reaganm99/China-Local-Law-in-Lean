import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第十条（节选）　户外广告设置，应当符合城市（镇）总体规划、户外广告设置规划、城市容貌标准、技术规范的要求，
规定要求核对
-/
def check_5ccb4ed885ae_10 : Rule := ⟨.provisions, "户外广告设置，", "符合", "城市（镇）总体规划、户外广告设置规划、城市容貌标准、技术规范的要求", []⟩
theorem rule_5ccb4ed885ae_10 (e : Evidence) :
    review check_5ccb4ed885ae_10 e = .unmet ↔ gap check_5ccb4ed885ae_10 e :=
  gap_iff check_5ccb4ed885ae_10 e
example : tests check_5ccb4ed885ae_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十条（节选）　淮海战役不可移动红色物质资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_d47625cdd606_20 : Rule := ⟨.principles, "淮海战役不可移动红色物质资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_d47625cdd606_20 (e : Evidence) :
    review check_d47625cdd606_20 e = .unmet ↔ gap check_d47625cdd606_20 e :=
  gap_iff check_d47625cdd606_20 e
example : tests check_d47625cdd606_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第六条（节选）　本市生产、销售的非机动车应当符合国家标准。
标准规范核对
-/
def check_b6fb4ffae0f5_6 : Rule := ⟨.technical, "本市生产、销售的非机动车", "符合", "国家标准", []⟩
theorem rule_b6fb4ffae0f5_6 (e : Evidence) :
    review check_b6fb4ffae0f5_6 e = .unmet ↔ gap check_b6fb4ffae0f5_6 e :=
  gap_iff check_b6fb4ffae0f5_6 e
example : tests check_b6fb4ffae0f5_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
