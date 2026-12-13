import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第一条（节选）　为了规范和加强专业技术人员继续教育工作，提高专业技术人员素质，促进经济、社会发展和科技进步，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2caf5d37421_1 : Rule :=
  ⟨"规范和加强专业技术人员继续教育工作", "提高专业技术人员素质", ["促进经济、社会发展和科技进步"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b2caf5d37421_1 (e : Evidence) :
    review check_b2caf5d37421_1 e = .allSupported ↔ aligned check_b2caf5d37421_1 e :=
  allSupported_iff check_b2caf5d37421_1 e
example : tests check_b2caf5d37421_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第一条（节选）　为了保护专利权人的合法权益，鼓励发明创造，促进专利运用，增强自主创新能力，培育发展新质生产力，推动经济社会高质量发展，根据《中华人民共和国专利法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0c05f06098e_1 : Rule :=
  ⟨"保护专利权人的合法权益", "鼓励发明创造", ["促进专利运用", "增强自主创新能力", "培育发展新质生产力", "推动经济社会高质量发展"], (some "根据《中华人民共和国专利法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e0c05f06098e_1 (e : Evidence) :
    review check_e0c05f06098e_1 e = .allSupported ↔ aligned check_e0c05f06098e_1 e :=
  allSupported_iff check_e0c05f06098e_1 e
example : tests check_e0c05f06098e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第一条（节选）　为了加强东平湖生态保护和修复，提高蓄水防洪能力，保障黄河防洪安全和南水北调供水调水安全，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_600ca6f4045e_1 : Rule :=
  ⟨"加强东平湖生态保护和修复", "提高蓄水防洪能力", ["保障黄河防洪安全和南水北调供水调水安全", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_600ca6f4045e_1 (e : Evidence) :
    review check_600ca6f4045e_1 e = .allSupported ↔ aligned check_600ca6f4045e_1 e :=
  allSupported_iff check_600ca6f4045e_1 e
example : tests check_600ca6f4045e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第一条（节选）　为了维护中小企业合法权益，保障中小企业公平参与市场竞争，发挥中小企业在扩大就业、科技创新、活跃市场等方面的重要作用，促进全省中小企业健康发展，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e5a65df1ffb_1 : Rule :=
  ⟨"维护中小企业合法权益", "保障中小企业公平参与市场竞争", ["发挥中小企业在扩大就业、科技创新、活跃市场等方面的重要作用", "促进全省中小企业健康发展"], (some "根据《中华人民共和国中小企业促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6e5a65df1ffb_1 (e : Evidence) :
    review check_6e5a65df1ffb_1 e = .allSupported ↔ aligned check_6e5a65df1ffb_1 e :=
  allSupported_iff check_6e5a65df1ffb_1 e
example : tests check_6e5a65df1ffb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第一条（节选）　为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，提高公民素质，根据《中华人民共和国义务教育法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98ff8c4e68c3_1 : Rule :=
  ⟨"保障适龄儿童、少年接受义务教育的权利", "保证义务教育的实施", ["提高公民素质"], (some "根据《中华人民共和国义务教育法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_98ff8c4e68c3_1 (e : Evidence) :
    review check_98ff8c4e68c3_1 e = .allSupported ↔ aligned check_98ff8c4e68c3_1 e :=
  allSupported_iff check_98ff8c4e68c3_1 e
example : tests check_98ff8c4e68c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第一条（节选）　为了保障和规范乡镇人民政府依法履行职责，提高公共服务和管理水平，推进基层治理体系和治理能力现代化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b1bbe0b176b_1 : Rule :=
  ⟨"保障和规范乡镇人民政府依法履行职责", "提高公共服务和管理水平", ["推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4b1bbe0b176b_1 (e : Evidence) :
    review check_4b1bbe0b176b_1 e = .allSupported ↔ aligned check_4b1bbe0b176b_1 e :=
  allSupported_iff check_4b1bbe0b176b_1 e
example : tests check_4b1bbe0b176b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第一条（节选）　为了规范人力资源市场活动，维护劳动者、用人单位和人力资源服务机构的合法权益，培育和发展人力资源市场，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5bceec54f28_1 : Rule :=
  ⟨"规范人力资源市场活动", "维护劳动者、用人单位和人力资源服务机构的合法权益", ["培育和发展人力资源市场"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f5bceec54f28_1 (e : Evidence) :
    review check_f5bceec54f28_1 e = .allSupported ↔ aligned check_f5bceec54f28_1 e :=
  allSupported_iff check_f5bceec54f28_1 e
example : tests check_f5bceec54f28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第一条（节选）　为了规范地方立法听证活动，推进科学立法、民主立法、依法立法，提高地方立法质量和效率，根据《中华人民共和国立法法》《山东省地方立法条例》的有关规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_a853768c455c_1 : Rule :=
  ⟨"规范地方立法听证活动", "推进科学立法、民主立法、依法立法", ["提高地方立法质量和效率"], (some "根据《中华人民共和国立法法》《山东省地方立法条例》的有关规定"), (some "结合本省实际")⟩
theorem rule_a853768c455c_1 (e : Evidence) :
    review check_a853768c455c_1 e = .allSupported ↔ aligned check_a853768c455c_1 e :=
  allSupported_iff check_a853768c455c_1 e
example : tests check_a853768c455c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常务委员会）组织制度建设，保证常务委员会组成人员依法履行职责，根据宪法和法律的有关规定，结合常务委员会工作实际，制定本守则。
并列立法目的与制定依据
-/
def check_5938445851bf_1 : Rule :=
  ⟨"加强省人民代表大会常务委员会（以下简称常务委员会）组织制度建设", "保证常务委员会组成人员依法履行职责", [], (some "根据宪法和法律的有关规定"), (some "结合常务委员会工作实际")⟩
theorem rule_5938445851bf_1 (e : Evidence) :
    review check_5938445851bf_1 e = .allSupported ↔ aligned check_5938445851bf_1 e :=
  allSupported_iff check_5938445851bf_1 e
example : tests check_5938445851bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第一条（节选）　为了保证省人民代表大会常务委员会（以下简称常务委员会）依法行使职权，提高议事质量和效率，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合常务委员会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_0328901fc30f_1 : Rule :=
  ⟨"保证省人民代表大会常务委员会（以下简称常务委员会）依法行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合常务委员会工作实际")⟩
theorem rule_0328901fc30f_1 (e : Evidence) :
    review check_0328901fc30f_1 e = .allSupported ↔ aligned check_0328901fc30f_1 e :=
  allSupported_iff check_0328901fc30f_1 e
example : tests check_0328901fc30f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第一条（节选）　为了坚持好、完善好、运行好人民代表大会制度，保障省人民代表大会依法行使职权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律的规定，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_54d1c01650ec_1 : Rule :=
  ⟨"坚持好、完善好、运行好人民代表大会制度", "保障省人民代表大会依法行使职权", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_54d1c01650ec_1 (e : Evidence) :
    review check_54d1c01650ec_1 e = .allSupported ↔ aligned check_54d1c01650ec_1 e :=
  allSupported_iff check_54d1c01650ec_1 e
example : tests check_54d1c01650ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第一条（节选）　为了规范企业国有资产监督管理，推动国有经济布局和结构的战略性调整，实现企业国有资产保值增值，巩固和发展国有经济，根据《中华人民共和国企业国有资产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4ffc7ba2a70_1 : Rule :=
  ⟨"规范企业国有资产监督管理", "推动国有经济布局和结构的战略性调整", ["实现企业国有资产保值增值", "巩固和发展国有经济"], (some "根据《中华人民共和国企业国有资产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d4ffc7ba2a70_1 (e : Evidence) :
    review check_d4ffc7ba2a70_1 e = .allSupported ↔ aligned check_d4ffc7ba2a70_1 e :=
  allSupported_iff check_d4ffc7ba2a70_1 e
example : tests check_d4ffc7ba2a70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第一条（节选）　为了促进企业技术改造，优化投资结构，推进供给侧结构性改革，加快新旧动能转换，推动山东制造强省建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5d6378a7c8d_1 : Rule :=
  ⟨"促进企业技术改造", "优化投资结构", ["推进供给侧结构性改革", "加快新旧动能转换", "推动山东制造强省建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c5d6378a7c8d_1 (e : Evidence) :
    review check_c5d6378a7c8d_1 e = .allSupported ↔ aligned check_c5d6378a7c8d_1 e :=
  allSupported_iff check_c5d6378a7c8d_1 e
example : tests check_c5d6378a7c8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第一条（节选）　为了保护企业合法权益，优化企业生产经营环境，促进经济社会发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_369c706ad985_1 : Rule :=
  ⟨"保护企业合法权益", "优化企业生产经营环境", ["促进经济社会发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_369c706ad985_1 (e : Evidence) :
    review check_369c706ad985_1 e = .allSupported ↔ aligned check_369c706ad985_1 e :=
  allSupported_iff check_369c706ad985_1 e
example : tests check_369c706ad985_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第一条（节选）　为了加强企业民主政治建设，保障职工的民主权利，维护职工的合法权益，促进企业健康发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcd91a0acfee_1 : Rule :=
  ⟨"加强企业民主政治建设", "保障职工的民主权利", ["维护职工的合法权益", "促进企业健康发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_fcd91a0acfee_1 (e : Evidence) :
    review check_fcd91a0acfee_1 e = .allSupported ↔ aligned check_fcd91a0acfee_1 e :=
  allSupported_iff check_fcd91a0acfee_1 e
example : tests check_fcd91a0acfee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第一条（节选）　为了持续优化营商环境，保护各类市场主体合法权益，激发市场活力，加快发展新质生产力，促进高质量发展，根据国务院《优化营商环境条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c39065599ce_1 : Rule :=
  ⟨"持续优化营商环境", "保护各类市场主体合法权益", ["激发市场活力", "加快发展新质生产力", "促进高质量发展"], (some "根据国务院《优化营商环境条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6c39065599ce_1 (e : Evidence) :
    review check_6c39065599ce_1 e = .allSupported ↔ aligned check_6c39065599ce_1 e :=
  allSupported_iff check_6c39065599ce_1 e
example : tests check_6c39065599ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第一条（节选）　为发展体育事业，增强人民体质，提高体育运动水平，促进社会主义物质文明、政治文明和精神文明建设，根据《中华人民共和国体育法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c17d88d1e05_1 : Rule :=
  ⟨"发展体育事业", "增强人民体质", ["提高体育运动水平", "促进社会主义物质文明、政治文明和精神文明建设"], (some "根据《中华人民共和国体育法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3c17d88d1e05_1 (e : Evidence) :
    review check_3c17d88d1e05_1 e = .allSupported ↔ aligned check_3c17d88d1e05_1 e :=
  allSupported_iff check_3c17d88d1e05_1 e
example : tests check_3c17d88d1e05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，加快实施创新驱动发展战略和新旧动能转换重大工程，推动经济社会发展，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e048484a5eee_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化活动", ["加快实施创新驱动发展战略和新旧动能转换重大工程", "推动经济社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e048484a5eee_1 (e : Evidence) :
    review check_e048484a5eee_1 e = .allSupported ↔ aligned check_e048484a5eee_1 e :=
  allSupported_iff check_e048484a5eee_1 e
example : tests check_e048484a5eee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第一条（节选）　为了加快信息化进程，规范信息化管理，促进经济发展和社会进步，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e32593167a61_1 : Rule :=
  ⟨"加快信息化进程", "规范信息化管理", ["促进经济发展和社会进步"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_e32593167a61_1 (e : Evidence) :
    review check_e32593167a61_1 e = .allSupported ↔ aligned check_e32593167a61_1 e :=
  allSupported_iff check_e32593167a61_1 e
example : tests check_e32593167a61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第一条（节选）　为了加快推进新型工业化，培育发展新质生产力，构建现代化产业体系，建设先进制造业强省，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2d56ebfc1c5_1 : Rule :=
  ⟨"加快推进新型工业化", "培育发展新质生产力", ["构建现代化产业体系", "建设先进制造业强省"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a2d56ebfc1c5_1 (e : Evidence) :
    review check_a2d56ebfc1c5_1 e = .allSupported ↔ aligned check_a2d56ebfc1c5_1 e :=
  allSupported_iff check_a2d56ebfc1c5_1 e
example : tests check_a2d56ebfc1c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第一条（节选）　为了实施全民健身和健康中国建设的国家战略，促进全民健身活动的开展，提高公民健康素养和健康水平，根据《中华人民共和国体育法》《全民健身条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e295a5e49ce0_1 : Rule :=
  ⟨"实施全民健身和健康中国建设的国家战略", "促进全民健身活动的开展", ["提高公民健康素养和健康水平"], (some "根据《中华人民共和国体育法》《全民健身条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e295a5e49ce0_1 (e : Evidence) :
    review check_e295a5e49ce0_1 e = .allSupported ↔ aligned check_e295a5e49ce0_1 e :=
  allSupported_iff check_e295a5e49ce0_1 e
example : tests check_e295a5e49ce0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第一条（节选）　为了加强公共法律服务体系建设，提升公共法律服务工作水平，满足人民群众日益增长的法律服务需求，推进全面依法治省进程，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff516fa19743_1 : Rule :=
  ⟨"加强公共法律服务体系建设", "提升公共法律服务工作水平", ["满足人民群众日益增长的法律服务需求", "推进全面依法治省进程"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ff516fa19743_1 (e : Evidence) :
    review check_ff516fa19743_1 e = .allSupported ↔ aligned check_ff516fa19743_1 e :=
  allSupported_iff check_ff516fa19743_1 e
example : tests check_ff516fa19743_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第一条（节选）　为了加强公路路政管理，保障公路完好、安全和畅通，根据《中华人民共和国公路法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2dc39b38b2df_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路完好、安全和畅通", [], (some "根据《中华人民共和国公路法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2dc39b38b2df_1 (e : Evidence) :
    review check_2dc39b38b2df_1 e = .allSupported ↔ aligned check_2dc39b38b2df_1 e :=
  allSupported_iff check_2dc39b38b2df_1 e
example : tests check_2dc39b38b2df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第一条（节选）　为了积极应对人口老龄化，健全养老服务体系，满足老年人多样化、多层次养老服务需求，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_04240c5e77a3_1 : Rule :=
  ⟨"积极应对人口老龄化", "健全养老服务体系", ["满足老年人多样化、多层次养老服务需求", "促进养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_04240c5e77a3_1 (e : Evidence) :
    review check_04240c5e77a3_1 e = .allSupported ↔ aligned check_04240c5e77a3_1 e :=
  allSupported_iff check_04240c5e77a3_1 e
example : tests check_04240c5e77a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，促进农业机械化，发展现代农业，建设社会主义新农村，根据《中华人民共和国农业机械化促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5717aae8232a_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "促进农业机械化", ["发展现代农业", "建设社会主义新农村"], (some "根据《中华人民共和国农业机械化促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5717aae8232a_1 (e : Evidence) :
    review check_5717aae8232a_1 e = .allSupported ↔ aligned check_5717aae8232a_1 e :=
  allSupported_iff check_5717aae8232a_1 e
example : tests check_5717aae8232a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第一条（节选）　为加强农业机械管理，建立健全农业机械社会化服务体系，保障农业机械生产者、销售者、使用者的合法权益，加快农业现代化步伐，促进农村经济发展，根据国家有关法律、法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_cac238dd912a_1 : Rule :=
  ⟨"加强农业机械管理", "建立健全农业机械社会化服务体系", ["保障农业机械生产者、销售者、使用者的合法权益", "加快农业现代化步伐", "促进农村经济发展"], (some "根据国家有关法律、法规"), (some "结合本省实际情况")⟩
theorem rule_cac238dd912a_1 (e : Evidence) :
    review check_cac238dd912a_1 e = .allSupported ↔ aligned check_cac238dd912a_1 e :=
  allSupported_iff check_cac238dd912a_1 e
example : tests check_cac238dd912a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济发展，根据《中华人民共和国农产品质量安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1aa2e44d4e4_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农产品质量安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f1aa2e44d4e4_1 (e : Evidence) :
    review check_f1aa2e44d4e4_1 e = .allSupported ↔ aligned check_f1aa2e44d4e4_1 e :=
  allSupported_iff check_f1aa2e44d4e4_1 e
example : tests check_f1aa2e44d4e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第一条（节选）　为了加强农村供水管理，保障农村用水安全，全面推进乡村振兴，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc4831d2befc_1 : Rule :=
  ⟨"加强农村供水管理", "保障农村用水安全", ["全面推进乡村振兴"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dc4831d2befc_1 (e : Evidence) :
    review check_dc4831d2befc_1 e = .allSupported ↔ aligned check_dc4831d2befc_1 e :=
  allSupported_iff check_dc4831d2befc_1 e
example : tests check_dc4831d2befc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第一条（节选）　为了加强农村公路的规划、建设、养护和管理，促进农村公路事业发展，服务乡村振兴战略实施，根据《中华人民共和国公路法》《农村公路条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8ff79c0c7bf_1 : Rule :=
  ⟨"加强农村公路的规划、建设、养护和管理", "促进农村公路事业发展", ["服务乡村振兴战略实施"], (some "根据《中华人民共和国公路法》《农村公路条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c8ff79c0c7bf_1 (e : Evidence) :
    review check_c8ff79c0c7bf_1 e = .allSupported ↔ aligned check_c8ff79c0c7bf_1 e :=
  allSupported_iff check_c8ff79c0c7bf_1 e
example : tests check_c8ff79c0c7bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第一条（节选）　为促进农村可再生能源的开发利用，改善农村生产条件，提高农村居民生活质量，保护生态环境，实现农业和农村经济可持续发展，根据《中华人民共和国可再生能源法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32692cda7987_1 : Rule :=
  ⟨"促进农村可再生能源的开发利用", "改善农村生产条件", ["提高农村居民生活质量", "保护生态环境", "实现农业和农村经济可持续发展"], (some "根据《中华人民共和国可再生能源法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_32692cda7987_1 (e : Evidence) :
    review check_32692cda7987_1 e = .allSupported ↔ aligned check_32692cda7987_1 e :=
  allSupported_iff check_32692cda7987_1 e
example : tests check_32692cda7987_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第一条（节选）　为加强对农村集体经济活动的审计监督，保证国家财务制度的贯彻实施，保护农村集体经济组织和农民的合法权益，促进农村经济的发展，根据国家有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7333a7e5c99c_1 : Rule :=
  ⟨"加强对农村集体经济活动的审计监督", "保证国家财务制度的贯彻实施", ["保护农村集体经济组织和农民的合法权益", "促进农村经济的发展"], (some "根据国家有关法律、法规"), (some "结合我省实际")⟩
theorem rule_7333a7e5c99c_1 (e : Evidence) :
    review check_7333a7e5c99c_1 e = .allSupported ↔ aligned check_7333a7e5c99c_1 e :=
  allSupported_iff check_7333a7e5c99c_1 e
example : tests check_7333a7e5c99c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第一条（节选）　为加强农村集体资产管理，保护集体资产所有者、经营者的合法权益，促进农村集体经济健康发展，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4b877a29718_1 : Rule :=
  ⟨"加强农村集体资产管理", "保护集体资产所有者、经营者的合法权益", ["促进农村集体经济健康发展"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_d4b877a29718_1 (e : Evidence) :
    review check_d4b877a29718_1 e = .allSupported ↔ aligned check_d4b877a29718_1 e :=
  allSupported_iff check_d4b877a29718_1 e
example : tests check_d4b877a29718_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第一条（节选）　为了完善劳动合同制度，明确劳动合同当事人的权利和义务，保护劳动者的合法权益，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动合同法》、《中华人民共和国劳动合同法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7912c8cb29ce_1 : Rule :=
  ⟨"完善劳动合同制度", "明确劳动合同当事人的权利和义务", ["保护劳动者的合法权益", "构建和发展和谐稳定的劳动关系"], (some "根据《中华人民共和国劳动合同法》、《中华人民共和国劳动合同法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7912c8cb29ce_1 (e : Evidence) :
    review check_7912c8cb29ce_1 e = .allSupported ↔ aligned check_7912c8cb29ce_1 e :=
  allSupported_iff check_7912c8cb29ce_1 e
example : tests check_7912c8cb29ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第一条（节选）　为了保护华侨的合法权益，发挥华侨在本省经济社会发展中的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd37acf5fbc1_1 : Rule :=
  ⟨"保护华侨的合法权益", "发挥华侨在本省经济社会发展中的作用", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bd37acf5fbc1_1 (e : Evidence) :
    review check_bd37acf5fbc1_1 e = .allSupported ↔ aligned check_bd37acf5fbc1_1 e :=
  allSupported_iff check_bd37acf5fbc1_1 e
example : tests check_bd37acf5fbc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第一条（节选）　为了加强南四湖生态保护，保障南水北调调水水质，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_00050e7e710a_1 : Rule :=
  ⟨"加强南四湖生态保护", "保障南水北调调水水质", ["推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_00050e7e710a_1 (e : Evidence) :
    review check_00050e7e710a_1 e = .allSupported ↔ aligned check_00050e7e710a_1 e :=
  allSupported_iff check_00050e7e710a_1 e
example : tests check_00050e7e710a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第一条（节选）　为了加强南水北调管理，推进现代水网体系建设，优化水资源配置，保障供用水安全，改善生态环境，促进经济和社会可持续发展，根据《中华人民共和国水法》、《南水北调工程供用水管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc34e37477a7_1 : Rule :=
  ⟨"加强南水北调管理", "推进现代水网体系建设", ["优化水资源配置", "保障供用水安全", "改善生态环境", "促进经济和社会可持续发展"], (some "根据《中华人民共和国水法》、《南水北调工程供用水管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fc34e37477a7_1 (e : Evidence) :
    review check_fc34e37477a7_1 e = .allSupported ↔ aligned check_fc34e37477a7_1 e :=
  allSupported_iff check_fc34e37477a7_1 e
example : tests check_fc34e37477a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第一条（节选）　为了加强基层民主政治建设，保障职工依法行使民主权利，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fedf9fe73e64_1 : Rule :=
  ⟨"加强基层民主政治建设", "保障职工依法行使民主权利", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fedf9fe73e64_1 (e : Evidence) :
    review check_fedf9fe73e64_1 e = .allSupported ↔ aligned check_fedf9fe73e64_1 e :=
  allSupported_iff check_fedf9fe73e64_1 e
example : tests check_fedf9fe73e64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与管理，继承和发展中华民族优秀历史文化，根据《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e7762a63ea7_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护与管理", "继承和发展中华民族优秀历史文化", [], (some "根据《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0e7762a63ea7_1 (e : Evidence) :
    review check_0e7762a63ea7_1 e = .allSupported ↔ aligned check_0e7762a63ea7_1 e :=
  allSupported_iff check_0e7762a63ea7_1 e
example : tests check_0e7762a63ea7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第一条（节选）　为加强口岸综合管理，协调各口岸单位的工作，确保口岸安全畅通，维护国家主权和利益，促进对外开放和经济发展，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9bad2dc8c42_1 : Rule :=
  ⟨"加强口岸综合管理", "协调各口岸单位的工作", ["确保口岸安全畅通", "维护国家主权和利益", "促进对外开放和经济发展"], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_f9bad2dc8c42_1 (e : Evidence) :
    review check_f9bad2dc8c42_1 e = .allSupported ↔ aligned check_f9bad2dc8c42_1 e :=
  allSupported_iff check_f9bad2dc8c42_1 e
example : tests check_f9bad2dc8c42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第一条（节选）　为了加强台儿庄古城保护管理，传承地方文化，弘扬民族精神，根据有关法律、行政法规，结合台儿庄古城实际，制定本条例。
并列立法目的与制定依据
-/
def check_8da92f8a6530_1 : Rule :=
  ⟨"加强台儿庄古城保护管理", "传承地方文化", ["弘扬民族精神"], (some "根据有关法律、行政法规"), (some "结合台儿庄古城实际")⟩
theorem rule_8da92f8a6530_1 (e : Evidence) :
    review check_8da92f8a6530_1 e = .allSupported ↔ aligned check_8da92f8a6530_1 e :=
  allSupported_iff check_8da92f8a6530_1 e
example : tests check_8da92f8a6530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第一条（节选）　为了保护和鼓励台湾同胞投资，推动本省与台湾地区经济社会融合发展，根据《中华人民共和国台湾同胞投资保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_78a160f67446_1 : Rule :=
  ⟨"保护和鼓励台湾同胞投资", "推动本省与台湾地区经济社会融合发展", [], (some "根据《中华人民共和国台湾同胞投资保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_78a160f67446_1 (e : Evidence) :
    review check_78a160f67446_1 e = .allSupported ↔ aligned check_78a160f67446_1 e :=
  allSupported_iff check_78a160f67446_1 e
example : tests check_78a160f67446_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第一条（节选）　为了规范司法鉴定活动，维护司法公正，保障当事人的合法权益，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_980f8451f170_1 : Rule :=
  ⟨"规范司法鉴定活动", "维护司法公正", ["保障当事人的合法权益"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_980f8451f170_1 (e : Evidence) :
    review check_980f8451f170_1 e = .allSupported ↔ aligned check_980f8451f170_1 e :=
  allSupported_iff check_980f8451f170_1 e
example : tests check_980f8451f170_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第一条（节选）　为了规范和加强规范性文件备案审查工作，保障宪法和法律实施，维护国家法制统一，根据宪法和《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e603cd6703c_1 : Rule :=
  ⟨"规范和加强规范性文件备案审查工作", "保障宪法和法律实施", ["维护国家法制统一"], (some "根据宪法和《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》有关规定"), (some "结合本省实际")⟩
theorem rule_3e603cd6703c_1 (e : Evidence) :
    review check_3e603cd6703c_1 e = .allSupported ↔ aligned check_3e603cd6703c_1 e :=
  allSupported_iff check_3e603cd6703c_1 e
example : tests check_3e603cd6703c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第一条（节选）　为了防治固体废物污染环境，节约和合理利用资源，保障公众健康，推动绿色低碳发展，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0655d78b77ae_1 : Rule :=
  ⟨"防治固体废物污染环境", "节约和合理利用资源", ["保障公众健康", "推动绿色低碳发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0655d78b77ae_1 (e : Evidence) :
    review check_0655d78b77ae_1 e = .allSupported ↔ aligned check_0655d78b77ae_1 e :=
  allSupported_iff check_0655d78b77ae_1 e
example : tests check_0655d78b77ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人的合法权益，根据《国有土地上房屋征收与补偿条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_344b89e5164a_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人的合法权益"], (some "根据《国有土地上房屋征收与补偿条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_344b89e5164a_1 (e : Evidence) :
    review check_344b89e5164a_1 e = .allSupported ↔ aligned check_344b89e5164a_1 e :=
  allSupported_iff check_344b89e5164a_1 e
example : tests check_344b89e5164a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第一条（节选）　为保护和扩大森林资源，促进国有林场的发展，提高森林的生态效益、社会效益和经济效益，根据《中华人民共和国森林法》等有关法律、法规，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_da28f18c756f_1 : Rule :=
  ⟨"保护和扩大森林资源", "促进国有林场的发展", ["提高森林的生态效益、社会效益和经济效益"], (some "根据《中华人民共和国森林法》等有关法律、法规"), (some "结合我省实际情况")⟩
theorem rule_da28f18c756f_1 (e : Evidence) :
    review check_da28f18c756f_1 e = .allSupported ↔ aligned check_da28f18c756f_1 e :=
  allSupported_iff check_da28f18c756f_1 e
example : tests check_da28f18c756f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第一条（节选）　为了规范土地整治活动，促进土地节约集约利用，统筹城乡经济社会发展，根据《中华人民共和国土地管理法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e93f5c3223c4_1 : Rule :=
  ⟨"规范土地整治活动", "促进土地节约集约利用", ["统筹城乡经济社会发展"], (some "根据《中华人民共和国土地管理法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e93f5c3223c4_1 (e : Evidence) :
    review check_e93f5c3223c4_1 e = .allSupported ↔ aligned check_e93f5c3223c4_1 e :=
  allSupported_iff check_e93f5c3223c4_1 e
example : tests check_e93f5c3223c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第一条（节选）　为了保护生态环境，防治土壤污染，推动土壤资源永续利用，保障公众健康，推进生态文明建设，促进绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bab600ae07f_1 : Rule :=
  ⟨"保护生态环境", "防治土壤污染", ["推动土壤资源永续利用", "保障公众健康", "推进生态文明建设", "促进绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3bab600ae07f_1 (e : Evidence) :
    review check_3bab600ae07f_1 e = .allSupported ↔ aligned check_3bab600ae07f_1 e :=
  allSupported_iff check_3bab600ae07f_1 e
example : tests check_3bab600ae07f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，推进法治山东建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a3ad8d73c99_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "推进法治山东建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本省实际")⟩
theorem rule_0a3ad8d73c99_1 (e : Evidence) :
    review check_0a3ad8d73c99_1 e = .allSupported ↔ aligned check_0a3ad8d73c99_1 e :=
  allSupported_iff check_0a3ad8d73c99_1 e
example : tests check_0a3ad8d73c99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第一条（节选）　为了充分发挥金融服务经济社会的作用，促进金融发展，维护金融稳定，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_071ecaa0feff_1 : Rule :=
  ⟨"充分发挥金融服务经济社会的作用", "促进金融发展", ["维护金融稳定"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_071ecaa0feff_1 (e : Evidence) :
    review check_071ecaa0feff_1 e = .allSupported ↔ aligned check_071ecaa0feff_1 e :=
  allSupported_iff check_071ecaa0feff_1 e
example : tests check_071ecaa0feff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第一条（节选）　为了科学合理地制定城乡规划，加强城乡规划管理，保障城乡规划的实施，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7633544400d9_1 : Rule :=
  ⟨"科学合理地制定城乡规划", "加强城乡规划管理", ["保障城乡规划的实施", "统筹城乡空间布局", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7633544400d9_1 (e : Evidence) :
    review check_7633544400d9_1 e = .allSupported ↔ aligned check_7633544400d9_1 e :=
  allSupported_iff check_7633544400d9_1 e
example : tests check_7633544400d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第一条（节选）　为了加强城市建设管理，增强和完善城市功能，提高城市居民的生活环境质量，促进城市经济和社会各项事业的发展，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64e2ab4459f9_1 : Rule :=
  ⟨"加强城市建设管理", "增强和完善城市功能", ["提高城市居民的生活环境质量", "促进城市经济和社会各项事业的发展"], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_64e2ab4459f9_1 (e : Evidence) :
    review check_64e2ab4459f9_1 e = .allSupported ↔ aligned check_64e2ab4459f9_1 e :=
  allSupported_iff check_64e2ab4459f9_1 e
example : tests check_64e2ab4459f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a96df763123_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3a96df763123_1 (e : Evidence) :
    review check_3a96df763123_1 e = .allSupported ↔ aligned check_3a96df763123_1 e :=
  allSupported_iff check_3a96df763123_1 e
example : tests check_3a96df763123_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a21d4f72ac0_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a21d4f72ac0_1 (e : Evidence) :
    review check_4a21d4f72ac0_1 e = .allSupported ↔ aligned check_4a21d4f72ac0_1 e :=
  allSupported_iff check_4a21d4f72ac0_1 e
example : tests check_4a21d4f72ac0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第一条（节选）　为了促进和规范学前教育普及普惠安全优质发展，维护学龄前儿童、保育教育人员和学前教育机构的合法权益，提高民生保障水平，根据《中华人民共和国教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1aa457435d95_1 : Rule :=
  ⟨"促进和规范学前教育普及普惠安全优质发展", "维护学龄前儿童、保育教育人员和学前教育机构的合法权益", ["提高民生保障水平"], (some "根据《中华人民共和国教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1aa457435d95_1 (e : Evidence) :
    review check_1aa457435d95_1 e = .allSupported ↔ aligned check_1aa457435d95_1 e :=
  allSupported_iff check_1aa457435d95_1 e
example : tests check_1aa457435d95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2944509df6c_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f2944509df6c_1 (e : Evidence) :
    review check_f2944509df6c_1 e = .allSupported ↔ aligned check_f2944509df6c_1 e :=
  allSupported_iff check_f2944509df6c_1 e
example : tests check_f2944509df6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c497a7af6eb_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7c497a7af6eb_1 (e : Evidence) :
    review check_7c497a7af6eb_1 e = .allSupported ↔ aligned check_7c497a7af6eb_1 e :=
  allSupported_iff check_7c497a7af6eb_1 e
example : tests check_7c497a7af6eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第一条（节选）　为了保障工会依法行使权利和履行义务，维护职工合法权益，发挥工会在新时代社会主义现代化强省建设中的作用，根据《中华人民共和国工会法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_b99f33e7e036_1 : Rule :=
  ⟨"保障工会依法行使权利和履行义务", "维护职工合法权益", ["发挥工会在新时代社会主义现代化强省建设中的作用"], (some "根据《中华人民共和国工会法》"), (some "结合本省实际")⟩
theorem rule_b99f33e7e036_1 (e : Evidence) :
    review check_b99f33e7e036_1 e = .allSupported ↔ aligned check_b99f33e7e036_1 e :=
  allSupported_iff check_b99f33e7e036_1 e
example : tests check_b99f33e7e036_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第一条（节选）　为了保障教师的合法权益，加强教师队伍建设，促进社会主义教育事业的发展，根据《中华人民共和国教师法》（以下简称《教师法》），结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_cf515eb8c550_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进社会主义教育事业的发展"], (some "根据《中华人民共和国教师法》（以下简称《教师法》）"), (some "结合本省实际情况")⟩
theorem rule_cf515eb8c550_1 (e : Evidence) :
    review check_cf515eb8c550_1 e = .allSupported ↔ aligned check_cf515eb8c550_1 e :=
  allSupported_iff check_cf515eb8c550_1 e
example : tests check_cf515eb8c550_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第一条（节选）　为保障矿山生产安全，防止矿山事故，保护矿山职工人身安全，促进采矿业的发展，根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）的规定，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_79f283f17670_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工人身安全", "促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）的规定"), (some "结合本省实际情况")⟩
theorem rule_79f283f17670_1 (e : Evidence) :
    review check_79f283f17670_1 e = .allSupported ↔ aligned check_79f283f17670_1 e :=
  allSupported_iff check_79f283f17670_1 e
example : tests check_79f283f17670_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第一条（节选）　为了加强审计监督，维护财政经济秩序和社会公共利益，提高政府绩效管理水平，完善监督制约机制，促进廉政建设，保障经济和社会健康发展，根据《中华人民共和国审计法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a35c85e95ada_1 : Rule :=
  ⟨"加强审计监督", "维护财政经济秩序和社会公共利益", ["提高政府绩效管理水平", "完善监督制约机制", "促进廉政建设", "保障经济和社会健康发展"], (some "根据《中华人民共和国审计法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a35c85e95ada_1 (e : Evidence) :
    review check_a35c85e95ada_1 e = .allSupported ↔ aligned check_a35c85e95ada_1 e :=
  allSupported_iff check_a35c85e95ada_1 e
example : tests check_a35c85e95ada_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第一条（节选）　为了促进就业，推进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b44000a27e24_1 : Rule :=
  ⟨"促进就业", "推进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_b44000a27e24_1 (e : Evidence) :
    review check_b44000a27e24_1 e = .allSupported ↔ aligned check_b44000a27e24_1 e :=
  allSupported_iff check_b44000a27e24_1 e
example : tests check_b44000a27e24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d6846166020_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6d6846166020_1 (e : Evidence) :
    review check_6d6846166020_1 e = .allSupported ↔ aligned check_6d6846166020_1 e :=
  allSupported_iff check_6d6846166020_1 e
example : tests check_6d6846166020_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第一条（节选）　为了加强建设工程勘察设计管理，规范建设工程勘察设计市场秩序，保证建设工程质量，保护人民生命和财产安全，促进资源节约和环境保护，根据《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1f0a083c243_1 : Rule :=
  ⟨"加强建设工程勘察设计管理", "规范建设工程勘察设计市场秩序", ["保证建设工程质量", "保护人民生命和财产安全", "促进资源节约和环境保护"], (some "根据《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a1f0a083c243_1 (e : Evidence) :
    review check_a1f0a083c243_1 e = .allSupported ↔ aligned check_a1f0a083c243_1 e :=
  allSupported_iff check_a1f0a083c243_1 e
example : tests check_a1f0a083c243_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第一条（节选）　为了推动开发区高质量发展，发挥开发区经济建设主阵地和在改革开放、科技创新中的引领作用，加快发展新质生产力，提升全省经济社会发展水平，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_18d6218f977b_1 : Rule :=
  ⟨"推动开发区高质量发展", "发挥开发区经济建设主阵地和在改革开放、科技创新中的引领作用", ["加快发展新质生产力", "提升全省经济社会发展水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_18d6218f977b_1 (e : Evidence) :
    review check_18d6218f977b_1 e = .allSupported ↔ aligned check_18d6218f977b_1 e :=
  allSupported_iff check_18d6218f977b_1 e
example : tests check_18d6218f977b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc1e5508ad48_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bc1e5508ad48_1 (e : Evidence) :
    review check_bc1e5508ad48_1 e = .allSupported ↔ aligned check_bc1e5508ad48_1 e :=
  allSupported_iff check_bc1e5508ad48_1 e
example : tests check_bc1e5508ad48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第一条（节选）　为了规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，促进慈善事业健康发展和社会进步，完善共建共治共享的社会治理制度，根据《中华人民共和国慈善法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f75e283cdf8_1 : Rule :=
  ⟨"规范慈善活动", "保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益", ["促进慈善事业健康发展和社会进步", "完善共建共治共享的社会治理制度"], (some "根据《中华人民共和国慈善法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5f75e283cdf8_1 (e : Evidence) :
    review check_5f75e283cdf8_1 e = .allSupported ↔ aligned check_5f75e283cdf8_1 e :=
  allSupported_iff check_5f75e283cdf8_1 e
example : tests check_5f75e283cdf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第一条（节选）　为了加强教育督导工作，保障教育法律、法规、规章的实施和教育目标的实现，根据《中华人民共和国教育法》《教育督导条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f565d27448f3_1 : Rule :=
  ⟨"加强教育督导工作", "保障教育法律、法规、规章的实施和教育目标的实现", [], (some "根据《中华人民共和国教育法》《教育督导条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f565d27448f3_1 (e : Evidence) :
    review check_f565d27448f3_1 e = .allSupported ↔ aligned check_f565d27448f3_1 e :=
  allSupported_iff check_f565d27448f3_1 e
example : tests check_f565d27448f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第一条（节选）　为了促进数字经济健康有序发展，推动实体经济与数字经济深度融合，培育新质生产力，构建现代化产业体系，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_81e5af9cff7a_1 : Rule :=
  ⟨"促进数字经济健康有序发展", "推动实体经济与数字经济深度融合", ["培育新质生产力", "构建现代化产业体系", "促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_81e5af9cff7a_1 (e : Evidence) :
    review check_81e5af9cff7a_1 e = .allSupported ↔ aligned check_81e5af9cff7a_1 e :=
  allSupported_iff check_81e5af9cff7a_1 e
example : tests check_81e5af9cff7a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第一条（节选）　为了加强对文物的保护，传承中华民族优秀历史文化遗产，增强历史自觉、坚定文化自信，根据《中华人民共和国文物保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf4fbe9dcf81_1 : Rule :=
  ⟨"加强对文物的保护", "传承中华民族优秀历史文化遗产", ["增强历史自觉、坚定文化自信"], (some "根据《中华人民共和国文物保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bf4fbe9dcf81_1 (e : Evidence) :
    review check_bf4fbe9dcf81_1 e = .allSupported ↔ aligned check_bf4fbe9dcf81_1 e :=
  allSupported_iff check_bf4fbe9dcf81_1 e
example : tests check_bf4fbe9dcf81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第一条（节选）　为了促进和保障新旧动能转换，推动经济发展质量变革、效率变革、动力变革，构建现代化经济体系，实现高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1de61ddd5cf9_1 : Rule :=
  ⟨"促进和保障新旧动能转换", "推动经济发展质量变革、效率变革、动力变革", ["构建现代化经济体系", "实现高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1de61ddd5cf9_1 (e : Evidence) :
    review check_1de61ddd5cf9_1 e = .allSupported ↔ aligned check_1de61ddd5cf9_1 e :=
  allSupported_iff check_1de61ddd5cf9_1 e
example : tests check_1de61ddd5cf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_09bd5585ebde_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_09bd5585ebde_1 (e : Evidence) :
    review check_09bd5585ebde_1 e = .allSupported ↔ aligned check_09bd5585ebde_1 e :=
  allSupported_iff check_09bd5585ebde_1 e
example : tests check_09bd5585ebde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效开发和科学利用无线电频谱资源，服务经济和社会发展，保障国家安全和人民群众生命财产安全，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64bbfdf49564_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效开发和科学利用无线电频谱资源", "服务经济和社会发展", "保障国家安全和人民群众生命财产安全"], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_64bbfdf49564_1 (e : Evidence) :
    review check_64bbfdf49564_1 e = .allSupported ↔ aligned check_64bbfdf49564_1 e :=
  allSupported_iff check_64bbfdf49564_1 e
example : tests check_64bbfdf49564_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第一条（节选）　为了防治机动车排气污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8020718a9deb_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8020718a9deb_1 (e : Evidence) :
    review check_8020718a9deb_1 e = .allSupported ↔ aligned check_8020718a9deb_1 e :=
  allSupported_iff check_8020718a9deb_1 e
example : tests check_8020718a9deb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第一条（节选）　为了规范村务公开工作，保障村民依法行使对村务进行民主监督的权利，完善村民自治制度，促进民主管理，推动实施乡村振兴战略，根据《中华人民共和国村民委员会组织法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73c4da83116c_1 : Rule :=
  ⟨"规范村务公开工作", "保障村民依法行使对村务进行民主监督的权利", ["完善村民自治制度", "促进民主管理", "推动实施乡村振兴战略"], (some "根据《中华人民共和国村民委员会组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_73c4da83116c_1 (e : Evidence) :
    review check_73c4da83116c_1 e = .allSupported ↔ aligned check_73c4da83116c_1 e :=
  allSupported_iff check_73c4da83116c_1 e
example : tests check_73c4da83116c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学技术进步，保障人身健康和生命财产安全，维护国家安全、生态环境安全，提高经济社会发展水平，根据《中华人民共和国标准化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a2c971c9263_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科学技术进步", "保障人身健康和生命财产安全", "维护国家安全、生态环境安全", "提高经济社会发展水平"], (some "根据《中华人民共和国标准化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9a2c971c9263_1 (e : Evidence) :
    review check_9a2c971c9263_1 e = .allSupported ↔ aligned check_9a2c971c9263_1 e :=
  allSupported_iff check_9a2c971c9263_1 e
example : tests check_9a2c971c9263_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，更好发挥民营经济在新时代社会主义现代化强省建设中的重要作用，根据《中华人民共和国民营经济促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_84990a8038d7_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["促进民营经济健康发展和民营经济人士健康成长", "更好发挥民营经济在新时代社会主义现代化强省建设中的重要作用"], (some "根据《中华人民共和国民营经济促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_84990a8038d7_1 (e : Evidence) :
    review check_84990a8038d7_1 e = .allSupported ↔ aligned check_84990a8038d7_1 e :=
  allSupported_iff check_84990a8038d7_1 e
example : tests check_84990a8038d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第一条（节选）　为了科学保护和合理开发利用气候资源，服务本省黄河流域生态保护和高质量发展、绿色低碳高质量发展以及农业强省、海洋强省建设，根据《中华人民共和国生态环境法典》《中华人民共和国气象法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4432ed75afa_1 : Rule :=
  ⟨"科学保护和合理开发利用气候资源", "服务本省黄河流域生态保护和高质量发展、绿色低碳高质量发展以及农业强省、海洋强省建设", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国气象法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a4432ed75afa_1 (e : Evidence) :
    review check_a4432ed75afa_1 e = .allSupported ↔ aligned check_a4432ed75afa_1 e :=
  allSupported_iff check_a4432ed75afa_1 e
example : tests check_a4432ed75afa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第一条（节选）　为了防御气象灾害，保障人民生命和财产安全，促进经济和社会发展，根据《中华人民共和国气象法》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_be091daf549b_1 : Rule :=
  ⟨"防御气象灾害", "保障人民生命和财产安全", ["促进经济和社会发展"], (some "根据《中华人民共和国气象法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_be091daf549b_1 (e : Evidence) :
    review check_be091daf549b_1 e = .allSupported ↔ aligned check_be091daf549b_1 e :=
  allSupported_iff check_be091daf549b_1 e
example : tests check_be091daf549b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第一条（节选）　为了保护气象设施和气象探测环境，确保气象探测信息的代表性、准确性、连续性和可比较性，提高气象监测、预报水平，根据《中华人民共和国气象法》、国务院《气象设施和气象探测环境保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccd185ade6df_1 : Rule :=
  ⟨"保护气象设施和气象探测环境", "确保气象探测信息的代表性、准确性、连续性和可比较性", ["提高气象监测、预报水平"], (some "根据《中华人民共和国气象法》、国务院《气象设施和气象探测环境保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ccd185ade6df_1 (e : Evidence) :
    review check_ccd185ade6df_1 e = .allSupported ↔ aligned check_ccd185ade6df_1 e :=
  allSupported_iff check_ccd185ade6df_1 e
example : tests check_ccd185ade6df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第一条（节选）　为了保护和改善生态环境，防治水污染，保障水生态安全，维护公众健康，推进生态文明建设，推动绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8979e7549857_1 : Rule :=
  ⟨"保护和改善生态环境", "防治水污染", ["保障水生态安全", "维护公众健康", "推进生态文明建设", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8979e7549857_1 (e : Evidence) :
    review check_8979e7549857_1 e = .allSupported ↔ aligned check_8979e7549857_1 e :=
  allSupported_iff check_8979e7549857_1 e
example : tests check_8979e7549857_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，促进水生态文明建设，推动经济社会可持续发展，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2914e3a6f34_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "促进水生态文明建设", ["推动经济社会可持续发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c2914e3a6f34_1 (e : Evidence) :
    review check_c2914e3a6f34_1 e = .allSupported ↔ aligned check_c2914e3a6f34_1 e :=
  allSupported_iff check_c2914e3a6f34_1 e
example : tests check_c2914e3a6f34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第一条（节选）　为了维护水路交通秩序，保障水路交通安全，促进水路交通事业发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_be691cf34257_1 : Rule :=
  ⟨"维护水路交通秩序", "保障水路交通安全", ["促进水路交通事业发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_be691cf34257_1 (e : Evidence) :
    review check_be691cf34257_1 e = .allSupported ↔ aligned check_be691cf34257_1 e :=
  allSupported_iff check_be691cf34257_1 e
example : tests check_be691cf34257_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第一条（节选）　为了加强货物运输车辆超限超载治理，保障公路完好、安全和畅通，预防和减少交通事故，保护人民群众生命财产安全，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_766ff4c17d8e_1 : Rule :=
  ⟨"加强货物运输车辆超限超载治理", "保障公路完好、安全和畅通", ["预防和减少交通事故", "保护人民群众生命财产安全"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_766ff4c17d8e_1 (e : Evidence) :
    review check_766ff4c17d8e_1 e = .allSupported ↔ aligned check_766ff4c17d8e_1 e :=
  allSupported_iff check_766ff4c17d8e_1 e
example : tests check_766ff4c17d8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第一条（节选）　为了促进和规范法律援助工作，保障经济困难的公民获得必要的法律服务，根据国务院《法律援助条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5df19917c446_1 : Rule :=
  ⟨"促进和规范法律援助工作", "保障经济困难的公民获得必要的法律服务", [], (some "根据国务院《法律援助条例》"), (some "结合本省实际")⟩
theorem rule_5df19917c446_1 (e : Evidence) :
    review check_5df19917c446_1 e = .allSupported ↔ aligned check_5df19917c446_1 e :=
  allSupported_iff check_5df19917c446_1 e
example : tests check_5df19917c446_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第一条（节选）　为了加强法治宣传教育，增强全民法治观念，提高全社会依法治理水平，推进法治山东建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a81bc7ce7e2_1 : Rule :=
  ⟨"加强法治宣传教育", "增强全民法治观念", ["提高全社会依法治理水平", "推进法治山东建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a81bc7ce7e2_1 (e : Evidence) :
    review check_4a81bc7ce7e2_1 e = .allSupported ↔ aligned check_4a81bc7ce7e2_1 e :=
  allSupported_iff check_4a81bc7ce7e2_1 e
example : tests check_4a81bc7ce7e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第一条（节选）　为了促进海上牧场建设，加强海洋渔业资源保护、开发和合理利用，推动海洋经济高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_76ff1c197754_1 : Rule :=
  ⟨"促进海上牧场建设", "加强海洋渔业资源保护、开发和合理利用", ["推动海洋经济高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_76ff1c197754_1 (e : Evidence) :
    review check_76ff1c197754_1 e = .allSupported ↔ aligned check_76ff1c197754_1 e :=
  allSupported_iff check_76ff1c197754_1 e
example : tests check_76ff1c197754_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第一条（节选）　为了加强海域使用管理，维护海域使用权人的合法权益，促进海域的合理开发和可持续利用，根据《中华人民共和国海域使用管理法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_26f07fd0c6c7_1 : Rule :=
  ⟨"加强海域使用管理", "维护海域使用权人的合法权益", ["促进海域的合理开发和可持续利用"], (some "根据《中华人民共和国海域使用管理法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_26f07fd0c6c7_1 (e : Evidence) :
    review check_26f07fd0c6c7_1 e = .allSupported ↔ aligned check_26f07fd0c6c7_1 e :=
  allSupported_iff check_26f07fd0c6c7_1 e
example : tests check_26f07fd0c6c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ff885f9e29d_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4ff885f9e29d_1 (e : Evidence) :
    review check_4ff885f9e29d_1 e = .allSupported ↔ aligned check_4ff885f9e29d_1 e :=
  allSupported_iff check_4ff885f9e29d_1 e
example : tests check_4ff885f9e29d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca9dd422bfcd_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ca9dd422bfcd_1 (e : Evidence) :
    review check_ca9dd422bfcd_1 e = .allSupported ↔ aligned check_ca9dd422bfcd_1 e :=
  allSupported_iff check_ca9dd422bfcd_1 e
example : tests check_ca9dd422bfcd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第一条（节选）　为了加强湖泊保护，维护湖泊功能，改善湖泊生态环境，合理利用湖泊资源，促进经济社会可持续发展，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b88a6d440bb4_1 : Rule :=
  ⟨"加强湖泊保护", "维护湖泊功能", ["改善湖泊生态环境", "合理利用湖泊资源", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b88a6d440bb4_1 (e : Evidence) :
    review check_b88a6d440bb4_1 e = .allSupported ↔ aligned check_b88a6d440bb4_1 e :=
  allSupported_iff check_b88a6d440bb4_1 e
example : tests check_b88a6d440bb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第一条（节选）　为了加强城乡燃气管理，保障人民生命财产安全和社会公共安全，维护燃气用户和燃气经营企业的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed4cfe40233d_1 : Rule :=
  ⟨"加强城乡燃气管理", "保障人民生命财产安全和社会公共安全", ["维护燃气用户和燃气经营企业的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ed4cfe40233d_1 (e : Evidence) :
    review check_ed4cfe40233d_1 e = .allSupported ↔ aligned check_ed4cfe40233d_1 e :=
  allSupported_iff check_ed4cfe40233d_1 e
example : tests check_ed4cfe40233d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第一条（节选）　为加强爱国卫生工作，提高社会卫生水平，促进经济和社会发展，根据国家有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed99be269c28_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高社会卫生水平", ["促进经济和社会发展"], (some "根据国家有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_ed99be269c28_1 (e : Evidence) :
    review check_ed99be269c28_1 e = .allSupported ↔ aligned check_ed99be269c28_1 e :=
  allSupported_iff check_ed99be269c28_1 e
example : tests check_ed99be269c28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务企业和其他管理人的合法权益，改善人民群众的居住和工作环境，促进和谐宜居社区建设，根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a45af942e52_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务企业和其他管理人的合法权益", ["改善人民群众的居住和工作环境", "促进和谐宜居社区建设"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a45af942e52_1 (e : Evidence) :
    review check_4a45af942e52_1 e = .allSupported ↔ aligned check_4a45af942e52_1 e :=
  allSupported_iff check_4a45af942e52_1 e
example : tests check_4a45af942e52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第一条（节选）　为了保障有特殊教育需要的儿童、青少年享有平等接受教育的权利，促进特殊教育高质量发展，根据《中华人民共和国教育法》《残疾人教育条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8055cd1bac91_1 : Rule :=
  ⟨"保障有特殊教育需要的儿童、青少年享有平等接受教育的权利", "促进特殊教育高质量发展", [], (some "根据《中华人民共和国教育法》《残疾人教育条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8055cd1bac91_1 (e : Evidence) :
    review check_8055cd1bac91_1 e = .allSupported ↔ aligned check_8055cd1bac91_1 e :=
  allSupported_iff check_8055cd1bac91_1 e
example : tests check_8055cd1bac91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第一条（节选）　为了加强生活垃圾管理，改善人居环境，保障公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_199caf521fb5_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善人居环境", ["保障公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_199caf521fb5_1 (e : Evidence) :
    review check_199caf521fb5_1 e = .allSupported ↔ aligned check_199caf521fb5_1 e :=
  allSupported_iff check_199caf521fb5_1 e
example : tests check_199caf521fb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第一条（节选）　为了保护电力设施和电能，规范供用电秩序，保障电力生产和建设的正常进行，维护公共安全和公共利益，根据《中华人民共和国电力法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb386d22c9e8_1 : Rule :=
  ⟨"保护电力设施和电能", "规范供用电秩序", ["保障电力生产和建设的正常进行", "维护公共安全和公共利益"], (some "根据《中华人民共和国电力法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eb386d22c9e8_1 (e : Evidence) :
    review check_eb386d22c9e8_1 e = .allSupported ↔ aligned check_eb386d22c9e8_1 e :=
  allSupported_iff check_eb386d22c9e8_1 e
example : tests check_eb386d22c9e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第一条（节选）　为了加强知识产权保护，促进创新发展，推动知识产权强省建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7e696fad17c_1 : Rule :=
  ⟨"加强知识产权保护", "促进创新发展", ["推动知识产权强省建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b7e696fad17c_1 (e : Evidence) :
    review check_b7e696fad17c_1 e = .allSupported ↔ aligned check_b7e696fad17c_1 e :=
  allSupported_iff check_b7e696fad17c_1 e
example : tests check_b7e696fad17c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第一条（节选）　为了保护石油、天然气管道，保障石油、天然气输送安全，维护能源安全和公共安全，根据《中华人民共和国石油天然气管道保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8adb0b432aa_1 : Rule :=
  ⟨"保护石油、天然气管道", "保障石油、天然气输送安全", ["维护能源安全和公共安全"], (some "根据《中华人民共和国石油天然气管道保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f8adb0b432aa_1 (e : Evidence) :
    review check_f8adb0b432aa_1 e = .allSupported ↔ aligned check_f8adb0b432aa_1 e :=
  allSupported_iff check_f8adb0b432aa_1 e
example : tests check_f8adb0b432aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第一条（节选）　为了加强社会科学普及工作，提高公民社会科学和思想道德素质，促进经济社会和人的全面发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_43925676c8d7_1 : Rule :=
  ⟨"加强社会科学普及工作", "提高公民社会科学和思想道德素质", ["促进经济社会和人的全面发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_43925676c8d7_1 (e : Evidence) :
    review check_43925676c8d7_1 e = .allSupported ↔ aligned check_43925676c8d7_1 e :=
  allSupported_iff check_43925676c8d7_1 e
example : tests check_43925676c8d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第一条（节选）　为了规范和保障社区矫正工作，提高教育矫正质量和效果，预防和减少犯罪，维护社会和谐稳定，根据《中华人民共和国社区矫正法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_510e976a94a3_1 : Rule :=
  ⟨"规范和保障社区矫正工作", "提高教育矫正质量和效果", ["预防和减少犯罪", "维护社会和谐稳定"], (some "根据《中华人民共和国社区矫正法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_510e976a94a3_1 (e : Evidence) :
    review check_510e976a94a3_1 e = .allSupported ↔ aligned check_510e976a94a3_1 e :=
  allSupported_iff check_510e976a94a3_1 e
example : tests check_510e976a94a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第一条（节选）　为了保障科学技术协会依法开展活动，发挥科学技术工作者的作用，引导科学技术工作者践行社会主义核心价值观，促进科技自立自强，推动高质量发展和现代化强省建设，根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cdb8732df41e_1 : Rule :=
  ⟨"保障科学技术协会依法开展活动", "发挥科学技术工作者的作用", ["引导科学技术工作者践行社会主义核心价值观", "促进科技自立自强", "推动高质量发展和现代化强省建设"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cdb8732df41e_1 (e : Evidence) :
    review check_cdb8732df41e_1 e = .allSupported ↔ aligned check_cdb8732df41e_1 e :=
  allSupported_iff check_cdb8732df41e_1 e
example : tests check_cdb8732df41e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第一条（节选）　为了实施科教兴鲁战略和可持续发展战略，加强科学技术普及（以下称科普）工作，提高公民的科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_26cb8dfb4534_1 : Rule :=
  ⟨"实施科教兴鲁战略和可持续发展战略", "加强科学技术普及（以下称科普）工作", ["提高公民的科学文化素质", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》"), (some "结合本省实际")⟩
theorem rule_26cb8dfb4534_1 (e : Evidence) :
    review check_26cb8dfb4534_1 e = .allSupported ↔ aligned check_26cb8dfb4534_1 e :=
  allSupported_iff check_26cb8dfb4534_1 e
example : tests check_26cb8dfb4534_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第一条（节选）　为了全面促进科学技术进步，加快发展新质生产力，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，推动科技创新支撑和引领经济社会发展，推进新时代社会主义现代化强省建设，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b91f803c4ce_1 : Rule :=
  ⟨"全面促进科学技术进步", "加快发展新质生产力", ["发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", "推动科技创新支撑和引领经济社会发展", "推进新时代社会主义现代化强省建设"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4b91f803c4ce_1 (e : Evidence) :
    review check_4b91f803c4ce_1 e = .allSupported ↔ aligned check_4b91f803c4ce_1 e :=
  allSupported_iff check_4b91f803c4ce_1 e
example : tests check_4b91f803c4ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第一条（节选）　为了加强税收征收管理，保护纳税人的合法权益，发挥税收在国家治理中的基础性、支柱性、保障性作用，推动高质量发展，根据《中华人民共和国税收征收管理法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9dc624140249_1 : Rule :=
  ⟨"加强税收征收管理", "保护纳税人的合法权益", ["发挥税收在国家治理中的基础性、支柱性、保障性作用", "推动高质量发展"], (some "根据《中华人民共和国税收征收管理法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9dc624140249_1 (e : Evidence) :
    review check_9dc624140249_1 e = .allSupported ↔ aligned check_9dc624140249_1 e :=
  allSupported_iff check_9dc624140249_1 e
example : tests check_9dc624140249_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第一条（节选）　为了统筹发展和安全，加强突发事件应急保障工作，提高应急保障能力和水平，保障人民生命财产安全和社会稳定，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3e14f148fa0_1 : Rule :=
  ⟨"统筹发展和安全", "加强突发事件应急保障工作", ["提高应急保障能力和水平", "保障人民生命财产安全和社会稳定"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b3e14f148fa0_1 (e : Evidence) :
    review check_b3e14f148fa0_1 e = .allSupported ↔ aligned check_b3e14f148fa0_1 e :=
  allSupported_iff check_b3e14f148fa0_1 e
example : tests check_b3e14f148fa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第一条（节选）　为了保障粮食有效供给，确保粮食安全，提高防范和抵御粮食安全风险能力，维护经济社会稳定，根据《中华人民共和国粮食安全保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d89f5a2f877_1 : Rule :=
  ⟨"保障粮食有效供给", "确保粮食安全", ["提高防范和抵御粮食安全风险能力", "维护经济社会稳定"], (some "根据《中华人民共和国粮食安全保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3d89f5a2f877_1 (e : Evidence) :
    review check_3d89f5a2f877_1 e = .allSupported ↔ aligned check_3d89f5a2f877_1 e :=
  allSupported_iff check_3d89f5a2f877_1 e
example : tests check_3d89f5a2f877_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ea357cf28ea_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["促进公民心理健康", "维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2ea357cf28ea_1 (e : Evidence) :
    review check_2ea357cf28ea_1 e = .allSupported ↔ aligned check_2ea357cf28ea_1 e :=
  allSupported_iff check_2ea357cf28ea_1 e
example : tests check_2ea357cf28ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，弘扬红十字精神，培育和践行社会主义核心价值观，保障和规范红十字会依法履行职责，促进红十字事业发展，根据《中华人民共和国红十字会法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a2b9f1a077d_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["弘扬红十字精神", "培育和践行社会主义核心价值观", "保障和规范红十字会依法履行职责", "促进红十字事业发展"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a2b9f1a077d_1 (e : Evidence) :
    review check_4a2b9f1a077d_1 e = .allSupported ↔ aligned check_4a2b9f1a077d_1 e :=
  allSupported_iff check_4a2b9f1a077d_1 e
example : tests check_4a2b9f1a077d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第一条（节选）　为了加强统计工作的管理，保障统计资料的准确性、及时性和全面性，发挥统计在社会主义市场经济中的监督、调控作用，根据《中华人民共和国统计法》及其实施细则，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4a8782d81a4a_1 : Rule :=
  ⟨"加强统计工作的管理", "保障统计资料的准确性、及时性和全面性", ["发挥统计在社会主义市场经济中的监督、调控作用"], (some "根据《中华人民共和国统计法》及其实施细则"), (some "结合本省实际情况")⟩
theorem rule_4a8782d81a4a_1 (e : Evidence) :
    review check_4a8782d81a4a_1 e = .allSupported ↔ aligned check_4a8782d81a4a_1 e :=
  allSupported_iff check_4a8782d81a4a_1 e
example : tests check_4a8782d81a4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第一条（节选）　为了加快建设绿色低碳高质量发展先行区，协同推进降碳、减污、扩绿、增长，培育发展新质生产力，推动经济社会全面绿色转型和高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_74e2876335f4_1 : Rule :=
  ⟨"加快建设绿色低碳高质量发展先行区", "协同推进降碳、减污、扩绿、增长", ["培育发展新质生产力", "推动经济社会全面绿色转型和高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_74e2876335f4_1 (e : Evidence) :
    review check_74e2876335f4_1 e = .allSupported ↔ aligned check_74e2876335f4_1 e :=
  allSupported_iff check_74e2876335f4_1 e
example : tests check_74e2876335f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的传统美德，促进社会和谐发展，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3e16226b9ab_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的传统美德", "促进社会和谐发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e3e16226b9ab_1 (e : Evidence) :
    review check_e3e16226b9ab_1 e = .allSupported ↔ aligned check_e3e16226b9ab_1 e :=
  allSupported_iff check_e3e16226b9ab_1 e
example : tests check_e3e16226b9ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第一条（节选）　为了保障老年人继续受教育的权利，促进老年教育事业发展，积极应对人口老龄化，根据《中华人民共和国教育法》《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eee2441a15a0_1 : Rule :=
  ⟨"保障老年人继续受教育的权利", "促进老年教育事业发展", ["积极应对人口老龄化"], (some "根据《中华人民共和国教育法》《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eee2441a15a0_1 (e : Evidence) :
    review check_eee2441a15a0_1 e = .allSupported ↔ aligned check_eee2441a15a0_1 e :=
  allSupported_iff check_eee2441a15a0_1 e
example : tests check_eee2441a15a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，建设教育强省、人力资源强省和技能型社会，推进新时代社会主义现代化强省建设，根据《中华人民共和国职业教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e10d17b81038_1 : Rule :=
  ⟨"推动职业教育高质量发展", "提高劳动者素质和技术技能水平", ["促进就业创业", "建设教育强省、人力资源强省和技能型社会", "推进新时代社会主义现代化强省建设"], (some "根据《中华人民共和国职业教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e10d17b81038_1 (e : Evidence) :
    review check_e10d17b81038_1 e = .allSupported ↔ aligned check_e10d17b81038_1 e :=
  allSupported_iff check_e10d17b81038_1 e
example : tests check_e10d17b81038_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第一条（节选）　为了控制和消除职业危害，防治职业病，保护劳动者身体健康，促进经济发展，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_35c975c35eb8_1 : Rule :=
  ⟨"控制和消除职业危害", "防治职业病", ["保护劳动者身体健康", "促进经济发展"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_35c975c35eb8_1 (e : Evidence) :
    review check_35c975c35eb8_1 e = .allSupported ↔ aligned check_35c975c35eb8_1 e :=
  allSupported_iff check_35c975c35eb8_1 e
example : tests check_35c975c35eb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第一条（节选）　为了加强胶东调水管理，优化配置水资源，保证调水安全，促进经济和社会可持续发展，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9575b7730ced_1 : Rule :=
  ⟨"加强胶东调水管理", "优化配置水资源", ["保证调水安全", "促进经济和社会可持续发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9575b7730ced_1 (e : Evidence) :
    review check_9575b7730ced_1 e = .allSupported ↔ aligned check_9575b7730ced_1 e :=
  allSupported_iff check_9575b7730ced_1 e
example : tests check_9575b7730ced_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第一条（节选）　为了加强水资源节约集约利用，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》、国务院《节约用水条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_227739402b9a_1 : Rule :=
  ⟨"加强水资源节约集约利用", "促进生态文明建设和经济社会高质量发展", [], (some "根据《中华人民共和国水法》、国务院《节约用水条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_227739402b9a_1 (e : Evidence) :
    review check_227739402b9a_1 e = .allSupported ↔ aligned check_227739402b9a_1 e :=
  allSupported_iff check_227739402b9a_1 e
example : tests check_227739402b9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_62624f09fc8b_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_62624f09fc8b_1 (e : Evidence) :
    review check_62624f09fc8b_1 e = .allSupported ↔ aligned check_62624f09fc8b_1 e :=
  allSupported_iff check_62624f09fc8b_1 e
example : tests check_62624f09fc8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文节选
第一条（节选）　为了进一步规范海洋渔业船舶捕捞活动，维护渔业生产秩序，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_a49f40e50ea7_1 : Rule :=
  ⟨"进一步规范海洋渔业船舶捕捞活动", "维护渔业生产秩序", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a49f40e50ea7_1 (e : Evidence) :
    review check_a49f40e50ea7_1 e = .allSupported ↔ aligned check_a49f40e50ea7_1 e :=
  allSupported_iff check_a49f40e50ea7_1 e
example : tests check_a49f40e50ea7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值准确，保护消费者和经营者的合法权益，维护市场经济秩序，根据《中华人民共和国计量法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa7b921a7565_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值准确", ["保护消费者和经营者的合法权益", "维护市场经济秩序"], (some "根据《中华人民共和国计量法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_aa7b921a7565_1 (e : Evidence) :
    review check_aa7b921a7565_1 e = .allSupported ↔ aligned check_aa7b921a7565_1 e :=
  allSupported_iff check_aa7b921a7565_1 e
example : tests check_aa7b921a7565_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第一条（节选）　为了加强财政监督，规范财政管理，维护财政经济秩序，根据《中华人民共和国预算法》、《中华人民共和国会计法》、《财政违法行为处罚处分条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd437c1825a7_1 : Rule :=
  ⟨"加强财政监督", "规范财政管理", ["维护财政经济秩序"], (some "根据《中华人民共和国预算法》、《中华人民共和国会计法》、《财政违法行为处罚处分条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cd437c1825a7_1 (e : Evidence) :
    review check_cd437c1825a7_1 e = .allSupported ↔ aligned check_cd437c1825a7_1 e :=
  allSupported_iff check_cd437c1825a7_1 e
example : tests check_cd437c1825a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业健康发展，根据《中华人民共和国道路运输条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9086c9792e3b_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业健康发展"], (some "根据《中华人民共和国道路运输条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9086c9792e3b_1 (e : Evidence) :
    review check_9086c9792e3b_1 e = .allSupported ↔ aligned check_9086c9792e3b_1 e :=
  allSupported_iff check_9086c9792e3b_1 e
example : tests check_9086c9792e3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人民群众生命和财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_643007594580_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人民群众生命和财产安全"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_643007594580_1 (e : Evidence) :
    review check_643007594580_1 e = .allSupported ↔ aligned check_643007594580_1 e :=
  allSupported_iff check_643007594580_1 e
example : tests check_643007594580_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第一条（节选）　为了保护长岛海洋生态，防治污染损害，促进长岛绿色低碳发展，根据《中华人民共和国生态环境法典》等法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_14f0b1457cd0_1 : Rule :=
  ⟨"保护长岛海洋生态", "防治污染损害", ["促进长岛绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), none⟩
theorem rule_14f0b1457cd0_1 (e : Evidence) :
    review check_14f0b1457cd0_1 e = .allSupported ↔ aligned check_14f0b1457cd0_1 e :=
  allSupported_iff check_14f0b1457cd0_1 e
example : tests check_14f0b1457cd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第一条（节选）　为了促进青岛前湾保税港区建设和发展，发挥保税港区功能优势和辐射带动作用，推进山东半岛蓝色经济区建设，提高全省经济发展水平，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_39e54b726faf_1 : Rule :=
  ⟨"促进青岛前湾保税港区建设和发展", "发挥保税港区功能优势和辐射带动作用", ["推进山东半岛蓝色经济区建设", "提高全省经济发展水平"], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_39e54b726faf_1 (e : Evidence) :
    review check_39e54b726faf_1 e = .allSupported ↔ aligned check_39e54b726faf_1 e :=
  allSupported_iff check_39e54b726faf_1 e
example : tests check_39e54b726faf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e65b85b63f3_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9e65b85b63f3_1 (e : Evidence) :
    review check_9e65b85b63f3_1 e = .allSupported ↔ aligned check_9e65b85b63f3_1 e :=
  allSupported_iff check_9e65b85b63f3_1 e
example : tests check_9e65b85b63f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_715ec9a2c2e1_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_715ec9a2c2e1_1 (e : Evidence) :
    review check_715ec9a2c2e1_1 e = .allSupported ↔ aligned check_715ec9a2c2e1_1 e :=
  allSupported_iff check_715ec9a2c2e1_1 e
example : tests check_715ec9a2c2e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第一条（节选）　为了规范食品小作坊、小餐饮和食品摊点的生产经营活动，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ca261700e48_1 : Rule :=
  ⟨"规范食品小作坊、小餐饮和食品摊点的生产经营活动", "保证食品安全", ["保障公众身体健康和生命安全"], (some "根据《中华人民共和国食品安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9ca261700e48_1 (e : Evidence) :
    review check_9ca261700e48_1 e = .allSupported ↔ aligned check_9ca261700e48_1 e :=
  allSupported_iff check_9ca261700e48_1 e
example : tests check_9ca261700e48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第一条（节选）　为了促进高新技术的发展，发挥高新技术在国民经济和社会发展中的重要作用，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_320154dd1bad_1 : Rule :=
  ⟨"促进高新技术的发展", "发挥高新技术在国民经济和社会发展中的重要作用", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_320154dd1bad_1 (e : Evidence) :
    review check_320154dd1bad_1 e = .allSupported ↔ aligned check_320154dd1bad_1 e :=
  allSupported_iff check_320154dd1bad_1 e
example : tests check_320154dd1bad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第一条（节选）　为了加强高速公路建设和管理，保障高速公路的高效运营和畅通，根据《中华人民共和国公路法》和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7c97ebb36e0_1 : Rule :=
  ⟨"加强高速公路建设和管理", "保障高速公路的高效运营和畅通", [], (some "根据《中华人民共和国公路法》和国家有关规定"), (some "结合本省实际")⟩
theorem rule_f7c97ebb36e0_1 (e : Evidence) :
    review check_f7c97ebb36e0_1 e = .allSupported ↔ aligned check_f7c97ebb36e0_1 e :=
  allSupported_iff check_f7c97ebb36e0_1 e
example : tests check_f7c97ebb36e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第一条（节选）　为了加强黄河三角洲生态保护，保障生态安全，推进水资源节约集约利用，促进人与自然和谐共生，推动高质量发展，根据《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5922f2417db_1 : Rule :=
  ⟨"加强黄河三角洲生态保护", "保障生态安全", ["推进水资源节约集约利用", "促进人与自然和谐共生", "推动高质量发展"], (some "根据《中华人民共和国黄河保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f5922f2417db_1 (e : Evidence) :
    review check_f5922f2417db_1 e = .allSupported ↔ aligned check_f5922f2417db_1 e :=
  allSupported_iff check_f5922f2417db_1 e
example : tests check_f5922f2417db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第一条（节选）　为了加强黄河流域生态保护，保障黄河安澜，推进水资源节约集约利用，推动高质量发展，保护传承弘扬黄河文化，实现人与自然和谐共生，根据《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_74cfe4940d55_1 : Rule :=
  ⟨"加强黄河流域生态保护", "保障黄河安澜", ["推进水资源节约集约利用", "推动高质量发展", "保护传承弘扬黄河文化", "实现人与自然和谐共生"], (some "根据《中华人民共和国黄河保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_74cfe4940d55_1 (e : Evidence) :
    review check_74cfe4940d55_1 e = .allSupported ↔ aligned check_74cfe4940d55_1 e :=
  allSupported_iff check_74cfe4940d55_1 e
example : tests check_74cfe4940d55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第一条（节选）　为了加强黄河河道管理，保障防洪安全，充分发挥黄河河道兴利除害等社会与生态效益，推动黄河流域生态保护和高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_538932b88f87_1 : Rule :=
  ⟨"加强黄河河道管理", "保障防洪安全", ["充分发挥黄河河道兴利除害等社会与生态效益", "推动黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_538932b88f87_1 (e : Evidence) :
    review check_538932b88f87_1 e = .allSupported ↔ aligned check_538932b88f87_1 e :=
  allSupported_iff check_538932b88f87_1 e
example : tests check_538932b88f87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第一条（节选）　为了加强齐长城保护，规范齐长城利用，传承长城文化，弘扬长城精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b110b0239be_1 : Rule :=
  ⟨"加强齐长城保护", "规范齐长城利用", ["传承长城文化", "弘扬长城精神", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9b110b0239be_1 (e : Evidence) :
    review check_9b110b0239be_1 e = .allSupported ↔ aligned check_9b110b0239be_1 e :=
  allSupported_iff check_9b110b0239be_1 e
example : tests check_9b110b0239be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
