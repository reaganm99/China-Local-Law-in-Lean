import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第七条（节选）　提倡各种形式的联合办学。
单项政策用词核对
-/
def check_ab9b3469abc2_7 : Rule :=
  ⟨"", "各种形式的联合办学", .promote, none⟩
theorem rule_ab9b3469abc2_7 (e : Evidence) (t : Term) :
    review check_ab9b3469abc2_7 e t = .stated ↔
    e.applies check_ab9b3469abc2_7 = .yes ∧ e.matchesTopic check_ab9b3469abc2_7 = .yes ∧
    (t = check_ab9b3469abc2_7.main ∨ check_ab9b3469abc2_7.paired = some t) :=
  stated_iff check_ab9b3469abc2_7 e t
example : tests check_ab9b3469abc2_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第八条（节选）　鼓励社会资本参与公共汽车客运服务设施的建设和运营，引导公共汽车运营企业规模化、集约化经营。
单项政策用词核对
-/
def check_deb1de553f84_8 : Rule :=
  ⟨"", "社会资本参与公共汽车客运服务设施的建设和运营，引导公共汽车运营企业规模化、集约化经营", .encourage, none⟩
theorem rule_deb1de553f84_8 (e : Evidence) (t : Term) :
    review check_deb1de553f84_8 e t = .stated ↔
    e.applies check_deb1de553f84_8 = .yes ∧ e.matchesTopic check_deb1de553f84_8 = .yes ∧
    (t = check_deb1de553f84_8.main ∨ check_deb1de553f84_8.paired = some t) :=
  stated_iff check_deb1de553f84_8 e t
example : tests check_deb1de553f84_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十八条（节选）　鼓励发展城市再生水利用产业，引导社会投资再生水利用项目。
单项政策用词核对
-/
def check_c71cad8116bb_28 : Rule :=
  ⟨"", "发展城市再生水利用产业，引导社会投资再生水利用项目", .encourage, none⟩
theorem rule_c71cad8116bb_28 (e : Evidence) (t : Term) :
    review check_c71cad8116bb_28 e t = .stated ↔
    e.applies check_c71cad8116bb_28 = .yes ∧ e.matchesTopic check_c71cad8116bb_28 = .yes ∧
    (t = check_c71cad8116bb_28.main ∨ check_c71cad8116bb_28.paired = some t) :=
  stated_iff check_c71cad8116bb_28 e t
example : tests check_c71cad8116bb_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十条（节选）　鼓励老旧小区和有条件的单位安装机械式立体停车设施。
单项政策用词核对
-/
def check_e298ba20766e_20 : Rule :=
  ⟨"", "老旧小区和有条件的单位安装机械式立体停车设施", .encourage, none⟩
theorem rule_e298ba20766e_20 (e : Evidence) (t : Term) :
    review check_e298ba20766e_20 e t = .stated ↔
    e.applies check_e298ba20766e_20 = .yes ∧ e.matchesTopic check_e298ba20766e_20 = .yes ∧
    (t = check_e298ba20766e_20.main ∨ check_e298ba20766e_20.paired = some t) :=
  stated_iff check_e298ba20766e_20 e t
example : tests check_e298ba20766e_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十二条（节选）　鼓励建设项目单位对建筑项目进行能效测评。
单项政策用词核对
-/
def check_954c46650cc6_12 : Rule :=
  ⟨"", "建设项目单位对建筑项目进行能效测评", .encourage, none⟩
theorem rule_954c46650cc6_12 (e : Evidence) (t : Term) :
    review check_954c46650cc6_12 e t = .stated ↔
    e.applies check_954c46650cc6_12 = .yes ∧ e.matchesTopic check_954c46650cc6_12 = .yes ∧
    (t = check_954c46650cc6_12.main ∨ check_954c46650cc6_12.paired = some t) :=
  stated_iff check_954c46650cc6_12 e t
example : tests check_954c46650cc6_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
