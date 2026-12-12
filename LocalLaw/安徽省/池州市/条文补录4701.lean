import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十七条（节选）　县、区人民政府应当根据实际需要，通过兴建、委托、购买服务等方式提供犬只收留场所，配备无害化处理设施，收留走失、遗弃和有关管理部门没收的犬只等。
层级履行核对
-/
def check_97f30cab418c_27 : Rule :=
  ⟨"县、区人民政府", [.county, .district], none, false, .duty, "根据实际需要，通过兴建、委托、购买服务等方式提供犬只收留场所，配备无害化处理设施，收留走失、遗弃和有关管理部门没收的犬只等"⟩
theorem rule_97f30cab418c_27 (e : Evidence) :
    review check_97f30cab418c_27 e = .differentLevel ↔
    (e check_97f30cab418c_27).area = .yes ∧ ∃ k, (e check_97f30cab418c_27).category = some k ∧
      k ∉ check_97f30cab418c_27.named := other_level_iff check_97f30cab418c_27 e
example : tests check_97f30cab418c_27 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十四条（节选）　市、县、区人民政府可以划定禁止露天烧烤区域。
层级权限核对
-/
def check_9ddf1a8e5ec8_34 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .power, "划定禁止露天烧烤区域"⟩
theorem rule_9ddf1a8e5ec8_34 (e : Evidence) :
    review check_9ddf1a8e5ec8_34 e = .differentLevel ↔
    (e check_9ddf1a8e5ec8_34).area = .yes ∧ ∃ k, (e check_9ddf1a8e5ec8_34).category = some k ∧
      k ∉ check_9ddf1a8e5ec8_34.named := other_level_iff check_9ddf1a8e5ec8_34 e
example : tests check_9ddf1a8e5ec8_34 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
