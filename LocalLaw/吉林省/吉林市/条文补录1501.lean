import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第七条（节选）　鼓励社会各界依法对工业遗产进行宣传推介。
鼓励事项
-/
def check_a215fae0fbd1_7 : Rule := ⟨.encourage, "", none, "社会各界依法对工业遗产进行宣传推介"⟩
theorem rule_a215fae0fbd1_7 (e : Evidence) (c : Claim) :
    review check_a215fae0fbd1_7 e c = .matchesText ↔ applies check_a215fae0fbd1_7 e c :=
  matches_iff check_a215fae0fbd1_7 e c
example : tests check_a215fae0fbd1_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十三条（节选）　支持职业旅游教育和民办旅游教育的发展；
支持事项
-/
def check_ef06595ad1cd_13 : Rule := ⟨.support, "", none, "职业旅游教育和民办旅游教育的发展"⟩
theorem rule_ef06595ad1cd_13 (e : Evidence) (c : Claim) :
    review check_ef06595ad1cd_13 e c = .matchesText ↔ applies check_ef06595ad1cd_13 e c :=
  matches_iff check_ef06595ad1cd_13 e c
example : tests check_ef06595ad1cd_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十七条（节选）　鼓励旅行社通过各种形式招徕域外游客。
鼓励事项
-/
def check_ef06595ad1cd_17 : Rule := ⟨.encourage, "", none, "旅行社通过各种形式招徕域外游客"⟩
theorem rule_ef06595ad1cd_17 (e : Evidence) (c : Claim) :
    review check_ef06595ad1cd_17 e c = .matchesText ↔ applies check_ef06595ad1cd_17 e c :=
  matches_iff check_ef06595ad1cd_17 e c
example : tests check_ef06595ad1cd_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十三条（节选）　鼓励依托工业、农业、商业、体育、科技、文化、教育等资源开发新型旅游产品。
鼓励事项
-/
def check_ef06595ad1cd_23 : Rule := ⟨.encourage, "", none, "依托工业、农业、商业、体育、科技、文化、教育等资源开发新型旅游产品"⟩
theorem rule_ef06595ad1cd_23 (e : Evidence) (c : Claim) :
    review check_ef06595ad1cd_23 e c = .matchesText ↔ applies check_ef06595ad1cd_23 e c :=
  matches_iff check_ef06595ad1cd_23 e c
example : tests check_ef06595ad1cd_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十四条（节选）　鼓励开发能够展现本市历史文化、名胜古迹、特产资源、城市建设、现代科技、风土人情、山水风光等方面的旅游商品。
鼓励事项
-/
def check_ef06595ad1cd_24 : Rule := ⟨.encourage, "", none, "开发能够展现本市历史文化、名胜古迹、特产资源、城市建设、现代科技、风土人情、山水风光等方面的旅游商品"⟩
theorem rule_ef06595ad1cd_24 (e : Evidence) (c : Claim) :
    review check_ef06595ad1cd_24 e c = .matchesText ↔ applies check_ef06595ad1cd_24 e c :=
  matches_iff check_ef06595ad1cd_24 e c
example : tests check_ef06595ad1cd_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第六条（节选）　鼓励社会组织和个人向国家捐献档案和资料。
鼓励事项
-/
def check_b19f1ba95a1e_6 : Rule := ⟨.encourage, "", none, "社会组织和个人向国家捐献档案和资料"⟩
theorem rule_b19f1ba95a1e_6 (e : Evidence) (c : Claim) :
    review check_b19f1ba95a1e_6 e c = .matchesText ↔ applies check_b19f1ba95a1e_6 e c :=
  matches_iff check_b19f1ba95a1e_6 e c
example : tests check_b19f1ba95a1e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十条（节选）　鼓励民办学校开展各类职业技能培训和岗位培训。
鼓励事项
-/
def check_a3f4c0a03ef0_30 : Rule := ⟨.encourage, "", none, "民办学校开展各类职业技能培训和岗位培训"⟩
theorem rule_a3f4c0a03ef0_30 (e : Evidence) (c : Claim) :
    review check_a3f4c0a03ef0_30 e c = .matchesText ↔ applies check_a3f4c0a03ef0_30 e c :=
  matches_iff check_a3f4c0a03ef0_30 e c
example : tests check_a3f4c0a03ef0_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十三条（节选）　支持民办学校利用国际金融组织贷款和外国政府贷款发展民办教育。
支持事项
-/
def check_a3f4c0a03ef0_33 : Rule := ⟨.support, "", none, "民办学校利用国际金融组织贷款和外国政府贷款发展民办教育"⟩
theorem rule_a3f4c0a03ef0_33 (e : Evidence) (c : Claim) :
    review check_a3f4c0a03ef0_33 e c = .matchesText ↔ applies check_a3f4c0a03ef0_33 e c :=
  matches_iff check_a3f4c0a03ef0_33 e c
example : tests check_a3f4c0a03ef0_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第七条（节选）　鼓励投保电梯安全责任保险。
鼓励事项
-/
def check_757531087719_7 : Rule := ⟨.encourage, "", none, "投保电梯安全责任保险"⟩
theorem rule_757531087719_7 (e : Evidence) (c : Claim) :
    review check_757531087719_7 e c = .matchesText ↔ applies check_757531087719_7 e c :=
  matches_iff check_757531087719_7 e c
example : tests check_757531087719_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十九条（节选）　各级人民政府鼓励和支持科协开展与其宗旨相符的社会公益性事业。
鼓励与支持事项
-/
def check_5f03ad9ae78d_19 : Rule := ⟨.both, "各级人民政府", none, "科协开展与其宗旨相符的社会公益性事业"⟩
theorem rule_5f03ad9ae78d_19 (e : Evidence) (c : Claim) :
    review check_5f03ad9ae78d_19 e c = .matchesText ↔ applies check_5f03ad9ae78d_19 e c :=
  matches_iff check_5f03ad9ae78d_19 e c
example : tests check_5f03ad9ae78d_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第五条（节选）　鼓励实施科学技术成果转化。
鼓励事项
-/
def check_86bf61c1e355_5 : Rule := ⟨.encourage, "", none, "实施科学技术成果转化"⟩
theorem rule_86bf61c1e355_5 (e : Evidence) (c : Claim) :
    review check_86bf61c1e355_5 e c = .matchesText ↔ applies check_86bf61c1e355_5 e c :=
  matches_iff check_86bf61c1e355_5 e c
example : tests check_86bf61c1e355_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十二条（节选）　支持建立多种形式的农村群众性科学技术推广服务组织。
支持事项
-/
def check_86bf61c1e355_12 : Rule := ⟨.support, "", none, "建立多种形式的农村群众性科学技术推广服务组织"⟩
theorem rule_86bf61c1e355_12 (e : Evidence) (c : Claim) :
    review check_86bf61c1e355_12 e c = .matchesText ↔ applies check_86bf61c1e355_12 e c :=
  matches_iff check_86bf61c1e355_12 e c
example : tests check_86bf61c1e355_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
