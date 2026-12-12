import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第八条（节选）　鼓励通过旧房改造、功能性改造等方式新增公共停车场。
鼓励事项
-/
def check_ba7e7447f6be_8 : Rule := ⟨.encourage, "", none, "通过旧房改造、功能性改造等方式新增公共停车场"⟩
theorem rule_ba7e7447f6be_8 (e : Evidence) (c : Claim) :
    review check_ba7e7447f6be_8 e c = .matchesText ↔ applies check_ba7e7447f6be_8 e c :=
  matches_iff check_ba7e7447f6be_8 e c
example : tests check_ba7e7447f6be_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第二十条（节选）　鼓励养犬人投保犬只责任保险。
鼓励事项
-/
def check_70207eab974d_20 : Rule := ⟨.encourage, "", none, "养犬人投保犬只责任保险"⟩
theorem rule_70207eab974d_20 (e : Evidence) (c : Claim) :
    review check_70207eab974d_20 e c = .matchesText ↔ applies check_70207eab974d_20 e c :=
  matches_iff check_70207eab974d_20 e c
example : tests check_70207eab974d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第二十二条（节选）　鼓励和支持碳酸钙产业有关行业协会为会员提供创业培训、知识产权保护、技术研发、人才培养、市场信息等服务。
鼓励与支持事项
-/
def check_611785c54e3e_22 : Rule := ⟨.both, "", none, "碳酸钙产业有关行业协会为会员提供创业培训、知识产权保护、技术研发、人才培养、市场信息等服务"⟩
theorem rule_611785c54e3e_22 (e : Evidence) (c : Claim) :
    review check_611785c54e3e_22 e c = .matchesText ↔ applies check_611785c54e3e_22 e c :=
  matches_iff check_611785c54e3e_22 e c
example : tests check_611785c54e3e_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第六条（节选）　鼓励单位和个人依法通过捐赠、设立基金、志愿服务等方式参与饮用水水源的保护。
鼓励事项
-/
def check_9547c38a30c2_6 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、设立基金、志愿服务等方式参与饮用水水源的保护"⟩
theorem rule_9547c38a30c2_6 (e : Evidence) (c : Claim) :
    review check_9547c38a30c2_6 e c = .matchesText ↔ applies check_9547c38a30c2_6 e c :=
  matches_iff check_9547c38a30c2_6 e c
example : tests check_9547c38a30c2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
