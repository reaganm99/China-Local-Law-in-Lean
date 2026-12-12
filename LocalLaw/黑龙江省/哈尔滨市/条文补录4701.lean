import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十二条（节选）　市、县（市）人民政府负责组织编制历史文化名城保护规划，报省人民政府审批。
层级职责核对
-/
def check_826390397154_22 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .assignment, "组织编制历史文化名城保护规划，报省人民政府审批"⟩
theorem rule_826390397154_22 (e : Evidence) :
    review check_826390397154_22 e = .differentLevel ↔
    (e check_826390397154_22).area = .yes ∧ ∃ k, (e check_826390397154_22).category = some k ∧
      k ∉ check_826390397154_22.named := other_level_iff check_826390397154_22 e
example : tests check_826390397154_22 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十二条（节选）　市、区人民政府应当采取措施，在居民居住区内推广清洁能源和洁净煤技术产品的使用，逐步控制原煤散烧。
层级履行核对
-/
def check_bc0254bd9d34_12 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "采取措施，在居民居住区内推广清洁能源和洁净煤技术产品的使用，逐步控制原煤散烧"⟩
theorem rule_bc0254bd9d34_12 (e : Evidence) :
    review check_bc0254bd9d34_12 e = .differentLevel ↔
    (e check_bc0254bd9d34_12).area = .yes ∧ ∃ k, (e check_bc0254bd9d34_12).category = some k ∧
      k ∉ check_bc0254bd9d34_12.named := other_level_iff check_bc0254bd9d34_12 e
example : tests check_bc0254bd9d34_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十八条（节选）　区、县（市）人民政府应当根据实际情况设立或者指定家庭暴力庇护场所，为家庭暴力受害妇女提供庇护和其他必要的临时性救助。
层级履行核对
-/
def check_7cb2c352e524_28 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据实际情况设立或者指定家庭暴力庇护场所，为家庭暴力受害妇女提供庇护和其他必要的临时性救助"⟩
theorem rule_7cb2c352e524_28 (e : Evidence) :
    review check_7cb2c352e524_28 e = .differentLevel ↔
    (e check_7cb2c352e524_28).area = .yes ∧ ∃ k, (e check_7cb2c352e524_28).category = some k ∧
      k ∉ check_7cb2c352e524_28.named := other_level_iff check_7cb2c352e524_28 e
example : tests check_7cb2c352e524_28 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强物业矛盾纠纷多元化解能力建设，督促物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门落实矛盾纠纷化解责任，运用多种手段化解改造后老旧住宅小区物业管理中的矛盾纠纷。
层级履行核对
-/
def check_335e4d9a679b_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强物业矛盾纠纷多元化解能力建设，督促物业行政主管部门、街道办事处或者乡镇人民政府以及其他有关行政主管部门落实矛盾纠纷化解责任，运用多种手段化解改造后老旧住宅小区物业管理中的矛盾纠纷"⟩
theorem rule_335e4d9a679b_16 (e : Evidence) :
    review check_335e4d9a679b_16 e = .differentLevel ↔
    (e check_335e4d9a679b_16).area = .yes ∧ ∃ k, (e check_335e4d9a679b_16).category = some k ∧
      k ∉ check_335e4d9a679b_16.named := other_level_iff check_335e4d9a679b_16 e
example : tests check_335e4d9a679b_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十四条（节选）　区、县（市）人民政府及其有关部门应当结合城乡环境治理、土地功能更新、景观提升、基础设施改善等要求，根据土地利用总体规划和城乡规划，做好违法建设拆除后土地综合利用和城乡环境美化工作。
层级履行核对
-/
def check_348b32b5451e_24 : Rule :=
  ⟨"区、县（市）人民政府", [.countyCity, .county, .district], (some "有关部门"), true, .duty, "结合城乡环境治理、土地功能更新、景观提升、基础设施改善等要求，根据土地利用总体规划和城乡规划，做好违法建设拆除后土地综合利用和城乡环境美化工作"⟩
theorem rule_348b32b5451e_24 (e : Evidence) :
    review check_348b32b5451e_24 e = .differentLevel ↔
    (e check_348b32b5451e_24).area = .yes ∧ ∃ k, (e check_348b32b5451e_24).category = some k ∧
      k ∉ check_348b32b5451e_24.named := other_level_iff check_348b32b5451e_24 e
example : tests check_348b32b5451e_24 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十条（节选）　市、区人民政府和有关部门应当对在遗址保护中作出突出贡献的组织和个人，予以表彰和奖励。
层级履行核对
-/
def check_0413cc6581f6_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "对在遗址保护中作出突出贡献的组织和个人，予以表彰和奖励"⟩
theorem rule_0413cc6581f6_10 (e : Evidence) :
    review check_0413cc6581f6_10 e = .differentLevel ↔
    (e check_0413cc6581f6_10).area = .yes ∧ ∃ k, (e check_0413cc6581f6_10).category = some k ∧
      k ∉ check_0413cc6581f6_10.named := other_level_iff check_0413cc6581f6_10 e
example : tests check_0413cc6581f6_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
