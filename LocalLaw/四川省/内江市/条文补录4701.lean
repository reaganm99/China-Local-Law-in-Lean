import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当保障各类市场主体依法平等使用资金、技术、人力资源、数据、土地及其他自然资源等各类生产要素和公共服务资源，依法平等适用国家、省和本市各类支持发展政策，依法公平参与市场竞争。
层级履行核对
-/
def check_8dd29563165c_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "保障各类市场主体依法平等使用资金、技术、人力资源、数据、土地及其他自然资源等各类生产要素和公共服务资源，依法平等适用国家、省和本市各类支持发展政策，依法公平参与市场竞争"⟩
theorem rule_8dd29563165c_9 (e : Evidence) :
    review check_8dd29563165c_9 e = .differentLevel ↔
    (e check_8dd29563165c_9).area = .yes ∧ ∃ k, (e check_8dd29563165c_9).category = some k ∧
      k ∉ check_8dd29563165c_9.named := other_level_iff check_8dd29563165c_9 e
example : tests check_8dd29563165c_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三十四条（节选）　市、县（市、区）人民政府司法行政部门应当保障基本公共法律服务供给，整合律师、基层法律服务工作者、公证员、人民调解员等法律服务资源，根据企业意愿指导规范内部法务管理和法律风险防控，解答法律咨询，开展法治宣传培训，协助企业化解涉法风险和矛盾纠纷。
层级履行核对
-/
def check_8dd29563165c_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "司法行政部门"), false, .duty, "保障基本公共法律服务供给，整合律师、基层法律服务工作者、公证员、人民调解员等法律服务资源，根据企业意愿指导规范内部法务管理和法律风险防控，解答法律咨询，开展法治宣传培训，协助企业化解涉法风险和矛盾纠纷"⟩
theorem rule_8dd29563165c_34 (e : Evidence) :
    review check_8dd29563165c_34 e = .differentLevel ↔
    (e check_8dd29563165c_34).area = .yes ∧ ∃ k, (e check_8dd29563165c_34).category = some k ∧
      k ∉ check_8dd29563165c_34.named := other_level_iff check_8dd29563165c_34 e
example : tests check_8dd29563165c_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第三条（节选）　市、县（市、区）人民政府负责辖区内农贸市场规划建设和监督管理，建立农贸市场协调监管机制，统筹、协调农贸市场建设和管理工作中的重大事项，支持农贸市场发展，推动农贸市场建设和管理的规范化、便民化、智慧化。
层级职责核对
-/
def check_28c996611771_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "辖区内农贸市场规划建设和监督管理，建立农贸市场协调监管机制，统筹、协调农贸市场建设和管理工作中的重大事项，支持农贸市场发展，推动农贸市场建设和管理的规范化、便民化、智慧化"⟩
theorem rule_28c996611771_3 (e : Evidence) :
    review check_28c996611771_3 e = .differentLevel ↔
    (e check_28c996611771_3).area = .yes ∧ ∃ k, (e check_28c996611771_3).category = some k ∧
      k ∉ check_28c996611771_3.named := other_level_iff check_28c996611771_3 e
example : tests check_28c996611771_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十条（节选）　市、县级人民政府应当规划和建设建筑垃圾中转场所和消纳场所。
层级履行核对
-/
def check_3a2a65458642_20 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划和建设建筑垃圾中转场所和消纳场所"⟩
theorem rule_3a2a65458642_20 (e : Evidence) :
    review check_3a2a65458642_20 e = .differentLevel ↔
    (e check_3a2a65458642_20).area = .yes ∧ ∃ k, (e check_3a2a65458642_20).category = some k ∧
      k ∉ check_3a2a65458642_20.named := other_level_iff check_3a2a65458642_20 e
example : tests check_3a2a65458642_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十三条（节选）　市、区人民政府应当组织建设、维护甜城湖保护范围内的市政基础设施和公共服务设施、园林绿地、海事码头，完善防洪堤或者生态护坡、截污系统和生态绿地等，建设沿湖生态走廊。
层级履行核对
-/
def check_5df02355e17d_13 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "组织建设、维护甜城湖保护范围内的市政基础设施和公共服务设施、园林绿地、海事码头，完善防洪堤或者生态护坡、截污系统和生态绿地等，建设沿湖生态走廊"⟩
theorem rule_5df02355e17d_13 (e : Evidence) :
    review check_5df02355e17d_13 e = .differentLevel ↔
    (e check_5df02355e17d_13).area = .yes ∧ ∃ k, (e check_5df02355e17d_13).category = some k ∧
      k ∉ check_5df02355e17d_13.named := other_level_iff check_5df02355e17d_13 e
example : tests check_5df02355e17d_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的石窟石刻保护工作，将石窟石刻保护工作纳入国民经济和社会发展规划，所需经费列入本级预算，确保石窟石刻保护事业与国民经济和社会发展水平相适应。
层级职责核对
-/
def check_6023f0a55c06_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的石窟石刻保护工作，将石窟石刻保护工作纳入国民经济和社会发展规划，所需经费列入本级预算，确保石窟石刻保护事业与国民经济和社会发展水平相适应"⟩
theorem rule_6023f0a55c06_4 (e : Evidence) :
    review check_6023f0a55c06_4 e = .differentLevel ↔
    (e check_6023f0a55c06_4).area = .yes ∧ ∃ k, (e check_6023f0a55c06_4).category = some k ∧
      k ∉ check_6023f0a55c06_4.named := other_level_iff check_6023f0a55c06_4 e
example : tests check_6023f0a55c06_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十一条（节选）　市、县（市、区）人民政府应当按照规定的程序和权限，根据石窟石刻的类别、规模、内容以及周围环境的历史和现实情况，合理划定文物保护单位的保护范围。
层级履行核对
-/
def check_6023f0a55c06_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照规定的程序和权限，根据石窟石刻的类别、规模、内容以及周围环境的历史和现实情况，合理划定文物保护单位的保护范围"⟩
theorem rule_6023f0a55c06_11 (e : Evidence) :
    review check_6023f0a55c06_11 e = .differentLevel ↔
    (e check_6023f0a55c06_11).area = .yes ∧ ∃ k, (e check_6023f0a55c06_11).category = some k ∧
      k ∉ check_6023f0a55c06_11.named := other_level_iff check_6023f0a55c06_11 e
example : tests check_6023f0a55c06_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
