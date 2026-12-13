import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十八条（节选）　公共停车场、专用停车场经营者应当遵守下列规定：（一）在显著位置明示停车场名称、服务项目、收费标准、收费依据、车位数量和监督电话等事项；（二）遵循先到达先使用原则，无正当理由不得拒绝提供车辆停放服务；
按引导语核对前两项的归属
-/
def check_c885bab9d078_28 : Rule :=
  ⟨"公共停车场、专用停车场经营者应当遵守下列规定", .member, "在显著位置明示停车场名称、服务项目、收费标准、收费依据、车位数量和监督电话等事项", "遵循先到达先使用原则，无正当理由不得拒绝提供车辆停放服务"⟩
theorem rule_c885bab9d078_28 (e : Evidence) (i : Position) :
    review check_c885bab9d078_28 e i = .listed ↔
    e.applies check_c885bab9d078_28 i (words check_c885bab9d078_28 i) = .yes ∧
    e.fact check_c885bab9d078_28 i (words check_c885bab9d078_28 i) = .yes :=
  positive_iff check_c885bab9d078_28 e i
example : tests check_c885bab9d078_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十一条（节选）　公民应当爱护公共环境卫生，遵守下列行为规范：（一）爱护公共环境卫生，合理使用环境卫生设施，维护公共场所干净、整洁，不在公共建筑物、公共设施设备上乱写乱画、乱贴小广告；（二）自觉遵守生活垃圾减量的规定，分类投放生活垃圾，不乱排污水、乱堆杂物、乱扔废弃物，不随地吐痰、便溺；
按引导语核对前两项义务
-/
def check_f5323bec3bc2_11 : Rule :=
  ⟨"公民应当爱护公共环境卫生，遵守下列行为规范", .must, "爱护公共环境卫生，合理使用环境卫生设施，维护公共场所干净、整洁，不在公共建筑物、公共设施设备上乱写乱画、乱贴小广告", "自觉遵守生活垃圾减量的规定，分类投放生活垃圾，不乱排污水、乱堆杂物、乱扔废弃物，不随地吐痰、便溺"⟩
theorem rule_f5323bec3bc2_11 (e : Evidence) (i : Position) :
    review check_f5323bec3bc2_11 e i = .fulfilled ↔
    e.applies check_f5323bec3bc2_11 i (words check_f5323bec3bc2_11 i) = .yes ∧
    e.fact check_f5323bec3bc2_11 i (words check_f5323bec3bc2_11 i) = .yes :=
  positive_iff check_f5323bec3bc2_11 e i
example : tests check_f5323bec3bc2_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十二条（节选）　公民应当保护生态环境，遵守下列行为规范：（一）爱护野生动物，不非法捕捉、猎杀、买卖、食用野生动物，不非法买卖、食用野生动物制品；（二）遵守大气污染防治规定，不在禁止区域内露天烧烤，不在露天场所焚烧秸秆、落叶、杂草、垃圾等产生烟尘污染的物质；
按引导语核对前两项的归属
-/
def check_f5323bec3bc2_12 : Rule :=
  ⟨"公民应当保护生态环境，遵守下列行为规范", .member, "爱护野生动物，不非法捕捉、猎杀、买卖、食用野生动物，不非法买卖、食用野生动物制品", "遵守大气污染防治规定，不在禁止区域内露天烧烤，不在露天场所焚烧秸秆、落叶、杂草、垃圾等产生烟尘污染的物质"⟩
theorem rule_f5323bec3bc2_12 (e : Evidence) (i : Position) :
    review check_f5323bec3bc2_12 e i = .listed ↔
    e.applies check_f5323bec3bc2_12 i (words check_f5323bec3bc2_12 i) = .yes ∧
    e.fact check_f5323bec3bc2_12 i (words check_f5323bec3bc2_12 i) = .yes :=
  positive_iff check_f5323bec3bc2_12 e i
example : tests check_f5323bec3bc2_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第三条（节选）　主要包括：（一）重要机构、重要会议旧址；（二）重要人物故居、旧居、活动地或者墓地；
按引导语核对前两项的归属
-/
def check_d39b0398f916_3 : Rule :=
  ⟨"主要包括", .member, "重要机构、重要会议旧址", "重要人物故居、旧居、活动地或者墓地"⟩
theorem rule_d39b0398f916_3 (e : Evidence) (i : Position) :
    review check_d39b0398f916_3 e i = .listed ↔
    e.applies check_d39b0398f916_3 i (words check_d39b0398f916_3 i) = .yes ∧
    e.fact check_d39b0398f916_3 i (words check_d39b0398f916_3 i) = .yes :=
  positive_iff check_d39b0398f916_3 e i
example : tests check_d39b0398f916_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
