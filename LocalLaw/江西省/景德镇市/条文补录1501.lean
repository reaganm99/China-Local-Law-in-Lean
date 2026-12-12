import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第七条（节选）　鼓励社会资本参与地下管线投资、建设和运营。
鼓励事项
-/
def check_cb9c55c4cc90_7 : Rule := ⟨.encourage, "", none, "社会资本参与地下管线投资、建设和运营"⟩
theorem rule_cb9c55c4cc90_7 (e : Evidence) (c : Claim) :
    review check_cb9c55c4cc90_7 e c = .matchesText ↔ applies check_cb9c55c4cc90_7 e c :=
  matches_iff check_cb9c55c4cc90_7 e c
example : tests check_cb9c55c4cc90_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第五条（节选）　鼓励工会、共青团、妇联、志愿者组织、环保组织等做好市容和环境卫生的宣传、培训和动员工作。
鼓励事项
-/
def check_b059d200837b_5 : Rule := ⟨.encourage, "", none, "工会、共青团、妇联、志愿者组织、环保组织等做好市容和环境卫生的宣传、培训和动员工作"⟩
theorem rule_b059d200837b_5 (e : Evidence) (c : Claim) :
    review check_b059d200837b_5 e c = .matchesText ↔ applies check_b059d200837b_5 e c :=
  matches_iff check_b059d200837b_5 e c
example : tests check_b059d200837b_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第四十二条（节选）　鼓励沿街单位的厕所对社会免费开放。
鼓励事项
-/
def check_b059d200837b_42 : Rule := ⟨.encourage, "", none, "沿街单位的厕所对社会免费开放"⟩
theorem rule_b059d200837b_42 (e : Evidence) (c : Claim) :
    review check_b059d200837b_42 e c = .matchesText ↔ applies check_b059d200837b_42 e c :=
  matches_iff check_b059d200837b_42 e c
example : tests check_b059d200837b_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第十七条（节选）　鼓励开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
鼓励事项
-/
def check_1a007cf594d0_17 : Rule := ⟨.encourage, "", none, "开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_1a007cf594d0_17 (e : Evidence) (c : Claim) :
    review check_1a007cf594d0_17 e c = .matchesText ↔ applies check_1a007cf594d0_17 e c :=
  matches_iff check_1a007cf594d0_17 e c
example : tests check_1a007cf594d0_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第十八条（节选）　鼓励、支持单位和个人参加慈善公益活动。
鼓励与支持事项
-/
def check_1a007cf594d0_18 : Rule := ⟨.both, "", none, "单位和个人参加慈善公益活动"⟩
theorem rule_1a007cf594d0_18 (e : Evidence) (c : Claim) :
    review check_1a007cf594d0_18 e c = .matchesText ↔ applies check_1a007cf594d0_18 e c :=
  matches_iff check_1a007cf594d0_18 e c
example : tests check_1a007cf594d0_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十条（节选）　鼓励自然人、法人和非法人组织采取多种形式参与陶瓷文化传承创新活动。
鼓励事项
-/
def check_1b8a3df69929_10 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织采取多种形式参与陶瓷文化传承创新活动"⟩
theorem rule_1b8a3df69929_10 (e : Evidence) (c : Claim) :
    review check_1b8a3df69929_10 e c = .matchesText ↔ applies check_1b8a3df69929_10 e c :=
  matches_iff check_1b8a3df69929_10 e c
example : tests check_1b8a3df69929_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十七条（节选）　鼓励自然人、法人和非法人组织向市、县（市、区）人民政府文化旅游主管部门提供陶瓷文化资源的线索和实物等。
鼓励事项
-/
def check_1b8a3df69929_17 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织向市、县（市、区）人民政府文化旅游主管部门提供陶瓷文化资源的线索和实物等"⟩
theorem rule_1b8a3df69929_17 (e : Evidence) (c : Claim) :
    review check_1b8a3df69929_17 e c = .matchesText ↔ applies check_1b8a3df69929_17 e c :=
  matches_iff check_1b8a3df69929_17 e c
example : tests check_1b8a3df69929_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十五条（节选）　鼓励和支持社会力量通过自建或者与学校、科研机构等共建教学研究和实践基地、生产性保护基地、传承基地等形式培养陶瓷文化专业人才。
鼓励与支持事项
-/
def check_1b8a3df69929_35 : Rule := ⟨.both, "", none, "社会力量通过自建或者与学校、科研机构等共建教学研究和实践基地、生产性保护基地、传承基地等形式培养陶瓷文化专业人才"⟩
theorem rule_1b8a3df69929_35 (e : Evidence) (c : Claim) :
    review check_1b8a3df69929_35 e c = .matchesText ↔ applies check_1b8a3df69929_35 e c :=
  matches_iff check_1b8a3df69929_35 e c
example : tests check_1b8a3df69929_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
