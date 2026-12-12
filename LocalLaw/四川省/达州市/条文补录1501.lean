import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第三十三条（节选）　支持新闻媒体客观公正地进行舆论监督。
支持事项
-/
def check_3940ffaaecd4_33 : Rule := ⟨.support, "", none, "新闻媒体客观公正地进行舆论监督"⟩
theorem rule_3940ffaaecd4_33 (e : Evidence) (c : Claim) :
    review check_3940ffaaecd4_33 e c = .matchesText ↔ applies check_3940ffaaecd4_33 e c :=
  matches_iff check_3940ffaaecd4_33 e c
example : tests check_3940ffaaecd4_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第八条（节选）　鼓励自然人、法人和非法人组织以多种方式参与建设和改造农贸市场。
鼓励事项
-/
def check_f239a5ad7142_8 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织以多种方式参与建设和改造农贸市场"⟩
theorem rule_f239a5ad7142_8 (e : Evidence) (c : Claim) :
    review check_f239a5ad7142_8 e c = .matchesText ↔ applies check_f239a5ad7142_8 e c :=
  matches_iff check_f239a5ad7142_8 e c
example : tests check_f239a5ad7142_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十七条（节选）　鼓励采用冷链、净菜上市、畜禽产品冷鲜上市等方式销售食用农产品。
鼓励事项
-/
def check_f239a5ad7142_27 : Rule := ⟨.encourage, "", none, "采用冷链、净菜上市、畜禽产品冷鲜上市等方式销售食用农产品"⟩
theorem rule_f239a5ad7142_27 (e : Evidence) (c : Claim) :
    review check_f239a5ad7142_27 e c = .matchesText ↔ applies check_f239a5ad7142_27 e c :=
  matches_iff check_f239a5ad7142_27 e c
example : tests check_f239a5ad7142_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第三十条（节选）　鼓励车位充足的住宅小区与周边车位不足区域共享停车资源。
鼓励事项
-/
def check_845971afebf1_30 : Rule := ⟨.encourage, "", none, "车位充足的住宅小区与周边车位不足区域共享停车资源"⟩
theorem rule_845971afebf1_30 (e : Evidence) (c : Claim) :
    review check_845971afebf1_30 e c = .matchesText ↔ applies check_845971afebf1_30 e c :=
  matches_iff check_845971afebf1_30 e c
example : tests check_845971afebf1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十八条（节选）　鼓励商业服务窗口单位、宾馆饭店以及机关、团体、企业事业单位等附设的内部厕所在工作（营业）时间对外开放。
鼓励事项
-/
def check_efa1d446a626_38 : Rule := ⟨.encourage, "", none, "商业服务窗口单位、宾馆饭店以及机关、团体、企业事业单位等附设的内部厕所在工作（营业）时间对外开放"⟩
theorem rule_efa1d446a626_38 (e : Evidence) (c : Claim) :
    review check_efa1d446a626_38 e c = .matchesText ↔ applies check_efa1d446a626_38 e c :=
  matches_iff check_efa1d446a626_38 e c
example : tests check_efa1d446a626_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第二十条（节选）　鼓励市、县（市、区）人民政府将野生药用植物良种繁育基地和野生药用植物种植基地纳入农业、林业等项目建设。
鼓励事项
-/
def check_545de03d9714_20 : Rule := ⟨.encourage, "", none, "市、县（市、区）人民政府将野生药用植物良种繁育基地和野生药用植物种植基地纳入农业、林业等项目建设"⟩
theorem rule_545de03d9714_20 (e : Evidence) (c : Claim) :
    review check_545de03d9714_20 e c = .matchesText ↔ applies check_545de03d9714_20 e c :=
  matches_iff check_545de03d9714_20 e c
example : tests check_545de03d9714_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
