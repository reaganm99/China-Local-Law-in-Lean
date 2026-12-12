import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十四条（节选）　市、县（区）人民政府应当依托政务服务平台逐步建立机动车停车信息平台，向社会提供停车信息服务。
层级履行核对
-/
def check_73ed7a73f7ae_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托政务服务平台逐步建立机动车停车信息平台，向社会提供停车信息服务"⟩
theorem rule_73ed7a73f7ae_14 (e : Evidence) :
    review check_73ed7a73f7ae_14 e = .differentLevel ↔
    (e check_73ed7a73f7ae_14).area = .yes ∧ ∃ k, (e check_73ed7a73f7ae_14).category = some k ∧
      k ∉ check_73ed7a73f7ae_14.named := other_level_iff check_73ed7a73f7ae_14 e
example : tests check_73ed7a73f7ae_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域民间传世铜鼓保护工作，将民间传世铜鼓保护工作纳入文化发展规划，所需经费列入本级预算。
层级职责核对
-/
def check_f16056c8603f_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域民间传世铜鼓保护工作，将民间传世铜鼓保护工作纳入文化发展规划，所需经费列入本级预算"⟩
theorem rule_f16056c8603f_5 (e : Evidence) :
    review check_f16056c8603f_5 e = .differentLevel ↔
    (e check_f16056c8603f_5).area = .yes ∧ ∃ k, (e check_f16056c8603f_5).category = some k ∧
      k ∉ check_f16056c8603f_5.named := other_level_iff check_f16056c8603f_5 e
example : tests check_f16056c8603f_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第九条（节选）　市、县（区）人民政府应当对发现、保护、传承民间传世铜鼓作出显著成绩和贡献的单位或者个人给予奖励。
层级履行核对
-/
def check_f16056c8603f_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对发现、保护、传承民间传世铜鼓作出显著成绩和贡献的单位或者个人给予奖励"⟩
theorem rule_f16056c8603f_9 (e : Evidence) :
    review check_f16056c8603f_9 e = .differentLevel ↔
    (e check_f16056c8603f_9).area = .yes ∧ ∃ k, (e check_f16056c8603f_9).category = some k ∧
      k ∉ check_f16056c8603f_9.named := other_level_iff check_f16056c8603f_9 e
example : tests check_f16056c8603f_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十三条（节选）　县（区）人民政府应当对命名为民间传世铜鼓重点保护乡（镇）、村给予政策、资金等方面优惠和扶持，一次性给予乡（镇）不低于三十万元、村不低于十万元的民间传世铜鼓活动场馆建设的资金支持；
层级履行核对
-/
def check_f16056c8603f_23 : Rule :=
  ⟨"县（区）人民政府", [.county, .district], none, false, .duty, "对命名为民间传世铜鼓重点保护乡（镇）、村给予政策、资金等方面优惠和扶持，一次性给予乡（镇）不低于三十万元、村不低于十万元的民间传世铜鼓活动场馆建设的资金支持"⟩
theorem rule_f16056c8603f_23 (e : Evidence) :
    review check_f16056c8603f_23 e = .differentLevel ↔
    (e check_f16056c8603f_23).area = .yes ∧ ∃ k, (e check_f16056c8603f_23).category = some k ∧
      k ∉ check_f16056c8603f_23.named := other_level_iff check_f16056c8603f_23 e
example : tests check_f16056c8603f_23 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十六条（节选）　市、县（区）人民政府文化行政部门应当结合节庆、会展、民间习俗，组织开展民间传世铜鼓文化展示、展演、交流等活动。
层级履行核对
-/
def check_f16056c8603f_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化行政部门"), false, .duty, "结合节庆、会展、民间习俗，组织开展民间传世铜鼓文化展示、展演、交流等活动"⟩
theorem rule_f16056c8603f_26 (e : Evidence) :
    review check_f16056c8603f_26 e = .differentLevel ↔
    (e check_f16056c8603f_26).area = .yes ∧ ∃ k, (e check_f16056c8603f_26).category = some k ∧
      k ∉ check_f16056c8603f_26.named := other_level_iff check_f16056c8603f_26 e
example : tests check_f16056c8603f_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十一条（节选）　市、县（区）人民政府文化行政部门应当组织民间传世铜鼓文化交流，并通过与其他文化机构、高等院校或者科研机构合作等方式，开展民间传世铜鼓保护与利用、科学研究、文化传承等活动。
层级履行核对
-/
def check_f16056c8603f_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化行政部门"), false, .duty, "组织民间传世铜鼓文化交流，并通过与其他文化机构、高等院校或者科研机构合作等方式，开展民间传世铜鼓保护与利用、科学研究、文化传承等活动"⟩
theorem rule_f16056c8603f_31 (e : Evidence) :
    review check_f16056c8603f_31 e = .differentLevel ↔
    (e check_f16056c8603f_31).area = .yes ∧ ∃ k, (e check_f16056c8603f_31).category = some k ∧
      k ∉ check_f16056c8603f_31.named := other_level_iff check_f16056c8603f_31 e
example : tests check_f16056c8603f_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十四条（节选）　市、县（区）人民政府应当利用报刊、广播、电视、网络等媒体，加强民间传世铜鼓保护、传承的宣传教育工作，增强全社会的保护意识。
层级履行核对
-/
def check_f16056c8603f_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "利用报刊、广播、电视、网络等媒体，加强民间传世铜鼓保护、传承的宣传教育工作，增强全社会的保护意识"⟩
theorem rule_f16056c8603f_34 (e : Evidence) :
    review check_f16056c8603f_34 e = .differentLevel ↔
    (e check_f16056c8603f_34).area = .yes ∧ ∃ k, (e check_f16056c8603f_34).category = some k ∧
      k ∉ check_f16056c8603f_34.named := other_level_iff check_f16056c8603f_34 e
example : tests check_f16056c8603f_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第十五条（节选）　市、县（区）人民政府工业和信息化主管部门负责秸秆原料化利用相关工作，鼓励发展以秸秆为原料的产业。
层级职责核对
-/
def check_fff945b99c09_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "工业和信息化主管部门"), false, .assignment, "秸秆原料化利用相关工作，鼓励发展以秸秆为原料的产业"⟩
theorem rule_fff945b99c09_15 (e : Evidence) :
    review check_fff945b99c09_15 e = .differentLevel ↔
    (e check_fff945b99c09_15).area = .yes ∧ ∃ k, (e check_fff945b99c09_15).category = some k ∧
      k ∉ check_fff945b99c09_15.named := other_level_iff check_fff945b99c09_15 e
example : tests check_fff945b99c09_15 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
