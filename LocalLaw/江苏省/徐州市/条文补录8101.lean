import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二十三条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_c2deb917b3d7_23 : Rule :=
  ⟨"市人民代表大会主席团（以下简称主席团）", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_c2deb917b3d7_23 (e : Evidence) :
    review check_c2deb917b3d7_23 e = .matched ↔ confirmed check_c2deb917b3d7_23 e :=
  matched_iff check_c2deb917b3d7_23 e
example : tests check_c2deb917b3d7_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第八条（节选）　新建、改建、扩建的建设项目，需要申请取水许可的，建设单位应当向具有审批权限的水行政主管部门提出取水许可申请，
向字限定与同案行为核对
-/
def check_72edbd6f5322_8 : Rule :=
  ⟨"新建、改建、扩建的建设项目，需要申请取水许可的，建设单位", false, .toward, "具有审批权限的水行政主管部门", "提出", "取水许可申请"⟩
theorem rule_72edbd6f5322_8 (e : Evidence) :
    review check_72edbd6f5322_8 e = .matched ↔ confirmed check_72edbd6f5322_8 e :=
  matched_iff check_72edbd6f5322_8 e
example : tests check_72edbd6f5322_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十五条（节选）　市、县（市）、区机构编制管理机关应当对教师编制执行情况和使用效益进行客观评估，
对字限定与同案行为核对
-/
def check_66676db82969_15 : Rule :=
  ⟨"市、县（市）、区机构编制管理机关", false, .regarding, "教师编制执行情况和使用效益", "进行", "客观评估"⟩
theorem rule_66676db82969_15 (e : Evidence) :
    review check_66676db82969_15 e = .matched ↔ confirmed check_66676db82969_15 e :=
  matched_iff check_66676db82969_15 e
example : tests check_66676db82969_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第十二条（节选）　生产经营单位的主要负责人应当对本单位的安全生产工作全面负责，
对字限定与同案行为核对
-/
def check_5de143724a26_12 : Rule :=
  ⟨"生产经营单位的主要负责人", false, .regarding, "本单位的安全生产工作全面", "负责", ""⟩
theorem rule_5de143724a26_12 (e : Evidence) :
    review check_5de143724a26_12 e = .matched ↔ confirmed check_5de143724a26_12 e :=
  matched_iff check_5de143724a26_12 e
example : tests check_5de143724a26_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第三十七条（节选）　经营快递业务的企业应当对快递从业人员进行安全教育和培训，
对字限定与同案行为核对
-/
def check_6d93102ff9e3_37 : Rule :=
  ⟨"经营快递业务的企业", false, .regarding, "快递从业人员", "进行", "安全教育和培训"⟩
theorem rule_6d93102ff9e3_37 (e : Evidence) :
    review check_6d93102ff9e3_37 e = .matched ↔ confirmed check_6d93102ff9e3_37 e :=
  matched_iff check_6d93102ff9e3_37 e
example : tests check_6d93102ff9e3_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第八条（节选）　档案主管部门可以对机关、团体、企业事业单位和其他组织有关档案工作的机构、人员、库房、设备、馆（室）藏量情况等开展调查，
对字限定与同案行为核对
-/
def check_e55ba3290d47_8 : Rule :=
  ⟨"档案主管部门", true, .regarding, "机关、团体、企业事业单位和其他组织有关档案工作的机构、人员、库房、设备、馆（室）藏量情况等", "开展", "调查"⟩
theorem rule_e55ba3290d47_8 (e : Evidence) :
    review check_e55ba3290d47_8 e = .matched ↔ confirmed check_e55ba3290d47_8 e :=
  matched_iff check_e55ba3290d47_8 e
example : tests check_e55ba3290d47_8 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四十六条（节选）　河湖管理范围内工程设施的产权单位或者使用单位，应当对设施进行检查和维护，
对字限定与同案行为核对
-/
def check_1e49854159e3_46 : Rule :=
  ⟨"河湖管理范围内工程设施的产权单位或者使用单位，", false, .regarding, "设施", "进行", "检查和维护"⟩
theorem rule_1e49854159e3_46 (e : Evidence) :
    review check_1e49854159e3_46 e = .matched ↔ confirmed check_1e49854159e3_46 e :=
  matched_iff check_1e49854159e3_46 e
example : tests check_1e49854159e3_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十七条（节选）　市、县（市）、区环境卫生等有关部门应当在各自职责范围内组织对城乡生活垃圾进行清扫、收集、运输和处理，
在字限定与同案行为核对
-/
def check_ccf36245318f_27 : Rule :=
  ⟨"市、县（市）、区环境卫生等有关部门", false, .setting, "各自职责范围内", "组织", "对城乡生活垃圾进行清扫、收集、运输和处理"⟩
theorem rule_ccf36245318f_27 (e : Evidence) :
    review check_ccf36245318f_27 e = .matched ↔ confirmed check_ccf36245318f_27 e :=
  matched_iff check_ccf36245318f_27 e
example : tests check_ccf36245318f_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第三十五条（节选）　再生水经营单位应当与用户签订再生水供水合同，
与字限定与同案行为核对
-/
def check_0ff0dd7d5023_35 : Rule :=
  ⟨"再生水经营单位", false, .withParty, "用户", "签订", "再生水供水合同"⟩
theorem rule_0ff0dd7d5023_35 (e : Evidence) :
    review check_0ff0dd7d5023_35 e = .matched ↔ confirmed check_0ff0dd7d5023_35 e :=
  matched_iff check_0ff0dd7d5023_35 e
example : tests check_0ff0dd7d5023_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
