import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第四条（节选）　二次供水应当遵循统筹规划、科学管理、安全卫生、节能环保的原则。
并列原则核对
-/
def check_294fc514050a_4 : Rule := ⟨.principles, "二次供水", "遵循", "统筹规划", ["科学管理", "安全卫生", "节能环保"]⟩
theorem rule_294fc514050a_4 (e : Evidence) :
    review check_294fc514050a_4 e = .unmet ↔ gap check_294fc514050a_4 e :=
  gap_iff check_294fc514050a_4 e
example : tests check_294fc514050a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第十九条（节选）　二次供水水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_294fc514050a_19 : Rule := ⟨.technical, "二次供水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_294fc514050a_19 (e : Evidence) :
    review check_294fc514050a_19 e = .unmet ↔ gap check_294fc514050a_19 e :=
  gap_iff check_294fc514050a_19 e
example : tests check_294fc514050a_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第四条（节选）　红碱淖保护区的保护和管理应当遵循严格保护、统一规划、科学利用、可持续发展的原则，
并列原则核对
-/
def check_78dccac06942_4 : Rule := ⟨.principles, "红碱淖保护区的保护和管理", "遵循", "严格保护", ["统一规划", "科学利用", "可持续发展"]⟩
theorem rule_78dccac06942_4 (e : Evidence) :
    review check_78dccac06942_4 e = .unmet ↔ gap check_78dccac06942_4 e :=
  gap_iff check_78dccac06942_4 e
example : tests check_78dccac06942_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第二十五条（节选）　红碱淖保护区的发展利用应当符合红碱淖保护区规划和功能区管理规定，
规定要求核对
-/
def check_78dccac06942_25 : Rule := ⟨.provisions, "红碱淖保护区的发展利用", "符合", "红碱淖保护区规划和功能区管理规定", []⟩
theorem rule_78dccac06942_25 (e : Evidence) :
    review check_78dccac06942_25 e = .unmet ↔ gap check_78dccac06942_25 e :=
  gap_iff check_78dccac06942_25 e
example : tests check_78dccac06942_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三条（节选）　节约用水应当坚持统筹规划、总量控制、合理配置、全程监管、提高效率的原则，
并列原则核对
-/
def check_749cf656eb43_3 : Rule := ⟨.principles, "节约用水", "坚持", "统筹规划", ["总量控制", "合理配置", "全程监管", "提高效率"]⟩
theorem rule_749cf656eb43_3 (e : Evidence) :
    review check_749cf656eb43_3 e = .unmet ↔ gap check_749cf656eb43_3 e :=
  gap_iff check_749cf656eb43_3 e
example : tests check_749cf656eb43_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
