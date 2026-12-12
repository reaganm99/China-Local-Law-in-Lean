import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第六条（节选）　支持和鼓励民间犬只救助机构和爱犬人士依法从事犬只救助活动。
鼓励与支持事项
-/
def check_764cad82d8c7_6 : Rule := ⟨.both, "", none, "民间犬只救助机构和爱犬人士依法从事犬只救助活动"⟩
theorem rule_764cad82d8c7_6 (e : Evidence) (c : Claim) :
    review check_764cad82d8c7_6 e c = .matchesText ↔ applies check_764cad82d8c7_6 e c :=
  matches_iff check_764cad82d8c7_6 e c
example : tests check_764cad82d8c7_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第六条（节选）　鼓励单位和个人开展固体废物污染环境防治和综合利用的科学研究、技术开发、先进技术推广和科学普及。
鼓励事项
-/
def check_ed87aab0dcb2_6 : Rule := ⟨.encourage, "", none, "单位和个人开展固体废物污染环境防治和综合利用的科学研究、技术开发、先进技术推广和科学普及"⟩
theorem rule_ed87aab0dcb2_6 (e : Evidence) (c : Claim) :
    review check_ed87aab0dcb2_6 e c = .matchesText ↔ applies check_ed87aab0dcb2_6 e c :=
  matches_iff check_ed87aab0dcb2_6 e c
example : tests check_ed87aab0dcb2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第十六条（节选）　鼓励和支持保险企业开展与固体废物污染环境防治相关的责任保险工作。
鼓励与支持事项
-/
def check_ed87aab0dcb2_16 : Rule := ⟨.both, "", none, "保险企业开展与固体废物污染环境防治相关的责任保险工作"⟩
theorem rule_ed87aab0dcb2_16 (e : Evidence) (c : Claim) :
    review check_ed87aab0dcb2_16 e c = .matchesText ↔ applies check_ed87aab0dcb2_16 e c :=
  matches_iff check_ed87aab0dcb2_16 e c
example : tests check_ed87aab0dcb2_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十一条（节选）　鼓励对煤矸石、粉煤灰等工业固体废物开展矿井（坑）充填或者回填、生产建筑材料、回收矿产品、制取化工产品、筑路、土地复垦等多途径综合利用。
鼓励事项
-/
def check_ed87aab0dcb2_21 : Rule := ⟨.encourage, "", none, "对煤矸石、粉煤灰等工业固体废物开展矿井（坑）充填或者回填、生产建筑材料、回收矿产品、制取化工产品、筑路、土地复垦等多途径综合利用"⟩
theorem rule_ed87aab0dcb2_21 (e : Evidence) (c : Claim) :
    review check_ed87aab0dcb2_21 e c = .matchesText ↔ applies check_ed87aab0dcb2_21 e c :=
  matches_iff check_ed87aab0dcb2_21 e c
example : tests check_ed87aab0dcb2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十二条（节选）　鼓励建设单位、施工单位采用符合国家、行业或者地方质量标准要求的煤矸石、粉煤灰、脱硫石膏、建筑垃圾等固体废物综合利用产品。
鼓励事项
-/
def check_ed87aab0dcb2_22 : Rule := ⟨.encourage, "", none, "建设单位、施工单位采用符合国家、行业或者地方质量标准要求的煤矸石、粉煤灰、脱硫石膏、建筑垃圾等固体废物综合利用产品"⟩
theorem rule_ed87aab0dcb2_22 (e : Evidence) (c : Claim) :
    review check_ed87aab0dcb2_22 e c = .matchesText ↔ applies check_ed87aab0dcb2_22 e c :=
  matches_iff check_ed87aab0dcb2_22 e c
example : tests check_ed87aab0dcb2_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十六条（节选）　鼓励和支持农业劳动者及时回收废弃农用薄膜。
鼓励与支持事项
-/
def check_ed87aab0dcb2_26 : Rule := ⟨.both, "", none, "农业劳动者及时回收废弃农用薄膜"⟩
theorem rule_ed87aab0dcb2_26 (e : Evidence) (c : Claim) :
    review check_ed87aab0dcb2_26 e c = .matchesText ↔ applies check_ed87aab0dcb2_26 e c :=
  matches_iff check_ed87aab0dcb2_26 e c
example : tests check_ed87aab0dcb2_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第十二条（节选）　鼓励有条件的产生餐厨垃圾的单位对餐厨垃圾进行分选、脱水等预处理。
鼓励事项
-/
def check_266a91480f88_12 : Rule := ⟨.encourage, "", some "有条件的", "产生餐厨垃圾的单位对餐厨垃圾进行分选、脱水等预处理"⟩
theorem rule_266a91480f88_12 (e : Evidence) (c : Claim) :
    review check_266a91480f88_12 e c = .matchesText ↔ applies check_266a91480f88_12 e c :=
  matches_iff check_266a91480f88_12 e c
example : tests check_266a91480f88_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第六条（节选）　鼓励社会资本参与大气污染防治。
鼓励事项
-/
def check_65fbfef5b1cd_6 : Rule := ⟨.encourage, "", none, "社会资本参与大气污染防治"⟩
theorem rule_65fbfef5b1cd_6 (e : Evidence) (c : Claim) :
    review check_65fbfef5b1cd_6 e c = .matchesText ↔ applies check_65fbfef5b1cd_6 e c :=
  matches_iff check_65fbfef5b1cd_6 e c
example : tests check_65fbfef5b1cd_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第七条（节选）　鼓励社会力量依法参与佛宫寺释迦塔的保护工作。
鼓励事项
-/
def check_f3dfb5f6dd55_7 : Rule := ⟨.encourage, "", none, "社会力量依法参与佛宫寺释迦塔的保护工作"⟩
theorem rule_f3dfb5f6dd55_7 (e : Evidence) (c : Claim) :
    review check_f3dfb5f6dd55_7 e c = .matchesText ↔ applies check_f3dfb5f6dd55_7 e c :=
  matches_iff check_f3dfb5f6dd55_7 e c
example : tests check_f3dfb5f6dd55_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第十六条（节选）　鼓励村（居）民委员会将文明行为规范纳入村（居）民公约、自治章程。
鼓励事项
-/
def check_6584c37034c1_16 : Rule := ⟨.encourage, "", none, "村（居）民委员会将文明行为规范纳入村（居）民公约、自治章程"⟩
theorem rule_6584c37034c1_16 (e : Evidence) (c : Claim) :
    review check_6584c37034c1_16 e c = .matchesText ↔ applies check_6584c37034c1_16 e c :=
  matches_iff check_6584c37034c1_16 e c
example : tests check_6584c37034c1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十二条（节选）　鼓励在桑干河流域建设并推广水土流失综合治理示范区。
鼓励事项
-/
def check_adbd0f335c7d_22 : Rule := ⟨.encourage, "", none, "在桑干河流域建设并推广水土流失综合治理示范区"⟩
theorem rule_adbd0f335c7d_22 (e : Evidence) (c : Claim) :
    review check_adbd0f335c7d_22 e c = .matchesText ↔ applies check_adbd0f335c7d_22 e c :=
  matches_iff check_adbd0f335c7d_22 e c
example : tests check_adbd0f335c7d_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十七条（节选）　鼓励利用市场化方式推进矿山生态修复。
鼓励事项
-/
def check_adbd0f335c7d_27 : Rule := ⟨.encourage, "", none, "利用市场化方式推进矿山生态修复"⟩
theorem rule_adbd0f335c7d_27 (e : Evidence) (c : Claim) :
    review check_adbd0f335c7d_27 e c = .matchesText ↔ applies check_adbd0f335c7d_27 e c :=
  matches_iff check_adbd0f335c7d_27 e c
example : tests check_adbd0f335c7d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第七条（节选）　鼓励组织和个人开展长城及古堡保护有关知识和法律、法规的宣传。
鼓励事项
-/
def check_daef48505913_7 : Rule := ⟨.encourage, "", none, "组织和个人开展长城及古堡保护有关知识和法律、法规的宣传"⟩
theorem rule_daef48505913_7 (e : Evidence) (c : Claim) :
    review check_daef48505913_7 e c = .matchesText ↔ applies check_daef48505913_7 e c :=
  matches_iff check_daef48505913_7 e c
example : tests check_daef48505913_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十六条（节选）　鼓励、支持社会力量参与长城及古堡保护和开展文化研究工作。
鼓励与支持事项
-/
def check_daef48505913_16 : Rule := ⟨.both, "", none, "社会力量参与长城及古堡保护和开展文化研究工作"⟩
theorem rule_daef48505913_16 (e : Evidence) (c : Claim) :
    review check_daef48505913_16 e c = .matchesText ↔ applies check_daef48505913_16 e c :=
  matches_iff check_daef48505913_16 e c
example : tests check_daef48505913_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
