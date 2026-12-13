import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第一条（节选）　为了加强12345政务服务便民热线的建设和管理，提高政务服务水平，维护公民、法人和其他组织的合法权益，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd39b590c43e_1 : Rule :=
  ⟨"加强12345政务服务便民热线的建设和管理", "提高政务服务水平", ["维护公民、法人和其他组织的合法权益"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_fd39b590c43e_1 (e : Evidence) :
    review check_fd39b590c43e_1 e = .allSupported ↔ aligned check_fd39b590c43e_1 e :=
  allSupported_iff check_fd39b590c43e_1 e
example : tests check_fd39b590c43e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第一条（节选）　为了优化本市营商环境，维护市场主体合法权益，激发市场活力和社会创造力，推动高质量发展，建设新时代社会主义现代化强市，根据《优化营商环境条例》《山东省优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a219ed69cdee_1 : Rule :=
  ⟨"优化本市营商环境", "维护市场主体合法权益", ["激发市场活力和社会创造力", "推动高质量发展", "建设新时代社会主义现代化强市"], (some "根据《优化营商环境条例》《山东省优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_a219ed69cdee_1 (e : Evidence) :
    review check_a219ed69cdee_1 e = .allSupported ↔ aligned check_a219ed69cdee_1 e :=
  allSupported_iff check_a219ed69cdee_1 e
example : tests check_a219ed69cdee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第一条（节选）　为了促进会展业发展，规范会展活动，发展会展经济，建设特色会展名城，推动经济社会健康持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2fc287c1390_1 : Rule :=
  ⟨"促进会展业发展", "规范会展活动", ["发展会展经济", "建设特色会展名城", "推动经济社会健康持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f2fc287c1390_1 (e : Evidence) :
    review check_f2fc287c1390_1 e = .allSupported ↔ aligned check_f2fc287c1390_1 e :=
  allSupported_iff check_f2fc287c1390_1 e
example : tests check_f2fc287c1390_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，推进法治潍坊建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《山东省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_644c50a64345_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "推进法治潍坊建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《山东省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_644c50a64345_1 (e : Evidence) :
    review check_644c50a64345_1 e = .allSupported ↔ aligned check_644c50a64345_1 e :=
  allSupported_iff check_644c50a64345_1 e
example : tests check_644c50a64345_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第一条（节选）　为了加强古树后备资源保护，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》、《城市绿化条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a93356ec1a65_1 : Rule :=
  ⟨"加强古树后备资源保护", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》、《城市绿化条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_a93356ec1a65_1 (e : Evidence) :
    review check_a93356ec1a65_1 e = .allSupported ↔ aligned check_a93356ec1a65_1 e :=
  allSupported_iff check_a93356ec1a65_1 e
example : tests check_a93356ec1a65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_141d49870ee7_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_141d49870ee7_1 (e : Evidence) :
    review check_141d49870ee7_1 e = .allSupported ↔ aligned check_141d49870ee7_1 e :=
  allSupported_iff check_141d49870ee7_1 e
example : tests check_141d49870ee7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第一条（节选）　为了积极应对人口老龄化，规范居家和社区养老服务活动，更好满足老年人多样化、多层次养老服务需求，促进养老事业和养老产业协同发展，根据《中华人民共和国老年人权益保障法》《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00a3dc253861_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范居家和社区养老服务活动", ["更好满足老年人多样化、多层次养老服务需求", "促进养老事业和养老产业协同发展"], (some "根据《中华人民共和国老年人权益保障法》《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_00a3dc253861_1 (e : Evidence) :
    review check_00a3dc253861_1 e = .allSupported ↔ aligned check_00a3dc253861_1 e :=
  allSupported_iff check_00a3dc253861_1 e
example : tests check_00a3dc253861_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，促进社会文明进步，根据国务院《志愿服务条例》《山东省志愿服务条例》和其他有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b454a8964a22_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据国务院《志愿服务条例》《山东省志愿服务条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b454a8964a22_1 (e : Evidence) :
    review check_b454a8964a22_1 e = .allSupported ↔ aligned check_b454a8964a22_1 e :=
  allSupported_iff check_b454a8964a22_1 e
example : tests check_b454a8964a22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第一条（节选）　为了加强文物保护，传承利用优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《山东省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ff8c5397f83_1 : Rule :=
  ⟨"加强文物保护", "传承利用优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《山东省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5ff8c5397f83_1 (e : Evidence) :
    review check_5ff8c5397f83_1 e = .allSupported ↔ aligned check_5ff8c5397f83_1 e :=
  allSupported_iff check_5ff8c5397f83_1 e
example : tests check_5ff8c5397f83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第一条（节选）　为了保护和改善海岸带生态环境，合理开发利用海岸带资源，建设海洋强市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52b38420a9d9_1 : Rule :=
  ⟨"保护和改善海岸带生态环境", "合理开发利用海岸带资源", ["建设海洋强市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52b38420a9d9_1 (e : Evidence) :
    review check_52b38420a9d9_1 e = .allSupported ↔ aligned check_52b38420a9d9_1 e :=
  allSupported_iff check_52b38420a9d9_1 e
example : tests check_52b38420a9d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第一条（节选）　为了规范海洋牧场管理，维护海洋生态安全，推动海洋经济高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffb29b320ede_1 : Rule :=
  ⟨"规范海洋牧场管理", "维护海洋生态安全", ["推动海洋经济高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ffb29b320ede_1 (e : Evidence) :
    review check_ffb29b320ede_1 e = .allSupported ↔ aligned check_ffb29b320ede_1 e :=
  allSupported_iff check_ffb29b320ede_1 e
example : tests check_ffb29b320ede_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《山东省消防条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e65bc0b89c6_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《山东省消防条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7e65bc0b89c6_1 (e : Evidence) :
    review check_7e65bc0b89c6_1 e = .allSupported ↔ aligned check_7e65bc0b89c6_1 e :=
  allSupported_iff check_7e65bc0b89c6_1 e
example : tests check_7e65bc0b89c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第一条（节选）　为了加强燃气管理，保障人民群众生命财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《城镇燃气管理条例》、《山东省燃气管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_bfa8c2f07ff7_1 : Rule :=
  ⟨"加强燃气管理", "保障人民群众生命财产安全和公共安全", ["维护燃气用户和燃气经营者的合法权益"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《城镇燃气管理条例》、《山东省燃气管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_bfa8c2f07ff7_1 (e : Evidence) :
    review check_bfa8c2f07ff7_1 e = .allSupported ↔ aligned check_bfa8c2f07ff7_1 e :=
  allSupported_iff check_bfa8c2f07ff7_1 e
example : tests check_bfa8c2f07ff7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，营造文明和谐的生活和工作环境，推动物业服务向高品质和多样化升级，满足人民群众不断增长的美好生活需要，根据《中华人民共和国民法典》《物业管理条例》《山东省物业管理条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_979647aa11db_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["营造文明和谐的生活和工作环境", "推动物业服务向高品质和多样化升级", "满足人民群众不断增长的美好生活需要"], (some "根据《中华人民共和国民法典》《物业管理条例》《山东省物业管理条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_979647aa11db_1 (e : Evidence) :
    review check_979647aa11db_1 e = .allSupported ↔ aligned check_979647aa11db_1 e :=
  allSupported_iff check_979647aa11db_1 e
example : tests check_979647aa11db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第一条（节选）　为了加强电梯安全工作，预防电梯事故，保障人身和财产安全，根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《山东省特种设备安全条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc4a37c559f5_1 : Rule :=
  ⟨"加强电梯安全工作", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《山东省特种设备安全条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_fc4a37c559f5_1 (e : Evidence) :
    review check_fc4a37c559f5_1 e = .allSupported ↔ aligned check_fc4a37c559f5_1 e :=
  allSupported_iff check_fc4a37c559f5_1 e
example : tests check_fc4a37c559f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第一条（节选）　为了维护道路交通秩序，加强道路交通安全管理，保障道路交通安全、有序、畅通，保护人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b38080ff161_1 : Rule :=
  ⟨"维护道路交通秩序", "加强道路交通安全管理", ["保障道路交通安全、有序、畅通", "保护人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3b38080ff161_1 (e : Evidence) :
    review check_3b38080ff161_1 e = .allSupported ↔ aligned check_3b38080ff161_1 e :=
  allSupported_iff check_3b38080ff161_1 e
example : tests check_3b38080ff161_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
