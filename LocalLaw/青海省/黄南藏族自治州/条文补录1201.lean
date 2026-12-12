import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十二条（节选）　商品零售场所开办单位和电子商务平台、快递、外卖企业应当按照国家有关规定向工业商务和信息化、邮政管理等部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_1eb94c265baf_12 : Rule := ⟨.basis, "商品零售场所开办单位和电子商务平台、快递、外卖企业", "按照国家有关规定", "向工业商务和信息化、邮政管理等部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_1eb94c265baf_12 (e : Evidence) :
    review check_1eb94c265baf_12 e = .complete ↔ fulfilled check_1eb94c265baf_12 e :=
  complete_iff check_1eb94c265baf_12 e
example : tests check_1eb94c265baf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十四条（节选）　农用薄膜销售者、使用者应当及时回收农用薄膜废弃物，
及时办理
-/
def check_1eb94c265baf_14 : Rule := ⟨.time, "农用薄膜销售者、使用者", "及时", "回收农用薄膜废弃物"⟩
theorem rule_1eb94c265baf_14 (e : Evidence) :
    review check_1eb94c265baf_14 e = .complete ↔ fulfilled check_1eb94c265baf_14 e :=
  complete_iff check_1eb94c265baf_14 e
example : tests check_1eb94c265baf_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第二十条（节选）　接到举报的部门应当及时处理并将处理结果告知举报人。
及时办理
-/
def check_1eb94c265baf_20 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并将处理结果告知举报人"⟩
theorem rule_1eb94c265baf_20 (e : Evidence) :
    review check_1eb94c265baf_20 e = .complete ↔ fulfilled check_1eb94c265baf_20 e :=
  complete_iff check_1eb94c265baf_20 e
example : tests check_1eb94c265baf_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十七条（节选）　编制立法规划和立法计划，应当向社会公开征集立法建议。
社会公开
-/
def check_79f67560119f_17 : Rule := ⟨.publicNotice, "编制立法规划和立法计划，", "向社会", "公开征集立法建议"⟩
theorem rule_79f67560119f_17 (e : Evidence) :
    review check_79f67560119f_17 e = .complete ↔ fulfilled check_79f67560119f_17 e :=
  complete_iff check_79f67560119f_17 e
example : tests check_79f67560119f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第五十七条（节选）　经省人大常委会批准的自治条例、单行条例、地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《黄南藏族自治州人民代表大会会刊》《黄南藏族自治州人民代表大会常务委员会公报》《黄南报》和黄南人大网上刊载。
及时办理
-/
def check_79f67560119f_57 : Rule := ⟨.time, "经省人大常委会批准的自治条例、单行条例、地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在《黄南藏族自治州人民代表大会会刊》《黄南藏族自治州人民代表大会常务委员会公报》《黄南报》和黄南人大网上刊载"⟩
theorem rule_79f67560119f_57 (e : Evidence) :
    review check_79f67560119f_57 e = .complete ↔ fulfilled check_79f67560119f_57 e :=
  complete_iff check_79f67560119f_57 e
example : tests check_79f67560119f_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十六条（节选）　被约谈的人员或者被挂牌督办的政府及其工作部门应当立即采取整改措施。
立即办理
-/
def check_d296dc6e4d52_46 : Rule := ⟨.time, "被约谈的人员或者被挂牌督办的政府及其工作部门", "立即", "采取整改措施"⟩
theorem rule_d296dc6e4d52_46 (e : Evidence) :
    review check_d296dc6e4d52_46 e = .complete ↔ fulfilled check_d296dc6e4d52_46 e :=
  complete_iff check_d296dc6e4d52_46 e
example : tests check_d296dc6e4d52_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
