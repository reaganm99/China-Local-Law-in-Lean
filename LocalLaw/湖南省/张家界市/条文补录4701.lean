import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第十条（节选）　市、县（区）人民政府应当每五年组织一次古树名木普查，建立健全古树名木身份证信息管理系统、资源和健康档案，建立动态数据库，及时发布和更新资源状况信息。
层级履行核对
-/
def check_2a9fef91f002_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "每五年组织一次古树名木普查，建立健全古树名木身份证信息管理系统、资源和健康档案，建立动态数据库，及时发布和更新资源状况信息"⟩
theorem rule_2a9fef91f002_10 (e : Evidence) :
    review check_2a9fef91f002_10 e = .differentLevel ↔
    (e check_2a9fef91f002_10).area = .yes ∧ ∃ k, (e check_2a9fef91f002_10).category = some k ∧
      k ∉ check_2a9fef91f002_10.named := other_level_iff check_2a9fef91f002_10 e
example : tests check_2a9fef91f002_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第五条（节选）　乡镇人民政府负责本辖区内扬尘污染防治工作，制定扬尘污染控制区域的目标和措施，对本辖区的扬尘污染违法行为及时予以制止，并向市或者区县有关部门报告，配合有关部门进行查处。
层级职责核对
-/
def check_9cc4ad6b4b80_5 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .assignment, "本辖区内扬尘污染防治工作，制定扬尘污染控制区域的目标和措施，对本辖区的扬尘污染违法行为及时予以制止，并向市或者区县有关部门报告，配合有关部门进行查处"⟩
theorem rule_9cc4ad6b4b80_5 (e : Evidence) :
    review check_9cc4ad6b4b80_5 e = .differentLevel ↔
    (e check_9cc4ad6b4b80_5).area = .yes ∧ ∃ k, (e check_9cc4ad6b4b80_5).category = some k ∧
      k ∉ check_9cc4ad6b4b80_5.named := other_level_iff check_9cc4ad6b4b80_5 e
example : tests check_9cc4ad6b4b80_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十三条（节选）　市、县（区）人民政府应当对属于公共财政支出范围的文明行为促进工作，给予经费保障。
层级履行核对
-/
def check_6ec67b33b8f9_33 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对属于公共财政支出范围的文明行为促进工作，给予经费保障"⟩
theorem rule_6ec67b33b8f9_33 (e : Evidence) :
    review check_6ec67b33b8f9_33 e = .differentLevel ↔
    (e check_6ec67b33b8f9_33).area = .yes ∧ ∃ k, (e check_6ec67b33b8f9_33).category = some k ∧
      k ∉ check_6ec67b33b8f9_33.named := other_level_iff check_6ec67b33b8f9_33 e
example : tests check_6ec67b33b8f9_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十四条（节选）　市、县（区）人民政府有关部门可以招募志愿者或者聘请文明行为义务劝导员、监督员，协助做好文明行为宣传、教育和不文明行为制止、劝阻等工作，并做到言行文明。
层级权限核对
-/
def check_6ec67b33b8f9_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .power, "招募志愿者或者聘请文明行为义务劝导员、监督员，协助做好文明行为宣传、教育和不文明行为制止、劝阻等工作，并做到言行文明"⟩
theorem rule_6ec67b33b8f9_34 (e : Evidence) :
    review check_6ec67b33b8f9_34 e = .differentLevel ↔
    (e check_6ec67b33b8f9_34).area = .yes ∧ ∃ k, (e check_6ec67b33b8f9_34).category = some k ∧
      k ∉ check_6ec67b33b8f9_34.named := other_level_iff check_6ec67b33b8f9_34 e
example : tests check_6ec67b33b8f9_34 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第六条（节选）　县（区）人民政府应当建立溶洞天坑长效保护机制；
层级履行核对
-/
def check_a98499dcb083_6 : Rule :=
  ⟨"县（区）人民政府", [.county, .district], none, false, .duty, "建立溶洞天坑长效保护机制"⟩
theorem rule_a98499dcb083_6 (e : Evidence) :
    review check_a98499dcb083_6 e = .differentLevel ↔
    (e check_a98499dcb083_6).area = .yes ∧ ∃ k, (e check_a98499dcb083_6).category = some k ∧
      k ∉ check_a98499dcb083_6.named := other_level_iff check_a98499dcb083_6 e
example : tests check_a98499dcb083_6 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
