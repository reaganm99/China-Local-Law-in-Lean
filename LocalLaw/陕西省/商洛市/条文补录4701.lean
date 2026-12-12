import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第九条（节选）　市、县（区）人民政府应当根据保护饮水水源的需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮水水体，确保饮水安全。
层级履行核对
-/
def check_fa45f9e20bd7_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据保护饮水水源的需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮水水体，确保饮水安全"⟩
theorem rule_fa45f9e20bd7_9 (e : Evidence) :
    review check_fa45f9e20bd7_9 e = .differentLevel ↔
    (e check_fa45f9e20bd7_9).area = .yes ∧ ∃ k, (e check_fa45f9e20bd7_9).category = some k ∧
      k ∉ check_fa45f9e20bd7_9.named := other_level_iff check_fa45f9e20bd7_9 e
example : tests check_fa45f9e20bd7_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十一条（节选）　市、县（区）人民政府应当保障城市排水设施新增建设用地需求。
层级履行核对
-/
def check_25738959af5e_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保障城市排水设施新增建设用地需求"⟩
theorem rule_25738959af5e_11 (e : Evidence) :
    review check_25738959af5e_11 e = .differentLevel ↔
    (e check_25738959af5e_11).area = .yes ∧ ∃ k, (e check_25738959af5e_11).category = some k ∧
      k ∉ check_25738959af5e_11.named := other_level_iff check_25738959af5e_11 e
example : tests check_25738959af5e_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十三条（节选）　市人民政府生态环境主管部门负责组织建设与管理本行政区域的大气环境质量和大气污染源监测网络，开展大气环境质量和大气污染源监测。
层级职责核对
-/
def check_b5e6b62656eb_13 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域的大气环境质量和大气污染源监测网络，开展大气环境质量和大气污染源监测"⟩
theorem rule_b5e6b62656eb_13 (e : Evidence) :
    review check_b5e6b62656eb_13 e = .differentLevel ↔
    (e check_b5e6b62656eb_13).area = .yes ∧ ∃ k, (e check_b5e6b62656eb_13).category = some k ∧
      k ∉ check_b5e6b62656eb_13.named := other_level_iff check_b5e6b62656eb_13 e
example : tests check_b5e6b62656eb_13 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第六条（节选）　市、县（区）人民政府及其相关部门应当通过报刊、广播、电视、网络等媒体，加强海绵城市建设宣传，引导全社会积极参与海绵城市建设管理相关活动。
层级履行核对
-/
def check_1b6df95c55ff_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "相关部门"), true, .duty, "通过报刊、广播、电视、网络等媒体，加强海绵城市建设宣传，引导全社会积极参与海绵城市建设管理相关活动"⟩
theorem rule_1b6df95c55ff_6 (e : Evidence) :
    review check_1b6df95c55ff_6 e = .differentLevel ↔
    (e check_1b6df95c55ff_6).area = .yes ∧ ∃ k, (e check_1b6df95c55ff_6).category = some k ∧
      k ∉ check_1b6df95c55ff_6.named := other_level_iff check_1b6df95c55ff_6 e
example : tests check_1b6df95c55ff_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十条（节选）　市人民政府文化主管部门应当加强与汉中市、安康市相关部门之间的工作协作，通过区域会商、信息共享等方式，提高陕南民歌保护传承发展水平。
层级履行核对
-/
def check_b5ce8fb7e257_20 : Rule :=
  ⟨"市人民政府", [.city], (some "文化主管部门"), false, .duty, "加强与汉中市、安康市相关部门之间的工作协作，通过区域会商、信息共享等方式，提高陕南民歌保护传承发展水平"⟩
theorem rule_b5ce8fb7e257_20 (e : Evidence) :
    review check_b5ce8fb7e257_20 e = .differentLevel ↔
    (e check_b5ce8fb7e257_20).area = .yes ∧ ∃ k, (e check_b5ce8fb7e257_20).category = some k ∧
      k ∉ check_b5ce8fb7e257_20.named := other_level_iff check_b5ce8fb7e257_20 e
example : tests check_b5ce8fb7e257_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
