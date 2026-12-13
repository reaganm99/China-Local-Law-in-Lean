import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定，结合常务委员会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_a5cd4a92aa86_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会（以下简称常务委员会）议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定"), (some "结合常务委员会工作实际")⟩
theorem rule_a5cd4a92aa86_1 (e : Evidence) :
    review check_a5cd4a92aa86_1 e = .allSupported ↔ aligned check_a5cd4a92aa86_1 e :=
  allSupported_iff check_a5cd4a92aa86_1 e
example : tests check_a5cd4a92aa86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第一条（节选）　为了规范制定地方性法规活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《西藏自治区立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad4a4313dbf9_1 : Rule :=
  ⟨"规范制定地方性法规活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《西藏自治区立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ad4a4313dbf9_1 (e : Evidence) :
    review check_ad4a4313dbf9_1 e = .allSupported ↔ aligned check_ad4a4313dbf9_1 e :=
  allSupported_iff check_ad4a4313dbf9_1 e
example : tests check_ad4a4313dbf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国青藏高原生态保护法》和《西藏自治区水污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fad54f77c27e_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国青藏高原生态保护法》和《西藏自治区水污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_fad54f77c27e_1 (e : Evidence) :
    review check_fad54f77c27e_1 e = .allSupported ↔ aligned check_fad54f77c27e_1 e :=
  allSupported_iff check_fad54f77c27e_1 e
example : tests check_fad54f77c27e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
