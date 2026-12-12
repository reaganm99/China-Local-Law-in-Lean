import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第二十八条（节选）　引进投资项目应当符合产业政策、规划布局、生态环境保护、安全生产等要求，
规定要求核对
-/
def check_ec73b1adfc24_28 : Rule := ⟨.provisions, "引进投资项目", "符合", "产业政策、规划布局、生态环境保护、安全生产等要求", []⟩
theorem rule_ec73b1adfc24_28 (e : Evidence) :
    review check_ec73b1adfc24_28 e = .unmet ↔ gap check_ec73b1adfc24_28 e :=
  gap_iff check_ec73b1adfc24_28 e
example : tests check_ec73b1adfc24_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十三条（节选）　开发利用城市公共绿地地下空间的，应当符合建设规范，
标准规范核对
-/
def check_2022ca70e534_23 : Rule := ⟨.technical, "开发利用城市公共绿地地下空间的，", "符合", "建设规范", []⟩
theorem rule_2022ca70e534_23 (e : Evidence) :
    review check_2022ca70e534_23 e = .unmet ↔ gap check_2022ca70e534_23 e :=
  gap_iff check_2022ca70e534_23 e
example : tests check_2022ca70e534_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二条（节选）　风景名胜区与自然保护区、国家森林公园重合的区域，还应当遵守自然保护区、国家森林公园的相关规定。
规定要求核对
-/
def check_8682d7e20e7c_2 : Rule := ⟨.provisions, "风景名胜区与自然保护区、国家森林公园重合的区域，还", "遵守", "自然保护区、国家森林公园的相关规定", []⟩
theorem rule_8682d7e20e7c_2 (e : Evidence) :
    review check_8682d7e20e7c_2 e = .unmet ↔ gap check_8682d7e20e7c_2 e :=
  gap_iff check_8682d7e20e7c_2 e
example : tests check_8682d7e20e7c_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二十三条（节选）　一级保护区外的建筑物和构筑物的建设，应当遵守风景名胜区规划，
规划方案核对
-/
def check_8682d7e20e7c_23 : Rule := ⟨.planning, "一级保护区外的建筑物和构筑物的建设，", "遵守", "风景名胜区规划", []⟩
theorem rule_8682d7e20e7c_23 (e : Evidence) :
    review check_8682d7e20e7c_23 e = .unmet ↔ gap check_8682d7e20e7c_23 e :=
  gap_iff check_8682d7e20e7c_23 e
example : tests check_8682d7e20e7c_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二十四条（节选）　风景名胜区内土地、森林、林木等自然资源的利用和处分，应当遵守风景名胜区规划及管理制度。
规定要求核对
-/
def check_8682d7e20e7c_24 : Rule := ⟨.provisions, "风景名胜区内土地、森林、林木等自然资源的利用和处分，", "遵守", "风景名胜区规划及管理制度", []⟩
theorem rule_8682d7e20e7c_24 (e : Evidence) :
    review check_8682d7e20e7c_24 e = .unmet ↔ gap check_8682d7e20e7c_24 e :=
  gap_iff check_8682d7e20e7c_24 e
example : tests check_8682d7e20e7c_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三条（节选）　织金古城的保护和管理应当遵循科学规划、保护优先、合理利用、统一管理的原则，
并列原则核对
-/
def check_3ce9f09745cc_3 : Rule := ⟨.principles, "织金古城的保护和管理", "遵循", "科学规划", ["保护优先", "合理利用", "统一管理"]⟩
theorem rule_3ce9f09745cc_3 (e : Evidence) :
    review check_3ce9f09745cc_3 e = .unmet ↔ gap check_3ce9f09745cc_3 e :=
  gap_iff check_3ce9f09745cc_3 e
example : tests check_3ce9f09745cc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第九条（节选）　织金古城内的各类建设活动，应当符合织金古城保护规划和控制性详细规划要求，
规划方案核对
-/
def check_3ce9f09745cc_9 : Rule := ⟨.planning, "织金古城内的各类建设活动，", "符合", "织金古城保护规划和控制性详细规划要求", []⟩
theorem rule_3ce9f09745cc_9 (e : Evidence) :
    review check_3ce9f09745cc_9 e = .unmet ↔ gap check_3ce9f09745cc_9 e :=
  gap_iff check_3ce9f09745cc_9 e
example : tests check_3ce9f09745cc_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第三条（节选）　景区的规划、保护、管理和利用等活动，应当遵循生态优先、绿色发展、科学规划、统一管理、永续利用和区域协作的原则。
并列原则核对
-/
def check_cf28c853c3ef_3 : Rule := ⟨.principles, "景区的规划、保护、管理和利用等活动，", "遵循", "生态优先", ["绿色发展", "科学规划", "统一管理", "永续利用和区域协作"]⟩
theorem rule_cf28c853c3ef_3 (e : Evidence) :
    review check_cf28c853c3ef_3 e = .unmet ↔ gap check_cf28c853c3ef_3 e :=
  gap_iff check_cf28c853c3ef_3 e
example : tests check_cf28c853c3ef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、保护优先、综合治理、确保安全、节约用水的原则。
并列原则核对
-/
def check_c65d18a93cf7_3 : Rule := ⟨.principles, "饮用水水源保护", "遵循", "科学规划", ["保护优先", "综合治理", "确保安全", "节约用水"]⟩
theorem rule_c65d18a93cf7_3 (e : Evidence) :
    review check_c65d18a93cf7_3 e = .unmet ↔ gap check_c65d18a93cf7_3 e :=
  gap_iff check_c65d18a93cf7_3 e
example : tests check_c65d18a93cf7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第二十条（节选）　饮用水水源水质应当符合国家标准。
标准规范核对
-/
def check_c65d18a93cf7_20 : Rule := ⟨.technical, "饮用水水源水质", "符合", "国家标准", []⟩
theorem rule_c65d18a93cf7_20 (e : Evidence) :
    review check_c65d18a93cf7_20 e = .unmet ↔ gap check_c65d18a93cf7_20 e :=
  gap_iff check_c65d18a93cf7_20 e
example : tests check_c65d18a93cf7_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
