import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第四条（节选）　市、县（市、区）人民政府负责组织、指导、监督、保障城乡基层网格化服务管理工作，将城乡基层网格化服务管理工作经费列入本级财政预算，督促有关部门依法履行监督管理职责。
层级职责核对
-/
def check_8b3dcc4daedd_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织、指导、监督、保障城乡基层网格化服务管理工作，将城乡基层网格化服务管理工作经费列入本级财政预算，督促有关部门依法履行监督管理职责"⟩
theorem rule_8b3dcc4daedd_4 (e : Evidence) :
    review check_8b3dcc4daedd_4 e = .differentLevel ↔
    (e check_8b3dcc4daedd_4).area = .yes ∧ ∃ k, (e check_8b3dcc4daedd_4).category = some k ∧
      k ∉ check_8b3dcc4daedd_4.named := other_level_iff check_8b3dcc4daedd_4 e
example : tests check_8b3dcc4daedd_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将生活垃圾管理及污染环境防治情况纳入环境状况和环境保护目标完成情况年度报告，每年向本级人民代表大会或者人民代表大会常务委员会报告，依法接受监督。
层级履行核对
-/
def check_6192db53dcf2_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将生活垃圾管理及污染环境防治情况纳入环境状况和环境保护目标完成情况年度报告，每年向本级人民代表大会或者人民代表大会常务委员会报告，依法接受监督"⟩
theorem rule_6192db53dcf2_27 (e : Evidence) :
    review check_6192db53dcf2_27 e = .differentLevel ↔
    (e check_6192db53dcf2_27).area = .yes ∧ ∃ k, (e check_6192db53dcf2_27).category = some k ∧
      k ∉ check_6192db53dcf2_27.named := other_level_iff check_6192db53dcf2_27 e
example : tests check_6192db53dcf2_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立健全跨区协作工作机制，共同研究和解决暴雨灾害预警与响应工作中的重大或者紧急问题，实时共享暴雨灾害预警信息，加强会商研判，并做好联合调度等响应措施的相互衔接，加强应急救援协作。
层级履行核对
-/
def check_c983fd148268_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全跨区协作工作机制，共同研究和解决暴雨灾害预警与响应工作中的重大或者紧急问题，实时共享暴雨灾害预警信息，加强会商研判，并做好联合调度等响应措施的相互衔接，加强应急救援协作"⟩
theorem rule_c983fd148268_23 (e : Evidence) :
    review check_c983fd148268_23 e = .differentLevel ↔
    (e check_c983fd148268_23).area = .yes ∧ ∃ k, (e check_c983fd148268_23).category = some k ∧
      k ∉ check_c983fd148268_23.named := other_level_iff check_c983fd148268_23 e
example : tests check_c983fd148268_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当落实国家和省粮食最低收购价政策，采取保费补贴等措施，鼓励保险机构开发水稻、玉米等粮食作物的完全成本保险、种植收入保险和地方优势特色农产品保险等政策性农业保险品种，降低农业生产经营风险，保障种粮收入稳定。
层级履行核对
-/
def check_c8a1bde6f8be_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "落实国家和省粮食最低收购价政策，采取保费补贴等措施，鼓励保险机构开发水稻、玉米等粮食作物的完全成本保险、种植收入保险和地方优势特色农产品保险等政策性农业保险品种，降低农业生产经营风险，保障种粮收入稳定"⟩
theorem rule_c8a1bde6f8be_21 (e : Evidence) :
    review check_c8a1bde6f8be_21 e = .differentLevel ↔
    (e check_c8a1bde6f8be_21).area = .yes ∧ ∃ k, (e check_c8a1bde6f8be_21).category = some k ∧
      k ∉ check_c8a1bde6f8be_21.named := other_level_iff check_c8a1bde6f8be_21 e
example : tests check_c8a1bde6f8be_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
