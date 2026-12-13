import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第一条（节选）　为了推进和保障中国（黑龙江）自由贸易试验区建设和发展，支持大胆探索、先行先试，更好发挥构筑我国向北开放新高地的示范带动作用，根据有关法律、行政法规和国务院批准的《中国（黑龙江）自由贸易试验区总体方案》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_113d7b3ae463_1 : Rule :=
  ⟨"推进和保障中国（黑龙江）自由贸易试验区建设和发展", "支持大胆探索、先行先试", ["更好发挥构筑我国向北开放新高地的示范带动作用"], (some "根据有关法律、行政法规和国务院批准的《中国（黑龙江）自由贸易试验区总体方案》"), (some "结合本省实际")⟩
theorem rule_113d7b3ae463_1 (e : Evidence) :
    review check_113d7b3ae463_1 e = .allSupported ↔ aligned check_113d7b3ae463_1 e :=
  allSupported_iff check_113d7b3ae463_1 e
example : tests check_113d7b3ae463_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第一条（节选）　为保护专利权，维护专利申请人、专利权人的合法权益和社会公共利益，鼓励发明创造、技术创新，推动科技进步和经济社会发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5798946539f6_1 : Rule :=
  ⟨"保护专利权", "维护专利申请人、专利权人的合法权益和社会公共利益", ["鼓励发明创造、技术创新", "推动科技进步和经济社会发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5798946539f6_1 (e : Evidence) :
    review check_5798946539f6_1 e = .allSupported ↔ aligned check_5798946539f6_1 e :=
  allSupported_iff check_5798946539f6_1 e
example : tests check_5798946539f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第一条（节选）　为了全面实施乡村振兴战略，推进农业强省建设，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，推进乡村全面振兴，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2774f6746c99_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "推进农业强省建设", ["促进农业全面升级、农村全面进步、农民全面发展", "加快农业农村现代化", "推进乡村全面振兴"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2774f6746c99_1 (e : Evidence) :
    review check_2774f6746c99_1 e = .allSupported ↔ aligned check_2774f6746c99_1 e :=
  allSupported_iff check_2774f6746c99_1 e
example : tests check_2774f6746c99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，充分发挥基层国家权力机关和人大代表作用，推进国家治理体系和治理能力现代化，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和其他有关法律法规，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a5e50f10c443_1 : Rule :=
  ⟨"坚持和完善人民代表大会制度", "充分发挥基层国家权力机关和人大代表作用", ["推进国家治理体系和治理能力现代化"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和其他有关法律法规"), (some "结合我省实际情况")⟩
theorem rule_a5e50f10c443_1 (e : Evidence) :
    review check_a5e50f10c443_1 e = .allSupported ↔ aligned check_a5e50f10c443_1 e :=
  allSupported_iff check_a5e50f10c443_1 e
example : tests check_a5e50f10c443_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第一条（节选）　为加强五大连池世界地质公园的保护，合理利用自然资源，保障五大连池世界地质公园的可持续发展，根据国家有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_c8471662bcb3_1 : Rule :=
  ⟨"加强五大连池世界地质公园的保护", "合理利用自然资源", ["保障五大连池世界地质公园的可持续发展"], (some "根据国家有关法律、法规的规定"), none⟩
theorem rule_c8471662bcb3_1 (e : Evidence) :
    review check_c8471662bcb3_1 e = .allSupported ↔ aligned check_c8471662bcb3_1 e :=
  allSupported_iff check_c8471662bcb3_1 e
example : tests check_c8471662bcb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第一条（节选）　为了做好省人民代表大会代表（以下简称代表）提出的建议、批评和意见的办理工作，保证代表依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ec88050963a_1 : Rule :=
  ⟨"做好省人民代表大会代表（以下简称代表）提出的建议、批评和意见的办理工作", "保证代表依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合我省实际")⟩
theorem rule_9ec88050963a_1 (e : Evidence) :
    review check_9ec88050963a_1 e = .allSupported ↔ aligned check_9ec88050963a_1 e :=
  allSupported_iff check_9ec88050963a_1 e
example : tests check_9ec88050963a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治省，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_56ec4f7d4708_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领、推动和保障作用", "全面推进依法治省"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的有关规定"), (some "结合本省实际")⟩
theorem rule_56ec4f7d4708_1 (e : Evidence) :
    review check_56ec4f7d4708_1 e = .allSupported ↔ aligned check_56ec4f7d4708_1 e :=
  allSupported_iff check_56ec4f7d4708_1 e
example : tests check_56ec4f7d4708_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，保障和规范省人民代表大会常务委员会（以下简称省人大常委会）大兴安岭地区工作委员会（以下简称地区人大工委）依法开展工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4327833460a0_1 : Rule :=
  ⟨"坚持和完善人民代表大会制度", "保障和规范省人民代表大会常务委员会（以下简称省人大常委会）大兴安岭地区工作委员会（以下简称地区人大工委）依法开展工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本省实际")⟩
theorem rule_4327833460a0_1 (e : Evidence) :
    review check_4327833460a0_1 e = .allSupported ↔ aligned check_4327833460a0_1 e :=
  allSupported_iff check_4327833460a0_1 e
example : tests check_4327833460a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第一条（节选）　为了保障职工行使民主管理权利，维护职工合法权益，促进企业、事业单位发展，根据宪法和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6093593b1cdf_1 : Rule :=
  ⟨"保障职工行使民主管理权利", "维护职工合法权益", ["促进企业、事业单位发展"], (some "根据宪法和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_6093593b1cdf_1 (e : Evidence) :
    review check_6093593b1cdf_1 e = .allSupported ↔ aligned check_6093593b1cdf_1 e :=
  allSupported_iff check_6093593b1cdf_1 e
example : tests check_6093593b1cdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护住宅物业管理相关主体的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、《物业管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2ed5c52b1e0_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护住宅物业管理相关主体的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e2ed5c52b1e0_1 (e : Evidence) :
    review check_e2ed5c52b1e0_1 e = .allSupported ↔ aligned check_e2ed5c52b1e0_1 e :=
  allSupported_iff check_e2ed5c52b1e0_1 e
example : tests check_e2ed5c52b1e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第一条（节选）　为促进体育事业的发展，增强人民体质，提高运动技术水平，推进社会主义物质文明和精神文明建设，根据《中华人民共和国体育法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb38994544c2_1 : Rule :=
  ⟨"促进体育事业的发展", "增强人民体质", ["提高运动技术水平", "推进社会主义物质文明和精神文明建设"], (some "根据《中华人民共和国体育法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_bb38994544c2_1 (e : Evidence) :
    review check_bb38994544c2_1 e = .allSupported ↔ aligned check_bb38994544c2_1 e :=
  allSupported_iff check_bb38994544c2_1 e
example : tests check_bb38994544c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第一条（节选）　为加强对体育经营活动的管理，繁荣和发展体育事业，根据《中华人民共和国体育法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb96892ab8e8_1 : Rule :=
  ⟨"加强对体育经营活动的管理", "繁荣和发展体育事业", [], (some "根据《中华人民共和国体育法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_cb96892ab8e8_1 (e : Evidence) :
    review check_cb96892ab8e8_1 e = .allSupported ↔ aligned check_cb96892ab8e8_1 e :=
  allSupported_iff check_cb96892ab8e8_1 e
example : tests check_cb96892ab8e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第一条（节选）　为了促进旅游业高质量发展，满足人民群众多样化、多层次旅游需求，发展全域旅游，建设旅游强省，根据《中华人民共和国旅游法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d49744e4d96_1 : Rule :=
  ⟨"促进旅游业高质量发展", "满足人民群众多样化、多层次旅游需求", ["发展全域旅游", "建设旅游强省"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1d49744e4d96_1 (e : Evidence) :
    review check_1d49744e4d96_1 e = .allSupported ↔ aligned check_1d49744e4d96_1 e :=
  allSupported_iff check_1d49744e4d96_1 e
example : tests check_1d49744e4d96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，实施创新驱动发展战略，推动经济社会发展，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2406d99cb28_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化活动", ["实施创新驱动发展战略", "推动经济社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e2406d99cb28_1 (e : Evidence) :
    review check_e2406d99cb28_1 e = .allSupported ↔ aligned check_e2406d99cb28_1 e :=
  allSupported_iff check_e2406d99cb28_1 e
example : tests check_e2406d99cb28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第一条（节选）　为增强全民绿化意识，推动全民义务植树活动开展，保护和改善环境，建设生态文明，根据有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4b01a578af5_1 : Rule :=
  ⟨"增强全民绿化意识", "推动全民义务植树活动开展", ["保护和改善环境", "建设生态文明"], (some "根据有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_b4b01a578af5_1 (e : Evidence) :
    review check_b4b01a578af5_1 e = .allSupported ↔ aligned check_b4b01a578af5_1 e :=
  allSupported_iff check_b4b01a578af5_1 e
example : tests check_b4b01a578af5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第一条（节选）　为加强对公路建设、养护和管理，加快公路事业发展，适应经济建设和人民生活需要，根据《中华人民共和国公路法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_847340ced319_1 : Rule :=
  ⟨"加强对公路建设、养护和管理", "加快公路事业发展", ["适应经济建设和人民生活需要"], (some "根据《中华人民共和国公路法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_847340ced319_1 (e : Evidence) :
    review check_847340ced319_1 e = .allSupported ↔ aligned check_847340ced319_1 e :=
  allSupported_iff check_847340ced319_1 e
example : tests check_847340ced319_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第一条（节选）　为了提高农产品品质和市场竞争力，培育农产品区域公用品牌，发挥农产品气候品质评价在农业高质量发展中的作用，根据《中华人民共和国气象法》、《中华人民共和国农业技术推广法》、《中华人民共和国农产品质量安全法》、《中华人民共和国商标法》等相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1fd2b37119a_1 : Rule :=
  ⟨"提高农产品品质和市场竞争力", "培育农产品区域公用品牌", ["发挥农产品气候品质评价在农业高质量发展中的作用"], (some "根据《中华人民共和国气象法》、《中华人民共和国农业技术推广法》、《中华人民共和国农产品质量安全法》、《中华人民共和国商标法》等相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d1fd2b37119a_1 (e : Evidence) :
    review check_d1fd2b37119a_1 e = .allSupported ↔ aligned check_d1fd2b37119a_1 e :=
  allSupported_iff check_d1fd2b37119a_1 e
example : tests check_d1fd2b37119a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第一条（节选）　为加强农村公路的规划、建设、养护和管理，适应农村经济社会发展和人民生活的需要，促进社会主义新农村建设，根据《中华人民共和国公路法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f51e910a6a9_1 : Rule :=
  ⟨"加强农村公路的规划、建设、养护和管理", "适应农村经济社会发展和人民生活的需要", ["促进社会主义新农村建设"], (some "根据《中华人民共和国公路法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9f51e910a6a9_1 (e : Evidence) :
    review check_9f51e910a6a9_1 e = .allSupported ↔ aligned check_9f51e910a6a9_1 e :=
  allSupported_iff check_9f51e910a6a9_1 e
example : tests check_9f51e910a6a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第一条（节选）　为了加快农村可再生能源开发利用，发展农村循环经济，改善农村生产生活条件和生态环境，促进农村经济和社会可持续发展，根据国家有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbffbd5cd8bd_1 : Rule :=
  ⟨"加快农村可再生能源开发利用", "发展农村循环经济", ["改善农村生产生活条件和生态环境", "促进农村经济和社会可持续发展"], (some "根据国家有关法律规定"), (some "结合本省实际")⟩
theorem rule_fbffbd5cd8bd_1 (e : Evidence) :
    review check_fbffbd5cd8bd_1 e = .allSupported ↔ aligned check_fbffbd5cd8bd_1 e :=
  allSupported_iff check_fbffbd5cd8bd_1 e
example : tests check_fbffbd5cd8bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第一条（节选）　为了引导和扶持农民专业合作社发展，保护农民专业合作社及其成员的合法权益，促进农业和农村经济的发展，推动现代农业建设，根据《中华人民共和国农民专业合作社法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d6745983cbc_1 : Rule :=
  ⟨"引导和扶持农民专业合作社发展", "保护农民专业合作社及其成员的合法权益", ["促进农业和农村经济的发展", "推动现代农业建设"], (some "根据《中华人民共和国农民专业合作社法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6d6745983cbc_1 (e : Evidence) :
    review check_6d6745983cbc_1 e = .allSupported ↔ aligned check_6d6745983cbc_1 e :=
  allSupported_iff check_6d6745983cbc_1 e
example : tests check_6d6745983cbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第一条（节选）　为加快发展农田水利事业，规范农田水利建设、管理和工程使用，改善农业生产条件，有效防御自然灾害，提高农业综合生产能力，根据《中华人民共和国水法》等有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_342de8a767b8_1 : Rule :=
  ⟨"加快发展农田水利事业", "规范农田水利建设、管理和工程使用", ["改善农业生产条件", "有效防御自然灾害", "提高农业综合生产能力"], (some "根据《中华人民共和国水法》等有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_342de8a767b8_1 (e : Evidence) :
    review check_342de8a767b8_1 e = .allSupported ↔ aligned check_342de8a767b8_1 e :=
  allSupported_iff check_342de8a767b8_1 e
example : tests check_342de8a767b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第一条（节选）　为规范和加强劳动保障监察工作，依法保护劳动关系双方的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87247e0a3ac6_1 : Rule :=
  ⟨"规范和加强劳动保障监察工作", "依法保护劳动关系双方的合法权益", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_87247e0a3ac6_1 (e : Evidence) :
    review check_87247e0a3ac6_1 e = .allSupported ↔ aligned check_87247e0a3ac6_1 e :=
  allSupported_iff check_87247e0a3ac6_1 e
example : tests check_87247e0a3ac6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第一条（节选）　为保护劳动者和用人单位的合法权益，发展和规范劳动力市场，促进就业，根据《中华人民共和国劳动法》和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_84da2867285b_1 : Rule :=
  ⟨"保护劳动者和用人单位的合法权益", "发展和规范劳动力市场", ["促进就业"], (some "根据《中华人民共和国劳动法》和国家有关规定"), (some "结合本省实际")⟩
theorem rule_84da2867285b_1 (e : Evidence) :
    review check_84da2867285b_1 e = .allSupported ↔ aligned check_84da2867285b_1 e :=
  allSupported_iff check_84da2867285b_1 e
example : tests check_84da2867285b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第一条（节选）　为维护供用电秩序，保障电网运行安全，保护供用电双方的合法权益，根据《中华人民共和国电力法》和有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad98c66443ab_1 : Rule :=
  ⟨"维护供用电秩序", "保障电网运行安全", ["保护供用电双方的合法权益"], (some "根据《中华人民共和国电力法》和有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_ad98c66443ab_1 (e : Evidence) :
    review check_ad98c66443ab_1 e = .allSupported ↔ aligned check_ad98c66443ab_1 e :=
  allSupported_iff check_ad98c66443ab_1 e
example : tests check_ad98c66443ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第一条（节选）　为加强对司法鉴定机构和司法鉴定人的管理，规范司法鉴定活动，提高司法公信力，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7757cac9279_1 : Rule :=
  ⟨"加强对司法鉴定机构和司法鉴定人的管理", "规范司法鉴定活动", ["提高司法公信力"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a7757cac9279_1 (e : Evidence) :
    review check_a7757cac9279_1 e = .allSupported ↔ aligned check_a7757cac9279_1 e :=
  allSupported_iff check_a7757cac9279_1 e
example : tests check_a7757cac9279_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，保障宪法和法律、法规全面有效实施，发挥备案审查制度维护法制统一的重要作用，根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f488c3c61add_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "保障宪法和法律、法规全面有效实施", ["发挥备案审查制度维护法制统一的重要作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_f488c3c61add_1 (e : Evidence) :
    review check_f488c3c61add_1 e = .allSupported ↔ aligned check_f488c3c61add_1 e :=
  allSupported_iff check_f488c3c61add_1 e
example : tests check_f488c3c61add_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第一条（节选）　为了保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论决定重大事项职权，提高讨论决定重大事项的科学化、民主化、法治化水平，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_bfd7338bf585_1 : Rule :=
  ⟨"保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论决定重大事项职权", "提高讨论决定重大事项的科学化、民主化、法治化水平", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律"), (some "结合本省实际")⟩
theorem rule_bfd7338bf585_1 (e : Evidence) :
    review check_bfd7338bf585_1 e = .allSupported ↔ aligned check_bfd7338bf585_1 e :=
  allSupported_iff check_bfd7338bf585_1 e
example : tests check_bfd7338bf585_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第一条（节选）　为了规范合同中的格式条款，防止滥用格式条款损害消费者的合法权益，促使经营者诚实守信，根据《中华人民共和国消费者权益保护法》、《中华人民共和国合同法》和相关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_89e90b813dbc_1 : Rule :=
  ⟨"规范合同中的格式条款", "防止滥用格式条款损害消费者的合法权益", ["促使经营者诚实守信"], (some "根据《中华人民共和国消费者权益保护法》、《中华人民共和国合同法》和相关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_89e90b813dbc_1 (e : Evidence) :
    review check_89e90b813dbc_1 e = .allSupported ↔ aligned check_89e90b813dbc_1 e :=
  allSupported_iff check_89e90b813dbc_1 e
example : tests check_89e90b813dbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第一条（节选）　为了保障和促进哈尔滨新区（以下简称新区）开发建设，推动新区经济社会高质量发展，实现国家赋予新区的战略定位和发展目标，根据有关法律、行政法规，结合本省和新区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f25e31399f35_1 : Rule :=
  ⟨"保障和促进哈尔滨新区（以下简称新区）开发建设", "推动新区经济社会高质量发展", ["实现国家赋予新区的战略定位和发展目标"], (some "根据有关法律、行政法规"), (some "结合本省和新区实际")⟩
theorem rule_f25e31399f35_1 (e : Evidence) :
    review check_f25e31399f35_1 e = .allSupported ↔ aligned check_f25e31399f35_1 e :=
  allSupported_iff check_f25e31399f35_1 e
example : tests check_f25e31399f35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第一条（节选）　为了加强哲学社会科学普及工作，提高公民的哲学社会科学素质和文明程度，促进人的全面发展和社会全面进步，根据宪法及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f36afe8b8b3_1 : Rule :=
  ⟨"加强哲学社会科学普及工作", "提高公民的哲学社会科学素质和文明程度", ["促进人的全面发展和社会全面进步"], (some "根据宪法及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0f36afe8b8b3_1 (e : Evidence) :
    review check_0f36afe8b8b3_1 e = .allSupported ↔ aligned check_0f36afe8b8b3_1 e :=
  allSupported_iff check_0f36afe8b8b3_1 e
example : tests check_0f36afe8b8b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染，节约和合理利用资源，保障公众健康，维护生态安全，推进生态文明建设，推动高质量发展、可持续振兴，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e85cf7fb87a_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染", ["节约和合理利用资源", "保障公众健康", "维护生态安全", "推进生态文明建设", "推动高质量发展、可持续振兴"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9e85cf7fb87a_1 (e : Evidence) :
    review check_9e85cf7fb87a_1 e = .allSupported ↔ aligned check_9e85cf7fb87a_1 e :=
  allSupported_iff check_9e85cf7fb87a_1 e
example : tests check_9e85cf7fb87a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第一条（节选）　为了加强土地管理，促进社会经济可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c35184502caf_1 : Rule :=
  ⟨"加强土地管理", "促进社会经济可持续发展", [], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c35184502caf_1 (e : Evidence) :
    review check_c35184502caf_1 e = .allSupported ↔ aligned check_c35184502caf_1 e :=
  allSupported_iff check_c35184502caf_1 e
example : tests check_c35184502caf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，维护公共环境秩序和卫生，保障城市道路清洁畅通，创造整洁、优美、文明的城市环境，根据国家有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0de4efdd2590_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "维护公共环境秩序和卫生", ["保障城市道路清洁畅通", "创造整洁、优美、文明的城市环境"], (some "根据国家有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_0de4efdd2590_1 (e : Evidence) :
    review check_0de4efdd2590_1 e = .allSupported ↔ aligned check_0de4efdd2590_1 e :=
  allSupported_iff check_0de4efdd2590_1 e
example : tests check_0de4efdd2590_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第一条（节选）　为了加强城市清除冰雪工作，保障道路畅通、出行安全和市容环境整洁，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7c3712e1ee0_1 : Rule :=
  ⟨"加强城市清除冰雪工作", "保障道路畅通、出行安全和市容环境整洁", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b7c3712e1ee0_1 (e : Evidence) :
    review check_b7c3712e1ee0_1 e = .allSupported ↔ aligned check_b7c3712e1ee0_1 e :=
  allSupported_iff check_b7c3712e1ee0_1 e
example : tests check_b7c3712e1ee0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第一条（节选）　为了加强城镇燃气管理，规范燃气经营和使用，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，根据国务院《城镇燃气管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a5e361c8c30_1 : Rule :=
  ⟨"加强城镇燃气管理", "规范燃气经营和使用", ["保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益"], (some "根据国务院《城镇燃气管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0a5e361c8c30_1 (e : Evidence) :
    review check_0a5e361c8c30_1 e = .allSupported ↔ aligned check_0a5e361c8c30_1 e :=
  allSupported_iff check_0a5e361c8c30_1 e
example : tests check_0a5e361c8c30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第一条（节选）　为了保护环境，防治大气污染，保障公众健康，推进生态文明建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97badc8bd6e7_1 : Rule :=
  ⟨"保护环境", "防治大气污染", ["保障公众健康", "推进生态文明建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_97badc8bd6e7_1 (e : Evidence) :
    review check_97badc8bd6e7_1 e = .allSupported ↔ aligned check_97badc8bd6e7_1 e :=
  allSupported_iff check_97badc8bd6e7_1 e
example : tests check_97badc8bd6e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第一条（节选）　为了加强对女职工的劳动保护，保障其在劳动中的安全和健康，维护女职工的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5fdd8cd342ff_1 : Rule :=
  ⟨"加强对女职工的劳动保护", "保障其在劳动中的安全和健康", ["维护女职工的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5fdd8cd342ff_1 (e : Evidence) :
    review check_5fdd8cd342ff_1 e = .allSupported ↔ aligned check_5fdd8cd342ff_1 e :=
  allSupported_iff check_5fdd8cd342ff_1 e
example : tests check_5fdd8cd342ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_38e54e2cbd06_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_38e54e2cbd06_1 (e : Evidence) :
    review check_38e54e2cbd06_1 e = .allSupported ↔ aligned check_38e54e2cbd06_1 e :=
  allSupported_iff check_38e54e2cbd06_1 e
example : tests check_38e54e2cbd06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治省，根据宪法和《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_4c1bc09cc0a7_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进全面依法治省"], (some "根据宪法和《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等法律"), (some "结合本省实际")⟩
theorem rule_4c1bc09cc0a7_1 (e : Evidence) :
    review check_4c1bc09cc0a7_1 e = .allSupported ↔ aligned check_4c1bc09cc0a7_1 e :=
  allSupported_iff check_4c1bc09cc0a7_1 e
example : tests check_4c1bc09cc0a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第一条（节选）　为保障水资源的可持续利用，建设节水型社会，适应经济社会发展需要，根据《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_abb45b412ec9_1 : Rule :=
  ⟨"保障水资源的可持续利用", "建设节水型社会", ["适应经济社会发展需要"], (some "根据《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_abb45b412ec9_1 (e : Evidence) :
    review check_abb45b412ec9_1 e = .allSupported ↔ aligned check_abb45b412ec9_1 e :=
  allSupported_iff check_abb45b412ec9_1 e
example : tests check_abb45b412ec9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第一条（节选）　为了积极应对人口老龄化，完善养老服务体系，促进养老事业和养老产业协同发展，规范居家和社区养老服务活动，满足老年人养老服务需求，根据《中华人民共和国老年人权益保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fce799a30c2e_1 : Rule :=
  ⟨"积极应对人口老龄化", "完善养老服务体系", ["促进养老事业和养老产业协同发展", "规范居家和社区养老服务活动", "满足老年人养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fce799a30c2e_1 (e : Evidence) :
    review check_fce799a30c2e_1 e = .allSupported ↔ aligned check_fce799a30c2e_1 e :=
  allSupported_iff check_fce799a30c2e_1 e
example : tests check_fce799a30c2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第一条（节选）　为了保障工会依法行使权利和履行义务，发挥工会在推进中国式现代化龙江实践中的作用，根据《中华人民共和国工会法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d15cef4cd80c_1 : Rule :=
  ⟨"保障工会依法行使权利和履行义务", "发挥工会在推进中国式现代化龙江实践中的作用", [], (some "根据《中华人民共和国工会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d15cef4cd80c_1 (e : Evidence) :
    review check_d15cef4cd80c_1 e = .allSupported ↔ aligned check_d15cef4cd80c_1 e :=
  allSupported_iff check_d15cef4cd80c_1 e
example : tests check_d15cef4cd80c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第一条（节选）　为了加强建筑市场管理，规范建筑市场秩序，保护建筑市场主体合法权益，促进建筑业健康发展，根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《建设工程质量管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad3088d52116_1 : Rule :=
  ⟨"加强建筑市场管理", "规范建筑市场秩序", ["保护建筑市场主体合法权益", "促进建筑业健康发展"], (some "根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《建设工程质量管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ad3088d52116_1 (e : Evidence) :
    review check_ad3088d52116_1 e = .allSupported ↔ aligned check_ad3088d52116_1 e :=
  allSupported_iff check_ad3088d52116_1 e
example : tests check_ad3088d52116_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第一条（节选）　为加强建设工程质量监督管理，保证建设工程质量,保护人民生命和财产安全，保障公民、法人和其他组织的合法权益，根据《中华人民共和国建筑法》和国务院《建设工程质量管理条例》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_751d72f078e2_1 : Rule :=
  ⟨"加强建设工程质量监督管理", "保证建设工程质量,保护人民生命和财产安全", ["保障公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国建筑法》和国务院《建设工程质量管理条例》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_751d72f078e2_1 (e : Evidence) :
    review check_751d72f078e2_1 e = .allSupported ↔ aligned check_751d72f078e2_1 e :=
  allSupported_iff check_751d72f078e2_1 e
example : tests check_751d72f078e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，培育和践行社会主义核心价值观，提升社会治理效能，促进社会文明进步，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73d48fc7b4ed_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "培育和践行社会主义核心价值观", "提升社会治理效能", "促进社会文明进步"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_73d48fc7b4ed_1 (e : Evidence) :
    review check_73d48fc7b4ed_1 e = .allSupported ↔ aligned check_73d48fc7b4ed_1 e :=
  allSupported_iff check_73d48fc7b4ed_1 e
example : tests check_73d48fc7b4ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第一条（节选）　为了提高投资服务水平，保护投资者合法权益，有效促进投资，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd7007b3b854_1 : Rule :=
  ⟨"提高投资服务水平", "保护投资者合法权益", ["有效促进投资", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bd7007b3b854_1 (e : Evidence) :
    review check_bd7007b3b854_1 e = .allSupported ↔ aligned check_bd7007b3b854_1 e :=
  allSupported_iff check_bd7007b3b854_1 e
example : tests check_bd7007b3b854_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第一条（节选）　为规范政府非税收入管理，保障自然人、法人和非法人组织的合法权益，优化经济发展环境，根据《中华人民共和国预算法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6a58f4084db_1 : Rule :=
  ⟨"规范政府非税收入管理", "保障自然人、法人和非法人组织的合法权益", ["优化经济发展环境"], (some "根据《中华人民共和国预算法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c6a58f4084db_1 (e : Evidence) :
    review check_c6a58f4084db_1 e = .allSupported ↔ aligned check_c6a58f4084db_1 e :=
  allSupported_iff check_c6a58f4084db_1 e
example : tests check_c6a58f4084db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第一条（节选）　为了加强教育督导工作，保证教育法律、法规、规章以及党和国家教育方针、政策的贯彻执行，促进教育公平，推动教育事业高质量发展，根据《中华人民共和国教育法》、《教育督导条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_48947e66ee34_1 : Rule :=
  ⟨"加强教育督导工作", "保证教育法律、法规、规章以及党和国家教育方针、政策的贯彻执行", ["促进教育公平", "推动教育事业高质量发展"], (some "根据《中华人民共和国教育法》、《教育督导条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_48947e66ee34_1 (e : Evidence) :
    review check_48947e66ee34_1 e = .allSupported ↔ aligned check_48947e66ee34_1 e :=
  allSupported_iff check_48947e66ee34_1 e
example : tests check_48947e66ee34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第一条（节选）　为了促进数字经济高质量发展，推动数字经济做强做优做大，推进本省现代化产业体系建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_40d861e5aaf1_1 : Rule :=
  ⟨"促进数字经济高质量发展", "推动数字经济做强做优做大", ["推进本省现代化产业体系建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_40d861e5aaf1_1 (e : Evidence) :
    review check_40d861e5aaf1_1 e = .allSupported ↔ aligned check_40d861e5aaf1_1 e :=
  allSupported_iff check_40d861e5aaf1_1 e
example : tests check_40d861e5aaf1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第一条（节选）　为了加强文明单位建设，提高全省公民的文明素质，推动社会进步，促进社会和谐，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_199f3cada03f_1 : Rule :=
  ⟨"加强文明单位建设", "提高全省公民的文明素质", ["推动社会进步", "促进社会和谐"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_199f3cada03f_1 (e : Evidence) :
    review check_199f3cada03f_1 e = .allSupported ↔ aligned check_199f3cada03f_1 e :=
  allSupported_iff check_199f3cada03f_1 e
example : tests check_199f3cada03f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第一条（节选）　为了加强黑龙江省森林植物园（以下简称植物园）的保护，充分发挥其科研、科普、教育、示范基地作用及调节城市生态环境和休闲观赏功能，根据《中华人民共和国森林法》等法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_8ee4c4ac4371_1 : Rule :=
  ⟨"加强黑龙江省森林植物园（以下简称植物园）的保护", "充分发挥其科研、科普、教育、示范基地作用及调节城市生态环境和休闲观赏功能", [], (some "根据《中华人民共和国森林法》等法律、法规"), none⟩
theorem rule_8ee4c4ac4371_1 (e : Evidence) :
    review check_8ee4c4ac4371_1 e = .allSupported ↔ aligned check_8ee4c4ac4371_1 e :=
  allSupported_iff check_8ee4c4ac4371_1 e
example : tests check_8ee4c4ac4371_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第一条（节选）　为有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》、《森林防火条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca5fde6b4452_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》、《森林防火条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ca5fde6b4452_1 (e : Evidence) :
    review check_ca5fde6b4452_1 e = .allSupported ↔ aligned check_ca5fde6b4452_1 e :=
  allSupported_iff check_ca5fde6b4452_1 e
example : tests check_ca5fde6b4452_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第一条（节选）　为促进民办教育事业的健康发展，维护民办学校和受教育者的合法权益，根据《中华人民共和国民办教育促进法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_22f965fc617c_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", "维护民办学校和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_22f965fc617c_1 (e : Evidence) :
    review check_22f965fc617c_1 e = .allSupported ↔ aligned check_22f965fc617c_1 e :=
  allSupported_iff check_22f965fc617c_1 e
example : tests check_22f965fc617c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第一条（节选）　为了依法保护民营经济组织合法权益，优化民营经济发展环境，促进民营经济健康发展和民营经济人士健康成长，根据《中华人民共和国民营经济促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed5cd00fb3b2_1 : Rule :=
  ⟨"依法保护民营经济组织合法权益", "优化民营经济发展环境", ["促进民营经济健康发展和民营经济人士健康成长"], (some "根据《中华人民共和国民营经济促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ed5cd00fb3b2_1 (e : Evidence) :
    review check_ed5cd00fb3b2_1 e = .allSupported ↔ aligned check_ed5cd00fb3b2_1 e :=
  allSupported_iff check_ed5cd00fb3b2_1 e
example : tests check_ed5cd00fb3b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第一条（节选）　为加强气候资源探测和保护，促进经济社会与自然环境协调发展，根据《中华人民共和国气象法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fdf289c8f88_1 : Rule :=
  ⟨"加强气候资源探测和保护", "促进经济社会与自然环境协调发展", [], (some "根据《中华人民共和国气象法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3fdf289c8f88_1 (e : Evidence) :
    review check_3fdf289c8f88_1 e = .allSupported ↔ aligned check_3fdf289c8f88_1 e :=
  allSupported_iff check_3fdf289c8f88_1 e
example : tests check_3fdf289c8f88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第一条（节选）　为了规范气象信息服务活动，促进气象信息服务健康、有序发展，满足社会公众对气象信息的多样化需求，根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c50aadf5543a_1 : Rule :=
  ⟨"规范气象信息服务活动", "促进气象信息服务健康、有序发展", ["满足社会公众对气象信息的多样化需求"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_c50aadf5543a_1 (e : Evidence) :
    review check_c50aadf5543a_1 e = .allSupported ↔ aligned check_c50aadf5543a_1 e :=
  allSupported_iff check_c50aadf5543a_1 e
example : tests check_c50aadf5543a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第一条（节选）　为加强水利工程的保护和管理，保障人民生命财产安全，发挥水利工程综合效益，促进国民经济发展，根据《中华人民共和国水法》等有关法律、法规的规定，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8db6c6f9919e_1 : Rule :=
  ⟨"加强水利工程的保护和管理", "保障人民生命财产安全", ["发挥水利工程综合效益", "促进国民经济发展"], (some "根据《中华人民共和国水法》等有关法律、法规的规定"), (some "结合我省实际情况")⟩
theorem rule_8db6c6f9919e_1 (e : Evidence) :
    review check_8db6c6f9919e_1 e = .allSupported ↔ aligned check_8db6c6f9919e_1 e :=
  allSupported_iff check_8db6c6f9919e_1 e
example : tests check_8db6c6f9919e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c25f6946a96_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2c25f6946a96_1 (e : Evidence) :
    review check_2c25f6946a96_1 e = .allSupported ↔ aligned check_2c25f6946a96_1 e :=
  allSupported_iff check_2c25f6946a96_1 e
example : tests check_2c25f6946a96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3f7af0b30d0_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f3f7af0b30d0_1 (e : Evidence) :
    review check_f3f7af0b30d0_1 e = .allSupported ↔ aligned check_f3f7af0b30d0_1 e :=
  allSupported_iff check_f3f7af0b30d0_1 e
example : tests check_f3f7af0b30d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第一条（节选）　为保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济的健康发展，根据《中华人民共和国消费者权益保护法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f56872ff003_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济的健康发展"], (some "根据《中华人民共和国消费者权益保护法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5f56872ff003_1 (e : Evidence) :
    review check_5f56872ff003_1 e = .allSupported ↔ aligned check_5f56872ff003_1 e :=
  allSupported_iff check_5f56872ff003_1 e
example : tests check_5f56872ff003_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3b514684164_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b3b514684164_1 (e : Evidence) :
    review check_b3b514684164_1 e = .allSupported ↔ aligned check_b3b514684164_1 e :=
  allSupported_iff check_b3b514684164_1 e
example : tests check_b3b514684164_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第一条（节选）　为保证人民健康，提高社会卫生综合水平，促进社会物质文明和精神文明建设，依据宪法和有关法律规定，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7ef417de5629_1 : Rule :=
  ⟨"保证人民健康", "提高社会卫生综合水平", ["促进社会物质文明和精神文明建设"], (some "依据宪法和有关法律规定"), (some "结合本省实际情况")⟩
theorem rule_7ef417de5629_1 (e : Evidence) :
    review check_7ef417de5629_1 e = .allSupported ↔ aligned check_7ef417de5629_1 e :=
  allSupported_iff check_7ef417de5629_1 e
example : tests check_7ef417de5629_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第一条（节选）　为了规范电信设施建设，加强电信设施保护，保障电信设施安全稳定运行，维护电信用户和电信业务经营者的合法权益，促进经济社会发展，根据《中华人民共和国电信条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd381af9db56_1 : Rule :=
  ⟨"规范电信设施建设", "加强电信设施保护", ["保障电信设施安全稳定运行", "维护电信用户和电信业务经营者的合法权益", "促进经济社会发展"], (some "根据《中华人民共和国电信条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_dd381af9db56_1 (e : Evidence) :
    review check_dd381af9db56_1 e = .allSupported ↔ aligned check_dd381af9db56_1 e :=
  allSupported_iff check_dd381af9db56_1 e
example : tests check_dd381af9db56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第一条（节选）　为保障电力建设和生产的顺利进行，维护公共安全，促进经济社会发展，根据《中华人民共和国电力法》、《电力设施保护条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6609f2a8cf6b_1 : Rule :=
  ⟨"保障电力建设和生产的顺利进行", "维护公共安全", ["促进经济社会发展"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6609f2a8cf6b_1 (e : Evidence) :
    review check_6609f2a8cf6b_1 e = .allSupported ↔ aligned check_6609f2a8cf6b_1 e :=
  allSupported_iff check_6609f2a8cf6b_1 e
example : tests check_6609f2a8cf6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第一条（节选）　为了加强电动车管理，维护道路交通秩序，预防和减少交通、火灾等安全事故，保护公众人身、财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国消防法》《中华人民共和国产品质量法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_687c4032369b_1 : Rule :=
  ⟨"加强电动车管理", "维护道路交通秩序", ["预防和减少交通、火灾等安全事故", "保护公众人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国消防法》《中华人民共和国产品质量法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_687c4032369b_1 (e : Evidence) :
    review check_687c4032369b_1 e = .allSupported ↔ aligned check_687c4032369b_1 e :=
  allSupported_iff check_687c4032369b_1 e
example : tests check_687c4032369b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第一条（节选）　为加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d706d33accc0_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d706d33accc0_1 (e : Evidence) :
    review check_d706d33accc0_1 e = .allSupported ↔ aligned check_d706d33accc0_1 e :=
  allSupported_iff check_d706d33accc0_1 e
example : tests check_d706d33accc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第一条（节选）　为了加强畜禽屠宰管理，防止疫病传播，保证畜禽产品质量安全，保障人体健康，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ad135230c5a_1 : Rule :=
  ⟨"加强畜禽屠宰管理", "防止疫病传播", ["保证畜禽产品质量安全", "保障人体健康"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3ad135230c5a_1 (e : Evidence) :
    review check_3ad135230c5a_1 e = .allSupported ↔ aligned check_3ad135230c5a_1 e :=
  allSupported_iff check_3ad135230c5a_1 e
example : tests check_3ad135230c5a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第一条（节选）　为了全面加强知识产权保护，激发全社会创新活力，推动知识产权强省建设，加快发展新质生产力，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7035628d2f11_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发全社会创新活力", ["推动知识产权强省建设", "加快发展新质生产力", "促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7035628d2f11_1 (e : Evidence) :
    review check_7035628d2f11_1 e = .allSupported ↔ aligned check_7035628d2f11_1 e :=
  allSupported_iff check_7035628d2f11_1 e
example : tests check_7035628d2f11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第一条（节选）　为加强石油、天然气勘探开发环境保护工作，防止对环境的污染和生态的破坏，促进经济、社会、环境的协调发展，根据《中华人民共和国环境保护法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1b3c5ba3ab0_1 : Rule :=
  ⟨"加强石油、天然气勘探开发环境保护工作", "防止对环境的污染和生态的破坏", ["促进经济、社会、环境的协调发展"], (some "根据《中华人民共和国环境保护法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_e1b3c5ba3ab0_1 (e : Evidence) :
    review check_e1b3c5ba3ab0_1 e = .allSupported ↔ aligned check_e1b3c5ba3ab0_1 e :=
  allSupported_iff check_e1b3c5ba3ab0_1 e
example : tests check_e1b3c5ba3ab0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第一条（节选）　为了加强矿产资源的勘查、开发利用和保护，促进矿业发展，根据《中华人民共和国矿产资源法》（以下简称《矿产资源法》）和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ec45ceee83f_1 : Rule :=
  ⟨"加强矿产资源的勘查、开发利用和保护", "促进矿业发展", [], (some "根据《中华人民共和国矿产资源法》（以下简称《矿产资源法》）和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0ec45ceee83f_1 (e : Evidence) :
    review check_0ec45ceee83f_1 e = .allSupported ↔ aligned check_0ec45ceee83f_1 e :=
  allSupported_iff check_0ec45ceee83f_1 e
example : tests check_0ec45ceee83f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第一条（节选）　为了提高全社会诚信意识和信用水平，加强社会信用体系建设，规范社会信用管理，优化营商环境，保护信用主体合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d20dc786b57_1 : Rule :=
  ⟨"提高全社会诚信意识和信用水平", "加强社会信用体系建设", ["规范社会信用管理", "优化营商环境", "保护信用主体合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2d20dc786b57_1 (e : Evidence) :
    review check_2d20dc786b57_1 e = .allSupported ↔ aligned check_2d20dc786b57_1 e :=
  allSupported_iff check_2d20dc786b57_1 e
example : tests check_2d20dc786b57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第一条（节选）　为促进和规范社会矛盾纠纷多元化解工作，保障当事人合法权益，维护社会和谐稳定，弘扬社会主义核心价值观，完善社会治理体系，提高社会治理能力，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_982cf178c284_1 : Rule :=
  ⟨"促进和规范社会矛盾纠纷多元化解工作", "保障当事人合法权益", ["维护社会和谐稳定", "弘扬社会主义核心价值观", "完善社会治理体系", "提高社会治理能力"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_982cf178c284_1 (e : Evidence) :
    review check_982cf178c284_1 e = .allSupported ↔ aligned check_982cf178c284_1 e :=
  allSupported_iff check_982cf178c284_1 e
example : tests check_982cf178c284_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第一条（节选）　为加强科学技术普及工作，提高公民的科学文化素质，推动全省经济发展和社会进步，根据《中华人民共和国科学技术普及法》及有关法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_5fb3084b58f7_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民的科学文化素质", ["推动全省经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》及有关法律、行政法规"), none⟩
theorem rule_5fb3084b58f7_1 (e : Evidence) :
    review check_5fb3084b58f7_1 e = .allSupported ↔ aligned check_5fb3084b58f7_1 e :=
  allSupported_iff check_5fb3084b58f7_1 e
example : tests check_5fb3084b58f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第一条（节选）　为了促进科学技术进步，增强自主创新能力，加快科学技术成果转化，推动科学技术为经济建设和社会发展服务，建设科技强省，根据《中华人民共和国科学技术进步法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_93e5f2919bfa_1 : Rule :=
  ⟨"促进科学技术进步", "增强自主创新能力", ["加快科学技术成果转化", "推动科学技术为经济建设和社会发展服务", "建设科技强省"], (some "根据《中华人民共和国科学技术进步法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_93e5f2919bfa_1 (e : Evidence) :
    review check_93e5f2919bfa_1 e = .allSupported ↔ aligned check_93e5f2919bfa_1 e :=
  allSupported_iff check_93e5f2919bfa_1 e
example : tests check_93e5f2919bfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第一条（节选）　为了保障粮食有效供给，促进粮食产业高质量发展，提高防范和抵御粮食安全风险能力，建设国家粮食安全战略保障基地，保障国家粮食安全，根据《中华人民共和国粮食安全保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a7488f3677f_1 : Rule :=
  ⟨"保障粮食有效供给", "促进粮食产业高质量发展", ["提高防范和抵御粮食安全风险能力", "建设国家粮食安全战略保障基地", "保障国家粮食安全"], (some "根据《中华人民共和国粮食安全保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7a7488f3677f_1 (e : Evidence) :
    review check_7a7488f3677f_1 e = .allSupported ↔ aligned check_7a7488f3677f_1 e :=
  allSupported_iff check_7a7488f3677f_1 e
example : tests check_7a7488f3677f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73a0691bbe17_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_73a0691bbe17_1 (e : Evidence) :
    review check_73a0691bbe17_1 e = .allSupported ↔ aligned check_73a0691bbe17_1 e :=
  allSupported_iff check_73a0691bbe17_1 e
example : tests check_73a0691bbe17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第一条（节选）　为了加强航道建设、养护和管理，保障航道畅通和船舶航行安全，根据《中华人民共和国航道管理条例》以及有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_05babb19b552_1 : Rule :=
  ⟨"加强航道建设、养护和管理", "保障航道畅通和船舶航行安全", [], (some "根据《中华人民共和国航道管理条例》以及有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_05babb19b552_1 (e : Evidence) :
    review check_05babb19b552_1 e = .allSupported ↔ aligned check_05babb19b552_1 e :=
  allSupported_iff check_05babb19b552_1 e
example : tests check_05babb19b552_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第一条（节选）　为节约水资源，提高用水效率，保护和改善生态环境，建设节水型社会，促进经济社会可持续发展，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98188cfec13d_1 : Rule :=
  ⟨"节约水资源", "提高用水效率", ["保护和改善生态环境", "建设节水型社会", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_98188cfec13d_1 (e : Evidence) :
    review check_98188cfec13d_1 e = .allSupported ↔ aligned check_98188cfec13d_1 e :=
  allSupported_iff check_98188cfec13d_1 e
example : tests check_98188cfec13d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第一条（节选）　为了推动全省节约能源，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfb2189f743e_1 : Rule :=
  ⟨"推动全省节约能源", "保护和改善环境", ["促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_bfb2189f743e_1 (e : Evidence) :
    review check_bfb2189f743e_1 e = .allSupported ↔ aligned check_bfb2189f743e_1 e :=
  allSupported_iff check_bfb2189f743e_1 e
example : tests check_bfb2189f743e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第一条（节选）　为了规范行政许可的设定、实施和监督，保护公民、法人和其他组织的合法权益，促进依法行政，根据《中华人民共和国行政许可法》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c0b07f7e66c_1 : Rule :=
  ⟨"规范行政许可的设定、实施和监督", "保护公民、法人和其他组织的合法权益", ["促进依法行政"], (some "根据《中华人民共和国行政许可法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5c0b07f7e66c_1 (e : Evidence) :
    review check_5c0b07f7e66c_1 e = .allSupported ↔ aligned check_5c0b07f7e66c_1 e :=
  allSupported_iff check_5c0b07f7e66c_1 e
example : tests check_5c0b07f7e66c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第一条（节选）　为了加强边境管理，保障边境地区的安全稳定，促进睦邻友好和交流合作，维护国家主权、安全和领土完整，根据《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_745591c921d2_1 : Rule :=
  ⟨"加强边境管理", "保障边境地区的安全稳定", ["促进睦邻友好和交流合作", "维护国家主权、安全和领土完整"], (some "根据《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_745591c921d2_1 (e : Evidence) :
    review check_745591c921d2_1 e = .allSupported ↔ aligned check_745591c921d2_1 e :=
  allSupported_iff check_745591c921d2_1 e
example : tests check_745591c921d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》及其实施条例等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3f68cd1e21b_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益", "提高通行效率"], (some "根据《中华人民共和国道路交通安全法》及其实施条例等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d3f68cd1e21b_1 (e : Evidence) :
    review check_d3f68cd1e21b_1 e = .allSupported ↔ aligned check_d3f68cd1e21b_1 e :=
  allSupported_iff check_d3f68cd1e21b_1 e
example : tests check_d3f68cd1e21b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输各方当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_12453068b92d_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输各方当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_12453068b92d_1 (e : Evidence) :
    review check_12453068b92d_1 e = .allSupported ↔ aligned check_12453068b92d_1 e :=
  allSupported_iff check_12453068b92d_1 e
example : tests check_12453068b92d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第一条（节选）　为保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由、通信秘密和用户的合法权益，促进邮政业高质量发展，根据《中华人民共和国邮政法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1189bf0ba1b8_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由、通信秘密和用户的合法权益", "促进邮政业高质量发展"], (some "根据《中华人民共和国邮政法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1189bf0ba1b8_1 (e : Evidence) :
    review check_1189bf0ba1b8_1 e = .allSupported ↔ aligned check_1189bf0ba1b8_1 e :=
  allSupported_iff check_1189bf0ba1b8_1 e
example : tests check_1189bf0ba1b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，促进非物质文化遗产的传承、传播和开发利用，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ca64c738f2d_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作", ["促进非物质文化遗产的传承、传播和开发利用"], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6ca64c738f2d_1 (e : Evidence) :
    review check_6ca64c738f2d_1 e = .allSupported ↔ aligned check_6ca64c738f2d_1 e :=
  allSupported_iff check_6ca64c738f2d_1 e
example : tests check_6ca64c738f2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》（以下简称食品安全法）、《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0060519ef94d_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》（以下简称食品安全法）、《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0060519ef94d_1 (e : Evidence) :
    review check_0060519ef94d_1 e = .allSupported ↔ aligned check_0060519ef94d_1 e :=
  allSupported_iff check_0060519ef94d_1 e
example : tests check_0060519ef94d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第一条（节选）　为了加强高速公路管理，促进高速公路事业发展，保障高速公路完好、安全和畅通，根据《中华人民共和国公路法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_41a05fc83c29_1 : Rule :=
  ⟨"加强高速公路管理", "促进高速公路事业发展", ["保障高速公路完好、安全和畅通"], (some "根据《中华人民共和国公路法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_41a05fc83c29_1 (e : Evidence) :
    review check_41a05fc83c29_1 e = .allSupported ↔ aligned check_41a05fc83c29_1 e :=
  allSupported_iff check_41a05fc83c29_1 e
example : tests check_41a05fc83c29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第一条（节选）　为了加强龙凤山区域大气本底站（以下简称本底站）气象设施和气象探测环境保护，确保气象探测信息的代表性、准确性、连续性和可比较性，根据《中华人民共和国气象法》、《气象设施和气象探测环境保护条例》，制定本条例。
并列立法目的与制定依据
-/
def check_baa0f220def7_1 : Rule :=
  ⟨"加强龙凤山区域大气本底站（以下简称本底站）气象设施和气象探测环境保护", "确保气象探测信息的代表性、准确性、连续性和可比较性", [], (some "根据《中华人民共和国气象法》、《气象设施和气象探测环境保护条例》"), none⟩
theorem rule_baa0f220def7_1 (e : Evidence) :
    review check_baa0f220def7_1 e = .allSupported ↔ aligned check_baa0f220def7_1 e :=
  allSupported_iff check_baa0f220def7_1 e
example : tests check_baa0f220def7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
