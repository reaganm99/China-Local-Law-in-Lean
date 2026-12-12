import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十五条（节选）　市、县（区）人民政府应当严格执行法律、法规关于地下水限制开采区、禁止开采区的管理规定。
层级履行核对
-/
def check_1df3539796b1_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "严格执行法律、法规关于地下水限制开采区、禁止开采区的管理规定"⟩
theorem rule_1df3539796b1_25 (e : Evidence) :
    review check_1df3539796b1_25 e = .differentLevel ↔
    (e check_1df3539796b1_25).area = .yes ∧ ∃ k, (e check_1df3539796b1_25).category = some k ∧
      k ∉ check_1df3539796b1_25.named := other_level_iff check_1df3539796b1_25 e
example : tests check_1df3539796b1_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十条（节选）　市、县（区）人民政府应当优化能源结构，推广清洁能源替代和开发利用，制定能源结构调整规划和清洁能源改造计划，统筹推进以煤改电为主，其他清洁能源替代燃煤为辅的能源结构调整，提高能源安全保障能力和清洁能源消费比重，逐步削减煤炭消费总量。
层级履行核对
-/
def check_6f8457095d3f_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "优化能源结构，推广清洁能源替代和开发利用，制定能源结构调整规划和清洁能源改造计划，统筹推进以煤改电为主，其他清洁能源替代燃煤为辅的能源结构调整，提高能源安全保障能力和清洁能源消费比重，逐步削减煤炭消费总量"⟩
theorem rule_6f8457095d3f_10 (e : Evidence) :
    review check_6f8457095d3f_10 e = .differentLevel ↔
    (e check_6f8457095d3f_10).area = .yes ∧ ∃ k, (e check_6f8457095d3f_10).category = some k ∧
      k ∉ check_6f8457095d3f_10.named := other_level_iff check_6f8457095d3f_10 e
example : tests check_6f8457095d3f_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十一条（节选）　市、县（区）人民政府应当落实电价优惠政策，降低用电成本，鼓励、支持用电企业合理调整用电负荷，提高富余电力就地消纳能力。
层级履行核对
-/
def check_6f8457095d3f_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "落实电价优惠政策，降低用电成本，鼓励、支持用电企业合理调整用电负荷，提高富余电力就地消纳能力"⟩
theorem rule_6f8457095d3f_11 (e : Evidence) :
    review check_6f8457095d3f_11 e = .differentLevel ↔
    (e check_6f8457095d3f_11).area = .yes ∧ ∃ k, (e check_6f8457095d3f_11).category = some k ∧
      k ∉ check_6f8457095d3f_11.named := other_level_iff check_6f8457095d3f_11 e
example : tests check_6f8457095d3f_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第二十四条（节选）　市、县（区）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱、网站等，及时受理、查处不文明行为。
层级履行核对
-/
def check_f91168fe104d_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱、网站等，及时受理、查处不文明行为"⟩
theorem rule_f91168fe104d_24 (e : Evidence) :
    review check_f91168fe104d_24 e = .differentLevel ↔
    (e check_f91168fe104d_24).area = .yes ∧ ∃ k, (e check_f91168fe104d_24).category = some k ∧
      k ∉ check_f91168fe104d_24.named := other_level_iff check_f91168fe104d_24 e
example : tests check_f91168fe104d_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
