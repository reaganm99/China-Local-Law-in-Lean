import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第一条（节选）　为了持续优化营商环境，维护各类市场主体合法权益，激发市场主体活力，推进治理体系和治理能力现代化，推动高质量发展，根据国务院《优化营商环境条例》、《江苏省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b18b82cdcd80_1 : Rule :=
  ⟨"持续优化营商环境", "维护各类市场主体合法权益", ["激发市场主体活力", "推进治理体系和治理能力现代化", "推动高质量发展"], (some "根据国务院《优化营商环境条例》、《江苏省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b18b82cdcd80_1 (e : Evidence) :
    review check_b18b82cdcd80_1 e = .allSupported ↔ aligned check_b18b82cdcd80_1 e :=
  allSupported_iff check_b18b82cdcd80_1 e
example : tests check_b18b82cdcd80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，营造良好的居住环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c919c7221288_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c919c7221288_1 (e : Evidence) :
    review check_c919c7221288_1 e = .allSupported ↔ aligned check_c919c7221288_1 e :=
  allSupported_iff check_c919c7221288_1 e
example : tests check_c919c7221288_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障公民参加健身活动的合法权益，提高公民身体素质和健康水平，推进健康泰州和体育强市建设，根据《中华人民共和国体育法》、国务院《全民健身条例》《江苏省全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_213cdfb1590b_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障公民参加健身活动的合法权益", ["提高公民身体素质和健康水平", "推进健康泰州和体育强市建设"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》《江苏省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_213cdfb1590b_1 (e : Evidence) :
    review check_213cdfb1590b_1 e = .allSupported ↔ aligned check_213cdfb1590b_1 e :=
  allSupported_iff check_213cdfb1590b_1 e
example : tests check_213cdfb1590b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第一条（节选）　为了积极应对人口老龄化，满足老年人养老服务需求，健全养老服务体系，促进养老服务高质量发展，根据《中华人民共和国老年人权益保障法》和《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ba8c41acfe3_1 : Rule :=
  ⟨"积极应对人口老龄化", "满足老年人养老服务需求", ["健全养老服务体系", "促进养老服务高质量发展"], (some "根据《中华人民共和国老年人权益保障法》和《江苏省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7ba8c41acfe3_1 (e : Evidence) :
    review check_7ba8c41acfe3_1 e = .allSupported ↔ aligned check_7ba8c41acfe3_1 e :=
  allSupported_iff check_7ba8c41acfe3_1 e
example : tests check_7ba8c41acfe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第一条（节选）　为了防治农业面源污染，保护和改善生态环境，促进绿色、健康农业发展，保障农产品质量安全，根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffefa8f52340_1 : Rule :=
  ⟨"防治农业面源污染", "保护和改善生态环境", ["促进绿色、健康农业发展", "保障农产品质量安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ffefa8f52340_1 (e : Evidence) :
    review check_ffefa8f52340_1 e = .allSupported ↔ aligned check_ffefa8f52340_1 e :=
  allSupported_iff check_ffefa8f52340_1 e
example : tests check_ffefa8f52340_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第一条（节选）　为了规范制定地方性法规活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d069e9d7b926_1 : Rule :=
  ⟨"规范制定地方性法规活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_d069e9d7b926_1 (e : Evidence) :
    review check_d069e9d7b926_1 e = .allSupported ↔ aligned check_d069e9d7b926_1 e :=
  allSupported_iff check_d069e9d7b926_1 e
example : tests check_d069e9d7b926_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第一条（节选）　为了加强历史文化名城名镇保护，继承和弘扬优秀传统文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》《江苏省历史文化名城名镇保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_906544868dc1_1 : Rule :=
  ⟨"加强历史文化名城名镇保护", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》《江苏省历史文化名城名镇保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_906544868dc1_1 (e : Evidence) :
    review check_906544868dc1_1 e = .allSupported ↔ aligned check_906544868dc1_1 e :=
  allSupported_iff check_906544868dc1_1 e
example : tests check_906544868dc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第一条（节选）　为了加强垛田保护，传承和弘扬垛田传统农业文化，推动垛田永续利用，根据《中华人民共和国土地管理法》、《中华人民共和国文物保护法》、《江苏省湿地保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3da8cfe813da_1 : Rule :=
  ⟨"加强垛田保护", "传承和弘扬垛田传统农业文化", ["推动垛田永续利用"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国文物保护法》、《江苏省湿地保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3da8cfe813da_1 (e : Evidence) :
    review check_3da8cfe813da_1 e = .allSupported ↔ aligned check_3da8cfe813da_1 e :=
  allSupported_iff check_3da8cfe813da_1 e
example : tests check_3da8cfe813da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第一条（节选）　为了加强城市快速路管理，保障城市快速路完好、安全和畅通，发挥城市快速路功能，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1dec30e61c4c_1 : Rule :=
  ⟨"加强城市快速路管理", "保障城市快速路完好、安全和畅通", ["发挥城市快速路功能"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1dec30e61c4c_1 (e : Evidence) :
    review check_1dec30e61c4c_1 e = .allSupported ↔ aligned check_1dec30e61c4c_1 e :=
  allSupported_iff check_1dec30e61c4c_1 e
example : tests check_1dec30e61c4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋使用安全，保护公民、法人和其他组织的人身、财产安全，根据《中华人民共和国物权法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》、《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37e02e8eeca7_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋使用安全", ["保护公民、法人和其他组织的人身、财产安全"], (some "根据《中华人民共和国物权法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》、《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_37e02e8eeca7_1 (e : Evidence) :
    review check_37e02e8eeca7_1 e = .allSupported ↔ aligned check_37e02e8eeca7_1 e :=
  allSupported_iff check_37e02e8eeca7_1 e
example : tests check_37e02e8eeca7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第一条（节选）　为了加强标准化工作，提升产品质量和服务水平，推动高质量发展，根据《中华人民共和国标准化法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b345bf64c37_1 : Rule :=
  ⟨"加强标准化工作", "提升产品质量和服务水平", ["推动高质量发展"], (some "根据《中华人民共和国标准化法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8b345bf64c37_1 (e : Evidence) :
    review check_8b345bf64c37_1 e = .allSupported ↔ aligned check_8b345bf64c37_1 e :=
  allSupported_iff check_8b345bf64c37_1 e
example : tests check_8b345bf64c37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第一条（节选）　为了保护和改善水环境，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91529792f64c_1 : Rule :=
  ⟨"保护和改善水环境", "促进经济社会可持续发展", [], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_91529792f64c_1 (e : Evidence) :
    review check_91529792f64c_1 e = .allSupported ↔ aligned check_91529792f64c_1 e :=
  allSupported_iff check_91529792f64c_1 e
example : tests check_91529792f64c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第一条（节选）　为了保障和规范河长制工作实施，加强河湖治理管护，推进生态文明建设，根据《中华人民共和国水法》《江苏省河道管理条例》《江苏省湖泊保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aee7ae41467_1 : Rule :=
  ⟨"保障和规范河长制工作实施", "加强河湖治理管护", ["推进生态文明建设"], (some "根据《中华人民共和国水法》《江苏省河道管理条例》《江苏省湖泊保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4aee7ae41467_1 (e : Evidence) :
    review check_4aee7ae41467_1 e = .allSupported ↔ aligned check_4aee7ae41467_1 e :=
  allSupported_iff check_4aee7ae41467_1 e
example : tests check_4aee7ae41467_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aaa91f4290a_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4aaa91f4290a_1 (e : Evidence) :
    review check_4aaa91f4290a_1 e = .allSupported ↔ aligned check_4aaa91f4290a_1 e :=
  allSupported_iff check_4aaa91f4290a_1 e
example : tests check_4aaa91f4290a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第一条（节选）　为了保障和促进电力事业的发展，维护社会公共利益，根据《中华人民共和国电力法》、国务院《电力设施保护条例》和《江苏省电力条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60f694c8ea35_1 : Rule :=
  ⟨"保障和促进电力事业的发展", "维护社会公共利益", [], (some "根据《中华人民共和国电力法》、国务院《电力设施保护条例》和《江苏省电力条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_60f694c8ea35_1 (e : Evidence) :
    review check_60f694c8ea35_1 e = .allSupported ↔ aligned check_60f694c8ea35_1 e :=
  allSupported_iff check_60f694c8ea35_1 e
example : tests check_60f694c8ea35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fbe2c8d7213_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1fbe2c8d7213_1 (e : Evidence) :
    review check_1fbe2c8d7213_1 e = .allSupported ↔ aligned check_1fbe2c8d7213_1 e :=
  allSupported_iff check_1fbe2c8d7213_1 e
example : tests check_1fbe2c8d7213_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第一条（节选）　为了促进知识产权创造和运用，加强知识产权保护，激发全社会创新活力，推进知识产权强市建设，推动经济社会高质量发展，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《江苏省知识产权促进和保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d96ca45a26fa_1 : Rule :=
  ⟨"促进知识产权创造和运用", "加强知识产权保护", ["激发全社会创新活力", "推进知识产权强市建设", "推动经济社会高质量发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《江苏省知识产权促进和保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d96ca45a26fa_1 (e : Evidence) :
    review check_d96ca45a26fa_1 e = .allSupported ↔ aligned check_d96ca45a26fa_1 e :=
  allSupported_iff check_d96ca45a26fa_1 e
example : tests check_d96ca45a26fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第一条（节选）　为了促进绿化事业发展，保护和改善生态环境，建设绿色泰州，根据《中华人民共和国森林法》、国务院《城市绿化条例》、《江苏省城市绿化管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_737f61e9ffd7_1 : Rule :=
  ⟨"促进绿化事业发展", "保护和改善生态环境", ["建设绿色泰州"], (some "根据《中华人民共和国森林法》、国务院《城市绿化条例》、《江苏省城市绿化管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_737f61e9ffd7_1 (e : Evidence) :
    review check_737f61e9ffd7_1 e = .allSupported ↔ aligned check_737f61e9ffd7_1 e :=
  allSupported_iff check_737f61e9ffd7_1 e
example : tests check_737f61e9ffd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
