import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第一条（节选）　为了规范住宅区物业管理活动，维护业主和物业服务企业的合法权益，改善人民群众的生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b54dc849111_1 : Rule :=
  ⟨"规范住宅区物业管理活动", "维护业主和物业服务企业的合法权益", ["改善人民群众的生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2b54dc849111_1 (e : Evidence) :
    review check_2b54dc849111_1 e = .allSupported ↔ aligned check_2b54dc849111_1 e :=
  allSupported_iff check_2b54dc849111_1 e
example : tests check_2b54dc849111_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第一条（节选）　为了加强住宅电梯安全管理，预防住宅电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江西省特种设备安全条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7de882cb0b8e_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "预防住宅电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江西省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7de882cb0b8e_1 (e : Evidence) :
    review check_7de882cb0b8e_1 e = .allSupported ↔ aligned check_7de882cb0b8e_1 e :=
  allSupported_iff check_7de882cb0b8e_1 e
example : tests check_7de882cb0b8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第一条（节选）　为了增强科技自主创新能力，促进科技成果转化，提高核心竞争力，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7ff552eea3f1_1 : Rule :=
  ⟨"增强科技自主创新能力", "促进科技成果转化", ["提高核心竞争力"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7ff552eea3f1_1 (e : Evidence) :
    review check_7ff552eea3f1_1 e = .allSupported ↔ aligned check_7ff552eea3f1_1 e :=
  allSupported_iff check_7ff552eea3f1_1 e
example : tests check_7ff552eea3f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第一条（节选）　为了加强电动自行车通行管理，维护道路交通秩序，预防、减少道路交通事故，保护人身安全，保护自然人、法人和非法人组织的财产安全及其他合法权益，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3508e9d211d4_1 : Rule :=
  ⟨"加强电动自行车通行管理", "维护道路交通秩序", ["预防、减少道路交通事故", "保护人身安全", "保护自然人、法人和非法人组织的财产安全及其他合法权益"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3508e9d211d4_1 (e : Evidence) :
    review check_3508e9d211d4_1 e = .allSupported ↔ aligned check_3508e9d211d4_1 e :=
  allSupported_iff check_3508e9d211d4_1 e
example : tests check_3508e9d211d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治抚州，根据《中华人民共和国立法法》《江西省立法条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_69034bfeb53f_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市", "建设法治抚州"], (some "根据《中华人民共和国立法法》《江西省立法条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_69034bfeb53f_1 (e : Evidence) :
    review check_69034bfeb53f_1 e = .allSupported ↔ aligned check_69034bfeb53f_1 e :=
  allSupported_iff check_69034bfeb53f_1 e
example : tests check_69034bfeb53f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第一条（节选）　为了加强城市门前三包管理，创造整洁、有序、优美、文明的城市环境，根据《中华人民共和国固体废物污染环境防治法》和国务院《城市市容和环境卫生管理条例》《城市绿化条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8a5e562fd23f_1 : Rule :=
  ⟨"加强城市门前三包管理", "创造整洁、有序、优美、文明的城市环境", [], (some "根据《中华人民共和国固体废物污染环境防治法》和国务院《城市市容和环境卫生管理条例》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8a5e562fd23f_1 (e : Evidence) :
    review check_8a5e562fd23f_1 e = .allSupported ↔ aligned check_8a5e562fd23f_1 e :=
  allSupported_iff check_8a5e562fd23f_1 e
example : tests check_8a5e562fd23f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
