import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第十二条（节选）　襄阳古城保护范围内的建设活动应当遵循有关法律、法规规定，
规定要求核对
-/
def check_afa446c5bbe6_12 : Rule := ⟨.provisions, "襄阳古城保护范围内的建设活动", "遵循", "有关法律、法规规定", []⟩
theorem rule_afa446c5bbe6_12 (e : Evidence) :
    review check_afa446c5bbe6_12 e = .unmet ↔ gap check_afa446c5bbe6_12 e :=
  gap_iff check_afa446c5bbe6_12 e
example : tests check_afa446c5bbe6_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第三条（节选）　城墙保护应当遵循统筹规划、保护优先、合理利用、依法管理的原则。
并列原则核对
-/
def check_7613adcc27f1_3 : Rule := ⟨.principles, "城墙保护", "遵循", "统筹规划", ["保护优先", "合理利用", "依法管理"]⟩
theorem rule_7613adcc27f1_3 (e : Evidence) :
    review check_7613adcc27f1_3 e = .unmet ↔ gap check_7613adcc27f1_3 e :=
  gap_iff check_7613adcc27f1_3 e
example : tests check_7613adcc27f1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第十四条（节选）　在省人民政府公布的襄阳城墙建设控制地带内，新建建设工程，应当符合城墙文物保护规划要求，
规划方案核对
-/
def check_7613adcc27f1_14 : Rule := ⟨.planning, "在省人民政府公布的襄阳城墙建设控制地带内，新建建设工程，", "符合", "城墙文物保护规划要求", []⟩
theorem rule_7613adcc27f1_14 (e : Evidence) :
    review check_7613adcc27f1_14 e = .unmet ↔ gap check_7613adcc27f1_14 e :=
  gap_iff check_7613adcc27f1_14 e
example : tests check_7613adcc27f1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十八条（节选）　开发利用古山寨，应当符合古山寨保护规划，
规划方案核对
-/
def check_16098b8f2cf0_18 : Rule := ⟨.planning, "开发利用古山寨，", "符合", "古山寨保护规划", []⟩
theorem rule_16098b8f2cf0_18 (e : Evidence) :
    review check_16098b8f2cf0_18 e = .unmet ↔ gap check_16098b8f2cf0_18 e :=
  gap_iff check_16098b8f2cf0_18 e
example : tests check_16098b8f2cf0_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十七条（节选）　新建城镇污水集中处理设施应当执行《城镇污水处理厂污染物排放标准》一级A排放标准，
标准规范核对
-/
def check_2abe3c5e78cf_17 : Rule := ⟨.technical, "新建城镇污水集中处理设施", "执行", "《城镇污水处理厂污染物排放标准》一级A排放标准", []⟩
theorem rule_2abe3c5e78cf_17 (e : Evidence) :
    review check_2abe3c5e78cf_17 e = .unmet ↔ gap check_2abe3c5e78cf_17 e :=
  gap_iff check_2abe3c5e78cf_17 e
example : tests check_2abe3c5e78cf_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十九条（节选）　汉江干流以及支流河道内采砂、淘金应当遵守禁采区、禁采期等管理规定，
规定要求核对
-/
def check_2abe3c5e78cf_29 : Rule := ⟨.provisions, "汉江干流以及支流河道内采砂、淘金", "遵守", "禁采区、禁采期等管理规定", []⟩
theorem rule_2abe3c5e78cf_29 (e : Evidence) :
    review check_2abe3c5e78cf_29 e = .unmet ↔ gap check_2abe3c5e78cf_29 e :=
  gap_iff check_2abe3c5e78cf_29 e
example : tests check_2abe3c5e78cf_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三条（节选）　电动自行车管理应当遵循依法管理、保障安全、方便群众、协同共治的原则。
并列原则核对
-/
def check_21b60e3b6c96_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "依法管理", ["保障安全", "方便群众", "协同共治"]⟩
theorem rule_21b60e3b6c96_3 (e : Evidence) :
    review check_21b60e3b6c96_3 e = .unmet ↔ gap check_21b60e3b6c96_3 e :=
  gap_iff check_21b60e3b6c96_3 e
example : tests check_21b60e3b6c96_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第三条（节选）　长渠遗产保护应当遵循科学规划、保护优先、活态传承、合理利用的原则，
并列原则核对
-/
def check_43be02072cd9_3 : Rule := ⟨.principles, "长渠遗产保护", "遵循", "科学规划", ["保护优先", "活态传承", "合理利用"]⟩
theorem rule_43be02072cd9_3 (e : Evidence) :
    review check_43be02072cd9_3 e = .unmet ↔ gap check_43be02072cd9_3 e :=
  gap_iff check_43be02072cd9_3 e
example : tests check_43be02072cd9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
