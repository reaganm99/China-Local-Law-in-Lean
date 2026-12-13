import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第一条（节选）　为加快东西山绿化建设，改善生态环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_12753e8c963d_1 : Rule :=
  ⟨"加快东西山绿化建设", "改善生态环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_12753e8c963d_1 (e : Evidence) :
    review check_12753e8c963d_1 e = .allSupported ↔ aligned check_12753e8c963d_1 e :=
  allSupported_iff check_12753e8c963d_1 e
example : tests check_12753e8c963d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，保障中小学校、幼儿园规划建设与经济社会发展、人口增长相适应，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_664e89766914_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "保障中小学校、幼儿园规划建设与经济社会发展、人口增长相适应", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_664e89766914_1 (e : Evidence) :
    review check_664e89766914_1 e = .allSupported ↔ aligned check_664e89766914_1 e :=
  allSupported_iff check_664e89766914_1 e
example : tests check_664e89766914_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第一条（节选）　为加强对中小学校教学用地的管理与保护，进一步促进中小学教育的健康发展，根据国家有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_22dbd4157278_1 : Rule :=
  ⟨"加强对中小学校教学用地的管理与保护", "进一步促进中小学教育的健康发展", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_22dbd4157278_1 (e : Evidence) :
    review check_22dbd4157278_1 e = .allSupported ↔ aligned check_22dbd4157278_1 e :=
  allSupported_iff check_22dbd4157278_1 e
example : tests check_22dbd4157278_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第一条（节选）　为了加强对住房公积金的管理，维护住房公积金所有者的合法权益，促进住房公积金事业的健康发展，根据国务院《住房公积金管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9910a0d76cfa_1 : Rule :=
  ⟨"加强对住房公积金的管理", "维护住房公积金所有者的合法权益", ["促进住房公积金事业的健康发展"], (some "根据国务院《住房公积金管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9910a0d76cfa_1 (e : Evidence) :
    review check_9910a0d76cfa_1 e = .allSupported ↔ aligned check_9910a0d76cfa_1 e :=
  allSupported_iff check_9910a0d76cfa_1 e
example : tests check_9910a0d76cfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第一条（节选）　为了促进体育事业发展，弘扬中华体育精神，提高体育运动水平，增强人民体质，建设体育强市，根据《中华人民共和国体育法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7284fbcbe79_1 : Rule :=
  ⟨"促进体育事业发展", "弘扬中华体育精神", ["提高体育运动水平", "增强人民体质", "建设体育强市"], (some "根据《中华人民共和国体育法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c7284fbcbe79_1 (e : Evidence) :
    review check_c7284fbcbe79_1 e = .allSupported ↔ aligned check_c7284fbcbe79_1 e :=
  allSupported_iff check_c7284fbcbe79_1 e
example : tests check_c7284fbcbe79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第一条（节选）　为了加强体育设施的建设和管理，促进体育事业发展，根据《中华人民共和国体育法》、《公共文化体育设施条例》、《山西省体育设施管理条例》等有关法律、法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_4d6bf2d4a39f_1 : Rule :=
  ⟨"加强体育设施的建设和管理", "促进体育事业发展", [], (some "根据《中华人民共和国体育法》、《公共文化体育设施条例》、《山西省体育设施管理条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_4d6bf2d4a39f_1 (e : Evidence) :
    review check_4d6bf2d4a39f_1 e = .allSupported ↔ aligned check_4d6bf2d4a39f_1 e :=
  allSupported_iff check_4d6bf2d4a39f_1 e
example : tests check_4d6bf2d4a39f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第一条（节选）　为了鼓励发明创造，促进专利转化，推动经济建设和社会发展，根据《中华人民共和国专利法》、《中华人民共和国促进科技成果转化法》等法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1a7ec86dc159_1 : Rule :=
  ⟨"鼓励发明创造", "促进专利转化", ["推动经济建设和社会发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国促进科技成果转化法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1a7ec86dc159_1 (e : Evidence) :
    review check_1a7ec86dc159_1 e = .allSupported ↔ aligned check_1a7ec86dc159_1 e :=
  allSupported_iff check_1a7ec86dc159_1 e
example : tests check_1a7ec86dc159_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第一条（节选）　为促进文化产业的发展，满足公众文化需求，推动特色文化名城建设，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_d51a232df57c_1 : Rule :=
  ⟨"促进文化产业的发展", "满足公众文化需求", ["推动特色文化名城建设"], none, (some "结合本市实际")⟩
theorem rule_d51a232df57c_1 (e : Evidence) :
    review check_d51a232df57c_1 e = .allSupported ↔ aligned check_d51a232df57c_1 e :=
  allSupported_iff check_d51a232df57c_1 e
example : tests check_d51a232df57c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第一条（节选）　为促进科技服务业发展，推动科技服务业为经济建设和社会发展服务，根据有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c37173d4ef99_1 : Rule :=
  ⟨"促进科技服务业发展", "推动科技服务业为经济建设和社会发展服务", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c37173d4ef99_1 (e : Evidence) :
    review check_c37173d4ef99_1 e = .allSupported ↔ aligned check_c37173d4ef99_1 e :=
  allSupported_iff check_c37173d4ef99_1 e
example : tests check_c37173d4ef99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第一条（节选）　为了加强本市公园的规划、建设、管理与服务，创造良好的人居环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_22daefde6d10_1 : Rule :=
  ⟨"加强本市公园的规划、建设、管理与服务", "创造良好的人居环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_22daefde6d10_1 (e : Evidence) :
    review check_22daefde6d10_1 e = .allSupported ↔ aligned check_22daefde6d10_1 e :=
  allSupported_iff check_22daefde6d10_1 e
example : tests check_22daefde6d10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第一条（节选）　为了加强兰村泉域水资源的保护与管理，保障水源地安全，根据《中华人民共和国水法》、《山西省泉域水资源保护条例》和有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_d37420083469_1 : Rule :=
  ⟨"加强兰村泉域水资源的保护与管理", "保障水源地安全", [], (some "根据《中华人民共和国水法》、《山西省泉域水资源保护条例》和有关法律、法规的规定"), none⟩
theorem rule_d37420083469_1 (e : Evidence) :
    review check_d37420083469_1 e = .allSupported ↔ aligned check_d37420083469_1 e :=
  allSupported_iff check_d37420083469_1 e
example : tests check_d37420083469_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第一条（节选）　为了规范养老机构的运营管理，促进养老机构的发展，保障入住老年人和养老机构的合法权益，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b05487710c02_1 : Rule :=
  ⟨"规范养老机构的运营管理", "促进养老机构的发展", ["保障入住老年人和养老机构的合法权益"], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b05487710c02_1 (e : Evidence) :
    review check_b05487710c02_1 e = .allSupported ↔ aligned check_b05487710c02_1 e :=
  allSupported_iff check_b05487710c02_1 e
example : tests check_b05487710c02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第一条（节选）　为了加强农业资源综合管理与保护，提高农业资源开发利用整体效益，实现农业可持续发展，根据《中华人民共和国农业法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b77e4da44fc_1 : Rule :=
  ⟨"加强农业资源综合管理与保护", "提高农业资源开发利用整体效益", ["实现农业可持续发展"], (some "根据《中华人民共和国农业法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6b77e4da44fc_1 (e : Evidence) :
    review check_6b77e4da44fc_1 e = .allSupported ↔ aligned check_6b77e4da44fc_1 e :=
  allSupported_iff check_6b77e4da44fc_1 e
example : tests check_6b77e4da44fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第一条（节选）　为了规范农村自建房管理和服务，保障农村自建房质量安全，保护农民合法权益，促进乡村振兴，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《中华人民共和国建筑法》《村庄和集镇规划建设管理条例》等法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76cfd516c917_1 : Rule :=
  ⟨"规范农村自建房管理和服务", "保障农村自建房质量安全", ["保护农民合法权益", "促进乡村振兴"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《中华人民共和国建筑法》《村庄和集镇规划建设管理条例》等法律法规规定"), (some "结合本市实际")⟩
theorem rule_76cfd516c917_1 (e : Evidence) :
    review check_76cfd516c917_1 e = .allSupported ↔ aligned check_76cfd516c917_1 e :=
  allSupported_iff check_76cfd516c917_1 e
example : tests check_76cfd516c917_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第一条（节选）　为了引导和扶持农民专业合作社发展，保护农民专业合作社及其成员的合法权益，促进农业和农村经济健康发展，根据《中华人民共和国农民专业合作社法》及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e843eefbe43f_1 : Rule :=
  ⟨"引导和扶持农民专业合作社发展", "保护农民专业合作社及其成员的合法权益", ["促进农业和农村经济健康发展"], (some "根据《中华人民共和国农民专业合作社法》及有关法律法规"), (some "结合本市实际")⟩
theorem rule_e843eefbe43f_1 (e : Evidence) :
    review check_e843eefbe43f_1 e = .allSupported ↔ aligned check_e843eefbe43f_1 e :=
  allSupported_iff check_e843eefbe43f_1 e
example : tests check_e843eefbe43f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第一条（节选）　为了促进博物馆发展，发挥博物馆功能，传承中华优秀传统文化，弘扬社会主义核心价值观，提高公民思想道德和科学文化素质，增强文化自信，根据《中华人民共和国文物保护法》《中华人民共和国公共文化服务保障法》《博物馆条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d61fdf7a08d0_1 : Rule :=
  ⟨"促进博物馆发展", "发挥博物馆功能", ["传承中华优秀传统文化", "弘扬社会主义核心价值观", "提高公民思想道德和科学文化素质", "增强文化自信"], (some "根据《中华人民共和国文物保护法》《中华人民共和国公共文化服务保障法》《博物馆条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d61fdf7a08d0_1 (e : Evidence) :
    review check_d61fdf7a08d0_1 e = .allSupported ↔ aligned check_d61fdf7a08d0_1 e :=
  allSupported_iff check_d61fdf7a08d0_1 e
example : tests check_d61fdf7a08d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第一条（节选）　为了加强本市历史文化名城保护，传承城市历史文脉，统筹历史文化遗产保护利用与城乡建设发展，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《山西省历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0484d56bea63_1 : Rule :=
  ⟨"加强本市历史文化名城保护", "传承城市历史文脉", ["统筹历史文化遗产保护利用与城乡建设发展"], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《山西省历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0484d56bea63_1 (e : Evidence) :
    review check_0484d56bea63_1 e = .allSupported ↔ aligned check_0484d56bea63_1 e :=
  allSupported_iff check_0484d56bea63_1 e
example : tests check_0484d56bea63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第一条（节选）　为了加强古树名木保护管理，促进历史文化名城建设和生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b4e1c458090_1 : Rule :=
  ⟨"加强古树名木保护管理", "促进历史文化名城建设和生态文明建设", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0b4e1c458090_1 (e : Evidence) :
    review check_0b4e1c458090_1 e = .allSupported ↔ aligned check_0b4e1c458090_1 e :=
  allSupported_iff check_0b4e1c458090_1 e
example : tests check_0b4e1c458090_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第一条（节选）　为加强对商业网点的管理，促进商业网点的合理有序发展，增强城市综合服务功能，方便人民生活，结合本市实际，制定本办法。
并列立法目的及地方背景
-/
def check_8a78364c442b_1 : Rule :=
  ⟨"加强对商业网点的管理", "促进商业网点的合理有序发展", ["增强城市综合服务功能", "方便人民生活"], none, (some "结合本市实际")⟩
theorem rule_8a78364c442b_1 (e : Evidence) :
    review check_8a78364c442b_1 e = .allSupported ↔ aligned check_8a78364c442b_1 e :=
  allSupported_iff check_8a78364c442b_1 e
example : tests check_8a78364c442b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第一条（节选）　为了规范城乡建设档案管理，发挥城乡建设档案在城乡规划、建设、管理中的作用，根据《中华人民共和国建筑法》、《中华人民共和国城乡规划法》、《中华人民共和国档案法》、《建设工程质量管理条例》和其他有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3241ce50f9c9_1 : Rule :=
  ⟨"规范城乡建设档案管理", "发挥城乡建设档案在城乡规划、建设、管理中的作用", [], (some "根据《中华人民共和国建筑法》、《中华人民共和国城乡规划法》、《中华人民共和国档案法》、《建设工程质量管理条例》和其他有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_3241ce50f9c9_1 (e : Evidence) :
    review check_3241ce50f9c9_1 e = .allSupported ↔ aligned check_3241ce50f9c9_1 e :=
  allSupported_iff check_3241ce50f9c9_1 e
example : tests check_3241ce50f9c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第一条（节选）　为了加强城乡环境卫生设施管理，保障城乡环境卫生设施配套、完好和正常使用，创造干净、整洁的城乡环境，推动美丽太原建设，根据国务院《城市市容和环境卫生管理条例》《山西省城乡环境综合治理条例》等有关法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a40f2a7cf73e_1 : Rule :=
  ⟨"加强城乡环境卫生设施管理", "保障城乡环境卫生设施配套、完好和正常使用", ["创造干净、整洁的城乡环境", "推动美丽太原建设"], (some "根据国务院《城市市容和环境卫生管理条例》《山西省城乡环境综合治理条例》等有关法规"), (some "结合本市实际")⟩
theorem rule_a40f2a7cf73e_1 (e : Evidence) :
    review check_a40f2a7cf73e_1 e = .allSupported ↔ aligned check_a40f2a7cf73e_1 e :=
  allSupported_iff check_a40f2a7cf73e_1 e
example : tests check_a40f2a7cf73e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第一条（节选）　为加强城市供水管理，发展城市供水事业，保障城市生活、生产和其他各项用水，维护供用水双方的合法权益，根据有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_ab59f7882512_1 : Rule :=
  ⟨"加强城市供水管理", "发展城市供水事业", ["保障城市生活、生产和其他各项用水", "维护供用水双方的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ab59f7882512_1 (e : Evidence) :
    review check_ab59f7882512_1 e = .allSupported ↔ aligned check_ab59f7882512_1 e :=
  allSupported_iff check_ab59f7882512_1 e
example : tests check_ab59f7882512_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第一条（节选）　为加强城市供热管理，维护热用户、供热单位和热源单位的合法权益，推进节能降耗，保障城市供热，根据国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d7fe684ef23_1 : Rule :=
  ⟨"加强城市供热管理", "维护热用户、供热单位和热源单位的合法权益", ["推进节能降耗", "保障城市供热"], (some "根据国家有关规定"), (some "结合本市实际")⟩
theorem rule_0d7fe684ef23_1 (e : Evidence) :
    review check_0d7fe684ef23_1 e = .allSupported ↔ aligned check_0d7fe684ef23_1 e :=
  allSupported_iff check_0d7fe684ef23_1 e
example : tests check_0d7fe684ef23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第一条（节选）　为了加强城市排水管理，保障城市排水设施安全正常运行，提高城市排水的收集率、处理率和利用率，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_67c417e9b154_1 : Rule :=
  ⟨"加强城市排水管理", "保障城市排水设施安全正常运行", ["提高城市排水的收集率、处理率和利用率"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_67c417e9b154_1 (e : Evidence) :
    review check_67c417e9b154_1 e = .allSupported ↔ aligned check_67c417e9b154_1 e :=
  allSupported_iff check_67c417e9b154_1 e
example : tests check_67c417e9b154_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第一条（节选）　为了明确责任，加强管理，确保城市桥梁通畅和安全，根据国务院《城市道路管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51625aff058f_1 : Rule :=
  ⟨"明确责任", "加强管理", ["确保城市桥梁通畅和安全"], (some "根据国务院《城市道路管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_51625aff058f_1 (e : Evidence) :
    review check_51625aff058f_1 e = .allSupported ↔ aligned check_51625aff058f_1 e :=
  allSupported_iff check_51625aff058f_1 e
example : tests check_51625aff058f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第一条（节选）　为加强城市节约用水管理，保护和合理利用水资源，促进国民经济和社会可持续发展，根据《中华人民共和国水法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb9b05a7743c_1 : Rule :=
  ⟨"加强城市节约用水管理", "保护和合理利用水资源", ["促进国民经济和社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_eb9b05a7743c_1 (e : Evidence) :
    review check_eb9b05a7743c_1 e = .allSupported ↔ aligned check_eb9b05a7743c_1 e :=
  allSupported_iff check_eb9b05a7743c_1 e
example : tests check_eb9b05a7743c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第一条（节选）　为了培育数据要素市场，发挥数据效用，推动本市数字经济发展，根据《中华人民共和国数据安全法》《山西省大数据发展应用促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f42d9794473_1 : Rule :=
  ⟨"培育数据要素市场", "发挥数据效用", ["推动本市数字经济发展"], (some "根据《中华人民共和国数据安全法》《山西省大数据发展应用促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6f42d9794473_1 (e : Evidence) :
    review check_6f42d9794473_1 e = .allSupported ↔ aligned check_6f42d9794473_1 e :=
  allSupported_iff check_6f42d9794473_1 e
example : tests check_6f42d9794473_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第一条（节选）　为了改善大气环境质量，建设美丽太原，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a835eea91058_1 : Rule :=
  ⟨"改善大气环境质量", "建设美丽太原", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a835eea91058_1 (e : Evidence) :
    review check_a835eea91058_1 e = .allSupported ↔ aligned check_a835eea91058_1 e :=
  allSupported_iff check_a835eea91058_1 e
example : tests check_a835eea91058_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第一条（节选）　为加强天然林保护，改善和优化生态环境，促进经济社会可持续发展，根据《中华人民共和国森林法》及《中华人民共和国森林法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66330a78c297_1 : Rule :=
  ⟨"加强天然林保护", "改善和优化生态环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国森林法》及《中华人民共和国森林法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_66330a78c297_1 (e : Evidence) :
    review check_66330a78c297_1 e = .allSupported ↔ aligned check_66330a78c297_1 e :=
  allSupported_iff check_66330a78c297_1 e
example : tests check_66330a78c297_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第一条（节选）　为了促进和保障学前教育事业的发展，提高学前教育质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b700a3725558_1 : Rule :=
  ⟨"促进和保障学前教育事业的发展", "提高学前教育质量", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b700a3725558_1 (e : Evidence) :
    review check_b700a3725558_1 e = .allSupported ↔ aligned check_b700a3725558_1 e :=
  allSupported_iff check_b700a3725558_1 e
example : tests check_b700a3725558_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第一条（节选）　为了加强学校安全管理，积极预防和妥善处理学校安全事故，保障学生、教职员工和学校的合法权益，维护学校教育教学秩序，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be0e44880a10_1 : Rule :=
  ⟨"加强学校安全管理", "积极预防和妥善处理学校安全事故", ["保障学生、教职员工和学校的合法权益", "维护学校教育教学秩序"], (some "根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_be0e44880a10_1 (e : Evidence) :
    review check_be0e44880a10_1 e = .allSupported ↔ aligned check_be0e44880a10_1 e :=
  allSupported_iff check_be0e44880a10_1 e
example : tests check_be0e44880a10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第一条（节选）　为了加强客运出租汽车管理，提高客运出租汽车服务水平,维护客运出租汽车市场秩序，保障乘客、经营者和驾驶员的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d90e3285a65_1 : Rule :=
  ⟨"加强客运出租汽车管理", "提高客运出租汽车服务水平,维护客运出租汽车市场秩序", ["保障乘客、经营者和驾驶员的合法权益", "促进客运出租汽车行业健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3d90e3285a65_1 (e : Evidence) :
    review check_3d90e3285a65_1 e = .allSupported ↔ aligned check_3d90e3285a65_1 e :=
  allSupported_iff check_3d90e3285a65_1 e
example : tests check_3d90e3285a65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造清洁优美的环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_978e1ca95937_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造清洁优美的环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_978e1ca95937_1 (e : Evidence) :
    review check_978e1ca95937_1 e = .allSupported ↔ aligned check_978e1ca95937_1 e :=
  allSupported_iff check_978e1ca95937_1 e
example : tests check_978e1ca95937_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第一条（节选）　为了加强晋祠泉域水资源的保护与管理，改善水生态环境，根据《中华人民共和国水法》、《山西省泉域水资源保护条例》以及有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_5289593fbb88_1 : Rule :=
  ⟨"加强晋祠泉域水资源的保护与管理", "改善水生态环境", [], (some "根据《中华人民共和国水法》、《山西省泉域水资源保护条例》以及有关法律、法规的规定"), none⟩
theorem rule_5289593fbb88_1 (e : Evidence) :
    review check_5289593fbb88_1 e = .allSupported ↔ aligned check_5289593fbb88_1 e :=
  allSupported_iff check_5289593fbb88_1 e
example : tests check_5289593fbb88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第一条（节选）　为了加强晋阳湖生态保护与修复，维护晋阳湖生态功能，推进生态文明建设，促进经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7d3b02e592c_1 : Rule :=
  ⟨"加强晋阳湖生态保护与修复", "维护晋阳湖生态功能", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d7d3b02e592c_1 (e : Evidence) :
    review check_d7d3b02e592c_1 e = .allSupported ↔ aligned check_d7d3b02e592c_1 e :=
  allSupported_iff check_d7d3b02e592c_1 e
example : tests check_d7d3b02e592c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_6ba9e0822b7a_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ba9e0822b7a_1 (e : Evidence) :
    review check_6ba9e0822b7a_1 e = .allSupported ↔ aligned check_6ba9e0822b7a_1 e :=
  allSupported_iff check_6ba9e0822b7a_1 e
example : tests check_6ba9e0822b7a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保护森林资源，维护生态安全，根据《中华人民共和国森林法》和国务院《森林防火条例》,结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_79e935a19015_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保护森林资源", ["维护生态安全"], (some "根据《中华人民共和国森林法》和国务院《森林防火条例》,结合本市实际"), none⟩
theorem rule_79e935a19015_1 (e : Evidence) :
    review check_79e935a19015_1 e = .allSupported ↔ aligned check_79e935a19015_1 e :=
  allSupported_iff check_79e935a19015_1 e
example : tests check_79e935a19015_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_da2ff37411b1_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》"), (some "结合本市实际")⟩
theorem rule_da2ff37411b1_1 (e : Evidence) :
    review check_da2ff37411b1_1 e = .allSupported ↔ aligned check_da2ff37411b1_1 e :=
  allSupported_iff check_da2ff37411b1_1 e
example : tests check_da2ff37411b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第一条（节选）　为了加强和规范法律援助工作，保障经济困难和其他符合法定条件的公民享有平等的法律保护，促进社会公平正义，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b021c09fea8_1 : Rule :=
  ⟨"加强和规范法律援助工作", "保障经济困难和其他符合法定条件的公民享有平等的法律保护", ["促进社会公平正义"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7b021c09fea8_1 (e : Evidence) :
    review check_7b021c09fea8_1 e = .allSupported ↔ aligned check_7b021c09fea8_1 e :=
  allSupported_iff check_7b021c09fea8_1 e
example : tests check_7b021c09fea8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第一条（节选）　为了保障流动人口合法权益，规范流动人口服务管理，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66864027d765_1 : Rule :=
  ⟨"保障流动人口合法权益", "规范流动人口服务管理", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_66864027d765_1 (e : Evidence) :
    review check_66864027d765_1 e = .allSupported ↔ aligned check_66864027d765_1 e :=
  allSupported_iff check_66864027d765_1 e
example : tests check_66864027d765_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1364724a2e98_1 : Rule :=
  ⟨"加快推进海绵城市建设", "规范海绵城市建设管理", ["保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1364724a2e98_1 (e : Evidence) :
    review check_1364724a2e98_1 e = .allSupported ↔ aligned check_1364724a2e98_1 e :=
  allSupported_iff check_1364724a2e98_1 e
example : tests check_1364724a2e98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的居住环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》和《山西省物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9475638fdb3_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《山西省物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a9475638fdb3_1 (e : Evidence) :
    review check_a9475638fdb3_1 e = .allSupported ↔ aligned check_a9475638fdb3_1 e :=
  allSupported_iff check_a9475638fdb3_1 e
example : tests check_a9475638fdb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡环境，保障公众健康，促进经济社会可持续发展，根据《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_785c70d9d9af_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡环境", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_785c70d9d9af_1 (e : Evidence) :
    review check_785c70d9d9af_1 e = .allSupported ↔ aligned check_785c70d9d9af_1 e :=
  allSupported_iff check_785c70d9d9af_1 e
example : tests check_785c70d9d9af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，保障道路交通安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法实施条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_034014c7c57e_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["保障道路交通安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法实施条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_034014c7c57e_1 (e : Evidence) :
    review check_034014c7c57e_1 e = .allSupported ↔ aligned check_034014c7c57e_1 e :=
  allSupported_iff check_034014c7c57e_1 e
example : tests check_034014c7c57e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efcbc5125ba5_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_efcbc5125ba5_1 (e : Evidence) :
    review check_efcbc5125ba5_1 e = .allSupported ↔ aligned check_efcbc5125ba5_1 e :=
  allSupported_iff check_efcbc5125ba5_1 e
example : tests check_efcbc5125ba5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第一条（节选）　为保护城市生活环境，保障国家、集体财产和公民人身财产安全，根据国家有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0edf19583ac1_1 : Rule :=
  ⟨"保护城市生活环境", "保障国家、集体财产和公民人身财产安全", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0edf19583ac1_1 (e : Evidence) :
    review check_0edf19583ac1_1 e = .allSupported ↔ aligned check_0edf19583ac1_1 e :=
  allSupported_iff check_0edf19583ac1_1 e
example : tests check_0edf19583ac1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第一条（节选）　为了保障科学技术经费的投入，加强科学技术经费的管理，提高科学技术经费的使用效益，根据《中华人民共和国科学技术进步法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7aa0757f96b2_1 : Rule :=
  ⟨"保障科学技术经费的投入", "加强科学技术经费的管理", ["提高科学技术经费的使用效益"], (some "根据《中华人民共和国科学技术进步法》"), (some "结合本市实际")⟩
theorem rule_7aa0757f96b2_1 (e : Evidence) :
    review check_7aa0757f96b2_1 e = .allSupported ↔ aligned check_7aa0757f96b2_1 e :=
  allSupported_iff check_7aa0757f96b2_1 e
example : tests check_7aa0757f96b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第一条（节选）　为促进科技风险投资发展，引导社会资本进入科技创新领域，支持开发和应用高新技术，提高企业自主创新能力，推动创新型城市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bca7d91571b_1 : Rule :=
  ⟨"促进科技风险投资发展", "引导社会资本进入科技创新领域", ["支持开发和应用高新技术", "提高企业自主创新能力", "推动创新型城市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4bca7d91571b_1 (e : Evidence) :
    review check_4bca7d91571b_1 e = .allSupported ↔ aligned check_4bca7d91571b_1 e :=
  allSupported_iff check_4bca7d91571b_1 e
example : tests check_4bca7d91571b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《山西省地方立法条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed9f88aacf0d_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《山西省地方立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ed9f88aacf0d_1 (e : Evidence) :
    review check_ed9f88aacf0d_1 e = .allSupported ↔ aligned check_ed9f88aacf0d_1 e :=
  allSupported_iff check_ed9f88aacf0d_1 e
example : tests check_ed9f88aacf0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第一条（节选）　为了满足市民终身学习需求，发展终身教育事业，推进学习型社会建设，促进人的全面发展，根据《中华人民共和国教育法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_13ee6d05dd8e_1 : Rule :=
  ⟨"满足市民终身学习需求", "发展终身教育事业", ["推进学习型社会建设", "促进人的全面发展"], (some "根据《中华人民共和国教育法》等法律法规"), (some "结合本市实际")⟩
theorem rule_13ee6d05dd8e_1 (e : Evidence) :
    review check_13ee6d05dd8e_1 e = .allSupported ↔ aligned check_13ee6d05dd8e_1 e :=
  allSupported_iff check_13ee6d05dd8e_1 e
example : tests check_13ee6d05dd8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第一条（节选）　为预防和控制艾滋病、性病的发生、传播和蔓延，保护公众身心健康，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dad72953b103_1 : Rule :=
  ⟨"预防和控制艾滋病、性病的发生、传播和蔓延", "保护公众身心健康", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_dad72953b103_1 (e : Evidence) :
    review check_dad72953b103_1 e = .allSupported ↔ aligned check_dad72953b103_1 e :=
  allSupported_iff check_dad72953b103_1 e
example : tests check_dad72953b103_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第一条（节选）　为了加强道路交通安全管理，预防和减少道路交通事故，保障道路交通安全、有序和畅通，提高道路通行效率，根据《中华人民共和国道路交通安全法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58a46af76686_1 : Rule :=
  ⟨"加强道路交通安全管理", "预防和减少道路交通事故", ["保障道路交通安全、有序和畅通", "提高道路通行效率"], (some "根据《中华人民共和国道路交通安全法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_58a46af76686_1 (e : Evidence) :
    review check_58a46af76686_1 e = .allSupported ↔ aligned check_58a46af76686_1 e :=
  allSupported_iff check_58a46af76686_1 e
example : tests check_58a46af76686_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
