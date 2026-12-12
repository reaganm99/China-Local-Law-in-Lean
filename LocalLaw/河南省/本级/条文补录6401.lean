import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十四条（节选）　支持种业领域的国内外先进科技成果在中原农谷转移转化。
单项政策用词核对
-/
def check_1fe9cc259ca2_24 : Rule :=
  ⟨"", "种业领域的国内外先进科技成果在中原农谷转移转化", .support, none⟩
theorem rule_1fe9cc259ca2_24 (e : Evidence) (t : Term) :
    review check_1fe9cc259ca2_24 e t = .stated ↔
    e.applies check_1fe9cc259ca2_24 = .yes ∧ e.matchesTopic check_1fe9cc259ca2_24 = .yes ∧
    (t = check_1fe9cc259ca2_24.main ∨ check_1fe9cc259ca2_24.paired = some t) :=
  stated_iff check_1fe9cc259ca2_24 e t
example : tests check_1fe9cc259ca2_24 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第六条（节选）　鼓励对体育事业的捐赠和赞助，并按国家有关规定享受优惠待遇。
单项政策用词核对
-/
def check_4568346432a9_6 : Rule :=
  ⟨"", "对体育事业的捐赠和赞助，并按国家有关规定享受优惠待遇", .encourage, none⟩
theorem rule_4568346432a9_6 (e : Evidence) (t : Term) :
    review check_4568346432a9_6 e t = .stated ↔
    e.applies check_4568346432a9_6 = .yes ∧ e.matchesTopic check_4568346432a9_6 = .yes ∧
    (t = check_4568346432a9_6.main ∨ check_4568346432a9_6.paired = some t) :=
  stated_iff check_4568346432a9_6 e t
example : tests check_4568346432a9_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第十五条（节选）　支持老年助餐服务场所运营主体规模化、连锁化发展，打造具有影响力和竞争力的老年助餐服务品牌，并依法予以保护。
单项政策用词核对
-/
def check_29f7a5152ef7_15 : Rule :=
  ⟨"", "老年助餐服务场所运营主体规模化、连锁化发展，打造具有影响力和竞争力的老年助餐服务品牌，并依法予以保护", .support, none⟩
theorem rule_29f7a5152ef7_15 (e : Evidence) (t : Term) :
    review check_29f7a5152ef7_15 e t = .stated ↔
    e.applies check_29f7a5152ef7_15 = .yes ∧ e.matchesTopic check_29f7a5152ef7_15 = .yes ∧
    (t = check_29f7a5152ef7_15.main ∨ check_29f7a5152ef7_15.paired = some t) :=
  stated_iff check_29f7a5152ef7_15 e t
example : tests check_29f7a5152ef7_15 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第二十四条（节选）　鼓励其他农产品生产者对其生产的农产品进行检测。
单项政策用词核对
-/
def check_b94ffa642ef2_24 : Rule :=
  ⟨"", "其他农产品生产者对其生产的农产品进行检测", .encourage, none⟩
theorem rule_b94ffa642ef2_24 (e : Evidence) (t : Term) :
    review check_b94ffa642ef2_24 e t = .stated ↔
    e.applies check_b94ffa642ef2_24 = .yes ∧ e.matchesTopic check_b94ffa642ef2_24 = .yes ∧
    (t = check_b94ffa642ef2_24.main ∨ check_b94ffa642ef2_24.paired = some t) :=
  stated_iff check_b94ffa642ef2_24 e t
example : tests check_b94ffa642ef2_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第四十四条（节选）　鼓励其他档案馆和机关、团体、企业事业单位以及其他组织适时向社会公布有关红色档案。
单项政策用词核对
-/
def check_072672fd3846_44 : Rule :=
  ⟨"", "其他档案馆和机关、团体、企业事业单位以及其他组织适时向社会公布有关红色档案", .encourage, none⟩
theorem rule_072672fd3846_44 (e : Evidence) (t : Term) :
    review check_072672fd3846_44 e t = .stated ↔
    e.applies check_072672fd3846_44 = .yes ∧ e.matchesTopic check_072672fd3846_44 = .yes ∧
    (t = check_072672fd3846_44.main ∨ check_072672fd3846_44.paired = some t) :=
  stated_iff check_072672fd3846_44 e t
example : tests check_072672fd3846_44 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第五十二条（节选）　鼓励和支持老年人组织开展有益身心健康的活动，推动老年人自我管理、自我教育、自我服务，引导老年人组织在经济、政治、文化、社会和生态文明建设中发挥积极作用。
两项政策用词核对
-/
def check_74d5716a033c_52 : Rule :=
  ⟨"", "老年人组织开展有益身心健康的活动，推动老年人自我管理、自我教育、自我服务，引导老年人组织在经济、政治、文化、社会和生态文明建设中发挥积极作用", .encourage, (some .support)⟩
theorem rule_74d5716a033c_52 (e : Evidence) (t : Term) :
    review check_74d5716a033c_52 e t = .stated ↔
    e.applies check_74d5716a033c_52 = .yes ∧ e.matchesTopic check_74d5716a033c_52 = .yes ∧
    (t = check_74d5716a033c_52.main ∨ check_74d5716a033c_52.paired = some t) :=
  stated_iff check_74d5716a033c_52 e t
example : tests check_74d5716a033c_52 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第三十七条（节选）　鼓励地方财政对国有豫剧表演团体符合条件的捐赠收入按规定实行配比政策。
单项政策用词核对
-/
def check_53b46cfad359_37 : Rule :=
  ⟨"", "地方财政对国有豫剧表演团体符合条件的捐赠收入按规定实行配比政策", .encourage, none⟩
theorem rule_53b46cfad359_37 (e : Evidence) (t : Term) :
    review check_53b46cfad359_37 e t = .stated ↔
    e.applies check_53b46cfad359_37 = .yes ∧ e.matchesTopic check_53b46cfad359_37 = .yes ∧
    (t = check_53b46cfad359_37.main ∨ check_53b46cfad359_37.paired = some t) :=
  stated_iff check_53b46cfad359_37 e t
example : tests check_53b46cfad359_37 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
