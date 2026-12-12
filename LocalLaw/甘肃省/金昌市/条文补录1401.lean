import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十六条（节选）　在城市道路两侧和其他公共场所设置照明、电力、监控、通讯、交通、环卫、供排水、供热、供气、太阳能、健身器等设施，应当符合相关规划和技术标准，
标准规范核对
-/
def check_70b5883bd33c_26 : Rule := ⟨.technical, "在城市道路两侧和其他公共场所设置照明、电力、监控、通讯、交通、环卫、供排水、供热、供气、太阳能、健身器等设施，", "符合", "相关规划和技术标准", []⟩
theorem rule_70b5883bd33c_26 (e : Evidence) :
    review check_70b5883bd33c_26 e = .unmet ↔ gap check_70b5883bd33c_26 e :=
  gap_iff check_70b5883bd33c_26 e
example : tests check_70b5883bd33c_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十三条（节选）　城市环境卫生设施设置，应当符合城市国土空间总体规划要求和城镇环境卫生设施设置标准。
标准规范核对
-/
def check_70b5883bd33c_33 : Rule := ⟨.technical, "城市环境卫生设施设置，", "符合", "城市国土空间总体规划要求和城镇环境卫生设施设置标准", []⟩
theorem rule_70b5883bd33c_33 (e : Evidence) :
    review check_70b5883bd33c_33 e = .unmet ↔ gap check_70b5883bd33c_33 e :=
  gap_iff check_70b5883bd33c_33 e
example : tests check_70b5883bd33c_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十条（节选）　生活垃圾分类投放、收集、运输、处理设施建设应当符合环境卫生相关专项规划和国家有关技术标准。
标准规范核对
-/
def check_640436e9e365_10 : Rule := ⟨.technical, "生活垃圾分类投放、收集、运输、处理设施建设", "符合", "环境卫生相关专项规划和国家有关技术标准", []⟩
theorem rule_640436e9e365_10 (e : Evidence) :
    review check_640436e9e365_10 e = .unmet ↔ gap check_640436e9e365_10 e :=
  gap_iff check_640436e9e365_10 e
example : tests check_640436e9e365_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第八条（节选）　划分物业管理区域应当遵循规划在先、自然分割、功能完善、便民利民的原则，
并列原则核对
-/
def check_376494846322_8 : Rule := ⟨.principles, "划分物业管理区域", "遵循", "规划在先", ["自然分割", "功能完善", "便民利民"]⟩
theorem rule_376494846322_8 (e : Evidence) :
    review check_376494846322_8 e = .unmet ↔ gap check_376494846322_8 e :=
  gap_iff check_376494846322_8 e
example : tests check_376494846322_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
