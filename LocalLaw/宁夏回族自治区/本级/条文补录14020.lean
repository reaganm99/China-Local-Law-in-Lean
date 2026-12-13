import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第八条（节选）　县级以上人民政府应当将人才资源开发纳入国民经济和社会发展规划，
将字限定与同案行为核对
-/
def check_6375452b8989_8 : Rule :=
  ⟨"县级以上人民政府", false, .object, "人才资源开发", "纳入", "国民经济和社会发展规划"⟩
theorem rule_6375452b8989_8 (e : Evidence) :
    review check_6375452b8989_8 e = .matched ↔ confirmed check_6375452b8989_8 e :=
  matched_iff check_6375452b8989_8 e
example : tests check_6375452b8989_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十九条（节选）　自治区实施人才资源开发责任制和监督考核制度，人才工作主管部门应当对人才资源开发工作的情况进行督查，
对字限定与同案行为核对
-/
def check_6375452b8989_29 : Rule :=
  ⟨"自治区实施人才资源开发责任制和监督考核制度，人才工作主管部门", false, .regarding, "人才资源开发工作的情况", "进行", "督查"⟩
theorem rule_6375452b8989_29 (e : Evidence) :
    review check_6375452b8989_29 e = .matched ↔ confirmed check_6375452b8989_29 e :=
  matched_iff check_6375452b8989_29 e
example : tests check_6375452b8989_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十二条（节选）　地下管线工程竣工后，地下管线工程建设单位应当向城乡规划主管部门申请规划核实；
向字限定与同案行为核对
-/
def check_fbf0b50c0bdb_12 : Rule :=
  ⟨"地下管线工程竣工后，地下管线工程建设单位", false, .toward, "城乡规划主管部门", "申请", "规划核实"⟩
theorem rule_fbf0b50c0bdb_12 (e : Evidence) :
    review check_fbf0b50c0bdb_12 e = .matched ↔ confirmed check_fbf0b50c0bdb_12 e :=
  matched_iff check_fbf0b50c0bdb_12 e
example : tests check_fbf0b50c0bdb_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十八条（节选）　自治区人民政府发展改革、工业和信息化、农业农村等部门应当对奶产业开展产销动态监测，
对字限定与同案行为核对
-/
def check_ebafe9aca48f_48 : Rule :=
  ⟨"自治区人民政府发展改革、工业和信息化、农业农村等部门", false, .regarding, "奶产业", "开展", "产销动态监测"⟩
theorem rule_ebafe9aca48f_48 (e : Evidence) :
    review check_ebafe9aca48f_48 e = .matched ↔ confirmed check_ebafe9aca48f_48 e :=
  matched_iff check_ebafe9aca48f_48 e
example : tests check_ebafe9aca48f_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十八条（节选）　催缴无效的，基层工会或者上级工会可以向人民法院申请支付令；
向字限定与同案行为核对
-/
def check_14a8966173ab_38 : Rule :=
  ⟨"催缴无效的，基层工会或者上级工会", true, .toward, "人民法院", "申请", "支付令"⟩
theorem rule_14a8966173ab_38 (e : Evidence) :
    review check_14a8966173ab_38 e = .matched ↔ confirmed check_14a8966173ab_38 e :=
  matched_iff check_14a8966173ab_38 e
example : tests check_14a8966173ab_38 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十五条（节选）　信息产业部门应当与同级气象主管机构密切合作，
与字限定与同案行为核对
-/
def check_4f0ce48c8e81_15 : Rule :=
  ⟨"信息产业部门", false, .withParty, "同级气象主管机构密切", "合作", ""⟩
theorem rule_4f0ce48c8e81_15 (e : Evidence) :
    review check_4f0ce48c8e81_15 e = .matched ↔ confirmed check_4f0ce48c8e81_15 e :=
  matched_iff check_4f0ce48c8e81_15 e
example : tests check_4f0ce48c8e81_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第六条（节选）　燃气用户应当对燃气使用安全负责，
对字限定与同案行为核对
-/
def check_31dd8a21a374_6 : Rule :=
  ⟨"燃气用户", false, .regarding, "燃气使用安全", "负责", ""⟩
theorem rule_31dd8a21a374_6 (e : Evidence) :
    review check_31dd8a21a374_6 e = .matched ↔ confirmed check_31dd8a21a374_6 e :=
  matched_iff check_31dd8a21a374_6 e
example : tests check_31dd8a21a374_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十条（节选）　学校应当将生态环境法律法规和生态环境保护知识纳入学校教育内容，
将字限定与同案行为核对
-/
def check_7edd445f21b1_10 : Rule :=
  ⟨"学校", false, .object, "生态环境法律法规和生态环境保护知识", "纳入", "学校教育内容"⟩
theorem rule_7edd445f21b1_10 (e : Evidence) :
    review check_7edd445f21b1_10 e = .matched ↔ confirmed check_7edd445f21b1_10 e :=
  matched_iff check_7edd445f21b1_10 e
example : tests check_7edd445f21b1_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十条（节选）　县级以上人民政府应当将见义勇为工作经费纳入本级财政预算，
将字限定与同案行为核对
-/
def check_d13b2347e786_30 : Rule :=
  ⟨"县级以上人民政府", false, .object, "见义勇为工作经费", "纳入", "本级财政预算"⟩
theorem rule_d13b2347e786_30 (e : Evidence) :
    review check_d13b2347e786_30 e = .matched ↔ confirmed check_d13b2347e786_30 e :=
  matched_iff check_d13b2347e786_30 e
example : tests check_d13b2347e786_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十条（节选）　密码管理部门应当对计算机信息系统密码使用和管理的情况进行监督检查，
对字限定与同案行为核对
-/
def check_9eda0f7342eb_30 : Rule :=
  ⟨"密码管理部门", false, .regarding, "计算机信息系统密码使用和管理的情况", "进行", "监督检查"⟩
theorem rule_9eda0f7342eb_30 (e : Evidence) :
    review check_9eda0f7342eb_30 e = .matched ↔ confirmed check_9eda0f7342eb_30 e :=
  matched_iff check_9eda0f7342eb_30 e
example : tests check_9eda0f7342eb_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
