import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十七条（节选）　县级以上人民政府应当根据实际需求，制定针对性人才引进政策，
遵照依据核对
-/
def check_a23cba3fdac8_37 : Rule := ⟨"县级以上人民政府", .source, "根据", "实际需求", "制定针对性人才引进政策"⟩
theorem rule_a23cba3fdac8_37 (e : Evidence) :
    review check_a23cba3fdac8_37 e = .met ↔ fulfilled check_a23cba3fdac8_37 e :=
  met_iff check_a23cba3fdac8_37 e
example : tests check_a23cba3fdac8_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十四条（节选）　天山自然遗产管理机构应当按照片区规划，确定游览期限、游览区域的游客接纳量，
遵照依据核对
-/
def check_9ad033b7f82c_24 : Rule := ⟨"天山自然遗产管理机构", .source, "按照", "片区规划", "确定游览期限、游览区域的游客接纳量"⟩
theorem rule_9ad033b7f82c_24 (e : Evidence) :
    review check_9ad033b7f82c_24 e = .met ↔ fulfilled check_9ad033b7f82c_24 e :=
  met_iff check_9ad033b7f82c_24 e
example : tests check_9ad033b7f82c_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十八条（节选）　煤矿企业、煤矿建设项目施工单位应当按照国家和自治区有关规定，足额提取安全生产费用，
遵照依据核对
-/
def check_c204dc3959b8_18 : Rule := ⟨"煤矿企业、煤矿建设项目施工单位", .source, "按照", "国家和自治区有关规定", "足额提取安全生产费用"⟩
theorem rule_c204dc3959b8_18 (e : Evidence) :
    review check_c204dc3959b8_18 e = .met ↔ fulfilled check_c204dc3959b8_18 e :=
  met_iff check_c204dc3959b8_18 e
example : tests check_c204dc3959b8_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十二条（节选）　家庭、学校、社会应当结合未成年人年龄特点，协同开展预防性侵害教育，
结合情形核对
-/
def check_fc88c3d63b66_22 : Rule := ⟨"家庭、学校、社会", .circumstance, "结合", "未成年人年龄特点", "协同开展预防性侵害教育"⟩
theorem rule_fc88c3d63b66_22 (e : Evidence) :
    review check_fc88c3d63b66_22 e = .met ↔ fulfilled check_fc88c3d63b66_22 e :=
  met_iff check_fc88c3d63b66_22 e
example : tests check_fc88c3d63b66_22 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十三条（节选）　各级人民政府及有关部门应当按照国家和自治区有关规定建立健全困境未成年人保障工作体系，
遵照依据核对
-/
def check_5206f77c34a1_43 : Rule := ⟨"各级人民政府及有关部门", .source, "按照", "国家和自治区有关规定", "建立健全困境未成年人保障工作体系"⟩
theorem rule_5206f77c34a1_43 (e : Evidence) :
    review check_5206f77c34a1_43 e = .met ↔ fulfilled check_5206f77c34a1_43 e :=
  met_iff check_5206f77c34a1_43 e
example : tests check_5206f77c34a1_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十一条（节选）　各级人民政府、有关部门和单位应当根据本地降雨情况，定期组织开展排水、避险设施检查，
遵照依据核对
-/
def check_be94c747ad50_21 : Rule := ⟨"各级人民政府、有关部门和单位", .source, "根据", "本地降雨情况", "定期组织开展排水、避险设施检查"⟩
theorem rule_be94c747ad50_21 (e : Evidence) :
    review check_be94c747ad50_21 e = .met ↔ fulfilled check_be94c747ad50_21 e :=
  met_iff check_be94c747ad50_21 e
example : tests check_be94c747ad50_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十四条（节选）　气象灾害防御重点单位应当根据灾害情况，加强对防御重点部位和关键环节的巡查，
遵照依据核对
-/
def check_be94c747ad50_34 : Rule := ⟨"气象灾害防御重点单位", .source, "根据", "灾害情况", "加强对防御重点部位和关键环节的巡查"⟩
theorem rule_be94c747ad50_34 (e : Evidence) :
    review check_be94c747ad50_34 e = .met ↔ fulfilled check_be94c747ad50_34 e :=
  met_iff check_be94c747ad50_34 e
example : tests check_be94c747ad50_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十四条（节选）　对暂时不能综合开采、综合利用的矿产以及含有有用组分的尾矿，应当采取有效保护措施，防止损失、破坏和浪费。
明示途径核对
-/
def check_262cd64c1084_34 : Rule := ⟨"对暂时不能综合开采、综合利用的矿产以及含有有用组分的尾矿，", .means, "采取", "有效保护措施", "防止损失、破坏和浪费"⟩
theorem rule_262cd64c1084_34 (e : Evidence) :
    review check_262cd64c1084_34 e = .met ↔ fulfilled check_262cd64c1084_34 e :=
  met_iff check_262cd64c1084_34 e
example : tests check_262cd64c1084_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
