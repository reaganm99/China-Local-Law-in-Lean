import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十二条（节选）　南汀河流域土地、水资源、矿产、森林、旅游文化等资源保护和开发利用规划应当与南汀河流域保护管理综合规划和区域保护管理规划相协调。
协调关系核对
-/
def check_48c4a5102875_12 : Rule := ⟨"南汀河流域土地、水资源、矿产、森林、旅游文化等资源保护和开发利用规划", .relation, "与", "南汀河流域保护管理综合规划和区域保护管理规划", "相协调"⟩
theorem rule_48c4a5102875_12 (e : Evidence) :
    review check_48c4a5102875_12 e = .met ↔ fulfilled check_48c4a5102875_12 e :=
  met_iff check_48c4a5102875_12 e
example : tests check_48c4a5102875_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三十三条（节选）　利用工程设施设备直接从河道取用水的单位和个人，应当按照规定安装、使用并管护取水、用水、退水和生态流量下泄的在线监控设备，
遵照依据核对
-/
def check_48c4a5102875_33 : Rule := ⟨"利用工程设施设备直接从河道取用水的单位和个人，", .source, "按照", "规定", "安装、使用并管护取水、用水、退水和生态流量下泄的在线监控设备"⟩
theorem rule_48c4a5102875_33 (e : Evidence) :
    review check_48c4a5102875_33 e = .met ↔ fulfilled check_48c4a5102875_33 e :=
  met_iff check_48c4a5102875_33 e
example : tests check_48c4a5102875_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第十三条（节选）　在风貌协调区、建设控制区内安装阳光棚、雨棚、太阳能设备、水塔等附属设施，应当与鲁史古镇历史风貌相协调。
协调关系核对
-/
def check_eee20221e20c_13 : Rule := ⟨"在风貌协调区、建设控制区内安装阳光棚、雨棚、太阳能设备、水塔等附属设施，", .relation, "与", "鲁史古镇历史风貌", "相协调"⟩
theorem rule_eee20221e20c_13 (e : Evidence) :
    review check_eee20221e20c_13 e = .met ↔ fulfilled check_eee20221e20c_13 e :=
  met_iff check_eee20221e20c_13 e
example : tests check_eee20221e20c_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
