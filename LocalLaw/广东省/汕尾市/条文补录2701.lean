import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第十四条（节选）　乡村振兴示范带公共基础设施的管理维护应当按照分级负责、分类施策的原则，强化和落实产权归属者运行维护的主体责任，
遵照依据核对
-/
def check_39234059e347_14 : Rule := ⟨"乡村振兴示范带公共基础设施的管理维护", .source, "按照", "分级负责、分类施策的原则", "强化和落实产权归属者运行维护的主体责任"⟩
theorem rule_39234059e347_14 (e : Evidence) :
    review check_39234059e347_14 e = .met ↔ fulfilled check_39234059e347_14 e :=
  met_iff check_39234059e347_14 e
example : tests check_39234059e347_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十条（节选）　品清湖生态环境保护范围内的建筑物、构筑物和设施的布局、高度、造型、色彩、规模等应当与周围景观和环境相协调。
协调关系核对
-/
def check_413127287423_10 : Rule := ⟨"品清湖生态环境保护范围内的建筑物、构筑物和设施的布局、高度、造型、色彩、规模等", .relation, "与", "周围景观和环境", "相协调"⟩
theorem rule_413127287423_10 (e : Evidence) :
    review check_413127287423_10 e = .met ↔ fulfilled check_413127287423_10 e :=
  met_iff check_413127287423_10 e
example : tests check_413127287423_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十一条（节选）　分类收集、运输的生活垃圾应当按照国家、省的有关规定分类处理。
遵照依据核对
-/
def check_6bcbf1f710e4_21 : Rule := ⟨"分类收集、运输的生活垃圾", .source, "按照", "国家、省的有关规定分类", "处理"⟩
theorem rule_6bcbf1f710e4_21 (e : Evidence) :
    review check_6bcbf1f710e4_21 e = .met ↔ fulfilled check_6bcbf1f710e4_21 e :=
  met_iff check_6bcbf1f710e4_21 e
example : tests check_6bcbf1f710e4_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第二十七条（节选）　霓虹灯、标语、招牌、电子显示牌、灯箱等户外广告设施，应当按规定设置，
遵照依据核对
-/
def check_54e14f82404f_27 : Rule := ⟨"霓虹灯、标语、招牌、电子显示牌、灯箱等户外广告设施，", .source, "按", "规定", "设置"⟩
theorem rule_54e14f82404f_27 (e : Evidence) :
    review check_54e14f82404f_27 e = .met ↔ fulfilled check_54e14f82404f_27 e :=
  met_iff check_54e14f82404f_27 e
example : tests check_54e14f82404f_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十四条（节选）　市、县级人民政府应当采取措施促进文化旅游业与商业、工业、海洋、农业、林业、科技、教育、体育、卫生健康和交通运输等相关产业的协同发展，
明示途径核对
-/
def check_fb670b6773b9_14 : Rule := ⟨"市、县级人民政府", .means, "采取", "措施", "促进文化旅游业与商业、工业、海洋、农业、林业、科技、教育、体育、卫生健康和交通运输等相关产业的协同发展"⟩
theorem rule_fb670b6773b9_14 (e : Evidence) :
    review check_fb670b6773b9_14 e = .met ↔ fulfilled check_fb670b6773b9_14 e :=
  met_iff check_fb670b6773b9_14 e
example : tests check_fb670b6773b9_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
