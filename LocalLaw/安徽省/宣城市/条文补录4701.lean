import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第九条（节选）　市、县（市、区）人民政府应当依托重点旅游景区（景点）、旅游度假区、特色旅游村、康养旅游基地、风景廊道等发展民宿，打造民宿集聚区、精品民宿示范村等，促进民宿集群化发展。
层级履行核对
-/
def check_ceaa559ef4f6_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托重点旅游景区（景点）、旅游度假区、特色旅游村、康养旅游基地、风景廊道等发展民宿，打造民宿集聚区、精品民宿示范村等，促进民宿集群化发展"⟩
theorem rule_ceaa559ef4f6_9 (e : Evidence) :
    review check_ceaa559ef4f6_9 e = .differentLevel ↔
    (e check_ceaa559ef4f6_9).area = .yes ∧ ∃ k, (e check_ceaa559ef4f6_9).category = some k ∧
      k ∉ check_ceaa559ef4f6_9.named := other_level_iff check_ceaa559ef4f6_9 e
example : tests check_ceaa559ef4f6_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
