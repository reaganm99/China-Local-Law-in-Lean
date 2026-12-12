import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第六十三条（节选）　鼓励网络食品交易第三方平台提供者与市场监督管理部门建立开放数据接口等形式的自动化信息报送机制。
鼓励事项
-/
def check_d040942681ff_63 : Rule := ⟨.encourage, "", none, "网络食品交易第三方平台提供者与市场监督管理部门建立开放数据接口等形式的自动化信息报送机制"⟩
theorem rule_d040942681ff_63 (e : Evidence) (c : Claim) :
    review check_d040942681ff_63 e c = .matchesText ↔ applies check_d040942681ff_63 e c :=
  matches_iff check_d040942681ff_63 e c
example : tests check_d040942681ff_63 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第六条（节选）　鼓励和支持农村集体经济组织、新型农业经营主体、农户等直接参与高标准农田规划、建设、管护、利用和监督。
鼓励与支持事项
-/
def check_fb28649ae4bb_6 : Rule := ⟨.both, "", none, "农村集体经济组织、新型农业经营主体、农户等直接参与高标准农田规划、建设、管护、利用和监督"⟩
theorem rule_fb28649ae4bb_6 (e : Evidence) (c : Claim) :
    review check_fb28649ae4bb_6 e c = .matchesText ↔ applies check_fb28649ae4bb_6 e c :=
  matches_iff check_fb28649ae4bb_6 e c
example : tests check_fb28649ae4bb_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十一条（节选）　鼓励银行、融资租赁、商业保理、融资担保以及股权投资基金等机构集聚三江新区。
鼓励事项
-/
def check_0f9fd624a703_31 : Rule := ⟨.encourage, "", none, "银行、融资租赁、商业保理、融资担保以及股权投资基金等机构集聚三江新区"⟩
theorem rule_0f9fd624a703_31 (e : Evidence) (c : Claim) :
    review check_0f9fd624a703_31 e c = .matchesText ↔ applies check_0f9fd624a703_31 e c :=
  matches_iff check_0f9fd624a703_31 e c
example : tests check_0f9fd624a703_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十二条（节选）　支持国际赛事活动和国际国内体育专业论坛、重大文旅活动及展会在东部新区落地举办。
支持事项
-/
def check_422eb1c415b2_32 : Rule := ⟨.support, "", none, "国际赛事活动和国际国内体育专业论坛、重大文旅活动及展会在东部新区落地举办"⟩
theorem rule_422eb1c415b2_32 (e : Evidence) (c : Claim) :
    review check_422eb1c415b2_32 e c = .matchesText ↔ applies check_422eb1c415b2_32 e c :=
  matches_iff check_422eb1c415b2_32 e c
example : tests check_422eb1c415b2_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十五条（节选）　支持部属医院、省属重点医院和市属重点医院在东部新区设立分院、联合办医；
支持事项
-/
def check_422eb1c415b2_55 : Rule := ⟨.support, "", none, "部属医院、省属重点医院和市属重点医院在东部新区设立分院、联合办医"⟩
theorem rule_422eb1c415b2_55 (e : Evidence) (c : Claim) :
    review check_422eb1c415b2_55 e c = .matchesText ↔ applies check_422eb1c415b2_55 e c :=
  matches_iff check_422eb1c415b2_55 e c
example : tests check_422eb1c415b2_55 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十六条（节选）　鼓励各级各类博物馆、图书馆、剧院等公共文化场馆设施项目布局东部新区。
鼓励事项
-/
def check_422eb1c415b2_56 : Rule := ⟨.encourage, "", none, "各级各类博物馆、图书馆、剧院等公共文化场馆设施项目布局东部新区"⟩
theorem rule_422eb1c415b2_56 (e : Evidence) (c : Claim) :
    review check_422eb1c415b2_56 e c = .matchesText ↔ applies check_422eb1c415b2_56 e c :=
  matches_iff check_422eb1c415b2_56 e c
example : tests check_422eb1c415b2_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十八条（节选）　鼓励发展企业管理、财务咨询、市场营销、人力资源、法律顾问、知识产权、检验检测、现代物流、认证认可等第三方专业化创业服务。
鼓励事项
-/
def check_98d30541d00d_18 : Rule := ⟨.encourage, "", none, "发展企业管理、财务咨询、市场营销、人力资源、法律顾问、知识产权、检验检测、现代物流、认证认可等第三方专业化创业服务"⟩
theorem rule_98d30541d00d_18 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_18 e c = .matchesText ↔ applies check_98d30541d00d_18 e c :=
  matches_iff check_98d30541d00d_18 e c
example : tests check_98d30541d00d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十九条（节选）　支持知识产权服务机构为创新创业者提供知识产权申请、运用、保护等服务。
支持事项
-/
def check_98d30541d00d_19 : Rule := ⟨.support, "", none, "知识产权服务机构为创新创业者提供知识产权申请、运用、保护等服务"⟩
theorem rule_98d30541d00d_19 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_19 e c = .matchesText ↔ applies check_98d30541d00d_19 e c :=
  matches_iff check_98d30541d00d_19 e c
example : tests check_98d30541d00d_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十条（节选）　鼓励企业、高等院校和科研院所参与国际标准化活动。
鼓励事项
-/
def check_98d30541d00d_20 : Rule := ⟨.encourage, "", none, "企业、高等院校和科研院所参与国际标准化活动"⟩
theorem rule_98d30541d00d_20 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_20 e c = .matchesText ↔ applies check_98d30541d00d_20 e c :=
  matches_iff check_98d30541d00d_20 e c
example : tests check_98d30541d00d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十三条（节选）　鼓励和支持政府采购人按照规定向科技型中小企业采购产品和服务。
鼓励与支持事项
-/
def check_98d30541d00d_23 : Rule := ⟨.both, "", none, "政府采购人按照规定向科技型中小企业采购产品和服务"⟩
theorem rule_98d30541d00d_23 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_23 e c = .matchesText ↔ applies check_98d30541d00d_23 e c :=
  matches_iff check_98d30541d00d_23 e c
example : tests check_98d30541d00d_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十七条（节选）　支持军民融合产业基地、军民融合企业等军民融合创新载体的建设和发展。
支持事项
-/
def check_98d30541d00d_27 : Rule := ⟨.support, "", none, "军民融合产业基地、军民融合企业等军民融合创新载体的建设和发展"⟩
theorem rule_98d30541d00d_27 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_27 e c = .matchesText ↔ applies check_98d30541d00d_27 e c :=
  matches_iff check_98d30541d00d_27 e c
example : tests check_98d30541d00d_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十四条（节选）　鼓励保险公司创新科技保险产品和服务。
鼓励事项
-/
def check_98d30541d00d_34 : Rule := ⟨.encourage, "", none, "保险公司创新科技保险产品和服务"⟩
theorem rule_98d30541d00d_34 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_34 e c = .matchesText ↔ applies check_98d30541d00d_34 e c :=
  matches_iff check_98d30541d00d_34 e c
example : tests check_98d30541d00d_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十八条（节选）　支持国内外知名企业、高等院校和科研院所在示范区合作建立人才培养机构。
支持事项
-/
def check_98d30541d00d_38 : Rule := ⟨.support, "", none, "国内外知名企业、高等院校和科研院所在示范区合作建立人才培养机构"⟩
theorem rule_98d30541d00d_38 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_38 e c = .matchesText ↔ applies check_98d30541d00d_38 e c :=
  matches_iff check_98d30541d00d_38 e c
example : tests check_98d30541d00d_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十九条（节选）　支持示范区深化职称制度改革。
支持事项
-/
def check_98d30541d00d_39 : Rule := ⟨.support, "", none, "示范区深化职称制度改革"⟩
theorem rule_98d30541d00d_39 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_39 e c = .matchesText ↔ applies check_98d30541d00d_39 e c :=
  matches_iff check_98d30541d00d_39 e c
example : tests check_98d30541d00d_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十五条（节选）　鼓励发展技术贸易、文化贸易、服务外包等新兴服务贸易。
鼓励事项
-/
def check_98d30541d00d_45 : Rule := ⟨.encourage, "", none, "发展技术贸易、文化贸易、服务外包等新兴服务贸易"⟩
theorem rule_98d30541d00d_45 (e : Evidence) (c : Claim) :
    review check_98d30541d00d_45 e c = .matchesText ↔ applies check_98d30541d00d_45 e c :=
  matches_iff check_98d30541d00d_45 e c
example : tests check_98d30541d00d_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
