import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第九条（节选）　鼓励单位和个人参与城市市容和环境卫生志愿服务活动。
鼓励事项
-/
def check_95c5dd905a4d_9 : Rule := ⟨.encourage, "", none, "单位和个人参与城市市容和环境卫生志愿服务活动"⟩
theorem rule_95c5dd905a4d_9 (e : Evidence) (c : Claim) :
    review check_95c5dd905a4d_9 e c = .matchesText ↔ applies check_95c5dd905a4d_9 e c :=
  matches_iff check_95c5dd905a4d_9 e c
example : tests check_95c5dd905a4d_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第三十条（节选）　鼓励建设单位、施工单位优先使用可现场回收利用的建筑垃圾。
鼓励事项
-/
def check_409349986b61_30 : Rule := ⟨.encourage, "", none, "建设单位、施工单位优先使用可现场回收利用的建筑垃圾"⟩
theorem rule_409349986b61_30 (e : Evidence) (c : Claim) :
    review check_409349986b61_30 e c = .matchesText ↔ applies check_409349986b61_30 e c :=
  matches_iff check_409349986b61_30 e c
example : tests check_409349986b61_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十六条（节选）　鼓励公民、法人及其他组织将其收藏的民间传世铜鼓捐赠国有文物收藏单位。
鼓励事项
-/
def check_f16056c8603f_16 : Rule := ⟨.encourage, "", none, "公民、法人及其他组织将其收藏的民间传世铜鼓捐赠国有文物收藏单位"⟩
theorem rule_f16056c8603f_16 (e : Evidence) (c : Claim) :
    review check_f16056c8603f_16 e c = .matchesText ↔ applies check_f16056c8603f_16 e c :=
  matches_iff check_f16056c8603f_16 e c
example : tests check_f16056c8603f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十五条（节选）　鼓励和支持公民、法人及其他组织建设民间传世铜鼓博物馆、展示馆、传习馆等场馆。
鼓励与支持事项
-/
def check_f16056c8603f_25 : Rule := ⟨.both, "", none, "公民、法人及其他组织建设民间传世铜鼓博物馆、展示馆、传习馆等场馆"⟩
theorem rule_f16056c8603f_25 (e : Evidence) (c : Claim) :
    review check_f16056c8603f_25 e c = .matchesText ↔ applies check_f16056c8603f_25 e c :=
  matches_iff check_f16056c8603f_25 e c
example : tests check_f16056c8603f_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十九条（节选）　鼓励文化机构、学校、科研单位及社会组织、个人等开办民间传世铜鼓文化传承班。
鼓励事项
-/
def check_f16056c8603f_29 : Rule := ⟨.encourage, "", none, "文化机构、学校、科研单位及社会组织、个人等开办民间传世铜鼓文化传承班"⟩
theorem rule_f16056c8603f_29 (e : Evidence) (c : Claim) :
    review check_f16056c8603f_29 e c = .matchesText ↔ applies check_f16056c8603f_29 e c :=
  matches_iff check_f16056c8603f_29 e c
example : tests check_f16056c8603f_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十三条（节选）　鼓励、支持文化旅游企业、景区景点开发民间传世铜鼓文化特色旅游项目。
鼓励与支持事项
-/
def check_f16056c8603f_33 : Rule := ⟨.both, "", none, "文化旅游企业、景区景点开发民间传世铜鼓文化特色旅游项目"⟩
theorem rule_f16056c8603f_33 (e : Evidence) (c : Claim) :
    review check_f16056c8603f_33 e c = .matchesText ↔ applies check_f16056c8603f_33 e c :=
  matches_iff check_f16056c8603f_33 e c
example : tests check_f16056c8603f_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第五条（节选）　鼓励将秸秆露天焚烧管理和综合利用的内容纳入村规民约和居民公约。
鼓励事项
-/
def check_fff945b99c09_5 : Rule := ⟨.encourage, "", none, "将秸秆露天焚烧管理和综合利用的内容纳入村规民约和居民公约"⟩
theorem rule_fff945b99c09_5 (e : Evidence) (c : Claim) :
    review check_fff945b99c09_5 e c = .matchesText ↔ applies check_fff945b99c09_5 e c :=
  matches_iff check_fff945b99c09_5 e c
example : tests check_fff945b99c09_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十六条（节选）　鼓励非物质文化遗产代表性项目代表性传承人建立传习户、传承工作室。
鼓励事项
-/
def check_7554250bfca3_16 : Rule := ⟨.encourage, "", none, "非物质文化遗产代表性项目代表性传承人建立传习户、传承工作室"⟩
theorem rule_7554250bfca3_16 (e : Evidence) (c : Claim) :
    review check_7554250bfca3_16 e c = .matchesText ↔ applies check_7554250bfca3_16 e c :=
  matches_iff check_7554250bfca3_16 e c
example : tests check_7554250bfca3_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
