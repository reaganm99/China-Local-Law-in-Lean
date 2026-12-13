import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十一条（节选）　市、区（县）人民政府应当对实施本条例情况进行监督检查，
对字限定与同案行为核对
-/
def check_e38a1a1b5c30_11 : Rule :=
  ⟨"市、区（县）人民政府", false, .regarding, "实施本条例情况", "进行", "监督检查"⟩
theorem rule_e38a1a1b5c30_11 (e : Evidence) :
    review check_e38a1a1b5c30_11 e = .matched ↔ confirmed check_e38a1a1b5c30_11 e :=
  matched_iff check_e38a1a1b5c30_11 e
example : tests check_e38a1a1b5c30_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十二条（节选）　编制立法规划和立法计划，应当对征集的立法建议项目进行科学论证评估，
对字限定与同案行为核对
-/
def check_4fb05441b184_52 : Rule :=
  ⟨"编制立法规划和立法计划，", false, .regarding, "征集的立法建议项目", "进行", "科学论证评估"⟩
theorem rule_4fb05441b184_52 (e : Evidence) :
    review check_4fb05441b184_52 e = .matched ↔ confirmed check_4fb05441b184_52 e :=
  matched_iff check_4fb05441b184_52 e
example : tests check_4fb05441b184_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十一条（节选）　物业服务企业应当在显著位置公示服务内容、服务标准、收费项目、计费方式、收费标准等有关事项。
在字限定与同案行为核对
-/
def check_5a700e25ed78_51 : Rule :=
  ⟨"物业服务企业", false, .setting, "显著位置", "公示", "服务内容、服务标准、收费项目、计费方式、收费标准等有关事项"⟩
theorem rule_5a700e25ed78_51 (e : Evidence) :
    review check_5a700e25ed78_51 e = .matched ↔ confirmed check_5a700e25ed78_51 e :=
  matched_iff check_5a700e25ed78_51 e
example : tests check_5a700e25ed78_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十六条（节选）　邮政企业、快递企业应当对其从业人员加强法治教育、职业道德教育和业务技能培训。
对字限定与同案行为核对
-/
def check_eb4dafc7cff9_16 : Rule :=
  ⟨"邮政企业、快递企业", false, .regarding, "其从业人员", "加强", "法治教育、职业道德教育和业务技能培训"⟩
theorem rule_eb4dafc7cff9_16 (e : Evidence) :
    review check_eb4dafc7cff9_16 e = .matched ↔ confirmed check_eb4dafc7cff9_16 e :=
  matched_iff check_eb4dafc7cff9_16 e
example : tests check_eb4dafc7cff9_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
