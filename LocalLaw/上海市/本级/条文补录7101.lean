import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第一条（节选）　为了规范口岸开放，提高口岸通关效率，保障口岸安全畅通，促进对外开放和经济社会发展，根据国家有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_762eb46939fe_1 : Rule :=
  ⟨"规范口岸开放", "提高口岸通关效率", ["保障口岸安全畅通", "促进对外开放和经济社会发展"], (some "根据国家有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_762eb46939fe_1 (e : Evidence) :
    review check_762eb46939fe_1 e = .allSupported ↔ aligned check_762eb46939fe_1 e :=
  allSupported_iff check_762eb46939fe_1 e
example : tests check_762eb46939fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第一条（节选）　为了保护发明创造专利权，保障专利权人的合法权益，促进技术创新，维护市场经济秩序，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2bfa62861a85_1 : Rule :=
  ⟨"保护发明创造专利权", "保障专利权人的合法权益", ["促进技术创新", "维护市场经济秩序"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_2bfa62861a85_1 (e : Evidence) :
    review check_2bfa62861a85_1 e = .allSupported ↔ aligned check_2bfa62861a85_1 e :=
  allSupported_iff check_2bfa62861a85_1 e
example : tests check_2bfa62861a85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94f4eb59eabd_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_94f4eb59eabd_1 (e : Evidence) :
    review check_94f4eb59eabd_1 e = .allSupported ↔ aligned check_94f4eb59eabd_1 e :=
  allSupported_iff check_94f4eb59eabd_1 e
example : tests check_94f4eb59eabd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第一条（节选）　为了明确产品质量责任，加强对产品质量的监督管理，提高产品质量水平，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和其他法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2515c7d45b79_1 : Rule :=
  ⟨"明确产品质量责任", "加强对产品质量的监督管理", ["提高产品质量水平", "保护消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》和其他法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_2515c7d45b79_1 (e : Evidence) :
    review check_2515c7d45b79_1 e = .allSupported ↔ aligned check_2515c7d45b79_1 e :=
  allSupported_iff check_2515c7d45b79_1 e
example : tests check_2515c7d45b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第一条（节选）　为了实现人口、经济、社会、资源、环境的全面、协调和可持续发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_638d23623fa4_1 : Rule :=
  ⟨"实现人口、经济、社会、资源、环境的全面、协调和可持续发展", "推行计划生育", ["维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》"), (some "结合本市实际情况")⟩
theorem rule_638d23623fa4_1 (e : Evidence) :
    review check_638d23623fa4_1 e = .allSupported ↔ aligned check_638d23623fa4_1 e :=
  allSupported_iff check_638d23623fa4_1 e
example : tests check_638d23623fa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第一条（节选）　为了进一步加强和完善市人民代表大会专门委员会（以下简称专门委员会）工作，保障专门委员会依法履行职责，增强专门委员会的履职能力，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、法规，结合工作实际，制定本条例。
并列立法目的与制定依据
-/
def check_67e45eb19923_1 : Rule :=
  ⟨"进一步加强和完善市人民代表大会专门委员会（以下简称专门委员会）工作", "保障专门委员会依法履行职责", ["增强专门委员会的履职能力"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、法规"), (some "结合工作实际")⟩
theorem rule_67e45eb19923_1 (e : Evidence) :
    review check_67e45eb19923_1 e = .allSupported ↔ aligned check_67e45eb19923_1 e :=
  allSupported_iff check_67e45eb19923_1 e
example : tests check_67e45eb19923_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第一条（节选）　为了健全上海市人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》的有关规定，结合常务委员会的工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_38835c5162f5_1 : Rule :=
  ⟨"健全上海市人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》的有关规定"), (some "结合常务委员会的工作实际")⟩
theorem rule_38835c5162f5_1 (e : Evidence) :
    review check_38835c5162f5_1 e = .allSupported ↔ aligned check_38835c5162f5_1 e :=
  allSupported_iff check_38835c5162f5_1 e
example : tests check_38835c5162f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第一条（节选）　为了保障上海市人民代表大会依法行使职权，提高议事效率，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_7de648ef3620_1 : Rule :=
  ⟨"保障上海市人民代表大会依法行使职权", "提高议事效率", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"), (some "结合本市实际")⟩
theorem rule_7de648ef3620_1 (e : Evidence) :
    review check_7de648ef3620_1 e = .allSupported ↔ aligned check_7de648ef3620_1 e :=
  allSupported_iff check_7de648ef3620_1 e
example : tests check_7de648ef3620_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主和物业服务企业的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》和其他有关法律、行政法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_8951bc663b8b_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主和物业服务企业的合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_8951bc663b8b_1 (e : Evidence) :
    review check_8951bc663b8b_1 e = .allSupported ↔ aligned check_8951bc663b8b_1 e :=
  allSupported_iff check_8951bc663b8b_1 e
example : tests check_8951bc663b8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第一条（节选）　为了加强本市住房公积金的管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高城镇居民的居住水平，根据国务院《住房公积金管理条例》，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_0ef1299d72aa_1 : Rule :=
  ⟨"加强本市住房公积金的管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高城镇居民的居住水平"], (some "根据国务院《住房公积金管理条例》"), (some "结合本市实际情况")⟩
theorem rule_0ef1299d72aa_1 (e : Evidence) :
    review check_0ef1299d72aa_1 e = .allSupported ↔ aligned check_0ef1299d72aa_1 e :=
  allSupported_iff check_0ef1299d72aa_1 e
example : tests check_0ef1299d72aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第一条（节选）　为了促进本市体育事业，发展体育运动，增强市民体质，提升城市软实力，根据《中华人民共和国体育法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ebc768aea75_1 : Rule :=
  ⟨"促进本市体育事业", "发展体育运动", ["增强市民体质", "提升城市软实力"], (some "根据《中华人民共和国体育法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5ebc768aea75_1 (e : Evidence) :
    review check_5ebc768aea75_1 e = .allSupported ↔ aligned check_5ebc768aea75_1 e :=
  allSupported_iff check_5ebc768aea75_1 e
example : tests check_5ebc768aea75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第一条（节选）　为了加强供水管理，维护供水企业和用户的合法权益，保障生活、生产用水和其他建设用水，发展供水事业，根据有关法律和国务院《城市供水条例》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_40a5d7374c2c_1 : Rule :=
  ⟨"加强供水管理", "维护供水企业和用户的合法权益", ["保障生活、生产用水和其他建设用水", "发展供水事业"], (some "根据有关法律和国务院《城市供水条例》"), (some "结合本市实际情况")⟩
theorem rule_40a5d7374c2c_1 (e : Evidence) :
    review check_40a5d7374c2c_1 e = .allSupported ↔ aligned check_40a5d7374c2c_1 e :=
  allSupported_iff check_40a5d7374c2c_1 e
example : tests check_40a5d7374c2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第一条（节选）　为了促进农业科技进步，推进乡村全面振兴和农业农村现代化，根据《中华人民共和国农业法》《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1c694a87be53_1 : Rule :=
  ⟨"促进农业科技进步", "推进乡村全面振兴和农业农村现代化", [], (some "根据《中华人民共和国农业法》《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1c694a87be53_1 (e : Evidence) :
    review check_1c694a87be53_1 e = .allSupported ↔ aligned check_1c694a87be53_1 e :=
  allSupported_iff check_1c694a87be53_1 e
example : tests check_1c694a87be53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第一条（节选）　为了促进大型科学仪器设施的共享，提高科技资源使用效率，增强科技创新能力，推进上海科技创新中心建设，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3530722c2e52_1 : Rule :=
  ⟨"促进大型科学仪器设施的共享", "提高科技资源使用效率", ["增强科技创新能力", "推进上海科技创新中心建设"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3530722c2e52_1 (e : Evidence) :
    review check_3530722c2e52_1 e = .allSupported ↔ aligned check_3530722c2e52_1 e :=
  allSupported_iff check_3530722c2e52_1 e
example : tests check_3530722c2e52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第一条（节选）　为了保障本市家庭农场健康发展，维护家庭农场合法权益，发挥家庭农场的农业经营主体作用，促进农业增效、农民增收、农村发展，推进乡村振兴战略实施，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4a32d80851a_1 : Rule :=
  ⟨"保障本市家庭农场健康发展", "维护家庭农场合法权益", ["发挥家庭农场的农业经营主体作用", "促进农业增效、农民增收、农村发展", "推进乡村振兴战略实施"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b4a32d80851a_1 (e : Evidence) :
    review check_b4a32d80851a_1 e = .allSupported ↔ aligned check_b4a32d80851a_1 e :=
  allSupported_iff check_b4a32d80851a_1 e
example : tests check_b4a32d80851a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第一条（节选）　为了促进和规范科技成果转化，加快建设具有全球影响力的科技创新中心，推动经济发展和社会进步，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b064a02fb8d5_1 : Rule :=
  ⟨"促进和规范科技成果转化", "加快建设具有全球影响力的科技创新中心", ["推动经济发展和社会进步"], (some "根据《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b064a02fb8d5_1 (e : Evidence) :
    review check_b064a02fb8d5_1 e = .allSupported ↔ aligned check_b064a02fb8d5_1 e :=
  allSupported_iff check_b064a02fb8d5_1 e
example : tests check_b064a02fb8d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第一条（节选）　为了促进上海虹桥国际中央商务区（以下简称商务区）发展，推进虹桥国际开放枢纽建设，服务长江三角洲区域（以下简称长三角）一体化发展国家战略，保障更高起点的深化改革和更高层次的对外开放，根据《长江三角洲区域一体化发展规划纲要》《虹桥国际开放枢纽建设总体方案》（以下简称《总体方案》）以及有关法律、行政法规的相关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_303415c401bf_1 : Rule :=
  ⟨"促进上海虹桥国际中央商务区（以下简称商务区）发展", "推进虹桥国际开放枢纽建设", ["服务长江三角洲区域（以下简称长三角）一体化发展国家战略", "保障更高起点的深化改革和更高层次的对外开放"], (some "根据《长江三角洲区域一体化发展规划纲要》《虹桥国际开放枢纽建设总体方案》（以下简称《总体方案》）以及有关法律、行政法规的相关规定"), (some "结合本市实际")⟩
theorem rule_303415c401bf_1 (e : Evidence) :
    review check_303415c401bf_1 e = .allSupported ↔ aligned check_303415c401bf_1 e :=
  allSupported_iff check_303415c401bf_1 e
example : tests check_303415c401bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第一条（节选）　为了加强电力设施保护，维护用电秩序，保障电力安全运行，根据《中华人民共和国电力法》、《电力设施保护条例》、《电力供应与使用条例》和《电力监管条例》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6db54d7417f6_1 : Rule :=
  ⟨"加强电力设施保护", "维护用电秩序", ["保障电力安全运行"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》、《电力供应与使用条例》和《电力监管条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6db54d7417f6_1 (e : Evidence) :
    review check_6db54d7417f6_1 e = .allSupported ↔ aligned check_6db54d7417f6_1 e :=
  allSupported_iff check_6db54d7417f6_1 e
example : tests check_6db54d7417f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第一条（节选）　为了促进公共图书馆事业高质量发展，推进书香社会建设，保障公众基本文化权益，提高公众科学文化素质和社会文明程度，传承人类文明，坚定文化自信，推动社会主义国际文化大都市建设，根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c502f98652d6_1 : Rule :=
  ⟨"促进公共图书馆事业高质量发展", "推进书香社会建设", ["保障公众基本文化权益", "提高公众科学文化素质和社会文明程度", "传承人类文明", "坚定文化自信", "推动社会主义国际文化大都市建设"], (some "根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c502f98652d6_1 (e : Evidence) :
    review check_c502f98652d6_1 e = .allSupported ↔ aligned check_c502f98652d6_1 e :=
  allSupported_iff check_c502f98652d6_1 e
example : tests check_c502f98652d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第一条（节选）　为了消除和减少烟草烟雾及电子烟释放物的危害，保障公众身体健康，创造良好的公共场所卫生环境，提高城市文明水平，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3130a318148_1 : Rule :=
  ⟨"消除和减少烟草烟雾及电子烟释放物的危害", "保障公众身体健康", ["创造良好的公共场所卫生环境", "提高城市文明水平"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e3130a318148_1 (e : Evidence) :
    review check_e3130a318148_1 e = .allSupported ↔ aligned check_e3130a318148_1 e :=
  allSupported_iff check_e3130a318148_1 e
example : tests check_e3130a318148_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第一条（节选）　为了完善本市公共文化服务体系，丰富人民群众精神文化生活，保障人民群众基本文化权益，传承中华优秀传统文化，弘扬社会主义核心价值观，坚定文化自信，促进中国特色社会主义文化繁荣发展，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59b5edb871ff_1 : Rule :=
  ⟨"完善本市公共文化服务体系", "丰富人民群众精神文化生活", ["保障人民群众基本文化权益", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "坚定文化自信", "促进中国特色社会主义文化繁荣发展"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_59b5edb871ff_1 (e : Evidence) :
    review check_59b5edb871ff_1 e = .allSupported ↔ aligned check_59b5edb871ff_1 e :=
  allSupported_iff check_59b5edb871ff_1 e
example : tests check_59b5edb871ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一条（节选）　为了规范养老服务工作，健全养老服务体系，满足老年人养老服务需求，促进养老服务发展，根据《中华人民共和国老年人权益保障法》以及相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47edc0560861_1 : Rule :=
  ⟨"规范养老服务工作", "健全养老服务体系", ["满足老年人养老服务需求", "促进养老服务发展"], (some "根据《中华人民共和国老年人权益保障法》以及相关法律、法规"), (some "结合本市实际")⟩
theorem rule_47edc0560861_1 (e : Evidence) :
    review check_47edc0560861_1 e = .allSupported ↔ aligned check_47edc0560861_1 e :=
  allSupported_iff check_47edc0560861_1 e
example : tests check_47edc0560861_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第一条（节选）　为了加强和规范农村集体资产监督管理，维护农村集体经济组织及其成员的合法权益，支持和促进农村集体经济可持续发展，根据《中华人民共和国民法典》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9bb66f7a66d1_1 : Rule :=
  ⟨"加强和规范农村集体资产监督管理", "维护农村集体经济组织及其成员的合法权益", ["支持和促进农村集体经济可持续发展"], (some "根据《中华人民共和国民法典》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9bb66f7a66d1_1 (e : Evidence) :
    review check_9bb66f7a66d1_1 e = .allSupported ↔ aligned check_9bb66f7a66d1_1 e :=
  allSupported_iff check_9bb66f7a66d1_1 e
example : tests check_9bb66f7a66d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第一条（节选）　为了加强对出版物发行的管理，发展和繁荣文化事业，促进社会主义精神文明建设，根据国务院《出版管理条例》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_d51453dc2516_1 : Rule :=
  ⟨"加强对出版物发行的管理", "发展和繁荣文化事业", ["促进社会主义精神文明建设"], (some "根据国务院《出版管理条例》"), (some "结合本市实际情况")⟩
theorem rule_d51453dc2516_1 (e : Evidence) :
    review check_d51453dc2516_1 e = .allSupported ↔ aligned check_d51453dc2516_1 e :=
  allSupported_iff check_d51453dc2516_1 e
example : tests check_d51453dc2516_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第一条（节选）　为了加强本市出租汽车的管理，提高出租汽车服务质量，保障乘客、用户和出租汽车经营企业、个体工商户（以下简称经营者）及其从业人员的合法权益，适应城市经济发展和人民生活的需要，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_b73823c17155_1 : Rule :=
  ⟨"加强本市出租汽车的管理", "提高出租汽车服务质量", ["保障乘客、用户和出租汽车经营企业、个体工商户（以下简称经营者）及其从业人员的合法权益", "适应城市经济发展和人民生活的需要"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_b73823c17155_1 (e : Evidence) :
    review check_b73823c17155_1 e = .allSupported ↔ aligned check_b73823c17155_1 e :=
  allSupported_iff check_b73823c17155_1 e
example : tests check_b73823c17155_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会制定地方性法规的活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_46784262d050_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会制定地方性法规的活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定"), (some "结合本市实际情况")⟩
theorem rule_46784262d050_1 (e : Evidence) :
    review check_46784262d050_1 e = .allSupported ↔ aligned check_46784262d050_1 e :=
  allSupported_iff check_46784262d050_1 e
example : tests check_46784262d050_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第一条（节选）　为了保护华侨的合法权利和利益，发挥华侨在本市经济社会发展中的作用，根据宪法和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16b1c498444e_1 : Rule :=
  ⟨"保护华侨的合法权利和利益", "发挥华侨在本市经济社会发展中的作用", [], (some "根据宪法和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_16b1c498444e_1 (e : Evidence) :
    review check_16b1c498444e_1 e = .allSupported ↔ aligned check_16b1c498444e_1 e :=
  allSupported_iff check_16b1c498444e_1 e
example : tests check_16b1c498444e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第一条（节选）　为了加强单用途预付消费卡管理，保护消费者合法权益，规范市场秩序，根据《中华人民共和国消费者权益保护法》《中华人民共和国消费者权益保护法实施条例》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_99fe222c87bb_1 : Rule :=
  ⟨"加强单用途预付消费卡管理", "保护消费者合法权益", ["规范市场秩序"], (some "根据《中华人民共和国消费者权益保护法》《中华人民共和国消费者权益保护法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_99fe222c87bb_1 (e : Evidence) :
    review check_99fe222c87bb_1 e = .allSupported ↔ aligned check_99fe222c87bb_1 e :=
  allSupported_iff check_99fe222c87bb_1 e
example : tests check_99fe222c87bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第一条（节选）　为了加强对本市历史风貌区和优秀历史建筑的保护，促进城市建设与社会文化的协调发展，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2fb566997ab1_1 : Rule :=
  ⟨"加强对本市历史风貌区和优秀历史建筑的保护", "促进城市建设与社会文化的协调发展", [], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_2fb566997ab1_1 (e : Evidence) :
    review check_2fb566997ab1_1 e = .allSupported ↔ aligned check_2fb566997ab1_1 e :=
  allSupported_iff check_2fb566997ab1_1 e
example : tests check_2fb566997ab1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第一条（节选）　为了加快推进本市发展方式绿色转型，推动经济社会可持续高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0805a830aefd_1 : Rule :=
  ⟨"加快推进本市发展方式绿色转型", "推动经济社会可持续高质量发展", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0805a830aefd_1 (e : Evidence) :
    review check_0805a830aefd_1 e = .allSupported ↔ aligned check_0805a830aefd_1 e :=
  allSupported_iff check_0805a830aefd_1 e
example : tests check_0805a830aefd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第一条（节选）　为了保护台湾同胞投资权益，鼓励台湾同胞在本市投资，促进本市与台湾地区经贸往来和经济融合发展，根据《中华人民共和国台湾同胞投资保护法》以及其他法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_be7c0a20b66a_1 : Rule :=
  ⟨"保护台湾同胞投资权益", "鼓励台湾同胞在本市投资", ["促进本市与台湾地区经贸往来和经济融合发展"], (some "根据《中华人民共和国台湾同胞投资保护法》以及其他法律、行政法规"), (some "结合本市实际")⟩
theorem rule_be7c0a20b66a_1 (e : Evidence) :
    review check_be7c0a20b66a_1 e = .allSupported ↔ aligned check_be7c0a20b66a_1 e :=
  allSupported_iff check_be7c0a20b66a_1 e
example : tests check_be7c0a20b66a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第一条（节选）　为了加强司法鉴定管理，规范司法鉴定活动，提高司法鉴定质量和公信力，保障司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48d2c42b3aa9_1 : Rule :=
  ⟨"加强司法鉴定管理", "规范司法鉴定活动", ["提高司法鉴定质量和公信力", "保障司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_48d2c42b3aa9_1 (e : Evidence) :
    review check_48d2c42b3aa9_1 e = .allSupported ↔ aligned check_48d2c42b3aa9_1 e :=
  allSupported_iff check_48d2c42b3aa9_1 e
example : tests check_48d2c42b3aa9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第一条（节选）　为了保障市和区人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治市，根据宪法和《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c63def2813fc_1 : Rule :=
  ⟨"保障市和区人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进全面依法治市"], (some "根据宪法和《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等有关法律"), (some "结合本市实际")⟩
theorem rule_c63def2813fc_1 (e : Evidence) :
    review check_c63def2813fc_1 e = .allSupported ↔ aligned check_c63def2813fc_1 e :=
  allSupported_iff check_c63def2813fc_1 e
example : tests check_c63def2813fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第一条（节选）　为了规范合同中的格式条款，防止滥用格式条款获取不正当利益，保护消费者的合法权益，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》和相关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c6cf1b4271b6_1 : Rule :=
  ⟨"规范合同中的格式条款", "防止滥用格式条款获取不正当利益", ["保护消费者的合法权益"], (some "根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》和相关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_c6cf1b4271b6_1 (e : Evidence) :
    review check_c6cf1b4271b6_1 e = .allSupported ↔ aligned check_c6cf1b4271b6_1 e :=
  allSupported_iff check_c6cf1b4271b6_1 e
example : tests check_c6cf1b4271b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第一条（节选）　为了促进商品交易市场的发展，维护商品交易市场秩序，保障市场经营管理者、场内经营者和商品购买者的合法权益，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f1af66b8aff_1 : Rule :=
  ⟨"促进商品交易市场的发展", "维护商品交易市场秩序", ["保障市场经营管理者、场内经营者和商品购买者的合法权益"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4f1af66b8aff_1 (e : Evidence) :
    review check_4f1af66b8aff_1 e = .allSupported ↔ aligned check_4f1af66b8aff_1 e :=
  allSupported_iff check_4f1af66b8aff_1 e
example : tests check_4f1af66b8aff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续、高质量发展，建设人与自然和谐共生的美丽上海，根据《中华人民共和国土壤污染防治法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b94bdea824c_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续、高质量发展", "建设人与自然和谐共生的美丽上海"], (some "根据《中华人民共和国土壤污染防治法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8b94bdea824c_1 (e : Evidence) :
    review check_8b94bdea824c_1 e = .allSupported ↔ aligned check_8b94bdea824c_1 e :=
  allSupported_iff check_8b94bdea824c_1 e
example : tests check_8b94bdea824c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第一条（节选）　为了加强对本市地下空间开发的规划和建设的管理，保障相关权利人合法权益，促进地下空间资源的合理利用，适应城市现代化和可持续发展的需要，根据《中华人民共和国民法典》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e0a855a74b7_1 : Rule :=
  ⟨"加强对本市地下空间开发的规划和建设的管理", "保障相关权利人合法权益", ["促进地下空间资源的合理利用", "适应城市现代化和可持续发展的需要"], (some "根据《中华人民共和国民法典》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4e0a855a74b7_1 (e : Evidence) :
    review check_4e0a855a74b7_1 e = .allSupported ↔ aligned check_4e0a855a74b7_1 e :=
  allSupported_iff check_4e0a855a74b7_1 e
example : tests check_4e0a855a74b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第一条（节选）　为加强本市地名管理，适应城市建设、社会发展和人民生活的需要，根据国务院《地名管理条例》和有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ca0bdcdcb82c_1 : Rule :=
  ⟨"加强本市地名管理", "适应城市建设、社会发展和人民生活的需要", [], (some "根据国务院《地名管理条例》和有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_ca0bdcdcb82c_1 (e : Evidence) :
    review check_ca0bdcdcb82c_1 e = .allSupported ↔ aligned check_ca0bdcdcb82c_1 e :=
  allSupported_iff check_ca0bdcdcb82c_1 e
example : tests check_ca0bdcdcb82c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第一条（节选）　为了规范地方金融组织及其活动，维护金融消费者和投资者合法权益，防范化解金融风险，促进本市金融健康发展，推动上海国际金融中心建设，根据相关法律、行政法规和国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_973b23b2ff80_1 : Rule :=
  ⟨"规范地方金融组织及其活动", "维护金融消费者和投资者合法权益", ["防范化解金融风险", "促进本市金融健康发展", "推动上海国际金融中心建设"], (some "根据相关法律、行政法规和国家有关规定"), (some "结合本市实际")⟩
theorem rule_973b23b2ff80_1 (e : Evidence) :
    review check_973b23b2ff80_1 e = .allSupported ↔ aligned check_973b23b2ff80_1 e :=
  allSupported_iff check_973b23b2ff80_1 e
example : tests check_973b23b2ff80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9563f9fdfd6_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f9563f9fdfd6_1 (e : Evidence) :
    review check_f9563f9fdfd6_1 e = .allSupported ↔ aligned check_f9563f9fdfd6_1 e :=
  allSupported_iff check_f9563f9fdfd6_1 e
example : tests check_f9563f9fdfd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第一条（节选）　为了加强本市城市道路管理，保障城市道路完好，充分发挥其使用功能，促进城市经济和社会发展，根据国务院《城市道路管理条例》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_228b198d9dc6_1 : Rule :=
  ⟨"加强本市城市道路管理", "保障城市道路完好", ["充分发挥其使用功能", "促进城市经济和社会发展"], (some "根据国务院《城市道路管理条例》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_228b198d9dc6_1 (e : Evidence) :
    review check_228b198d9dc6_1 e = .allSupported ↔ aligned check_228b198d9dc6_1 e :=
  allSupported_iff check_228b198d9dc6_1 e
example : tests check_228b198d9dc6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第一条（节选）　为了进一步推进本市更高水平对外开放，促进和稳定外商投资，保护外商投资合法权益，加快形成全面开放新格局，根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9d2e14e3855_1 : Rule :=
  ⟨"进一步推进本市更高水平对外开放", "促进和稳定外商投资", ["保护外商投资合法权益", "加快形成全面开放新格局"], (some "根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c9d2e14e3855_1 (e : Evidence) :
    review check_c9d2e14e3855_1 e = .allSupported ↔ aligned check_c9d2e14e3855_1 e :=
  allSupported_iff check_c9d2e14e3855_1 e
example : tests check_c9d2e14e3855_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一条（节选）　为防治大气污染，改善本市大气环境质量，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8cf39f0bccc5_1 : Rule :=
  ⟨"防治大气污染", "改善本市大气环境质量", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》"), (some "结合本市实际情况")⟩
theorem rule_8cf39f0bccc5_1 (e : Evidence) :
    review check_8cf39f0bccc5_1 e = .allSupported ↔ aligned check_8cf39f0bccc5_1 e :=
  allSupported_iff check_8cf39f0bccc5_1 e
example : tests check_8cf39f0bccc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60170d42a2fb_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_60170d42a2fb_1 (e : Evidence) :
    review check_60170d42a2fb_1 e = .allSupported ↔ aligned check_60170d42a2fb_1 e :=
  allSupported_iff check_60170d42a2fb_1 e
example : tests check_60170d42a2fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第一条（节选）　为了保障适龄儿童接受学前教育与托育服务的权利，规范学前教育与托育服务实施，促进学前教育事业与托育服务健康发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1af9d7fab8a_1 : Rule :=
  ⟨"保障适龄儿童接受学前教育与托育服务的权利", "规范学前教育与托育服务实施", ["促进学前教育事业与托育服务健康发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c1af9d7fab8a_1 (e : Evidence) :
    review check_c1af9d7fab8a_1 e = .allSupported ↔ aligned check_c1af9d7fab8a_1 e :=
  allSupported_iff check_c1af9d7fab8a_1 e
example : tests check_c1af9d7fab8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第一条（节选）　为了加强本市安全生产工作，防止和减少生产安全事故，保障人民群众生命、财产安全和城市安全，促进经济发展和社会稳定，根据《中华人民共和国安全生产法》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52431c4bad2c_1 : Rule :=
  ⟨"加强本市安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命、财产安全和城市安全", "促进经济发展和社会稳定"], (some "根据《中华人民共和国安全生产法》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_52431c4bad2c_1 (e : Evidence) :
    review check_52431c4bad2c_1 e = .allSupported ↔ aligned check_52431c4bad2c_1 e :=
  allSupported_iff check_52431c4bad2c_1 e
example : tests check_52431c4bad2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》及其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d24e8c610dab_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》及其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d24e8c610dab_1 (e : Evidence) :
    review check_d24e8c610dab_1 e = .allSupported ↔ aligned check_d24e8c610dab_1 e :=
  allSupported_iff check_d24e8c610dab_1 e
example : tests check_d24e8c610dab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第一条（节选）　为了保障适龄儿童、少年享有平等接受义务教育的权利，促进义务教育均衡发展，加强素质教育，保证义务教育的实施，根据《中华人民共和国义务教育法》及其他有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_3cfef4b3db1f_1 : Rule :=
  ⟨"保障适龄儿童、少年享有平等接受义务教育的权利", "促进义务教育均衡发展", ["加强素质教育", "保证义务教育的实施"], (some "根据《中华人民共和国义务教育法》及其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3cfef4b3db1f_1 (e : Evidence) :
    review check_3cfef4b3db1f_1 e = .allSupported ↔ aligned check_3cfef4b3db1f_1 e :=
  allSupported_iff check_3cfef4b3db1f_1 e
example : tests check_3cfef4b3db1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第一条（节选）　为了加强农业技术推广工作，促使农业科研成果和实用技术应用于农业生产，保障农业发展，实现农业现代化，根据《中华人民共和国农业技术推广法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_ddc7d9b8d56c_1 : Rule :=
  ⟨"加强农业技术推广工作", "促使农业科研成果和实用技术应用于农业生产", ["保障农业发展", "实现农业现代化"], (some "根据《中华人民共和国农业技术推广法》"), (some "结合本市实际情况")⟩
theorem rule_ddc7d9b8d56c_1 (e : Evidence) :
    review check_ddc7d9b8d56c_1 e = .allSupported ↔ aligned check_ddc7d9b8d56c_1 e :=
  allSupported_iff check_ddc7d9b8d56c_1 e
example : tests check_ddc7d9b8d56c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第一条（节选）　为了推广普通话和推行规范汉字，加强国家通用语言文字使用管理，发挥国家通用语言文字在社会生活中的作用，根据《中华人民共和国国家通用语言文字法》和其他有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_073535fbf1cb_1 : Rule :=
  ⟨"推广普通话和推行规范汉字", "加强国家通用语言文字使用管理", ["发挥国家通用语言文字在社会生活中的作用"], (some "根据《中华人民共和国国家通用语言文字法》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_073535fbf1cb_1 (e : Evidence) :
    review check_073535fbf1cb_1 e = .allSupported ↔ aligned check_073535fbf1cb_1 e :=
  allSupported_iff check_073535fbf1cb_1 e
example : tests check_073535fbf1cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第一条（节选）　为了加强土地管理，维护土地的社会主义公有制，保护、开发土地资源，合理利用土地，切实保护耕地，促进社会经济的可持续、高质量发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_0a5e96b40015_1 : Rule :=
  ⟨"加强土地管理", "维护土地的社会主义公有制", ["保护、开发土地资源", "合理利用土地", "切实保护耕地", "促进社会经济的可持续、高质量发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0a5e96b40015_1 (e : Evidence) :
    review check_0a5e96b40015_1 e = .allSupported ↔ aligned check_0a5e96b40015_1 e :=
  allSupported_iff check_0a5e96b40015_1 e
example : tests check_0a5e96b40015_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第一条（节选）　为了建设具有良好思想品德修养和业务素质的教师队伍，保障教师的合法权益，促进本市教育事业的发展，根据《中华人民共和国教师法》（以下简称教师法）和有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_338df1f281c2_1 : Rule :=
  ⟨"建设具有良好思想品德修养和业务素质的教师队伍", "保障教师的合法权益", ["促进本市教育事业的发展"], (some "根据《中华人民共和国教师法》（以下简称教师法）和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_338df1f281c2_1 (e : Evidence) :
    review check_338df1f281c2_1 e = .allSupported ↔ aligned check_338df1f281c2_1 e :=
  allSupported_iff check_338df1f281c2_1 e
example : tests check_338df1f281c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第一条（节选）　为了保障邮政普遍服务，规范和促进快递服务发展，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，加强对邮政市场的监督管理，根据《中华人民共和国邮政法》和其他有关法律、行政法规，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_363926a23f66_1 : Rule :=
  ⟨"保障邮政普遍服务", "规范和促进快递服务发展", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "加强对邮政市场的监督管理"], (some "根据《中华人民共和国邮政法》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_363926a23f66_1 (e : Evidence) :
    review check_363926a23f66_1 e = .allSupported ↔ aligned check_363926a23f66_1 e :=
  allSupported_iff check_363926a23f66_1 e
example : tests check_363926a23f66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_eb353d980f9d_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》"), (some "结合本市实际情况")⟩
theorem rule_eb353d980f9d_1 (e : Evidence) :
    review check_eb353d980f9d_1 e = .allSupported ↔ aligned check_eb353d980f9d_1 e :=
  allSupported_iff check_eb353d980f9d_1 e
example : tests check_eb353d980f9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第一条（节选）　为了保障少数民族的合法权益，维护和发展各民族的平等、团结、互助的社会主义民族关系，促进各民族共同繁荣，根据中华人民共和国宪法、有关法律和国务院颁布的《城市民族工作条例》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6ff44c957235_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展各民族的平等、团结、互助的社会主义民族关系", ["促进各民族共同繁荣"], (some "根据中华人民共和国宪法、有关法律和国务院颁布的《城市民族工作条例》"), (some "结合本市实际情况")⟩
theorem rule_6ff44c957235_1 (e : Evidence) :
    review check_6ff44c957235_1 e = .allSupported ↔ aligned check_6ff44c957235_1 e :=
  allSupported_iff check_6ff44c957235_1 e
example : tests check_6ff44c957235_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第一条（节选）　为了促进高质量充分就业，推动经济发展与扩大就业相协调，维护社会和谐稳定，扎实推进共同富裕，根据《中华人民共和国就业促进法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cec54cbf2876_1 : Rule :=
  ⟨"促进高质量充分就业", "推动经济发展与扩大就业相协调", ["维护社会和谐稳定", "扎实推进共同富裕"], (some "根据《中华人民共和国就业促进法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_cec54cbf2876_1 (e : Evidence) :
    review check_cec54cbf2876_1 e = .allSupported ↔ aligned check_cec54cbf2876_1 e :=
  allSupported_iff check_cec54cbf2876_1 e
example : tests check_cec54cbf2876_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第一条（节选）　为了加强居民委员会建设，服务居民群众，提高居民自治能力和自治水平，促进社区和谐，根据《中华人民共和国城市居民委员会组织法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_142b5a1330fc_1 : Rule :=
  ⟨"加强居民委员会建设", "服务居民群众", ["提高居民自治能力和自治水平", "促进社区和谐"], (some "根据《中华人民共和国城市居民委员会组织法》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_142b5a1330fc_1 (e : Evidence) :
    review check_142b5a1330fc_1 e = .allSupported ↔ aligned check_142b5a1330fc_1 e :=
  allSupported_iff check_142b5a1330fc_1 e
example : tests check_142b5a1330fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第一条（节选）　为了促进本市市民体育健身活动的开展，保障市民参加体育健身活动的合法权益，增强市民体质，根据《中华人民共和国体育法》、《全民健身条例》、《公共文化体育设施条例》等有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_35b03af98b37_1 : Rule :=
  ⟨"促进本市市民体育健身活动的开展", "保障市民参加体育健身活动的合法权益", ["增强市民体质"], (some "根据《中华人民共和国体育法》、《全民健身条例》、《公共文化体育设施条例》等有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_35b03af98b37_1 (e : Evidence) :
    review check_35b03af98b37_1 e = .allSupported ↔ aligned check_35b03af98b37_1 e :=
  allSupported_iff check_35b03af98b37_1 e
example : tests check_35b03af98b37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第一条（节选）　为了加强本市建筑市场的管理，维护建筑市场秩序，保障当事人的合法权益，根据《中华人民共和国建筑法》等有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_0520e5e1d2ae_1 : Rule :=
  ⟨"加强本市建筑市场的管理", "维护建筑市场秩序", ["保障当事人的合法权益"], (some "根据《中华人民共和国建筑法》等有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_0520e5e1d2ae_1 (e : Evidence) :
    review check_0520e5e1d2ae_1 e = .allSupported ↔ aligned check_0520e5e1d2ae_1 e :=
  allSupported_iff check_0520e5e1d2ae_1 e
example : tests check_0520e5e1d2ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第一条（节选）　为了加强本市建设工程材料管理，保证建设工程质量和安全，促进新型建设工程材料的发展，根据《中华人民共和国产品质量法》和《中华人民共和国建筑法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c911e051243c_1 : Rule :=
  ⟨"加强本市建设工程材料管理", "保证建设工程质量和安全", ["促进新型建设工程材料的发展"], (some "根据《中华人民共和国产品质量法》和《中华人民共和国建筑法》"), (some "结合本市实际情况")⟩
theorem rule_c911e051243c_1 (e : Evidence) :
    review check_c911e051243c_1 e = .allSupported ↔ aligned check_c911e051243c_1 e :=
  allSupported_iff check_c911e051243c_1 e
example : tests check_c911e051243c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第一条（节选）　为了加强本市建设工程质量和安全管理，保障人民群众生命和财产安全，根据《中华人民共和国建筑法》《建设工程质量管理条例》《建设工程安全生产管理条例》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7062fcb715b_1 : Rule :=
  ⟨"加强本市建设工程质量和安全管理", "保障人民群众生命和财产安全", [], (some "根据《中华人民共和国建筑法》《建设工程质量管理条例》《建设工程安全生产管理条例》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d7062fcb715b_1 (e : Evidence) :
    review check_d7062fcb715b_1 e = .allSupported ↔ aligned check_d7062fcb715b_1 e :=
  allSupported_iff check_d7062fcb715b_1 e
example : tests check_d7062fcb715b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第一条（节选）　为了倡导奉献、友爱、互助、进步的志愿服务精神，保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》及相关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfa4b7a34e12_1 : Rule :=
  ⟨"倡导奉献、友爱、互助、进步的志愿服务精神", "保障志愿者、志愿服务组织和志愿服务对象的合法权益", ["鼓励和规范志愿服务", "发展志愿服务事业", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》及相关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_bfa4b7a34e12_1 (e : Evidence) :
    review check_bfa4b7a34e12_1 e = .allSupported ↔ aligned check_bfa4b7a34e12_1 e :=
  allSupported_iff check_bfa4b7a34e12_1 e
example : tests check_bfa4b7a34e12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第一条（节选）　为了促进本市技术市场的健康发展，保障当事人的合法权益，根据《中华人民共和国科学技术进步法》《中华人民共和国民法典》以及其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2c0142faf49a_1 : Rule :=
  ⟨"促进本市技术市场的健康发展", "保障当事人的合法权益", [], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国民法典》以及其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_2c0142faf49a_1 (e : Evidence) :
    review check_2c0142faf49a_1 e = .allSupported ↔ aligned check_2c0142faf49a_1 e :=
  allSupported_iff check_2c0142faf49a_1 e
example : tests check_2c0142faf49a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第一条（节选）　为了加强对违法建筑的治理，提高城市环境质量，根据《中华人民共和国城乡规划法》等有关法律、行政法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_074fa8033073_1 : Rule :=
  ⟨"加强对违法建筑的治理", "提高城市环境质量", [], (some "根据《中华人民共和国城乡规划法》等有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_074fa8033073_1 (e : Evidence) :
    review check_074fa8033073_1 e = .allSupported ↔ aligned check_074fa8033073_1 e :=
  allSupported_iff check_074fa8033073_1 e
example : tests check_074fa8033073_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第一条（节选）　为了加强对排水与污水处理的管理，保障排水与污水处理设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，保护环境，根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efc9d9465cf8_1 : Rule :=
  ⟨"加强对排水与污水处理的管理", "保障排水与污水处理设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "保护环境"], (some "根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_efc9d9465cf8_1 (e : Evidence) :
    review check_efc9d9465cf8_1 e = .allSupported ↔ aligned check_efc9d9465cf8_1 e :=
  allSupported_iff check_efc9d9465cf8_1 e
example : tests check_efc9d9465cf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第一条（节选）　为了推进国际商事仲裁中心建设，加强涉外法治保障和服务工作，营造市场化、法治化、国际化一流营商环境，根据《中华人民共和国仲裁法》（以下简称《仲裁法》）等有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_901fbde0c448_1 : Rule :=
  ⟨"推进国际商事仲裁中心建设", "加强涉外法治保障和服务工作", ["营造市场化、法治化、国际化一流营商环境"], (some "根据《中华人民共和国仲裁法》（以下简称《仲裁法》）等有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_901fbde0c448_1 (e : Evidence) :
    review check_901fbde0c448_1 e = .allSupported ↔ aligned check_901fbde0c448_1 e :=
  allSupported_iff check_901fbde0c448_1 e
example : tests check_901fbde0c448_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第一条（节选）　为了推进上海国际贸易中心建设，推动贸易转型升级，服务构建新发展格局，实现高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fad0a1087d9_1 : Rule :=
  ⟨"推进上海国际贸易中心建设", "推动贸易转型升级", ["服务构建新发展格局", "实现高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3fad0a1087d9_1 (e : Evidence) :
    review check_3fad0a1087d9_1 e = .allSupported ↔ aligned check_3fad0a1087d9_1 e :=
  allSupported_iff check_3fad0a1087d9_1 e
example : tests check_3fad0a1087d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第一条（节选）　为了加快建设上海国际金融中心，坚定不移走中国特色金融发展之路，服务建设金融强国的战略目标，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d11432b70f0_1 : Rule :=
  ⟨"加快建设上海国际金融中心", "坚定不移走中国特色金融发展之路", ["服务建设金融强国的战略目标"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7d11432b70f0_1 (e : Evidence) :
    review check_7d11432b70f0_1 e = .allSupported ↔ aligned check_7d11432b70f0_1 e :=
  allSupported_iff check_7d11432b70f0_1 e
example : tests check_7d11432b70f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，加快建设具有全球影响力的科技创新中心，全面提升城市能级和核心竞争力，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4201e9beaee2_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "加快建设具有全球影响力的科技创新中心", ["全面提升城市能级和核心竞争力"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4201e9beaee2_1 (e : Evidence) :
    review check_4201e9beaee2_1 e = .allSupported ↔ aligned check_4201e9beaee2_1 e :=
  allSupported_iff check_4201e9beaee2_1 e
example : tests check_4201e9beaee2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第一条（节选）　为了保证教育法律、法规和国家教育方针、政策的贯彻执行，实施素质教育，提高教育质量，促进教育公平，推动教育事业科学发展，推进教育治理体系和治理能力建设，根据国务院《教育督导条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1c0a8b502c2_1 : Rule :=
  ⟨"保证教育法律、法规和国家教育方针、政策的贯彻执行", "实施素质教育", ["提高教育质量", "促进教育公平", "推动教育事业科学发展", "推进教育治理体系和治理能力建设"], (some "根据国务院《教育督导条例》"), (some "结合本市实际")⟩
theorem rule_e1c0a8b502c2_1 (e : Evidence) :
    review check_e1c0a8b502c2_1 e = .allSupported ↔ aligned check_e1c0a8b502c2_1 e :=
  allSupported_iff check_e1c0a8b502c2_1 e
example : tests check_e1c0a8b502c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第一条（节选）　为了保护自然人、法人和非法人组织与数据有关的权益，规范数据处理活动，促进数据依法有序自由流动，保障数据安全，加快数据要素市场培育，推动数字经济更好服务和融入新发展格局，根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73ae098bb7c2_1 : Rule :=
  ⟨"保护自然人、法人和非法人组织与数据有关的权益", "规范数据处理活动", ["促进数据依法有序自由流动", "保障数据安全", "加快数据要素市场培育", "推动数字经济更好服务和融入新发展格局"], (some "根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_73ae098bb7c2_1 (e : Evidence) :
    review check_73ae098bb7c2_1 e = .allSupported ↔ aligned check_73ae098bb7c2_1 e :=
  allSupported_iff check_73ae098bb7c2_1 e
example : tests check_73ae098bb7c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第一条（节选）　为了加强本市营业性文化娱乐场所和文化娱乐经营活动的管理，保障文化娱乐市场的健康发展，丰富人民群众的文化生活，根据国家的有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_108575d75441_1 : Rule :=
  ⟨"加强本市营业性文化娱乐场所和文化娱乐经营活动的管理", "保障文化娱乐市场的健康发展", ["丰富人民群众的文化生活"], (some "根据国家的有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_108575d75441_1 (e : Evidence) :
    review check_108575d75441_1 e = .allSupported ↔ aligned check_108575d75441_1 e :=
  allSupported_iff check_108575d75441_1 e
example : tests check_108575d75441_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第一条（节选）　为了加强对文物的保护，促进对文物的合理利用，传承优秀的历史文化遗产，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_016c7267f7f9_1 : Rule :=
  ⟨"加强对文物的保护", "促进对文物的合理利用", ["传承优秀的历史文化遗产"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_016c7267f7f9_1 (e : Evidence) :
    review check_016c7267f7f9_1 e = .allSupported ↔ aligned check_016c7267f7f9_1 e :=
  allSupported_iff check_016c7267f7f9_1 e
example : tests check_016c7267f7f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第一条（节选）　为了加强本市新建住宅交付使用的管理，保障居民入住的基本条件，制定本规定。
并列立法目的分项核对
-/
def check_9f837567d3ad_1 : Rule :=
  ⟨"加强本市新建住宅交付使用的管理", "保障居民入住的基本条件", [], none, none⟩
theorem rule_9f837567d3ad_1 (e : Evidence) :
    review check_9f837567d3ad_1 e = .allSupported ↔ aligned check_9f837567d3ad_1 e :=
  allSupported_iff check_9f837567d3ad_1 e
example : tests check_9f837567d3ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第一条（节选）　为了促进本市旅游业的发展，合理开发、有效保护旅游资源，规范旅游市场秩序，保障旅游者和旅游经营者的合法权益，根据《中华人民共和国旅游法》和有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e522a675232f_1 : Rule :=
  ⟨"促进本市旅游业的发展", "合理开发、有效保护旅游资源", ["规范旅游市场秩序", "保障旅游者和旅游经营者的合法权益"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_e522a675232f_1 (e : Evidence) :
    review check_e522a675232f_1 e = .allSupported ↔ aligned check_e522a675232f_1 e :=
  allSupported_iff check_e522a675232f_1 e
example : tests check_e522a675232f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第一条（节选）　为了推进无废城市建设，推动城市全面绿色转型，建设人与自然和谐共生的美丽上海，促进经济社会可持续、高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_041a6a6c507b_1 : Rule :=
  ⟨"推进无废城市建设", "推动城市全面绿色转型", ["建设人与自然和谐共生的美丽上海", "促进经济社会可持续、高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_041a6a6c507b_1 (e : Evidence) :
    review check_041a6a6c507b_1 e = .allSupported ↔ aligned check_041a6a6c507b_1 e :=
  allSupported_iff check_041a6a6c507b_1 e
example : tests check_041a6a6c507b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第一条（节选）　为了服务办好中国国际进口博览会（以下简称进口博览会），推进高水平开放与高质量发展，促进国际国内要素有序自由流动、资源高效配置、市场深度融合，推动共建创新包容的开放型世界经济，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef47906d77e0_1 : Rule :=
  ⟨"服务办好中国国际进口博览会（以下简称进口博览会）", "推进高水平开放与高质量发展", ["促进国际国内要素有序自由流动、资源高效配置、市场深度融合", "推动共建创新包容的开放型世界经济"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ef47906d77e0_1 (e : Evidence) :
    review check_ef47906d77e0_1 e = .allSupported ↔ aligned check_ef47906d77e0_1 e :=
  allSupported_iff check_ef47906d77e0_1 e
example : tests check_ef47906d77e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第一条（节选）　为了加强和规范本市机关运行保障工作，节约机关运行成本，促进机关高效有序运行，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_374ee63cd649_1 : Rule :=
  ⟨"加强和规范本市机关运行保障工作", "节约机关运行成本", ["促进机关高效有序运行"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_374ee63cd649_1 (e : Evidence) :
    review check_374ee63cd649_1 e = .allSupported ↔ aligned check_374ee63cd649_1 e :=
  allSupported_iff check_374ee63cd649_1 e
example : tests check_374ee63cd649_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_c9dfe2428413_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本市实际情况")⟩
theorem rule_c9dfe2428413_1 (e : Evidence) :
    review check_c9dfe2428413_1 e = .allSupported ↔ aligned check_c9dfe2428413_1 e :=
  allSupported_iff check_c9dfe2428413_1 e
example : tests check_c9dfe2428413_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第一条（节选）　为了加强本市标准化工作，提升产品和服务质量，促进科技进步和技术创新，提高经济社会发展水平，根据《中华人民共和国标准化法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4b3f4024383_1 : Rule :=
  ⟨"加强本市标准化工作", "提升产品和服务质量", ["促进科技进步和技术创新", "提高经济社会发展水平"], (some "根据《中华人民共和国标准化法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d4b3f4024383_1 (e : Evidence) :
    review check_d4b3f4024383_1 e = .allSupported ↔ aligned check_d4b3f4024383_1 e :=
  allSupported_iff check_d4b3f4024383_1 e
example : tests check_d4b3f4024383_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进城市治理体系和治理能力现代化，根据《中华人民共和国档案法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5645e67f5b6_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进城市治理体系和治理能力现代化"], (some "根据《中华人民共和国档案法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d5645e67f5b6_1 (e : Evidence) :
    review check_d5645e67f5b6_1 e = .allSupported ↔ aligned check_d5645e67f5b6_1 e :=
  allSupported_iff check_d5645e67f5b6_1 e
example : tests check_d5645e67f5b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第一条（节选）　为了规范检验检测活动，营造公平竞争的市场环境，促进检验检测行业健康有序发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7efc45a17005_1 : Rule :=
  ⟨"规范检验检测活动", "营造公平竞争的市场环境", ["促进检验检测行业健康有序发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7efc45a17005_1 (e : Evidence) :
    review check_7efc45a17005_1 e = .allSupported ↔ aligned check_7efc45a17005_1 e :=
  allSupported_iff check_7efc45a17005_1 e
example : tests check_7efc45a17005_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第一条（节选）　为了规范殡葬活动的管理，深化殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》以及其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_39929d89fc2b_1 : Rule :=
  ⟨"规范殡葬活动的管理", "深化殡葬改革", ["促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》以及其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_39929d89fc2b_1 (e : Evidence) :
    review check_39929d89fc2b_1 e = .allSupported ↔ aligned check_39929d89fc2b_1 e :=
  allSupported_iff check_39929d89fc2b_1 e
example : tests check_39929d89fc2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第一条（节选）　为了保障母亲和婴幼儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》和有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_014077948906_1 : Rule :=
  ⟨"保障母亲和婴幼儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_014077948906_1 (e : Evidence) :
    review check_014077948906_1 e = .allSupported ↔ aligned check_014077948906_1 e :=
  allSupported_iff check_014077948906_1 e
example : tests check_014077948906_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第一条（节选）　为了加强本市民用机场地区的管理，促进民用机场地区的建设和发展，保障民用机场的安全运营，维护驻场单位、旅客和货主的合法权益，根据《中华人民共和国民用航空法》、《民用机场管理条例》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a263785f8cf4_1 : Rule :=
  ⟨"加强本市民用机场地区的管理", "促进民用机场地区的建设和发展", ["保障民用机场的安全运营", "维护驻场单位、旅客和货主的合法权益"], (some "根据《中华人民共和国民用航空法》、《民用机场管理条例》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_a263785f8cf4_1 (e : Evidence) :
    review check_a263785f8cf4_1 e = .allSupported ↔ aligned check_a263785f8cf4_1 e :=
  allSupported_iff check_a263785f8cf4_1 e
example : tests check_a263785f8cf4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第一条（节选）　为了加强水上搜寻救助工作，保障生命财产安全，保护水域环境，根据《中华人民共和国突发事件应对法》《中华人民共和国海上交通安全法》《中华人民共和国内河交通安全管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2f81e80b2e6_1 : Rule :=
  ⟨"加强水上搜寻救助工作", "保障生命财产安全", ["保护水域环境"], (some "根据《中华人民共和国突发事件应对法》《中华人民共和国海上交通安全法》《中华人民共和国内河交通安全管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c2f81e80b2e6_1 (e : Evidence) :
    review check_c2f81e80b2e6_1 e = .allSupported ↔ aligned check_c2f81e80b2e6_1 e :=
  allSupported_iff check_c2f81e80b2e6_1 e
example : tests check_c2f81e80b2e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第一条（节选）　为了严格保护、节约、合理开发和利用水资源，充分发挥水资源的综合效益，推进生态文明建设，保障和促进本市经济和社会可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和其他有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fd9a52212196_1 : Rule :=
  ⟨"严格保护、节约、合理开发和利用水资源", "充分发挥水资源的综合效益", ["推进生态文明建设", "保障和促进本市经济和社会可持续发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_fd9a52212196_1 (e : Evidence) :
    review check_fd9a52212196_1 e = .allSupported ↔ aligned check_fd9a52212196_1 e :=
  allSupported_iff check_fd9a52212196_1 e
example : tests check_fd9a52212196_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第一条（节选）　为了维护本市水路运输市场秩序，保障水路运输经营者、旅客、货主和其他当事人的合法权益，促进水路运输事业的发展，规范水路运输管理，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8e8be50d9280_1 : Rule :=
  ⟨"维护本市水路运输市场秩序", "保障水路运输经营者、旅客、货主和其他当事人的合法权益", ["促进水路运输事业的发展", "规范水路运输管理"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_8e8be50d9280_1 (e : Evidence) :
    review check_8e8be50d9280_1 e = .allSupported ↔ aligned check_8e8be50d9280_1 e :=
  allSupported_iff check_8e8be50d9280_1 e
example : tests check_8e8be50d9280_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3d46e120560d_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3d46e120560d_1 (e : Evidence) :
    review check_3d46e120560d_1 e = .allSupported ↔ aligned check_3d46e120560d_1 e :=
  allSupported_iff check_3d46e120560d_1 e
example : tests check_3d46e120560d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第一条（节选）　为了保护消费者合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，服务全国统一大市场，推进国际消费中心城市建设，根据《中华人民共和国消费者权益保护法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4f5dee5a30b_1 : Rule :=
  ⟨"保护消费者合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展", "服务全国统一大市场", "推进国际消费中心城市建设"], (some "根据《中华人民共和国消费者权益保护法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f4f5dee5a30b_1 (e : Evidence) :
    review check_f4f5dee5a30b_1 e = .allSupported ↔ aligned check_f4f5dee5a30b_1 e :=
  allSupported_iff check_f4f5dee5a30b_1 e
example : tests check_f4f5dee5a30b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第一条（节选）　为了预防和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fa2c991aff9_1 : Rule :=
  ⟨"预防和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_7fa2c991aff9_1 (e : Evidence) :
    review check_7fa2c991aff9_1 e = .allSupported ↔ aligned check_7fa2c991aff9_1 e :=
  allSupported_iff check_7fa2c991aff9_1 e
example : tests check_7fa2c991aff9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第一条（节选）　为加快上海市漕河泾新兴技术开发区的建设，发展高技术、新技术及高技术、新技术产业（以下统称新兴技术及新兴技术产业），促进对外经济技术合作，推动传统工业的改造，根据国家有关法律、法规和《上海市经济技术开发区条例》，制定本条例。
并列立法目的与制定依据
-/
def check_572b20767c6d_1 : Rule :=
  ⟨"加快上海市漕河泾新兴技术开发区的建设", "发展高技术、新技术及高技术、新技术产业（以下统称新兴技术及新兴技术产业）", ["促进对外经济技术合作", "推动传统工业的改造"], (some "根据国家有关法律、法规和《上海市经济技术开发区条例》"), none⟩
theorem rule_572b20767c6d_1 (e : Evidence) :
    review check_572b20767c6d_1 e = .allSupported ↔ aligned check_572b20767c6d_1 e :=
  allSupported_iff check_572b20767c6d_1 e
example : tests check_572b20767c6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第一条（节选）　为了促进燃气事业高质量发展，保障燃气供应和公众生命财产安全、社会公共安全，维护燃气用户和燃气企业的合法权益，根据《城镇燃气管理条例》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_177d5a71248a_1 : Rule :=
  ⟨"促进燃气事业高质量发展", "保障燃气供应和公众生命财产安全、社会公共安全", ["维护燃气用户和燃气企业的合法权益"], (some "根据《城镇燃气管理条例》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_177d5a71248a_1 (e : Evidence) :
    review check_177d5a71248a_1 e = .allSupported ↔ aligned check_177d5a71248a_1 e :=
  allSupported_iff check_177d5a71248a_1 e
example : tests check_177d5a71248a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第一条（节选）　为保护和改善环境，防治污染，保障公众健康，推进生态文明建设，促进绿色发展和绿色生活，根据《中华人民共和国环境保护法》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_5065a928fc91_1 : Rule :=
  ⟨"保护和改善环境", "防治污染", ["保障公众健康", "推进生态文明建设", "促进绿色发展和绿色生活"], (some "根据《中华人民共和国环境保护法》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_5065a928fc91_1 (e : Evidence) :
    review check_5065a928fc91_1 e = .allSupported ↔ aligned check_5065a928fc91_1 e :=
  allSupported_iff check_5065a928fc91_1 e
example : tests check_5065a928fc91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第一条（节选）　为了加强本市生活垃圾管理，改善人居环境，促进城市精细化管理，维护生态安全，保障经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_247de5fb2342_1 : Rule :=
  ⟨"加强本市生活垃圾管理", "改善人居环境", ["促进城市精细化管理", "维护生态安全", "保障经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_247de5fb2342_1 (e : Evidence) :
    review check_247de5fb2342_1 e = .allSupported ↔ aligned check_247de5fb2342_1 e :=
  allSupported_iff check_247de5fb2342_1 e
example : tests check_247de5fb2342_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第一条（节选）　为了全面加强知识产权保护，激发创新创造活力，推动上海科技创新中心建设，营造国际一流的营商环境和创新环境，根据《中华人民共和国民法典》《中华人民共和国专利法》《中华人民共和国商标法》《中华人民共和国著作权法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e20ebd3c05f8_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发创新创造活力", ["推动上海科技创新中心建设", "营造国际一流的营商环境和创新环境"], (some "根据《中华人民共和国民法典》《中华人民共和国专利法》《中华人民共和国商标法》《中华人民共和国著作权法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e20ebd3c05f8_1 (e : Evidence) :
    review check_e20ebd3c05f8_1 e = .allSupported ↔ aligned check_e20ebd3c05f8_1 e :=
  allSupported_iff check_e20ebd3c05f8_1 e
example : tests check_e20ebd3c05f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第一条（节选）　为了提高本市社区公共文化服务水平，保障人民群众基本文化权益，繁荣和发展公共文化事业，根据国家有关法律、行政法规的规定，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_4634fbdddd88_1 : Rule :=
  ⟨"提高本市社区公共文化服务水平", "保障人民群众基本文化权益", ["繁荣和发展公共文化事业"], (some "根据国家有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_4634fbdddd88_1 (e : Evidence) :
    review check_4634fbdddd88_1 e = .allSupported ↔ aligned check_4634fbdddd88_1 e :=
  allSupported_iff check_4634fbdddd88_1 e
example : tests check_4634fbdddd88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第一条（节选）　为了加强和规范本市科学技术普及工作，提高公众科学素质，培育科学文化，推动经济发展和社会进步，加快建设具有全球影响力的科技创新中心，根据《中华人民共和国科学技术普及法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0001d21d3106_1 : Rule :=
  ⟨"加强和规范本市科学技术普及工作", "提高公众科学素质", ["培育科学文化", "推动经济发展和社会进步", "加快建设具有全球影响力的科技创新中心"], (some "根据《中华人民共和国科学技术普及法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0001d21d3106_1 (e : Evidence) :
    review check_0001d21d3106_1 e = .allSupported ↔ aligned check_0001d21d3106_1 e :=
  allSupported_iff check_0001d21d3106_1 e
example : tests check_0001d21d3106_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，加快建设具有全球影响力的科技创新中心，推动科技创新支撑和引领经济社会发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4b09f2502ad_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["加快建设具有全球影响力的科技创新中心", "推动科技创新支撑和引领经济社会发展"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c4b09f2502ad_1 (e : Evidence) :
    review check_c4b09f2502ad_1 e = .allSupported ↔ aligned check_c4b09f2502ad_1 e :=
  allSupported_iff check_c4b09f2502ad_1 e
example : tests check_c4b09f2502ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第一条（节选）　为了保障粮食有效供给，确保本市粮食安全，提高防范和抵御粮食安全风险能力，促进粮食产业高质量发展，维护经济社会稳定，根据《中华人民共和国粮食安全保障法》《粮食流通管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_184b7bdb6999_1 : Rule :=
  ⟨"保障粮食有效供给", "确保本市粮食安全", ["提高防范和抵御粮食安全风险能力", "促进粮食产业高质量发展", "维护经济社会稳定"], (some "根据《中华人民共和国粮食安全保障法》《粮食流通管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_184b7bdb6999_1 (e : Evidence) :
    review check_184b7bdb6999_1 e = .allSupported ↔ aligned check_184b7bdb6999_1 e :=
  allSupported_iff check_184b7bdb6999_1 e
example : tests check_184b7bdb6999_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第一条（节选）　为了发展精神卫生事业，规范和完善精神卫生服务，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa1fa3a5574d_1 : Rule :=
  ⟨"发展精神卫生事业", "规范和完善精神卫生服务", ["维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》"), (some "结合本市实际")⟩
theorem rule_fa1fa3a5574d_1 (e : Evidence) :
    review check_fa1fa3a5574d_1 e = .allSupported ↔ aligned check_fa1fa3a5574d_1 e :=
  allSupported_iff check_fa1fa3a5574d_1 e
example : tests check_fa1fa3a5574d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第一条（节选）　为了促进本市红十字事业发展，保护人的生命和健康，维护人的尊严，弘扬人道、博爱、奉献的红十字精神，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed8919f13dc8_1 : Rule :=
  ⟨"促进本市红十字事业发展", "保护人的生命和健康", ["维护人的尊严", "弘扬人道、博爱、奉献的红十字精神", "保障和规范红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ed8919f13dc8_1 (e : Evidence) :
    review check_ed8919f13dc8_1 e = .allSupported ↔ aligned check_ed8919f13dc8_1 e :=
  allSupported_iff check_ed8919f13dc8_1 e
example : tests check_ed8919f13dc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第一条（节选）　为了满足市民终身学习的需求，发展终身教育事业，推进学习型社会建设，促进人的全面发展，根据《中华人民共和国教育法》及其他法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d9c19d30985_1 : Rule :=
  ⟨"满足市民终身学习的需求", "发展终身教育事业", ["推进学习型社会建设", "促进人的全面发展"], (some "根据《中华人民共和国教育法》及其他法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8d9c19d30985_1 (e : Evidence) :
    review check_8d9c19d30985_1 e = .allSupported ↔ aligned check_8d9c19d30985_1 e :=
  allSupported_iff check_8d9c19d30985_1 e
example : tests check_8d9c19d30985_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第一条（节选）　为了促进本市绿化事业的发展，改善和保护生态环境，根据国务院《城市绿化条例》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_56ed3d6c96c9_1 : Rule :=
  ⟨"促进本市绿化事业的发展", "改善和保护生态环境", [], (some "根据国务院《城市绿化条例》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_56ed3d6c96c9_1 (e : Evidence) :
    review check_56ed3d6c96c9_1 e = .allSupported ↔ aligned check_56ed3d6c96c9_1 e :=
  allSupported_iff check_56ed3d6c96c9_1 e
example : tests check_56ed3d6c96c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第一条（节选）　为了推进绿色建筑高质量发展，提升建筑品质，节约资源，减少污染和碳排放，改善人居环境，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_83b95ecc25f1_1 : Rule :=
  ⟨"推进绿色建筑高质量发展", "提升建筑品质", ["节约资源", "减少污染和碳排放", "改善人居环境"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_83b95ecc25f1_1 (e : Evidence) :
    review check_83b95ecc25f1_1 e = .allSupported ↔ aligned check_83b95ecc25f1_1 e :=
  allSupported_iff check_83b95ecc25f1_1 e
example : tests check_83b95ecc25f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第一条（节选）　为了防治职业病，保护劳动者的身体健康，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7e65e32e17f3_1 : Rule :=
  ⟨"防治职业病", "保护劳动者的身体健康", [], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_7e65e32e17f3_1 (e : Evidence) :
    review check_7e65e32e17f3_1 e = .allSupported ↔ aligned check_7e65e32e17f3_1 e :=
  allSupported_iff check_7e65e32e17f3_1 e
example : tests check_7e65e32e17f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第一条（节选）　为了保障职工的民主权利，构建和谐稳定的劳动关系，促进职工和企业、事业单位以及民办非企业单位等组织共同发展，根据《中华人民共和国宪法》、《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国公司法》、《中华人民共和国劳动合同法》以及其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e3e8cbd58a1_1 : Rule :=
  ⟨"保障职工的民主权利", "构建和谐稳定的劳动关系", ["促进职工和企业、事业单位以及民办非企业单位等组织共同发展"], (some "根据《中华人民共和国宪法》、《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国公司法》、《中华人民共和国劳动合同法》以及其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2e3e8cbd58a1_1 (e : Evidence) :
    review check_2e3e8cbd58a1_1 e = .allSupported ↔ aligned check_2e3e8cbd58a1_1 e :=
  allSupported_iff check_2e3e8cbd58a1_1 e
example : tests check_2e3e8cbd58a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第一条（节选）　为了保障航道畅通和通航安全，充分发挥航道在水路运输中的基础性作用，促进上海国际航运中心建设，根据《中华人民共和国航道法》和相关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b2b686147cd_1 : Rule :=
  ⟨"保障航道畅通和通航安全", "充分发挥航道在水路运输中的基础性作用", ["促进上海国际航运中心建设"], (some "根据《中华人民共和国航道法》和相关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3b2b686147cd_1 (e : Evidence) :
    review check_3b2b686147cd_1 e = .allSupported ↔ aligned check_3b2b686147cd_1 e :=
  allSupported_iff check_3b2b686147cd_1 e
example : tests check_3b2b686147cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第一条（节选）　为了加强船舶污染防治，保护生态环境，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国长江保护法》《中华人民共和国水污染防治法》《中华人民共和国海洋环境保护法》《防治船舶污染海洋环境管理条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a97b3fe4cc8_1 : Rule :=
  ⟨"加强船舶污染防治", "保护生态环境", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国长江保护法》《中华人民共和国水污染防治法》《中华人民共和国海洋环境保护法》《防治船舶污染海洋环境管理条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9a97b3fe4cc8_1 (e : Evidence) :
    review check_9a97b3fe4cc8_1 e = .allSupported ↔ aligned check_9a97b3fe4cc8_1 e :=
  allSupported_iff check_9a97b3fe4cc8_1 e
example : tests check_9a97b3fe4cc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第一条（节选）　为了促进全社会节约用水，提高水资源利用效率，保障水安全，推进生态文明建设，推动经济社会高质量发展，根据《中华人民共和国水法》《节约用水条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00e95d6e8d64_1 : Rule :=
  ⟨"促进全社会节约用水", "提高水资源利用效率", ["保障水安全", "推进生态文明建设", "推动经济社会高质量发展"], (some "根据《中华人民共和国水法》《节约用水条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_00e95d6e8d64_1 (e : Evidence) :
    review check_00e95d6e8d64_1 e = .allSupported ↔ aligned check_00e95d6e8d64_1 e :=
  allSupported_iff check_00e95d6e8d64_1 e
example : tests check_00e95d6e8d64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，推动全社会绿色低碳转型，促进本市经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和其他有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ed908e1adff_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "推动全社会绿色低碳转型", "促进本市经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和其他有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_0ed908e1adff_1 (e : Evidence) :
    review check_0ed908e1adff_1 e = .allSupported ↔ aligned check_0ed908e1adff_1 e :=
  allSupported_iff check_0ed908e1adff_1 e
example : tests check_0ed908e1adff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，促进生产、贸易和科学技术的发展，维护国家、法人和公民的利益，根据《中华人民共和国计量法》和其他有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_65e3201e740e_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["促进生产、贸易和科学技术的发展", "维护国家、法人和公民的利益"], (some "根据《中华人民共和国计量法》和其他有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_65e3201e740e_1 (e : Evidence) :
    review check_65e3201e740e_1 e = .allSupported ↔ aligned check_65e3201e740e_1 e :=
  allSupported_iff check_65e3201e740e_1 e
example : tests check_65e3201e740e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第一条（节选）　为了加强轨道交通管理，促进轨道交通建设，保障安全运营，维护乘客的合法权益，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a0188ff8101d_1 : Rule :=
  ⟨"加强轨道交通管理", "促进轨道交通建设", ["保障安全运营", "维护乘客的合法权益"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_a0188ff8101d_1 (e : Evidence) :
    review check_a0188ff8101d_1 e = .allSupported ↔ aligned check_a0188ff8101d_1 e :=
  allSupported_iff check_a0188ff8101d_1 e
example : tests check_a0188ff8101d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第一条（节选）　为了加强道路交通管理，保障道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》及其实施条例等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6554fedcb342_1 : Rule :=
  ⟨"加强道路交通管理", "保障道路交通有序、安全、畅通", [], (some "根据《中华人民共和国道路交通安全法》及其实施条例等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6554fedcb342_1 (e : Evidence) :
    review check_6554fedcb342_1 e = .allSupported ↔ aligned check_6554fedcb342_1 e :=
  allSupported_iff check_6554fedcb342_1 e
example : tests check_6554fedcb342_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第一条（节选）　为了维护本市道路运输市场秩序，保障道路运输安全，保护道路运输各方当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2306ce51d710_1 : Rule :=
  ⟨"维护本市道路运输市场秩序", "保障道路运输安全", ["保护道路运输各方当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》"), (some "结合本市实际")⟩
theorem rule_2306ce51d710_1 (e : Evidence) :
    review check_2306ce51d710_1 e = .allSupported ↔ aligned check_2306ce51d710_1 e :=
  allSupported_iff check_2306ce51d710_1 e
example : tests check_2306ce51d710_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人身和财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e5067337c17_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人身和财产安全"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3e5067337c17_1 (e : Evidence) :
    review check_3e5067337c17_1 e = .allSupported ↔ aligned check_3e5067337c17_1 e :=
  allSupported_iff check_3e5067337c17_1 e
example : tests check_3e5067337c17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第一条（节选）　为了加强非机动车安全管理，预防和减少交通、火灾等安全事故，保障公众生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ce655c35f24_1 : Rule :=
  ⟨"加强非机动车安全管理", "预防和减少交通、火灾等安全事故", ["保障公众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》《中华人民共和国道路交通安全法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6ce655c35f24_1 (e : Evidence) :
    review check_6ce655c35f24_1 e = .allSupported ↔ aligned check_6ce655c35f24_1 e :=
  allSupported_iff check_6ce655c35f24_1 e
example : tests check_6ce655c35f24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，传承和发展上海历史文脉，继承和弘扬中华民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》（以下简称《非物质文化遗产法》）等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_866ab8169fa6_1 : Rule :=
  ⟨"加强对非物质文化遗产的保护", "传承和发展上海历史文脉", ["继承和弘扬中华民族优秀传统文化"], (some "根据《中华人民共和国非物质文化遗产法》（以下简称《非物质文化遗产法》）等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_866ab8169fa6_1 (e : Evidence) :
    review check_866ab8169fa6_1 e = .allSupported ↔ aligned check_866ab8169fa6_1 e :=
  allSupported_iff check_866ab8169fa6_1 e
example : tests check_866ab8169fa6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第一条（节选）　为了保障音像事业的健康、有序发展，促进音像事业的繁荣，丰富人民群众的文化生活，推进社会主义精神文明和物质文明建设，根据国务院《音像制品管理条例》及有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_1b77d9107148_1 : Rule :=
  ⟨"保障音像事业的健康、有序发展", "促进音像事业的繁荣", ["丰富人民群众的文化生活", "推进社会主义精神文明和物质文明建设"], (some "根据国务院《音像制品管理条例》及有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_1b77d9107148_1 (e : Evidence) :
    review check_1b77d9107148_1 e = .allSupported ↔ aligned check_1b77d9107148_1 e :=
  allSupported_iff check_1b77d9107148_1 e
example : tests check_1b77d9107148_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》（以下简称《食品安全法》）等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aabc3adf7d85_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》（以下简称《食品安全法》）等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_aabc3adf7d85_1 (e : Evidence) :
    review check_aabc3adf7d85_1 e = .allSupported ↔ aligned check_aabc3adf7d85_1 e :=
  allSupported_iff check_aabc3adf7d85_1 e
example : tests check_aabc3adf7d85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第一条（节选）　为了加强饮用水水源保护，提高饮用水水源水质，保证饮用水安全，保障公众身体健康和生命安全，促进经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cffcf441d6c_1 : Rule :=
  ⟨"加强饮用水水源保护", "提高饮用水水源水质", ["保证饮用水安全", "保障公众身体健康和生命安全", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7cffcf441d6c_1 (e : Evidence) :
    review check_7cffcf441d6c_1 e = .allSupported ↔ aligned check_7cffcf441d6c_1 e :=
  allSupported_iff check_7cffcf441d6c_1 e
example : tests check_7cffcf441d6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第一条（节选）　为了鼓励引进技术的吸收与创新，提高本市引进技术的吸收与创新能力，加快产业升级和技术进步，促进经济和社会发展，根据有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_c7d5c65f8696_1 : Rule :=
  ⟨"鼓励引进技术的吸收与创新", "提高本市引进技术的吸收与创新能力", ["加快产业升级和技术进步", "促进经济和社会发展"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_c7d5c65f8696_1 (e : Evidence) :
    review check_c7d5c65f8696_1 e = .allSupported ↔ aligned check_c7d5c65f8696_1 e :=
  allSupported_iff check_c7d5c65f8696_1 e
example : tests check_c7d5c65f8696_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第一条（节选）　为了加强上海港口管理，维护港口的安全与经营秩序，保护当事人的合法权益，促进港口的建设与发展，推动上海国际航运中心的建设，根据《中华人民共和国港口法》和相关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3a39d0f87f2_1 : Rule :=
  ⟨"加强上海港口管理", "维护港口的安全与经营秩序", ["保护当事人的合法权益", "促进港口的建设与发展", "推动上海国际航运中心的建设"], (some "根据《中华人民共和国港口法》和相关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f3a39d0f87f2_1 (e : Evidence) :
    review check_f3a39d0f87f2_1 e = .allSupported ↔ aligned check_f3a39d0f87f2_1 e :=
  allSupported_iff check_f3a39d0f87f2_1 e
example : tests check_f3a39d0f87f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
