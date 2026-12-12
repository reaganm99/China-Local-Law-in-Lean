import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第四条（节选）　停车场的规划、建设、使用和管理应当遵循政府主导、统筹规划、社会共治、高效便民的原则。
并列原则核对
-/
def check_c885bab9d078_4 : Rule := ⟨.principles, "停车场的规划、建设、使用和管理", "遵循", "政府主导", ["统筹规划", "社会共治", "高效便民"]⟩
theorem rule_c885bab9d078_4 (e : Evidence) :
    review check_c885bab9d078_4 e = .unmet ↔ gap check_c885bab9d078_4 e :=
  gap_iff check_c885bab9d078_4 e
example : tests check_c885bab9d078_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第十九条（节选）　城市防洪排涝工程设施建设项目的设计、建设应当符合国家、省相关技术标准和规范的要求。
规定要求核对
-/
def check_1d6a08926a99_19 : Rule := ⟨.provisions, "城市防洪排涝工程设施建设项目的设计、建设", "符合", "国家、省相关技术标准和规范的要求", []⟩
theorem rule_1d6a08926a99_19 (e : Evidence) :
    review check_1d6a08926a99_19 e = .unmet ↔ gap check_1d6a08926a99_19 e :=
  gap_iff check_1d6a08926a99_19 e
example : tests check_1d6a08926a99_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十八条（节选）　廊桥的维护、修缮和使用应当符合国家、省技术规范要求。
规定要求核对
-/
def check_9abaa1212eef_18 : Rule := ⟨.provisions, "廊桥的维护、修缮和使用", "符合", "国家、省技术规范要求", []⟩
theorem rule_9abaa1212eef_18 (e : Evidence) :
    review check_9abaa1212eef_18 e = .unmet ↔ gap check_9abaa1212eef_18 e :=
  gap_iff check_9abaa1212eef_18 e
example : tests check_9abaa1212eef_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三条（节选）　建瓯历史文化名城保护应当遵循科学规划、严格保护、合理利用、协调发展、属地管理的原则，
并列原则核对
-/
def check_9db674fea313_3 : Rule := ⟨.principles, "建瓯历史文化名城保护", "遵循", "科学规划", ["严格保护", "合理利用", "协调发展", "属地管理"]⟩
theorem rule_9db674fea313_3 (e : Evidence) :
    review check_9db674fea313_3 e = .unmet ↔ gap check_9db674fea313_3 e :=
  gap_iff check_9db674fea313_3 e
example : tests check_9db674fea313_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第四条（节选）　户外广告设施和招牌设置应当遵循统筹规划、安全规范、文明美观、节能环保、绿色发展的原则。
并列原则核对
-/
def check_2d0f699c5cce_4 : Rule := ⟨.principles, "户外广告设施和招牌设置", "遵循", "统筹规划", ["安全规范", "文明美观", "节能环保", "绿色发展"]⟩
theorem rule_2d0f699c5cce_4 (e : Evidence) :
    review check_2d0f699c5cce_4 e = .unmet ↔ gap check_2d0f699c5cce_4 e :=
  gap_iff check_2d0f699c5cce_4 e
example : tests check_2d0f699c5cce_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第十二条（节选）　设置户外广告设施和招牌应当遵守法律、法规和相关规划、技术规范，
标准规范核对
-/
def check_2d0f699c5cce_12 : Rule := ⟨.technical, "设置户外广告设施和招牌", "遵守", "法律、法规和相关规划、技术规范", []⟩
theorem rule_2d0f699c5cce_12 (e : Evidence) :
    review check_2d0f699c5cce_12 e = .unmet ↔ gap check_2d0f699c5cce_12 e :=
  gap_iff check_2d0f699c5cce_12 e
example : tests check_2d0f699c5cce_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第二十四条（节选）　户外广告设施和招牌的设计、施工和维护保养，应当符合户外广告设施和招牌设置技术规范。
标准规范核对
-/
def check_2d0f699c5cce_24 : Rule := ⟨.technical, "户外广告设施和招牌的设计、施工和维护保养，", "符合", "户外广告设施和招牌设置技术规范", []⟩
theorem rule_2d0f699c5cce_24 (e : Evidence) :
    review check_2d0f699c5cce_24 e = .unmet ↔ gap check_2d0f699c5cce_24 e :=
  gap_iff check_2d0f699c5cce_24 e
example : tests check_2d0f699c5cce_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第九条（节选）　海绵城市规划、设计、建设应当符合国家、省相关技术标准和规范的要求。
规定要求核对
-/
def check_fe51e9f285c0_9 : Rule := ⟨.provisions, "海绵城市规划、设计、建设", "符合", "国家、省相关技术标准和规范的要求", []⟩
theorem rule_fe51e9f285c0_9 (e : Evidence) :
    review check_fe51e9f285c0_9 e = .unmet ↔ gap check_fe51e9f285c0_9 e :=
  gap_iff check_fe51e9f285c0_9 e
example : tests check_fe51e9f285c0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第四条（节选）　革命旧址保护利用应当遵循科学规划、分类管理、有效保护、合理利用的原则，
并列原则核对
-/
def check_d39b0398f916_4 : Rule := ⟨.principles, "革命旧址保护利用", "遵循", "科学规划", ["分类管理", "有效保护", "合理利用"]⟩
theorem rule_d39b0398f916_4 (e : Evidence) :
    review check_d39b0398f916_4 e = .unmet ↔ gap check_d39b0398f916_4 e :=
  gap_iff check_d39b0398f916_4 e
example : tests check_d39b0398f916_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十一条（节选）　对革命旧址实施保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程的，应当遵循不改变原状、最小干预的原则，
并列原则核对
-/
def check_d39b0398f916_21 : Rule := ⟨.principles, "对革命旧址实施保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程的，", "遵循", "不改变原状", ["最小干预"]⟩
theorem rule_d39b0398f916_21 (e : Evidence) :
    review check_d39b0398f916_21 e = .unmet ↔ gap check_d39b0398f916_21 e :=
  gap_iff check_d39b0398f916_21 e
example : tests check_d39b0398f916_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第三条（节选）　饮用水水源保护，应当坚持科学规划、保护优先、综合治理、确保安全的原则，
并列原则核对
-/
def check_a11bec652210_3 : Rule := ⟨.principles, "饮用水水源保护，", "坚持", "科学规划", ["保护优先", "综合治理", "确保安全"]⟩
theorem rule_a11bec652210_3 (e : Evidence) :
    review check_a11bec652210_3 e = .unmet ↔ gap check_a11bec652210_3 e :=
  gap_iff check_a11bec652210_3 e
example : tests check_a11bec652210_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
