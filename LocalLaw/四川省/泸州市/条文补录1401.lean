import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十九条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_27c17fb32b75_79 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_27c17fb32b75_79 (e : Evidence) :
    review check_27c17fb32b75_79 e = .unmet ↔ gap check_27c17fb32b75_79 e :=
  gap_iff check_27c17fb32b75_79 e
example : tests check_27c17fb32b75_79 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十二条（节选）　建（构）筑物外立面安装的空调外箱、信箱、牛奶箱、遮阳（雨）棚等各类吊装物应当符合市容标准，
标准规范核对
-/
def check_e4c724de63d9_12 : Rule := ⟨.technical, "建（构）筑物外立面安装的空调外箱、信箱、牛奶箱、遮阳（雨）棚等各类吊装物", "符合", "市容标准", []⟩
theorem rule_e4c724de63d9_12 (e : Evidence) :
    review check_e4c724de63d9_12 e = .unmet ↔ gap check_e4c724de63d9_12 e :=
  gap_iff check_e4c724de63d9_12 e
example : tests check_e4c724de63d9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十五条（节选）　单位和个人设置的名称、字号、标志等招牌，应当符合有关法律法规的规定、市容标准和技术规范，
标准规范核对
-/
def check_e4c724de63d9_25 : Rule := ⟨.technical, "单位和个人设置的名称、字号、标志等招牌，", "符合", "有关法律法规的规定、市容标准和技术规范", []⟩
theorem rule_e4c724de63d9_25 (e : Evidence) :
    review check_e4c724de63d9_25 e = .unmet ↔ gap check_e4c724de63d9_25 e :=
  gap_iff check_e4c724de63d9_25 e
example : tests check_e4c724de63d9_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十四条（节选）　建筑垃圾消纳场的设置应当符合城乡规划、市容和环境卫生管理专项规划。
规划方案核对
-/
def check_e4c724de63d9_34 : Rule := ⟨.planning, "建筑垃圾消纳场的设置", "符合", "城乡规划、市容和环境卫生管理专项规划", []⟩
theorem rule_e4c724de63d9_34 (e : Evidence) :
    review check_e4c724de63d9_34 e = .unmet ↔ gap check_e4c724de63d9_34 e :=
  gap_iff check_e4c724de63d9_34 e
example : tests check_e4c724de63d9_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十二条（节选）　新建、改建、扩建文化旅游项目、公共文化设施和旅游基础设施，应当符合文化旅游发展规划和生态环境分区管控要求，
规定要求核对
-/
def check_7794bf47bbd3_12 : Rule := ⟨.provisions, "新建、改建、扩建文化旅游项目、公共文化设施和旅游基础设施，", "符合", "文化旅游发展规划和生态环境分区管控要求", []⟩
theorem rule_7794bf47bbd3_12 (e : Evidence) :
    review check_7794bf47bbd3_12 e = .unmet ↔ gap check_7794bf47bbd3_12 e :=
  gap_iff check_7794bf47bbd3_12 e
example : tests check_7794bf47bbd3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第三条（节选）　物业管理应当遵循公开、公平、公正、诚信的原则，
并列原则核对
-/
def check_a28ed77b1bf1_3 : Rule := ⟨.principles, "物业管理", "遵循", "公开", ["公平", "公正", "诚信"]⟩
theorem rule_a28ed77b1bf1_3 (e : Evidence) :
    review check_a28ed77b1bf1_3 e = .unmet ↔ gap check_a28ed77b1bf1_3 e :=
  gap_iff check_a28ed77b1bf1_3 e
example : tests check_a28ed77b1bf1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
