import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十七条（节选）　泉州世界遗产本体修缮应当依照法定程序报批，
遵照依据核对
-/
def check_706626cb4662_17 : Rule := ⟨"泉州世界遗产本体修缮", .source, "依照", "法定程序", "报批"⟩
theorem rule_706626cb4662_17 (e : Evidence) :
    review check_706626cb4662_17 e = .met ↔ fulfilled check_706626cb4662_17 e :=
  met_iff check_706626cb4662_17 e
example : tests check_706626cb4662_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十六条（节选）　城市标志性建筑、主要街道两侧建筑、景观河道、商业街区、大型广场、公园等，应当按照夜景照明规划设置景观照明设施。
遵照依据核对
-/
def check_b6387b71898a_16 : Rule := ⟨"城市标志性建筑、主要街道两侧建筑、景观河道、商业街区、大型广场、公园等，", .source, "按照", "夜景照明规划", "设置景观照明设施"⟩
theorem rule_b6387b71898a_16 (e : Evidence) :
    review check_b6387b71898a_16 e = .met ↔ fulfilled check_b6387b71898a_16 e :=
  met_iff check_b6387b71898a_16 e
example : tests check_b6387b71898a_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第三十二条（节选）　上述路段应当根据需要设置禁停标志和电子监控设施。
遵照依据核对
-/
def check_e27151783690_32 : Rule := ⟨"上述路段", .source, "根据", "需要", "设置禁停标志和电子监控设施"⟩
theorem rule_e27151783690_32 (e : Evidence) :
    review check_e27151783690_32 e = .met ↔ fulfilled check_e27151783690_32 e :=
  met_iff check_e27151783690_32 e
example : tests check_e27151783690_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
