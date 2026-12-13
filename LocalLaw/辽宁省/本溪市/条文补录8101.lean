import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第八条（节选）　财政和审计部门应当对专项资金的管理和使用情况进行定期检查和审计。
对字限定与同案行为核对
-/
def check_3f46e00aabba_8 : Rule :=
  ⟨"财政和审计部门", false, .regarding, "专项资金的管理和使用情况", "进行", "定期检查和审计"⟩
theorem rule_3f46e00aabba_8 (e : Evidence) :
    review check_3f46e00aabba_8 e = .matched ↔ confirmed check_3f46e00aabba_8 e :=
  matched_iff check_3f46e00aabba_8 e
example : tests check_3f46e00aabba_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十四条（节选）　市、自治县（区）人民政府应当在城乡建设规划中安排必要的中小企业建设用地，
在字限定与同案行为核对
-/
def check_3f46e00aabba_14 : Rule :=
  ⟨"市、自治县（区）人民政府", false, .setting, "城乡建设规划中", "安排", "必要的中小企业建设用地"⟩
theorem rule_3f46e00aabba_14 (e : Evidence) :
    review check_3f46e00aabba_14 e = .matched ↔ confirmed check_3f46e00aabba_14 e :=
  matched_iff check_3f46e00aabba_14 e
example : tests check_3f46e00aabba_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第三十九条（节选）　质量技术监督部门应当对供水企业的计量实施监督管理。
对字限定与同案行为核对
-/
def check_2e50890532d3_39 : Rule :=
  ⟨"质量技术监督部门", false, .regarding, "供水企业的计量", "实施", "监督管理"⟩
theorem rule_2e50890532d3_39 (e : Evidence) :
    review check_2e50890532d3_39 e = .matched ↔ confirmed check_2e50890532d3_39 e :=
  matched_iff check_2e50890532d3_39 e
example : tests check_2e50890532d3_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第十三条（节选）　停车场建设工程竣工后，建设单位应当向市规划建设行政主管部门申请规划条件核实，
向字限定与同案行为核对
-/
def check_e342a16ff523_13 : Rule :=
  ⟨"停车场建设工程竣工后，建设单位", false, .toward, "市规划建设行政主管部门", "申请", "规划条件核实"⟩
theorem rule_e342a16ff523_13 (e : Evidence) :
    review check_e342a16ff523_13 e = .matched ↔ confirmed check_e342a16ff523_13 e :=
  matched_iff check_e342a16ff523_13 e
example : tests check_e342a16ff523_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第三十一条（节选）　收费停车泊位应当在明显位置设置收费标识和公示牌。
在字限定与同案行为核对
-/
def check_e342a16ff523_31 : Rule :=
  ⟨"收费停车泊位", false, .setting, "明显位置", "设置", "收费标识和公示牌"⟩
theorem rule_e342a16ff523_31 (e : Evidence) :
    review check_e342a16ff523_31 e = .matched ↔ confirmed check_e342a16ff523_31 e :=
  matched_iff check_e342a16ff523_31 e
example : tests check_e342a16ff523_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四十条（节选）　建设、使用垃圾填埋场或者贮存液体化学原料、油类等地下工程设施的单位，应当对地下工程采取防止渗漏的有效措施，
对字限定与同案行为核对
-/
def check_cc71a3922a2c_40 : Rule :=
  ⟨"建设、使用垃圾填埋场或者贮存液体化学原料、油类等地下工程设施的单位，", false, .regarding, "地下工程", "采取", "防止渗漏的有效措施"⟩
theorem rule_cc71a3922a2c_40 (e : Evidence) :
    review check_cc71a3922a2c_40 e = .matched ↔ confirmed check_cc71a3922a2c_40 e :=
  matched_iff check_cc71a3922a2c_40 e
example : tests check_cc71a3922a2c_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
