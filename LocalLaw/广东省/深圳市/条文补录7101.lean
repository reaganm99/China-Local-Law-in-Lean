import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第一条（节选）　为了鼓励和规范义工服务活动，推动义工服务事业的健康发展，弘扬社会主义道德风尚，促进社会和谐，根据有关法律、法规的规定，结合本市的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_859ead5dff3e_1 : Rule :=
  ⟨"鼓励和规范义工服务活动", "推动义工服务事业的健康发展", ["弘扬社会主义道德风尚", "促进社会和谐"], (some "根据有关法律、法规的规定"), (some "结合本市的实际情况")⟩
theorem rule_859ead5dff3e_1 (e : Evidence) :
    review check_859ead5dff3e_1 e = .allSupported ↔ aligned check_859ead5dff3e_1 e :=
  allSupported_iff check_859ead5dff3e_1 e
example : tests check_859ead5dff3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第一条（节选）　为了保障深圳市人民代表大会代表（以下简称代表）依法提出建议、批评和意见，规范建议、批评和意见办理工作，提高建议、批评和意见办理质量，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和《广东省各级人民代表大会代表建议、批评和意见办理规定》等法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_abd9cb42a643_1 : Rule :=
  ⟨"保障深圳市人民代表大会代表（以下简称代表）依法提出建议、批评和意见", "规范建议、批评和意见办理工作", ["提高建议、批评和意见办理质量"], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和《广东省各级人民代表大会代表建议、批评和意见办理规定》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_abd9cb42a643_1 (e : Evidence) :
    review check_abd9cb42a643_1 e = .allSupported ↔ aligned check_abd9cb42a643_1 e :=
  allSupported_iff check_abd9cb42a643_1 e
example : tests check_abd9cb42a643_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第一条（节选）　为了保障深圳市人民代表大会及其常务委员会正确行使宪法和法律赋予的职权，规范深圳国民经济和社会发展计划和预算以及它们执行情况的报告的审查和批准程序，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合深圳市的实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_4900fe93bf39_1 : Rule :=
  ⟨"保障深圳市人民代表大会及其常务委员会正确行使宪法和法律赋予的职权", "规范深圳国民经济和社会发展计划和预算以及它们执行情况的报告的审查和批准程序", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合深圳市的实际情况")⟩
theorem rule_4900fe93bf39_1 (e : Evidence) :
    review check_4900fe93bf39_1 e = .allSupported ↔ aligned check_4900fe93bf39_1 e :=
  allSupported_iff check_4900fe93bf39_1 e
example : tests check_4900fe93bf39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第一条（节选）　为了规范深圳市人民代表大会常务委员会（以下简称常委会）的听证活动，促进常委会工作的民主化和科学化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定，结合深圳市的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4c4d338f2d56_1 : Rule :=
  ⟨"规范深圳市人民代表大会常务委员会（以下简称常委会）的听证活动", "促进常委会工作的民主化和科学化", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定"), (some "结合深圳市的实际情况")⟩
theorem rule_4c4d338f2d56_1 (e : Evidence) :
    review check_4c4d338f2d56_1 e = .allSupported ↔ aligned check_4c4d338f2d56_1 e :=
  allSupported_iff check_4c4d338f2d56_1 e
example : tests check_4c4d338f2d56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第一条（节选）　为加强深圳市人民代表大会常务委员会（以下简称常务委员会）与人民代表大会代表（以下简称代表）的联系，保障代表执行职务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《广东省实施（中华人民共和国全国人民代表大会和地方各级人民代表大会代表法）办法》，制定本规定。
并列立法目的与制定依据
-/
def check_a6ad4f9b4303_1 : Rule :=
  ⟨"加强深圳市人民代表大会常务委员会（以下简称常务委员会）与人民代表大会代表（以下简称代表）的联系", "保障代表执行职务", ["发挥代表作用"], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《广东省实施（中华人民共和国全国人民代表大会和地方各级人民代表大会代表法）办法》"), none⟩
theorem rule_a6ad4f9b4303_1 (e : Evidence) :
    review check_a6ad4f9b4303_1 e = .allSupported ↔ aligned check_a6ad4f9b4303_1 e :=
  allSupported_iff check_a6ad4f9b4303_1 e
example : tests check_a6ad4f9b4303_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第一条（节选）　为了完善住房保障制度，改善住房困难群体居住条件，促进社会和谐和经济健康稳定发展，提高城市竞争力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7257f4aa1490_1 : Rule :=
  ⟨"完善住房保障制度", "改善住房困难群体居住条件", ["促进社会和谐和经济健康稳定发展", "提高城市竞争力"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7257f4aa1490_1 (e : Evidence) :
    review check_7257f4aa1490_1 e = .allSupported ↔ aligned check_7257f4aa1490_1 e :=
  allSupported_iff check_7257f4aa1490_1 e
example : tests check_7257f4aa1490_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第一条（节选）　为了规范停车场规划建设活动，维护机动车停放秩序，保障城市交通协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e77d893e5646_1 : Rule :=
  ⟨"规范停车场规划建设活动", "维护机动车停放秩序", ["保障城市交通协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e77d893e5646_1 (e : Evidence) :
    review check_e77d893e5646_1 e = .allSupported ↔ aligned check_e77d893e5646_1 e :=
  allSupported_iff check_e77d893e5646_1 e
example : tests check_e77d893e5646_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第一条（节选）　为了规范深圳市公用事业特许经营活动，保障公众利益和公用事业特许经营者的合法权益，促进公用事业健康发展，根据《中华人民共和国行政许可法》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0549520b35d8_1 : Rule :=
  ⟨"规范深圳市公用事业特许经营活动", "保障公众利益和公用事业特许经营者的合法权益", ["促进公用事业健康发展"], (some "根据《中华人民共和国行政许可法》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0549520b35d8_1 (e : Evidence) :
    review check_0549520b35d8_1 e = .allSupported ↔ aligned check_0549520b35d8_1 e :=
  allSupported_iff check_0549520b35d8_1 e
example : tests check_0549520b35d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第一条（节选）　为了规范制定法规活动，健全本市立法制度，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eed50226ea34_1 : Rule :=
  ⟨"规范制定法规活动", "健全本市立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_eed50226ea34_1 (e : Evidence) :
    review check_eed50226ea34_1 e = .allSupported ↔ aligned check_eed50226ea34_1 e :=
  allSupported_iff check_eed50226ea34_1 e
example : tests check_eed50226ea34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第一条（节选）　为了加强学校安全管理，保护学生的人身安全，维护教育教学秩序，预防和处理学校安全事故，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63f3a9233628_1 : Rule :=
  ⟨"加强学校安全管理", "保护学生的人身安全", ["维护教育教学秩序", "预防和处理学校安全事故"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_63f3a9233628_1 (e : Evidence) :
    review check_63f3a9233628_1 e = .allSupported ↔ aligned check_63f3a9233628_1 e :=
  allSupported_iff check_63f3a9233628_1 e
example : tests check_63f3a9233628_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第一条（节选）　为了加强安全管理，预防和减少安全事故发生，保障人身和财产安全，促进经济发展和社会和谐稳定，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_622b7411ad0a_1 : Rule :=
  ⟨"加强安全管理", "预防和减少安全事故发生", ["保障人身和财产安全", "促进经济发展和社会和谐稳定"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_622b7411ad0a_1 (e : Evidence) :
    review check_622b7411ad0a_1 e = .allSupported ↔ aligned check_622b7411ad0a_1 e :=
  allSupported_iff check_622b7411ad0a_1 e
example : tests check_622b7411ad0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第一条（节选）　为了充分发挥工会在维护职工合法权益、构建和发展和谐劳动关系中的积极作用，促进社会和谐，依据《中华人民共和国工会法》（以下简称《工会法》），结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_9e380eab44db_1 : Rule :=
  ⟨"充分发挥工会在维护职工合法权益、构建和发展和谐劳动关系中的积极作用", "促进社会和谐", [], (some "依据《中华人民共和国工会法》（以下简称《工会法》）"), (some "结合本市实际")⟩
theorem rule_9e380eab44db_1 (e : Evidence) :
    review check_9e380eab44db_1 e = .allSupported ↔ aligned check_9e380eab44db_1 e :=
  allSupported_iff check_9e380eab44db_1 e
example : tests check_9e380eab44db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第一条（节选）　为了加强和规范深圳市市、区人民代表大会常务委员会（以下简称市、区人大常委会）执法检查工作，保证法律、法规在本行政区域内的实施，根据《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fc50242d53c_1 : Rule :=
  ⟨"加强和规范深圳市市、区人民代表大会常务委员会（以下简称市、区人大常委会）执法检查工作", "保证法律、法规在本行政区域内的实施", [], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8fc50242d53c_1 (e : Evidence) :
    review check_8fc50242d53c_1 e = .allSupported ↔ aligned check_8fc50242d53c_1 e :=
  allSupported_iff check_8fc50242d53c_1 e
example : tests check_8fc50242d53c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第一条（节选）　为了维护公共安全和社会稳定，加强对建筑市场严重违法行为的处理，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_74ddd4c36ca9_1 : Rule :=
  ⟨"维护公共安全和社会稳定", "加强对建筑市场严重违法行为的处理", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_74ddd4c36ca9_1 (e : Evidence) :
    review check_74ddd4c36ca9_1 e = .allSupported ↔ aligned check_74ddd4c36ca9_1 e :=
  allSupported_iff check_74ddd4c36ca9_1 e
example : tests check_74ddd4c36ca9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第一条（节选）　为了减少建筑废弃物的排放，提高建筑废弃物的利用水平，促进循环经济发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_520bbccb31f3_1 : Rule :=
  ⟨"减少建筑废弃物的排放", "提高建筑废弃物的利用水平", ["促进循环经济发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_520bbccb31f3_1 (e : Evidence) :
    review check_520bbccb31f3_1 e = .allSupported ↔ aligned check_520bbccb31f3_1 e :=
  allSupported_iff check_520bbccb31f3_1 e
example : tests check_520bbccb31f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第一条（节选）　为了加强对建设工程质量的监督管理，明确工程质量责任，保证工程质量，维护工程建设各方主体和使用者的合法权益，根据《中华人民共和国建筑法》等法律、法规，结合深圳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fff5969e256_1 : Rule :=
  ⟨"加强对建设工程质量的监督管理", "明确工程质量责任", ["保证工程质量", "维护工程建设各方主体和使用者的合法权益"], (some "根据《中华人民共和国建筑法》等法律、法规"), (some "结合深圳市实际")⟩
theorem rule_0fff5969e256_1 (e : Evidence) :
    review check_0fff5969e256_1 e = .allSupported ↔ aligned check_0fff5969e256_1 e :=
  allSupported_iff check_0fff5969e256_1 e
example : tests check_0fff5969e256_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第一条（节选）　为了规范和促进法律援助工作，维护公民的合法权益，根据国务院《法律援助条例》和《广东省法律援助条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5ff2b8418a7_1 : Rule :=
  ⟨"规范和促进法律援助工作", "维护公民的合法权益", [], (some "根据国务院《法律援助条例》和《广东省法律援助条例》的规定"), (some "结合本市实际")⟩
theorem rule_f5ff2b8418a7_1 (e : Evidence) :
    review check_f5ff2b8418a7_1 e = .allSupported ↔ aligned check_f5ff2b8418a7_1 e :=
  allSupported_iff check_f5ff2b8418a7_1 e
example : tests check_f5ff2b8418a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第一条（节选）　为了加强深圳海上交通安全管理，保障人身和财产的安全，促进深圳经济和社会发展，根据《中华人民共和国海上交通安全法》等法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_160e86615b3c_1 : Rule :=
  ⟨"加强深圳海上交通安全管理", "保障人身和财产的安全", ["促进深圳经济和社会发展"], (some "根据《中华人民共和国海上交通安全法》等法律、法规"), none⟩
theorem rule_160e86615b3c_1 (e : Evidence) :
    review check_160e86615b3c_1 e = .allSupported ↔ aligned check_160e86615b3c_1 e :=
  allSupported_iff check_160e86615b3c_1 e
example : tests check_160e86615b3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第一条（节选）　为了保护、培育森林资源，有效发挥森林涵养水源、保持水土、防风固沙、调节气候、改善生态环境和美化城市的作用，根据《中华人民共和国森林法》《广东省森林保护管理条例》等有关法律、法规，结合深圳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19e478816fca_1 : Rule :=
  ⟨"保护、培育森林资源", "有效发挥森林涵养水源、保持水土、防风固沙、调节气候、改善生态环境和美化城市的作用", [], (some "根据《中华人民共和国森林法》《广东省森林保护管理条例》等有关法律、法规"), (some "结合深圳市实际")⟩
theorem rule_19e478816fca_1 (e : Evidence) :
    review check_19e478816fca_1 e = .allSupported ↔ aligned check_19e478816fca_1 e :=
  allSupported_iff check_19e478816fca_1 e
example : tests check_19e478816fca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第一条（节选）　为了加强生活垃圾分类管理，提高生活垃圾减量化、资源化、无害化水平，改善居民生活环境，提升城市文明水平，根据有关法律、法规的规定，结合深圳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9757f2a337c_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "提高生活垃圾减量化、资源化、无害化水平", ["改善居民生活环境", "提升城市文明水平"], (some "根据有关法律、法规的规定"), (some "结合深圳市实际")⟩
theorem rule_c9757f2a337c_1 (e : Evidence) :
    review check_c9757f2a337c_1 e = .allSupported ↔ aligned check_c9757f2a337c_1 e :=
  allSupported_iff check_c9757f2a337c_1 e
example : tests check_c9757f2a337c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第一条（节选）　为了加强对深圳第26届世界夏季大学生运动会（以下简称深圳大运会）知识产权的保护，维护深圳大运会知识产权权利人的合法权益，保障和促进大学生体育运动的持续、健康发展，根据有关法律、法规，制定本规定。
并列立法目的与制定依据
-/
def check_dfaa6934c8e3_1 : Rule :=
  ⟨"加强对深圳第26届世界夏季大学生运动会（以下简称深圳大运会）知识产权的保护", "维护深圳大运会知识产权权利人的合法权益", ["保障和促进大学生体育运动的持续、健康发展"], (some "根据有关法律、法规"), none⟩
theorem rule_dfaa6934c8e3_1 (e : Evidence) :
    review check_dfaa6934c8e3_1 e = .allSupported ↔ aligned check_dfaa6934c8e3_1 e :=
  allSupported_iff check_dfaa6934c8e3_1 e
example : tests check_dfaa6934c8e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第一条（节选）　为了加强和促进职业训练工作，提高劳动者整体素质，适应经济和社会可持续发展的需要，根据《中华人民共和国劳动法》、《中华人民共和国职业教育法》及其他有关法律、法规的规定，结合深圳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7dfff63d680e_1 : Rule :=
  ⟨"加强和促进职业训练工作", "提高劳动者整体素质", ["适应经济和社会可持续发展的需要"], (some "根据《中华人民共和国劳动法》、《中华人民共和国职业教育法》及其他有关法律、法规的规定"), (some "结合深圳市实际")⟩
theorem rule_7dfff63d680e_1 (e : Evidence) :
    review check_7dfff63d680e_1 e = .allSupported ↔ aligned check_7dfff63d680e_1 e :=
  allSupported_iff check_7dfff63d680e_1 e
example : tests check_7dfff63d680e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第一条（节选）　为了加强节约用水管理，合理、有效利用水资源，促进经济、社会的可持续发展，根据《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbe905faf8ac_1 : Rule :=
  ⟨"加强节约用水管理", "合理、有效利用水资源", ["促进经济、社会的可持续发展"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cbe905faf8ac_1 (e : Evidence) :
    review check_cbe905faf8ac_1 e = .allSupported ↔ aligned check_cbe905faf8ac_1 e :=
  allSupported_iff check_cbe905faf8ac_1 e
example : tests check_cbe905faf8ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第一条（节选）　为了加强深圳、东莞两市对茅洲河流域的协同保护，改善流域生态环境，合理利用流域资源，推动流域高质量发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_2a2904070819_1 : Rule :=
  ⟨"加强深圳、东莞两市对茅洲河流域的协同保护", "改善流域生态环境", ["合理利用流域资源", "推动流域高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2a2904070819_1 (e : Evidence) :
    review check_2a2904070819_1 e = .allSupported ↔ aligned check_2a2904070819_1 e :=
  allSupported_iff check_2a2904070819_1 e
example : tests check_2a2904070819_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第一条（节选）　为了提高资源综合利用效率，防止资源浪费和环境污染，促进经济和社会可持续性发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8df6aa54308_1 : Rule :=
  ⟨"提高资源综合利用效率", "防止资源浪费和环境污染", ["促进经济和社会可持续性发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b8df6aa54308_1 (e : Evidence) :
    review check_b8df6aa54308_1 e = .allSupported ↔ aligned check_b8df6aa54308_1 e :=
  allSupported_iff check_b8df6aa54308_1 e
example : tests check_b8df6aa54308_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第一条（节选）　为了加强食用农产品安全管理，保障人体健康和生命安全，根据《中华人民共和国农产品质量安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cff8faa8eba1_1 : Rule :=
  ⟨"加强食用农产品安全管理", "保障人体健康和生命安全", [], (some "根据《中华人民共和国农产品质量安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cff8faa8eba1_1 (e : Evidence) :
    review check_cff8faa8eba1_1 e = .allSupported ↔ aligned check_cff8faa8eba1_1 e :=
  allSupported_iff check_cff8faa8eba1_1 e
example : tests check_cff8faa8eba1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
