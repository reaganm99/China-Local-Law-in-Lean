import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二十五条（节选）　市、县（市）人民政府应当采取措施保护植被，
明示途径核对
-/
def check_0373655375c3_25 : Rule := ⟨"市、县（市）人民政府", .means, "采取", "措施", "保护植被"⟩
theorem rule_0373655375c3_25 (e : Evidence) :
    review check_0373655375c3_25 e = .met ↔ fulfilled check_0373655375c3_25 e :=
  met_iff check_0373655375c3_25 e
example : tests check_0373655375c3_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五十一条（节选）　市人民政府年度立法计划中涉及的地方性法规项目应当与市人民代表大会常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_c2820e8b8453_51 : Rule := ⟨"市人民政府年度立法计划中涉及的地方性法规项目", .relation, "与", "市人民代表大会常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_c2820e8b8453_51 (e : Evidence) :
    review check_c2820e8b8453_51 e = .met ↔ fulfilled check_c2820e8b8453_51 e :=
  met_iff check_c2820e8b8453_51 e
example : tests check_c2820e8b8453_51 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第七十五条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企事业组织以及公民反馈，
遵照依据核对
-/
def check_c2820e8b8453_75 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企事业组织以及公民反馈"⟩
theorem rule_c2820e8b8453_75 (e : Evidence) :
    review check_c2820e8b8453_75 e = .met ↔ fulfilled check_c2820e8b8453_75 e :=
  met_iff check_c2820e8b8453_75 e
example : tests check_c2820e8b8453_75 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十条（节选）　城市道路和公共场所应当按照作业规范和城市环境卫生标准要求，定时清扫、全日保洁。
遵照依据核对
-/
def check_b8fd2ca845e3_30 : Rule := ⟨"城市道路和公共场所", .source, "按照", "作业规范和城市环境卫生标准要求", "定时清扫、全日保洁"⟩
theorem rule_b8fd2ca845e3_30 (e : Evidence) :
    review check_b8fd2ca845e3_30 e = .met ↔ fulfilled check_b8fd2ca845e3_30 e :=
  met_iff check_b8fd2ca845e3_30 e
example : tests check_b8fd2ca845e3_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十条（节选）　储油库、加油站、原油成品油油罐车、铁路罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_baec4ad0fda2_20 : Rule := ⟨"储油库、加油站、原油成品油油罐车、铁路罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_baec4ad0fda2_20 (e : Evidence) :
    review check_baec4ad0fda2_20 e = .met ↔ fulfilled check_baec4ad0fda2_20 e :=
  met_iff check_baec4ad0fda2_20 e
example : tests check_baec4ad0fda2_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十条（节选）　韩城古城保护范围内建（构）筑物的建筑风格、尺度、色彩和形式应当与古城风貌相协调，
协调关系核对
-/
def check_8710586137b1_20 : Rule := ⟨"韩城古城保护范围内建（构）筑物的建筑风格、尺度、色彩和形式", .relation, "与", "古城风貌", "相协调"⟩
theorem rule_8710586137b1_20 (e : Evidence) :
    review check_8710586137b1_20 e = .met ↔ fulfilled check_8710586137b1_20 e :=
  met_iff check_8710586137b1_20 e
example : tests check_8710586137b1_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
