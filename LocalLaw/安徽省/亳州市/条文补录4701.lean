import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第六条（节选）　市、县（区）人民政府应当实行网格化管理制度，将城市市容和环境卫生工作纳入城市数字化管理系统，提升城市市容和环境卫生智能化、精细化管理水平。
层级履行核对
-/
def check_ba2e2f132241_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "实行网格化管理制度，将城市市容和环境卫生工作纳入城市数字化管理系统，提升城市市容和环境卫生智能化、精细化管理水平"⟩
theorem rule_ba2e2f132241_6 (e : Evidence) :
    review check_ba2e2f132241_6 e = .differentLevel ↔
    (e check_ba2e2f132241_6).area = .yes ∧ ∃ k, (e check_ba2e2f132241_6).category = some k ∧
      k ∉ check_ba2e2f132241_6.named := other_level_iff check_ba2e2f132241_6 e
example : tests check_ba2e2f132241_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十三条（节选）　市、县人民政府应当根据国家城市容貌标准，结合本地实际，制定严于国家规定的城市容貌标准。
层级履行核对
-/
def check_ba2e2f132241_13 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "根据国家城市容貌标准，结合本地实际，制定严于国家规定的城市容貌标准"⟩
theorem rule_ba2e2f132241_13 (e : Evidence) :
    review check_ba2e2f132241_13 e = .differentLevel ↔
    (e check_ba2e2f132241_13).area = .yes ∧ ∃ k, (e check_ba2e2f132241_13).category = some k ∧
      k ∉ check_ba2e2f132241_13.named := other_level_iff check_ba2e2f132241_13 e
example : tests check_ba2e2f132241_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十二条（节选）　市、县（区）人民政府应当组织相关部门，定期研究城市道路交通秩序管理工作，评估城市道路交通秩序状况，及时制定道路交通拥堵处置方案、治理措施并组织实施。
层级履行核对
-/
def check_cec91aac5cfd_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "组织相关部门，定期研究城市道路交通秩序管理工作，评估城市道路交通秩序状况，及时制定道路交通拥堵处置方案、治理措施并组织实施"⟩
theorem rule_cec91aac5cfd_22 (e : Evidence) :
    review check_cec91aac5cfd_22 e = .differentLevel ↔
    (e check_cec91aac5cfd_22).area = .yes ∧ ∃ k, (e check_cec91aac5cfd_22).category = some k ∧
      k ∉ check_cec91aac5cfd_22.named := other_level_iff check_cec91aac5cfd_22 e
example : tests check_cec91aac5cfd_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当完善环境卫生、公共秩序、交通出行、文化体育、无障碍环境等公共服务设施，为践行文明行为提供保障。
层级履行核对
-/
def check_6f4199595f01_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "完善环境卫生、公共秩序、交通出行、文化体育、无障碍环境等公共服务设施，为践行文明行为提供保障"⟩
theorem rule_6f4199595f01_16 (e : Evidence) :
    review check_6f4199595f01_16 e = .differentLevel ↔
    (e check_6f4199595f01_16).area = .yes ∧ ∃ k, (e check_6f4199595f01_16).category = some k ∧
      k ∉ check_6f4199595f01_16.named := other_level_iff check_6f4199595f01_16 e
example : tests check_6f4199595f01_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十条（节选）　市、县（区）人民政府应当按照职责范围对亳州老街、曹操地下运兵道、曹操宗族墓群、汤王古墓遗址、八角台遗址、花戏楼、华祖庵、古井贡酒酿造遗址、天静宫、尉迟寺遗址、万佛塔、庄子祠以及其他适宜整体保护和利用的旅游资源，统筹组织编制旅游发展专项规划。
层级履行核对
-/
def check_a488190405c7_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照职责范围对亳州老街、曹操地下运兵道、曹操宗族墓群、汤王古墓遗址、八角台遗址、花戏楼、华祖庵、古井贡酒酿造遗址、天静宫、尉迟寺遗址、万佛塔、庄子祠以及其他适宜整体保护和利用的旅游资源，统筹组织编制旅游发展专项规划"⟩
theorem rule_a488190405c7_10 (e : Evidence) :
    review check_a488190405c7_10 e = .differentLevel ↔
    (e check_a488190405c7_10).area = .yes ∧ ∃ k, (e check_a488190405c7_10).category = some k ∧
      k ∉ check_a488190405c7_10.named := other_level_iff check_a488190405c7_10 e
example : tests check_a488190405c7_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十三条（节选）　市、县（区）人民政府应当对点状分布的小面积自然湿地和具有生态价值的人工湿地进行保护和修复，对主要河道两侧滩涂低洼地蓄水造湿，提高湿地生态系统质量。
层级履行核对
-/
def check_3268dfc660fc_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对点状分布的小面积自然湿地和具有生态价值的人工湿地进行保护和修复，对主要河道两侧滩涂低洼地蓄水造湿，提高湿地生态系统质量"⟩
theorem rule_3268dfc660fc_13 (e : Evidence) :
    review check_3268dfc660fc_13 e = .differentLevel ↔
    (e check_3268dfc660fc_13).area = .yes ∧ ∃ k, (e check_3268dfc660fc_13).category = some k ∧
      k ∉ check_3268dfc660fc_13.named := other_level_iff check_3268dfc660fc_13 e
example : tests check_3268dfc660fc_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
