import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第三十一条（节选）　市、县（市）人民政府应当根据公众出行需求、班线运营情况等因素，综合评估城乡、区域客运班线，
遵照依据核对
-/
def check_80299e21f8eb_31 : Rule := ⟨"市、县（市）人民政府", .source, "根据", "公众出行需求、班线运营情况等因素", "综合评估城乡、区域客运班线"⟩
theorem rule_80299e21f8eb_31 (e : Evidence) :
    review check_80299e21f8eb_31 e = .met ↔ fulfilled check_80299e21f8eb_31 e :=
  met_iff check_80299e21f8eb_31 e
example : tests check_80299e21f8eb_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第八条（节选）　编制城镇排水规划应当依据国民经济和社会发展规划、市县战略规划、水生态环境保护规划和防洪规划，
遵照依据核对
-/
def check_81ad4ce469b3_8 : Rule := ⟨"编制城镇排水规划", .source, "依据", "国民经济和社会发展规划、市县战略规划、水生态环境", "保护规划和防洪规划"⟩
theorem rule_81ad4ce469b3_8 (e : Evidence) :
    review check_81ad4ce469b3_8 e = .met ↔ fulfilled check_81ad4ce469b3_8 e :=
  met_iff check_81ad4ce469b3_8 e
example : tests check_81ad4ce469b3_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十条（节选）　从事生活垃圾处理的单位应当按照有关规定和技术标准处理生活垃圾以及作业过程中产生的污水、废气、废渣、粉尘等。
遵照依据核对
-/
def check_87aa5a181f3a_30 : Rule := ⟨"从事生活垃圾处理的单位", .source, "按照", "有关规定和技术标准", "处理生活垃圾以及作业过程中产生的污水、废气、废渣、粉尘等"⟩
theorem rule_87aa5a181f3a_30 (e : Evidence) :
    review check_87aa5a181f3a_30 e = .met ↔ fulfilled check_87aa5a181f3a_30 e :=
  met_iff check_87aa5a181f3a_30 e
example : tests check_87aa5a181f3a_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十六条（节选）　市、县（市）自然资源主管部门应当按照国家有关规定，将矿业权人和从事矿山生态修复等活动的其他单位和个人的信用信息记入信用记录。
遵照依据核对
-/
def check_8b5312fe23c7_26 : Rule := ⟨"市、县（市）自然资源主管部门", .source, "按照", "国家有关规定", "将矿业权人和从事矿山生态修复等活动的其他单位和个人的信用信息记入信用记录"⟩
theorem rule_8b5312fe23c7_26 (e : Evidence) :
    review check_8b5312fe23c7_26 e = .met ↔ fulfilled check_8b5312fe23c7_26 e :=
  met_iff check_8b5312fe23c7_26 e
example : tests check_8b5312fe23c7_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
