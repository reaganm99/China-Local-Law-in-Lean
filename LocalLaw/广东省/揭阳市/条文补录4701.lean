import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十四条（节选）　市、县（市、区）人民政府可以采取购买服务、项目补贴、以奖代补、合作经营等措施，鼓励和支持社会力量开展公益性阅读推广活动，提供公益性阅读推广服务，并推动社会力量参与农家书屋、社区书屋、城市书房等全民阅读服务设施的日常管理，提升其运营效率和服务水平。
层级权限核对
-/
def check_83cae6f57241_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "采取购买服务、项目补贴、以奖代补、合作经营等措施，鼓励和支持社会力量开展公益性阅读推广活动，提供公益性阅读推广服务，并推动社会力量参与农家书屋、社区书屋、城市书房等全民阅读服务设施的日常管理，提升其运营效率和服务水平"⟩
theorem rule_83cae6f57241_24 (e : Evidence) :
    review check_83cae6f57241_24 e = .differentLevel ↔
    (e check_83cae6f57241_24).area = .yes ∧ ∃ k, (e check_83cae6f57241_24).category = some k ∧
      k ∉ check_83cae6f57241_24.named := other_level_iff check_83cae6f57241_24 e
example : tests check_83cae6f57241_24 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十六条（节选）　市、县（市、区）人民政府新闻出版主管部门应当利用官方网站、新媒体公众平台或者在其他适当场所，及时公布并定期更新本行政区域内各类公共阅读服务设施的名称、位置和服务时间，以及国家机关、群团组织、公益性阅读组织开展的全民阅读服务活动等信息，方便社会公众查询和参与。
层级履行核对
-/
def check_83cae6f57241_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "新闻出版主管部门"), false, .duty, "利用官方网站、新媒体公众平台或者在其他适当场所，及时公布并定期更新本行政区域内各类公共阅读服务设施的名称、位置和服务时间，以及国家机关、群团组织、公益性阅读组织开展的全民阅读服务活动等信息，方便社会公众查询和参与"⟩
theorem rule_83cae6f57241_26 (e : Evidence) :
    review check_83cae6f57241_26 e = .differentLevel ↔
    (e check_83cae6f57241_26).area = .yes ∧ ∃ k, (e check_83cae6f57241_26).category = some k ∧
      k ∉ check_83cae6f57241_26.named := other_level_iff check_83cae6f57241_26 e
example : tests check_83cae6f57241_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第二十三条（节选）　市人民政府文化和旅游主管部门应当加强与汕头市、潮州市相关部门之间的沟通协作，通过区域会商、信息共享、联动执法等方式，提高区域潮剧保护传承水平。
层级履行核对
-/
def check_2b20791d0025_23 : Rule :=
  ⟨"市人民政府", [.city], (some "文化和旅游主管部门"), false, .duty, "加强与汕头市、潮州市相关部门之间的沟通协作，通过区域会商、信息共享、联动执法等方式，提高区域潮剧保护传承水平"⟩
theorem rule_2b20791d0025_23 (e : Evidence) :
    review check_2b20791d0025_23 e = .differentLevel ↔
    (e check_2b20791d0025_23).area = .yes ∧ ∃ k, (e check_2b20791d0025_23).category = some k ∧
      k ∉ check_2b20791d0025_23.named := other_level_iff check_2b20791d0025_23 e
example : tests check_2b20791d0025_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
