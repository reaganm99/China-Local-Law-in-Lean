import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第九条（节选）　提倡和鼓励村（居）民会议、住宅小区业主大会制定维护本区域容貌和环境卫生的管理规约，动员村（居）民积极参加城乡容貌和环境卫生治理工作。
两项政策用词核对
-/
def check_51533e75f860_9 : Rule :=
  ⟨"", "村（居）民会议、住宅小区业主大会制定维护本区域容貌和环境卫生的管理规约，动员村（居）民积极参加城乡容貌和环境卫生治理工作", .promote, (some .encourage)⟩
theorem rule_51533e75f860_9 (e : Evidence) (t : Term) :
    review check_51533e75f860_9 e t = .stated ↔
    e.applies check_51533e75f860_9 = .yes ∧ e.matchesTopic check_51533e75f860_9 = .yes ∧
    (t = check_51533e75f860_9.main ∨ check_51533e75f860_9.paired = some t) :=
  stated_iff check_51533e75f860_9 e t
example : tests check_51533e75f860_9 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第五条（节选）　鼓励村（居）民或者村（居）民委员会、业主或者业主委员会将小广告发布相关要求纳入村规民约、居民公约、管理规约，引导全体成员共同遵守，共同维护居住环境。
单项政策用词核对
-/
def check_cdbf14db2846_5 : Rule :=
  ⟨"", "村（居）民或者村（居）民委员会、业主或者业主委员会将小广告发布相关要求纳入村规民约、居民公约、管理规约，引导全体成员共同遵守，共同维护居住环境", .encourage, none⟩
theorem rule_cdbf14db2846_5 (e : Evidence) (t : Term) :
    review check_cdbf14db2846_5 e t = .stated ↔
    e.applies check_cdbf14db2846_5 = .yes ∧ e.matchesTopic check_cdbf14db2846_5 = .yes ∧
    (t = check_cdbf14db2846_5.main ∨ check_cdbf14db2846_5.paired = some t) :=
  stated_iff check_cdbf14db2846_5 e t
example : tests check_cdbf14db2846_5 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
