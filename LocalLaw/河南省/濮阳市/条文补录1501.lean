import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十一条（节选）　鼓励公共机构内部办公场所、会议室使用瓷杯或者玻璃杯等可重复使用产品。
鼓励事项
-/
def check_d798d109d404_11 : Rule := ⟨.encourage, "", none, "公共机构内部办公场所、会议室使用瓷杯或者玻璃杯等可重复使用产品"⟩
theorem rule_d798d109d404_11 (e : Evidence) (c : Claim) :
    review check_d798d109d404_11 e c = .matchesText ↔ applies check_d798d109d404_11 e c :=
  matches_iff check_d798d109d404_11 e c
example : tests check_d798d109d404_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第七条（节选）　鼓励社会资本投资建设停车设施。
鼓励事项
-/
def check_7ae6a03363fe_7 : Rule := ⟨.encourage, "", none, "社会资本投资建设停车设施"⟩
theorem rule_7ae6a03363fe_7 (e : Evidence) (c : Claim) :
    review check_7ae6a03363fe_7 e c = .matchesText ↔ applies check_7ae6a03363fe_7 e c :=
  matches_iff check_7ae6a03363fe_7 e c
example : tests check_7ae6a03363fe_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第二十二条（节选）　鼓励村民采取直接还田、堆肥、生产沼气等方式就地就近处理有机可堆肥垃圾。
鼓励事项
-/
def check_409e03e541f8_22 : Rule := ⟨.encourage, "", none, "村民采取直接还田、堆肥、生产沼气等方式就地就近处理有机可堆肥垃圾"⟩
theorem rule_409e03e541f8_22 (e : Evidence) (c : Claim) :
    review check_409e03e541f8_22 e c = .matchesText ↔ applies check_409e03e541f8_22 e c :=
  matches_iff check_409e03e541f8_22 e c
example : tests check_409e03e541f8_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第七条（节选）　鼓励和支持科研机构、高等院校、企业及其他单位和个人开展有关历史建筑保护的科学研究和技术创新。
鼓励与支持事项
-/
def check_453af2a7422d_7 : Rule := ⟨.both, "", none, "科研机构、高等院校、企业及其他单位和个人开展有关历史建筑保护的科学研究和技术创新"⟩
theorem rule_453af2a7422d_7 (e : Evidence) (c : Claim) :
    review check_453af2a7422d_7 e c = .matchesText ↔ applies check_453af2a7422d_7 e c :=
  matches_iff check_453af2a7422d_7 e c
example : tests check_453af2a7422d_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第三十条（节选）　鼓励、支持单位和个人在符合保护要求的前提下利用历史建筑开展文化创意、休闲旅游、文化研究、传统手工业和非物质文化遗产展示等活动；
鼓励与支持事项
-/
def check_453af2a7422d_30 : Rule := ⟨.both, "", none, "单位和个人在符合保护要求的前提下利用历史建筑开展文化创意、休闲旅游、文化研究、传统手工业和非物质文化遗产展示等活动"⟩
theorem rule_453af2a7422d_30 (e : Evidence) (c : Claim) :
    review check_453af2a7422d_30 e c = .matchesText ↔ applies check_453af2a7422d_30 e c :=
  matches_iff check_453af2a7422d_30 e c
example : tests check_453af2a7422d_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第六条（节选）　鼓励和支持网格化服务管理机构通过购买服务、公益创投等方式培育引导社会组织实施基层网格化服务项目。
鼓励与支持事项
-/
def check_049aef27d1f1_6 : Rule := ⟨.both, "", none, "网格化服务管理机构通过购买服务、公益创投等方式培育引导社会组织实施基层网格化服务项目"⟩
theorem rule_049aef27d1f1_6 (e : Evidence) (c : Claim) :
    review check_049aef27d1f1_6 e c = .matchesText ↔ applies check_049aef27d1f1_6 e c :=
  matches_iff check_049aef27d1f1_6 e c
example : tests check_049aef27d1f1_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十七条（节选）　鼓励、支持采取清洁低碳能源、集中供热替代等措施防治燃用散煤造成大气污染。
鼓励与支持事项
-/
def check_2a5cc839d0b2_17 : Rule := ⟨.both, "", none, "采取清洁低碳能源、集中供热替代等措施防治燃用散煤造成大气污染"⟩
theorem rule_2a5cc839d0b2_17 (e : Evidence) (c : Claim) :
    review check_2a5cc839d0b2_17 e c = .matchesText ↔ applies check_2a5cc839d0b2_17 e c :=
  matches_iff check_2a5cc839d0b2_17 e c
example : tests check_2a5cc839d0b2_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十八条（节选）　鼓励和支持国有企业、事业单位盘活闲置资产开展养老服务；
鼓励与支持事项
-/
def check_5d1db6630303_18 : Rule := ⟨.both, "", none, "国有企业、事业单位盘活闲置资产开展养老服务"⟩
theorem rule_5d1db6630303_18 (e : Evidence) (c : Claim) :
    review check_5d1db6630303_18 e c = .matchesText ↔ applies check_5d1db6630303_18 e c :=
  matches_iff check_5d1db6630303_18 e c
example : tests check_5d1db6630303_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
