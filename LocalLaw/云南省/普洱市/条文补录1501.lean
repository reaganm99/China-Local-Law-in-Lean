import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第六条（节选）　鼓励和支持有条件的集体经济组织、村（居）民委员会将集体经济收益按一定比例用于养老服务。
鼓励与支持事项
-/
def check_0e62bd00764a_6 : Rule := ⟨.both, "", some "有条件的", "集体经济组织、村（居）民委员会将集体经济收益按一定比例用于养老服务"⟩
theorem rule_0e62bd00764a_6 (e : Evidence) (c : Claim) :
    review check_0e62bd00764a_6 e c = .matchesText ↔ applies check_0e62bd00764a_6 e c :=
  matches_iff check_0e62bd00764a_6 e c
example : tests check_0e62bd00764a_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十八条（节选）　鼓励和支持符合条件的企业事业单位、社会组织、个人兴办运营养老服务机构。
鼓励与支持事项
-/
def check_0e62bd00764a_18 : Rule := ⟨.both, "", some "符合条件的", "企业事业单位、社会组织、个人兴办运营养老服务机构"⟩
theorem rule_0e62bd00764a_18 (e : Evidence) (c : Claim) :
    review check_0e62bd00764a_18 e c = .matchesText ↔ applies check_0e62bd00764a_18 e c :=
  matches_iff check_0e62bd00764a_18 e c
example : tests check_0e62bd00764a_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十四条（节选）　鼓励和支持符合条件的医疗机构转型为提供养老、康复、护理等服务的医养结合机构。
鼓励与支持事项
-/
def check_0e62bd00764a_24 : Rule := ⟨.both, "", some "符合条件的", "医疗机构转型为提供养老、康复、护理等服务的医养结合机构"⟩
theorem rule_0e62bd00764a_24 (e : Evidence) (c : Claim) :
    review check_0e62bd00764a_24 e c = .matchesText ↔ applies check_0e62bd00764a_24 e c :=
  matches_iff check_0e62bd00764a_24 e c
example : tests check_0e62bd00764a_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十八条（节选）　鼓励和支持相关企业、行业培育以康养产业为主体的养老服务产业。
鼓励与支持事项
-/
def check_0e62bd00764a_28 : Rule := ⟨.both, "", none, "相关企业、行业培育以康养产业为主体的养老服务产业"⟩
theorem rule_0e62bd00764a_28 (e : Evidence) (c : Claim) :
    review check_0e62bd00764a_28 e c = .matchesText ↔ applies check_0e62bd00764a_28 e c :=
  matches_iff check_0e62bd00764a_28 e c
example : tests check_0e62bd00764a_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十三条（节选）　鼓励和支持金融机构为养老服务项目提供贷款、融资租赁、信托等金融服务。
鼓励与支持事项
-/
def check_0e62bd00764a_33 : Rule := ⟨.both, "", none, "金融机构为养老服务项目提供贷款、融资租赁、信托等金融服务"⟩
theorem rule_0e62bd00764a_33 (e : Evidence) (c : Claim) :
    review check_0e62bd00764a_33 e c = .matchesText ↔ applies check_0e62bd00764a_33 e c :=
  matches_iff check_0e62bd00764a_33 e c
example : tests check_0e62bd00764a_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十五条（节选）　鼓励、支持高等院校、研究机构、社会组织、其他单位和个人依法开展茶马古道文化遗产资源调查、科学研究、学术交流等活动。
鼓励与支持事项
-/
def check_a6f9c0e63912_15 : Rule := ⟨.both, "", none, "高等院校、研究机构、社会组织、其他单位和个人依法开展茶马古道文化遗产资源调查、科学研究、学术交流等活动"⟩
theorem rule_a6f9c0e63912_15 (e : Evidence) (c : Claim) :
    review check_a6f9c0e63912_15 e c = .matchesText ↔ applies check_a6f9c0e63912_15 e c :=
  matches_iff check_a6f9c0e63912_15 e c
example : tests check_a6f9c0e63912_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
