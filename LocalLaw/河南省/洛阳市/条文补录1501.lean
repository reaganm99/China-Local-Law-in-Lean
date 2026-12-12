import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十条（节选）　鼓励单位和个人将发明创造申请国内外专利。
鼓励事项
-/
def check_a1bbd7e17e95_10 : Rule := ⟨.encourage, "", none, "单位和个人将发明创造申请国内外专利"⟩
theorem rule_a1bbd7e17e95_10 (e : Evidence) (c : Claim) :
    review check_a1bbd7e17e95_10 e c = .matchesText ↔ applies check_a1bbd7e17e95_10 e c :=
  matches_iff check_a1bbd7e17e95_10 e c
example : tests check_a1bbd7e17e95_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十五条（节选）　鼓励单位和个人引进并实施专利技术。
鼓励事项
-/
def check_a1bbd7e17e95_15 : Rule := ⟨.encourage, "", none, "单位和个人引进并实施专利技术"⟩
theorem rule_a1bbd7e17e95_15 (e : Evidence) (c : Claim) :
    review check_a1bbd7e17e95_15 e c = .matchesText ↔ applies check_a1bbd7e17e95_15 e c :=
  matches_iff check_a1bbd7e17e95_15 e c
example : tests check_a1bbd7e17e95_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第六条（节选）　鼓励通过社会捐赠等方式筹集二里头遗址保护资金。
鼓励事项
-/
def check_025ef944d995_6 : Rule := ⟨.encourage, "", none, "通过社会捐赠等方式筹集二里头遗址保护资金"⟩
theorem rule_025ef944d995_6 (e : Evidence) (c : Claim) :
    review check_025ef944d995_6 e c = .matchesText ↔ applies check_025ef944d995_6 e c :=
  matches_iff check_025ef944d995_6 e c
example : tests check_025ef944d995_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第七条（节选）　鼓励、支持单位和个人参与伊洛河保护相关活动。
鼓励与支持事项
-/
def check_935c4c01bb83_7 : Rule := ⟨.both, "", none, "单位和个人参与伊洛河保护相关活动"⟩
theorem rule_935c4c01bb83_7 (e : Evidence) (c : Claim) :
    review check_935c4c01bb83_7 e c = .matchesText ↔ applies check_935c4c01bb83_7 e c :=
  matches_iff check_935c4c01bb83_7 e c
example : tests check_935c4c01bb83_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第十六条（节选）　鼓励业主中的热衷于社区事务的人员以及具有财会、管理、法律等工作经验的人员积极参加业主委员会选举。
鼓励事项
-/
def check_f5f9713e0230_16 : Rule := ⟨.encourage, "", none, "业主中的热衷于社区事务的人员以及具有财会、管理、法律等工作经验的人员积极参加业主委员会选举"⟩
theorem rule_f5f9713e0230_16 (e : Evidence) (c : Claim) :
    review check_f5f9713e0230_16 e c = .matchesText ↔ applies check_f5f9713e0230_16 e c :=
  matches_iff check_f5f9713e0230_16 e c
example : tests check_f5f9713e0230_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第五十条（节选）　鼓励社会资本参与老旧住宅小区综合整治和物业管理。
鼓励事项
-/
def check_f5f9713e0230_50 : Rule := ⟨.encourage, "", none, "社会资本参与老旧住宅小区综合整治和物业管理"⟩
theorem rule_f5f9713e0230_50 (e : Evidence) (c : Claim) :
    review check_f5f9713e0230_50 e c = .matchesText ↔ applies check_f5f9713e0230_50 e c :=
  matches_iff check_f5f9713e0230_50 e c
example : tests check_f5f9713e0230_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第七条（节选）　支持社会资本参与停车设施建设和运营管理工作；
支持事项
-/
def check_baf0b35fe86c_7 : Rule := ⟨.support, "", none, "社会资本参与停车设施建设和运营管理工作"⟩
theorem rule_baf0b35fe86c_7 (e : Evidence) (c : Claim) :
    review check_baf0b35fe86c_7 e c = .matchesText ↔ applies check_baf0b35fe86c_7 e c :=
  matches_iff check_baf0b35fe86c_7 e c
example : tests check_baf0b35fe86c_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十二条（节选）　鼓励因地制宜利用城市道路、广场、绿地、学校操场以及公交场站等公共设施的地下空间依法建设公共停车设施。
鼓励事项
-/
def check_baf0b35fe86c_12 : Rule := ⟨.encourage, "", none, "因地制宜利用城市道路、广场、绿地、学校操场以及公交场站等公共设施的地下空间依法建设公共停车设施"⟩
theorem rule_baf0b35fe86c_12 (e : Evidence) (c : Claim) :
    review check_baf0b35fe86c_12 e c = .matchesText ↔ applies check_baf0b35fe86c_12 e c :=
  matches_iff check_baf0b35fe86c_12 e c
example : tests check_baf0b35fe86c_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十三条（节选）　鼓励和支持单位和个人以资助、捐赠、参加志愿服务活动等方式参与公园和广场的建设、管理和服务。
鼓励与支持事项
-/
def check_9884e0b93c7b_13 : Rule := ⟨.both, "", none, "单位和个人以资助、捐赠、参加志愿服务活动等方式参与公园和广场的建设、管理和服务"⟩
theorem rule_9884e0b93c7b_13 (e : Evidence) (c : Claim) :
    review check_9884e0b93c7b_13 e c = .matchesText ↔ applies check_9884e0b93c7b_13 e c :=
  matches_iff check_9884e0b93c7b_13 e c
example : tests check_9884e0b93c7b_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第六条（节选）　鼓励单位和个人为关林保护、关圣文化传承利用捐赠资金。
鼓励事项
-/
def check_d1fe0527a545_6 : Rule := ⟨.encourage, "", none, "单位和个人为关林保护、关圣文化传承利用捐赠资金"⟩
theorem rule_d1fe0527a545_6 (e : Evidence) (c : Claim) :
    review check_d1fe0527a545_6 e c = .matchesText ↔ applies check_d1fe0527a545_6 e c :=
  matches_iff check_d1fe0527a545_6 e c
example : tests check_d1fe0527a545_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第七条（节选）　鼓励和支持企事业单位、社会团体和个人通过捐赠、投资、设立基金、提供服务等方式参与历史文化名城保护工作。
鼓励与支持事项
-/
def check_1729a8f7a203_7 : Rule := ⟨.both, "", none, "企事业单位、社会团体和个人通过捐赠、投资、设立基金、提供服务等方式参与历史文化名城保护工作"⟩
theorem rule_1729a8f7a203_7 (e : Evidence) (c : Claim) :
    review check_1729a8f7a203_7 e c = .matchesText ↔ applies check_1729a8f7a203_7 e c :=
  matches_iff check_1729a8f7a203_7 e c
example : tests check_1729a8f7a203_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十九条（节选）　鼓励国家机关、社会团体、企事业单位将符合对外开放条件的历史建筑作为公共场所向社会开放。
鼓励事项
-/
def check_1729a8f7a203_39 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企事业单位将符合对外开放条件的历史建筑作为公共场所向社会开放"⟩
theorem rule_1729a8f7a203_39 (e : Evidence) (c : Claim) :
    review check_1729a8f7a203_39 e c = .matchesText ↔ applies check_1729a8f7a203_39 e c :=
  matches_iff check_1729a8f7a203_39 e c
example : tests check_1729a8f7a203_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第八条（节选）　鼓励单位和个人认养或者出资保护古树名木。
鼓励事项
-/
def check_e841f9f58b3b_8 : Rule := ⟨.encourage, "", none, "单位和个人认养或者出资保护古树名木"⟩
theorem rule_e841f9f58b3b_8 (e : Evidence) (c : Claim) :
    review check_e841f9f58b3b_8 e c = .matchesText ↔ applies check_e841f9f58b3b_8 e c :=
  matches_iff check_e841f9f58b3b_8 e c
example : tests check_e841f9f58b3b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第十二条（节选）　鼓励发展市场化、专业化的道路养护公司。
鼓励事项
-/
def check_51c67d151935_12 : Rule := ⟨.encourage, "", none, "发展市场化、专业化的道路养护公司"⟩
theorem rule_51c67d151935_12 (e : Evidence) (c : Claim) :
    review check_51c67d151935_12 e c = .matchesText ↔ applies check_51c67d151935_12 e c :=
  matches_iff check_51c67d151935_12 e c
example : tests check_51c67d151935_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十一条（节选）　鼓励单位和个人参与民宿业发展工作。
鼓励事项
-/
def check_b15aa76890a7_21 : Rule := ⟨.encourage, "", none, "单位和个人参与民宿业发展工作"⟩
theorem rule_b15aa76890a7_21 (e : Evidence) (c : Claim) :
    review check_b15aa76890a7_21 e c = .matchesText ↔ applies check_b15aa76890a7_21 e c :=
  matches_iff check_b15aa76890a7_21 e c
example : tests check_b15aa76890a7_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第八条（节选）　鼓励单位和个人参与洛阳三彩保护与发展工作。
鼓励事项
-/
def check_5bb76533898f_8 : Rule := ⟨.encourage, "", none, "单位和个人参与洛阳三彩保护与发展工作"⟩
theorem rule_5bb76533898f_8 (e : Evidence) (c : Claim) :
    review check_5bb76533898f_8 e c = .matchesText ↔ applies check_5bb76533898f_8 e c :=
  matches_iff check_5bb76533898f_8 e c
example : tests check_5bb76533898f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三十条（节选）　鼓励发展主题演艺、影视制作、文化会展和动漫产品等牡丹文化旅游产业。
鼓励事项
-/
def check_7028c42ba2d4_30 : Rule := ⟨.encourage, "", none, "发展主题演艺、影视制作、文化会展和动漫产品等牡丹文化旅游产业"⟩
theorem rule_7028c42ba2d4_30 (e : Evidence) (c : Claim) :
    review check_7028c42ba2d4_30 e c = .matchesText ↔ applies check_7028c42ba2d4_30 e c :=
  matches_iff check_7028c42ba2d4_30 e c
example : tests check_7028c42ba2d4_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三十六条（节选）　鼓励和支持报刊、广播、电视、网络等新闻媒体宣传洛阳牡丹文化。
鼓励与支持事项
-/
def check_7028c42ba2d4_36 : Rule := ⟨.both, "", none, "报刊、广播、电视、网络等新闻媒体宣传洛阳牡丹文化"⟩
theorem rule_7028c42ba2d4_36 (e : Evidence) (c : Claim) :
    review check_7028c42ba2d4_36 e c = .matchesText ↔ applies check_7028c42ba2d4_36 e c :=
  matches_iff check_7028c42ba2d4_36 e c
example : tests check_7028c42ba2d4_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第九条（节选）　鼓励、支持单位和个人以公益宣传、科普教育、志愿服务、捐赠、资助等形式参与湿地保护。
鼓励与支持事项
-/
def check_feaebb307d06_9 : Rule := ⟨.both, "", none, "单位和个人以公益宣传、科普教育、志愿服务、捐赠、资助等形式参与湿地保护"⟩
theorem rule_feaebb307d06_9 (e : Evidence) (c : Claim) :
    review check_feaebb307d06_9 e c = .matchesText ↔ applies check_feaebb307d06_9 e c :=
  matches_iff check_feaebb307d06_9 e c
example : tests check_feaebb307d06_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第三十条（节选）　鼓励居民用户使用燃气泄漏安全保护装置。
鼓励事项
-/
def check_615ac503356b_30 : Rule := ⟨.encourage, "", none, "居民用户使用燃气泄漏安全保护装置"⟩
theorem rule_615ac503356b_30 (e : Evidence) (c : Claim) :
    review check_615ac503356b_30 e c = .matchesText ↔ applies check_615ac503356b_30 e c :=
  matches_iff check_615ac503356b_30 e c
example : tests check_615ac503356b_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十五条（节选）　支持科研机构、高等院校选派科学技术人员到基层、企业和农村开展科学技术服务活动。
支持事项
-/
def check_9bd25fc7e989_25 : Rule := ⟨.support, "", none, "科研机构、高等院校选派科学技术人员到基层、企业和农村开展科学技术服务活动"⟩
theorem rule_9bd25fc7e989_25 (e : Evidence) (c : Claim) :
    review check_9bd25fc7e989_25 e c = .matchesText ↔ applies check_9bd25fc7e989_25 e c :=
  matches_iff check_9bd25fc7e989_25 e c
example : tests check_9bd25fc7e989_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十八条（节选）　鼓励企业对产品研发责任、关键研发设备、关键研发人员团体健康等进行保险。
鼓励事项
-/
def check_9bd25fc7e989_38 : Rule := ⟨.encourage, "", none, "企业对产品研发责任、关键研发设备、关键研发人员团体健康等进行保险"⟩
theorem rule_9bd25fc7e989_38 (e : Evidence) (c : Claim) :
    review check_9bd25fc7e989_38 e c = .matchesText ↔ applies check_9bd25fc7e989_38 e c :=
  matches_iff check_9bd25fc7e989_38 e c
example : tests check_9bd25fc7e989_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十六条（节选）　鼓励公民、法人和其他组织整理、翻译、出版非物质文化遗产原始文献、典籍、资料等。
鼓励事项
-/
def check_aef6dd94e169_16 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织整理、翻译、出版非物质文化遗产原始文献、典籍、资料等"⟩
theorem rule_aef6dd94e169_16 (e : Evidence) (c : Claim) :
    review check_aef6dd94e169_16 e c = .matchesText ↔ applies check_aef6dd94e169_16 e c :=
  matches_iff check_aef6dd94e169_16 e c
example : tests check_aef6dd94e169_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
