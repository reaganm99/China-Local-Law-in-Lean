import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十五条（节选）　大会主席团决定列入本次会议议程的代表议案，应当交由各代表团进行审议，并同时交有关专门委员会进行审议、提出报告，
明示并列义务同案核对
-/
def check_3f47d77c3759_15 : Rule :=
  ⟨"大会主席团决定列入本次会议议程的代表议案，应当", "交由各代表团进行审议", "同时交有关专门委员会进行审议、提出报告"⟩
theorem rule_3f47d77c3759_15 (e : Evidence) :
    review check_3f47d77c3759_15 e = .both ↔ e.scope = .yes ∧ e.record check_3f47d77c3759_15.first = .yes ∧
    e.record check_3f47d77c3759_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_3f47d77c3759_15 e
example : tests check_3f47d77c3759_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第六条（节选）　各师、市的地质环境保护工作应当服从当地人民政府地质环境保护的统一规划，并接受当地人民政府的监督。
明示并列义务同案核对
-/
def check_5338eb723ebe_6 : Rule :=
  ⟨"各师、市的地质环境保护工作应当", "服从当地人民政府地质环境保护的统一规划", "接受当地人民政府的监督"⟩
theorem rule_5338eb723ebe_6 (e : Evidence) :
    review check_5338eb723ebe_6 e = .both ↔ e.scope = .yes ∧ e.record check_5338eb723ebe_6.first = .yes ∧
    e.record check_5338eb723ebe_6.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_5338eb723ebe_6 e
example : tests check_5338eb723ebe_6 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第四条（节选）　不设区的市、市辖区、县人民政府的有关部门需要居民委员会或其下属委员会协助进行工作，应当经不设区的市、市辖区、县人民政府或镇人民政府、街道办事处同意，并统一安排，
明示并列义务同案核对
-/
def check_e7cb6bfaa6d1_4 : Rule :=
  ⟨"不设区的市、市辖区、县人民政府的有关部门需要居民委员会或其下属委员会协助进行工作，应当", "经不设区的市、市辖区、县人民政府或镇人民政府、街道办事处同意", "统一安排"⟩
theorem rule_e7cb6bfaa6d1_4 (e : Evidence) :
    review check_e7cb6bfaa6d1_4 e = .both ↔ e.scope = .yes ∧ e.record check_e7cb6bfaa6d1_4.first = .yes ∧
    e.record check_e7cb6bfaa6d1_4.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_e7cb6bfaa6d1_4 e
example : tests check_e7cb6bfaa6d1_4 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织依照有关规定，对应当归档的材料建立健全并落实离岗离任文件材料清退、归档制度。
明示并列义务同案核对
-/
def check_0a95932082e7_20 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织依照有关规定，对应当", "归档的材料建立健全", "落实离岗离任文件材料清退、归档制度"⟩
theorem rule_0a95932082e7_20 (e : Evidence) :
    review check_0a95932082e7_20 e = .both ↔ e.scope = .yes ∧ e.record check_0a95932082e7_20.first = .yes ∧
    e.record check_0a95932082e7_20.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0a95932082e7_20 e
example : tests check_0a95932082e7_20 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
