import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十一条（节选）　农村人居环境治理基础设施建设项目应当符合国家、省有关标准和技术规范。
标准规范核对
-/
def check_1b4b68a579c9_11 : Rule := ⟨.technical, "农村人居环境治理基础设施建设项目", "符合", "国家、省有关标准和技术规范", []⟩
theorem rule_1b4b68a579c9_11 (e : Evidence) :
    review check_1b4b68a579c9_11 e = .unmet ↔ gap check_1b4b68a579c9_11 e :=
  gap_iff check_1b4b68a579c9_11 e
example : tests check_1b4b68a579c9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第三十三条（节选）　新建、改建、扩建的农村污水集中处理设施，应当符合国家和省有关规定，
规定要求核对
-/
def check_1b4b68a579c9_33 : Rule := ⟨.provisions, "新建、改建、扩建的农村污水集中处理设施，", "符合", "国家和省有关规定", []⟩
theorem rule_1b4b68a579c9_33 (e : Evidence) :
    review check_1b4b68a579c9_33 e = .unmet ↔ gap check_1b4b68a579c9_33 e :=
  gap_iff check_1b4b68a579c9_33 e
example : tests check_1b4b68a579c9_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第四条（节选）　城市供水应当遵循统一规划、科学管理、保障供应、确保安全的原则，
并列原则核对
-/
def check_7c72b167ed04_4 : Rule := ⟨.principles, "城市供水", "遵循", "统一规划", ["科学管理", "保障供应", "确保安全"]⟩
theorem rule_7c72b167ed04_4 (e : Evidence) :
    review check_7c72b167ed04_4 e = .unmet ↔ gap check_7c72b167ed04_4 e :=
  gap_iff check_7c72b167ed04_4 e
example : tests check_7c72b167ed04_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第五条（节选）　城市照明规划应当遵循统一规划、设计科学、节能环保、主题鲜明的原则。
并列原则核对
-/
def check_d2c355d8f302_5 : Rule := ⟨.principles, "城市照明规划", "遵循", "统一规划", ["设计科学", "节能环保", "主题鲜明"]⟩
theorem rule_d2c355d8f302_5 (e : Evidence) :
    review check_d2c355d8f302_5 e = .unmet ↔ gap check_d2c355d8f302_5 e :=
  gap_iff check_d2c355d8f302_5 e
example : tests check_d2c355d8f302_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第六条（节选）　建筑外立面维护管理责任人的确定，应当遵循谁所有谁负责、谁使用谁负责、谁管理谁负责的原则。
并列原则核对
-/
def check_d2c355d8f302_6 : Rule := ⟨.principles, "建筑外立面维护管理责任人的确定，", "遵循", "谁所有谁负责", ["谁使用谁负责", "谁管理谁负责"]⟩
theorem rule_d2c355d8f302_6 (e : Evidence) :
    review check_d2c355d8f302_6 e = .unmet ↔ gap check_d2c355d8f302_6 e :=
  gap_iff check_d2c355d8f302_6 e
example : tests check_d2c355d8f302_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第四条（节选）　户外广告和招牌设置应当遵循统筹规划、安全规范、节能环保、文明美观的原则。
并列原则核对
-/
def check_966d6c2c0b57_4 : Rule := ⟨.principles, "户外广告和招牌设置", "遵循", "统筹规划", ["安全规范", "节能环保", "文明美观"]⟩
theorem rule_966d6c2c0b57_4 (e : Evidence) :
    review check_966d6c2c0b57_4 e = .unmet ↔ gap check_966d6c2c0b57_4 e :=
  gap_iff check_966d6c2c0b57_4 e
example : tests check_966d6c2c0b57_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第七条（节选）　环境卫生责任区的划分和责任人（以下简称责任区、责任人）的确定，应当遵循谁所有谁负责、谁使用谁负责、谁管理谁负责的原则。
并列原则核对
-/
def check_042c20f82110_7 : Rule := ⟨.principles, "环境卫生责任区的划分和责任人（以下简称责任区、责任人）的确定，", "遵循", "谁所有谁负责", ["谁使用谁负责", "谁管理谁负责"]⟩
theorem rule_042c20f82110_7 (e : Evidence) :
    review check_042c20f82110_7 e = .unmet ↔ gap check_042c20f82110_7 e :=
  gap_iff check_042c20f82110_7 e
example : tests check_042c20f82110_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第十条（节选）　建设项目的绿化用地指标，应当符合城市绿地系统规划规定的城市绿地率控制要求，
规定要求核对
-/
def check_a3f9aa505df8_10 : Rule := ⟨.provisions, "建设项目的绿化用地指标，", "符合", "城市绿地系统规划规定的城市绿地率控制要求", []⟩
theorem rule_a3f9aa505df8_10 (e : Evidence) :
    review check_a3f9aa505df8_10 e = .unmet ↔ gap check_a3f9aa505df8_10 e :=
  gap_iff check_a3f9aa505df8_10 e
example : tests check_a3f9aa505df8_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第七条（节选）　室外公共体育设施配备应当符合国家强制性标准，
标准规范核对
-/
def check_c542d4b2f023_7 : Rule := ⟨.technical, "室外公共体育设施配备", "符合", "国家强制性标准", []⟩
theorem rule_c542d4b2f023_7 (e : Evidence) :
    review check_c542d4b2f023_7 e = .unmet ↔ gap check_c542d4b2f023_7 e :=
  gap_iff check_c542d4b2f023_7 e
example : tests check_c542d4b2f023_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第五条（节选）　市政设施建设应当遵循统筹规划、合理布局、协调发展、高效便民的原则。
并列原则核对
-/
def check_d42ab9f75bbe_5 : Rule := ⟨.principles, "市政设施建设", "遵循", "统筹规划", ["合理布局", "协调发展", "高效便民"]⟩
theorem rule_d42ab9f75bbe_5 (e : Evidence) :
    review check_d42ab9f75bbe_5 e = .unmet ↔ gap check_d42ab9f75bbe_5 e :=
  gap_iff check_d42ab9f75bbe_5 e
example : tests check_d42ab9f75bbe_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第三条（节选）　浑江流域水环境保护应当遵循生态优先、绿色发展、源头控制、系统治理、多元共治、损害担责的原则。
并列原则核对
-/
def check_d69535dbb2d1_3 : Rule := ⟨.principles, "浑江流域水环境保护", "遵循", "生态优先", ["绿色发展", "源头控制", "系统治理", "多元共治", "损害担责"]⟩
theorem rule_d69535dbb2d1_3 (e : Evidence) :
    review check_d69535dbb2d1_3 e = .unmet ↔ gap check_d69535dbb2d1_3 e :=
  gap_iff check_d69535dbb2d1_3 e
example : tests check_d69535dbb2d1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十七条（节选）　建立生态补偿机制，应当遵循谁开发谁保护、谁受益谁补偿的原则。
并列原则核对
-/
def check_5aec7c0eed10_17 : Rule := ⟨.principles, "建立生态补偿机制，", "遵循", "谁开发谁保护", ["谁受益谁补偿"]⟩
theorem rule_5aec7c0eed10_17 (e : Evidence) :
    review check_5aec7c0eed10_17 e = .unmet ↔ gap check_5aec7c0eed10_17 e :=
  gap_iff check_5aec7c0eed10_17 e
example : tests check_5aec7c0eed10_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第三条（节选）　西北岔水库饮用水水源保护和管理，应当遵循统一规划、保护优先、综合防治、保障安全的原则。
并列原则核对
-/
def check_4c3cfbd4396d_3 : Rule := ⟨.principles, "西北岔水库饮用水水源保护和管理，", "遵循", "统一规划", ["保护优先", "综合防治", "保障安全"]⟩
theorem rule_4c3cfbd4396d_3 (e : Evidence) :
    review check_4c3cfbd4396d_3 e = .unmet ↔ gap check_4c3cfbd4396d_3 e :=
  gap_iff check_4c3cfbd4396d_3 e
example : tests check_4c3cfbd4396d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第十条（节选）　水源一级保护区的水质标准应当符合国家规定的地表水环境质量标准Ⅱ类标准。
标准规范核对
-/
def check_4c3cfbd4396d_10 : Rule := ⟨.technical, "水源一级保护区的水质标准", "符合", "国家规定的地表水环境质量标准Ⅱ类标准", []⟩
theorem rule_4c3cfbd4396d_10 (e : Evidence) :
    review check_4c3cfbd4396d_10 e = .unmet ↔ gap check_4c3cfbd4396d_10 e :=
  gap_iff check_4c3cfbd4396d_10 e
example : tests check_4c3cfbd4396d_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第四条（节选）　餐厨垃圾管理应当遵循政府推动、统一收运、集中处理的原则。
并列原则核对
-/
def check_807655db570e_4 : Rule := ⟨.principles, "餐厨垃圾管理", "遵循", "政府推动", ["统一收运", "集中处理"]⟩
theorem rule_807655db570e_4 (e : Evidence) :
    review check_807655db570e_4 e = .unmet ↔ gap check_807655db570e_4 e :=
  gap_iff check_807655db570e_4 e
example : tests check_807655db570e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
