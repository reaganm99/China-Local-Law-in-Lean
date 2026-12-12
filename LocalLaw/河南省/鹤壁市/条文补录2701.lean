import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第九条（节选）　公园建设应当按照批准的设计方案实施，
遵照依据核对
-/
def check_5c0c15245c16_9 : Rule := ⟨"公园建设", .source, "按照", "批准的设计方案", "实施"⟩
theorem rule_5c0c15245c16_9 (e : Evidence) :
    review check_5c0c15245c16_9 e = .met ↔ fulfilled check_5c0c15245c16_9 e :=
  met_iff check_5c0c15245c16_9 e
example : tests check_5c0c15245c16_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第九条（节选）　村庄规划的编制应当与农村人居环境治理工作相结合，
结合关系核对
-/
def check_7695cffe7983_9 : Rule := ⟨"村庄规划的编制", .relation, "与", "农村人居环境治理工作", "相结合"⟩
theorem rule_7695cffe7983_9 (e : Evidence) :
    review check_7695cffe7983_9 e = .met ↔ fulfilled check_7695cffe7983_9 e :=
  met_iff check_7695cffe7983_9 e
example : tests check_7695cffe7983_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十三条（节选）　市、卫河流域县级人民政府应当按照流域城镇发展实际，建设城镇污水收集和处理设施，
遵照依据核对
-/
def check_856b8d6d6417_23 : Rule := ⟨"市、卫河流域县级人民政府", .source, "按照", "流域城镇发展实际", "建设城镇污水收集和处理设施"⟩
theorem rule_856b8d6d6417_23 (e : Evidence) :
    review check_856b8d6d6417_23 e = .met ↔ fulfilled check_856b8d6d6417_23 e :=
  met_iff check_856b8d6d6417_23 e
example : tests check_856b8d6d6417_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十八条（节选）　对地方性法规中的重大问题，应当通过举行座谈会、听证会、论证会等方式公开听取意见。
明示途径核对
-/
def check_5839faa4836e_18 : Rule := ⟨"对地方性法规中的重大问题，", .means, "通过", "举行座谈会、听证会、论证会等方式", "公开听取意见"⟩
theorem rule_5839faa4836e_18 (e : Evidence) :
    review check_5839faa4836e_18 e = .met ↔ fulfilled check_5839faa4836e_18 e :=
  met_iff check_5839faa4836e_18 e
example : tests check_5839faa4836e_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十五条（节选）　加油站、储油库和油罐车、铁路罐车等应当按照规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_1b642e31db52_25 : Rule := ⟨"加油站、储油库和油罐车、铁路罐车等", .source, "按照", "规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_1b642e31db52_25 (e : Evidence) :
    review check_1b642e31db52_25 e = .met ↔ fulfilled check_1b642e31db52_25 e :=
  met_iff check_1b642e31db52_25 e
example : tests check_1b642e31db52_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第八条（节选）　编制循环经济生态城市建设规划应当与国民经济和社会发展规划、国土空间总体规划、生态环境保护规划相衔接。
衔接关系核对
-/
def check_815670e9a2aa_8 : Rule := ⟨"编制循环经济生态城市建设规划", .relation, "与", "国民经济和社会发展规划、国土空间总体规划、生态环境保护规划", "相衔接"⟩
theorem rule_815670e9a2aa_8 (e : Evidence) :
    review check_815670e9a2aa_8 e = .met ↔ fulfilled check_815670e9a2aa_8 e :=
  met_iff check_815670e9a2aa_8 e
example : tests check_815670e9a2aa_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第二十八条（节选）　浚县古城保护范围内建（构）筑物安装空调外机等户外设施，设置店铺门面、招牌、广告灯箱等，应当与浚县古城特色风貌相协调。
协调关系核对
-/
def check_a41118621cb2_28 : Rule := ⟨"浚县古城保护范围内建（构）筑物安装空调外机等户外设施，设置店铺门面、招牌、广告灯箱等，", .relation, "与", "浚县古城特色风貌", "相协调"⟩
theorem rule_a41118621cb2_28 (e : Evidence) :
    review check_a41118621cb2_28 e = .met ↔ fulfilled check_a41118621cb2_28 e :=
  met_iff check_a41118621cb2_28 e
example : tests check_a41118621cb2_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第十一条（节选）　编制淇河综合规划应当与国民经济和社会发展规划、国土空间规划相协调，
协调关系核对
-/
def check_b57c8a14ed80_11 : Rule := ⟨"编制淇河综合规划", .relation, "与", "国民经济和社会发展规划、国土空间规划", "相协调"⟩
theorem rule_b57c8a14ed80_11 (e : Evidence) :
    review check_b57c8a14ed80_11 e = .met ↔ fulfilled check_b57c8a14ed80_11 e :=
  met_iff check_b57c8a14ed80_11 e
example : tests check_b57c8a14ed80_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
