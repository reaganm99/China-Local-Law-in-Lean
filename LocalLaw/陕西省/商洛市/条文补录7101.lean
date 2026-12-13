import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，建立和谐有序的居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》、《陕西省物业服务管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fce4f4cb8ec2_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["建立和谐有序的居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《陕西省物业服务管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fce4f4cb8ec2_1 (e : Evidence) :
    review check_fce4f4cb8ec2_1 e = .allSupported ↔ aligned check_fce4f4cb8ec2_1 e :=
  allSupported_iff check_fce4f4cb8ec2_1 e
example : tests check_fce4f4cb8ec2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第一条（节选）　为了保障农村居民饮水安全，加强农村居民饮水安全管理，维护供水用水双方的合法权益，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa45f9e20bd7_1 : Rule :=
  ⟨"保障农村居民饮水安全", "加强农村居民饮水安全管理", ["维护供水用水双方的合法权益"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_fa45f9e20bd7_1 (e : Evidence) :
    review check_fa45f9e20bd7_1 e = .allSupported ↔ aligned check_fa45f9e20bd7_1 e :=
  allSupported_iff check_fa45f9e20bd7_1 e
example : tests check_fa45f9e20bd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥地方立法的引领和推动作用，保证宪法、法律和行政法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《陕西省地方立法条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00137d7bc0d4_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥地方立法的引领和推动作用", "保证宪法、法律和行政法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《陕西省地方立法条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_00137d7bc0d4_1 (e : Evidence) :
    review check_00137d7bc0d4_1 e = .allSupported ↔ aligned check_00137d7bc0d4_1 e :=
  allSupported_iff check_00137d7bc0d4_1 e
example : tests check_00137d7bc0d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第一条（节选）　为了加强城市排水管理工作，保障城市排水设施安全运行，防治城市内涝，保护和改善生态环境，促进绿色低碳发展，根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_25738959af5e_1 : Rule :=
  ⟨"加强城市排水管理工作", "保障城市排水设施安全运行", ["防治城市内涝", "保护和改善生态环境", "促进绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_25738959af5e_1 (e : Evidence) :
    review check_25738959af5e_1 e = .allSupported ↔ aligned check_25738959af5e_1 e :=
  allSupported_iff check_25738959af5e_1 e
example : tests check_25738959af5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康和生态环境权益，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5e6b62656eb_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_b5e6b62656eb_1 (e : Evidence) :
    review check_b5e6b62656eb_1 e = .allSupported ↔ aligned check_b5e6b62656eb_1 e :=
  allSupported_iff check_b5e6b62656eb_1 e
example : tests check_b5e6b62656eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市防涝能力，保护和改善城市生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b6df95c55ff_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市防涝能力", ["保护和改善城市生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1b6df95c55ff_1 (e : Evidence) :
    review check_1b6df95c55ff_1 e = .allSupported ↔ aligned check_1b6df95c55ff_1 e :=
  allSupported_iff check_1b6df95c55ff_1 e
example : tests check_1b6df95c55ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护，促进文旅融合和经济社会发展，根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a9cfdb4771e_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护", ["促进文旅融合和经济社会发展"], (some "根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_3a9cfdb4771e_1 (e : Evidence) :
    review check_3a9cfdb4771e_1 e = .allSupported ↔ aligned check_3a9cfdb4771e_1 e :=
  allSupported_iff check_3a9cfdb4771e_1 e
example : tests check_3a9cfdb4771e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
