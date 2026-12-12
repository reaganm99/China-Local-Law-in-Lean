import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十条（节选）　市、县（市、区）人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，按照优先保障城乡居民饮用水的要求，对集中式饮用水水源地进行统筹规划，将符合饮用水水源水质标准、水量满足城乡饮用水需求、适宜划定保护区的地表水体或者地下水体确定为集中式饮用水水源地，优先利用地表水，严格控制开采地下水。
层级履行核对
-/
def check_98ccfe2faed2_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本行政区域经济社会发展需要和水资源开发利用现状，按照优先保障城乡居民饮用水的要求，对集中式饮用水水源地进行统筹规划，将符合饮用水水源水质标准、水量满足城乡饮用水需求、适宜划定保护区的地表水体或者地下水体确定为集中式饮用水水源地，优先利用地表水，严格控制开采地下水"⟩
theorem rule_98ccfe2faed2_10 (e : Evidence) :
    review check_98ccfe2faed2_10 e = .differentLevel ↔
    (e check_98ccfe2faed2_10).area = .yes ∧ ∃ k, (e check_98ccfe2faed2_10).category = some k ∧
      k ∉ check_98ccfe2faed2_10.named := other_level_iff check_98ccfe2faed2_10 e
example : tests check_98ccfe2faed2_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织有关部门，根据保护集中式饮用水水源的实际需要，在集中式饮用水水源二级保护区、准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体。
层级履行核对
-/
def check_98ccfe2faed2_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门，根据保护集中式饮用水水源的实际需要，在集中式饮用水水源二级保护区、准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体"⟩
theorem rule_98ccfe2faed2_24 (e : Evidence) :
    review check_98ccfe2faed2_24 e = .differentLevel ↔
    (e check_98ccfe2faed2_24).area = .yes ∧ ∃ k, (e check_98ccfe2faed2_24).category = some k ∧
      k ∉ check_98ccfe2faed2_24.named := other_level_iff check_98ccfe2faed2_24 e
example : tests check_98ccfe2faed2_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当根据情况及时启动应急预案响应，采取有效措施，保障集中式饮用水安全。
层级履行核对
-/
def check_98ccfe2faed2_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据情况及时启动应急预案响应，采取有效措施，保障集中式饮用水安全"⟩
theorem rule_98ccfe2faed2_28 (e : Evidence) :
    review check_98ccfe2faed2_28 e = .differentLevel ↔
    (e check_98ccfe2faed2_28).area = .yes ∧ ∃ k, (e check_98ccfe2faed2_28).category = some k ∧
      k ∉ check_98ccfe2faed2_28.named := other_level_iff check_98ccfe2faed2_28 e
example : tests check_98ccfe2faed2_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
