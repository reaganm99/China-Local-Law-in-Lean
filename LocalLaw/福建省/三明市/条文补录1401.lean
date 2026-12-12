import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第七条（节选）　市、三元区人民政府及其相关部门编制土地利用总体规划、城乡规划、矿产资源勘查开发利用规划和旅游发展规划等，涉及遗址保护范围和建设控制地带的，应当符合万寿岩遗址保护规划。
规划方案核对
-/
def check_c289e5bf08d1_7 : Rule := ⟨.planning, "市、三元区人民政府及其相关部门编制土地利用总体规划、城乡规划、矿产资源勘查开发利用规划和旅游发展规划等，涉及遗址保护范围和建设控制地带的，", "符合", "万寿岩遗址保护规划", []⟩
theorem rule_c289e5bf08d1_7 (e : Evidence) :
    review check_c289e5bf08d1_7 e = .unmet ↔ gap check_c289e5bf08d1_7 e :=
  gap_iff check_c289e5bf08d1_7 e
example : tests check_c289e5bf08d1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第十六条（节选）　万寿岩遗址的展示利用应当符合万寿岩遗址保护规划，
规划方案核对
-/
def check_c289e5bf08d1_16 : Rule := ⟨.planning, "万寿岩遗址的展示利用", "符合", "万寿岩遗址保护规划", []⟩
theorem rule_c289e5bf08d1_16 (e : Evidence) :
    review check_c289e5bf08d1_16 e = .unmet ↔ gap check_c289e5bf08d1_16 e :=
  gap_iff check_c289e5bf08d1_16 e
example : tests check_c289e5bf08d1_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第十七条（节选）　万寿岩遗址的旅游开发，应当符合万寿岩遗址保护规划，
规划方案核对
-/
def check_c289e5bf08d1_17 : Rule := ⟨.planning, "万寿岩遗址的旅游开发，", "符合", "万寿岩遗址保护规划", []⟩
theorem rule_c289e5bf08d1_17 (e : Evidence) :
    review check_c289e5bf08d1_17 e = .unmet ↔ gap check_c289e5bf08d1_17 e :=
  gap_iff check_c289e5bf08d1_17 e
example : tests check_c289e5bf08d1_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第十六条（节选）　一般保护区内的建设工程，其选址和布局应当符合山体保护规划，
规划方案核对
-/
def check_ff7e433215ed_16 : Rule := ⟨.planning, "一般保护区内的建设工程，其选址和布局", "符合", "山体保护规划", []⟩
theorem rule_ff7e433215ed_16 (e : Evidence) :
    review check_ff7e433215ed_16 e = .unmet ↔ gap check_ff7e433215ed_16 e :=
  gap_iff check_ff7e433215ed_16 e
example : tests check_ff7e433215ed_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第二十条（节选）　架空管线的设置应当符合城市容貌标准，
标准规范核对
-/
def check_54cd20e80166_20 : Rule := ⟨.technical, "架空管线的设置", "符合", "城市容貌标准", []⟩
theorem rule_54cd20e80166_20 (e : Evidence) :
    review check_54cd20e80166_20 e = .unmet ↔ gap check_54cd20e80166_20 e :=
  gap_iff check_54cd20e80166_20 e
example : tests check_54cd20e80166_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第十五条（节选）　其他装饰装修应当遵守有关法律、法规规定，
规定要求核对
-/
def check_51ba0741494a_15 : Rule := ⟨.provisions, "其他装饰装修", "遵守", "有关法律、法规规定", []⟩
theorem rule_51ba0741494a_15 (e : Evidence) :
    review check_51ba0741494a_15 e = .unmet ↔ gap check_51ba0741494a_15 e :=
  gap_iff check_51ba0741494a_15 e
example : tests check_51ba0741494a_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三条（节选）　名城保护应当遵循科学规划、严格保护、属地管理、分类施策、合理利用的原则。
并列原则核对
-/
def check_f75aaeb10db0_3 : Rule := ⟨.principles, "名城保护", "遵循", "科学规划", ["严格保护", "属地管理", "分类施策", "合理利用"]⟩
theorem rule_f75aaeb10db0_3 (e : Evidence) :
    review check_f75aaeb10db0_3 e = .unmet ↔ gap check_f75aaeb10db0_3 e :=
  gap_iff check_f75aaeb10db0_3 e
example : tests check_f75aaeb10db0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十九条（节选）　海绵城市设施养护和维修，应当符合海绵城市建设工程设施运行与维护标准。
标准规范核对
-/
def check_53a1c2d03c6e_19 : Rule := ⟨.technical, "海绵城市设施养护和维修，", "符合", "海绵城市建设工程设施运行与维护标准", []⟩
theorem rule_53a1c2d03c6e_19 (e : Evidence) :
    review check_53a1c2d03c6e_19 e = .unmet ↔ gap check_53a1c2d03c6e_19 e :=
  gap_iff check_53a1c2d03c6e_19 e
example : tests check_53a1c2d03c6e_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
