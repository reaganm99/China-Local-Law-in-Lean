import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十六条（节选）　列入年度立法计划的法规项目，应当成立项目领导小组，建立由有关专门委员会、常务委员会工作机构、市人民政府法制机构、法规草案起草单位和专家等组成的立法工作专班，制定立法工作方案，保证立法工作按照计划完成。
主语或事项与履行记录
-/
def check_8d26e9c8970b_16 : Rule :=
  ⟨"列入年度立法计划的法规项目，", .subject, "应当成立项目领导小组，建立由有关专门委员会、常务委员会工作机构、市人民政府法制机构、法规草案起草单位和专家等组成的立法工作专班，制定立法工作方案，保证立法工作按照计划完成"⟩
theorem rule_8d26e9c8970b_16 (e : Evidence) :
    review check_8d26e9c8970b_16 e = .supports ↔ e.scope check_8d26e9c8970b_16.lead = .yes ∧
      e.subject check_8d26e9c8970b_16.lead = .yes ∧ frameMatches check_8d26e9c8970b_16 e = .yes ∧ e.excepted = .no ∧
      found check_8d26e9c8970b_16 e true = true ∧ found check_8d26e9c8970b_16 e false = false :=
  support_iff check_8d26e9c8970b_16 e
example : tests check_8d26e9c8970b_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第八条（节选）　居（村）民委员会、业主委员会、物业服务人应当在社区（村）党组织的领导下，建立健全物业服务和管理协调联动机制，共同做好住宅小区物业服务和管理工作。
主语或事项与履行记录
-/
def check_f1658a0f6288_8 : Rule :=
  ⟨"居（村）民委员会、业主委员会、物业服务人", .subject, "应当在社区（村）党组织的领导下，建立健全物业服务和管理协调联动机制，共同做好住宅小区物业服务和管理工作"⟩
theorem rule_f1658a0f6288_8 (e : Evidence) :
    review check_f1658a0f6288_8 e = .supports ↔ e.scope check_f1658a0f6288_8.lead = .yes ∧
      e.subject check_f1658a0f6288_8.lead = .yes ∧ frameMatches check_f1658a0f6288_8 e = .yes ∧ e.excepted = .no ∧
      found check_f1658a0f6288_8 e true = true ∧ found check_f1658a0f6288_8 e false = false :=
  support_iff check_f1658a0f6288_8 e
example : tests check_f1658a0f6288_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十七条（节选）　乡（镇）人民政府、街道办事处应当指导、支持集体经济组织、村民委员会依托农村社区、中心村、较大自然村，利用闲置的村集体土地、房屋、农家院等场所，因地制宜建设农村幸福院等互助性养老服务设施，通过邻里互助、亲友相助、志愿服务等方式，开展多种形式的互助性养老服务。
主语或事项与履行记录
-/
def check_2fd93f15a258_27 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .subject, "应当指导、支持集体经济组织、村民委员会依托农村社区、中心村、较大自然村，利用闲置的村集体土地、房屋、农家院等场所，因地制宜建设农村幸福院等互助性养老服务设施，通过邻里互助、亲友相助、志愿服务等方式，开展多种形式的互助性养老服务"⟩
theorem rule_2fd93f15a258_27 (e : Evidence) :
    review check_2fd93f15a258_27 e = .supports ↔ e.scope check_2fd93f15a258_27.lead = .yes ∧
      e.subject check_2fd93f15a258_27.lead = .yes ∧ frameMatches check_2fd93f15a258_27 e = .yes ∧ e.excepted = .no ∧
      found check_2fd93f15a258_27 e true = true ∧ found check_2fd93f15a258_27 e false = false :=
  support_iff check_2fd93f15a258_27 e
set_option maxRecDepth 4096 in
example : tests check_2fd93f15a258_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三十三条（节选）　公园、广场、景区、车站、商场、影剧院等公共场所和城市公交等公共交通工具，应当利用自身广告资源，刊播公益广告，营造文明向上的社会氛围。
主语或事项与履行记录
-/
def check_32969c8180e7_33 : Rule :=
  ⟨"公园、广场、景区、车站、商场、影剧院等公共场所和城市公交等公共交通工具，", .subject, "应当利用自身广告资源，刊播公益广告，营造文明向上的社会氛围"⟩
theorem rule_32969c8180e7_33 (e : Evidence) :
    review check_32969c8180e7_33 e = .supports ↔ e.scope check_32969c8180e7_33.lead = .yes ∧
      e.subject check_32969c8180e7_33.lead = .yes ∧ frameMatches check_32969c8180e7_33 e = .yes ∧ e.excepted = .no ∧
      found check_32969c8180e7_33 e true = true ∧ found check_32969c8180e7_33 e false = false :=
  support_iff check_32969c8180e7_33 e
example : tests check_32969c8180e7_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第二十二条（节选）　乡（镇）人民政府作为查处机关的，应当报请县（市、区）人民政府认定。
前件与履行记录
-/
def check_3d4d48a10e05_22 : Rule :=
  ⟨"乡（镇）人民政府作为查处机关的，", .condition, "应当报请县（市、区）人民政府认定"⟩
theorem rule_3d4d48a10e05_22 (e : Evidence) :
    review check_3d4d48a10e05_22 e = .supports ↔ e.scope check_3d4d48a10e05_22.lead = .yes ∧
      e.subject check_3d4d48a10e05_22.lead = .yes ∧ frameMatches check_3d4d48a10e05_22 e = .yes ∧ e.excepted = .no ∧
      found check_3d4d48a10e05_22 e true = true ∧ found check_3d4d48a10e05_22 e false = false :=
  support_iff check_3d4d48a10e05_22 e
example : tests check_3d4d48a10e05_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
