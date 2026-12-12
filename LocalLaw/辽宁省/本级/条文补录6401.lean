import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第十条（节选）　鼓励其他体育运动场所和具备徒步走、登山、马拉松等健身活动条件的旅游景区在全民健身月期间实行优惠或者免费开放。
单项政策用词核对
-/
def check_8524f5f043c9_10 : Rule :=
  ⟨"", "其他体育运动场所和具备徒步走、登山、马拉松等健身活动条件的旅游景区在全民健身月期间实行优惠或者免费开放", .encourage, none⟩
theorem rule_8524f5f043c9_10 (e : Evidence) (t : Term) :
    review check_8524f5f043c9_10 e t = .stated ↔
    e.applies check_8524f5f043c9_10 = .yes ∧ e.matchesTopic check_8524f5f043c9_10 = .yes ∧
    (t = check_8524f5f043c9_10.main ∨ check_8524f5f043c9_10.paired = some t) :=
  stated_iff check_8524f5f043c9_10 e t
example : tests check_8524f5f043c9_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十八条（节选）　支持境外投资者依法参与发展养老服务，并享受与境内投资者同等优惠扶持政策。
单项政策用词核对
-/
def check_a83ad8cdf931_58 : Rule :=
  ⟨"", "境外投资者依法参与发展养老服务，并享受与境内投资者同等优惠扶持政策", .support, none⟩
theorem rule_a83ad8cdf931_58 (e : Evidence) (t : Term) :
    review check_a83ad8cdf931_58 e t = .stated ↔
    e.applies check_a83ad8cdf931_58 = .yes ∧ e.matchesTopic check_a83ad8cdf931_58 = .yes ∧
    (t = check_a83ad8cdf931_58.main ∨ check_a83ad8cdf931_58.paired = some t) :=
  stated_iff check_a83ad8cdf931_58 e t
example : tests check_a83ad8cdf931_58 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第九条（节选）　鼓励和支持供销合作社、其他企业事业单位、社会团体及各界的科技人员在农村开展科技承包、科技开发和推广应用先进农业技术等服务活动。
两项政策用词核对
-/
def check_32defba479e6_9 : Rule :=
  ⟨"", "供销合作社、其他企业事业单位、社会团体及各界的科技人员在农村开展科技承包、科技开发和推广应用先进农业技术等服务活动", .encourage, (some .support)⟩
theorem rule_32defba479e6_9 (e : Evidence) (t : Term) :
    review check_32defba479e6_9 e t = .stated ↔
    e.applies check_32defba479e6_9 = .yes ∧ e.matchesTopic check_32defba479e6_9 = .yes ∧
    (t = check_32defba479e6_9.main ∨ check_32defba479e6_9.paired = some t) :=
  stated_iff check_32defba479e6_9 e t
example : tests check_32defba479e6_9 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第四十五条（节选）　鼓励经营者建立方便快捷的消费纠纷和解制度、赔偿先付制度，设立专门机构或者指定专人负责处理消费者投诉。
单项政策用词核对
-/
def check_7a9adcfda7c8_45 : Rule :=
  ⟨"", "经营者建立方便快捷的消费纠纷和解制度、赔偿先付制度，设立专门机构或者指定专人负责处理消费者投诉", .encourage, none⟩
theorem rule_7a9adcfda7c8_45 (e : Evidence) (t : Term) :
    review check_7a9adcfda7c8_45 e t = .stated ↔
    e.applies check_7a9adcfda7c8_45 = .yes ∧ e.matchesTopic check_7a9adcfda7c8_45 = .yes ∧
    (t = check_7a9adcfda7c8_45.main ∨ check_7a9adcfda7c8_45.paired = some t) :=
  stated_iff check_7a9adcfda7c8_45 e t
example : tests check_7a9adcfda7c8_45 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十三条（节选）　提倡再婚老年人对婚前财产按法律程序进行书面约定或者公证。
单项政策用词核对
-/
def check_02b3454c6206_13 : Rule :=
  ⟨"", "再婚老年人对婚前财产按法律程序进行书面约定或者公证", .promote, none⟩
theorem rule_02b3454c6206_13 (e : Evidence) (t : Term) :
    review check_02b3454c6206_13 e t = .stated ↔
    e.applies check_02b3454c6206_13 = .yes ∧ e.matchesTopic check_02b3454c6206_13 = .yes ∧
    (t = check_02b3454c6206_13.main ∨ check_02b3454c6206_13.paired = some t) :=
  stated_iff check_02b3454c6206_13 e t
example : tests check_02b3454c6206_13 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
