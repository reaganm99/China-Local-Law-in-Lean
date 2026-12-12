import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十六条（节选）　鼓励法官、检察官、律师、基层法律服务工作者等法律职业人员为企业提供志愿法律服务。
鼓励事项
-/
def check_d43d648e1cc1_16 : Rule := ⟨.encourage, "", none, "法官、检察官、律师、基层法律服务工作者等法律职业人员为企业提供志愿法律服务"⟩
theorem rule_d43d648e1cc1_16 (e : Evidence) (c : Claim) :
    review check_d43d648e1cc1_16 e c = .matchesText ↔ applies check_d43d648e1cc1_16 e c :=
  matches_iff check_d43d648e1cc1_16 e c
example : tests check_d43d648e1cc1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十七条（节选）　鼓励自建农村污水处理设施。
鼓励事项
-/
def check_fde7b61664bb_17 : Rule := ⟨.encourage, "", none, "自建农村污水处理设施"⟩
theorem rule_fde7b61664bb_17 (e : Evidence) (c : Claim) :
    review check_fde7b61664bb_17 e c = .matchesText ↔ applies check_fde7b61664bb_17 e c :=
  matches_iff check_fde7b61664bb_17 e c
example : tests check_fde7b61664bb_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第七条（节选）　鼓励、支持企业事业单位和其他生产经营者研发、推广和应用先进适用的扬尘污染防治新技术、新工艺、新设备、新材料。
鼓励与支持事项
-/
def check_8e7a61b3b04c_7 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者研发、推广和应用先进适用的扬尘污染防治新技术、新工艺、新设备、新材料"⟩
theorem rule_8e7a61b3b04c_7 (e : Evidence) (c : Claim) :
    review check_8e7a61b3b04c_7 e c = .matchesText ↔ applies check_8e7a61b3b04c_7 e c :=
  matches_iff check_8e7a61b3b04c_7 e c
example : tests check_8e7a61b3b04c_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十八条（节选）　鼓励用人单位在同等条件下优先录用（聘用）道德模范、身边好人、文明市民、见义勇为人员、优秀志愿者等文明行为先进人物。
鼓励事项
-/
def check_fcefaa2f431f_28 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先录用（聘用）道德模范、身边好人、文明市民、见义勇为人员、优秀志愿者等文明行为先进人物"⟩
theorem rule_fcefaa2f431f_28 (e : Evidence) (c : Claim) :
    review check_fcefaa2f431f_28 e c = .matchesText ↔ applies check_fcefaa2f431f_28 e c :=
  matches_iff check_fcefaa2f431f_28 e c
example : tests check_fcefaa2f431f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十九条（节选）　鼓励和支持开展文明城市、文明单位、文明村镇（社区）、文明校园、文明家庭等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_fcefaa2f431f_29 : Rule := ⟨.both, "", none, "开展文明城市、文明单位、文明村镇（社区）、文明校园、文明家庭等群众性精神文明创建活动"⟩
theorem rule_fcefaa2f431f_29 (e : Evidence) (c : Claim) :
    review check_fcefaa2f431f_29 e c = .matchesText ↔ applies check_fcefaa2f431f_29 e c :=
  matches_iff check_fcefaa2f431f_29 e c
example : tests check_fcefaa2f431f_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第七条（节选）　鼓励组织和个人通过捐赠赞助、技术帮助、志愿服务等方式依法参与石窟保护工作。
鼓励事项
-/
def check_8a715ae5fc2c_7 : Rule := ⟨.encourage, "", none, "组织和个人通过捐赠赞助、技术帮助、志愿服务等方式依法参与石窟保护工作"⟩
theorem rule_8a715ae5fc2c_7 (e : Evidence) (c : Claim) :
    review check_8a715ae5fc2c_7 e c = .matchesText ↔ applies check_8a715ae5fc2c_7 e c :=
  matches_iff check_8a715ae5fc2c_7 e c
example : tests check_8a715ae5fc2c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十七条（节选）　鼓励文化创意设计企业以及其他企业开发或者参与开发具有本地特色的石窟文化创意产品。
鼓励事项
-/
def check_8a715ae5fc2c_27 : Rule := ⟨.encourage, "", none, "文化创意设计企业以及其他企业开发或者参与开发具有本地特色的石窟文化创意产品"⟩
theorem rule_8a715ae5fc2c_27 (e : Evidence) (c : Claim) :
    review check_8a715ae5fc2c_27 e c = .matchesText ↔ applies check_8a715ae5fc2c_27 e c :=
  matches_iff check_8a715ae5fc2c_27 e c
example : tests check_8a715ae5fc2c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
