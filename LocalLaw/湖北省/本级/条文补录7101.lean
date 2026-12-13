import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第一条（节选）　为了保障和促进东湖国家自主创新示范区建设，充分发挥其示范和辐射带动作用，根据有关法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_db4bbb9103b7_1 : Rule :=
  ⟨"保障和促进东湖国家自主创新示范区建设", "充分发挥其示范和辐射带动作用", [], (some "根据有关法律、行政法规"), none⟩
theorem rule_db4bbb9103b7_1 (e : Evidence) :
    review check_db4bbb9103b7_1 e = .allSupported ↔ aligned check_db4bbb9103b7_1 e :=
  allSupported_iff check_db4bbb9103b7_1 e
example : tests check_db4bbb9103b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第一条（节选）　为了推进和保障中国（湖北）自由贸易试验区建设，深化改革开放，推动经济高质量发展，根据有关法律、行政法规和国务院批准的《中国（湖北）自由贸易试验区总体方案》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42a3bf1a96dd_1 : Rule :=
  ⟨"推进和保障中国（湖北）自由贸易试验区建设", "深化改革开放", ["推动经济高质量发展"], (some "根据有关法律、行政法规和国务院批准的《中国（湖北）自由贸易试验区总体方案》"), (some "结合本省实际")⟩
theorem rule_42a3bf1a96dd_1 (e : Evidence) :
    review check_42a3bf1a96dd_1 e = .allSupported ↔ aligned check_42a3bf1a96dd_1 e :=
  allSupported_iff check_42a3bf1a96dd_1 e
example : tests check_42a3bf1a96dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第一条（节选）　为了鼓励发明创造，保护专利权人的合法权益，推动专利运用，促进科学技术进步和经济社会发展，推进知识产权强省建设，根据《中华人民共和国专利法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5516b293877e_1 : Rule :=
  ⟨"鼓励发明创造", "保护专利权人的合法权益", ["推动专利运用", "促进科学技术进步和经济社会发展", "推进知识产权强省建设"], (some "根据《中华人民共和国专利法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5516b293877e_1 (e : Evidence) :
    review check_5516b293877e_1 e = .allSupported ↔ aligned check_5516b293877e_1 e :=
  allSupported_iff check_5516b293877e_1 e
example : tests check_5516b293877e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第一条（节选）　为了保障适龄儿童、少年接受义务教育的权利，促进义务教育均衡发展和教育公平，全面实施素质教育，巩固提高义务教育水平，根据《中华人民共和国义务教育法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff0a24b463c4_1 : Rule :=
  ⟨"保障适龄儿童、少年接受义务教育的权利", "促进义务教育均衡发展和教育公平", ["全面实施素质教育", "巩固提高义务教育水平"], (some "根据《中华人民共和国义务教育法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ff0a24b463c4_1 (e : Evidence) :
    review check_ff0a24b463c4_1 e = .allSupported ↔ aligned check_ff0a24b463c4_1 e :=
  allSupported_iff check_ff0a24b463c4_1 e
example : tests check_ff0a24b463c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第一条（节选）　为了加强乡、民族乡、镇（以下简称乡镇）人民代表大会的制度建设，保证乡镇人民代表大会依法行使职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_520d7301fdcd_1 : Rule :=
  ⟨"加强乡、民族乡、镇（以下简称乡镇）人民代表大会的制度建设", "保证乡镇人民代表大会依法行使职权", [], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本省实际")⟩
theorem rule_520d7301fdcd_1 (e : Evidence) :
    review check_520d7301fdcd_1 e = .allSupported ↔ aligned check_520d7301fdcd_1 e :=
  allSupported_iff check_520d7301fdcd_1 e
example : tests check_520d7301fdcd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第一条（节选）　为了加强交通建设管理，培育和规范交通建设市场，保证交通建设质量，促进交通建设发展，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_23f9fa0dddb8_1 : Rule :=
  ⟨"加强交通建设管理", "培育和规范交通建设市场", ["保证交通建设质量", "促进交通建设发展"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_23f9fa0dddb8_1 (e : Evidence) :
    review check_23f9fa0dddb8_1 e = .allSupported ↔ aligned check_23f9fa0dddb8_1 e :=
  allSupported_iff check_23f9fa0dddb8_1 e
example : tests check_23f9fa0dddb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第一条（节选）　为了培育和发展人力资源市场，规范人力资源市场活动，促进人力资源合理流动和优化配置，促进就业创业，推动高质量发展，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e89c8cff8cf9_1 : Rule :=
  ⟨"培育和发展人力资源市场", "规范人力资源市场活动", ["促进人力资源合理流动和优化配置", "促进就业创业", "推动高质量发展"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_e89c8cff8cf9_1 (e : Evidence) :
    review check_e89c8cff8cf9_1 e = .allSupported ↔ aligned check_e89c8cff8cf9_1 e :=
  allSupported_iff check_e89c8cff8cf9_1 e
example : tests check_e89c8cff8cf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第一条（节选）　为了加强省人民代表大会专门委员会（以下简称专门委员会）工作与建设，保障专门委员会依法履行职责，增强专门委员会的履职能力，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规，结合工作实际，制定本条例。
并列立法目的与制定依据
-/
def check_d82efa15a255_1 : Rule :=
  ⟨"加强省人民代表大会专门委员会（以下简称专门委员会）工作与建设", "保障专门委员会依法履行职责", ["增强专门委员会的履职能力"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规"), (some "结合工作实际")⟩
theorem rule_d82efa15a255_1 (e : Evidence) :
    review check_d82efa15a255_1 e = .allSupported ↔ aligned check_d82efa15a255_1 e :=
  allSupported_iff check_d82efa15a255_1 e
example : tests check_d82efa15a255_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方立法质量和效率，发挥立法的引领和推动作用，全面推进依法治省，建设法治湖北，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和其他法律的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_52bf21deac90_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方立法质量和效率", "发挥立法的引领和推动作用", "全面推进依法治省", "建设法治湖北"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和其他法律的有关规定"), (some "结合本省实际")⟩
theorem rule_52bf21deac90_1 (e : Evidence) :
    review check_52bf21deac90_1 e = .allSupported ↔ aligned check_52bf21deac90_1 e :=
  allSupported_iff check_52bf21deac90_1 e
example : tests check_52bf21deac90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第一条（节选）　为了保障省人民代表大会依法行使职权，提高议事质量和效率，根据宪法、地方各级人民代表大会和地方各级人民政府组织法、全国人民代表大会和地方各级人民代表大会选举法等法律的有关规定，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_84590a6880d3_1 : Rule :=
  ⟨"保障省人民代表大会依法行使职权", "提高议事质量和效率", [], (some "根据宪法、地方各级人民代表大会和地方各级人民政府组织法、全国人民代表大会和地方各级人民代表大会选举法等法律的有关规定"), (some "结合本省实际")⟩
theorem rule_84590a6880d3_1 (e : Evidence) :
    review check_84590a6880d3_1 e = .allSupported ↔ aligned check_84590a6880d3_1 e :=
  allSupported_iff check_84590a6880d3_1 e
example : tests check_84590a6880d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第一条（节选）　为了完善国有资产监督管理体制，推动国家出资企业结构调整和发展方式转变，加强国有资本运营，增强国家出资企业整体竞争力，实现国有资产保值增值，根据《中华人民共和国企业国有资产法》、《中华人民共和国公司法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1607f82761db_1 : Rule :=
  ⟨"完善国有资产监督管理体制", "推动国家出资企业结构调整和发展方式转变", ["加强国有资本运营", "增强国家出资企业整体竞争力", "实现国有资产保值增值"], (some "根据《中华人民共和国企业国有资产法》、《中华人民共和国公司法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_1607f82761db_1 (e : Evidence) :
    review check_1607f82761db_1 e = .allSupported ↔ aligned check_1607f82761db_1 e :=
  allSupported_iff check_1607f82761db_1 e
example : tests check_1607f82761db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第一条（节选）　为了保障企业工会依法行使权利和履行义务，维护职工合法权益，促进企业健康发展，构建和谐劳动关系，根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等有关法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5e0560f81e7_1 : Rule :=
  ⟨"保障企业工会依法行使权利和履行义务", "维护职工合法权益", ["促进企业健康发展", "构建和谐劳动关系"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_a5e0560f81e7_1 (e : Evidence) :
    review check_a5e0560f81e7_1 e = .allSupported ↔ aligned check_a5e0560f81e7_1 e :=
  allSupported_iff check_a5e0560f81e7_1 e
example : tests check_a5e0560f81e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第一条（节选）　为了保障企业职工依法行使民主管理权利，维护职工的合法权益，构建和谐劳动关系，促进企业健康发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9e68fa0a43b_1 : Rule :=
  ⟨"保障企业职工依法行使民主管理权利", "维护职工的合法权益", ["构建和谐劳动关系", "促进企业健康发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_b9e68fa0a43b_1 (e : Evidence) :
    review check_b9e68fa0a43b_1 e = .allSupported ↔ aligned check_b9e68fa0a43b_1 e :=
  allSupported_iff check_b9e68fa0a43b_1 e
example : tests check_b9e68fa0a43b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第一条（节选）　为了加强对企业负担的监督，维护企业的合法权益，促进经济发展，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_26ab622a738a_1 : Rule :=
  ⟨"加强对企业负担的监督", "维护企业的合法权益", ["促进经济发展"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_26ab622a738a_1 (e : Evidence) :
    review check_26ab622a738a_1 e = .allSupported ↔ aligned check_26ab622a738a_1 e :=
  allSupported_iff check_26ab622a738a_1 e
example : tests check_26ab622a738a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力和社会创造力，维护市场主体合法权益，加快建设全国构建新发展格局先行区，促进高质量发展，根据《优化营商环境条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fccf89162cd6_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力和社会创造力", ["维护市场主体合法权益", "加快建设全国构建新发展格局先行区", "促进高质量发展"], (some "根据《优化营商环境条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fccf89162cd6_1 (e : Evidence) :
    review check_fccf89162cd6_1 e = .allSupported ↔ aligned check_fccf89162cd6_1 e :=
  allSupported_iff check_fccf89162cd6_1 e
example : tests check_fccf89162cd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第一条（节选）　为了促进茶产业高质量发展，弘扬茶文化，根据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_77bfe32ea24e_1 : Rule :=
  ⟨"促进茶产业高质量发展", "弘扬茶文化", [], (some "根据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_77bfe32ea24e_1 (e : Evidence) :
    review check_77bfe32ea24e_1 e = .allSupported ↔ aligned check_77bfe32ea24e_1 e :=
  allSupported_iff check_77bfe32ea24e_1 e
example : tests check_77bfe32ea24e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第一条（节选）　为了促进革命老区经济社会发展，提高人民生活水平，根据国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c07c8100ec8d_1 : Rule :=
  ⟨"促进革命老区经济社会发展", "提高人民生活水平", [], (some "根据国家有关规定"), (some "结合本省实际")⟩
theorem rule_c07c8100ec8d_1 (e : Evidence) :
    review check_c07c8100ec8d_1 e = .allSupported ↔ aligned check_c07c8100ec8d_1 e :=
  allSupported_iff check_c07c8100ec8d_1 e
example : tests check_c07c8100ec8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第一条（节选）　为了加快信息化建设，规范信息化管理，推动经济和社会发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc111b2819ed_1 : Rule :=
  ⟨"加快信息化建设", "规范信息化管理", ["推动经济和社会发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_fc111b2819ed_1 (e : Evidence) :
    review check_fc111b2819ed_1 e = .allSupported ↔ aligned check_fc111b2819ed_1 e :=
  allSupported_iff check_fc111b2819ed_1 e
example : tests check_fc111b2819ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第一条（节选）　为了贯彻实施全民健身国家战略，推进健康湖北建设，促进全民健身活动开展，保障公民在全民健身活动中的合法权益，提高公民身体素质和全民健康水平，根据《中华人民共和国体育法》《全民健身条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b7b02789fb2_1 : Rule :=
  ⟨"贯彻实施全民健身国家战略", "推进健康湖北建设", ["促进全民健身活动开展", "保障公民在全民健身活动中的合法权益", "提高公民身体素质和全民健康水平"], (some "根据《中华人民共和国体育法》《全民健身条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6b7b02789fb2_1 (e : Evidence) :
    review check_6b7b02789fb2_1 e = .allSupported ↔ aligned check_6b7b02789fb2_1 e :=
  allSupported_iff check_6b7b02789fb2_1 e
example : tests check_6b7b02789fb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第一条（节选）　为了促进公共图书馆事业高质量发展，提升公共文化服务水平，保障公民基本文化权益，提高公民科学文化素质和社会文明程度，坚定文化自信，根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_50741d75a530_1 : Rule :=
  ⟨"促进公共图书馆事业高质量发展", "提升公共文化服务水平", ["保障公民基本文化权益", "提高公民科学文化素质和社会文明程度", "坚定文化自信"], (some "根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_50741d75a530_1 (e : Evidence) :
    review check_50741d75a530_1 e = .allSupported ↔ aligned check_50741d75a530_1 e :=
  allSupported_iff check_50741d75a530_1 e
example : tests check_50741d75a530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第一条（节选）　为了加强公共文化服务体系建设，保障人民群众基本文化权益，传承中华优秀传统文化，弘扬社会主义核心价值观，增强文化自信，促进文化繁荣兴盛，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_944564c8d6fe_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "保障人民群众基本文化权益", ["传承中华优秀传统文化", "弘扬社会主义核心价值观", "增强文化自信", "促进文化繁荣兴盛"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_944564c8d6fe_1 (e : Evidence) :
    review check_944564c8d6fe_1 e = .allSupported ↔ aligned check_944564c8d6fe_1 e :=
  allSupported_iff check_944564c8d6fe_1 e
example : tests check_944564c8d6fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第一条（节选）　为了加强公共法律服务体系建设，规范公共法律服务，满足人民群众日益增长的公共法律服务需求，推进省域治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd33d7233293_1 : Rule :=
  ⟨"加强公共法律服务体系建设", "规范公共法律服务", ["满足人民群众日益增长的公共法律服务需求", "推进省域治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bd33d7233293_1 (e : Evidence) :
    review check_bd33d7233293_1 e = .allSupported ↔ aligned check_bd33d7233293_1 e :=
  allSupported_iff check_bd33d7233293_1 e
example : tests check_bd33d7233293_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第一条（节选）　为了规范公共资源招标投标活动，加强公共资源招标投标监督管理，维护公共资源招标投标市场秩序，建立统一开放、竞争有序的公共资源招标投标市场体系，根据《中华人民共和国招标投标法》、《中华人民共和国政府采购法》等法律和行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f89ec83c9176_1 : Rule :=
  ⟨"规范公共资源招标投标活动", "加强公共资源招标投标监督管理", ["维护公共资源招标投标市场秩序", "建立统一开放、竞争有序的公共资源招标投标市场体系"], (some "根据《中华人民共和国招标投标法》、《中华人民共和国政府采购法》等法律和行政法规"), (some "结合本省实际")⟩
theorem rule_f89ec83c9176_1 (e : Evidence) :
    review check_f89ec83c9176_1 e = .allSupported ↔ aligned check_f89ec83c9176_1 e :=
  allSupported_iff check_f89ec83c9176_1 e
example : tests check_f89ec83c9176_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第一条（节选）　为了规范路政管理和服务，保障公路完好、安全和畅通，服务经济社会发展，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_90ef4a6a5fc5_1 : Rule :=
  ⟨"规范路政管理和服务", "保障公路完好、安全和畅通", ["服务经济社会发展"], (some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、《公路安全保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_90ef4a6a5fc5_1 (e : Evidence) :
    review check_90ef4a6a5fc5_1 e = .allSupported ↔ aligned check_90ef4a6a5fc5_1 e :=
  allSupported_iff check_90ef4a6a5fc5_1 e
example : tests check_90ef4a6a5fc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第一条（节选）　为积极应对人口老龄化，规范养老服务工作，完善养老服务体系，促进养老事业和养老产业协同发展，满足老年人多层次、多样化养老服务需求，根据《中华人民共和国老年人权益保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fe3565e0c3c_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老服务工作", ["完善养老服务体系", "促进养老事业和养老产业协同发展", "满足老年人多层次、多样化养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1fe3565e0c3c_1 (e : Evidence) :
    review check_1fe3565e0c3c_1 e = .allSupported ↔ aligned check_1fe3565e0c3c_1 e :=
  allSupported_iff check_1fe3565e0c3c_1 e
example : tests check_1fe3565e0c3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第一条（节选）　为了促进农业机械化的发展，加强农业机械管理，维护农业机械使用者、生产者、经营者的合法权益，根据《中华人民共和国农业机械化促进法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b7b746f2e6a_1 : Rule :=
  ⟨"促进农业机械化的发展", "加强农业机械管理", ["维护农业机械使用者、生产者、经营者的合法权益"], (some "根据《中华人民共和国农业机械化促进法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_8b7b746f2e6a_1 (e : Evidence) :
    review check_8b7b746f2e6a_1 e = .allSupported ↔ aligned check_8b7b746f2e6a_1 e :=
  allSupported_iff check_8b7b746f2e6a_1 e
example : tests check_8b7b746f2e6a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第一条（节选）　为了保护和改善农业生态环境，防治农业环境污染和生态破坏，保证农产品质量安全，保障人体健康，推动农业清洁生产，发展农业循环经济，促进农业可持续发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aefc36a52986_1 : Rule :=
  ⟨"保护和改善农业生态环境", "防治农业环境污染和生态破坏", ["保证农产品质量安全", "保障人体健康", "推动农业清洁生产", "发展农业循环经济", "促进农业可持续发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_aefc36a52986_1 (e : Evidence) :
    review check_aefc36a52986_1 e = .allSupported ↔ aligned check_aefc36a52986_1 e :=
  allSupported_iff check_aefc36a52986_1 e
example : tests check_aefc36a52986_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济高质量发展，推进农业强省建设，根据《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c543ab12af9d_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济高质量发展", "推进农业强省建设"], (some "根据《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c543ab12af9d_1 (e : Evidence) :
    review check_c543ab12af9d_1 e = .allSupported ↔ aligned check_c543ab12af9d_1 e :=
  allSupported_iff check_c543ab12af9d_1 e
example : tests check_c543ab12af9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第一条（节选）　为了做好农村五保供养工作，保障农村五保供养对象的正常生活和合法权益，完善农村社会保障制度，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1ef06c1e5ea_1 : Rule :=
  ⟨"做好农村五保供养工作", "保障农村五保供养对象的正常生活和合法权益", ["完善农村社会保障制度"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d1ef06c1e5ea_1 (e : Evidence) :
    review check_d1ef06c1e5ea_1 e = .allSupported ↔ aligned check_d1ef06c1e5ea_1 e :=
  allSupported_iff check_d1ef06c1e5ea_1 e
example : tests check_d1ef06c1e5ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第一条（节选）　为了加强农村公路的建设、养护和管理，适应社会主义新农村建设需要，根据《中华人民共和国公路法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1ff492bedb4_1 : Rule :=
  ⟨"加强农村公路的建设、养护和管理", "适应社会主义新农村建设需要", [], (some "根据《中华人民共和国公路法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_d1ff492bedb4_1 (e : Evidence) :
    review check_d1ff492bedb4_1 e = .allSupported ↔ aligned check_d1ff492bedb4_1 e :=
  allSupported_iff check_d1ff492bedb4_1 e
example : tests check_d1ff492bedb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第一条（节选）　为了促进农村可再生能源的开发利用和建设管理，保护和改善生态环境，推进社会主义新农村建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_93db01053232_1 : Rule :=
  ⟨"促进农村可再生能源的开发利用和建设管理", "保护和改善生态环境", ["推进社会主义新农村建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_93db01053232_1 (e : Evidence) :
    review check_93db01053232_1 e = .allSupported ↔ aligned check_93db01053232_1 e :=
  allSupported_iff check_93db01053232_1 e
example : tests check_93db01053232_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第一条（节选）　为了加强农村集体资产管理，保护集体资产所有者、经营者的合法权益，巩固壮大农村集体经济，促进农村社会主义市场经济健康发展，根据国家有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf2ee9bb75b2_1 : Rule :=
  ⟨"加强农村集体资产管理", "保护集体资产所有者、经营者的合法权益", ["巩固壮大农村集体经济", "促进农村社会主义市场经济健康发展"], (some "根据国家有关法律规定"), (some "结合本省实际")⟩
theorem rule_bf2ee9bb75b2_1 (e : Evidence) :
    review check_bf2ee9bb75b2_1 e = .allSupported ↔ aligned check_bf2ee9bb75b2_1 e :=
  allSupported_iff check_bf2ee9bb75b2_1 e
example : tests check_bf2ee9bb75b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第一条（节选）　为了加强分洪区安全建设与管理，确保安全分洪，发挥其综合效益，根据《中华人民共和国水法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65e679f0a48d_1 : Rule :=
  ⟨"加强分洪区安全建设与管理", "确保安全分洪", ["发挥其综合效益"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_65e679f0a48d_1 (e : Evidence) :
    review check_65e679f0a48d_1 e = .allSupported ↔ aligned check_65e679f0a48d_1 e :=
  allSupported_iff check_65e679f0a48d_1 e
example : tests check_65e679f0a48d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第一条（节选）　为了规范司法鉴定活动，促进司法公正，维护当事人合法权益，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d9affa2c75a_1 : Rule :=
  ⟨"规范司法鉴定活动", "促进司法公正", ["维护当事人合法权益"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8d9affa2c75a_1 (e : Evidence) :
    review check_8d9affa2c75a_1 e = .allSupported ↔ aligned check_8d9affa2c75a_1 e :=
  allSupported_iff check_8d9affa2c75a_1 e
example : tests check_8d9affa2c75a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会（以下简称人大常委会）人事任免工作，保障其依法行使人事任免权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国监察法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等有关法律及规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d0701d9bc1f_1 : Rule :=
  ⟨"规范本省各级人民代表大会常务委员会（以下简称人大常委会）人事任免工作", "保障其依法行使人事任免权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国监察法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等有关法律及规定"), (some "结合本省实际")⟩
theorem rule_6d0701d9bc1f_1 (e : Evidence) :
    review check_6d0701d9bc1f_1 e = .allSupported ↔ aligned check_6d0701d9bc1f_1 e :=
  allSupported_iff check_6d0701d9bc1f_1 e
example : tests check_6d0701d9bc1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第一条（节选）　为了规范和加强规范性文件备案审查工作，保障宪法和法律实施，维护国家法制统一，根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_062169a98956_1 : Rule :=
  ⟨"规范和加强规范性文件备案审查工作", "保障宪法和法律实施", ["维护国家法制统一"], (some "根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_062169a98956_1 (e : Evidence) :
    review check_062169a98956_1 e = .allSupported ↔ aligned check_062169a98956_1 e :=
  allSupported_iff check_062169a98956_1 e
example : tests check_062169a98956_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第一条（节选）　为了预防和治理土壤污染，保护和改善土壤环境，保障公众健康和安全，实现土壤资源的可持续利用，根据《中华人民共和国环境保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b306c911ce54_1 : Rule :=
  ⟨"预防和治理土壤污染", "保护和改善土壤环境", ["保障公众健康和安全", "实现土壤资源的可持续利用"], (some "根据《中华人民共和国环境保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b306c911ce54_1 (e : Evidence) :
    review check_b306c911ce54_1 e = .allSupported ↔ aligned check_b306c911ce54_1 e :=
  allSupported_iff check_b306c911ce54_1 e
example : tests check_b306c911ce54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第一条（节选）　为了加强地方金融监督管理，维护金融消费者的合法权益，防范和化解金融风险，促进地方金融健康发展，发挥金融服务经济与社会的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f44de9d7fdf_1 : Rule :=
  ⟨"加强地方金融监督管理", "维护金融消费者的合法权益", ["防范和化解金融风险", "促进地方金融健康发展", "发挥金融服务经济与社会的作用"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4f44de9d7fdf_1 (e : Evidence) :
    review check_4f44de9d7fdf_1 e = .allSupported ↔ aligned check_4f44de9d7fdf_1 e :=
  allSupported_iff check_4f44de9d7fdf_1 e
example : tests check_4f44de9d7fdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第一条（节选）　为了保护和合理利用地质环境，防治地质灾害，保护国家财产和公民生命财产安全，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c3a3bae48f9_1 : Rule :=
  ⟨"保护和合理利用地质环境", "防治地质灾害", ["保护国家财产和公民生命财产安全"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_0c3a3bae48f9_1 (e : Evidence) :
    review check_0c3a3bae48f9_1 e = .allSupported ↔ aligned check_0c3a3bae48f9_1 e :=
  allSupported_iff check_0c3a3bae48f9_1 e
example : tests check_0c3a3bae48f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第一条（节选）　为加强地质矿产勘查管理，维护勘查秩序，保护勘查者的合法权益，促进经济发展，根据《中华人民共和国矿产资源法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9b96ddbc9d3_1 : Rule :=
  ⟨"加强地质矿产勘查管理", "维护勘查秩序", ["保护勘查者的合法权益", "促进经济发展"], (some "根据《中华人民共和国矿产资源法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f9b96ddbc9d3_1 (e : Evidence) :
    review check_f9b96ddbc9d3_1 e = .allSupported ↔ aligned check_f9b96ddbc9d3_1 e :=
  allSupported_iff check_f9b96ddbc9d3_1 e
example : tests check_f9b96ddbc9d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进资源节约型、环境友好型社会建设，推进工业化、城镇化和农业现代化全面发展，根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》）等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8182a9dcd187_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进资源节约型、环境友好型社会建设", "推进工业化、城镇化和农业现代化全面发展"], (some "根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》）等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8182a9dcd187_1 (e : Evidence) :
    review check_8182a9dcd187_1 e = .allSupported ↔ aligned check_8182a9dcd187_1 e :=
  allSupported_iff check_8182a9dcd187_1 e
example : tests check_8182a9dcd187_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美的城市环境，保障公民身体健康，促进城市文明建设，根据有关法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9cd7a1ce2d4c_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美的城市环境", ["保障公民身体健康", "促进城市文明建设"], (some "根据有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_9cd7a1ce2d4c_1 (e : Evidence) :
    review check_9cd7a1ce2d4c_1 e = .allSupported ↔ aligned check_9cd7a1ce2d4c_1 e :=
  allSupported_iff check_9cd7a1ce2d4c_1 e
example : tests check_9cd7a1ce2d4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第一条（节选）　为了维护用户和供水单位的合法权益，规范城镇供水、用水活动，鼓励节约用水，保障城镇供水、用水安全，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d89cff50cae_1 : Rule :=
  ⟨"维护用户和供水单位的合法权益", "规范城镇供水、用水活动", ["鼓励节约用水", "保障城镇供水、用水安全"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8d89cff50cae_1 (e : Evidence) :
    review check_8d89cff50cae_1 e = .allSupported ↔ aligned check_8d89cff50cae_1 e :=
  allSupported_iff check_8d89cff50cae_1 e
example : tests check_8d89cff50cae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5be3f7717b57_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律"), (some "结合本省实际")⟩
theorem rule_5be3f7717b57_1 (e : Evidence) :
    review check_5be3f7717b57_1 e = .allSupported ↔ aligned check_5be3f7717b57_1 e :=
  allSupported_iff check_5be3f7717b57_1 e
example : tests check_5be3f7717b57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第一条（节选）　为了保护天然林生态系统的原真性和完整性，加强长江经济带生态环境保护，保障国家生态安全，促进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4ed74d30762_1 : Rule :=
  ⟨"保护天然林生态系统的原真性和完整性", "加强长江经济带生态环境保护", ["保障国家生态安全", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a4ed74d30762_1 (e : Evidence) :
    review check_a4ed74d30762_1 e = .allSupported ↔ aligned check_a4ed74d30762_1 e :=
  allSupported_iff check_a4ed74d30762_1 e
example : tests check_a4ed74d30762_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第一条（节选）　为了加强学校安全管理，维护学校教育教学秩序，保障学生和教职工的合法权益，根据《中华人民共和国教育法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_baff3bd55a11_1 : Rule :=
  ⟨"加强学校安全管理", "维护学校教育教学秩序", ["保障学生和教职工的合法权益"], (some "根据《中华人民共和国教育法》等法律法规"), (some "结合本省实际")⟩
theorem rule_baff3bd55a11_1 (e : Evidence) :
    review check_baff3bd55a11_1 e = .allSupported ↔ aligned check_baff3bd55a11_1 e :=
  allSupported_iff check_baff3bd55a11_1 e
example : tests check_baff3bd55a11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aada10e7d458_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aada10e7d458_1 (e : Evidence) :
    review check_aada10e7d458_1 e = .allSupported ↔ aligned check_aada10e7d458_1 e :=
  allSupported_iff check_aada10e7d458_1 e
example : tests check_aada10e7d458_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和国务院《宗教事务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb60720ae008_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和国务院《宗教事务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_eb60720ae008_1 (e : Evidence) :
    review check_eb60720ae008_1 e = .allSupported ↔ aligned check_eb60720ae008_1 e :=
  allSupported_iff check_eb60720ae008_1 e
example : tests check_eb60720ae008_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第一条（节选）　为了优化中小企业营商环境，保障中小企业公平参与市场竞争，支持中小企业创新创业，维护中小企业合法权益，促进中小企业持续健康发展，根据《中华人民共和国中小企业促进法》以及相关法律法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_d76a19df33c5_1 : Rule :=
  ⟨"优化中小企业营商环境", "保障中小企业公平参与市场竞争", ["支持中小企业创新创业", "维护中小企业合法权益", "促进中小企业持续健康发展"], (some "根据《中华人民共和国中小企业促进法》以及相关法律法规"), (some "结合本省实际")⟩
theorem rule_d76a19df33c5_1 (e : Evidence) :
    review check_d76a19df33c5_1 e = .allSupported ↔ aligned check_d76a19df33c5_1 e :=
  allSupported_iff check_d76a19df33c5_1 e
example : tests check_d76a19df33c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第一条（节选）　为加强对城市房地产的管理，维护房地产市场秩序，保障房地产权利人的合法权益，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》（以下简称《房地产管理法》）的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_fda55aeaff0f_1 : Rule :=
  ⟨"加强对城市房地产的管理", "维护房地产市场秩序", ["保障房地产权利人的合法权益", "促进房地产业的健康发展"], (some "根据《中华人民共和国城市房地产管理法》（以下简称《房地产管理法》）的规定"), (some "结合本省实际")⟩
theorem rule_fda55aeaff0f_1 (e : Evidence) :
    review check_fda55aeaff0f_1 e = .allSupported ↔ aligned check_fda55aeaff0f_1 e :=
  allSupported_iff check_fda55aeaff0f_1 e
example : tests check_fda55aeaff0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_404c86af48be_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_404c86af48be_1 (e : Evidence) :
    review check_404c86af48be_1 e = .allSupported ↔ aligned check_404c86af48be_1 e :=
  allSupported_iff check_404c86af48be_1 e
example : tests check_404c86af48be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第一条（节选）　为了保障工会依法行使权利和履行义务，充分发挥工会在社会主义现代化建设中的作用，根据《中华人民共和国工会法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_6d2ca807370c_1 : Rule :=
  ⟨"保障工会依法行使权利和履行义务", "充分发挥工会在社会主义现代化建设中的作用", [], (some "根据《中华人民共和国工会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6d2ca807370c_1 (e : Evidence) :
    review check_6d2ca807370c_1 e = .allSupported ↔ aligned check_6d2ca807370c_1 e :=
  allSupported_iff check_6d2ca807370c_1 e
example : tests check_6d2ca807370c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第一条（节选）　为保障教师的合法权益，加强教师队伍建设，促进教育事业的发展，根据《中华人民共和国教师法》（以下简称《教师法》），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_db3efb96d407_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进教育事业的发展"], (some "根据《中华人民共和国教师法》（以下简称《教师法》）"), (some "结合本省实际")⟩
theorem rule_db3efb96d407_1 (e : Evidence) :
    review check_db3efb96d407_1 e = .allSupported ↔ aligned check_db3efb96d407_1 e :=
  allSupported_iff check_db3efb96d407_1 e
example : tests check_db3efb96d407_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第一条（节选）　为了加强对文物的保护、利用和管理，促进我省经济社会协调发展，根据《中华人民共和国文物保护法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_803b2cd5f430_1 : Rule :=
  ⟨"加强对文物的保护、利用和管理", "促进我省经济社会协调发展", [], (some "根据《中华人民共和国文物保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_803b2cd5f430_1 (e : Evidence) :
    review check_803b2cd5f430_1 e = .allSupported ↔ aligned check_803b2cd5f430_1 e :=
  allSupported_iff check_803b2cd5f430_1 e
example : tests check_803b2cd5f430_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第一条（节选）　为了保障农村村民依法实行自治，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_d83a689ed2cf_1 : Rule :=
  ⟨"保障农村村民依法实行自治", "发展农村基层民主", ["维护村民的合法权益", "促进社会主义新农村建设"], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_d83a689ed2cf_1 (e : Evidence) :
    review check_d83a689ed2cf_1 e = .allSupported ↔ aligned check_d83a689ed2cf_1 e :=
  allSupported_iff check_d83a689ed2cf_1 e
example : tests check_d83a689ed2cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第一条（节选）　为了保障母亲和婴幼儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_55aa4e3a1c75_1 : Rule :=
  ⟨"保障母亲和婴幼儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）"), (some "结合本省实际")⟩
theorem rule_55aa4e3a1c75_1 (e : Evidence) :
    review check_55aa4e3a1c75_1 e = .allSupported ↔ aligned check_55aa4e3a1c75_1 e :=
  allSupported_iff check_55aa4e3a1c75_1 e
example : tests check_55aa4e3a1c75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第一条（节选）　为了保护、开发、利用、节约水资源，防治水害，促进水资源的可持续利用，保护生态环境，支持经济社会的可持续发展，根据《中华人民共和国水法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_516d8b90dda1_1 : Rule :=
  ⟨"保护、开发、利用、节约水资源", "防治水害", ["促进水资源的可持续利用", "保护生态环境", "支持经济社会的可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_516d8b90dda1_1 (e : Evidence) :
    review check_516d8b90dda1_1 e = .allSupported ↔ aligned check_516d8b90dda1_1 e :=
  allSupported_iff check_516d8b90dda1_1 e
example : tests check_516d8b90dda1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第一条（节选）　为了实施《中华人民共和国渔业法》（以下简称《渔业法》），加强渔业资源的保护、增殖、开发和合理利用，促进渔业生产的发展，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_0cb718d21210_1 : Rule :=
  ⟨"实施《中华人民共和国渔业法》（以下简称《渔业法》）", "加强渔业资源的保护、增殖、开发和合理利用", ["促进渔业生产的发展"], none, (some "结合本省实际")⟩
theorem rule_0cb718d21210_1 (e : Evidence) :
    review check_0cb718d21210_1 e = .allSupported ↔ aligned check_0cb718d21210_1 e :=
  allSupported_iff check_0cb718d21210_1 e
example : tests check_0cb718d21210_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、爱老、养老、助老的传统美德，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_ae7d3f2562ee_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、爱老、养老、助老的传统美德"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ae7d3f2562ee_1 (e : Evidence) :
    review check_ae7d3f2562ee_1 e = .allSupported ↔ aligned check_ae7d3f2562ee_1 e :=
  allSupported_iff check_ae7d3f2562ee_1 e
example : tests check_ae7d3f2562ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第一条（节选）　为了发展职业教育，提高劳动者素质，促进经济建设和社会发展，根据《中华人民共和国职业教育法》等法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_f1126cabf11c_1 : Rule :=
  ⟨"发展职业教育", "提高劳动者素质", ["促进经济建设和社会发展"], (some "根据《中华人民共和国职业教育法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_f1126cabf11c_1 (e : Evidence) :
    review check_f1126cabf11c_1 e = .allSupported ↔ aligned check_f1126cabf11c_1 e :=
  allSupported_iff check_f1126cabf11c_1 e
example : tests check_f1126cabf11c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_436973e351c5_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_436973e351c5_1 (e : Evidence) :
    review check_436973e351c5_1 e = .allSupported ↔ aligned check_436973e351c5_1 e :=
  allSupported_iff check_436973e351c5_1 e
example : tests check_436973e351c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第一条（节选）　为了规范居民委员会选举工作，保障居民依法行使民主权利，加强基层民主政治建设，根据《中华人民共和国城市居民委员会组织法》等法律的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a588f2b4c5d3_1 : Rule :=
  ⟨"规范居民委员会选举工作", "保障居民依法行使民主权利", ["加强基层民主政治建设"], (some "根据《中华人民共和国城市居民委员会组织法》等法律的规定"), (some "结合本省实际")⟩
theorem rule_a588f2b4c5d3_1 (e : Evidence) :
    review check_a588f2b4c5d3_1 e = .allSupported ↔ aligned check_a588f2b4c5d3_1 e :=
  allSupported_iff check_a588f2b4c5d3_1 e
example : tests check_a588f2b4c5d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第一条（节选）　为了规范和保障工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《劳动保障监察条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_72726385ed4a_1 : Rule :=
  ⟨"规范和保障工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《劳动保障监察条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_72726385ed4a_1 (e : Evidence) :
    review check_72726385ed4a_1 e = .allSupported ↔ aligned check_72726385ed4a_1 e :=
  allSupported_iff check_72726385ed4a_1 e
example : tests check_72726385ed4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第一条（节选）　为了建设更高水平的平安湖北，构建共建共治共享社会治理格局，维护国家安全、社会安定、人民安宁，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f657c3caf6d_1 : Rule :=
  ⟨"建设更高水平的平安湖北", "构建共建共治共享社会治理格局", ["维护国家安全、社会安定、人民安宁"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1f657c3caf6d_1 (e : Evidence) :
    review check_1f657c3caf6d_1 e = .allSupported ↔ aligned check_1f657c3caf6d_1 e :=
  allSupported_iff check_1f657c3caf6d_1 e
example : tests check_1f657c3caf6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第一条（节选）　为了加强广播电视管理，保障广播电视公共服务，促进广播电视事业繁荣发展，满足人民群众精神文化需求，根据《中华人民共和国公共文化服务保障法》《广播电视管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_361ff688f952_1 : Rule :=
  ⟨"加强广播电视管理", "保障广播电视公共服务", ["促进广播电视事业繁荣发展", "满足人民群众精神文化需求"], (some "根据《中华人民共和国公共文化服务保障法》《广播电视管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_361ff688f952_1 (e : Evidence) :
    review check_361ff688f952_1 e = .allSupported ↔ aligned check_361ff688f952_1 e :=
  allSupported_iff check_361ff688f952_1 e
example : tests check_361ff688f952_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第一条（节选）　为了促进建筑业健康发展，规范建筑市场秩序，保证建设工程的质量和安全，维护建筑市场参与各方的合法权益，根据《中华人民共和国建筑法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f4ef5f0be3e_1 : Rule :=
  ⟨"促进建筑业健康发展", "规范建筑市场秩序", ["保证建设工程的质量和安全", "维护建筑市场参与各方的合法权益"], (some "根据《中华人民共和国建筑法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6f4ef5f0be3e_1 (e : Evidence) :
    review check_6f4ef5f0be3e_1 e = .allSupported ↔ aligned check_6f4ef5f0be3e_1 e :=
  allSupported_iff check_6f4ef5f0be3e_1 e
example : tests check_6f4ef5f0be3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第一条（节选）　为了加强开发区建设，规范开发区管理服务，促进开发区体制机制创新，发挥开发区的功能优势和开放引领作用，推动全省高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6bc1d3a5fdd7_1 : Rule :=
  ⟨"加强开发区建设", "规范开发区管理服务", ["促进开发区体制机制创新", "发挥开发区的功能优势和开放引领作用", "推动全省高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6bc1d3a5fdd7_1 (e : Evidence) :
    review check_6bc1d3a5fdd7_1 e = .allSupported ↔ aligned check_6bc1d3a5fdd7_1 e :=
  allSupported_iff check_6bc1d3a5fdd7_1 e
example : tests check_6bc1d3a5fdd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿精神，鼓励、引导和规范志愿服务活动，维护志愿者、志愿服务组织和志愿服务对象的合法权益，促进志愿服务事业健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ea001829bc1_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿精神", "鼓励、引导和规范志愿服务活动", ["维护志愿者、志愿服务组织和志愿服务对象的合法权益", "促进志愿服务事业健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2ea001829bc1_1 (e : Evidence) :
    review check_2ea001829bc1_1 e = .allSupported ↔ aligned check_2ea001829bc1_1 e :=
  allSupported_iff check_2ea001829bc1_1 e
example : tests check_2ea001829bc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，促进慈善事业发展和社会进步，根据《中华人民共和国慈善法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_43035e93b678_1 : Rule :=
  ⟨"弘扬社会主义核心价值观", "规范慈善活动", ["保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益", "促进慈善事业发展和社会进步"], (some "根据《中华人民共和国慈善法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_43035e93b678_1 (e : Evidence) :
    review check_43035e93b678_1 e = .allSupported ↔ aligned check_43035e93b678_1 e :=
  allSupported_iff check_43035e93b678_1 e
example : tests check_43035e93b678_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第一条（节选）　为了保障散居少数民族的合法权益，维护和发展平等、团结、互助、和谐的社会主义民族关系，促进各民族的共同繁荣，根据《中华人民共和国宪法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_862d13e5b518_1 : Rule :=
  ⟨"保障散居少数民族的合法权益", "维护和发展平等、团结、互助、和谐的社会主义民族关系", ["促进各民族的共同繁荣"], (some "根据《中华人民共和国宪法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_862d13e5b518_1 (e : Evidence) :
    review check_862d13e5b518_1 e = .allSupported ↔ aligned check_862d13e5b518_1 e :=
  allSupported_iff check_862d13e5b518_1 e
example : tests check_862d13e5b518_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第一条（节选）　为了保障旅游者和旅游经营者合法权益，保护和合理利用旅游资源，规范旅游市场秩序，促进旅游业科学发展，根据《中华人民共和国旅游法》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1ee77ccddae_1 : Rule :=
  ⟨"保障旅游者和旅游经营者合法权益", "保护和合理利用旅游资源", ["规范旅游市场秩序", "促进旅游业科学发展"], (some "根据《中华人民共和国旅游法》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f1ee77ccddae_1 (e : Evidence) :
    review check_f1ee77ccddae_1 e = .allSupported ↔ aligned check_f1ee77ccddae_1 e :=
  allSupported_iff check_f1ee77ccddae_1 e
example : tests check_f1ee77ccddae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效开发、利用和保护无线电频谱资源，保证无线电业务的正常进行，服务经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国无线电管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4f7a9a06d81_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效开发、利用和保护无线电频谱资源", "保证无线电业务的正常进行", "服务经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国无线电管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f4f7a9a06d81_1 (e : Evidence) :
    review check_f4f7a9a06d81_1 e = .allSupported ↔ aligned check_f4f7a9a06d81_1 e :=
  allSupported_iff check_f4f7a9a06d81_1 e
example : tests check_f4f7a9a06d81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，加强基层民主政治建设，根据《中华人民共和国村民委员会组织法》等法律的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_1fce0984abe0_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", ["加强基层民主政治建设"], (some "根据《中华人民共和国村民委员会组织法》等法律的规定"), (some "结合本省实际")⟩
theorem rule_1fce0984abe0_1 (e : Evidence) :
    review check_1fce0984abe0_1 e = .allSupported ↔ aligned check_1fce0984abe0_1 e :=
  allSupported_iff check_1fce0984abe0_1 e
example : tests check_1fce0984abe0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第一条（节选）　为加强林业管理，保护、培育和合理利用森林资源，充分发挥森林效益，根据《中华人民共和国森林法》（以下简称《森林法》）和《中华人民共和国森林法实施条例》（以下简称《实施条例》）的规定，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_f689939c800a_1 : Rule :=
  ⟨"加强林业管理", "保护、培育和合理利用森林资源", ["充分发挥森林效益"], (some "根据《中华人民共和国森林法》（以下简称《森林法》）和《中华人民共和国森林法实施条例》（以下简称《实施条例》）的规定"), (some "结合我省实际")⟩
theorem rule_f689939c800a_1 (e : Evidence) :
    review check_f689939c800a_1 e = .allSupported ↔ aligned check_f689939c800a_1 e :=
  allSupported_iff check_f689939c800a_1 e
example : tests check_f689939c800a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第一条（节选）　为了加强林地的管理和保护，促进林业发展，根据《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国土地管理法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5379a1fe1a7_1 : Rule :=
  ⟨"加强林地的管理和保护", "促进林业发展", [], (some "根据《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国土地管理法》的有关规定"), (some "结合本省实际")⟩
theorem rule_c5379a1fe1a7_1 (e : Evidence) :
    review check_c5379a1fe1a7_1 e = .allSupported ↔ aligned check_c5379a1fe1a7_1 e :=
  allSupported_iff check_c5379a1fe1a7_1 e
example : tests check_c5379a1fe1a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案事业现代化，服务保障经济社会高质量发展，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_068a878dedaa_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进档案事业现代化", "服务保障经济社会高质量发展"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_068a878dedaa_1 (e : Evidence) :
    review check_068a878dedaa_1 e = .allSupported ↔ aligned check_068a878dedaa_1 e :=
  allSupported_iff check_068a878dedaa_1 e
example : tests check_068a878dedaa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第一条（节选）　为了预防和扑救森林火灾，保护森林资源，维护自然生态平衡和公共安全，根据国家法律法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92b41408f060_1 : Rule :=
  ⟨"预防和扑救森林火灾", "保护森林资源", ["维护自然生态平衡和公共安全"], (some "根据国家法律法规的有关规定"), (some "结合本省实际")⟩
theorem rule_92b41408f060_1 (e : Evidence) :
    review check_92b41408f060_1 e = .allSupported ↔ aligned check_92b41408f060_1 e :=
  allSupported_iff check_92b41408f060_1 e
example : tests check_92b41408f060_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第一条（节选）　为了加强民用建筑节能管理，提高能源利用效率，建设资源节约型和环境友好型社会，根据《中华人民共和国节约能源法》、《民用建筑节能条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb0208c26ead_1 : Rule :=
  ⟨"加强民用建筑节能管理", "提高能源利用效率", ["建设资源节约型和环境友好型社会"], (some "根据《中华人民共和国节约能源法》、《民用建筑节能条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_eb0208c26ead_1 (e : Evidence) :
    review check_eb0208c26ead_1 e = .allSupported ↔ aligned check_eb0208c26ead_1 e :=
  allSupported_iff check_eb0208c26ead_1 e
example : tests check_eb0208c26ead_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第一条（节选）　为了加强对民用机场的净空保护，保障民用航空安全和人民生命财产安全，根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4fdb04e05a8_1 : Rule :=
  ⟨"加强对民用机场的净空保护", "保障民用航空安全和人民生命财产安全", [], (some "根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d4fdb04e05a8_1 (e : Evidence) :
    review check_d4fdb04e05a8_1 e = .allSupported ↔ aligned check_d4fdb04e05a8_1 e :=
  allSupported_iff check_d4fdb04e05a8_1 e
example : tests check_d4fdb04e05a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第一条（节选）　为了有效保护和合理利用气候资源，满足公众对优美生态环境的需要，促进经济高质量发展，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《气象灾害防御条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_abc73e5515db_1 : Rule :=
  ⟨"有效保护和合理利用气候资源", "满足公众对优美生态环境的需要", ["促进经济高质量发展"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《气象灾害防御条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_abc73e5515db_1 (e : Evidence) :
    review check_abc73e5515db_1 e = .allSupported ↔ aligned check_abc73e5515db_1 e :=
  allSupported_iff check_abc73e5515db_1 e
example : tests check_abc73e5515db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第一条（节选）　为了防治水污染，保护和改善水环境，保障用水安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_11584eabb1f8_1 : Rule :=
  ⟨"防治水污染", "保护和改善水环境", ["保障用水安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_11584eabb1f8_1 (e : Evidence) :
    review check_11584eabb1f8_1 e = .allSupported ↔ aligned check_11584eabb1f8_1 e :=
  allSupported_iff check_11584eabb1f8_1 e
example : tests check_11584eabb1f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第一条（节选）　为了规范水路交通活动，保障水上交通安全，建设长江中游航运中心，促进水路交通事业高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国航道法》、《中华人民共和国港口法》、《国内水路运输管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e49b8e8a7f1_1 : Rule :=
  ⟨"规范水路交通活动", "保障水上交通安全", ["建设长江中游航运中心", "促进水路交通事业高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国航道法》、《中华人民共和国港口法》、《国内水路运输管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9e49b8e8a7f1_1 (e : Evidence) :
    review check_9e49b8e8a7f1_1 e = .allSupported ↔ aligned check_9e49b8e8a7f1_1 e :=
  allSupported_iff check_9e49b8e8a7f1_1 e
example : tests check_9e49b8e8a7f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第一条（节选）　为了保护和改善汉江流域水环境，防治水污染，保障饮用水安全和公众健康，促进绿色发展和高质量发展，推进生态文明建设，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c678db679fa1_1 : Rule :=
  ⟨"保护和改善汉江流域水环境", "防治水污染", ["保障饮用水安全和公众健康", "促进绿色发展和高质量发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c678db679fa1_1 (e : Evidence) :
    review check_c678db679fa1_1 e = .allSupported ↔ aligned check_c678db679fa1_1 e :=
  allSupported_iff check_c678db679fa1_1 e
example : tests check_c678db679fa1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第一条（节选）　为了加强河道采砂管理，保障河势稳定和防洪、通航安全，推进长江经济带生态环境保护，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4eae8bf072a2_1 : Rule :=
  ⟨"加强河道采砂管理", "保障河势稳定和防洪、通航安全", ["推进长江经济带生态环境保护"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国河道管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4eae8bf072a2_1 (e : Evidence) :
    review check_4eae8bf072a2_1 e = .allSupported ↔ aligned check_4eae8bf072a2_1 e :=
  allSupported_iff check_4eae8bf072a2_1 e
example : tests check_4eae8bf072a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第一条（节选）　为了促进法制宣传教育工作的制度化、规范化，提高公民的法律素质，推进各项事业的依法治理，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aee6523730c0_1 : Rule :=
  ⟨"促进法制宣传教育工作的制度化、规范化", "提高公民的法律素质", ["推进各项事业的依法治理"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_aee6523730c0_1 (e : Evidence) :
    review check_aee6523730c0_1 e = .allSupported ↔ aligned check_aee6523730c0_1 e :=
  allSupported_iff check_aee6523730c0_1 e
example : tests check_aee6523730c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第一条（节选）　为了加强和规范法律援助工作，保障经济困难公民和其他符合法定条件的公民获得法律服务和帮助，促进社会公平正义与和谐社会建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_09bf010a5a0e_1 : Rule :=
  ⟨"加强和规范法律援助工作", "保障经济困难公民和其他符合法定条件的公民获得法律服务和帮助", ["促进社会公平正义与和谐社会建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_09bf010a5a0e_1 (e : Evidence) :
    review check_09bf010a5a0e_1 e = .allSupported ↔ aligned check_09bf010a5a0e_1 e :=
  allSupported_iff check_09bf010a5a0e_1 e
example : tests check_09bf010a5a0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第一条（节选）　为了保障流动人口的合法权益，加强流动人口服务和管理工作，维护社会和谐稳定，促进经济社会协调发展，根据法律、行政法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_176346ce7c47_1 : Rule :=
  ⟨"保障流动人口的合法权益", "加强流动人口服务和管理工作", ["维护社会和谐稳定", "促进经济社会协调发展"], (some "根据法律、行政法规的有关规定"), (some "结合本省实际")⟩
theorem rule_176346ce7c47_1 (e : Evidence) :
    review check_176346ce7c47_1 e = .allSupported ↔ aligned check_176346ce7c47_1 e :=
  allSupported_iff check_176346ce7c47_1 e
example : tests check_176346ce7c47_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、社会发展服务，根据《中华人民共和国测绘法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee0d4604dfa3_1 : Rule :=
  ⟨"加强测绘管理", "促进测绘事业发展", ["保障测绘事业为经济建设、社会发展服务"], (some "根据《中华人民共和国测绘法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ee0d4604dfa3_1 (e : Evidence) :
    review check_ee0d4604dfa3_1 e = .allSupported ↔ aligned check_ee0d4604dfa3_1 e :=
  allSupported_iff check_ee0d4604dfa3_1 e
example : tests check_ee0d4604dfa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_95bd2cc527c3_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_95bd2cc527c3_1 (e : Evidence) :
    review check_95bd2cc527c3_1 e = .allSupported ↔ aligned check_95bd2cc527c3_1 e :=
  allSupported_iff check_95bd2cc527c3_1 e
example : tests check_95bd2cc527c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0292a1a33743_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0292a1a33743_1 (e : Evidence) :
    review check_0292a1a33743_1 e = .allSupported ↔ aligned check_0292a1a33743_1 e :=
  allSupported_iff check_0292a1a33743_1 e
example : tests check_0292a1a33743_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第一条（节选）　为了保护和改善清江流域水生态环境，防治水污染，保障饮用水安全和公众健康，推进生态文明建设，促进绿色发展和高质量发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c29499afb362_1 : Rule :=
  ⟨"保护和改善清江流域水生态环境", "防治水污染", ["保障饮用水安全和公众健康", "推进生态文明建设", "促进绿色发展和高质量发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c29499afb362_1 (e : Evidence) :
    review check_c29499afb362_1 e = .allSupported ↔ aligned check_c29499afb362_1 e :=
  allSupported_iff check_c29499afb362_1 e
example : tests check_c29499afb362_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第一条（节选）　为了加强湖泊保护，防止湖泊面积减少和水质污染，保障湖泊功能，保护和改善湖泊生态环境，促进经济社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6386d3bf255_1 : Rule :=
  ⟨"加强湖泊保护", "防止湖泊面积减少和水质污染", ["保障湖泊功能", "保护和改善湖泊生态环境", "促进经济社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a6386d3bf255_1 (e : Evidence) :
    review check_a6386d3bf255_1 e = .allSupported ↔ aligned check_a6386d3bf255_1 e :=
  allSupported_iff check_a6386d3bf255_1 e
example : tests check_a6386d3bf255_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气市场秩序，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气经营企业和燃气用户的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b1bd60fbc4c_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["规范燃气市场秩序", "防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气经营企业和燃气用户的合法权益", "促进燃气事业高质量发展"], (some "根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1b1bd60fbc4c_1 (e : Evidence) :
    review check_1b1bd60fbc4c_1 e = .allSupported ↔ aligned check_1b1bd60fbc4c_1 e :=
  allSupported_iff check_1b1bd60fbc4c_1 e
example : tests check_1b1bd60fbc4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第一条（节选）　为了加强爱国卫生工作，保护公民身体健康，促进社会主义精神文明和物质文明建设，根据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b9720f8ac2b_1 : Rule :=
  ⟨"加强爱国卫生工作", "保护公民身体健康", ["促进社会主义精神文明和物质文明建设"], (some "根据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_9b9720f8ac2b_1 (e : Evidence) :
    review check_9b9720f8ac2b_1 e = .allSupported ↔ aligned check_9b9720f8ac2b_1 e :=
  allSupported_iff check_9b9720f8ac2b_1 e
example : tests check_9b9720f8ac2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第一条（节选）　为了维护业主和物业服务企业的合法权益，规范物业服务和监督管理活动，营造安全、舒适、文明、和谐的生活和工作环境，根据《中华人民共和国物权法》、《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_298c3d502484_1 : Rule :=
  ⟨"维护业主和物业服务企业的合法权益", "规范物业服务和监督管理活动", ["营造安全、舒适、文明、和谐的生活和工作环境"], (some "根据《中华人民共和国物权法》、《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_298c3d502484_1 (e : Evidence) :
    review check_298c3d502484_1 e = .allSupported ↔ aligned check_298c3d502484_1 e :=
  allSupported_iff check_298c3d502484_1 e
example : tests check_298c3d502484_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第一条（节选）　为了保障电力建设和生产顺利进行，维护社会公共安全和公共利益，保护人民群众生命财产安全，促进经济社会和谐发展，根据《中华人民共和国电力法》、《电力设施保护条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1bdfdbe77caf_1 : Rule :=
  ⟨"保障电力建设和生产顺利进行", "维护社会公共安全和公共利益", ["保护人民群众生命财产安全", "促进经济社会和谐发展"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_1bdfdbe77caf_1 (e : Evidence) :
    review check_1bdfdbe77caf_1 e = .allSupported ↔ aligned check_1bdfdbe77caf_1 e :=
  allSupported_iff check_1bdfdbe77caf_1 e
example : tests check_1bdfdbe77caf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第一条（节选）　为了加强电梯安全工作，保障人身和财产安全，提高人民生活品质，根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_12ea15f0c5c4_1 : Rule :=
  ⟨"加强电梯安全工作", "保障人身和财产安全", ["提高人民生活品质"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_12ea15f0c5c4_1 (e : Evidence) :
    review check_12ea15f0c5c4_1 e = .allSupported ↔ aligned check_12ea15f0c5c4_1 e :=
  allSupported_iff check_12ea15f0c5c4_1 e
example : tests check_12ea15f0c5c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第一条（节选）　为了促进知识产权创造与运用，加强知识产权保护，提升知识产权管理与服务能力，激发创新创造活力，推进知识产权强省建设，推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_770b46c47394_1 : Rule :=
  ⟨"促进知识产权创造与运用", "加强知识产权保护", ["提升知识产权管理与服务能力", "激发创新创造活力", "推进知识产权强省建设", "推动高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_770b46c47394_1 (e : Evidence) :
    review check_770b46c47394_1 e = .allSupported ↔ aligned check_770b46c47394_1 e :=
  allSupported_iff check_770b46c47394_1 e
example : tests check_770b46c47394_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第一条（节选）　为了加强石家河遗址的保护，传承弘扬长江文化和荆楚文化，推进长江文明溯源研究和传播展示，根据《中华人民共和国文物保护法》等有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_a11a0060db5d_1 : Rule :=
  ⟨"加强石家河遗址的保护", "传承弘扬长江文化和荆楚文化", ["推进长江文明溯源研究和传播展示"], (some "根据《中华人民共和国文物保护法》等有关法律、法规"), (some "结合实际")⟩
theorem rule_a11a0060db5d_1 (e : Evidence) :
    review check_a11a0060db5d_1 e = .allSupported ↔ aligned check_a11a0060db5d_1 e :=
  allSupported_iff check_a11a0060db5d_1 e
example : tests check_a11a0060db5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第一条（节选）　为加强矿产资源开采管理，保护国家矿产资源，保障采矿权人的合法权益，促进矿业发展，根据《中华人民共和国矿产资源法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5816917c217b_1 : Rule :=
  ⟨"加强矿产资源开采管理", "保护国家矿产资源", ["保障采矿权人的合法权益", "促进矿业发展"], (some "根据《中华人民共和国矿产资源法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5816917c217b_1 (e : Evidence) :
    review check_5816917c217b_1 e = .allSupported ↔ aligned check_5816917c217b_1 e :=
  allSupported_iff check_5816917c217b_1 e
example : tests check_5816917c217b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第一条（节选）　为了保护和改善生态环境，加强磷石膏污染防治，推进磷石膏综合利用，促进磷化工产业高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国循环经济促进法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_218f6b4eadcd_1 : Rule :=
  ⟨"保护和改善生态环境", "加强磷石膏污染防治", ["推进磷石膏综合利用", "促进磷化工产业高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国循环经济促进法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_218f6b4eadcd_1 (e : Evidence) :
    review check_218f6b4eadcd_1 e = .allSupported ↔ aligned check_218f6b4eadcd_1 e :=
  allSupported_iff check_218f6b4eadcd_1 e
example : tests check_218f6b4eadcd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第一条（节选）　为了规范社会信用信息管理，促进社会信用体系建设，营造诚实守信的社会环境，保障社会信用信息安全和信用主体合法权益，实现社会信用信息共享，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b9207781be9_1 : Rule :=
  ⟨"规范社会信用信息管理", "促进社会信用体系建设", ["营造诚实守信的社会环境", "保障社会信用信息安全和信用主体合法权益", "实现社会信用信息共享"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6b9207781be9_1 (e : Evidence) :
    review check_6b9207781be9_1 e = .allSupported ↔ aligned check_6b9207781be9_1 e :=
  allSupported_iff check_6b9207781be9_1 e
example : tests check_6b9207781be9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第一条（节选）　为了促进科学技术进步，实施科教兴省、人才强省战略，保障科学技术协会（以下简称科协）依法开展活动，发挥科技工作者的作用，根据《中华人民共和国科学技术进步法》、《中华人民共和国科学技术普及法》和其他有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bdaaecb9f166_1 : Rule :=
  ⟨"促进科学技术进步", "实施科教兴省、人才强省战略", ["保障科学技术协会（以下简称科协）依法开展活动", "发挥科技工作者的作用"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国科学技术普及法》和其他有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_bdaaecb9f166_1 (e : Evidence) :
    review check_bdaaecb9f166_1 e = .allSupported ↔ aligned check_bdaaecb9f166_1 e :=
  allSupported_iff check_bdaaecb9f166_1 e
example : tests check_bdaaecb9f166_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民的科学文化素质，促进科教兴鄂，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》和其他法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4ddbfb06af1_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民的科学文化素质", ["促进科教兴鄂", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和其他法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b4ddbfb06af1_1 (e : Evidence) :
    review check_b4ddbfb06af1_1 e = .allSupported ↔ aligned check_b4ddbfb06af1_1 e :=
  allSupported_iff check_b4ddbfb06af1_1 e
example : tests check_b4ddbfb06af1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，加快科技强省建设，推进高水平科技自立自强，培育和发展新质生产力，建设全国构建新发展格局先行区，根据《中华人民共和国科学技术进步法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5e8166d7f08_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["加快科技强省建设", "推进高水平科技自立自强", "培育和发展新质生产力", "建设全国构建新发展格局先行区"], (some "根据《中华人民共和国科学技术进步法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5e8166d7f08_1 (e : Evidence) :
    review check_b5e8166d7f08_1 e = .allSupported ↔ aligned check_b5e8166d7f08_1 e :=
  allSupported_iff check_b5e8166d7f08_1 e
example : tests check_b5e8166d7f08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，培育和践行社会主义核心价值观，弘扬红十字精神，保障和规范红十字会依法履行职责，发展红十字事业，根据《中华人民共和国红十字会法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bf31ff8f023_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["培育和践行社会主义核心价值观", "弘扬红十字精神", "保障和规范红十字会依法履行职责", "发展红十字事业"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0bf31ff8f023_1 (e : Evidence) :
    review check_0bf31ff8f023_1 e = .allSupported ↔ aligned check_0bf31ff8f023_1 e :=
  allSupported_iff check_0bf31ff8f023_1 e
example : tests check_0bf31ff8f023_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第一条（节选）　为保障统计资料的准确、及时和全面，发挥统计在了解国情国力、指导国民经济和社会发展中的重要作用，适应社会主义市场经济和社会发展的需要，根据《中华人民共和国统计法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a92d71086f35_1 : Rule :=
  ⟨"保障统计资料的准确、及时和全面", "发挥统计在了解国情国力、指导国民经济和社会发展中的重要作用", ["适应社会主义市场经济和社会发展的需要"], (some "根据《中华人民共和国统计法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a92d71086f35_1 (e : Evidence) :
    review check_a92d71086f35_1 e = .allSupported ↔ aligned check_a92d71086f35_1 e :=
  allSupported_iff check_a92d71086f35_1 e
example : tests check_a92d71086f35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第一条（节选）　为了保障老年人继续受教育的权利，促进老年教育事业发展，积极应对人口老龄化，根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8543bf344ec_1 : Rule :=
  ⟨"保障老年人继续受教育的权利", "促进老年教育事业发展", ["积极应对人口老龄化"], (some "根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f8543bf344ec_1 (e : Evidence) :
    review check_f8543bf344ec_1 e = .allSupported ↔ aligned check_f8543bf344ec_1 e :=
  allSupported_iff check_f8543bf344ec_1 e
example : tests check_f8543bf344ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第一条（节选）　为了保护耕地资源和农业生态环境，提高耕地质量，促进农业现代化和可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》、《中华人民共和国土地管理法》和《基本农田保护条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfd734c6c040_1 : Rule :=
  ⟨"保护耕地资源和农业生态环境", "提高耕地质量", ["促进农业现代化和可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》、《中华人民共和国土地管理法》和《基本农田保护条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bfd734c6c040_1 (e : Evidence) :
    review check_bfd734c6c040_1 e = .allSupported ↔ aligned check_bfd734c6c040_1 e :=
  allSupported_iff check_bfd734c6c040_1 e
example : tests check_bfd734c6c040_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第一条（节选）　为了推进水资源节约集约利用，保障水安全，促进生态文明建设和高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《节约用水条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc94d2a8ca32_1 : Rule :=
  ⟨"推进水资源节约集约利用", "保障水安全", ["促进生态文明建设和高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《节约用水条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bc94d2a8ca32_1 (e : Evidence) :
    review check_bc94d2a8ca32_1 e = .allSupported ↔ aligned check_bc94d2a8ca32_1 e :=
  allSupported_iff check_bc94d2a8ca32_1 e
example : tests check_bc94d2a8ca32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第一条（节选）　为了加强对英雄烈士的保护，维护社会公共利益，传承和弘扬英雄烈士精神、爱国主义精神，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴中国梦的强大精神力量，根据《中华人民共和国英雄烈士保护法》、《烈士褒扬条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ebb28f10c8a3_1 : Rule :=
  ⟨"加强对英雄烈士的保护", "维护社会公共利益", ["传承和弘扬英雄烈士精神、爱国主义精神", "培育和践行社会主义核心价值观", "激发实现中华民族伟大复兴中国梦的强大精神力量"], (some "根据《中华人民共和国英雄烈士保护法》、《烈士褒扬条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ebb28f10c8a3_1 (e : Evidence) :
    review check_ebb28f10c8a3_1 e = .allSupported ↔ aligned check_ebb28f10c8a3_1 e :=
  allSupported_iff check_ebb28f10c8a3_1 e
example : tests check_ebb28f10c8a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第一条（节选）　为了加强血吸虫病防治（以下简称血防）工作，保障人体健康、动物健康和公共卫生，促进经济社会发展，根据国家有关法律、行政法规的规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a961b5359b9_1 : Rule :=
  ⟨"加强血吸虫病防治（以下简称血防）工作", "保障人体健康、动物健康和公共卫生", ["促进经济社会发展"], (some "根据国家有关法律、行政法规的规定"), (some "结合我省实际")⟩
theorem rule_3a961b5359b9_1 (e : Evidence) :
    review check_3a961b5359b9_1 e = .allSupported ↔ aligned check_3a961b5359b9_1 e :=
  allSupported_iff check_3a961b5359b9_1 e
example : tests check_3a961b5359b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第一条（节选）　为了加强行政事业性国有资产管理与监督，健全国有资产监督管理体制机制，保障职能履行和事业发展需要，维护国有资产安全，根据《中华人民共和国预算法》、《行政事业性国有资产管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c95021a4b8fc_1 : Rule :=
  ⟨"加强行政事业性国有资产管理与监督", "健全国有资产监督管理体制机制", ["保障职能履行和事业发展需要", "维护国有资产安全"], (some "根据《中华人民共和国预算法》、《行政事业性国有资产管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c95021a4b8fc_1 (e : Evidence) :
    review check_c95021a4b8fc_1 e = .allSupported ↔ aligned check_c95021a4b8fc_1 e :=
  allSupported_iff check_c95021a4b8fc_1 e
example : tests check_c95021a4b8fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护消费者和经营者的合法权益，维护社会主义市场经济秩序，根据《中华人民共和国计量法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_419863ec2cee_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["保护消费者和经营者的合法权益", "维护社会主义市场经济秩序"], (some "根据《中华人民共和国计量法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_419863ec2cee_1 (e : Evidence) :
    review check_419863ec2cee_1 e = .allSupported ↔ aligned check_419863ec2cee_1 e :=
  allSupported_iff check_419863ec2cee_1 e
example : tests check_419863ec2cee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第一条（节选）　为了实施质量强国战略，加快质量强省建设，培育和发展新质生产力，促进经济社会高质量发展，根据《中华人民共和国产品质量法》、《建设工程质量管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d187b069b10_1 : Rule :=
  ⟨"实施质量强国战略", "加快质量强省建设", ["培育和发展新质生产力", "促进经济社会高质量发展"], (some "根据《中华人民共和国产品质量法》、《建设工程质量管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6d187b069b10_1 (e : Evidence) :
    review check_6d187b069b10_1 e = .allSupported ↔ aligned check_6d187b069b10_1 e :=
  allSupported_iff check_6d187b069b10_1 e
example : tests check_6d187b069b10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第一条（节选）　为了合理利用资源，提高资源利用效益，保护生态环境，促进经济和社会可持续发展，根据国家法律法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e422418cc69_1 : Rule :=
  ⟨"合理利用资源", "提高资源利用效益", ["保护生态环境", "促进经济和社会可持续发展"], (some "根据国家法律法规的有关规定"), (some "结合本省实际")⟩
theorem rule_1e422418cc69_1 (e : Evidence) :
    review check_1e422418cc69_1 e = .allSupported ↔ aligned check_1e422418cc69_1 e :=
  allSupported_iff check_1e422418cc69_1 e
example : tests check_1e422418cc69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第一条（节选）　为了保障邮政普遍服务，规范和促进快递服务发展，维护邮政通信与信息安全，保护通信自由、通信秘密和用户合法权益，加强对邮政市场的监督管理，根据《中华人民共和国邮政法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c9507505cfe_1 : Rule :=
  ⟨"保障邮政普遍服务", "规范和促进快递服务发展", ["维护邮政通信与信息安全", "保护通信自由、通信秘密和用户合法权益", "加强对邮政市场的监督管理"], (some "根据《中华人民共和国邮政法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2c9507505cfe_1 (e : Evidence) :
    review check_2c9507505cfe_1 e = .allSupported ↔ aligned check_2c9507505cfe_1 e :=
  allSupported_iff check_2c9507505cfe_1 e
example : tests check_2c9507505cfe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路安全和畅通，保护人身和财产安全，根据《中华人民共和国安全生产法》、《中华人民共和国铁路法》、《铁路安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_de1fa597a792_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路安全和畅通", ["保护人身和财产安全"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国铁路法》、《铁路安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_de1fa597a792_1 (e : Evidence) :
    review check_de1fa597a792_1 e = .allSupported ↔ aligned check_de1fa597a792_1 e :=
  allSupported_iff check_de1fa597a792_1 e
example : tests check_de1fa597a792_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第一条（节选）　为了加强船舶污染防治，保护长江流域生态环境，促进长江经济带高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dcb054b2bcb_1 : Rule :=
  ⟨"加强船舶污染防治", "保护长江流域生态环境", ["促进长江经济带高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5dcb054b2bcb_1 (e : Evidence) :
    review check_5dcb054b2bcb_1 e = .allSupported ↔ aligned check_5dcb054b2bcb_1 e :=
  allSupported_iff check_5dcb054b2bcb_1 e
example : tests check_5dcb054b2bcb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第一条（节选）　为了防御雷电灾害，保护公民的人身、财产安全和社会公共安全，促进经济建设和社会发展，根据《中华人民共和国气象法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0be4e1b69f9a_1 : Rule :=
  ⟨"防御雷电灾害", "保护公民的人身、财产安全和社会公共安全", ["促进经济建设和社会发展"], (some "根据《中华人民共和国气象法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0be4e1b69f9a_1 (e : Evidence) :
    review check_0be4e1b69f9a_1 e = .allSupported ↔ aligned check_0be4e1b69f9a_1 e :=
  allSupported_iff check_0be4e1b69f9a_1 e
example : tests check_0be4e1b69f9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，推动文化强省建设，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2bdfbe7f95fd_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作", ["推动文化强省建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_2bdfbe7f95fd_1 (e : Evidence) :
    review check_2bdfbe7f95fd_1 e = .allSupported ↔ aligned check_2bdfbe7f95fd_1 e :=
  allSupported_iff check_2bdfbe7f95fd_1 e
example : tests check_2bdfbe7f95fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第一条（节选）　为了有效保护和合理利用风景名胜资源，加强和规范风景名胜区管理，满足公众对优美生态环境的需要，根据国务院《风景名胜区条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb41621a16cb_1 : Rule :=
  ⟨"有效保护和合理利用风景名胜资源", "加强和规范风景名胜区管理", ["满足公众对优美生态环境的需要"], (some "根据国务院《风景名胜区条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bb41621a16cb_1 (e : Evidence) :
    review check_bb41621a16cb_1 e = .allSupported ↔ aligned check_bb41621a16cb_1 e :=
  allSupported_iff check_bb41621a16cb_1 e
example : tests check_bb41621a16cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》以及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73230c315ebb_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》以及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_73230c315ebb_1 (e : Evidence) :
    review check_73230c315ebb_1 e = .allSupported ↔ aligned check_73230c315ebb_1 e :=
  allSupported_iff check_73230c315ebb_1 e
example : tests check_73230c315ebb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第一条（节选）　为规范高速公路管理，保障高速公路安全畅通，维护高速公路投资者、经营者和使用者的合法权益，充分发挥其经济效益和社会效益，根据《中华人民共和国公路法》和其他有关法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3ba3e7c2f82_1 : Rule :=
  ⟨"规范高速公路管理", "保障高速公路安全畅通", ["维护高速公路投资者、经营者和使用者的合法权益", "充分发挥其经济效益和社会效益"], (some "根据《中华人民共和国公路法》和其他有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_b3ba3e7c2f82_1 (e : Evidence) :
    review check_b3ba3e7c2f82_1 e = .allSupported ↔ aligned check_b3ba3e7c2f82_1 e :=
  allSupported_iff check_b3ba3e7c2f82_1 e
example : tests check_b3ba3e7c2f82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第一条（节选）　为了规范神农架国家公园管理和服务活动，保护神农架自然生态系统的原真性和完整性，保障国家生态安全，促进生态文明建设，依据有关法律、行政法规和国家《建立国家公园体制总体方案》，制定本条例。
并列立法目的与制定依据
-/
def check_c51764d30e3d_1 : Rule :=
  ⟨"规范神农架国家公园管理和服务活动", "保护神农架自然生态系统的原真性和完整性", ["保障国家生态安全", "促进生态文明建设"], (some "依据有关法律、行政法规和国家《建立国家公园体制总体方案》"), none⟩
theorem rule_c51764d30e3d_1 (e : Evidence) :
    review check_c51764d30e3d_1 e = .allSupported ↔ aligned check_c51764d30e3d_1 e :=
  allSupported_iff check_c51764d30e3d_1 e
example : tests check_c51764d30e3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
