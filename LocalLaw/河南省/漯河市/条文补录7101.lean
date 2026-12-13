import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，促进教育事业持续健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_582952536ed1_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "促进教育事业持续健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_582952536ed1_1 (e : Evidence) :
    review check_582952536ed1_1 e = .allSupported ↔ aligned check_582952536ed1_1 e :=
  allSupported_iff check_582952536ed1_1 e
example : tests check_582952536ed1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第一条（节选）　为了加强城乡规划管理,科学合理地制定城乡规划，统筹城乡布局，保障城乡规划实施，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《河南省实施〈中华人民共和国城乡规划法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a828623c4362_1 : Rule :=
  ⟨"加强城乡规划管理,科学合理地制定城乡规划", "统筹城乡布局", ["保障城乡规划实施", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《河南省实施〈中华人民共和国城乡规划法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a828623c4362_1 (e : Evidence) :
    review check_a828623c4362_1 e = .allSupported ↔ aligned check_a828623c4362_1 e :=
  allSupported_iff check_a828623c4362_1 e
example : tests check_a828623c4362_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第一条（节选）　为了规范城市公共汽电车客运活动，保障运营安全，提高服务质量，更好满足公众基本出行需求，推动城市公共交通事业高质量发展，根据《中华人民共和国道路交通安全法》、国务院《城市公共交通条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_897f0c3823e0_1 : Rule :=
  ⟨"规范城市公共汽电车客运活动", "保障运营安全", ["提高服务质量", "更好满足公众基本出行需求", "推动城市公共交通事业高质量发展"], (some "根据《中华人民共和国道路交通安全法》、国务院《城市公共交通条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_897f0c3823e0_1 (e : Evidence) :
    review check_897f0c3823e0_1 e = .allSupported ↔ aligned check_897f0c3823e0_1 e :=
  allSupported_iff check_897f0c3823e0_1 e
example : tests check_897f0c3823e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，保护和改善人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《河南省固体废物污染环境防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c1199979800_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理", "保护和改善人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《河南省固体废物污染环境防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7c1199979800_1 (e : Evidence) :
    review check_7c1199979800_1 e = .allSupported ↔ aligned check_7c1199979800_1 e :=
  allSupported_iff check_7c1199979800_1 e
example : tests check_7c1199979800_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设绿色宜居城市，根据《中华人民共和国城乡规划法》《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_669c880f94e6_1 : Rule :=
  ⟨"促进城市绿化事业发展", "保护和改善生态环境", ["建设绿色宜居城市"], (some "根据《中华人民共和国城乡规划法》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_669c880f94e6_1 (e : Evidence) :
    review check_669c880f94e6_1 e = .allSupported ↔ aligned check_669c880f94e6_1 e :=
  allSupported_iff check_669c880f94e6_1 e
example : tests check_669c880f94e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da13e6aa35ea_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_da13e6aa35ea_1 (e : Evidence) :
    review check_da13e6aa35ea_1 e = .allSupported ↔ aligned check_da13e6aa35ea_1 e :=
  allSupported_iff check_da13e6aa35ea_1 e
example : tests check_da13e6aa35ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第一条（节选）　为了防治散煤污染，保护和改善大气环境质量，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1ab598c05ba_1 : Rule :=
  ⟨"防治散煤污染", "保护和改善大气环境质量", [], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d1ab598c05ba_1 (e : Evidence) :
    review check_d1ab598c05ba_1 e = .allSupported ↔ aligned check_d1ab598c05ba_1 e :=
  allSupported_iff check_d1ab598c05ba_1 e
example : tests check_d1ab598c05ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d63706766b0d_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d63706766b0d_1 (e : Evidence) :
    review check_d63706766b0d_1 e = .allSupported ↔ aligned check_d63706766b0d_1 e :=
  allSupported_iff check_d63706766b0d_1 e
example : tests check_d63706766b0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第一条（节选）　为了加强沙澧河风景名胜区的管理，有效保护和合理利用景区资源，根据国务院《风景名胜区条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0db1a9cfba58_1 : Rule :=
  ⟨"加强沙澧河风景名胜区的管理", "有效保护和合理利用景区资源", [], (some "根据国务院《风景名胜区条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0db1a9cfba58_1 (e : Evidence) :
    review check_0db1a9cfba58_1 e = .allSupported ↔ aligned check_0db1a9cfba58_1 e :=
  allSupported_iff check_0db1a9cfba58_1 e
example : tests check_0db1a9cfba58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第一条（节选）　为了加强河湖保护与管理，保障防洪、排涝和供水功能，改善河湖生态环境，发挥河湖综合效益，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dca7a61bd553_1 : Rule :=
  ⟨"加强河湖保护与管理", "保障防洪、排涝和供水功能", ["改善河湖生态环境", "发挥河湖综合效益", "促进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dca7a61bd553_1 (e : Evidence) :
    review check_dca7a61bd553_1 e = .allSupported ↔ aligned check_dca7a61bd553_1 e :=
  allSupported_iff check_dca7a61bd553_1 e
example : tests check_dca7a61bd553_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第一条（节选）　为了加强澧河集中式饮用水水源地保护，防治水源污染，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《河南省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f0334e0b49b_1 : Rule :=
  ⟨"加强澧河集中式饮用水水源地保护", "防治水源污染", ["保障饮用水安全", "维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《河南省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3f0334e0b49b_1 (e : Evidence) :
    review check_3f0334e0b49b_1 e = .allSupported ↔ aligned check_3f0334e0b49b_1 e :=
  allSupported_iff check_3f0334e0b49b_1 e
example : tests check_3f0334e0b49b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人以及物业管理各方的合法权益，营造安全、文明、和谐的人居环境，构建共建共治共享的社会治理格局，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a578a5cf8b0_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人以及物业管理各方的合法权益", ["营造安全、文明、和谐的人居环境", "构建共建共治共享的社会治理格局"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4a578a5cf8b0_1 (e : Evidence) :
    review check_4a578a5cf8b0_1 e = .allSupported ↔ aligned check_4a578a5cf8b0_1 e :=
  allSupported_iff check_4a578a5cf8b0_1 e
example : tests check_4a578a5cf8b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第一条（节选）　为了加强电动自行车服务和管理，维护道路交通秩序，保障公众生命和财产安全，提升城市文明水平和治理能力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba19949f90c4_1 : Rule :=
  ⟨"加强电动自行车服务和管理", "维护道路交通秩序", ["保障公众生命和财产安全", "提升城市文明水平和治理能力"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ba19949f90c4_1 (e : Evidence) :
    review check_ba19949f90c4_1 e = .allSupported ↔ aligned check_ba19949f90c4_1 e :=
  allSupported_iff check_ba19949f90c4_1 e
example : tests check_ba19949f90c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第一条（节选）　为了加强贾湖遗址保护，传承中华民族优秀历史文化遗产，推动文化繁荣兴盛，增强历史自觉、坚定文化自信，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76d96d07e4de_1 : Rule :=
  ⟨"加强贾湖遗址保护", "传承中华民族优秀历史文化遗产", ["推动文化繁荣兴盛", "增强历史自觉、坚定文化自信"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_76d96d07e4de_1 (e : Evidence) :
    review check_76d96d07e4de_1 e = .allSupported ↔ aligned check_76d96d07e4de_1 e :=
  allSupported_iff check_76d96d07e4de_1 e
example : tests check_76d96d07e4de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第一条（节选）　为了预防和消除黑臭水体，防治水污染，保护和改善生态环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《河南省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eef22d6a95b2_1 : Rule :=
  ⟨"预防和消除黑臭水体", "防治水污染", ["保护和改善生态环境", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《河南省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_eef22d6a95b2_1 (e : Evidence) :
    review check_eef22d6a95b2_1 e = .allSupported ↔ aligned check_eef22d6a95b2_1 e :=
  allSupported_iff check_eef22d6a95b2_1 e
example : tests check_eef22d6a95b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
