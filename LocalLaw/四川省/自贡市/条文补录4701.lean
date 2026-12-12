import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第九条（节选）　市、县（区）人民政府应当依托四川省一体化政务服务平台，健全惠企政策直达快享机制。
层级履行核对
-/
def check_998a481e4706_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托四川省一体化政务服务平台，健全惠企政策直达快享机制"⟩
theorem rule_998a481e4706_9 (e : Evidence) :
    review check_998a481e4706_9 e = .differentLevel ↔
    (e check_998a481e4706_9).area = .yes ∧ ∃ k, (e check_998a481e4706_9).category = some k ∧
      k ∉ check_998a481e4706_9.named := other_level_iff check_998a481e4706_9 e
example : tests check_998a481e4706_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十三条（节选）　市、县级人民政府应当将彩灯文化融入城乡规划和建设，优化彩灯产业布局，推动彩灯文化特色园区、街区、小镇等建设，打造彩灯之城。
层级履行核对
-/
def check_0c4a4018ba94_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将彩灯文化融入城乡规划和建设，优化彩灯产业布局，推动彩灯文化特色园区、街区、小镇等建设，打造彩灯之城"⟩
theorem rule_0c4a4018ba94_23 (e : Evidence) :
    review check_0c4a4018ba94_23 e = .differentLevel ↔
    (e check_0c4a4018ba94_23).area = .yes ∧ ∃ k, (e check_0c4a4018ba94_23).category = some k ∧
      k ∉ check_0c4a4018ba94_23.named := other_level_iff check_0c4a4018ba94_23 e
example : tests check_0c4a4018ba94_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十条（节选）　市、县级人民政府应当在保护宣传日集中组织开展恐龙地质遗迹保护科学普及、研讨交流、文化和旅游推广等活动。
层级履行核对
-/
def check_270f8c71081a_20 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在保护宣传日集中组织开展恐龙地质遗迹保护科学普及、研讨交流、文化和旅游推广等活动"⟩
theorem rule_270f8c71081a_20 (e : Evidence) :
    review check_270f8c71081a_20 e = .differentLevel ↔
    (e check_270f8c71081a_20).area = .yes ∧ ∃ k, (e check_270f8c71081a_20).category = some k ∧
      k ∉ check_270f8c71081a_20.named := other_level_iff check_270f8c71081a_20 e
example : tests check_270f8c71081a_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
