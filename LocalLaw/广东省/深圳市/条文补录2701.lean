import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四十条（节选）　公用事业价格应当依据社会平均成本、经营者合理收益、社会承受能力以及其他相关因素予以确定。
遵照依据核对
-/
def check_0549520b35d8_40 : Rule := ⟨"公用事业价格", .source, "依据", "社会平均成本、经营者合理收益、社会承受能力以及其他相关因素", "予以确定"⟩
theorem rule_0549520b35d8_40 (e : Evidence) :
    review check_0549520b35d8_40 e = .met ↔ fulfilled check_0549520b35d8_40 e :=
  met_iff check_0549520b35d8_40 e
example : tests check_0549520b35d8_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十七条（节选）　犬吠影响他人正常工作和休息的，养犬人应当采取有效措施予以制止。
明示途径核对
-/
def check_34e6d804f432_27 : Rule := ⟨"犬吠影响他人正常工作和休息的，养犬人", .means, "采取", "有效措施", "予以制止"⟩
theorem rule_34e6d804f432_27 (e : Evidence) :
    review check_34e6d804f432_27 e = .met ↔ fulfilled check_34e6d804f432_27 e :=
  met_iff check_34e6d804f432_27 e
example : tests check_34e6d804f432_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十八条（节选）　排放费的收费标准应当根据本市经济和社会发展水平、建筑废弃物回收处置的实际需要以及建筑废弃物的分类情况等因素确定。
遵照依据核对
-/
def check_520bbccb31f3_28 : Rule := ⟨"排放费的收费标准", .source, "根据", "本市经济和社会发展水平、建筑废弃物回收处置的实际需要以及建筑废弃物的分类情况等因素", "确定"⟩
theorem rule_520bbccb31f3_28 (e : Evidence) :
    review check_520bbccb31f3_28 e = .met ↔ fulfilled check_520bbccb31f3_28 e :=
  met_iff check_520bbccb31f3_28 e
example : tests check_520bbccb31f3_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十五条（节选）　分类投放的生活垃圾应当按照规定分类收集、分类运输、分类处理，
遵照依据核对
-/
def check_c9757f2a337c_25 : Rule := ⟨"分类投放的生活垃圾", .source, "按照", "规定分类", "收集、分类运输、分类处理"⟩
theorem rule_c9757f2a337c_25 (e : Evidence) :
    review check_c9757f2a337c_25 e = .met ↔ fulfilled check_c9757f2a337c_25 e :=
  met_iff check_c9757f2a337c_25 e
example : tests check_c9757f2a337c_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第四条（节选）　职业训练应当与推行就业准入制度和职业资格证书制度相结合。
结合关系核对
-/
def check_7dfff63d680e_4 : Rule := ⟨"职业训练", .relation, "与", "推行就业准入制度和职业资格证书制度", "相结合"⟩
theorem rule_7dfff63d680e_4 (e : Evidence) :
    review check_7dfff63d680e_4 e = .met ↔ fulfilled check_7dfff63d680e_4 e :=
  met_iff check_7dfff63d680e_4 e
example : tests check_7dfff63d680e_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十六条（节选）　实施职业训练，应当按照国家职业（技能）标准进行；
遵照依据核对
-/
def check_7dfff63d680e_16 : Rule := ⟨"实施职业训练，", .source, "按照", "国家职业（技能）标准", "进行"⟩
theorem rule_7dfff63d680e_16 (e : Evidence) :
    review check_7dfff63d680e_16 e = .met ↔ fulfilled check_7dfff63d680e_16 e :=
  met_iff check_7dfff63d680e_16 e
example : tests check_7dfff63d680e_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十五条（节选）　职业技术院校教育应当与国家职业标准相衔接，
衔接关系核对
-/
def check_7dfff63d680e_25 : Rule := ⟨"职业技术院校教育", .relation, "与", "国家职业标准", "相衔接"⟩
theorem rule_7dfff63d680e_25 (e : Evidence) :
    review check_7dfff63d680e_25 e = .met ↔ fulfilled check_7dfff63d680e_25 e :=
  met_iff check_7dfff63d680e_25 e
example : tests check_7dfff63d680e_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十一条（节选）　单位用户应当采取循环用水、一水多用等节约用水措施，降低水的消耗量，
明示途径核对
-/
def check_cbe905faf8ac_31 : Rule := ⟨"单位用户", .means, "采取", "循环用水、一水多用等节约用水措施", "降低水的消耗量"⟩
theorem rule_cbe905faf8ac_31 (e : Evidence) :
    review check_cbe905faf8ac_31 e = .met ↔ fulfilled check_cbe905faf8ac_31 e :=
  met_iff check_cbe905faf8ac_31 e
example : tests check_cbe905faf8ac_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十九条（节选）　新建、扩建、改建污水处理厂应当按照节约用水规划建设相应的污水回用设施。
遵照依据核对
-/
def check_cbe905faf8ac_39 : Rule := ⟨"新建、扩建、改建污水处理厂", .source, "按照", "节约用水规划", "建设相应的污水回用设施"⟩
theorem rule_cbe905faf8ac_39 (e : Evidence) :
    review check_cbe905faf8ac_39 e = .met ↔ fulfilled check_cbe905faf8ac_39 e :=
  met_iff check_cbe905faf8ac_39 e
example : tests check_cbe905faf8ac_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四条（节选）　资源综合利用应当与节约资源、防治污染、发展经济相结合，
结合关系核对
-/
def check_b8df6aa54308_4 : Rule := ⟨"资源综合利用", .relation, "与", "节约资源、防治污染、发展经济", "相结合"⟩
theorem rule_b8df6aa54308_4 (e : Evidence) :
    review check_b8df6aa54308_4 e = .met ↔ fulfilled check_b8df6aa54308_4 e :=
  met_iff check_b8df6aa54308_4 e
example : tests check_b8df6aa54308_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十五条（节选）　市、区人民政府在规划城市新区和旧城改造时，应当根据资源综合利用专项规划的要求，对资源综合利用的网点进行统一规划、综合开发和配套建设。
遵照依据核对
-/
def check_b8df6aa54308_45 : Rule := ⟨"市、区人民政府在规划城市新区和旧城改造时，", .source, "根据", "资源综合利用专项规划的要求", "对资源综合利用的网点进行统一规划、综合开发和配套建设"⟩
theorem rule_b8df6aa54308_45 (e : Evidence) :
    review check_b8df6aa54308_45 e = .met ↔ fulfilled check_b8df6aa54308_45 e :=
  met_iff check_b8df6aa54308_45 e
example : tests check_b8df6aa54308_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
