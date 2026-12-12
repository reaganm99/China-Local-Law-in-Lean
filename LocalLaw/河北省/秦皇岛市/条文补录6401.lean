import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第七条（节选）　提倡饲养绝育犬和投保犬只责任险。
单项政策用词核对
-/
def check_f0827efcffa1_7 : Rule :=
  ⟨"", "饲养绝育犬和投保犬只责任险", .promote, none⟩
theorem rule_f0827efcffa1_7 (e : Evidence) (t : Term) :
    review check_f0827efcffa1_7 e t = .stated ↔
    e.applies check_f0827efcffa1_7 = .yes ∧ e.matchesTopic check_f0827efcffa1_7 = .yes ∧
    (t = check_f0827efcffa1_7.main ∨ check_f0827efcffa1_7.paired = some t) :=
  stated_iff check_f0827efcffa1_7 e t
example : tests check_f0827efcffa1_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十三条（节选）　本市鼓励志愿服务组织和市民参与国际一流旅游城市建设，在宣传引导、信息咨询、翻译接待、秩序维护、应急救援、文明督导、向导指引等方面开展志愿服务活动。
单项政策用词核对
-/
def check_c2c9a1e27bee_33 : Rule :=
  ⟨"本市", "志愿服务组织和市民参与国际一流旅游城市建设，在宣传引导、信息咨询、翻译接待、秩序维护、应急救援、文明督导、向导指引等方面开展志愿服务活动", .encourage, none⟩
theorem rule_c2c9a1e27bee_33 (e : Evidence) (t : Term) :
    review check_c2c9a1e27bee_33 e t = .stated ↔
    e.applies check_c2c9a1e27bee_33 = .yes ∧ e.matchesTopic check_c2c9a1e27bee_33 = .yes ∧
    (t = check_c2c9a1e27bee_33.main ∨ check_c2c9a1e27bee_33.paired = some t) :=
  stated_iff check_c2c9a1e27bee_33 e t
example : tests check_c2c9a1e27bee_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十四条（节选）　鼓励自建排水设施的管理主体通过委托或购买服务方式，将自建排水设施委托城镇排水与污水处理设施维护运营单位进行专业化维护管理。
单项政策用词核对
-/
def check_fad214dbd945_34 : Rule :=
  ⟨"", "自建排水设施的管理主体通过委托或购买服务方式，将自建排水设施委托城镇排水与污水处理设施维护运营单位进行专业化维护管理", .encourage, none⟩
theorem rule_fad214dbd945_34 (e : Evidence) (t : Term) :
    review check_fad214dbd945_34 e t = .stated ↔
    e.applies check_fad214dbd945_34 = .yes ∧ e.matchesTopic check_fad214dbd945_34 = .yes ∧
    (t = check_fad214dbd945_34.main ∨ check_fad214dbd945_34.paired = some t) :=
  stated_iff check_fad214dbd945_34 e t
example : tests check_fad214dbd945_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第二十七条（节选）　鼓励吸收社会资本合理利用山海关古城资源发展文化旅游等相关产业。
单项政策用词核对
-/
def check_0dc296fb761a_27 : Rule :=
  ⟨"", "吸收社会资本合理利用山海关古城资源发展文化旅游等相关产业", .encourage, none⟩
theorem rule_0dc296fb761a_27 (e : Evidence) (t : Term) :
    review check_0dc296fb761a_27 e t = .stated ↔
    e.applies check_0dc296fb761a_27 = .yes ∧ e.matchesTopic check_0dc296fb761a_27 = .yes ∧
    (t = check_0dc296fb761a_27.main ∨ check_0dc296fb761a_27.paired = some t) :=
  stated_iff check_0dc296fb761a_27 e t
example : tests check_0dc296fb761a_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第七条（节选）　鼓励公民、法人和其他组织依法通过捐资、捐赠、设立基金、成立研究机构、开展志愿服务等方式参与长城保护。
单项政策用词核对
-/
def check_c9e49466a76d_7 : Rule :=
  ⟨"", "公民、法人和其他组织依法通过捐资、捐赠、设立基金、成立研究机构、开展志愿服务等方式参与长城保护", .encourage, none⟩
theorem rule_c9e49466a76d_7 (e : Evidence) (t : Term) :
    review check_c9e49466a76d_7 e t = .stated ↔
    e.applies check_c9e49466a76d_7 = .yes ∧ e.matchesTopic check_c9e49466a76d_7 = .yes ∧
    (t = check_c9e49466a76d_7.main ∨ check_c9e49466a76d_7.paired = some t) :=
  stated_iff check_c9e49466a76d_7 e t
example : tests check_c9e49466a76d_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
