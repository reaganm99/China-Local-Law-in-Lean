import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第四条（节选）　市人民政府负责组织领导全市扬尘污染防治工作，建立扬尘污染防治统筹协调、长效管理和信息共享机制，制定扬尘污染防治总体方案，研究制定有关政策措施，协调跨区域扬尘污染防治，明确各有关部门扬尘污染防治监督管理职责。
层级职责核对
-/
def check_da13e6aa35ea_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "组织领导全市扬尘污染防治工作，建立扬尘污染防治统筹协调、长效管理和信息共享机制，制定扬尘污染防治总体方案，研究制定有关政策措施，协调跨区域扬尘污染防治，明确各有关部门扬尘污染防治监督管理职责"⟩
theorem rule_da13e6aa35ea_4 (e : Evidence) :
    review check_da13e6aa35ea_4 e = .differentLevel ↔
    (e check_da13e6aa35ea_4).area = .yes ∧ ∃ k, (e check_da13e6aa35ea_4).category = some k ∧
      k ∉ check_da13e6aa35ea_4.named := other_level_iff check_da13e6aa35ea_4 e
example : tests check_da13e6aa35ea_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入精神文明建设任务，对在文明行为促进工作中做出突出贡献的单位和个人予以奖励。
层级履行核对
-/
def check_85561b286fe0_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将文明行为促进工作纳入精神文明建设任务，对在文明行为促进工作中做出突出贡献的单位和个人予以奖励"⟩
theorem rule_85561b286fe0_25 (e : Evidence) :
    review check_85561b286fe0_25 e = .differentLevel ↔
    (e check_85561b286fe0_25).area = .yes ∧ ∃ k, (e check_85561b286fe0_25).category = some k ∧
      k ∉ check_85561b286fe0_25.named := other_level_iff check_85561b286fe0_25 e
example : tests check_85561b286fe0_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十三条（节选）　市、县人民政府可以根据大气环境质量状况，依法划定并公布禁止使用高排放非道路移动机械区域。
层级权限核对
-/
def check_d63706766b0d_13 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .power, "根据大气环境质量状况，依法划定并公布禁止使用高排放非道路移动机械区域"⟩
theorem rule_d63706766b0d_13 (e : Evidence) :
    review check_d63706766b0d_13 e = .differentLevel ↔
    (e check_d63706766b0d_13).area = .yes ∧ ∃ k, (e check_d63706766b0d_13).category = some k ∧
      k ∉ check_d63706766b0d_13.named := other_level_iff check_d63706766b0d_13 e
example : tests check_d63706766b0d_13 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十六条（节选）　市、县、区人民政府应当在保障河湖防洪、排涝、供水、生态安全的基础上，科学开发河湖，拓展河湖的社会服务功能，满足居民休闲、健身、娱乐、旅游等需求。
层级履行核对
-/
def check_dca7a61bd553_26 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "在保障河湖防洪、排涝、供水、生态安全的基础上，科学开发河湖，拓展河湖的社会服务功能，满足居民休闲、健身、娱乐、旅游等需求"⟩
theorem rule_dca7a61bd553_26 (e : Evidence) :
    review check_dca7a61bd553_26 e = .differentLevel ↔
    (e check_dca7a61bd553_26).area = .yes ∧ ∃ k, (e check_dca7a61bd553_26).category = some k ∧
      k ∉ check_dca7a61bd553_26.named := other_level_iff check_dca7a61bd553_26 e
example : tests check_dca7a61bd553_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第三十一条（节选）　市、县、区人民政府应当依托现有水利工程设施，推进河湖连通工程建设，实现市域水系互联互通，构建引得进、蓄得住、排得出、可调控的河湖水网体系，增强河湖水系抵御旱涝灾害和调蓄水资源的能力。
层级履行核对
-/
def check_dca7a61bd553_31 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "依托现有水利工程设施，推进河湖连通工程建设，实现市域水系互联互通，构建引得进、蓄得住、排得出、可调控的河湖水网体系，增强河湖水系抵御旱涝灾害和调蓄水资源的能力"⟩
theorem rule_dca7a61bd553_31 (e : Evidence) :
    review check_dca7a61bd553_31 e = .differentLevel ↔
    (e check_dca7a61bd553_31).area = .yes ∧ ∃ k, (e check_dca7a61bd553_31).category = some k ∧
      k ∉ check_dca7a61bd553_31.named := other_level_iff check_dca7a61bd553_31 e
example : tests check_dca7a61bd553_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
