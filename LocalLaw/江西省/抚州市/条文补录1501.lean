import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第八条（节选）　鼓励和支持志愿者依法参与犬只收留救助活动。
鼓励与支持事项
-/
def check_ed088fda0b03_8 : Rule := ⟨.both, "", none, "志愿者依法参与犬只收留救助活动"⟩
theorem rule_ed088fda0b03_8 (e : Evidence) (c : Claim) :
    review check_ed088fda0b03_8 e c = .matchesText ↔ applies check_ed088fda0b03_8 e c :=
  matches_iff check_ed088fda0b03_8 e c
example : tests check_ed088fda0b03_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第二十七条（节选）　鼓励符合养犬条件的单位和个人依法领养无主犬、没收犬。
鼓励事项
-/
def check_ed088fda0b03_27 : Rule := ⟨.encourage, "", none, "符合养犬条件的单位和个人依法领养无主犬、没收犬"⟩
theorem rule_ed088fda0b03_27 (e : Evidence) (c : Claim) :
    review check_ed088fda0b03_27 e c = .matchesText ↔ applies check_ed088fda0b03_27 e c :=
  matches_iff check_ed088fda0b03_27 e c
example : tests check_ed088fda0b03_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第三十二条（节选）　鼓励社会资本和入廊管线权属单位参与投资、建设和运营地下管线综合管廊。
鼓励事项
-/
def check_d8dcdb765c55_32 : Rule := ⟨.encourage, "", none, "社会资本和入廊管线权属单位参与投资、建设和运营地下管线综合管廊"⟩
theorem rule_d8dcdb765c55_32 (e : Evidence) (c : Claim) :
    review check_d8dcdb765c55_32 e c = .matchesText ↔ applies check_d8dcdb765c55_32 e c :=
  matches_iff check_d8dcdb765c55_32 e c
example : tests check_d8dcdb765c55_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十四条（节选）　鼓励开展文明单位、文明窗口、文明社区、文明村镇、文明校园、文明家庭等群众性精神文明创建活动。
鼓励事项
-/
def check_fa826f46ec5b_14 : Rule := ⟨.encourage, "", none, "开展文明单位、文明窗口、文明社区、文明村镇、文明校园、文明家庭等群众性精神文明创建活动"⟩
theorem rule_fa826f46ec5b_14 (e : Evidence) (c : Claim) :
    review check_fa826f46ec5b_14 e c = .matchesText ↔ applies check_fa826f46ec5b_14 e c :=
  matches_iff check_fa826f46ec5b_14 e c
example : tests check_fa826f46ec5b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十五条（节选）　鼓励和支持单位和个人参加扶贫、济困、救孤、赈灾以及助老、助残、助学、助医等慈善公益活动。
鼓励与支持事项
-/
def check_fa826f46ec5b_15 : Rule := ⟨.both, "", none, "单位和个人参加扶贫、济困、救孤、赈灾以及助老、助残、助学、助医等慈善公益活动"⟩
theorem rule_fa826f46ec5b_15 (e : Evidence) (c : Claim) :
    review check_fa826f46ec5b_15 e c = .matchesText ↔ applies check_fa826f46ec5b_15 e c :=
  matches_iff check_fa826f46ec5b_15 e c
example : tests check_fa826f46ec5b_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第五条（节选）　鼓励单位和个人参与道路交通安全志愿活动。
鼓励事项
-/
def check_3508e9d211d4_5 : Rule := ⟨.encourage, "", none, "单位和个人参与道路交通安全志愿活动"⟩
theorem rule_3508e9d211d4_5 (e : Evidence) (c : Claim) :
    review check_3508e9d211d4_5 e c = .matchesText ↔ applies check_3508e9d211d4_5 e c :=
  matches_iff check_3508e9d211d4_5 e c
example : tests check_3508e9d211d4_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
