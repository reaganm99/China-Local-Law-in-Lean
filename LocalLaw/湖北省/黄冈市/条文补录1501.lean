import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三十二条（节选）　鼓励和支持有条件的养老机构与医疗机构形成医疗护理与养老服务之间的双向转介机制。
鼓励与支持事项
-/
def check_2fd93f15a258_32 : Rule := ⟨.both, "", some "有条件的", "养老机构与医疗机构形成医疗护理与养老服务之间的双向转介机制"⟩
theorem rule_2fd93f15a258_32 (e : Evidence) (c : Claim) :
    review check_2fd93f15a258_32 e c = .matchesText ↔ applies check_2fd93f15a258_32 e c :=
  matches_iff check_2fd93f15a258_32 e c
example : tests check_2fd93f15a258_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三十三条（节选）　鼓励和支持医疗机构设立养老机构、设置老年病专科和门诊。
鼓励与支持事项
-/
def check_2fd93f15a258_33 : Rule := ⟨.both, "", none, "医疗机构设立养老机构、设置老年病专科和门诊"⟩
theorem rule_2fd93f15a258_33 (e : Evidence) (c : Claim) :
    review check_2fd93f15a258_33 e c = .matchesText ↔ applies check_2fd93f15a258_33 e c :=
  matches_iff check_2fd93f15a258_33 e c
example : tests check_2fd93f15a258_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三十四条（节选）　鼓励和支持养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所。
鼓励与支持事项
-/
def check_2fd93f15a258_34 : Rule := ⟨.both, "", none, "养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所"⟩
theorem rule_2fd93f15a258_34 (e : Evidence) (c : Claim) :
    review check_2fd93f15a258_34 e c = .matchesText ↔ applies check_2fd93f15a258_34 e c :=
  matches_iff check_2fd93f15a258_34 e c
example : tests check_2fd93f15a258_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第六条（节选）　鼓励和支持社会资本依法参与城市公共交通的设施建设和运营服务。
鼓励与支持事项
-/
def check_828faf43a59b_6 : Rule := ⟨.both, "", none, "社会资本依法参与城市公共交通的设施建设和运营服务"⟩
theorem rule_828faf43a59b_6 (e : Evidence) (c : Claim) :
    review check_828faf43a59b_6 e c = .matchesText ↔ applies check_828faf43a59b_6 e c :=
  matches_iff check_828faf43a59b_6 e c
example : tests check_828faf43a59b_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十九条（节选）　鼓励临街的宾馆、饭店、商场等经营场所附设的公用厕所在营业时间内向社会免费开放。
鼓励事项
-/
def check_4a8c5ce4c918_19 : Rule := ⟨.encourage, "", none, "临街的宾馆、饭店、商场等经营场所附设的公用厕所在营业时间内向社会免费开放"⟩
theorem rule_4a8c5ce4c918_19 (e : Evidence) (c : Claim) :
    review check_4a8c5ce4c918_19 e c = .matchesText ↔ applies check_4a8c5ce4c918_19 e c :=
  matches_iff check_4a8c5ce4c918_19 e c
example : tests check_4a8c5ce4c918_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十八条（节选）　鼓励和支持开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_32969c8180e7_18 : Rule := ⟨.both, "", none, "开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_32969c8180e7_18 (e : Evidence) (c : Claim) :
    review check_32969c8180e7_18 e c = .matchesText ↔ applies check_32969c8180e7_18 e c :=
  matches_iff check_32969c8180e7_18 e c
example : tests check_32969c8180e7_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十九条（节选）　鼓励和支持单位、个人为开展志愿服务活动和其他社会公益活动提供场所和便利条件。
鼓励与支持事项
-/
def check_32969c8180e7_19 : Rule := ⟨.both, "", none, "单位、个人为开展志愿服务活动和其他社会公益活动提供场所和便利条件"⟩
theorem rule_32969c8180e7_19 (e : Evidence) (c : Claim) :
    review check_32969c8180e7_19 e c = .matchesText ↔ applies check_32969c8180e7_19 e c :=
  matches_iff check_32969c8180e7_19 e c
example : tests check_32969c8180e7_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十三条（节选）　鼓励畜禽养殖者、第三方使用畜禽养殖废弃物综合利用和无害化处理先进工艺、技术以及装备。
鼓励事项
-/
def check_6d3924ce6023_23 : Rule := ⟨.encourage, "", none, "畜禽养殖者、第三方使用畜禽养殖废弃物综合利用和无害化处理先进工艺、技术以及装备"⟩
theorem rule_6d3924ce6023_23 (e : Evidence) (c : Claim) :
    review check_6d3924ce6023_23 e c = .matchesText ↔ applies check_6d3924ce6023_23 e c :=
  matches_iff check_6d3924ce6023_23 e c
example : tests check_6d3924ce6023_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十八条（节选）　支持畜禽养殖场、养殖专业户进行标准化改造和污染防治设施建设与改造。
支持事项
-/
def check_6d3924ce6023_28 : Rule := ⟨.support, "", none, "畜禽养殖场、养殖专业户进行标准化改造和污染防治设施建设与改造"⟩
theorem rule_6d3924ce6023_28 (e : Evidence) (c : Claim) :
    review check_6d3924ce6023_28 e c = .matchesText ↔ applies check_6d3924ce6023_28 e c :=
  matches_iff check_6d3924ce6023_28 e c
example : tests check_6d3924ce6023_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
