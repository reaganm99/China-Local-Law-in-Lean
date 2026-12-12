import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第五条（节选）　鼓励业主委员会、建设单位、物业服务企业委托第三方机构开展项目承接查验、物业费测算、物业服务质量评估等活动。
鼓励事项
-/
def check_103ab5ba880e_5 : Rule := ⟨.encourage, "", none, "业主委员会、建设单位、物业服务企业委托第三方机构开展项目承接查验、物业费测算、物业服务质量评估等活动"⟩
theorem rule_103ab5ba880e_5 (e : Evidence) (c : Claim) :
    review check_103ab5ba880e_5 e c = .matchesText ↔ applies check_103ab5ba880e_5 e c :=
  matches_iff check_103ab5ba880e_5 e c
example : tests check_103ab5ba880e_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第二十九条（节选）　鼓励推荐本住宅物业管理区域内业主中的先进模范人物以及具有建设、管理、财经、法律等方面专业知识的业主作为业主委员会成员候选人。
鼓励事项
-/
def check_103ab5ba880e_29 : Rule := ⟨.encourage, "", none, "推荐本住宅物业管理区域内业主中的先进模范人物以及具有建设、管理、财经、法律等方面专业知识的业主作为业主委员会成员候选人"⟩
theorem rule_103ab5ba880e_29 (e : Evidence) (c : Claim) :
    review check_103ab5ba880e_29 e c = .matchesText ↔ applies check_103ab5ba880e_29 e c :=
  matches_iff check_103ab5ba880e_29 e c
example : tests check_103ab5ba880e_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第二十一条（节选）　鼓励电梯相关行业组织和社会团体制定住宅电梯维护保养团体标准。
鼓励事项
-/
def check_ff2e9311b668_21 : Rule := ⟨.encourage, "", none, "电梯相关行业组织和社会团体制定住宅电梯维护保养团体标准"⟩
theorem rule_ff2e9311b668_21 (e : Evidence) (c : Claim) :
    review check_ff2e9311b668_21 e c = .matchesText ↔ applies check_ff2e9311b668_21 e c :=
  matches_iff check_ff2e9311b668_21 e c
example : tests check_ff2e9311b668_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十条（节选）　鼓励利用城市道路、广场、公园绿地等地下公共空间建设停车场。
鼓励事项
-/
def check_abb0fd635a27_10 : Rule := ⟨.encourage, "", none, "利用城市道路、广场、公园绿地等地下公共空间建设停车场"⟩
theorem rule_abb0fd635a27_10 (e : Evidence) (c : Claim) :
    review check_abb0fd635a27_10 e c = .matchesText ↔ applies check_abb0fd635a27_10 e c :=
  matches_iff check_abb0fd635a27_10 e c
example : tests check_abb0fd635a27_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十七条（节选）　鼓励社会力量投资建设、经营公共停车场。
鼓励事项
-/
def check_abb0fd635a27_17 : Rule := ⟨.encourage, "", none, "社会力量投资建设、经营公共停车场"⟩
theorem rule_abb0fd635a27_17 (e : Evidence) (c : Claim) :
    review check_abb0fd635a27_17 e c = .matchesText ↔ applies check_abb0fd635a27_17 e c :=
  matches_iff check_abb0fd635a27_17 e c
example : tests check_abb0fd635a27_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第三十二条（节选）　鼓励和支持在电动自行车集中停放场所设置充电设施。
鼓励与支持事项
-/
def check_abb0fd635a27_32 : Rule := ⟨.both, "", none, "在电动自行车集中停放场所设置充电设施"⟩
theorem rule_abb0fd635a27_32 (e : Evidence) (c : Claim) :
    review check_abb0fd635a27_32 e c = .matchesText ↔ applies check_abb0fd635a27_32 e c :=
  matches_iff check_abb0fd635a27_32 e c
example : tests check_abb0fd635a27_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十八条（节选）　鼓励企业和其他组织在同等条件下优先录用道德模范、身边好人、优秀志愿者等先进人物。
鼓励事项
-/
def check_da58e444018b_28 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先录用道德模范、身边好人、优秀志愿者等先进人物"⟩
theorem rule_da58e444018b_28 (e : Evidence) (c : Claim) :
    review check_da58e444018b_28 e c = .matchesText ↔ applies check_da58e444018b_28 e c :=
  matches_iff check_da58e444018b_28 e c
example : tests check_da58e444018b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三十六条（节选）　鼓励女职工集中的国家机关、企事业单位配备独立的母婴室。
鼓励事项
-/
def check_da58e444018b_36 : Rule := ⟨.encourage, "", none, "女职工集中的国家机关、企事业单位配备独立的母婴室"⟩
theorem rule_da58e444018b_36 (e : Evidence) (c : Claim) :
    review check_da58e444018b_36 e c = .matchesText ↔ applies check_da58e444018b_36 e c :=
  matches_iff check_da58e444018b_36 e c
example : tests check_da58e444018b_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十六条（节选）　鼓励支持自然人、法人和非法人组织建立与文物保护利用有关的博物馆、纪念馆、展览馆等场馆。
鼓励与支持事项
-/
def check_0cf3cf18efbb_36 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织建立与文物保护利用有关的博物馆、纪念馆、展览馆等场馆"⟩
theorem rule_0cf3cf18efbb_36 (e : Evidence) (c : Claim) :
    review check_0cf3cf18efbb_36 e c = .matchesText ↔ applies check_0cf3cf18efbb_36 e c :=
  matches_iff check_0cf3cf18efbb_36 e c
example : tests check_0cf3cf18efbb_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第七条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务等形式参与湿地保护活动。
鼓励事项
-/
def check_bfc91567ae57_7 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务等形式参与湿地保护活动"⟩
theorem rule_bfc91567ae57_7 (e : Evidence) (c : Claim) :
    review check_bfc91567ae57_7 e c = .matchesText ↔ applies check_bfc91567ae57_7 e c :=
  matches_iff check_bfc91567ae57_7 e c
example : tests check_bfc91567ae57_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
