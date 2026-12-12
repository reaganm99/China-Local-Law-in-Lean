import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十四条（节选）　鼓励引导社会资本投资建设停车场、停车楼、地下停车库、机械式立体停车库等集约化、智能化停车设施。
鼓励事项
-/
def check_8f469c6285a3_14 : Rule := ⟨.encourage, "", none, "引导社会资本投资建设停车场、停车楼、地下停车库、机械式立体停车库等集约化、智能化停车设施"⟩
theorem rule_8f469c6285a3_14 (e : Evidence) (c : Claim) :
    review check_8f469c6285a3_14 e c = .matchesText ↔ applies check_8f469c6285a3_14 e c :=
  matches_iff check_8f469c6285a3_14 e c
example : tests check_8f469c6285a3_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第四条（节选）　鼓励物业服务企业协助做好文明祭祀管理工作。
鼓励事项
-/
def check_7f0e6b209e7f_4 : Rule := ⟨.encourage, "", none, "物业服务企业协助做好文明祭祀管理工作"⟩
theorem rule_7f0e6b209e7f_4 (e : Evidence) (c : Claim) :
    review check_7f0e6b209e7f_4 e c = .matchesText ↔ applies check_7f0e6b209e7f_4 e c :=
  matches_iff check_7f0e6b209e7f_4 e c
example : tests check_7f0e6b209e7f_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第六条（节选）　鼓励基层群众性自治组织、社会组织开展文明祭祀宣传活动。
鼓励事项
-/
def check_7f0e6b209e7f_6 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、社会组织开展文明祭祀宣传活动"⟩
theorem rule_7f0e6b209e7f_6 (e : Evidence) (c : Claim) :
    review check_7f0e6b209e7f_6 e c = .matchesText ↔ applies check_7f0e6b209e7f_6 e c :=
  matches_iff check_7f0e6b209e7f_6 e c
example : tests check_7f0e6b209e7f_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第七条（节选）　鼓励电梯制造、安装、改造、修理、使用管理和维护保养单位投保电梯安全责任保险。
鼓励事项
-/
def check_f9bdb0fbea7b_7 : Rule := ⟨.encourage, "", none, "电梯制造、安装、改造、修理、使用管理和维护保养单位投保电梯安全责任保险"⟩
theorem rule_f9bdb0fbea7b_7 (e : Evidence) (c : Claim) :
    review check_f9bdb0fbea7b_7 e c = .matchesText ↔ applies check_f9bdb0fbea7b_7 e c :=
  matches_iff check_f9bdb0fbea7b_7 e c
example : tests check_f9bdb0fbea7b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十八条（节选）　鼓励引导社会资本参与推动红色文化资源与旅游产业融合发展。
鼓励事项
-/
def check_1215724c5a0a_28 : Rule := ⟨.encourage, "", none, "引导社会资本参与推动红色文化资源与旅游产业融合发展"⟩
theorem rule_1215724c5a0a_28 (e : Evidence) (c : Claim) :
    review check_1215724c5a0a_28 e c = .matchesText ↔ applies check_1215724c5a0a_28 e c :=
  matches_iff check_1215724c5a0a_28 e c
example : tests check_1215724c5a0a_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
