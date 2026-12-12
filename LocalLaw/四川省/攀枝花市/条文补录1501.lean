import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第五条（节选）　鼓励在村规民约中对自然保护区保护作出规定。
鼓励事项
-/
def check_b63c04058019_5 : Rule := ⟨.encourage, "", none, "在村规民约中对自然保护区保护作出规定"⟩
theorem rule_b63c04058019_5 (e : Evidence) (c : Claim) :
    review check_b63c04058019_5 e c = .matchesText ↔ applies check_b63c04058019_5 e c :=
  matches_iff check_b63c04058019_5 e c
example : tests check_b63c04058019_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第七条（节选）　鼓励基层群众性自治组织、社会组织、公共场所管理者、业主委员会、物业服务人、志愿者等依法开展噪声污染防治法律法规和知识的宣传。
鼓励事项
-/
def check_c131f019448e_7 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、社会组织、公共场所管理者、业主委员会、物业服务人、志愿者等依法开展噪声污染防治法律法规和知识的宣传"⟩
theorem rule_c131f019448e_7 (e : Evidence) (c : Claim) :
    review check_c131f019448e_7 e c = .matchesText ↔ applies check_c131f019448e_7 e c :=
  matches_iff check_c131f019448e_7 e c
example : tests check_c131f019448e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十条（节选）　鼓励和支持公民、法人和其他组织参与安宁河流域生态环境保护和修复、资源开发和节约利用、促进高质量发展的活动。
鼓励与支持事项
-/
def check_bfeb50896226_10 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与安宁河流域生态环境保护和修复、资源开发和节约利用、促进高质量发展的活动"⟩
theorem rule_bfeb50896226_10 (e : Evidence) (c : Claim) :
    review check_bfeb50896226_10 e c = .matchesText ↔ applies check_bfeb50896226_10 e c :=
  matches_iff check_bfeb50896226_10 e c
example : tests check_bfeb50896226_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十一条（节选）　鼓励安宁河流域县级以上地方人民政府与相邻同级人民政府建立安宁河流域横向生态保护补偿长效机制。
鼓励事项
-/
def check_bfeb50896226_61 : Rule := ⟨.encourage, "", none, "安宁河流域县级以上地方人民政府与相邻同级人民政府建立安宁河流域横向生态保护补偿长效机制"⟩
theorem rule_bfeb50896226_61 (e : Evidence) (c : Claim) :
    review check_bfeb50896226_61 e c = .matchesText ↔ applies check_bfeb50896226_61 e c :=
  matches_iff check_bfeb50896226_61 e c
example : tests check_bfeb50896226_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二十七条（节选）　鼓励和支持开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_541bb13ef9fa_27 : Rule := ⟨.both, "", none, "开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_541bb13ef9fa_27 (e : Evidence) (c : Claim) :
    review check_541bb13ef9fa_27 e c = .matchesText ↔ applies check_541bb13ef9fa_27 e c :=
  matches_iff check_541bb13ef9fa_27 e c
example : tests check_541bb13ef9fa_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二十八条（节选）　鼓励企业、社会组织对其职工、会员的突出文明行为进行表扬或者奖励。
鼓励事项
-/
def check_541bb13ef9fa_28 : Rule := ⟨.encourage, "", none, "企业、社会组织对其职工、会员的突出文明行为进行表扬或者奖励"⟩
theorem rule_541bb13ef9fa_28 (e : Evidence) (c : Claim) :
    review check_541bb13ef9fa_28 e c = .matchesText ↔ applies check_541bb13ef9fa_28 e c :=
  matches_iff check_541bb13ef9fa_28 e c
example : tests check_541bb13ef9fa_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第六条（节选）　鼓励和支持森林、林木、林地、草原的经营管理单位和个人参加森林草原火灾保险。
鼓励与支持事项
-/
def check_c23d817f35af_6 : Rule := ⟨.both, "", none, "森林、林木、林地、草原的经营管理单位和个人参加森林草原火灾保险"⟩
theorem rule_c23d817f35af_6 (e : Evidence) (c : Claim) :
    review check_c23d817f35af_6 e c = .matchesText ↔ applies check_c23d817f35af_6 e c :=
  matches_iff check_c23d817f35af_6 e c
example : tests check_c23d817f35af_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
