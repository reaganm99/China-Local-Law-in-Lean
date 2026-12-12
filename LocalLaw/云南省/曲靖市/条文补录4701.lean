import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十五条（节选）　县（市、区）人民政府应当通过扶持政策或者其他激励措施，引导、支持养老服务机构在老年人住所设立家庭照护床位，提供连续、稳定、专业的照护服务。
层级履行核对
-/
def check_05e5cb713eb2_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "通过扶持政策或者其他激励措施，引导、支持养老服务机构在老年人住所设立家庭照护床位，提供连续、稳定、专业的照护服务"⟩
theorem rule_05e5cb713eb2_15 (e : Evidence) :
    review check_05e5cb713eb2_15 e = .differentLevel ↔
    (e check_05e5cb713eb2_15).area = .yes ∧ ∃ k, (e check_05e5cb713eb2_15).category = some k ∧
      k ∉ check_05e5cb713eb2_15.named := other_level_iff check_05e5cb713eb2_15 e
example : tests check_05e5cb713eb2_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当制定并公布基本养老服务清单，将养老服务纳入政府购买服务指导性目录。
层级履行核对
-/
def check_05e5cb713eb2_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并公布基本养老服务清单，将养老服务纳入政府购买服务指导性目录"⟩
theorem rule_05e5cb713eb2_35 (e : Evidence) :
    review check_05e5cb713eb2_35 e = .differentLevel ↔
    (e check_05e5cb713eb2_35).area = .yes ∧ ∃ k, (e check_05e5cb713eb2_35).category = some k ∧
      k ∉ check_05e5cb713eb2_35.named := other_level_iff check_05e5cb713eb2_35 e
example : tests check_05e5cb713eb2_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第七条（节选）　市、县（市、区）人民政府应当科学规划，合理布局，建设和完善便民利民的市政公用设施、公共文化体育设施、公益广告宣传设施。
层级履行核对
-/
def check_d9f392250866_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学规划，合理布局，建设和完善便民利民的市政公用设施、公共文化体育设施、公益广告宣传设施"⟩
theorem rule_d9f392250866_7 (e : Evidence) :
    review check_d9f392250866_7 e = .differentLevel ↔
    (e check_d9f392250866_7).area = .yes ∧ ∃ k, (e check_d9f392250866_7).category = some k ∧
      k ∉ check_d9f392250866_7.named := other_level_iff check_d9f392250866_7 e
example : tests check_d9f392250866_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第八条（节选）　市、县（市、区）人民政府应当落实河湖长制，将河湖岸线保护管理纳入河湖长制管理目标。
层级履行核对
-/
def check_619024c77c1d_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "落实河湖长制，将河湖岸线保护管理纳入河湖长制管理目标"⟩
theorem rule_619024c77c1d_8 (e : Evidence) :
    review check_619024c77c1d_8 e = .differentLevel ↔
    (e check_619024c77c1d_8).area = .yes ∧ ∃ k, (e check_619024c77c1d_8).category = some k ∧
      k ∉ check_619024c77c1d_8.named := other_level_iff check_619024c77c1d_8 e
example : tests check_619024c77c1d_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十条（节选）　市、县（市、区）人民政府应当坚持集约利用岸线资源、减少对河湖岸线的占用，严格执行河湖岸线保护和利用规划。
层级履行核对
-/
def check_619024c77c1d_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持集约利用岸线资源、减少对河湖岸线的占用，严格执行河湖岸线保护和利用规划"⟩
theorem rule_619024c77c1d_20 (e : Evidence) :
    review check_619024c77c1d_20 e = .differentLevel ↔
    (e check_619024c77c1d_20).area = .yes ∧ ∃ k, (e check_619024c77c1d_20).category = some k ∧
      k ∉ check_619024c77c1d_20.named := other_level_iff check_619024c77c1d_20 e
example : tests check_619024c77c1d_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十一条（节选）　市、县（市、区）人民政府应当依照法律、法规的规定，组织水行政等主管部门将水质良好、水量稳定、适宜划定保护区的地表水体或者地下水体作为集中式饮用水水源，并根据经济社会发展需要、水资源开发利用现状和规划，进行评估和调整。
层级履行核对
-/
def check_d30f74bd1776_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依照法律、法规的规定，组织水行政等主管部门将水质良好、水量稳定、适宜划定保护区的地表水体或者地下水体作为集中式饮用水水源，并根据经济社会发展需要、水资源开发利用现状和规划，进行评估和调整"⟩
theorem rule_d30f74bd1776_11 (e : Evidence) :
    review check_d30f74bd1776_11 e = .differentLevel ↔
    (e check_d30f74bd1776_11).area = .yes ∧ ∃ k, (e check_d30f74bd1776_11).category = some k ∧
      k ∉ check_d30f74bd1776_11.named := other_level_iff check_d30f74bd1776_11 e
example : tests check_d30f74bd1776_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十二条（节选）　市、县（市、区）人民政府应当规划、建设应急水源或者备用水源，确保应急状态下的饮用水供应。
层级履行核对
-/
def check_d30f74bd1776_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划、建设应急水源或者备用水源，确保应急状态下的饮用水供应"⟩
theorem rule_d30f74bd1776_12 (e : Evidence) :
    review check_d30f74bd1776_12 e = .differentLevel ↔
    (e check_d30f74bd1776_12).area = .yes ∧ ∃ k, (e check_d30f74bd1776_12).category = some k ∧
      k ∉ check_d30f74bd1776_12.named := other_level_iff check_d30f74bd1776_12 e
example : tests check_d30f74bd1776_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强对集中式饮用水水源保护区建设项目和设施的监督管理，对集中式饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目、二级保护区内已建成的排放污染物的建设项目，责令拆除或者关闭。
层级履行核对
-/
def check_d30f74bd1776_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强对集中式饮用水水源保护区建设项目和设施的监督管理，对集中式饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目、二级保护区内已建成的排放污染物的建设项目，责令拆除或者关闭"⟩
theorem rule_d30f74bd1776_21 (e : Evidence) :
    review check_d30f74bd1776_21 e = .differentLevel ↔
    (e check_d30f74bd1776_21).area = .yes ∧ ∃ k, (e check_d30f74bd1776_21).category = some k ∧
      k ∉ check_d30f74bd1776_21.named := other_level_iff check_d30f74bd1776_21 e
example : tests check_d30f74bd1776_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
