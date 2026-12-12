import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第六条（节选）　鼓励引导社会资本参与农村生活垃圾分类处理。
鼓励事项
-/
def check_e2921eecb814_6 : Rule := ⟨.encourage, "", none, "引导社会资本参与农村生活垃圾分类处理"⟩
theorem rule_e2921eecb814_6 (e : Evidence) (c : Claim) :
    review check_e2921eecb814_6 e c = .matchesText ↔ applies check_e2921eecb814_6 e c :=
  matches_iff check_e2921eecb814_6 e c
example : tests check_e2921eecb814_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第七条（节选）　鼓励和支持社会力量依法投资建设、改造、经营公共停车场。
鼓励与支持事项
-/
def check_27469e382ad1_7 : Rule := ⟨.both, "", none, "社会力量依法投资建设、改造、经营公共停车场"⟩
theorem rule_27469e382ad1_7 (e : Evidence) (c : Claim) :
    review check_27469e382ad1_7 e c = .matchesText ↔ applies check_27469e382ad1_7 e c :=
  matches_iff check_27469e382ad1_7 e c
example : tests check_27469e382ad1_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十五条（节选）　鼓励国家机关、社会团体、企事业单位和其他组织在非工作日或者非工作时间段向社会免费开放内部停车场。
鼓励事项
-/
def check_27469e382ad1_15 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企事业单位和其他组织在非工作日或者非工作时间段向社会免费开放内部停车场"⟩
theorem rule_27469e382ad1_15 (e : Evidence) (c : Claim) :
    review check_27469e382ad1_15 e c = .matchesText ↔ applies check_27469e382ad1_15 e c :=
  matches_iff check_27469e382ad1_15 e c
example : tests check_27469e382ad1_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第十九条（节选）　鼓励单位和个人为环卫工人、文明劝导员、垃圾分类督导员、文明实践志愿者以及其他户外工作人员提供便利服务。
鼓励事项
-/
def check_b9cd9e1204d7_19 : Rule := ⟨.encourage, "", none, "单位和个人为环卫工人、文明劝导员、垃圾分类督导员、文明实践志愿者以及其他户外工作人员提供便利服务"⟩
theorem rule_b9cd9e1204d7_19 (e : Evidence) (c : Claim) :
    review check_b9cd9e1204d7_19 e c = .matchesText ↔ applies check_b9cd9e1204d7_19 e c :=
  matches_iff check_b9cd9e1204d7_19 e c
example : tests check_b9cd9e1204d7_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第四条（节选）　鼓励村规民约或者居民公约对水环境保护作出约定。
鼓励事项
-/
def check_8ed7f38ad01a_4 : Rule := ⟨.encourage, "", none, "村规民约或者居民公约对水环境保护作出约定"⟩
theorem rule_8ed7f38ad01a_4 (e : Evidence) (c : Claim) :
    review check_8ed7f38ad01a_4 e c = .matchesText ↔ applies check_8ed7f38ad01a_4 e c :=
  matches_iff check_8ed7f38ad01a_4 e c
example : tests check_8ed7f38ad01a_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文节选
第四条（节选）　鼓励和支持社会力量参与电动车停放、充电场所和充电设施建设、运行。
鼓励与支持事项
-/
def check_8a7b007d5b76_4 : Rule := ⟨.both, "", none, "社会力量参与电动车停放、充电场所和充电设施建设、运行"⟩
theorem rule_8a7b007d5b76_4 (e : Evidence) (c : Claim) :
    review check_8a7b007d5b76_4 e c = .matchesText ↔ applies check_8a7b007d5b76_4 e c :=
  matches_iff check_8a7b007d5b76_4 e c
example : tests check_8a7b007d5b76_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第三条（节选）　鼓励和支持村（社区）将基地保护纳入村规民约、居民公约并组织实施。
鼓励与支持事项
-/
def check_93b4615cd526_3 : Rule := ⟨.both, "", none, "村（社区）将基地保护纳入村规民约、居民公约并组织实施"⟩
theorem rule_93b4615cd526_3 (e : Evidence) (c : Claim) :
    review check_93b4615cd526_3 e c = .matchesText ↔ applies check_93b4615cd526_3 e c :=
  matches_iff check_93b4615cd526_3 e c
example : tests check_93b4615cd526_3 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第十一条（节选）　鼓励有关单位和个人将其所有的蒙顶山茶文化资源捐赠或者出借给收藏、研究单位展览和研究。
鼓励事项
-/
def check_38cd5cd7c107_11 : Rule := ⟨.encourage, "", none, "有关单位和个人将其所有的蒙顶山茶文化资源捐赠或者出借给收藏、研究单位展览和研究"⟩
theorem rule_38cd5cd7c107_11 (e : Evidence) (c : Claim) :
    review check_38cd5cd7c107_11 e c = .matchesText ↔ applies check_38cd5cd7c107_11 e c :=
  matches_iff check_38cd5cd7c107_11 e c
example : tests check_38cd5cd7c107_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第二十一条（节选）　鼓励相关企业、行业协会、农民专业合作社或者农户依法申请使用蒙顶山茶地理标志证明商标、地理标志产品专用标志。
鼓励事项
-/
def check_38cd5cd7c107_21 : Rule := ⟨.encourage, "", none, "相关企业、行业协会、农民专业合作社或者农户依法申请使用蒙顶山茶地理标志证明商标、地理标志产品专用标志"⟩
theorem rule_38cd5cd7c107_21 (e : Evidence) (c : Claim) :
    review check_38cd5cd7c107_21 e c = .matchesText ↔ applies check_38cd5cd7c107_21 e c :=
  matches_iff check_38cd5cd7c107_21 e c
example : tests check_38cd5cd7c107_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第二十三条（节选）　鼓励和支持报刊、广播、电视、网络等媒体宣传蒙顶山茶文化及其保护工作。
鼓励与支持事项
-/
def check_38cd5cd7c107_23 : Rule := ⟨.both, "", none, "报刊、广播、电视、网络等媒体宣传蒙顶山茶文化及其保护工作"⟩
theorem rule_38cd5cd7c107_23 (e : Evidence) (c : Claim) :
    review check_38cd5cd7c107_23 e c = .matchesText ↔ applies check_38cd5cd7c107_23 e c :=
  matches_iff check_38cd5cd7c107_23 e c
example : tests check_38cd5cd7c107_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三十一条（节选）　鼓励社会资本投资农村垃圾、生活污水集中处理设施建设。
鼓励事项
-/
def check_8eb83104e554_31 : Rule := ⟨.encourage, "", none, "社会资本投资农村垃圾、生活污水集中处理设施建设"⟩
theorem rule_8eb83104e554_31 (e : Evidence) (c : Claim) :
    review check_8eb83104e554_31 e c = .matchesText ↔ applies check_8eb83104e554_31 e c :=
  matches_iff check_8eb83104e554_31 e c
example : tests check_8eb83104e554_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三十七条（节选）　鼓励利用工矿废弃地和荒山、荒丘等未利用地开展规模化、标准化畜禽养殖。
鼓励事项
-/
def check_8eb83104e554_37 : Rule := ⟨.encourage, "", none, "利用工矿废弃地和荒山、荒丘等未利用地开展规模化、标准化畜禽养殖"⟩
theorem rule_8eb83104e554_37 (e : Evidence) (c : Claim) :
    review check_8eb83104e554_37 e c = .matchesText ↔ applies check_8eb83104e554_37 e c :=
  matches_iff check_8eb83104e554_37 e c
example : tests check_8eb83104e554_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十一条（节选）　支持畜禽养殖场、养殖小区和畜禽养殖专业户建设畜禽粪便、废水的综合利用或者无害化处理设施。
支持事项
-/
def check_8eb83104e554_41 : Rule := ⟨.support, "", none, "畜禽养殖场、养殖小区和畜禽养殖专业户建设畜禽粪便、废水的综合利用或者无害化处理设施"⟩
theorem rule_8eb83104e554_41 (e : Evidence) (c : Claim) :
    review check_8eb83104e554_41 e c = .matchesText ↔ applies check_8eb83104e554_41 e c :=
  matches_iff check_8eb83104e554_41 e c
example : tests check_8eb83104e554_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
