import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第二十八条（节选）　既有地下管线权属单位应当按照市、县（区）人民政府要求，将所属管线逐步迁移至综合管廊。
遵照依据核对
-/
def check_d8dcdb765c55_28 : Rule := ⟨"既有地下管线权属单位", .source, "按照", "市、县（区）人民政府要求", "将所属管线逐步迁移至综合管廊"⟩
theorem rule_d8dcdb765c55_28 (e : Evidence) :
    review check_d8dcdb765c55_28 e = .met ↔ fulfilled check_d8dcdb765c55_28 e :=
  met_iff check_d8dcdb765c55_28 e
example : tests check_d8dcdb765c55_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十三条（节选）　电动自行车号牌应当按照规定安装，
遵照依据核对
-/
def check_3508e9d211d4_13 : Rule := ⟨"电动自行车号牌", .source, "按照", "规定", "安装"⟩
theorem rule_3508e9d211d4_13 (e : Evidence) :
    review check_3508e9d211d4_13 e = .met ↔ fulfilled check_3508e9d211d4_13 e :=
  met_iff check_3508e9d211d4_13 e
example : tests check_3508e9d211d4_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十一条（节选）　市人民代表大会常务委员会年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_69034bfeb53f_11 : Rule := ⟨"市人民代表大会常务委员会年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_69034bfeb53f_11 (e : Evidence) :
    review check_69034bfeb53f_11 e = .met ↔ fulfilled check_69034bfeb53f_11 e :=
  met_iff check_69034bfeb53f_11 e
example : tests check_69034bfeb53f_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
