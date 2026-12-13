import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十三条（节选）　编制立法规划和年度立法计划，应当对征集的立法建议项目进行科学论证，
对字限定与同案行为核对
-/
def check_5618bb46c001_53 : Rule :=
  ⟨"编制立法规划和年度立法计划，", false, .regarding, "征集的立法建议项目", "进行", "科学论证"⟩
theorem rule_5618bb46c001_53 (e : Evidence) :
    review check_5618bb46c001_53 e = .matched ↔ confirmed check_5618bb46c001_53 e :=
  matched_iff check_5618bb46c001_53 e
example : tests check_5618bb46c001_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十条（节选）　自治州人民代表大会常务委员会组成人员、专门委员会组成人员和自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长和自治州人民检察院检察长，可以向自治州人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_6c7a4130b23d_60 : Rule :=
  ⟨"自治州人民代表大会常务委员会组成人员、专门委员会组成人员和自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长和自治州人民检察院检察长，", true, .toward, "自治州人民代表大会", "提出", "辞职"⟩
theorem rule_6c7a4130b23d_60 (e : Evidence) :
    review check_6c7a4130b23d_60 e = .matched ↔ confirmed check_6c7a4130b23d_60 e :=
  matched_iff check_6c7a4130b23d_60 e
example : tests check_6c7a4130b23d_60 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十二条（节选）　代表审议议案和有关报告，审查国民经济和社会发展计划、预算时，可以向本级有关国家机关提出询问，
向字限定与同案行为核对
-/
def check_6c7a4130b23d_62 : Rule :=
  ⟨"代表审议议案和有关报告，审查国民经济和社会发展计划、预算时，", true, .toward, "本级有关国家机关", "提出", "询问"⟩
theorem rule_6c7a4130b23d_62 (e : Evidence) :
    review check_6c7a4130b23d_62 e = .matched ↔ confirmed check_6c7a4130b23d_62 e :=
  matched_iff check_6c7a4130b23d_62 e
example : tests check_6c7a4130b23d_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十二条（节选）　公益活动组织者应当为公益活动参加者提供必要的条件，
为字限定与同案行为核对
-/
def check_503b1aa3c4d5_12 : Rule :=
  ⟨"公益活动组织者", false, .forParty, "公益活动参加者", "提供", "必要的条件"⟩
theorem rule_503b1aa3c4d5_12 (e : Evidence) :
    review check_503b1aa3c4d5_12 e = .matched ↔ confirmed check_503b1aa3c4d5_12 e :=
  matched_iff check_503b1aa3c4d5_12 e
example : tests check_503b1aa3c4d5_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
