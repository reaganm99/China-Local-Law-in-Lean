import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十四条（节选）　鼓励和支持社会力量参与居家社区养老服务设施建设。
鼓励与支持事项
-/
def check_43f60a68e5f4_14 : Rule := ⟨.both, "", none, "社会力量参与居家社区养老服务设施建设"⟩
theorem rule_43f60a68e5f4_14 (e : Evidence) (c : Claim) :
    review check_43f60a68e5f4_14 e c = .matchesText ↔ applies check_43f60a68e5f4_14 e c :=
  matches_iff check_43f60a68e5f4_14 e c
example : tests check_43f60a68e5f4_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十八条（节选）　支持在各类养老服务机构和设施、社区综合服务设施、社区嵌入式服务设施中增设老年食堂等老年助餐服务设施。
支持事项
-/
def check_43f60a68e5f4_18 : Rule := ⟨.support, "", none, "在各类养老服务机构和设施、社区综合服务设施、社区嵌入式服务设施中增设老年食堂等老年助餐服务设施"⟩
theorem rule_43f60a68e5f4_18 (e : Evidence) (c : Claim) :
    review check_43f60a68e5f4_18 e c = .matchesText ↔ applies check_43f60a68e5f4_18 e c :=
  matches_iff check_43f60a68e5f4_18 e c
example : tests check_43f60a68e5f4_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十九条（节选）　支持养老机构、家政企业、物业服务企业为老年人提供居家社区养老上门服务。
支持事项
-/
def check_43f60a68e5f4_19 : Rule := ⟨.support, "", none, "养老机构、家政企业、物业服务企业为老年人提供居家社区养老上门服务"⟩
theorem rule_43f60a68e5f4_19 (e : Evidence) (c : Claim) :
    review check_43f60a68e5f4_19 e c = .matchesText ↔ applies check_43f60a68e5f4_19 e c :=
  matches_iff check_43f60a68e5f4_19 e c
example : tests check_43f60a68e5f4_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第二十一条（节选）　鼓励和支持利用社区公共服务设施和社会场所组织开展适合老年人的群众性文化体育娱乐和教育活动。
鼓励与支持事项
-/
def check_43f60a68e5f4_21 : Rule := ⟨.both, "", none, "利用社区公共服务设施和社会场所组织开展适合老年人的群众性文化体育娱乐和教育活动"⟩
theorem rule_43f60a68e5f4_21 (e : Evidence) (c : Claim) :
    review check_43f60a68e5f4_21 e c = .matchesText ↔ applies check_43f60a68e5f4_21 e c :=
  matches_iff check_43f60a68e5f4_21 e c
example : tests check_43f60a68e5f4_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十一条（节选）　鼓励乡村医生、志愿者为农村居家老年人提供签约服务、上门巡诊、健康管理、家庭照护培训等服务。
鼓励事项
-/
def check_43f60a68e5f4_31 : Rule := ⟨.encourage, "", none, "乡村医生、志愿者为农村居家老年人提供签约服务、上门巡诊、健康管理、家庭照护培训等服务"⟩
theorem rule_43f60a68e5f4_31 (e : Evidence) (c : Claim) :
    review check_43f60a68e5f4_31 e c = .matchesText ↔ applies check_43f60a68e5f4_31 e c :=
  matches_iff check_43f60a68e5f4_31 e c
example : tests check_43f60a68e5f4_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十二条（节选）　鼓励和支持社会力量举办医养结合机构。
鼓励与支持事项
-/
def check_43f60a68e5f4_32 : Rule := ⟨.both, "", none, "社会力量举办医养结合机构"⟩
theorem rule_43f60a68e5f4_32 (e : Evidence) (c : Claim) :
    review check_43f60a68e5f4_32 e c = .matchesText ↔ applies check_43f60a68e5f4_32 e c :=
  matches_iff check_43f60a68e5f4_32 e c
example : tests check_43f60a68e5f4_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第六条（节选）　鼓励支持学校、幼儿园、基层群众性自治组织、相关行业协会等社会组织及志愿者开展地下水保护法律法规和相关知识的宣传教育。
鼓励与支持事项
-/
def check_c03a27a1bde6_6 : Rule := ⟨.both, "", none, "学校、幼儿园、基层群众性自治组织、相关行业协会等社会组织及志愿者开展地下水保护法律法规和相关知识的宣传教育"⟩
theorem rule_c03a27a1bde6_6 (e : Evidence) (c : Claim) :
    review check_c03a27a1bde6_6 e c = .matchesText ↔ applies check_c03a27a1bde6_6 e c :=
  matches_iff check_c03a27a1bde6_6 e c
example : tests check_c03a27a1bde6_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十一条（节选）　鼓励单位、小区、个人停车泊位以多种形式对外开放。
鼓励事项
-/
def check_9967c2792ecc_21 : Rule := ⟨.encourage, "", none, "单位、小区、个人停车泊位以多种形式对外开放"⟩
theorem rule_9967c2792ecc_21 (e : Evidence) (c : Claim) :
    review check_9967c2792ecc_21 e c = .matchesText ↔ applies check_9967c2792ecc_21 e c :=
  matches_iff check_9967c2792ecc_21 e c
example : tests check_9967c2792ecc_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十四条（节选）　鼓励围挡设置单位投放围挡公益广告。
鼓励事项
-/
def check_9967c2792ecc_24 : Rule := ⟨.encourage, "", none, "围挡设置单位投放围挡公益广告"⟩
theorem rule_9967c2792ecc_24 (e : Evidence) (c : Claim) :
    review check_9967c2792ecc_24 e c = .matchesText ↔ applies check_9967c2792ecc_24 e c :=
  matches_iff check_9967c2792ecc_24 e c
example : tests check_9967c2792ecc_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第八条（节选）　鼓励国家机关、企业事业单位、住宅小区、商业楼宇等按照相关规定合理布局并设立快递末端服务场所、智能快件箱。
鼓励事项
-/
def check_fcc82348d1ae_8 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、住宅小区、商业楼宇等按照相关规定合理布局并设立快递末端服务场所、智能快件箱"⟩
theorem rule_fcc82348d1ae_8 (e : Evidence) (c : Claim) :
    review check_fcc82348d1ae_8 e c = .matchesText ↔ applies check_fcc82348d1ae_8 e c :=
  matches_iff check_fcc82348d1ae_8 e c
example : tests check_fcc82348d1ae_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十四条（节选）　鼓励和支持国家机关、企业事业单位以及其他组织的卫生间、内部停车场向社会免费开放。
鼓励与支持事项
-/
def check_a072fd6734b9_24 : Rule := ⟨.both, "", none, "国家机关、企业事业单位以及其他组织的卫生间、内部停车场向社会免费开放"⟩
theorem rule_a072fd6734b9_24 (e : Evidence) (c : Claim) :
    review check_a072fd6734b9_24 e c = .matchesText ↔ applies check_a072fd6734b9_24 e c :=
  matches_iff check_a072fd6734b9_24 e c
example : tests check_a072fd6734b9_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第七条（节选）　鼓励志愿者和志愿服务组织参与文物普查、文物知识宣传和讲解以及辅助服务等工作。
鼓励事项
-/
def check_ccd1e62d2979_7 : Rule := ⟨.encourage, "", none, "志愿者和志愿服务组织参与文物普查、文物知识宣传和讲解以及辅助服务等工作"⟩
theorem rule_ccd1e62d2979_7 (e : Evidence) (c : Claim) :
    review check_ccd1e62d2979_7 e c = .matchesText ↔ applies check_ccd1e62d2979_7 e c :=
  matches_iff check_ccd1e62d2979_7 e c
example : tests check_ccd1e62d2979_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十二条（节选）　鼓励非国有不可移动文物向公众开放。
鼓励事项
-/
def check_ccd1e62d2979_22 : Rule := ⟨.encourage, "", none, "非国有不可移动文物向公众开放"⟩
theorem rule_ccd1e62d2979_22 (e : Evidence) (c : Claim) :
    review check_ccd1e62d2979_22 e c = .matchesText ↔ applies check_ccd1e62d2979_22 e c :=
  matches_iff check_ccd1e62d2979_22 e c
example : tests check_ccd1e62d2979_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第二十条（节选）　鼓励社会组织和个人参与有关生态环境保护的宣传教育、咨询培训、法律援助、社会监督等活动。
鼓励事项
-/
def check_64c2593cbcf4_20 : Rule := ⟨.encourage, "", none, "社会组织和个人参与有关生态环境保护的宣传教育、咨询培训、法律援助、社会监督等活动"⟩
theorem rule_64c2593cbcf4_20 (e : Evidence) (c : Claim) :
    review check_64c2593cbcf4_20 e c = .matchesText ↔ applies check_64c2593cbcf4_20 e c :=
  matches_iff check_64c2593cbcf4_20 e c
example : tests check_64c2593cbcf4_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第七条（节选）　鼓励电梯生产、使用、维护保养等单位和电梯检验、检测机构投保电梯安全责任保险。
鼓励事项
-/
def check_3c3275fb22f5_7 : Rule := ⟨.encourage, "", none, "电梯生产、使用、维护保养等单位和电梯检验、检测机构投保电梯安全责任保险"⟩
theorem rule_3c3275fb22f5_7 (e : Evidence) (c : Claim) :
    review check_3c3275fb22f5_7 e c = .matchesText ↔ applies check_3c3275fb22f5_7 e c :=
  matches_iff check_3c3275fb22f5_7 e c
example : tests check_3c3275fb22f5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第十一条（节选）　鼓励既有电梯实现轿厢无线信号覆盖。
鼓励事项
-/
def check_3c3275fb22f5_11 : Rule := ⟨.encourage, "", none, "既有电梯实现轿厢无线信号覆盖"⟩
theorem rule_3c3275fb22f5_11 (e : Evidence) (c : Claim) :
    review check_3c3275fb22f5_11 e c = .matchesText ↔ applies check_3c3275fb22f5_11 e c :=
  matches_iff check_3c3275fb22f5_11 e c
example : tests check_3c3275fb22f5_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十一条（节选）　支持发展农村节约用水、行业节约用水等社会化管理组织和节约用水服务机构。
支持事项
-/
def check_3c866d3e024b_21 : Rule := ⟨.support, "", none, "发展农村节约用水、行业节约用水等社会化管理组织和节约用水服务机构"⟩
theorem rule_3c866d3e024b_21 (e : Evidence) (c : Claim) :
    review check_3c866d3e024b_21 e c = .matchesText ↔ applies check_3c866d3e024b_21 e c :=
  matches_iff check_3c866d3e024b_21 e c
example : tests check_3c866d3e024b_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十条（节选）　支持将非物质文化遗产代表性项目通过数字化手段向国内外传播推广。
支持事项
-/
def check_21ca395ce06e_20 : Rule := ⟨.support, "", none, "将非物质文化遗产代表性项目通过数字化手段向国内外传播推广"⟩
theorem rule_21ca395ce06e_20 (e : Evidence) (c : Claim) :
    review check_21ca395ce06e_20 e c = .matchesText ↔ applies check_21ca395ce06e_20 e c :=
  matches_iff check_21ca395ce06e_20 e c
example : tests check_21ca395ce06e_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十三条（节选）　鼓励项目保护单位在社区开展非物质文化遗产宣传、展示、交流等活动。
鼓励事项
-/
def check_21ca395ce06e_23 : Rule := ⟨.encourage, "", none, "项目保护单位在社区开展非物质文化遗产宣传、展示、交流等活动"⟩
theorem rule_21ca395ce06e_23 (e : Evidence) (c : Claim) :
    review check_21ca395ce06e_23 e c = .matchesText ↔ applies check_21ca395ce06e_23 e c :=
  matches_iff check_21ca395ce06e_23 e c
example : tests check_21ca395ce06e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
