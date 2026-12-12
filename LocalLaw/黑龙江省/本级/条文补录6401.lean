import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第十六条（节选）　鼓励实名举报。
单项政策用词核对
-/
def check_87247e0a3ac6_16 : Rule :=
  ⟨"", "实名举报", .encourage, none⟩
theorem rule_87247e0a3ac6_16 (e : Evidence) (t : Term) :
    review check_87247e0a3ac6_16 e t = .stated ↔
    e.applies check_87247e0a3ac6_16 = .yes ∧ e.matchesTopic check_87247e0a3ac6_16 = .yes ∧
    (t = check_87247e0a3ac6_16.main ∨ check_87247e0a3ac6_16.paired = some t) :=
  stated_iff check_87247e0a3ac6_16 e t
example : tests check_87247e0a3ac6_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第十六条（节选）　鼓励居民委员会、村民委员会将反家庭暴力相关内容纳入居民公约、村规民约，引导居民、村民依法依规化解家庭矛盾纠纷，促进家庭和睦。
单项政策用词核对
-/
def check_b1f945b5241f_16 : Rule :=
  ⟨"", "居民委员会、村民委员会将反家庭暴力相关内容纳入居民公约、村规民约，引导居民、村民依法依规化解家庭矛盾纠纷，促进家庭和睦", .encourage, none⟩
theorem rule_b1f945b5241f_16 (e : Evidence) (t : Term) :
    review check_b1f945b5241f_16 e t = .stated ↔
    e.applies check_b1f945b5241f_16 = .yes ∧ e.matchesTopic check_b1f945b5241f_16 = .yes ∧
    (t = check_b1f945b5241f_16.main ∨ check_b1f945b5241f_16.paired = some t) :=
  stated_iff check_b1f945b5241f_16 e t
example : tests check_b1f945b5241f_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十五条（节选）　鼓励和支持志愿者、志愿服务组织优先为老年人、未成年人、残疾人、军烈属和有特殊困难的其他社会弱势群体以及个人提供志愿服务。
两项政策用词核对
-/
def check_73d48fc7b4ed_25 : Rule :=
  ⟨"", "志愿者、志愿服务组织优先为老年人、未成年人、残疾人、军烈属和有特殊困难的其他社会弱势群体以及个人提供志愿服务", .encourage, (some .support)⟩
theorem rule_73d48fc7b4ed_25 (e : Evidence) (t : Term) :
    review check_73d48fc7b4ed_25 e t = .stated ↔
    e.applies check_73d48fc7b4ed_25 = .yes ∧ e.matchesTopic check_73d48fc7b4ed_25 = .yes ∧
    (t = check_73d48fc7b4ed_25.main ∨ check_73d48fc7b4ed_25.paired = some t) :=
  stated_iff check_73d48fc7b4ed_25 e t
example : tests check_73d48fc7b4ed_25 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十条（节选）　鼓励网络交易平台提供者设立消费者权益保证金。
单项政策用词核对
-/
def check_5f56872ff003_30 : Rule :=
  ⟨"", "网络交易平台提供者设立消费者权益保证金", .encourage, none⟩
theorem rule_5f56872ff003_30 (e : Evidence) (t : Term) :
    review check_5f56872ff003_30 e t = .stated ↔
    e.applies check_5f56872ff003_30 = .yes ∧ e.matchesTopic check_5f56872ff003_30 = .yes ∧
    (t = check_5f56872ff003_30.main ∨ check_5f56872ff003_30.paired = some t) :=
  stated_iff check_5f56872ff003_30 e t
example : tests check_5f56872ff003_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第八条（节选）　鼓励畜禽定点屠宰企业和畜禽产品经营者在自愿的基础上依法成立专业化行业组织，发挥协调和自律作用。
单项政策用词核对
-/
def check_3ad135230c5a_8 : Rule :=
  ⟨"", "畜禽定点屠宰企业和畜禽产品经营者在自愿的基础上依法成立专业化行业组织，发挥协调和自律作用", .encourage, none⟩
theorem rule_3ad135230c5a_8 (e : Evidence) (t : Term) :
    review check_3ad135230c5a_8 e t = .stated ↔
    e.applies check_3ad135230c5a_8 = .yes ∧ e.matchesTopic check_3ad135230c5a_8 = .yes ∧
    (t = check_3ad135230c5a_8.main ∨ check_3ad135230c5a_8.paired = some t) :=
  stated_iff check_3ad135230c5a_8 e t
example : tests check_3ad135230c5a_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
