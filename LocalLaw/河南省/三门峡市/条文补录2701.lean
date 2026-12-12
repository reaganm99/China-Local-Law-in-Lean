import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十九条（节选）　市、县（市）、区人民政府应当通过政策扶持、资金引导等方式，将传统村落保护与乡村振兴相融合，
明示途径核对
-/
def check_f9f1e2a64f0d_19 : Rule := ⟨"市、县（市）、区人民政府", .means, "通过", "政策扶持、资金引导等方式", "将传统村落保护与乡村振兴相融合"⟩
theorem rule_f9f1e2a64f0d_19 (e : Evidence) :
    review check_f9f1e2a64f0d_19 e = .met ↔ fulfilled check_f9f1e2a64f0d_19 e :=
  met_iff check_f9f1e2a64f0d_19 e
example : tests check_f9f1e2a64f0d_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三十条（节选）　进入城市道路的施工车辆，应当采取有效措施，保持车体车轮干净，
明示途径核对
-/
def check_82213b7c4ea9_30 : Rule := ⟨"进入城市道路的施工车辆，", .means, "采取", "有效措施", "保持车体车轮干净"⟩
theorem rule_82213b7c4ea9_30 (e : Evidence) :
    review check_82213b7c4ea9_30 e = .met ↔ fulfilled check_82213b7c4ea9_30 e :=
  met_iff check_82213b7c4ea9_30 e
example : tests check_82213b7c4ea9_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十九条（节选）　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。
遵照依据核对
-/
def check_6706978b09b5_39 : Rule := ⟨"排放油烟污染物的餐饮服务业经营者", .source, "按照", "规定", "安装油烟净化等污染防治设施并保持正常使用"⟩
theorem rule_6706978b09b5_39 (e : Evidence) :
    review check_6706978b09b5_39 e = .met ↔ fulfilled check_6706978b09b5_39 e :=
  met_iff check_6706978b09b5_39 e
example : tests check_6706978b09b5_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当根据辖区内老年人口规模、助餐服务需求、服务半径等因素，每个街道（乡镇）至少规划建设一个能够提供配餐服务的老年食堂。
遵照依据核对
-/
def check_5af196fa6a08_21 : Rule := ⟨"市、县（市）、区人民政府", .source, "根据", "辖区内老年人口规模、助餐服务需求、服务半径等因素", "每个街道（乡镇）至少规划建设一个能够提供配餐服务的老年食堂"⟩
theorem rule_5af196fa6a08_21 (e : Evidence) :
    review check_5af196fa6a08_21 e = .met ↔ fulfilled check_5af196fa6a08_21 e :=
  met_iff check_5af196fa6a08_21 e
example : tests check_5af196fa6a08_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
