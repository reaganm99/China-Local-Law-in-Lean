import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第四条（节选）　物业管理应当遵循业主自治、服务规范、政府监管、行业自律的原则。
并列原则核对
-/
def check_59faf37ad97a_4 : Rule := ⟨.principles, "物业管理", "遵循", "业主自治", ["服务规范", "政府监管", "行业自律"]⟩
theorem rule_59faf37ad97a_4 (e : Evidence) :
    review check_59faf37ad97a_4 e = .unmet ↔ gap check_59faf37ad97a_4 e :=
  gap_iff check_59faf37ad97a_4 e
example : tests check_59faf37ad97a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第八条（节选）　公共体育设施的设计和建设应当符合强制性标准和技术规范，
标准规范核对
-/
def check_1d4c3836d242_8 : Rule := ⟨.technical, "公共体育设施的设计和建设", "符合", "强制性标准和技术规范", []⟩
theorem rule_1d4c3836d242_8 (e : Evidence) :
    review check_1d4c3836d242_8 e = .unmet ↔ gap check_1d4c3836d242_8 e :=
  gap_iff check_1d4c3836d242_8 e
example : tests check_1d4c3836d242_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第三十条（节选）　历史建筑的电、气等管线设置应当符合消防安全要求。
规定要求核对
-/
def check_1df13cb0f7ea_30 : Rule := ⟨.provisions, "历史建筑的电、气等管线设置", "符合", "消防安全要求", []⟩
theorem rule_1df13cb0f7ea_30 (e : Evidence) :
    review check_1df13cb0f7ea_30 e = .unmet ↔ gap check_1df13cb0f7ea_30 e :=
  gap_iff check_1df13cb0f7ea_30 e
example : tests check_1df13cb0f7ea_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第八条（节选）　建筑施工噪声排放应当符合噪声排放标准。
标准规范核对
-/
def check_8a2ee72a6d2a_8 : Rule := ⟨.technical, "建筑施工噪声排放", "符合", "噪声排放标准", []⟩
theorem rule_8a2ee72a6d2a_8 (e : Evidence) :
    review check_8a2ee72a6d2a_8 e = .unmet ↔ gap check_8a2ee72a6d2a_8 e :=
  gap_iff check_8a2ee72a6d2a_8 e
example : tests check_8a2ee72a6d2a_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十七条（节选）　城市建设应当符合规划要求，
规划方案核对
-/
def check_b173d151d448_17 : Rule := ⟨.planning, "城市建设", "符合", "规划要求", []⟩
theorem rule_b173d151d448_17 (e : Evidence) :
    review check_b173d151d448_17 e = .unmet ↔ gap check_b173d151d448_17 e :=
  gap_iff check_b173d151d448_17 e
example : tests check_b173d151d448_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三十三条（节选）　城市农贸市场、农副产品批发市场、二手车交易市场等商品交易市场的建设应当符合商业网点布局规划，
规划方案核对
-/
def check_b173d151d448_33 : Rule := ⟨.planning, "城市农贸市场、农副产品批发市场、二手车交易市场等商品交易市场的建设", "符合", "商业网点布局规划", []⟩
theorem rule_b173d151d448_33 (e : Evidence) :
    review check_b173d151d448_33 e = .unmet ↔ gap check_b173d151d448_33 e :=
  gap_iff check_b173d151d448_33 e
example : tests check_b173d151d448_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三十六条（节选）　设置户外广告设施应当符合专项规划、技术规范和城市容貌标准，
标准规范核对
-/
def check_b173d151d448_36 : Rule := ⟨.technical, "设置户外广告设施", "符合", "专项规划、技术规范和城市容貌标准", []⟩
theorem rule_b173d151d448_36 (e : Evidence) :
    review check_b173d151d448_36 e = .unmet ↔ gap check_b173d151d448_36 e :=
  gap_iff check_b173d151d448_36 e
example : tests check_b173d151d448_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第四十六条（节选）　在城市广场、公园、街道等公共场所和居民居住区举行产生较大音量的娱乐、健身、集会、商业促销等活动，应当遵守有关环境保护管理的规定。
规定要求核对
-/
def check_b173d151d448_46 : Rule := ⟨.provisions, "在城市广场、公园、街道等公共场所和居民居住区举行产生较大音量的娱乐、健身、集会、商业促销等活动，", "遵守", "有关环境保护管理的规定", []⟩
theorem rule_b173d151d448_46 (e : Evidence) :
    review check_b173d151d448_46 e = .unmet ↔ gap check_b173d151d448_46 e :=
  gap_iff check_b173d151d448_46 e
example : tests check_b173d151d448_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
