import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十三条（节选）　建筑物、构筑物和设施应当符合城市容貌标准。
标准规范核对
-/
def check_8c7b31f3f7b5_13 : Rule := ⟨.technical, "建筑物、构筑物和设施", "符合", "城市容貌标准", []⟩
theorem rule_8c7b31f3f7b5_13 (e : Evidence) :
    review check_8c7b31f3f7b5_13 e = .unmet ↔ gap check_8c7b31f3f7b5_13 e :=
  gap_iff check_8c7b31f3f7b5_13 e
example : tests check_8c7b31f3f7b5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十二条（节选）　公墓、骨灰堂、殡仪馆、殡仪服务站等殡葬设施建设应当符合国家、本省的有关规定以及市、县（市、区）殡葬设施建设专项规划，
规划方案核对
-/
def check_2015f1aeed8e_12 : Rule := ⟨.planning, "公墓、骨灰堂、殡仪馆、殡仪服务站等殡葬设施建设", "符合", "国家、本省的有关规定以及市、县（市、区）殡葬设施建设专项规划", []⟩
theorem rule_2015f1aeed8e_12 (e : Evidence) :
    review check_2015f1aeed8e_12 e = .unmet ↔ gap check_2015f1aeed8e_12 e :=
  gap_iff check_2015f1aeed8e_12 e
example : tests check_2015f1aeed8e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十四条（节选）　在水库集水区域内，农业生产经营者使用化肥、农药应当遵守国家有关规定，
规定要求核对
-/
def check_63b72d68c5c6_24 : Rule := ⟨.provisions, "在水库集水区域内，农业生产经营者使用化肥、农药", "遵守", "国家有关规定", []⟩
theorem rule_63b72d68c5c6_24 (e : Evidence) :
    review check_63b72d68c5c6_24 e = .unmet ↔ gap check_63b72d68c5c6_24 e :=
  gap_iff check_63b72d68c5c6_24 e
example : tests check_63b72d68c5c6_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十七条（节选）　船舶排放含油污水、生活污水，应当符合船舶污染物排放标准。
标准规范核对
-/
def check_63b72d68c5c6_27 : Rule := ⟨.technical, "船舶排放含油污水、生活污水，", "符合", "船舶污染物排放标准", []⟩
theorem rule_63b72d68c5c6_27 (e : Evidence) :
    review check_63b72d68c5c6_27 e = .unmet ↔ gap check_63b72d68c5c6_27 e :=
  gap_iff check_63b72d68c5c6_27 e
example : tests check_63b72d68c5c6_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三条（节选）　吉安武功山景区[的规划、管理、保护和利用等活动，]{.mark}应当遵循科学规划、统一管理、严格保护、永续利用和区域协同的原则。
并列原则核对
-/
def check_1c5f80e3536d_3 : Rule := ⟨.principles, "吉安武功山景区[的规划、管理、保护和利用等活动，]{.mark}", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用和区域协同"]⟩
theorem rule_1c5f80e3536d_3 (e : Evidence) :
    review check_1c5f80e3536d_3 e = .unmet ↔ gap check_1c5f80e3536d_3 e :=
  gap_iff check_1c5f80e3536d_3 e
example : tests check_1c5f80e3536d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
