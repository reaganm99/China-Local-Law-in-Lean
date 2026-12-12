import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十七条（节选）　漳州古城建设控制地带内各种建设活动应当符合古城保护规划、控制性详细规划。
规划方案核对
-/
def check_ee2e672cd247_17 : Rule := ⟨.planning, "漳州古城建设控制地带内各种建设活动", "符合", "古城保护规划、控制性详细规划", []⟩
theorem rule_ee2e672cd247_17 (e : Evidence) :
    review check_ee2e672cd247_17 e = .unmet ↔ gap check_ee2e672cd247_17 e :=
  gap_iff check_ee2e672cd247_17 e
example : tests check_ee2e672cd247_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第四条（节选）　公共停车管理应当遵循政府主导、规划引领、配套建设、有效管理的原则，
并列原则核对
-/
def check_9d8a6119fcd8_4 : Rule := ⟨.principles, "公共停车管理", "遵循", "政府主导", ["规划引领", "配套建设", "有效管理"]⟩
theorem rule_9d8a6119fcd8_4 (e : Evidence) :
    review check_9d8a6119fcd8_4 e = .unmet ↔ gap check_9d8a6119fcd8_4 e :=
  gap_iff check_9d8a6119fcd8_4 e
example : tests check_9d8a6119fcd8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第五条（节选）　企业事业单位和其他生产经营者应当遵守大气污染防治法律法规，
规定要求核对
-/
def check_63f46cd41419_5 : Rule := ⟨.provisions, "企业事业单位和其他生产经营者", "遵守", "大气污染防治法律法规", []⟩
theorem rule_63f46cd41419_5 (e : Evidence) :
    review check_63f46cd41419_5 e = .unmet ↔ gap check_63f46cd41419_5 e :=
  gap_iff check_63f46cd41419_5 e
example : tests check_63f46cd41419_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第十四条（节选）　在市区内河管理范围内开发利用的旅游景观、水上活动、休闲娱乐等项目，应当符合市区内河专项规划，
规划方案核对
-/
def check_f69eb893d04a_14 : Rule := ⟨.planning, "在市区内河管理范围内开发利用的旅游景观、水上活动、休闲娱乐等项目，", "符合", "市区内河专项规划", []⟩
theorem rule_f69eb893d04a_14 (e : Evidence) :
    review check_f69eb893d04a_14 e = .unmet ↔ gap check_f69eb893d04a_14 e :=
  gap_iff check_f69eb893d04a_14 e
example : tests check_f69eb893d04a_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三条（节选）　建筑垃圾处置应当遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
并列原则核对
-/
def check_06ea1a0f2454_3 : Rule := ⟨.principles, "建筑垃圾处置", "遵循", "减量化", ["资源化", "无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_06ea1a0f2454_3 (e : Evidence) :
    review check_06ea1a0f2454_3 e = .unmet ↔ gap check_06ea1a0f2454_3 e :=
  gap_iff check_06ea1a0f2454_3 e
example : tests check_06ea1a0f2454_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第四条（节选）　户外广告和招牌设置应当遵循合理布局、安全美观、节能环保的原则，
并列原则核对
-/
def check_5385b59c8073_4 : Rule := ⟨.principles, "户外广告和招牌设置", "遵循", "合理布局", ["安全美观", "节能环保"]⟩
theorem rule_5385b59c8073_4 (e : Evidence) :
    review check_5385b59c8073_4 e = .unmet ↔ gap check_5385b59c8073_4 e :=
  gap_iff check_5385b59c8073_4 e
example : tests check_5385b59c8073_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第八条（节选）　户外广告设置专项规划应当符合国土空间规划和城市容貌标准，
标准规范核对
-/
def check_5385b59c8073_8 : Rule := ⟨.technical, "户外广告设置专项规划", "符合", "国土空间规划和城市容貌标准", []⟩
theorem rule_5385b59c8073_8 (e : Evidence) :
    review check_5385b59c8073_8 e = .unmet ↔ gap check_5385b59c8073_8 e :=
  gap_iff check_5385b59c8073_8 e
example : tests check_5385b59c8073_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第二十条（节选）　陆地海水养殖的尾水排放应当符合法律法规规定和有关标准。
标准规范核对
-/
def check_d9b4be4ef8e4_20 : Rule := ⟨.technical, "陆地海水养殖的尾水排放", "符合", "法律法规规定和有关标准", []⟩
theorem rule_d9b4be4ef8e4_20 (e : Evidence) :
    review check_d9b4be4ef8e4_20 e = .unmet ↔ gap check_d9b4be4ef8e4_20 e :=
  gap_iff check_d9b4be4ef8e4_20 e
example : tests check_d9b4be4ef8e4_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
