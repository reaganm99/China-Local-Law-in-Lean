import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十九条（节选）　市、区（县）人民政府及其有关部门应当发展和规范专利交易市场，完善专利交易平台，增强专利与资本的有效对接，促进专利技术商品化和产业化。
层级履行核对
-/
def check_6ee21cddb671_19 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "发展和规范专利交易市场，完善专利交易平台，增强专利与资本的有效对接，促进专利技术商品化和产业化"⟩
theorem rule_6ee21cddb671_19 (e : Evidence) :
    review check_6ee21cddb671_19 e = .differentLevel ↔
    (e check_6ee21cddb671_19).area = .yes ∧ ∃ k, (e check_6ee21cddb671_19).category = some k ∧
      k ∉ check_6ee21cddb671_19.named := other_level_iff check_6ee21cddb671_19 e
example : tests check_6ee21cddb671_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十条（节选）　市、区（县）人民政府应当根据教育事业发展的需要，统筹规划安排资金，按照国家或者省的相关标准用于基础教育学校的建设。
层级履行核对
-/
def check_807c81afc841_10 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "根据教育事业发展的需要，统筹规划安排资金，按照国家或者省的相关标准用于基础教育学校的建设"⟩
theorem rule_807c81afc841_10 (e : Evidence) :
    review check_807c81afc841_10 e = .differentLevel ↔
    (e check_807c81afc841_10).area = .yes ∧ ∃ k, (e check_807c81afc841_10).category = some k ∧
      k ∉ check_807c81afc841_10.named := other_level_iff check_807c81afc841_10 e
example : tests check_807c81afc841_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第六条（节选）　市、区（县）人民政府应当对在潮剧创作、表演、研究、推广传播交流等方面做出显著贡献的组织和个人，按照有关规定予以表彰、奖励。
层级履行核对
-/
def check_9eb90714e863_6 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "对在潮剧创作、表演、研究、推广传播交流等方面做出显著贡献的组织和个人，按照有关规定予以表彰、奖励"⟩
theorem rule_9eb90714e863_6 (e : Evidence) :
    review check_9eb90714e863_6 e = .differentLevel ↔
    (e check_9eb90714e863_6).area = .yes ∧ ∃ k, (e check_9eb90714e863_6).category = some k ∧
      k ∉ check_9eb90714e863_6.named := other_level_iff check_9eb90714e863_6 e
example : tests check_9eb90714e863_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十二条（节选）　市、区（县）人民政府文化主管部门应当为潮剧非遗项目代表性传承人（含优秀潮剧表演艺术家、作曲家、演奏家、舞台美术专家等）开展传习活动创造条件、提供支持，挖掘、整理、保存其代表作品、艺术经验和历史回忆，组织实施相关研修研习培训，促进潮剧保护传承事业可持续发展。
层级履行核对
-/
def check_9eb90714e863_12 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "文化主管部门"), false, .duty, "为潮剧非遗项目代表性传承人（含优秀潮剧表演艺术家、作曲家、演奏家、舞台美术专家等）开展传习活动创造条件、提供支持，挖掘、整理、保存其代表作品、艺术经验和历史回忆，组织实施相关研修研习培训，促进潮剧保护传承事业可持续发展"⟩
theorem rule_9eb90714e863_12 (e : Evidence) :
    review check_9eb90714e863_12 e = .differentLevel ↔
    (e check_9eb90714e863_12).area = .yes ∧ ∃ k, (e check_9eb90714e863_12).category = some k ∧
      k ∉ check_9eb90714e863_12.named := other_level_iff check_9eb90714e863_12 e
example : tests check_9eb90714e863_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十八条（节选）　市、区（县）人民政府文化主管部门应当将现代信息技术运用于潮剧保护、传承、传播与发展，利用广播、报刊、网络、电影、电视、出版等媒体和手段，搭建融媒体传播矩阵，普及、宣传、推广潮剧艺术精品。
层级履行核对
-/
def check_9eb90714e863_18 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "文化主管部门"), false, .duty, "将现代信息技术运用于潮剧保护、传承、传播与发展，利用广播、报刊、网络、电影、电视、出版等媒体和手段，搭建融媒体传播矩阵，普及、宣传、推广潮剧艺术精品"⟩
theorem rule_9eb90714e863_18 (e : Evidence) :
    review check_9eb90714e863_18 e = .differentLevel ↔
    (e check_9eb90714e863_18).area = .yes ∧ ∃ k, (e check_9eb90714e863_18).category = some k ∧
      k ∉ check_9eb90714e863_18.named := other_level_iff check_9eb90714e863_18 e
example : tests check_9eb90714e863_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第二十条（节选）　市、区（县）人民政府及有关部门应当鼓励和支持自然人、法人和非法人组织依法成立民营或者业余潮剧院团（演出团体）、潮剧票友会、戏迷协会等组织，加强对其开展潮剧保护、传承、传播活动的指导，鼓励和支持民间潮剧演出活动。
层级履行核对
-/
def check_9eb90714e863_20 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "鼓励和支持自然人、法人和非法人组织依法成立民营或者业余潮剧院团（演出团体）、潮剧票友会、戏迷协会等组织，加强对其开展潮剧保护、传承、传播活动的指导，鼓励和支持民间潮剧演出活动"⟩
theorem rule_9eb90714e863_20 (e : Evidence) :
    review check_9eb90714e863_20 e = .differentLevel ↔
    (e check_9eb90714e863_20).area = .yes ∧ ∃ k, (e check_9eb90714e863_20).category = some k ∧
      k ∉ check_9eb90714e863_20.named := other_level_iff check_9eb90714e863_20 e
example : tests check_9eb90714e863_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第二十二条（节选）　市人民政府文化主管部门应当加强与潮州市、揭阳市相关部门之间的工作协作，通过区域会商、信息共享、联动执法等方式，提高区域潮剧保护传承水平。
层级履行核对
-/
def check_9eb90714e863_22 : Rule :=
  ⟨"市人民政府", [.city], (some "文化主管部门"), false, .duty, "加强与潮州市、揭阳市相关部门之间的工作协作，通过区域会商、信息共享、联动执法等方式，提高区域潮剧保护传承水平"⟩
theorem rule_9eb90714e863_22 (e : Evidence) :
    review check_9eb90714e863_22 e = .differentLevel ↔
    (e check_9eb90714e863_22).area = .yes ∧ ∃ k, (e check_9eb90714e863_22).category = some k ∧
      k ∉ check_9eb90714e863_22.named := other_level_iff check_9eb90714e863_22 e
example : tests check_9eb90714e863_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第十五条（节选）　市、区（县）人民政府及其有关部门应当引导和支持潮汕菜经营者创建潮汕菜特色品牌，发展连锁经营，依法注册商标、域名和申请专利，做好著作权的使用、保护工作。
层级履行核对
-/
def check_ec445cf7a004_15 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "引导和支持潮汕菜经营者创建潮汕菜特色品牌，发展连锁经营，依法注册商标、域名和申请专利，做好著作权的使用、保护工作"⟩
theorem rule_ec445cf7a004_15 (e : Evidence) :
    review check_ec445cf7a004_15 e = .differentLevel ↔
    (e check_ec445cf7a004_15).area = .yes ∧ ∃ k, (e check_ec445cf7a004_15).category = some k ∧
      k ∉ check_ec445cf7a004_15.named := other_level_iff check_ec445cf7a004_15 e
example : tests check_ec445cf7a004_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第六条（节选）　市、区（县）人民政府应当组织气象主管机构及有关部门或者委托专业机构开展雷电灾害风险评估。
层级履行核对
-/
def check_07793d49dbc8_6 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "组织气象主管机构及有关部门或者委托专业机构开展雷电灾害风险评估"⟩
theorem rule_07793d49dbc8_6 (e : Evidence) :
    review check_07793d49dbc8_6 e = .differentLevel ↔
    (e check_07793d49dbc8_6).area = .yes ∧ ∃ k, (e check_07793d49dbc8_6).category = some k ∧
      k ∉ check_07793d49dbc8_6.named := other_level_iff check_07793d49dbc8_6 e
example : tests check_07793d49dbc8_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
