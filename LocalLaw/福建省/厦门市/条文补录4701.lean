import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第六条（节选）　市、区人民政府侨务行政主管部门负责华侨捐赠工作的指导、管理和监督，其它有关行政主管部门依照各自职责做好华侨捐赠管理工作。
层级职责核对
-/
def check_0d49b7259674_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "侨务行政主管部门"), false, .assignment, "华侨捐赠工作的指导、管理和监督，其它有关行政主管部门依照各自职责做好华侨捐赠管理工作"⟩
theorem rule_0d49b7259674_6 (e : Evidence) :
    review check_0d49b7259674_6 e = .differentLevel ↔
    (e check_0d49b7259674_6).area = .yes ∧ ∃ k, (e check_0d49b7259674_6).category = some k ∧
      k ∉ check_0d49b7259674_6.named := other_level_iff check_0d49b7259674_6 e
example : tests check_0d49b7259674_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四条（节选）　市、区人民政府应当建立海上交通安全综合协调机制，定期组织有关部门开展海上交通安全综合执法检查或者联合执法。
层级履行核对
-/
def check_476dde04e2fc_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建立海上交通安全综合协调机制，定期组织有关部门开展海上交通安全综合执法检查或者联合执法"⟩
theorem rule_476dde04e2fc_4 (e : Evidence) :
    review check_476dde04e2fc_4 e = .differentLevel ↔
    (e check_476dde04e2fc_4).area = .yes ∧ ∃ k, (e check_476dde04e2fc_4).category = some k ∧
      k ∉ check_476dde04e2fc_4.named := other_level_iff check_476dde04e2fc_4 e
example : tests check_476dde04e2fc_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十六条（节选）　市人民政府应当统筹规划设置违法违规船舶暂扣点。
层级履行核对
-/
def check_476dde04e2fc_36 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "统筹规划设置违法违规船舶暂扣点"⟩
theorem rule_476dde04e2fc_36 (e : Evidence) :
    review check_476dde04e2fc_36 e = .differentLevel ↔
    (e check_476dde04e2fc_36).area = .yes ∧ ∃ k, (e check_476dde04e2fc_36).category = some k ∧
      k ∉ check_476dde04e2fc_36.named := other_level_iff check_476dde04e2fc_36 e
example : tests check_476dde04e2fc_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十条（节选）　市、区人民政府应当根据入海排污口的类别、责任主体，组织有关部门进行排查整治和日常监督管理，建立健全近岸海域、入海排污口、排污管线、污染源全链条治理体系。
层级履行核对
-/
def check_e3ad5a99602b_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据入海排污口的类别、责任主体，组织有关部门进行排查整治和日常监督管理，建立健全近岸海域、入海排污口、排污管线、污染源全链条治理体系"⟩
theorem rule_e3ad5a99602b_20 (e : Evidence) :
    review check_e3ad5a99602b_20 e = .differentLevel ↔
    (e check_e3ad5a99602b_20).area = .yes ∧ ∃ k, (e check_e3ad5a99602b_20).category = some k ∧
      k ∉ check_e3ad5a99602b_20.named := other_level_iff check_e3ad5a99602b_20 e
example : tests check_e3ad5a99602b_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十九条（节选）　市人民政府及其有关部门应当加强塑料污染治理工作，有序禁止或者限制部分塑料制品的生产、销售和使用，积极推广替代产品，规范塑料废弃物回收利用，建立健全塑料制品生产、流通、使用、回收处置等环节的管理制度。
层级履行核对
-/
def check_993539fdd7ec_49 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), true, .duty, "加强塑料污染治理工作，有序禁止或者限制部分塑料制品的生产、销售和使用，积极推广替代产品，规范塑料废弃物回收利用，建立健全塑料制品生产、流通、使用、回收处置等环节的管理制度"⟩
theorem rule_993539fdd7ec_49 (e : Evidence) :
    review check_993539fdd7ec_49 e = .differentLevel ↔
    (e check_993539fdd7ec_49).area = .yes ∧ ∃ k, (e check_993539fdd7ec_49).category = some k ∧
      k ∉ check_993539fdd7ec_49.named := other_level_iff check_993539fdd7ec_49 e
example : tests check_993539fdd7ec_49 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三条（节选）　市、区人民政府应当坚持节约能源（以下简称节能）与发展经济并重，采取经济、法律、行政措施全面推进合理、有效使用能源和节能工作。
层级履行核对
-/
def check_ea9fad361c4a_3 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "坚持节约能源（以下简称节能）与发展经济并重，采取经济、法律、行政措施全面推进合理、有效使用能源和节能工作"⟩
theorem rule_ea9fad361c4a_3 (e : Evidence) :
    review check_ea9fad361c4a_3 e = .differentLevel ↔
    (e check_ea9fad361c4a_3).area = .yes ∧ ∃ k, (e check_ea9fad361c4a_3).category = some k ∧
      k ∉ check_ea9fad361c4a_3.named := other_level_iff check_ea9fad361c4a_3 e
example : tests check_ea9fad361c4a_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第十四条（节选）　市、区人民政府应当在技术培训、信息交流、资金投入等方面支持节能服务机构的发展，引导节能服务机构积极开展能源审计、节能评估、合同能源管理、电力需求侧管理、节能自愿协议等服务。
层级履行核对
-/
def check_ea9fad361c4a_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在技术培训、信息交流、资金投入等方面支持节能服务机构的发展，引导节能服务机构积极开展能源审计、节能评估、合同能源管理、电力需求侧管理、节能自愿协议等服务"⟩
theorem rule_ea9fad361c4a_14 (e : Evidence) :
    review check_ea9fad361c4a_14 e = .differentLevel ↔
    (e check_ea9fad361c4a_14).area = .yes ∧ ∃ k, (e check_ea9fad361c4a_14).category = some k ∧
      k ∉ check_ea9fad361c4a_14.named := other_level_iff check_ea9fad361c4a_14 e
example : tests check_ea9fad361c4a_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十五条（节选）　市、区人民政府应当注重发挥市场机制推动节能工作开展，运用经济手段促进技术改造和更新，降低能耗，节约能源。
层级履行核对
-/
def check_ea9fad361c4a_35 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "注重发挥市场机制推动节能工作开展，运用经济手段促进技术改造和更新，降低能耗，节约能源"⟩
theorem rule_ea9fad361c4a_35 (e : Evidence) :
    review check_ea9fad361c4a_35 e = .differentLevel ↔
    (e check_ea9fad361c4a_35).area = .yes ∧ ∃ k, (e check_ea9fad361c4a_35).category = some k ∧
      k ∉ check_ea9fad361c4a_35.named := other_level_iff check_ea9fad361c4a_35 e
example : tests check_ea9fad361c4a_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
