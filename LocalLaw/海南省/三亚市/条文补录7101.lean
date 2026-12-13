import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划建设，促进教育事业优质均衡发展，服务和保障海南自由贸易港建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5a4d57e07a4_1 : Rule :=
  ⟨"加强中小学校、幼儿园的规划建设", "促进教育事业优质均衡发展", ["服务和保障海南自由贸易港建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b5a4d57e07a4_1 (e : Evidence) :
    review check_b5a4d57e07a4_1 e = .allSupported ↔ aligned check_b5a4d57e07a4_1 e :=
  allSupported_iff check_b5a4d57e07a4_1 e
example : tests check_b5a4d57e07a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第一条（节选）　为了促进乡村民宿产业持续健康发展，规范乡村民宿管理，提升乡村民宿品质，保障乡村民宿经营者和消费者合法权益，推动乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c97512fdbe0e_1 : Rule :=
  ⟨"促进乡村民宿产业持续健康发展", "规范乡村民宿管理", ["提升乡村民宿品质", "保障乡村民宿经营者和消费者合法权益", "推动乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c97512fdbe0e_1 (e : Evidence) :
    review check_c97512fdbe0e_1 e = .allSupported ↔ aligned check_c97512fdbe0e_1 e :=
  allSupported_iff check_c97512fdbe0e_1 e
example : tests check_c97512fdbe0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第一条（节选）　为了规范公园的规划、建设、保护和管理，发挥公园的公共服务功能，改善人居环境，推进生态文明建设，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0227a6c11db_1 : Rule :=
  ⟨"规范公园的规划、建设、保护和管理", "发挥公园的公共服务功能", ["改善人居环境", "推进生态文明建设"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_e0227a6c11db_1 (e : Evidence) :
    review check_e0227a6c11db_1 e = .allSupported ↔ aligned check_e0227a6c11db_1 e :=
  allSupported_iff check_e0227a6c11db_1 e
example : tests check_e0227a6c11db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第一条（节选）　为了规范本市制定地方性法规的活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治三亚，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《海南省制定与批准地方性法规条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f499fe853f4c_1 : Rule :=
  ⟨"规范本市制定地方性法规的活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市", "建设法治三亚"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《海南省制定与批准地方性法规条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f499fe853f4c_1 (e : Evidence) :
    review check_f499fe853f4c_1 e = .allSupported ↔ aligned check_f499fe853f4c_1 e :=
  allSupported_iff check_f499fe853f4c_1 e
example : tests check_f499fe853f4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第一条（节选）　为了加强历史文化名镇、名村的保护、利用与监督管理，传承优秀历史文化，推动文化和旅游融合发展，根据《历史文化名城名镇名村保护条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3a2a7d50f39_1 : Rule :=
  ⟨"加强历史文化名镇、名村的保护、利用与监督管理", "传承优秀历史文化", ["推动文化和旅游融合发展"], (some "根据《历史文化名城名镇名村保护条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f3a2a7d50f39_1 (e : Evidence) :
    review check_f3a2a7d50f39_1 e = .allSupported ↔ aligned check_f3a2a7d50f39_1 e :=
  allSupported_iff check_f3a2a7d50f39_1 e
example : tests check_f3a2a7d50f39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第一条（节选）　为了有效防治扬尘污染，持续改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《海南省大气污染防治条例》等有关法律、法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_b054d8ec9ad5_1 : Rule :=
  ⟨"有效防治扬尘污染", "持续改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《海南省大气污染防治条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_b054d8ec9ad5_1 (e : Evidence) :
    review check_b054d8ec9ad5_1 e = .allSupported ↔ aligned check_b054d8ec9ad5_1 e :=
  allSupported_iff check_b054d8ec9ad5_1 e
example : tests check_b054d8ec9ad5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，保护河道生态环境，发挥河道的综合效益，推进国家生态文明试验区建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6dc159cc91c3_1 : Rule :=
  ⟨"加强河道管理", "保障防洪安全", ["保护河道生态环境", "发挥河道的综合效益", "推进国家生态文明试验区建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6dc159cc91c3_1 (e : Evidence) :
    review check_6dc159cc91c3_1 e = .allSupported ↔ aligned check_6dc159cc91c3_1 e :=
  allSupported_iff check_6dc159cc91c3_1 e
example : tests check_6dc159cc91c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c81e1785719e_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c81e1785719e_1 (e : Evidence) :
    review check_c81e1785719e_1 e = .allSupported ↔ aligned check_c81e1785719e_1 e :=
  allSupported_iff check_c81e1785719e_1 e
example : tests check_c81e1785719e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第一条（节选）　为了加强餐厨垃圾管理，改善人居环境，保障食品安全和公众身体健康，根据《中华人民共和国固体废物污染环境防治法》《海南省生活垃圾管理条例》《海南省城乡容貌和环境卫生管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fcd175a53953_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "改善人居环境", ["保障食品安全和公众身体健康"], (some "根据《中华人民共和国固体废物污染环境防治法》《海南省生活垃圾管理条例》《海南省城乡容貌和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fcd175a53953_1 (e : Evidence) :
    review check_fcd175a53953_1 e = .allSupported ↔ aligned check_fcd175a53953_1 e :=
  allSupported_iff check_fcd175a53953_1 e
example : tests check_fcd175a53953_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第一条（节选）　为了有效防治餐饮业油烟污染，持续改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《海南省大气污染防治条例》等有关法律、法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_314e030b4cd6_1 : Rule :=
  ⟨"有效防治餐饮业油烟污染", "持续改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《海南省大气污染防治条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_314e030b4cd6_1 (e : Evidence) :
    review check_314e030b4cd6_1 e = .allSupported ↔ aligned check_314e030b4cd6_1 e :=
  allSupported_iff check_314e030b4cd6_1 e
example : tests check_314e030b4cd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第一条（节选）　为了保障三沙市人民代表大会常务委员会（以下简称常务委员会）依法行使职权，健全其议事程序，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规规定，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_5c7e6830570b_1 : Rule :=
  ⟨"保障三沙市人民代表大会常务委员会（以下简称常务委员会）依法行使职权", "健全其议事程序", [], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规规定"), (some "结合工作实际")⟩
theorem rule_5c7e6830570b_1 (e : Evidence) :
    review check_5c7e6830570b_1 e = .allSupported ↔ aligned check_5c7e6830570b_1 e :=
  allSupported_iff check_5c7e6830570b_1 e
example : tests check_5c7e6830570b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
