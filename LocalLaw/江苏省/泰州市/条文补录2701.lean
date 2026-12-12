import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十二条（节选）　市、县级市（区）人民政府应当采取措施，对住宅区和社区坡道、公厕、电梯、楼梯扶手等公共服务设施开展适老化改造，
明示途径核对
-/
def check_7ba8c41acfe3_12 : Rule := ⟨"市、县级市（区）人民政府", .means, "采取", "措施", "对住宅区和社区坡道、公厕、电梯、楼梯扶手等公共服务设施开展适老化改造"⟩
theorem rule_7ba8c41acfe3_12 (e : Evidence) :
    review check_7ba8c41acfe3_12 e = .met ↔ fulfilled check_7ba8c41acfe3_12 e :=
  met_iff check_7ba8c41acfe3_12 e
example : tests check_7ba8c41acfe3_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第四条（节选）　农业面源污染防治应当与农业现代化建设相协调，
协调关系核对
-/
def check_ffefa8f52340_4 : Rule := ⟨"农业面源污染防治", .relation, "与", "农业现代化建设", "相协调"⟩
theorem rule_ffefa8f52340_4 (e : Evidence) :
    review check_ffefa8f52340_4 e = .met ↔ fulfilled check_ffefa8f52340_4 e :=
  met_iff check_ffefa8f52340_4 e
example : tests check_ffefa8f52340_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十八条（节选）　历史文化名城名镇保护利用应当与其历史价值、文化价值、艺术价值和科学价值相适应，
适应关系核对
-/
def check_906544868dc1_38 : Rule := ⟨"历史文化名城名镇保护利用", .relation, "与", "其历史价值、文化价值、艺术价值和科学价值", "相适应"⟩
theorem rule_906544868dc1_38 (e : Evidence) :
    review check_906544868dc1_38 e = .met ↔ fulfilled check_906544868dc1_38 e :=
  met_iff check_906544868dc1_38 e
example : tests check_906544868dc1_38 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四十四条（节选）　市文化（文物）主管部门应当根据传统艺术、工艺等特点，对列入市级以上非物质文化遗产名录的项目，
遵照依据核对
-/
def check_906544868dc1_44 : Rule := ⟨"市文化（文物）主管部门", .source, "根据", "传统艺术、工艺等特点", "对列入市级以上非物质文化遗产名录的项目"⟩
theorem rule_906544868dc1_44 (e : Evidence) :
    review check_906544868dc1_44 e = .met ↔ fulfilled check_906544868dc1_44 e :=
  met_iff check_906544868dc1_44 e
example : tests check_906544868dc1_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十八条（节选）　在垛田保护区内进行工程建设的，建设单位、施工单位应当采取保护措施，保持垛田水系畅通，
明示途径核对
-/
def check_3da8cfe813da_18 : Rule := ⟨"在垛田保护区内进行工程建设的，建设单位、施工单位", .means, "采取", "保护措施", "保持垛田水系畅通"⟩
theorem rule_3da8cfe813da_18 (e : Evidence) :
    review check_3da8cfe813da_18 e = .met ↔ fulfilled check_3da8cfe813da_18 e :=
  met_iff check_3da8cfe813da_18 e
example : tests check_3da8cfe813da_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十四条（节选）　市、县级市（区）人民政府应当按照有关规定，对在标准起草、标准化试点示范等工作中做出显著成绩的单位和个人，
遵照依据核对
-/
def check_8b345bf64c37_34 : Rule := ⟨"市、县级市（区）人民政府", .source, "按照", "有关规定", "对在标准起草、标准化试点示范等工作中做出显著成绩的单位和个人"⟩
theorem rule_8b345bf64c37_34 (e : Evidence) :
    review check_8b345bf64c37_34 e = .met ↔ fulfilled check_8b345bf64c37_34 e :=
  met_iff check_8b345bf64c37_34 e
example : tests check_8b345bf64c37_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十条（节选）　市、县级市（区）、乡镇（街道）级河长应当根据责任河湖治理管护方案，对河湖水质状况、日常保洁情况以及侵占河湖岸线、破坏沿岸绿化、破坏航道和非法排污、采砂、取土、捕捞、养殖等问题进行巡查。
遵照依据核对
-/
def check_4aee7ae41467_20 : Rule := ⟨"市、县级市（区）、乡镇（街道）级河长", .source, "根据", "责任河湖治理管护方案", "对河湖水质状况、日常保洁情况以及侵占河湖岸线、破坏沿岸绿化、破坏航道和非法排污、采砂、取土、捕捞、养殖等问题进行巡查"⟩
theorem rule_4aee7ae41467_20 (e : Evidence) :
    review check_4aee7ae41467_20 e = .met ↔ fulfilled check_4aee7ae41467_20 e :=
  met_iff check_4aee7ae41467_20 e
example : tests check_4aee7ae41467_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第三条（节选）　电力保护应当与经济社会发展需求相适应，
适应关系核对
-/
def check_60f694c8ea35_3 : Rule := ⟨"电力保护", .relation, "与", "经济社会发展需求", "相适应"⟩
theorem rule_60f694c8ea35_3 (e : Evidence) :
    review check_60f694c8ea35_3 e = .met ↔ fulfilled check_60f694c8ea35_3 e :=
  met_iff check_60f694c8ea35_3 e
example : tests check_60f694c8ea35_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第八条（节选）　市、县级市（区）人民政府应当通过规划引领、政策支持、资金奖补等措施，推动建立市场主导、政府引导、社会参与、产学研服金深度融合的创新体系，
明示途径核对
-/
def check_d96ca45a26fa_8 : Rule := ⟨"市、县级市（区）人民政府", .means, "通过", "规划引领、政策支持、资金奖补等措施", "推动建立市场主导、政府引导、社会参与、产学研服金深度融合的创新体系"⟩
theorem rule_d96ca45a26fa_8 (e : Evidence) :
    review check_d96ca45a26fa_8 e = .met ↔ fulfilled check_d96ca45a26fa_8 e :=
  met_iff check_d96ca45a26fa_8 e
example : tests check_d96ca45a26fa_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
