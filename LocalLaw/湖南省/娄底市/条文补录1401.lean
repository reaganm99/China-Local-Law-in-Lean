import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第三条（节选）　农村住房建设管理应当坚持规划先行、先批后建、一户一宅、适度集中的原则，
并列原则核对
-/
def check_a48e59a5e5f7_3 : Rule := ⟨.principles, "农村住房建设管理", "坚持", "规划先行", ["先批后建", "一户一宅", "适度集中"]⟩
theorem rule_a48e59a5e5f7_3 (e : Evidence) :
    review check_a48e59a5e5f7_3 e = .unmet ↔ gap check_a48e59a5e5f7_3 e :=
  gap_iff check_a48e59a5e5f7_3 e
example : tests check_a48e59a5e5f7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第三条（节选）　森林公园的建设和管理应当遵循科学规划、严格保护、统一管理、合理利用、协调发展的原则。
并列原则核对
-/
def check_61a10b6a14ea_3 : Rule := ⟨.principles, "森林公园的建设和管理", "遵循", "科学规划", ["严格保护", "统一管理", "合理利用", "协调发展"]⟩
theorem rule_61a10b6a14ea_3 (e : Evidence) :
    review check_61a10b6a14ea_3 e = .unmet ↔ gap check_61a10b6a14ea_3 e :=
  gap_iff check_61a10b6a14ea_3 e
example : tests check_61a10b6a14ea_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十七条（节选）　森林公园内的单位、居民、经营者和游客应当遵守森林公园的各项管理规定，
规定要求核对
-/
def check_61a10b6a14ea_27 : Rule := ⟨.provisions, "森林公园内的单位、居民、经营者和游客", "遵守", "森林公园的各项管理规定", []⟩
theorem rule_61a10b6a14ea_27 (e : Evidence) :
    review check_61a10b6a14ea_27 e = .unmet ↔ gap check_61a10b6a14ea_27 e :=
  gap_iff check_61a10b6a14ea_27 e
example : tests check_61a10b6a14ea_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第五条（节选）　户外广告和招牌使用的图像、语言文字、计量单位等应当符合国家有关规定。
规定要求核对
-/
def check_e8a57e1c866d_5 : Rule := ⟨.provisions, "户外广告和招牌使用的图像、语言文字、计量单位等", "符合", "国家有关规定", []⟩
theorem rule_e8a57e1c866d_5 (e : Evidence) :
    review check_e8a57e1c866d_5 e = .unmet ↔ gap check_e8a57e1c866d_5 e :=
  gap_iff check_e8a57e1c866d_5 e
example : tests check_e8a57e1c866d_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第六条（节选）　设置户外广告，还应当符合户外广告设置专项规划。
规划方案核对
-/
def check_e8a57e1c866d_6 : Rule := ⟨.planning, "设置户外广告，还", "符合", "户外广告设置专项规划", []⟩
theorem rule_e8a57e1c866d_6 (e : Evidence) :
    review check_e8a57e1c866d_6 e = .unmet ↔ gap check_e8a57e1c866d_6 e :=
  gap_iff check_e8a57e1c866d_6 e
example : tests check_e8a57e1c866d_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十五条（节选）　湄江风景名胜区外围保护地带的建设项目应当符合景区规划，
规划方案核对
-/
def check_b65071f4cc50_15 : Rule := ⟨.planning, "湄江风景名胜区外围保护地带的建设项目", "符合", "景区规划", []⟩
theorem rule_b65071f4cc50_15 (e : Evidence) :
    review check_b65071f4cc50_15 e = .unmet ↔ gap check_b65071f4cc50_15 e :=
  gap_iff check_b65071f4cc50_15 e
example : tests check_b65071f4cc50_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文节选
第四条（节选）　充电设施的建设应当符合国家和行业技术标准，
标准规范核对
-/
def check_45a106cf7647_4 : Rule := ⟨.technical, "充电设施的建设", "符合", "国家和行业技术标准", []⟩
theorem rule_45a106cf7647_4 (e : Evidence) :
    review check_45a106cf7647_4 e = .unmet ↔ gap check_45a106cf7647_4 e :=
  gap_iff check_45a106cf7647_4 e
example : tests check_45a106cf7647_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
