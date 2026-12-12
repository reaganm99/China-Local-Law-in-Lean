import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十七条（节选）　鼓励利用地下人防工程设置停车泊位。
单项政策用词核对
-/
def check_097c51d32d21_27 : Rule :=
  ⟨"", "利用地下人防工程设置停车泊位", .encourage, none⟩
theorem rule_097c51d32d21_27 (e : Evidence) (t : Term) :
    review check_097c51d32d21_27 e t = .stated ↔
    e.applies check_097c51d32d21_27 = .yes ∧ e.matchesTopic check_097c51d32d21_27 = .yes ∧
    (t = check_097c51d32d21_27.main ∨ check_097c51d32d21_27.paired = some t) :=
  stated_iff check_097c51d32d21_27 e t
example : tests check_097c51d32d21_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第八条（节选）　提倡对饲养犬只实行绝育和投保动物饲养责任险。
单项政策用词核对
-/
def check_d8558067ceb3_8 : Rule :=
  ⟨"", "对饲养犬只实行绝育和投保动物饲养责任险", .promote, none⟩
theorem rule_d8558067ceb3_8 (e : Evidence) (t : Term) :
    review check_d8558067ceb3_8 e t = .stated ↔
    e.applies check_d8558067ceb3_8 = .yes ∧ e.matchesTopic check_d8558067ceb3_8 = .yes ∧
    (t = check_d8558067ceb3_8.main ∨ check_d8558067ceb3_8.paired = some t) :=
  stated_iff check_d8558067ceb3_8 e t
example : tests check_d8558067ceb3_8 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第五十五条（节选）　鼓励社会团体、企业事业单位和个人参与旅游志愿服务活动，建立志愿者培训和服务机制，在文明旅游引导、旅游咨询、翻译接待、景区游览讲解和旅游应急救援等方面提供志愿服务。
单项政策用词核对
-/
def check_ea6bed7598ef_55 : Rule :=
  ⟨"", "社会团体、企业事业单位和个人参与旅游志愿服务活动，建立志愿者培训和服务机制，在文明旅游引导、旅游咨询、翻译接待、景区游览讲解和旅游应急救援等方面提供志愿服务", .encourage, none⟩
theorem rule_ea6bed7598ef_55 (e : Evidence) (t : Term) :
    review check_ea6bed7598ef_55 e t = .stated ↔
    e.applies check_ea6bed7598ef_55 = .yes ∧ e.matchesTopic check_ea6bed7598ef_55 = .yes ∧
    (t = check_ea6bed7598ef_55.main ∨ check_ea6bed7598ef_55.paired = some t) :=
  stated_iff check_ea6bed7598ef_55 e t
example : tests check_ea6bed7598ef_55 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十条（节选）　鼓励各类市场主体在高新区依法设立担保机构，为中小企业提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_83f3af86cb9d_30 : Rule :=
  ⟨"", "各类市场主体在高新区依法设立担保机构，为中小企业提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_83f3af86cb9d_30 (e : Evidence) (t : Term) :
    review check_83f3af86cb9d_30 e t = .stated ↔
    e.applies check_83f3af86cb9d_30 = .yes ∧ e.matchesTopic check_83f3af86cb9d_30 = .yes ∧
    (t = check_83f3af86cb9d_30.main ∨ check_83f3af86cb9d_30.paired = some t) :=
  stated_iff check_83f3af86cb9d_30 e t
example : tests check_83f3af86cb9d_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
