import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第三条（节选）　中小学校、幼儿园的规划建设，应当坚持政府主导、科学规划、合理布局、统筹建设、重点保障的原则，
并列原则核对
-/
def check_7629b2acbbe3_3 : Rule := ⟨.principles, "中小学校、幼儿园的规划建设，", "坚持", "政府主导", ["科学规划", "合理布局", "统筹建设", "重点保障"]⟩
theorem rule_7629b2acbbe3_3 (e : Evidence) :
    review check_7629b2acbbe3_3 e = .unmet ↔ gap check_7629b2acbbe3_3 e :=
  gap_iff check_7629b2acbbe3_3 e
example : tests check_7629b2acbbe3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十六条（节选）　农村人居环境治理基础设施建设应当符合国家和省有关标准和技术规范。
标准规范核对
-/
def check_3599a8bb4526_16 : Rule := ⟨.technical, "农村人居环境治理基础设施建设", "符合", "国家和省有关标准和技术规范", []⟩
theorem rule_3599a8bb4526_16 (e : Evidence) :
    review check_3599a8bb4526_16 e = .unmet ↔ gap check_3599a8bb4526_16 e :=
  gap_iff check_3599a8bb4526_16 e
example : tests check_3599a8bb4526_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十一条（节选）　新建、改建、扩建的农村污水集中处理设施，应当符合国家和省有关规定，
规定要求核对
-/
def check_3599a8bb4526_41 : Rule := ⟨.provisions, "新建、改建、扩建的农村污水集中处理设施，", "符合", "国家和省有关规定", []⟩
theorem rule_3599a8bb4526_41 (e : Evidence) :
    review check_3599a8bb4526_41 e = .unmet ↔ gap check_3599a8bb4526_41 e :=
  gap_iff check_3599a8bb4526_41 e
example : tests check_3599a8bb4526_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第七条（节选）　漳平市人民政府及其相关部门编制国土空间规划、矿产资源规划和旅游发展规划等，涉及遗址保护范围和建设控制地带的，应当符合奇和洞遗址保护规划，
规划方案核对
-/
def check_dc40a8f26159_7 : Rule := ⟨.planning, "漳平市人民政府及其相关部门编制国土空间规划、矿产资源规划和旅游发展规划等，涉及遗址保护范围和建设控制地带的，", "符合", "奇和洞遗址保护规划", []⟩
theorem rule_dc40a8f26159_7 (e : Evidence) :
    review check_dc40a8f26159_7 e = .unmet ↔ gap check_dc40a8f26159_7 e :=
  gap_iff check_dc40a8f26159_7 e
example : tests check_dc40a8f26159_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十七条（节选）　奇和洞遗址的展示与合理利用应当符合奇和洞遗址保护规划，
规划方案核对
-/
def check_dc40a8f26159_17 : Rule := ⟨.planning, "奇和洞遗址的展示与合理利用", "符合", "奇和洞遗址保护规划", []⟩
theorem rule_dc40a8f26159_17 (e : Evidence) :
    review check_dc40a8f26159_17 e = .unmet ↔ gap check_dc40a8f26159_17 e :=
  gap_iff check_dc40a8f26159_17 e
example : tests check_dc40a8f26159_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第三条（节选）　设置户外广告和招牌应当遵循统筹规划、合理布局、安全美观、节能环保的原则，
并列原则核对
-/
def check_3da722b0da77_3 : Rule := ⟨.principles, "设置户外广告和招牌", "遵循", "统筹规划", ["合理布局", "安全美观", "节能环保"]⟩
theorem rule_3da722b0da77_3 (e : Evidence) :
    review check_3da722b0da77_3 e = .unmet ↔ gap check_3da722b0da77_3 e :=
  gap_iff check_3da722b0da77_3 e
example : tests check_3da722b0da77_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第八条（节选）　户外广告设置专项规划应当符合国土空间规划和城市容貌标准，
标准规范核对
-/
def check_3da722b0da77_8 : Rule := ⟨.technical, "户外广告设置专项规划", "符合", "国土空间规划和城市容貌标准", []⟩
theorem rule_3da722b0da77_8 (e : Evidence) :
    review check_3da722b0da77_8 e = .unmet ↔ gap check_3da722b0da77_8 e :=
  gap_iff check_3da722b0da77_8 e
example : tests check_3da722b0da77_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第三条（节选）　电动自行车管理应当遵循依法规范、方便群众、源头管理、协同共治、保障安全的原则。
并列原则核对
-/
def check_0d4b833aeb67_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "依法规范", ["方便群众", "源头管理", "协同共治", "保障安全"]⟩
theorem rule_0d4b833aeb67_3 (e : Evidence) :
    review check_0d4b833aeb67_3 e = .unmet ↔ gap check_0d4b833aeb67_3 e :=
  gap_iff check_0d4b833aeb67_3 e
example : tests check_0d4b833aeb67_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第八条（节选）　电动自行车应当符合强制性国家标准，
标准规范核对
-/
def check_0d4b833aeb67_8 : Rule := ⟨.technical, "电动自行车", "符合", "强制性国家标准", []⟩
theorem rule_0d4b833aeb67_8 (e : Evidence) :
    review check_0d4b833aeb67_8 e = .unmet ↔ gap check_0d4b833aeb67_8 e :=
  gap_iff check_0d4b833aeb67_8 e
example : tests check_0d4b833aeb67_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第三条（节选）　长汀历史文化名城保护应当遵循科学规划、严格保护、合理利用、协调发展的原则，
并列原则核对
-/
def check_2a2e8e301f15_3 : Rule := ⟨.principles, "长汀历史文化名城保护", "遵循", "科学规划", ["严格保护", "合理利用", "协调发展"]⟩
theorem rule_2a2e8e301f15_3 (e : Evidence) :
    review check_2a2e8e301f15_3 e = .unmet ↔ gap check_2a2e8e301f15_3 e :=
  gap_iff check_2a2e8e301f15_3 e
example : tests check_2a2e8e301f15_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第三十六条（节选）　历史城区的产业业态应当符合保护规划的要求。
规划方案核对
-/
def check_2a2e8e301f15_36 : Rule := ⟨.planning, "历史城区的产业业态", "符合", "保护规划的要求", []⟩
theorem rule_2a2e8e301f15_36 (e : Evidence) :
    review check_2a2e8e301f15_36 e = .unmet ↔ gap check_2a2e8e301f15_36 e :=
  gap_iff check_2a2e8e301f15_36 e
example : tests check_2a2e8e301f15_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
