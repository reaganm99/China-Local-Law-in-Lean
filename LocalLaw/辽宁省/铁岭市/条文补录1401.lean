import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十条（节选）　城市建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等容貌，应当符合国家、省和本市规定的城市容貌标准。
标准规范核对
-/
def check_833ce8ac83b0_10 : Rule := ⟨.technical, "城市建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等容貌，", "符合", "国家、省和本市规定的城市容貌标准", []⟩
theorem rule_833ce8ac83b0_10 (e : Evidence) :
    review check_833ce8ac83b0_10 e = .unmet ↔ gap check_833ce8ac83b0_10 e :=
  gap_iff check_833ce8ac83b0_10 e
example : tests check_833ce8ac83b0_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十二条（节选）　在城市建成区和实行城市化管理的区域内新建、改建、扩建建筑物、构筑物应当符合城市规划要求，
规划方案核对
-/
def check_833ce8ac83b0_12 : Rule := ⟨.planning, "在城市建成区和实行城市化管理的区域内新建、改建、扩建建筑物、构筑物", "符合", "城市规划要求", []⟩
theorem rule_833ce8ac83b0_12 (e : Evidence) :
    review check_833ce8ac83b0_12 e = .unmet ↔ gap check_833ce8ac83b0_12 e :=
  gap_iff check_833ce8ac83b0_12 e
example : tests check_833ce8ac83b0_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十四条（节选）　设置架空管线应当符合城乡规划和城市容貌标准，
标准规范核对
-/
def check_833ce8ac83b0_14 : Rule := ⟨.technical, "设置架空管线", "符合", "城乡规划和城市容貌标准", []⟩
theorem rule_833ce8ac83b0_14 (e : Evidence) :
    review check_833ce8ac83b0_14 e = .unmet ↔ gap check_833ce8ac83b0_14 e :=
  gap_iff check_833ce8ac83b0_14 e
example : tests check_833ce8ac83b0_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第三条（节选）　机动车停车设施的规划、建设、使用、管理和停车管理工作应当遵循政府主导、市场运作、开放共享、依法治理的原则。
并列原则核对
-/
def check_b2fa615ae99b_3 : Rule := ⟨.principles, "机动车停车设施的规划、建设、使用、管理和停车管理工作", "遵循", "政府主导", ["市场运作", "开放共享", "依法治理"]⟩
theorem rule_b2fa615ae99b_3 (e : Evidence) :
    review check_b2fa615ae99b_3 e = .unmet ↔ gap check_b2fa615ae99b_3 e :=
  gap_iff check_b2fa615ae99b_3 e
example : tests check_b2fa615ae99b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十七条（节选）　从事新能源调查、开发、利用活动的单位和个人，应当遵守有关生态环境保护、安全生产和职业病防治等法律、法规的规定，
规定要求核对
-/
def check_4799a4c8793f_27 : Rule := ⟨.provisions, "从事新能源调查、开发、利用活动的单位和个人，", "遵守", "有关生态环境保护、安全生产和职业病防治等法律、法规的规定", []⟩
theorem rule_4799a4c8793f_27 (e : Evidence) :
    review check_4799a4c8793f_27 e = .unmet ↔ gap check_4799a4c8793f_27 e :=
  gap_iff check_4799a4c8793f_27 e
example : tests check_4799a4c8793f_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十八条（节选）　新能源设施设备应当符合国家安全环保标准，
标准规范核对
-/
def check_4799a4c8793f_28 : Rule := ⟨.technical, "新能源设施设备", "符合", "国家安全环保标准", []⟩
theorem rule_4799a4c8793f_28 (e : Evidence) :
    review check_4799a4c8793f_28 e = .unmet ↔ gap check_4799a4c8793f_28 e :=
  gap_iff check_4799a4c8793f_28 e
example : tests check_4799a4c8793f_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第五条（节选）　企业生产、销售的电动车应当符合国家标准。
标准规范核对
-/
def check_9eb4f95aee79_5 : Rule := ⟨.technical, "企业生产、销售的电动车", "符合", "国家标准", []⟩
theorem rule_9eb4f95aee79_5 (e : Evidence) :
    review check_9eb4f95aee79_5 e = .unmet ↔ gap check_9eb4f95aee79_5 e :=
  gap_iff check_9eb4f95aee79_5 e
example : tests check_9eb4f95aee79_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第十条（节选）　湿地公园的保护、利用、建设和管理，应当符合《辽宁铁岭莲花湖国家湿地公园总体规划》要求。
规定要求核对
-/
def check_09a088c37066_10 : Rule := ⟨.provisions, "湿地公园的保护、利用、建设和管理，", "符合", "《辽宁铁岭莲花湖国家湿地公园总体规划》要求", []⟩
theorem rule_09a088c37066_10 (e : Evidence) :
    review check_09a088c37066_10 e = .unmet ↔ gap check_09a088c37066_10 e :=
  gap_iff check_09a088c37066_10 e
example : tests check_09a088c37066_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
