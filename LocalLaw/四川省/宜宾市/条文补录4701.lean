import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十七条（节选）　市、县级人民政府应当建立以公共财政为主体，乡镇自筹、社会捐赠、社会资本参与等相结合的农村生活垃圾治理资金保障机制。
层级履行核对
-/
def check_b4f1c5c264b9_17 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立以公共财政为主体，乡镇自筹、社会捐赠、社会资本参与等相结合的农村生活垃圾治理资金保障机制"⟩
theorem rule_b4f1c5c264b9_17 (e : Evidence) :
    review check_b4f1c5c264b9_17 e = .differentLevel ↔
    (e check_b4f1c5c264b9_17).area = .yes ∧ ∃ k, (e check_b4f1c5c264b9_17).category = some k ∧
      k ∉ check_b4f1c5c264b9_17.named := other_level_iff check_b4f1c5c264b9_17 e
example : tests check_b4f1c5c264b9_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第二十三条（节选）　市、县级人民政府城镇绿化建设管理主管部门应当对城镇绿地种类、分布、权属、养护等情况进行定期普查，建立数字化绿化资源档案并及时更新。
层级履行核对
-/
def check_861b96fa9ff0_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "城镇绿化建设管理主管部门"), false, .duty, "对城镇绿地种类、分布、权属、养护等情况进行定期普查，建立数字化绿化资源档案并及时更新"⟩
theorem rule_861b96fa9ff0_23 (e : Evidence) :
    review check_861b96fa9ff0_23 e = .differentLevel ↔
    (e check_861b96fa9ff0_23).area = .yes ∧ ∃ k, (e check_861b96fa9ff0_23).category = some k ∧
      k ∉ check_861b96fa9ff0_23.named := other_level_iff check_861b96fa9ff0_23 e
example : tests check_861b96fa9ff0_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十六条（节选）　市、县级人民政府应当建立不文明行为举报申诉工作平台，受理单位和个人对不文明行为的投诉、举报或者申诉。
层级履行核对
-/
def check_614c6c0a2801_36 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立不文明行为举报申诉工作平台，受理单位和个人对不文明行为的投诉、举报或者申诉"⟩
theorem rule_614c6c0a2801_36 (e : Evidence) :
    review check_614c6c0a2801_36 e = .differentLevel ↔
    (e check_614c6c0a2801_36).area = .yes ∧ ∃ k, (e check_614c6c0a2801_36).category = some k ∧
      k ∉ check_614c6c0a2801_36.named := other_level_iff check_614c6c0a2801_36 e
example : tests check_614c6c0a2801_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十条（节选）　市、县级人民政府应当采取控源、截污、修复、治理等措施，通过实施山水林田湖草生态修复工程，持续提升宜宾市行政区域内长江、金沙江、岷江的干流、支流及其两岸生态环境质量。
层级履行核对
-/
def check_bfd71880517c_30 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取控源、截污、修复、治理等措施，通过实施山水林田湖草生态修复工程，持续提升宜宾市行政区域内长江、金沙江、岷江的干流、支流及其两岸生态环境质量"⟩
theorem rule_bfd71880517c_30 (e : Evidence) :
    review check_bfd71880517c_30 e = .differentLevel ↔
    (e check_bfd71880517c_30).area = .yes ∧ ∃ k, (e check_bfd71880517c_30).category = some k ∧
      k ∉ check_bfd71880517c_30.named := other_level_iff check_bfd71880517c_30 e
example : tests check_bfd71880517c_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十一条（节选）　市、县级人民政府应当对白酒历史文化保护区及其周边的大气污染源实施综合整治，改善区域环境空气质量。
层级履行核对
-/
def check_bfd71880517c_31 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对白酒历史文化保护区及其周边的大气污染源实施综合整治，改善区域环境空气质量"⟩
theorem rule_bfd71880517c_31 (e : Evidence) :
    review check_bfd71880517c_31 e = .differentLevel ↔
    (e check_bfd71880517c_31).area = .yes ∧ ∃ k, (e check_bfd71880517c_31).category = some k ∧
      k ∉ check_bfd71880517c_31.named := other_level_iff check_bfd71880517c_31 e
example : tests check_bfd71880517c_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十二条（节选）　市、县级人民政府应当对白酒历史文化保护区及其周边开展土壤污染现状调查、土壤污染治理修复等工作。
层级履行核对
-/
def check_bfd71880517c_32 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对白酒历史文化保护区及其周边开展土壤污染现状调查、土壤污染治理修复等工作"⟩
theorem rule_bfd71880517c_32 (e : Evidence) :
    review check_bfd71880517c_32 e = .differentLevel ↔
    (e check_bfd71880517c_32).area = .yes ∧ ∃ k, (e check_bfd71880517c_32).category = some k ∧
      k ∉ check_bfd71880517c_32.named := other_level_iff check_bfd71880517c_32 e
example : tests check_bfd71880517c_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十三条（节选）　市、县级人民政府应当对酿酒专用粮生产区域进行保护，改善生态环境，提升环境质量。
层级履行核对
-/
def check_bfd71880517c_33 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对酿酒专用粮生产区域进行保护，改善生态环境，提升环境质量"⟩
theorem rule_bfd71880517c_33 (e : Evidence) :
    review check_bfd71880517c_33 e = .differentLevel ↔
    (e check_bfd71880517c_33).area = .yes ∧ ∃ k, (e check_bfd71880517c_33).category = some k ∧
      k ∉ check_bfd71880517c_33.named := other_level_iff check_bfd71880517c_33 e
example : tests check_bfd71880517c_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十七条（节选）　市、县级人民政府应当结合特色早茶核心区和川红工夫红茶集中发展区建设，制定茶产业发展计划和促进措施，统筹推进茶文化、茶产业、茶科技融合发展。
层级履行核对
-/
def check_e092c89d0bea_17 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合特色早茶核心区和川红工夫红茶集中发展区建设，制定茶产业发展计划和促进措施，统筹推进茶文化、茶产业、茶科技融合发展"⟩
theorem rule_e092c89d0bea_17 (e : Evidence) :
    review check_e092c89d0bea_17 e = .differentLevel ↔
    (e check_e092c89d0bea_17).area = .yes ∧ ∃ k, (e check_e092c89d0bea_17).category = some k ∧
      k ∉ check_e092c89d0bea_17.named := other_level_iff check_e092c89d0bea_17 e
example : tests check_e092c89d0bea_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第二十七条（节选）　市、县级人民政府应当结合违法建设防控和查处的实际需要，通过建立健全联合执法、社会参与、奖惩等工作机制，依法开展违法建设综合治理工作。
层级履行核对
-/
def check_dbf9364c4ded_27 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合违法建设防控和查处的实际需要，通过建立健全联合执法、社会参与、奖惩等工作机制，依法开展违法建设综合治理工作"⟩
theorem rule_dbf9364c4ded_27 (e : Evidence) :
    review check_dbf9364c4ded_27 e = .differentLevel ↔
    (e check_dbf9364c4ded_27).area = .yes ∧ ∃ k, (e check_dbf9364c4ded_27).category = some k ∧
      k ∉ check_dbf9364c4ded_27.named := other_level_iff check_dbf9364c4ded_27 e
example : tests check_dbf9364c4ded_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
