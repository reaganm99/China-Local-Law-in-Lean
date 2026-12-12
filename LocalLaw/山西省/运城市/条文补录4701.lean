import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当在农村建立以户分类、村庄收集、乡镇转运、县域统一处理的生活垃圾收运处置体系。
层级履行核对
-/
def check_d49ce57f65e5_10 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .duty, "在农村建立以户分类、村庄收集、乡镇转运、县域统一处理的生活垃圾收运处置体系"⟩
theorem rule_d49ce57f65e5_10 (e : Evidence) :
    review check_d49ce57f65e5_10 e = .differentLevel ↔
    (e check_d49ce57f65e5_10).area = .yes ∧ ∃ k, (e check_d49ce57f65e5_10).category = some k ∧
      k ∉ check_d49ce57f65e5_10.named := other_level_iff check_d49ce57f65e5_10 e
example : tests check_d49ce57f65e5_10 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十六条（节选）　市、县（市、区）人民政府应当划定并公布禁止使用高排放非道路移动机械的区域，并根据本行政区域大气环境质量改善要求，逐步扩大禁止使用高排放非道路移动机械区域的范围。
层级履行核对
-/
def check_d04c33921bfa_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定并公布禁止使用高排放非道路移动机械的区域，并根据本行政区域大气环境质量改善要求，逐步扩大禁止使用高排放非道路移动机械区域的范围"⟩
theorem rule_d04c33921bfa_16 (e : Evidence) :
    review check_d04c33921bfa_16 e = .differentLevel ↔
    (e check_d04c33921bfa_16).area = .yes ∧ ∃ k, (e check_d04c33921bfa_16).category = some k ∧
      k ∉ check_d04c33921bfa_16.named := other_level_iff check_d04c33921bfa_16 e
example : tests check_d04c33921bfa_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第二十条（节选）　市、县（市、区）人民政府可以根据扬尘污染防治的需要，划定并公布禁止从事砂、石、黏土开采和加工等易产生扬尘污染活动的区域。
层级权限核对
-/
def check_d04c33921bfa_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "根据扬尘污染防治的需要，划定并公布禁止从事砂、石、黏土开采和加工等易产生扬尘污染活动的区域"⟩
theorem rule_d04c33921bfa_20 (e : Evidence) :
    review check_d04c33921bfa_20 e = .differentLevel ↔
    (e check_d04c33921bfa_20).area = .yes ∧ ∃ k, (e check_d04c33921bfa_20).category = some k ∧
      k ∉ check_d04c33921bfa_20.named := other_level_iff check_d04c33921bfa_20 e
example : tests check_d04c33921bfa_20 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当对在文明行为促进工作中表现突出、成效显著的单位、个人给予表彰、奖励。
层级履行核对
-/
def check_731e89f3927c_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对在文明行为促进工作中表现突出、成效显著的单位、个人给予表彰、奖励"⟩
theorem rule_731e89f3927c_9 (e : Evidence) :
    review check_731e89f3927c_9 e = .differentLevel ↔
    (e check_731e89f3927c_9).area = .yes ∧ ∃ k, (e check_731e89f3927c_9).category = some k ∧
      k ∉ check_731e89f3927c_9.named := other_level_iff check_731e89f3927c_9 e
example : tests check_731e89f3927c_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
