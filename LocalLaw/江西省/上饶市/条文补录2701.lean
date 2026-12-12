import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十七条（节选）　对已经竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_8a2ee72a6d2a_17 : Rule := ⟨"对已经竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_8a2ee72a6d2a_17 (e : Evidence) :
    review check_8a2ee72a6d2a_17 e = .met ↔ fulfilled check_8a2ee72a6d2a_17 e :=
  met_iff check_8a2ee72a6d2a_17 e
example : tests check_8a2ee72a6d2a_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第十五条（节选）　市、县（市、区）人民政府自然资源、生态环境、水行政、农业农村、应急管理、林业等相关部门应当根据职责分工，对矿区生态修复年度计划、水土保持方案和安全设施设计等执行情况进行监督。
遵照依据核对
-/
def check_b3860ac16f17_15 : Rule := ⟨"市、县（市、区）人民政府自然资源、生态环境、水行政、农业农村、应急管理、林业等相关部门", .source, "根据", "职责分工", "对矿区生态修复年度计划、水土保持方案和安全设施设计等执行情况进行监督"⟩
theorem rule_b3860ac16f17_15 (e : Evidence) :
    review check_b3860ac16f17_15 e = .met ↔ fulfilled check_b3860ac16f17_15 e :=
  met_iff check_b3860ac16f17_15 e
example : tests check_b3860ac16f17_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第八条（节选）　市人民代表大会常务委员会年度立法计划应当与立法规划项目库相衔接。
衔接关系核对
-/
def check_fd807b6b9127_8 : Rule := ⟨"市人民代表大会常务委员会年度立法计划", .relation, "与", "立法规划项目库", "相衔接"⟩
theorem rule_fd807b6b9127_8 (e : Evidence) :
    review check_fd807b6b9127_8 e = .met ↔ fulfilled check_fd807b6b9127_8 e :=
  met_iff check_fd807b6b9127_8 e
example : tests check_fd807b6b9127_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
