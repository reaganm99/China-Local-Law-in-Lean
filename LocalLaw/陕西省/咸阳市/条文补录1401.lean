import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十八条（节选）　科技成果转化专业服务机构提供服务，应当遵循公正、客观的原则，
并列原则核对
-/
def check_736701d5a470_28 : Rule := ⟨.principles, "科技成果转化专业服务机构提供服务，", "遵循", "公正", ["客观"]⟩
theorem rule_736701d5a470_28 (e : Evidence) :
    review check_736701d5a470_28 e = .unmet ↔ gap check_736701d5a470_28 e :=
  gap_iff check_736701d5a470_28 e
example : tests check_736701d5a470_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十七条（节选）　机动车维修经营者进行与机动车排放有关的维修和保养应当符合有关技术规范，
标准规范核对
-/
def check_56768805f4ca_37 : Rule := ⟨.technical, "机动车维修经营者进行与机动车排放有关的维修和保养", "符合", "有关技术规范", []⟩
theorem rule_56768805f4ca_37 (e : Evidence) :
    review check_56768805f4ca_37 e = .unmet ↔ gap check_56768805f4ca_37 e :=
  gap_iff check_56768805f4ca_37 e
example : tests check_56768805f4ca_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第二十六条（节选）　任何单位和个人在大佛寺石窟保护范围内从事经营活动，应当遵守法律、法规的相关规定，
规定要求核对
-/
def check_09534db470f8_26 : Rule := ⟨.provisions, "任何单位和个人在大佛寺石窟保护范围内从事经营活动，", "遵守", "法律、法规的相关规定", []⟩
theorem rule_09534db470f8_26 (e : Evidence) :
    review check_09534db470f8_26 e = .unmet ↔ gap check_09534db470f8_26 e :=
  gap_iff check_09534db470f8_26 e
example : tests check_09534db470f8_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十二条（节选）　生活垃圾分类收集、转运、处理设施建设应当符合有关环境保护和环境卫生标准，
标准规范核对
-/
def check_ae5fe15a34b6_22 : Rule := ⟨.technical, "生活垃圾分类收集、转运、处理设施建设", "符合", "有关环境保护和环境卫生标准", []⟩
theorem rule_ae5fe15a34b6_22 (e : Evidence) :
    review check_ae5fe15a34b6_22 e = .unmet ↔ gap check_ae5fe15a34b6_22 e :=
  gap_iff check_ae5fe15a34b6_22 e
example : tests check_ae5fe15a34b6_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
