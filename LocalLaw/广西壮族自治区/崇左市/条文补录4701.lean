import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十三条（节选）　市、县级人民政府应当持续优化边民互市贸易服务，支持配合边境管理部门落实国家有关边民互市贸易政策。
层级履行核对
-/
def check_cca7a7a95ac1_13 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "持续优化边民互市贸易服务，支持配合边境管理部门落实国家有关边民互市贸易政策"⟩
theorem rule_cca7a7a95ac1_13 (e : Evidence) :
    review check_cca7a7a95ac1_13 e = .differentLevel ↔
    (e check_cca7a7a95ac1_13).area = .yes ∧ ∃ k, (e check_cca7a7a95ac1_13).category = some k ∧
      k ∉ check_cca7a7a95ac1_13.named := other_level_iff check_cca7a7a95ac1_13 e
example : tests check_cca7a7a95ac1_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第七条（节选）　市、县级人民政府应当制定农贸市场建设、升级改造的扶持政策，鼓励、支持、引导各类投资主体按照农贸市场专项规划和建设规范新建、改建、扩建或者升级改造农贸市场。
层级履行核对
-/
def check_c26643a69b90_7 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定农贸市场建设、升级改造的扶持政策，鼓励、支持、引导各类投资主体按照农贸市场专项规划和建设规范新建、改建、扩建或者升级改造农贸市场"⟩
theorem rule_c26643a69b90_7 (e : Evidence) :
    review check_c26643a69b90_7 e = .differentLevel ↔
    (e check_c26643a69b90_7).area = .yes ∧ ∃ k, (e check_c26643a69b90_7).category = some k ∧
      k ∉ check_c26643a69b90_7.named := other_level_iff check_c26643a69b90_7 e
example : tests check_c26643a69b90_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十三条（节选）　市、县级人民政府应当尊重当地群众保持或者改革壮族天琴艺术有关风俗习惯的自由，鼓励移风易俗，帮助培育形成文明健康的社会风尚。
层级履行核对
-/
def check_5f4d92354701_13 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "尊重当地群众保持或者改革壮族天琴艺术有关风俗习惯的自由，鼓励移风易俗，帮助培育形成文明健康的社会风尚"⟩
theorem rule_5f4d92354701_13 (e : Evidence) :
    review check_5f4d92354701_13 e = .differentLevel ↔
    (e check_5f4d92354701_13).area = .yes ∧ ∃ k, (e check_5f4d92354701_13).category = some k ∧
      k ∉ check_5f4d92354701_13.named := other_level_iff check_5f4d92354701_13 e
example : tests check_5f4d92354701_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十五条（节选）　市、县级人民政府应当给予政策、资金扶持，在保护传统天琴制作技艺的基础上，推动天琴乐器制作改良，促进形成天琴乐器行业标准。
层级履行核对
-/
def check_5f4d92354701_15 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "给予政策、资金扶持，在保护传统天琴制作技艺的基础上，推动天琴乐器制作改良，促进形成天琴乐器行业标准"⟩
theorem rule_5f4d92354701_15 (e : Evidence) :
    review check_5f4d92354701_15 e = .differentLevel ↔
    (e check_5f4d92354701_15).area = .yes ∧ ∃ k, (e check_5f4d92354701_15).category = some k ∧
      k ∉ check_5f4d92354701_15.named := other_level_iff check_5f4d92354701_15 e
example : tests check_5f4d92354701_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十八条（节选）　市、县级人民政府应当在壮族天琴艺术分布集中、存续良好、特色鲜明的区域，打造壮族天琴艺术特色村镇、街区。
层级履行核对
-/
def check_5f4d92354701_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在壮族天琴艺术分布集中、存续良好、特色鲜明的区域，打造壮族天琴艺术特色村镇、街区"⟩
theorem rule_5f4d92354701_18 (e : Evidence) :
    review check_5f4d92354701_18 e = .differentLevel ↔
    (e check_5f4d92354701_18).area = .yes ∧ ∃ k, (e check_5f4d92354701_18).category = some k ∧
      k ∉ check_5f4d92354701_18.named := other_level_iff check_5f4d92354701_18 e
example : tests check_5f4d92354701_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
