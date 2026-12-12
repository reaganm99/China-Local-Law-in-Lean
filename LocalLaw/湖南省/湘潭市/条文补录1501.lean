import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文节选
第二条（节选）　鼓励高等院校、研究开发机构及其他组织设立科技成果转化基金。
鼓励事项
-/
def check_a38f84906b29_2 : Rule := ⟨.encourage, "", none, "高等院校、研究开发机构及其他组织设立科技成果转化基金"⟩
theorem rule_a38f84906b29_2 (e : Evidence) (c : Claim) :
    review check_a38f84906b29_2 e c = .matchesText ↔ applies check_a38f84906b29_2 e c :=
  matches_iff check_a38f84906b29_2 e c
example : tests check_a38f84906b29_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文节选
第八条（节选）　鼓励高等院校、研究开发机构等单位对从事科技成果转化、应用技术开发和基础研究的科技人员采取分类评价。
鼓励事项
-/
def check_a38f84906b29_8 : Rule := ⟨.encourage, "", none, "高等院校、研究开发机构等单位对从事科技成果转化、应用技术开发和基础研究的科技人员采取分类评价"⟩
theorem rule_a38f84906b29_8 (e : Evidence) (c : Claim) :
    review check_a38f84906b29_8 e c = .matchesText ↔ applies check_a38f84906b29_8 e c :=
  matches_iff check_a38f84906b29_8 e c
example : tests check_a38f84906b29_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第六条（节选）　鼓励物业、家政等服务企业为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务。
鼓励事项
-/
def check_1dd55f92e894_6 : Rule := ⟨.encourage, "", none, "物业、家政等服务企业为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务"⟩
theorem rule_1dd55f92e894_6 (e : Evidence) (c : Claim) :
    review check_1dd55f92e894_6 e c = .matchesText ↔ applies check_1dd55f92e894_6 e c :=
  matches_iff check_1dd55f92e894_6 e c
example : tests check_1dd55f92e894_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第十三条（节选）　鼓励机关、企事业单位、人民团体探索建立员工家庭直系亲属老年人陪护假、护理假制度。
鼓励事项
-/
def check_1dd55f92e894_13 : Rule := ⟨.encourage, "", none, "机关、企事业单位、人民团体探索建立员工家庭直系亲属老年人陪护假、护理假制度"⟩
theorem rule_1dd55f92e894_13 (e : Evidence) (c : Claim) :
    review check_1dd55f92e894_13 e c = .matchesText ↔ applies check_1dd55f92e894_13 e c :=
  matches_iff check_1dd55f92e894_13 e c
example : tests check_1dd55f92e894_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第三十五条（节选）　鼓励和支持群众认可度高、调解经验丰富的人民调解员成立个人调解工作室。
鼓励与支持事项
-/
def check_12f1d109c61f_35 : Rule := ⟨.both, "", none, "群众认可度高、调解经验丰富的人民调解员成立个人调解工作室"⟩
theorem rule_12f1d109c61f_35 (e : Evidence) (c : Claim) :
    review check_12f1d109c61f_35 e c = .matchesText ↔ applies check_12f1d109c61f_35 e c :=
  matches_iff check_12f1d109c61f_35 e c
example : tests check_12f1d109c61f_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第三十七条（节选）　鼓励、支持符合条件的社会组织参与社区治理、应急处置、社区矫正、社会帮教、服务特殊人群等平安建设活动。
鼓励与支持事项
-/
def check_12f1d109c61f_37 : Rule := ⟨.both, "", some "符合条件的", "社会组织参与社区治理、应急处置、社区矫正、社会帮教、服务特殊人群等平安建设活动"⟩
theorem rule_12f1d109c61f_37 (e : Evidence) (c : Claim) :
    review check_12f1d109c61f_37 e c = .matchesText ↔ applies check_12f1d109c61f_37 e c :=
  matches_iff check_12f1d109c61f_37 e c
example : tests check_12f1d109c61f_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第八条（节选）　鼓励单位和个人依法开展志愿服务活动。
鼓励事项
-/
def check_d06fbeb054ee_8 : Rule := ⟨.encourage, "", none, "单位和个人依法开展志愿服务活动"⟩
theorem rule_d06fbeb054ee_8 (e : Evidence) (c : Claim) :
    review check_d06fbeb054ee_8 e c = .matchesText ↔ applies check_d06fbeb054ee_8 e c :=
  matches_iff check_d06fbeb054ee_8 e c
example : tests check_d06fbeb054ee_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十一条（节选）　鼓励为他人提供力所能及的帮助。
鼓励事项
-/
def check_d06fbeb054ee_11 : Rule := ⟨.encourage, "", none, "为他人提供力所能及的帮助"⟩
theorem rule_d06fbeb054ee_11 (e : Evidence) (c : Claim) :
    review check_d06fbeb054ee_11 e c = .matchesText ↔ applies check_d06fbeb054ee_11 e c :=
  matches_iff check_d06fbeb054ee_11 e c
example : tests check_d06fbeb054ee_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十四条（节选）　鼓励单位和个人参与文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动。
鼓励事项
-/
def check_d06fbeb054ee_14 : Rule := ⟨.encourage, "", none, "单位和个人参与文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动"⟩
theorem rule_d06fbeb054ee_14 (e : Evidence) (c : Claim) :
    review check_d06fbeb054ee_14 e c = .matchesText ↔ applies check_d06fbeb054ee_14 e c :=
  matches_iff check_d06fbeb054ee_14 e c
example : tests check_d06fbeb054ee_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十四条（节选）　鼓励企业和其他组织在同等条件下优先录用道德模范、身边好人、优秀志愿者等文明行为先进人物。
鼓励事项
-/
def check_d06fbeb054ee_34 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先录用道德模范、身边好人、优秀志愿者等文明行为先进人物"⟩
theorem rule_d06fbeb054ee_34 (e : Evidence) (c : Claim) :
    review check_d06fbeb054ee_34 e c = .matchesText ↔ applies check_d06fbeb054ee_34 e c :=
  matches_iff check_d06fbeb054ee_34 e c
example : tests check_d06fbeb054ee_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第八条（节选）　鼓励和支持大专院校、科研机构和企业开展爱国卫生科学研究、推广先进技术；
鼓励与支持事项
-/
def check_5665a8b31a23_8 : Rule := ⟨.both, "", none, "大专院校、科研机构和企业开展爱国卫生科学研究、推广先进技术"⟩
theorem rule_5665a8b31a23_8 (e : Evidence) (c : Claim) :
    review check_5665a8b31a23_8 e c = .matchesText ↔ applies check_5665a8b31a23_8 e c :=
  matches_iff check_5665a8b31a23_8 e c
example : tests check_5665a8b31a23_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十四条（节选）　鼓励相关行业协会、动物保护组织和其他有关社会组织依法参与文明养犬、培训服务和宣传教育等工作。
鼓励事项
-/
def check_5665a8b31a23_14 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织和其他有关社会组织依法参与文明养犬、培训服务和宣传教育等工作"⟩
theorem rule_5665a8b31a23_14 (e : Evidence) (c : Claim) :
    review check_5665a8b31a23_14 e c = .matchesText ↔ applies check_5665a8b31a23_14 e c :=
  matches_iff check_5665a8b31a23_14 e c
example : tests check_5665a8b31a23_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
