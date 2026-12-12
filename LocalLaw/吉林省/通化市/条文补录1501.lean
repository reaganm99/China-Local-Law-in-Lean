import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第十三条（节选）　鼓励和支持人参企业制定企业标准。
鼓励与支持事项
-/
def check_85df2b7f3237_13 : Rule := ⟨.both, "", none, "人参企业制定企业标准"⟩
theorem rule_85df2b7f3237_13 (e : Evidence) (c : Claim) :
    review check_85df2b7f3237_13 e c = .matchesText ↔ applies check_85df2b7f3237_13 e c :=
  matches_iff check_85df2b7f3237_13 e c
example : tests check_85df2b7f3237_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第二十八条（节选）　鼓励人参行业组织和农民专业合作社按照相关标准对人参生产经营散户进行生产指导和技术服务。
鼓励事项
-/
def check_85df2b7f3237_28 : Rule := ⟨.encourage, "", none, "人参行业组织和农民专业合作社按照相关标准对人参生产经营散户进行生产指导和技术服务"⟩
theorem rule_85df2b7f3237_28 (e : Evidence) (c : Claim) :
    review check_85df2b7f3237_28 e c = .matchesText ↔ applies check_85df2b7f3237_28 e c :=
  matches_iff check_85df2b7f3237_28 e c
example : tests check_85df2b7f3237_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第八条（节选）　鼓励社会组织、企业和个人发起设立人才发展基金。
鼓励事项
-/
def check_34d62b761880_8 : Rule := ⟨.encourage, "", none, "社会组织、企业和个人发起设立人才发展基金"⟩
theorem rule_34d62b761880_8 (e : Evidence) (c : Claim) :
    review check_34d62b761880_8 e c = .matchesText ↔ applies check_34d62b761880_8 e c :=
  matches_iff check_34d62b761880_8 e c
example : tests check_34d62b761880_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第九条（节选）　鼓励通化医药高新技术产业开发区、吉林通化国际内陆港务区开展人才发展改革先行先试。
鼓励事项
-/
def check_34d62b761880_9 : Rule := ⟨.encourage, "", none, "通化医药高新技术产业开发区、吉林通化国际内陆港务区开展人才发展改革先行先试"⟩
theorem rule_34d62b761880_9 (e : Evidence) (c : Claim) :
    review check_34d62b761880_9 e c = .matchesText ↔ applies check_34d62b761880_9 e c :=
  matches_iff check_34d62b761880_9 e c
example : tests check_34d62b761880_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十二条（节选）　支持国内外优质教育资源在本市合作建设特色学校、学科专业和研究平台。
支持事项
-/
def check_34d62b761880_12 : Rule := ⟨.support, "", none, "国内外优质教育资源在本市合作建设特色学校、学科专业和研究平台"⟩
theorem rule_34d62b761880_12 (e : Evidence) (c : Claim) :
    review check_34d62b761880_12 e c = .matchesText ↔ applies check_34d62b761880_12 e c :=
  matches_iff check_34d62b761880_12 e c
example : tests check_34d62b761880_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十一条（节选）　支持退休干部、退役军人到农村任职服务。
支持事项
-/
def check_34d62b761880_21 : Rule := ⟨.support, "", none, "退休干部、退役军人到农村任职服务"⟩
theorem rule_34d62b761880_21 (e : Evidence) (c : Claim) :
    review check_34d62b761880_21 e c = .matchesText ↔ applies check_34d62b761880_21 e c :=
  matches_iff check_34d62b761880_21 e c
example : tests check_34d62b761880_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十二条（节选）　鼓励通化籍名人、名家、名师、名匠回乡创业。
鼓励事项
-/
def check_34d62b761880_22 : Rule := ⟨.encourage, "", none, "通化籍名人、名家、名师、名匠回乡创业"⟩
theorem rule_34d62b761880_22 (e : Evidence) (c : Claim) :
    review check_34d62b761880_22 e c = .matchesText ↔ applies check_34d62b761880_22 e c :=
  matches_iff check_34d62b761880_22 e c
example : tests check_34d62b761880_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十四条（节选）　支持和鼓励域外人才以兼职、项目合作、技术咨询等形式来本市创新创业。
鼓励与支持事项
-/
def check_34d62b761880_24 : Rule := ⟨.both, "", none, "域外人才以兼职、项目合作、技术咨询等形式来本市创新创业"⟩
theorem rule_34d62b761880_24 (e : Evidence) (c : Claim) :
    review check_34d62b761880_24 e c = .matchesText ↔ applies check_34d62b761880_24 e c :=
  matches_iff check_34d62b761880_24 e c
example : tests check_34d62b761880_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十九条（节选）　鼓励老旧小区业主为满足日常生活需要加装电梯。
鼓励事项
-/
def check_60b93c32470a_59 : Rule := ⟨.encourage, "", none, "老旧小区业主为满足日常生活需要加装电梯"⟩
theorem rule_60b93c32470a_59 (e : Evidence) (c : Claim) :
    review check_60b93c32470a_59 e c = .matchesText ↔ applies check_60b93c32470a_59 e c :=
  matches_iff check_60b93c32470a_59 e c
example : tests check_60b93c32470a_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十七条（节选）　鼓励社会公众参与水源保护监督工作。
鼓励事项
-/
def check_b376b9c9558a_27 : Rule := ⟨.encourage, "", none, "社会公众参与水源保护监督工作"⟩
theorem rule_b376b9c9558a_27 (e : Evidence) (c : Claim) :
    review check_b376b9c9558a_27 e c = .matchesText ↔ applies check_b376b9c9558a_27 e c :=
  matches_iff check_b376b9c9558a_27 e c
example : tests check_b376b9c9558a_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二十三条（节选）　鼓励支持热经营企业提升居民室内供热温度。
鼓励与支持事项
-/
def check_46eb281add11_23 : Rule := ⟨.both, "", none, "热经营企业提升居民室内供热温度"⟩
theorem rule_46eb281add11_23 (e : Evidence) (c : Claim) :
    review check_46eb281add11_23 e c = .matchesText ↔ applies check_46eb281add11_23 e c :=
  matches_iff check_46eb281add11_23 e c
example : tests check_46eb281add11_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第八条（节选）　鼓励驻社区单位、其他法人为社区提供活动服务设施。
鼓励事项
-/
def check_4c18786bd49a_8 : Rule := ⟨.encourage, "", none, "驻社区单位、其他法人为社区提供活动服务设施"⟩
theorem rule_4c18786bd49a_8 (e : Evidence) (c : Claim) :
    review check_4c18786bd49a_8 e c = .matchesText ↔ applies check_4c18786bd49a_8 e c :=
  matches_iff check_4c18786bd49a_8 e c
example : tests check_4c18786bd49a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十八条（节选）　鼓励支持社会组织、企业和其他各类公益组织为社区居民提供服务。
鼓励与支持事项
-/
def check_4c18786bd49a_28 : Rule := ⟨.both, "", none, "社会组织、企业和其他各类公益组织为社区居民提供服务"⟩
theorem rule_4c18786bd49a_28 (e : Evidence) (c : Claim) :
    review check_4c18786bd49a_28 e c = .matchesText ↔ applies check_4c18786bd49a_28 e c :=
  matches_iff check_4c18786bd49a_28 e c
example : tests check_4c18786bd49a_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三十二条（节选）　鼓励、支持依法登记的社会团体、社会服务机构以及基金会等社会组织在社区开展服务。
鼓励与支持事项
-/
def check_4c18786bd49a_32 : Rule := ⟨.both, "", none, "依法登记的社会团体、社会服务机构以及基金会等社会组织在社区开展服务"⟩
theorem rule_4c18786bd49a_32 (e : Evidence) (c : Claim) :
    review check_4c18786bd49a_32 e c = .matchesText ↔ applies check_4c18786bd49a_32 e c :=
  matches_iff check_4c18786bd49a_32 e c
example : tests check_4c18786bd49a_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
