import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老机构的管理，保障入住老年人和养老机构的合法权益，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》、《河北省养老服务条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_33cafc872240_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老机构的管理", ["保障入住老年人和养老机构的合法权益", "促进养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《河北省养老服务条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_33cafc872240_1 (e : Evidence) :
    review check_33cafc872240_1 e = .allSupported ↔ aligned check_33cafc872240_1 e :=
  allSupported_iff check_33cafc872240_1 e
example : tests check_33cafc872240_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第一条（节选）　为了保护和改善农村人居环境，推进宜居宜业和美乡村建设，贯彻实施乡村振兴战略，促进经济、社会、生态协调发展，根据《中华人民共和国乡村振兴促进法》、《河北省乡村环境保护和治理条例》、《河北省乡村振兴促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_863980df5f08_1 : Rule :=
  ⟨"保护和改善农村人居环境", "推进宜居宜业和美乡村建设", ["贯彻实施乡村振兴战略", "促进经济、社会、生态协调发展"], (some "根据《中华人民共和国乡村振兴促进法》、《河北省乡村环境保护和治理条例》、《河北省乡村振兴促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_863980df5f08_1 (e : Evidence) :
    review check_863980df5f08_1 e = .allSupported ↔ aligned check_863980df5f08_1 e :=
  allSupported_iff check_863980df5f08_1 e
example : tests check_863980df5f08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第一条（节选）　为了加强农村公路的建设、管理、养护和运营，全面推进乡村振兴战略实施，根据《中华人民共和国公路法》《公路安全保护条例》《河北省公路条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fee6be7c462_1 : Rule :=
  ⟨"加强农村公路的建设、管理、养护和运营", "全面推进乡村振兴战略实施", [], (some "根据《中华人民共和国公路法》《公路安全保护条例》《河北省公路条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3fee6be7c462_1 (e : Evidence) :
    review check_3fee6be7c462_1 e = .allSupported ↔ aligned check_3fee6be7c462_1 e :=
  allSupported_iff check_3fee6be7c462_1 e
example : tests check_3fee6be7c462_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e3cf3aa6b199_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_e3cf3aa6b199_1 (e : Evidence) :
    review check_e3cf3aa6b199_1 e = .allSupported ↔ aligned check_e3cf3aa6b199_1 e :=
  allSupported_iff check_e3cf3aa6b199_1 e
example : tests check_e3cf3aa6b199_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、和谐的城市环境，提高居民生活质量，根据《中华人民共和国行政处罚法》《城市市容和环境卫生管理条例》《河北省城市市容和环境卫生条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b42560fa6aa_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市环境", ["提高居民生活质量"], (some "根据《中华人民共和国行政处罚法》《城市市容和环境卫生管理条例》《河北省城市市容和环境卫生条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7b42560fa6aa_1 (e : Evidence) :
    review check_7b42560fa6aa_1 e = .allSupported ↔ aligned check_7b42560fa6aa_1 e :=
  allSupported_iff check_7b42560fa6aa_1 e
example : tests check_7b42560fa6aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第一条（节选）　为了弘扬志愿精神，保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务活动，发展志愿服务事业，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》《河北省志愿服务条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17ad3fe628fc_1 : Rule :=
  ⟨"弘扬志愿精神", "保障志愿者、志愿服务组织和志愿服务对象的合法权益", ["鼓励和规范志愿服务活动", "发展志愿服务事业", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》《河北省志愿服务条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_17ad3fe628fc_1 (e : Evidence) :
    review check_17ad3fe628fc_1 e = .allSupported ↔ aligned check_17ad3fe628fc_1 e :=
  allSupported_iff check_17ad3fe628fc_1 e
example : tests check_17ad3fe628fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第一条（节选）　为了加强快递市场监督管理，促进快递市场健康发展，保障快递服务质量和安全，维护用户、快递从业人员和经营快递业务企业的合法权益，根据《中华人民共和国邮政法》、《快递暂行条例》、《河北省邮政条例》等有关法律法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_f974640b952f_1 : Rule :=
  ⟨"加强快递市场监督管理", "促进快递市场健康发展", ["保障快递服务质量和安全", "维护用户、快递从业人员和经营快递业务企业的合法权益"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》、《河北省邮政条例》等有关法律法规的规定"), none⟩
theorem rule_f974640b952f_1 (e : Evidence) :
    review check_f974640b952f_1 e = .allSupported ↔ aligned check_f974640b952f_1 e :=
  allSupported_iff check_f974640b952f_1 e
example : tests check_f974640b952f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第一条（节选）　为了加强教育设施规划建设管理，促进全市教育事业优质均衡、高质量发展，根据《中华人民共和国教育法》、《河北省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e347f538f52d_1 : Rule :=
  ⟨"加强教育设施规划建设管理", "促进全市教育事业优质均衡、高质量发展", [], (some "根据《中华人民共和国教育法》、《河北省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e347f538f52d_1 (e : Evidence) :
    review check_e347f538f52d_1 e = .allSupported ↔ aligned check_e347f538f52d_1 e :=
  allSupported_iff check_e347f538f52d_1 e
example : tests check_e347f538f52d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬中华传统美德，提升公民道德素质和社会文明水平，推进城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0b9aacd1562_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬中华传统美德", ["提升公民道德素质和社会文明水平", "推进城乡文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f0b9aacd1562_1 (e : Evidence) :
    review check_f0b9aacd1562_1 e = .allSupported ↔ aligned check_f0b9aacd1562_1 e :=
  allSupported_iff check_f0b9aacd1562_1 e
example : tests check_f0b9aacd1562_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第一条（节选）　为了加强餐厨废弃物管理，促进餐厨废弃物资源化利用和无害化处理，保障食品安全和公众身体健康，根据《中华人民共和国固体废物污染环境防治法》、《河北省城市市容和环境卫生条例》、《河北省城乡生活垃圾分类管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3fdeebea18a_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "促进餐厨废弃物资源化利用和无害化处理", ["保障食品安全和公众身体健康"], (some "根据《中华人民共和国固体废物污染环境防治法》、《河北省城市市容和环境卫生条例》、《河北省城乡生活垃圾分类管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c3fdeebea18a_1 (e : Evidence) :
    review check_c3fdeebea18a_1 e = .allSupported ↔ aligned check_c3fdeebea18a_1 e :=
  allSupported_iff check_c3fdeebea18a_1 e
example : tests check_c3fdeebea18a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
