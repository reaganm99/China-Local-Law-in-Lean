import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第五十九条（节选）　县级以上人民政府应当定期向本级人民代表大会或者其常务委员会报告乡村振兴规划实施、乡村振兴促进工作情况；
周期办理
-/
def check_bf45ff4b7389_59 : Rule := ⟨.period, "县级以上人民政府", "定期", "向本级人民代表大会或者其常务委员会报告乡村振兴规划实施、乡村振兴促进工作情况"⟩
theorem rule_bf45ff4b7389_59 (e : Evidence) :
    review check_bf45ff4b7389_59 e = .complete ↔ fulfilled check_bf45ff4b7389_59 e :=
  complete_iff check_bf45ff4b7389_59 e
example : tests check_bf45ff4b7389_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十九条（节选）　自治区人民代表大会及其常务委员会通过的地方性法规、自治条例和单行条例，其文本以及草案的说明、审议结果的报告等，应当及时在《新疆日报》、新疆人大网上全文刊载，
及时办理
-/
def check_a43a4efdddf9_69 : Rule := ⟨.time, "自治区人民代表大会及其常务委员会通过的地方性法规、自治条例和单行条例，其文本以及草案的说明、审议结果的报告等，", "及时", "在《新疆日报》、新疆人大网上全文刊载"⟩
theorem rule_a43a4efdddf9_69 (e : Evidence) :
    review check_a43a4efdddf9_69 e = .complete ↔ fulfilled check_a43a4efdddf9_69 e :=
  complete_iff check_a43a4efdddf9_69 e
example : tests check_a43a4efdddf9_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十五条（节选）　在公共机构办公场所、政府投资建设项目的公共区域，其产权人或者管理人应当无偿提供通信设施建设必要的场地和接入的便利条件。
无偿办理
-/
def check_3afcb192b6e7_15 : Rule := ⟨.free, "在公共机构办公场所、政府投资建设项目的公共区域，其产权人或者管理人", "无偿", "提供通信设施建设必要的场地和接入的便利条件"⟩
theorem rule_3afcb192b6e7_15 (e : Evidence) :
    review check_3afcb192b6e7_15 e = .complete ↔ fulfilled check_3afcb192b6e7_15 e :=
  complete_iff check_3afcb192b6e7_15 e
example : tests check_3afcb192b6e7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十三条（节选）　开发区管委会应当根据国家和自治区的规定制定人才培养、引进和保障等办法，
依指定依据办理
-/
def check_8dbf4e1cf7ea_13 : Rule := ⟨.basis, "开发区管委会", "根据国家和自治区的规定", "制定人才培养、引进和保障等办法"⟩
theorem rule_8dbf4e1cf7ea_13 (e : Evidence) :
    review check_8dbf4e1cf7ea_13 e = .complete ↔ fulfilled check_8dbf4e1cf7ea_13 e :=
  complete_iff check_8dbf4e1cf7ea_13 e
example : tests check_8dbf4e1cf7ea_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
