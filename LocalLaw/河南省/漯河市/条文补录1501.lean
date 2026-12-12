import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第六条（节选）　鼓励引导社会资本参与城市生活垃圾分类投放、分类收集、分类运输、分类处理以及资源化利用。
鼓励事项
-/
def check_7c1199979800_6 : Rule := ⟨.encourage, "", none, "引导社会资本参与城市生活垃圾分类投放、分类收集、分类运输、分类处理以及资源化利用"⟩
theorem rule_7c1199979800_6 (e : Evidence) (c : Claim) :
    review check_7c1199979800_6 e c = .matchesText ↔ applies check_7c1199979800_6 e c :=
  matches_iff check_7c1199979800_6 e c
example : tests check_7c1199979800_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第七条（节选）　鼓励发展桥体、墙体、屋顶等立体空间绿化；
鼓励事项
-/
def check_669c880f94e6_7 : Rule := ⟨.encourage, "", none, "发展桥体、墙体、屋顶等立体空间绿化"⟩
theorem rule_669c880f94e6_7 (e : Evidence) (c : Claim) :
    review check_669c880f94e6_7 e c = .matchesText ↔ applies check_669c880f94e6_7 e c :=
  matches_iff check_669c880f94e6_7 e c
example : tests check_669c880f94e6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第八条（节选）　鼓励、支持扬尘污染防治新技术、新工艺、新设备的推广和应用。
鼓励与支持事项
-/
def check_da13e6aa35ea_8 : Rule := ⟨.both, "", none, "扬尘污染防治新技术、新工艺、新设备的推广和应用"⟩
theorem rule_da13e6aa35ea_8 (e : Evidence) (c : Claim) :
    review check_da13e6aa35ea_8 e c = .matchesText ↔ applies check_da13e6aa35ea_8 e c :=
  matches_iff check_da13e6aa35ea_8 e c
example : tests check_da13e6aa35ea_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第二十四条（节选）　鼓励、支持公民、法人和其他组织对扬尘污染行为进行举报。
鼓励与支持事项
-/
def check_da13e6aa35ea_24 : Rule := ⟨.both, "", none, "公民、法人和其他组织对扬尘污染行为进行举报"⟩
theorem rule_da13e6aa35ea_24 (e : Evidence) (c : Claim) :
    review check_da13e6aa35ea_24 e c = .matchesText ↔ applies check_da13e6aa35ea_24 e c :=
  matches_iff check_da13e6aa35ea_24 e c
example : tests check_da13e6aa35ea_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十条（节选）　鼓励支持机动车和非道路移动机械排气污染防治先进技术的科学研究、开发应用；
鼓励与支持事项
-/
def check_d63706766b0d_10 : Rule := ⟨.both, "", none, "机动车和非道路移动机械排气污染防治先进技术的科学研究、开发应用"⟩
theorem rule_d63706766b0d_10 (e : Evidence) (c : Claim) :
    review check_d63706766b0d_10 e c = .matchesText ↔ applies check_d63706766b0d_10 e c :=
  matches_iff check_d63706766b0d_10 e c
example : tests check_d63706766b0d_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十条（节选）　鼓励电动自行车销售者采取以旧换新、折价回购等方式提前报废不符合国家安全技术标准的电动自行车。
鼓励事项
-/
def check_ba19949f90c4_10 : Rule := ⟨.encourage, "", none, "电动自行车销售者采取以旧换新、折价回购等方式提前报废不符合国家安全技术标准的电动自行车"⟩
theorem rule_ba19949f90c4_10 (e : Evidence) (c : Claim) :
    review check_ba19949f90c4_10 e c = .matchesText ↔ applies check_ba19949f90c4_10 e c :=
  matches_iff check_ba19949f90c4_10 e c
example : tests check_ba19949f90c4_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第六条（节选）　鼓励通过社会捐赠等方式多渠道筹集贾湖遗址保护资金。
鼓励事项
-/
def check_76d96d07e4de_6 : Rule := ⟨.encourage, "", none, "通过社会捐赠等方式多渠道筹集贾湖遗址保护资金"⟩
theorem rule_76d96d07e4de_6 (e : Evidence) (c : Claim) :
    review check_76d96d07e4de_6 e c = .matchesText ↔ applies check_76d96d07e4de_6 e c :=
  matches_iff check_76d96d07e4de_6 e c
example : tests check_76d96d07e4de_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第二十条（节选）　鼓励运用现代科技手段实施贾湖遗址数字化保护、监测、研究、展示和传播。
鼓励事项
-/
def check_76d96d07e4de_20 : Rule := ⟨.encourage, "", none, "运用现代科技手段实施贾湖遗址数字化保护、监测、研究、展示和传播"⟩
theorem rule_76d96d07e4de_20 (e : Evidence) (c : Claim) :
    review check_76d96d07e4de_20 e c = .matchesText ↔ applies check_76d96d07e4de_20 e c :=
  matches_iff check_76d96d07e4de_20 e c
example : tests check_76d96d07e4de_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第二十一条（节选）　鼓励利用贾湖遗址相关文化资源开展教育、教学、研学等活动。
鼓励事项
-/
def check_76d96d07e4de_21 : Rule := ⟨.encourage, "", none, "利用贾湖遗址相关文化资源开展教育、教学、研学等活动"⟩
theorem rule_76d96d07e4de_21 (e : Evidence) (c : Claim) :
    review check_76d96d07e4de_21 e c = .matchesText ↔ applies check_76d96d07e4de_21 e c :=
  matches_iff check_76d96d07e4de_21 e c
example : tests check_76d96d07e4de_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第六条（节选）　鼓励单位和个人通过捐赠、资助和志愿服务等形式参与黑臭水体防治和水体养护工作。
鼓励事项
-/
def check_eef22d6a95b2_6 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、资助和志愿服务等形式参与黑臭水体防治和水体养护工作"⟩
theorem rule_eef22d6a95b2_6 (e : Evidence) (c : Claim) :
    review check_eef22d6a95b2_6 e c = .matchesText ↔ applies check_eef22d6a95b2_6 e c :=
  matches_iff check_eef22d6a95b2_6 e c
example : tests check_eef22d6a95b2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
