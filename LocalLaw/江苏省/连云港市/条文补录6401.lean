import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十三条（节选）　鼓励金融机构提供知识产权质押融资、资产证券化、保险等金融服务，引导金融机构推出适用于中小微企业的知识产权融资产品。
单项政策用词核对
-/
def check_ee3cb8939a94_13 : Rule :=
  ⟨"", "金融机构提供知识产权质押融资、资产证券化、保险等金融服务，引导金融机构推出适用于中小微企业的知识产权融资产品", .encourage, none⟩
theorem rule_ee3cb8939a94_13 (e : Evidence) (t : Term) :
    review check_ee3cb8939a94_13 e t = .stated ↔
    e.applies check_ee3cb8939a94_13 = .yes ∧ e.matchesTopic check_ee3cb8939a94_13 = .yes ∧
    (t = check_ee3cb8939a94_13.main ∨ check_ee3cb8939a94_13.paired = some t) :=
  stated_iff check_ee3cb8939a94_13 e t
example : tests check_ee3cb8939a94_13 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第七条（节选）　鼓励村（居）民委员会推动以村规民约、居民公约等形式对河湖保护作出行为规范，教育引导村（居）民树立保护河湖的自觉意识。
单项政策用词核对
-/
def check_57a5cf561ff8_7 : Rule :=
  ⟨"", "村（居）民委员会推动以村规民约、居民公约等形式对河湖保护作出行为规范，教育引导村（居）民树立保护河湖的自觉意识", .encourage, none⟩
theorem rule_57a5cf561ff8_7 (e : Evidence) (t : Term) :
    review check_57a5cf561ff8_7 e t = .stated ↔
    e.applies check_57a5cf561ff8_7 = .yes ∧ e.matchesTopic check_57a5cf561ff8_7 = .yes ∧
    (t = check_57a5cf561ff8_7.main ∨ check_57a5cf561ff8_7.paired = some t) :=
  stated_iff check_57a5cf561ff8_7 e t
example : tests check_57a5cf561ff8_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十八条（节选）　支持检察机关加强对河湖管理保护工作的法律监督，依法提出检察建议，开展河湖生态环境公益诉讼。
单项政策用词核对
-/
def check_57a5cf561ff8_28 : Rule :=
  ⟨"", "检察机关加强对河湖管理保护工作的法律监督，依法提出检察建议，开展河湖生态环境公益诉讼", .support, none⟩
theorem rule_57a5cf561ff8_28 (e : Evidence) (t : Term) :
    review check_57a5cf561ff8_28 e t = .stated ↔
    e.applies check_57a5cf561ff8_28 = .yes ∧ e.matchesTopic check_57a5cf561ff8_28 = .yes ∧
    (t = check_57a5cf561ff8_28.main ∨ check_57a5cf561ff8_28.paired = some t) :=
  stated_iff check_57a5cf561ff8_28 e t
example : tests check_57a5cf561ff8_28 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
