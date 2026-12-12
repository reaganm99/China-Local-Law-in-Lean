import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第四条（节选）　万峰湖保护应当遵循生态优先、绿色发展、科学规划、系统治理、协同共治的原则。
并列原则核对
-/
def check_ab2bef1e2114_4 : Rule := ⟨.principles, "万峰湖保护", "遵循", "生态优先", ["绿色发展", "科学规划", "系统治理", "协同共治"]⟩
theorem rule_ab2bef1e2114_4 (e : Evidence) :
    review check_ab2bef1e2114_4 e = .unmet ↔ gap check_ab2bef1e2114_4 e :=
  gap_iff check_ab2bef1e2114_4 e
example : tests check_ab2bef1e2114_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第四条（节选）　市场管理活动应当遵循合法、公开、公平、公正的原则。
并列原则核对
-/
def check_a218b639cc4c_4 : Rule := ⟨.principles, "市场管理活动", "遵循", "合法", ["公开", "公平", "公正"]⟩
theorem rule_a218b639cc4c_4 (e : Evidence) :
    review check_a218b639cc4c_4 e = .unmet ↔ gap check_a218b639cc4c_4 e :=
  gap_iff check_a218b639cc4c_4 e
example : tests check_a218b639cc4c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十六条（节选）　城市道路绿化应当符合交通通行、道路照明、电力运行、管线安全等规范要求。
规定要求核对
-/
def check_b254d3e25eaa_16 : Rule := ⟨.provisions, "城市道路绿化", "符合", "交通通行、道路照明、电力运行、管线安全等规范要求", []⟩
theorem rule_b254d3e25eaa_16 (e : Evidence) :
    review check_b254d3e25eaa_16 e = .unmet ↔ gap check_b254d3e25eaa_16 e :=
  gap_iff check_b254d3e25eaa_16 e
example : tests check_b254d3e25eaa_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第七条（节选）　海绵城市专项规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_0201aaa4c06d_7 : Rule := ⟨.planning, "海绵城市专项规划", "遵循", "国土空间总体规划", []⟩
theorem rule_0201aaa4c06d_7 (e : Evidence) :
    review check_0201aaa4c06d_7 e = .unmet ↔ gap check_0201aaa4c06d_7 e :=
  gap_iff check_0201aaa4c06d_7 e
example : tests check_0201aaa4c06d_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第十一条（节选）　水库生态环境保护总体方案应当遵循国土空间总体规划，
规划方案核对
-/
def check_1f6e60c8bd0c_11 : Rule := ⟨.planning, "水库生态环境保护总体方案", "遵循", "国土空间总体规划", []⟩
theorem rule_1f6e60c8bd0c_11 (e : Evidence) :
    review check_1f6e60c8bd0c_11 e = .unmet ↔ gap check_1f6e60c8bd0c_11 e :=
  gap_iff check_1f6e60c8bd0c_11 e
example : tests check_1f6e60c8bd0c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第十三条（节选）　水库水质应当符合国家规定的标准。
标准规范核对
-/
def check_1f6e60c8bd0c_13 : Rule := ⟨.technical, "水库水质", "符合", "国家规定的标准", []⟩
theorem rule_1f6e60c8bd0c_13 (e : Evidence) :
    review check_1f6e60c8bd0c_13 e = .unmet ↔ gap check_1f6e60c8bd0c_13 e :=
  gap_iff check_1f6e60c8bd0c_13 e
example : tests check_1f6e60c8bd0c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第二十一条（节选）　在水库水质保护范围使用化肥、农药应当遵守国家和自治区的有关规定。
规定要求核对
-/
def check_1f6e60c8bd0c_21 : Rule := ⟨.provisions, "在水库水质保护范围使用化肥、农药", "遵守", "国家和自治区的有关规定", []⟩
theorem rule_1f6e60c8bd0c_21 (e : Evidence) :
    review check_1f6e60c8bd0c_21 e = .unmet ↔ gap check_1f6e60c8bd0c_21 e :=
  gap_iff check_1f6e60c8bd0c_21 e
example : tests check_1f6e60c8bd0c_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三条（节选）　芒果产业发展应当遵循政府引导、市场主导、品牌引领、科技支撑、绿色发展的原则，
并列原则核对
-/
def check_ce0ed6dd129c_3 : Rule := ⟨.principles, "芒果产业发展", "遵循", "政府引导", ["市场主导", "品牌引领", "科技支撑", "绿色发展"]⟩
theorem rule_ce0ed6dd129c_3 (e : Evidence) :
    review check_ce0ed6dd129c_3 e = .unmet ↔ gap check_ce0ed6dd129c_3 e :=
  gap_iff check_ce0ed6dd129c_3 e
example : tests check_ce0ed6dd129c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十八条（节选）　芒果在包装、保鲜、贮藏、运输和加工中所使用的保鲜剂、防腐剂、添加剂、包装材料等，应当符合国家有关强制性标准以及其他质量安全规定；
规定要求核对
-/
def check_ce0ed6dd129c_18 : Rule := ⟨.provisions, "芒果在包装、保鲜、贮藏、运输和加工中所使用的保鲜剂、防腐剂、添加剂、包装材料等，", "符合", "国家有关强制性标准以及其他质量安全规定", []⟩
theorem rule_ce0ed6dd129c_18 (e : Evidence) :
    review check_ce0ed6dd129c_18 e = .unmet ↔ gap check_ce0ed6dd129c_18 e :=
  gap_iff check_ce0ed6dd129c_18 e
example : tests check_ce0ed6dd129c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
