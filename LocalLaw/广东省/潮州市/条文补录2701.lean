import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十四条（节选）　保护规划编制应当根据生态保护红线、生态控制线要求，合理设定功能区，
遵照依据核对
-/
def check_fcdadaa00a97_14 : Rule := ⟨"保护规划编制", .source, "根据", "生态保护红线、生态控制线要求", "合理设定功能区"⟩
theorem rule_fcdadaa00a97_14 (e : Evidence) :
    review check_fcdadaa00a97_14 e = .met ↔ fulfilled check_fcdadaa00a97_14 e :=
  met_iff check_fcdadaa00a97_14 e
example : tests check_fcdadaa00a97_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第四十一条（节选）　历史文化名城保护利用应当与其历史价值、艺术价值、科学价值、社会价值和文化价值相适应，
适应关系核对
-/
def check_c36883064121_41 : Rule := ⟨"历史文化名城保护利用", .relation, "与", "其历史价值、艺术价值、科学价值、社会价值和文化价值", "相适应"⟩
theorem rule_c36883064121_41 (e : Evidence) :
    review check_c36883064121_41 e = .met ↔ fulfilled check_c36883064121_41 e :=
  met_iff check_c36883064121_41 e
example : tests check_c36883064121_41 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第十五条（节选）　采用人工方式清扫的，应当采取有效的抑尘措施，低尘作业；
明示途径核对
-/
def check_d550d5eb17b2_15 : Rule := ⟨"采用人工方式清扫的，", .means, "采取", "有效的抑尘措施", "低尘作业"⟩
theorem rule_d550d5eb17b2_15 (e : Evidence) :
    review check_d550d5eb17b2_15 e = .met ↔ fulfilled check_d550d5eb17b2_15 e :=
  met_iff check_d550d5eb17b2_15 e
example : tests check_d550d5eb17b2_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十条（节选）　公路、铁路、城市道路、城市地下管线、隧道、公用涵道、桥梁、综合管廊等设施的规划和建设，应当根据电网专项规划，预留电力设施的位置、走廊和通道。
遵照依据核对
-/
def check_741c424fed92_10 : Rule := ⟨"公路、铁路、城市道路、城市地下管线、隧道、公用涵道、桥梁、综合管廊等设施的规划和建设，", .source, "根据", "电网专项规划", "预留电力设施的位置、走廊和通道"⟩
theorem rule_741c424fed92_10 (e : Evidence) :
    review check_741c424fed92_10 e = .met ↔ fulfilled check_741c424fed92_10 e :=
  met_iff check_741c424fed92_10 e
example : tests check_741c424fed92_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第二十条（节选）　列入保护名录的不可移动红色文化资源保护范围内的工程建设，应当按照国家、省有关规定执行。
遵照依据核对
-/
def check_c27a8ab3f674_20 : Rule := ⟨"列入保护名录的不可移动红色文化资源保护范围内的工程建设，", .source, "按照", "国家、省有关规定", "执行"⟩
theorem rule_c27a8ab3f674_20 (e : Evidence) :
    review check_c27a8ab3f674_20 e = .met ↔ fulfilled check_c27a8ab3f674_20 e :=
  met_iff check_c27a8ab3f674_20 e
example : tests check_c27a8ab3f674_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二十二条（节选）　市、县（区）人民政府应当按照管理权限和职责分工，组织建设覆盖城乡的污水集中处理设施及配套管网。
遵照依据核对
-/
def check_2c098f55f5e7_22 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "管理权限和职责分工", "组织建设覆盖城乡的污水集中处理设施及配套管网"⟩
theorem rule_2c098f55f5e7_22 (e : Evidence) :
    review check_2c098f55f5e7_22 e = .met ↔ fulfilled check_2c098f55f5e7_22 e :=
  met_iff check_2c098f55f5e7_22 e
example : tests check_2c098f55f5e7_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
