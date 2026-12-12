import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十一条（节选）　市、县人民政府应当依托晋中文化生态保护区，并利用国家级文化生态保护区政策，促进平遥推光漆器髹饰技艺的传承与保护。
层级履行核对
-/
def check_bee3c3390662_11 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "依托晋中文化生态保护区，并利用国家级文化生态保护区政策，促进平遥推光漆器髹饰技艺的传承与保护"⟩
theorem rule_bee3c3390662_11 (e : Evidence) :
    review check_bee3c3390662_11 e = .differentLevel ↔
    (e check_bee3c3390662_11).area = .yes ∧ ∃ k, (e check_bee3c3390662_11).category = some k ∧
      k ∉ check_bee3c3390662_11.named := other_level_iff check_bee3c3390662_11 e
example : tests check_bee3c3390662_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二十四条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当为农村建筑工匠免费提供专业技能、安全防护知识等培训，建立农村建筑工匠名录和信用档案，统一向社会公布。
层级履行核对
-/
def check_866070201625_24 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .duty, "为农村建筑工匠免费提供专业技能、安全防护知识等培训，建立农村建筑工匠名录和信用档案，统一向社会公布"⟩
theorem rule_866070201625_24 (e : Evidence) :
    review check_866070201625_24 e = .differentLevel ↔
    (e check_866070201625_24).area = .yes ∧ ∃ k, (e check_866070201625_24).category = some k ∧
      k ∉ check_866070201625_24.named := other_level_iff check_866070201625_24 e
example : tests check_866070201625_24 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第三十条（节选）　市、县人民政府应当加强与周边市、县的交流合作，依托红色文化遗址，共同开展红色文化研究、文艺创作、馆际交流、红色旅游等活动，推动红色文化保护利用协同发展。
层级履行核对
-/
def check_833689853cc3_30 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "加强与周边市、县的交流合作，依托红色文化遗址，共同开展红色文化研究、文艺创作、馆际交流、红色旅游等活动，推动红色文化保护利用协同发展"⟩
theorem rule_833689853cc3_30 (e : Evidence) :
    review check_833689853cc3_30 e = .differentLevel ↔
    (e check_833689853cc3_30).area = .yes ∧ ∃ k, (e check_833689853cc3_30).category = some k ∧
      k ∉ check_833689853cc3_30.named := other_level_iff check_833689853cc3_30 e
example : tests check_833689853cc3_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第八条（节选）　市、县人民政府文化和旅游主管部门应当对涉及平遥牛肉传统加工技艺的饮食文化、民风民俗、故事传说等文化遗产进行搜集、研究和整理，实现数字化保护。
层级履行核对
-/
def check_57375bba726f_8 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "文化和旅游主管部门"), false, .duty, "对涉及平遥牛肉传统加工技艺的饮食文化、民风民俗、故事传说等文化遗产进行搜集、研究和整理，实现数字化保护"⟩
theorem rule_57375bba726f_8 (e : Evidence) :
    review check_57375bba726f_8 e = .differentLevel ↔
    (e check_57375bba726f_8).area = .yes ∧ ∃ k, (e check_57375bba726f_8).category = some k ∧
      k ∉ check_57375bba726f_8.named := other_level_iff check_57375bba726f_8 e
example : tests check_57375bba726f_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将扬尘污染应急措施纳入大气污染应急预案。
层级履行核对
-/
def check_8ae9c336785c_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将扬尘污染应急措施纳入大气污染应急预案"⟩
theorem rule_8ae9c336785c_27 (e : Evidence) :
    review check_8ae9c336785c_27 e = .differentLevel ↔
    (e check_8ae9c336785c_27).area = .yes ∧ ∃ k, (e check_8ae9c336785c_27).category = some k ∧
      k ∉ check_8ae9c336785c_27.named := other_level_iff check_8ae9c336785c_27 e
example : tests check_8ae9c336785c_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第三十五条（节选）　市、县（市、区）人民政府市场监督管理部门应当建立电梯安全监督管理举报制度，公布举报电话、通讯地址、电子邮箱和网络举报平台等，接收并及时处理对电梯安全违法行为或者电梯事故隐患的投诉、举报。
层级履行核对
-/
def check_8d97717d95e4_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "建立电梯安全监督管理举报制度，公布举报电话、通讯地址、电子邮箱和网络举报平台等，接收并及时处理对电梯安全违法行为或者电梯事故隐患的投诉、举报"⟩
theorem rule_8d97717d95e4_35 (e : Evidence) :
    review check_8d97717d95e4_35 e = .differentLevel ↔
    (e check_8d97717d95e4_35).area = .yes ∧ ∃ k, (e check_8d97717d95e4_35).category = some k ∧
      k ∉ check_8d97717d95e4_35.named := other_level_iff check_8d97717d95e4_35 e
example : tests check_8d97717d95e4_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织水行政、生态环境、供水等主管部门，将符合饮用水水源标准、水量能够满足城乡饮用水需求、适宜划定保护区的地域确定为集中式饮用水水源地。
层级履行核对
-/
def check_a0f77e9bab36_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织水行政、生态环境、供水等主管部门，将符合饮用水水源标准、水量能够满足城乡饮用水需求、适宜划定保护区的地域确定为集中式饮用水水源地"⟩
theorem rule_a0f77e9bab36_9 (e : Evidence) :
    review check_a0f77e9bab36_9 e = .differentLevel ↔
    (e check_a0f77e9bab36_9).area = .yes ∧ ∃ k, (e check_a0f77e9bab36_9).category = some k ∧
      k ∉ check_a0f77e9bab36_9.named := other_level_iff check_a0f77e9bab36_9 e
example : tests check_a0f77e9bab36_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当组织生态环境等主管部门，对集中式饮用水水源保护区、地下水型饮用水源补给区以及供水单位周边区域的环境状况和污染风险开展调查评估，筛查污染风险因素，并采取相应的风险防范措施。
层级履行核对
-/
def check_a0f77e9bab36_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织生态环境等主管部门，对集中式饮用水水源保护区、地下水型饮用水源补给区以及供水单位周边区域的环境状况和污染风险开展调查评估，筛查污染风险因素，并采取相应的风险防范措施"⟩
theorem rule_a0f77e9bab36_20 (e : Evidence) :
    review check_a0f77e9bab36_20 e = .differentLevel ↔
    (e check_a0f77e9bab36_20).area = .yes ∧ ∃ k, (e check_a0f77e9bab36_20).category = some k ∧
      k ∉ check_a0f77e9bab36_20.named := other_level_iff check_a0f77e9bab36_20 e
example : tests check_a0f77e9bab36_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
