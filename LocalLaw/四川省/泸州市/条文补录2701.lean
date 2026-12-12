import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十一条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_27c17fb32b75_21 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_27c17fb32b75_21 (e : Evidence) :
    review check_27c17fb32b75_21 e = .met ↔ fulfilled check_27c17fb32b75_21 e :=
  met_iff check_27c17fb32b75_21 e
example : tests check_27c17fb32b75_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十五条（节选）　对本市地方性法规、规章和其他配套实施的规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_27c17fb32b75_85 : Rule := ⟨"对本市地方性法规、规章和其他配套实施的规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_27c17fb32b75_85 (e : Evidence) :
    review check_27c17fb32b75_85 e = .met ↔ fulfilled check_27c17fb32b75_85 e :=
  met_iff check_27c17fb32b75_85 e
example : tests check_27c17fb32b75_85 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第十条（节选）　市、县（区）人民政府及其工作部门和自由贸易试验区、园区等的管理机构应当按照国家对法治政府建设的要求，简化办事流程、优化政务服务，
遵照依据核对
-/
def check_7271edafc76c_10 : Rule := ⟨"市、县（区）人民政府及其工作部门和自由贸易试验区、园区等的管理机构", .source, "按照", "国家对法治政府建设的要求", "简化办事流程、优化政务服务"⟩
theorem rule_7271edafc76c_10 (e : Evidence) :
    review check_7271edafc76c_10 e = .met ↔ fulfilled check_7271edafc76c_10 e :=
  met_iff check_7271edafc76c_10 e
example : tests check_7271edafc76c_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十八条（节选）　城市新建区域应当按照海绵城市建设指标要求和内容，实施海绵城市建设。
遵照依据核对
-/
def check_23566d75acb0_18 : Rule := ⟨"城市新建区域", .source, "按照", "海绵城市建设指标要求和内容", "实施海绵城市建设"⟩
theorem rule_23566d75acb0_18 (e : Evidence) :
    review check_23566d75acb0_18 e = .met ↔ fulfilled check_23566d75acb0_18 e :=
  met_iff check_23566d75acb0_18 e
example : tests check_23566d75acb0_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
