import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第二十八条（节选）　提倡养犬人为饲养的犬只购买保险。
单项政策用词核对
-/
def check_f99258281e6d_28 : Rule :=
  ⟨"", "养犬人为饲养的犬只购买保险", .promote, none⟩
theorem rule_f99258281e6d_28 (e : Evidence) (t : Term) :
    review check_f99258281e6d_28 e t = .stated ↔
    e.applies check_f99258281e6d_28 = .yes ∧ e.matchesTopic check_f99258281e6d_28 = .yes ∧
    (t = check_f99258281e6d_28.main ∨ check_f99258281e6d_28.paired = some t) :=
  stated_iff check_f99258281e6d_28 e t
example : tests check_f99258281e6d_28 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十八条（节选）　提倡公民选择公共交通、自行车、步行等低碳、环保出行方式，减少机动车排放污染。
单项政策用词核对
-/
def check_685506ab50f3_38 : Rule :=
  ⟨"", "公民选择公共交通、自行车、步行等低碳、环保出行方式，减少机动车排放污染", .promote, none⟩
theorem rule_685506ab50f3_38 (e : Evidence) (t : Term) :
    review check_685506ab50f3_38 e t = .stated ↔
    e.applies check_685506ab50f3_38 = .yes ∧ e.matchesTopic check_685506ab50f3_38 = .yes ∧
    (t = check_685506ab50f3_38.main ∨ check_685506ab50f3_38.paired = some t) :=
  stated_iff check_685506ab50f3_38 e t
example : tests check_685506ab50f3_38 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第六条（节选）　鼓励和支持社会力量通过投资、捐赠、志愿服务等方式参与爱国卫生工作,开展爱国卫生科学研究,推广先进适用技术。
两项政策用词核对
-/
def check_b79d3df4ead1_6 : Rule :=
  ⟨"", "社会力量通过投资、捐赠、志愿服务等方式参与爱国卫生工作,开展爱国卫生科学研究,推广先进适用技术", .encourage, (some .support)⟩
theorem rule_b79d3df4ead1_6 (e : Evidence) (t : Term) :
    review check_b79d3df4ead1_6 e t = .stated ↔
    e.applies check_b79d3df4ead1_6 = .yes ∧ e.matchesTopic check_b79d3df4ead1_6 = .yes ∧
    (t = check_b79d3df4ead1_6.main ∨ check_b79d3df4ead1_6.paired = some t) :=
  stated_iff check_b79d3df4ead1_6 e t
example : tests check_b79d3df4ead1_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四十条（节选）　鼓励物业服务、家政服务、快递物流、文化旅游、环境卫生、餐饮服务、商业零售、再生资源回收利用等行业协会、商会，通过制定行业自律规范、开展行业培训等方式，引导、督促会员单位规范开展生活垃圾分类工作。
单项政策用词核对
-/
def check_675c1008128c_40 : Rule :=
  ⟨"", "物业服务、家政服务、快递物流、文化旅游、环境卫生、餐饮服务、商业零售、再生资源回收利用等行业协会、商会，通过制定行业自律规范、开展行业培训等方式，引导、督促会员单位规范开展生活垃圾分类工作", .encourage, none⟩
theorem rule_675c1008128c_40 (e : Evidence) (t : Term) :
    review check_675c1008128c_40 e t = .stated ↔
    e.applies check_675c1008128c_40 = .yes ∧ e.matchesTopic check_675c1008128c_40 = .yes ∧
    (t = check_675c1008128c_40.main ∨ check_675c1008128c_40.paired = some t) :=
  stated_iff check_675c1008128c_40 e t
example : tests check_675c1008128c_40 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第七条（节选）　鼓励旅游景区、特色街区在符合安全标准前提下，采用含有文化元素等特殊标志的窨井盖。
单项政策用词核对
-/
def check_3ebe4c897f91_7 : Rule :=
  ⟨"", "旅游景区、特色街区在符合安全标准前提下，采用含有文化元素等特殊标志的窨井盖", .encourage, none⟩
theorem rule_3ebe4c897f91_7 (e : Evidence) (t : Term) :
    review check_3ebe4c897f91_7 e t = .stated ↔
    e.applies check_3ebe4c897f91_7 = .yes ∧ e.matchesTopic check_3ebe4c897f91_7 = .yes ∧
    (t = check_3ebe4c897f91_7.main ∨ check_3ebe4c897f91_7.paired = some t) :=
  stated_iff check_3ebe4c897f91_7 e t
example : tests check_3ebe4c897f91_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
