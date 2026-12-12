import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第七条（节选）　鼓励和支持社会资本参与农贸市场的建设与发展。
鼓励与支持事项
-/
def check_1ad7fd2212c1_7 : Rule := ⟨.both, "", none, "社会资本参与农贸市场的建设与发展"⟩
theorem rule_1ad7fd2212c1_7 (e : Evidence) (c : Claim) :
    review check_1ad7fd2212c1_7 e c = .matchesText ↔ applies check_1ad7fd2212c1_7 e c :=
  matches_iff check_1ad7fd2212c1_7 e c
example : tests check_1ad7fd2212c1_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第十一条（节选）　鼓励农贸市场提供社区食堂、家政、家电维修、洗衣缝补、快递、外卖配送等便民服务。
鼓励事项
-/
def check_1ad7fd2212c1_11 : Rule := ⟨.encourage, "", none, "农贸市场提供社区食堂、家政、家电维修、洗衣缝补、快递、外卖配送等便民服务"⟩
theorem rule_1ad7fd2212c1_11 (e : Evidence) (c : Claim) :
    review check_1ad7fd2212c1_11 e c = .matchesText ↔ applies check_1ad7fd2212c1_11 e c :=
  matches_iff check_1ad7fd2212c1_11 e c
example : tests check_1ad7fd2212c1_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第二十四条（节选）　鼓励采用冷链、净菜上市、畜禽产品冷鲜上市等方式销售食用农产品。
鼓励事项
-/
def check_1ad7fd2212c1_24 : Rule := ⟨.encourage, "", none, "采用冷链、净菜上市、畜禽产品冷鲜上市等方式销售食用农产品"⟩
theorem rule_1ad7fd2212c1_24 (e : Evidence) (c : Claim) :
    review check_1ad7fd2212c1_24 e c = .matchesText ↔ applies check_1ad7fd2212c1_24 e c :=
  matches_iff check_1ad7fd2212c1_24 e c
example : tests check_1ad7fd2212c1_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十六条（节选）　鼓励工地围挡顶部设置工艺性顶灯进行亮化。
鼓励事项
-/
def check_e4c724de63d9_26 : Rule := ⟨.encourage, "", none, "工地围挡顶部设置工艺性顶灯进行亮化"⟩
theorem rule_e4c724de63d9_26 (e : Evidence) (c : Claim) :
    review check_e4c724de63d9_26 e c = .matchesText ↔ applies check_e4c724de63d9_26 e c :=
  matches_iff check_e4c724de63d9_26 e c
example : tests check_e4c724de63d9_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第七条（节选）　鼓励有关行业协（学）会、科研机构、高等院校等开展与文化旅游发展相关的课题研究及其成果转化应用。
鼓励事项
-/
def check_7794bf47bbd3_7 : Rule := ⟨.encourage, "", none, "有关行业协（学）会、科研机构、高等院校等开展与文化旅游发展相关的课题研究及其成果转化应用"⟩
theorem rule_7794bf47bbd3_7 (e : Evidence) (c : Claim) :
    review check_7794bf47bbd3_7 e c = .matchesText ↔ applies check_7794bf47bbd3_7 e c :=
  matches_iff check_7794bf47bbd3_7 e c
example : tests check_7794bf47bbd3_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十二条（节选）　鼓励和支持社会资本参与文化旅游项目建设运营。
鼓励与支持事项
-/
def check_7794bf47bbd3_22 : Rule := ⟨.both, "", none, "社会资本参与文化旅游项目建设运营"⟩
theorem rule_7794bf47bbd3_22 (e : Evidence) (c : Claim) :
    review check_7794bf47bbd3_22 e c = .matchesText ↔ applies check_7794bf47bbd3_22 e c :=
  matches_iff check_7794bf47bbd3_22 e c
example : tests check_7794bf47bbd3_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十六条（节选）　鼓励设置直饮水、自动体外除颤器等设施设备。
鼓励事项
-/
def check_7794bf47bbd3_26 : Rule := ⟨.encourage, "", none, "设置直饮水、自动体外除颤器等设施设备"⟩
theorem rule_7794bf47bbd3_26 (e : Evidence) (c : Claim) :
    review check_7794bf47bbd3_26 e c = .matchesText ↔ applies check_7794bf47bbd3_26 e c :=
  matches_iff check_7794bf47bbd3_26 e c
example : tests check_7794bf47bbd3_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十八条（节选）　鼓励相关单位、社会组织为开展志愿服务活动提供场所和其他便利条件。
鼓励事项
-/
def check_7271edafc76c_28 : Rule := ⟨.encourage, "", none, "相关单位、社会组织为开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_7271edafc76c_28 (e : Evidence) (c : Claim) :
    review check_7271edafc76c_28 e c = .matchesText ↔ applies check_7271edafc76c_28 e c :=
  matches_iff check_7271edafc76c_28 e c
example : tests check_7271edafc76c_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第七条（节选）　鼓励村规民约、居民公约对生活垃圾分类要求作出规定。
鼓励事项
-/
def check_9ddc0d9a03f8_7 : Rule := ⟨.encourage, "", none, "村规民约、居民公约对生活垃圾分类要求作出规定"⟩
theorem rule_9ddc0d9a03f8_7 (e : Evidence) (c : Claim) :
    review check_9ddc0d9a03f8_7 e c = .matchesText ↔ applies check_9ddc0d9a03f8_7 e c :=
  matches_iff check_9ddc0d9a03f8_7 e c
example : tests check_9ddc0d9a03f8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二十八条（节选）　鼓励单位和个人购置可循环、易回收、可降解的产品。
鼓励事项
-/
def check_9ddc0d9a03f8_28 : Rule := ⟨.encourage, "", none, "单位和个人购置可循环、易回收、可降解的产品"⟩
theorem rule_9ddc0d9a03f8_28 (e : Evidence) (c : Claim) :
    review check_9ddc0d9a03f8_28 e c = .matchesText ↔ applies check_9ddc0d9a03f8_28 e c :=
  matches_iff check_9ddc0d9a03f8_28 e c
example : tests check_9ddc0d9a03f8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十一条（节选）　鼓励公民、法人和其他组织向县（区）人民政府文化主管部门提供白酒历史文化遗产线索和资料。
鼓励事项
-/
def check_98c468a8704c_11 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向县（区）人民政府文化主管部门提供白酒历史文化遗产线索和资料"⟩
theorem rule_98c468a8704c_11 (e : Evidence) (c : Claim) :
    review check_98c468a8704c_11 e c = .matchesText ↔ applies check_98c468a8704c_11 e c :=
  matches_iff check_98c468a8704c_11 e c
example : tests check_98c468a8704c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十七条（节选）　鼓励单位和个人收集、整理和保存能够反映白酒历史文化传统的民间文学、艺术和民俗。
鼓励事项
-/
def check_98c468a8704c_27 : Rule := ⟨.encourage, "", none, "单位和个人收集、整理和保存能够反映白酒历史文化传统的民间文学、艺术和民俗"⟩
theorem rule_98c468a8704c_27 (e : Evidence) (c : Claim) :
    review check_98c468a8704c_27 e c = .matchesText ↔ applies check_98c468a8704c_27 e c :=
  matches_iff check_98c468a8704c_27 e c
example : tests check_98c468a8704c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十七条（节选）　鼓励单位和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆等收藏、研究单位进行保管、展览和研究。
鼓励事项
-/
def check_4236045c0ac9_27 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆等收藏、研究单位进行保管、展览和研究"⟩
theorem rule_4236045c0ac9_27 (e : Evidence) (c : Claim) :
    review check_4236045c0ac9_27 e c = .matchesText ↔ applies check_4236045c0ac9_27 e c :=
  matches_iff check_4236045c0ac9_27 e c
example : tests check_4236045c0ac9_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十八条（节选）　鼓励和支持老党员、老干部、老战士、英雄模范、退役军人、烈士亲属、专家学者和青少年学生参与红色资源保护传承志愿服务活动。
鼓励与支持事项
-/
def check_4236045c0ac9_38 : Rule := ⟨.both, "", none, "老党员、老干部、老战士、英雄模范、退役军人、烈士亲属、专家学者和青少年学生参与红色资源保护传承志愿服务活动"⟩
theorem rule_4236045c0ac9_38 (e : Evidence) (c : Claim) :
    review check_4236045c0ac9_38 e c = .matchesText ↔ applies check_4236045c0ac9_38 e c :=
  matches_iff check_4236045c0ac9_38 e c
example : tests check_4236045c0ac9_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
