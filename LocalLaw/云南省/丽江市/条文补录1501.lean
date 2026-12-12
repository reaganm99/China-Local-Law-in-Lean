import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第九条（节选）　鼓励村（居）民积极参加乡村清洁公益性活动。
鼓励事项
-/
def check_7f8750089561_9 : Rule := ⟨.encourage, "", none, "村（居）民积极参加乡村清洁公益性活动"⟩
theorem rule_7f8750089561_9 (e : Evidence) (c : Claim) :
    review check_7f8750089561_9 e c = .matchesText ↔ applies check_7f8750089561_9 e c :=
  matches_iff check_7f8750089561_9 e c
example : tests check_7f8750089561_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第三十四条（节选）　鼓励社会资本参与生活垃圾分类投放、收集、运输、处置以及再生资源回收利用等设施的建设和运营。
鼓励事项
-/
def check_8aaffd0a314c_34 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾分类投放、收集、运输、处置以及再生资源回收利用等设施的建设和运营"⟩
theorem rule_8aaffd0a314c_34 (e : Evidence) (c : Claim) :
    review check_8aaffd0a314c_34 e c = .matchesText ↔ applies check_8aaffd0a314c_34 e c :=
  matches_iff check_8aaffd0a314c_34 e c
example : tests check_8aaffd0a314c_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第七条（节选）　鼓励单位和个人参与城市管理志愿服务活动。
鼓励事项
-/
def check_66e083786c55_7 : Rule := ⟨.encourage, "", none, "单位和个人参与城市管理志愿服务活动"⟩
theorem rule_66e083786c55_7 (e : Evidence) (c : Claim) :
    review check_66e083786c55_7 e c = .matchesText ↔ applies check_66e083786c55_7 e c :=
  matches_iff check_66e083786c55_7 e c
example : tests check_66e083786c55_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第四十条（节选）　鼓励有条件的机关、企业、事业单位配建的停车设施非工作时间向社会公众提供停车服务。
鼓励事项
-/
def check_66e083786c55_40 : Rule := ⟨.encourage, "", some "有条件的", "机关、企业、事业单位配建的停车设施非工作时间向社会公众提供停车服务"⟩
theorem rule_66e083786c55_40 (e : Evidence) (c : Claim) :
    review check_66e083786c55_40 e c = .matchesText ↔ applies check_66e083786c55_40 e c :=
  matches_iff check_66e083786c55_40 e c
example : tests check_66e083786c55_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十二条（节选）　鼓励开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动。
鼓励事项
-/
def check_7e89b130f6b0_12 : Rule := ⟨.encourage, "", none, "开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动"⟩
theorem rule_7e89b130f6b0_12 (e : Evidence) (c : Claim) :
    review check_7e89b130f6b0_12 e c = .matchesText ↔ applies check_7e89b130f6b0_12 e c :=
  matches_iff check_7e89b130f6b0_12 e c
example : tests check_7e89b130f6b0_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十条（节选）　鼓励旅游行业组织会员在自愿的基础上参与旅游宣传促销经费的统筹。
鼓励事项
-/
def check_d62a4ddcdbe3_10 : Rule := ⟨.encourage, "", none, "旅游行业组织会员在自愿的基础上参与旅游宣传促销经费的统筹"⟩
theorem rule_d62a4ddcdbe3_10 (e : Evidence) (c : Claim) :
    review check_d62a4ddcdbe3_10 e c = .matchesText ↔ applies check_d62a4ddcdbe3_10 e c :=
  matches_iff check_d62a4ddcdbe3_10 e c
example : tests check_d62a4ddcdbe3_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十一条（节选）　鼓励旅游景区、旅游度假区或者演艺公司开发体现地方民族文化特色的旅游产品。
鼓励事项
-/
def check_d62a4ddcdbe3_11 : Rule := ⟨.encourage, "", none, "旅游景区、旅游度假区或者演艺公司开发体现地方民族文化特色的旅游产品"⟩
theorem rule_d62a4ddcdbe3_11 (e : Evidence) (c : Claim) :
    review check_d62a4ddcdbe3_11 e c = .matchesText ↔ applies check_d62a4ddcdbe3_11 e c :=
  matches_iff check_d62a4ddcdbe3_11 e c
example : tests check_d62a4ddcdbe3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十八条（节选）　鼓励社会组织和公民积极参加旅游志愿服务。
鼓励事项
-/
def check_d62a4ddcdbe3_18 : Rule := ⟨.encourage, "", none, "社会组织和公民积极参加旅游志愿服务"⟩
theorem rule_d62a4ddcdbe3_18 (e : Evidence) (c : Claim) :
    review check_d62a4ddcdbe3_18 e c = .matchesText ↔ applies check_d62a4ddcdbe3_18 e c :=
  matches_iff check_d62a4ddcdbe3_18 e c
example : tests check_d62a4ddcdbe3_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
