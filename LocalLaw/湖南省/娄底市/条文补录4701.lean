import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第五条（节选）　市、县（市、区）人民政府应当为先进材料产业项目优先提供用地保障，对符合规划、不改变用途的现有工业用地提高土地利用率和增加容积率的，不增收土地价款。
层级履行核对
-/
def check_ef897582b37c_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "为先进材料产业项目优先提供用地保障，对符合规划、不改变用途的现有工业用地提高土地利用率和增加容积率的，不增收土地价款"⟩
theorem rule_ef897582b37c_5 (e : Evidence) :
    review check_ef897582b37c_5 e = .differentLevel ↔
    (e check_ef897582b37c_5).area = .yes ∧ ∃ k, (e check_ef897582b37c_5).category = some k ∧
      k ∉ check_ef897582b37c_5.named := other_level_iff check_ef897582b37c_5 e
example : tests check_ef897582b37c_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局，建设和完善地名指位标牌、公交站台、停车泊位、充电站（桩）、交通标志标线、盲道、无障碍通道、过街天桥、地下通道、公共厕所、垃圾分类处理中心、宣传栏等促进社会文明的市政公用设施、公益广告宣传设施。
层级履行核对
-/
def check_b0d5e4261d63_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "科学规划、合理布局，建设和完善地名指位标牌、公交站台、停车泊位、充电站（桩）、交通标志标线、盲道、无障碍通道、过街天桥、地下通道、公共厕所、垃圾分类处理中心、宣传栏等促进社会文明的市政公用设施、公益广告宣传设施"⟩
theorem rule_b0d5e4261d63_19 (e : Evidence) :
    review check_b0d5e4261d63_19 e = .differentLevel ↔
    (e check_b0d5e4261d63_19).area = .yes ∧ ∃ k, (e check_b0d5e4261d63_19).category = some k ∧
      k ∉ check_b0d5e4261d63_19.named := other_level_iff check_b0d5e4261d63_19 e
example : tests check_b0d5e4261d63_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
