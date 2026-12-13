import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十一条（节选）　市容环境卫生责任区的责任要求：（一）保持市容整洁，无乱设摊、乱搭建、乱吊挂、乱堆放等行为。（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土。
按引导语核对前两项的归属
-/
def check_b51ae05c5074_11 : Rule :=
  ⟨"市容环境卫生责任区的责任要求", .member, "保持市容整洁，无乱设摊、乱搭建、乱吊挂、乱堆放等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土"⟩
theorem rule_b51ae05c5074_11 (e : Evidence) (i : Position) :
    review check_b51ae05c5074_11 e i = .listed ↔
    e.applies check_b51ae05c5074_11 i (words check_b51ae05c5074_11 i) = .yes ∧
    e.fact check_b51ae05c5074_11 i (words check_b51ae05c5074_11 i) = .yes :=
  positive_iff check_b51ae05c5074_11 e i
example : tests check_b51ae05c5074_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十三条（节选）　发布下列广告应当向城市管理行政主管部门申请，按有关规定办理审批手续：（一）利用户外场所、空间、设施发布的，以牌匾、广告标牌、宣传栏、条幅、实物造型、电子显示装置、灯箱、霓虹灯为载体的广告；（二）利用交通工具、水上漂浮物、升空器具、充气物、模型表面绘制、张贴、悬挂的广告；
按引导语核对前两项的归属
-/
def check_b51ae05c5074_13 : Rule :=
  ⟨"发布下列广告应当向城市管理行政主管部门申请，按有关规定办理审批手续", .member, "利用户外场所、空间、设施发布的，以牌匾、广告标牌、宣传栏、条幅、实物造型、电子显示装置、灯箱、霓虹灯为载体的广告", "利用交通工具、水上漂浮物、升空器具、充气物、模型表面绘制、张贴、悬挂的广告"⟩
theorem rule_b51ae05c5074_13 (e : Evidence) (i : Position) :
    review check_b51ae05c5074_13 e i = .listed ↔
    e.applies check_b51ae05c5074_13 i (words check_b51ae05c5074_13 i) = .yes ∧
    e.fact check_b51ae05c5074_13 i (words check_b51ae05c5074_13 i) = .yes :=
  positive_iff check_b51ae05c5074_13 e i
example : tests check_b51ae05c5074_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十条（节选）　物业服务人在物业服务活动中，不得有下列行为：（一）将一个物业管理区域内的全部物业管理业务整体转让；（二）违反物业服务合同约定，降低物业服务质量和标准、减少物业服务内容、超标准收费、收取额外费用、扩大收费范围；
按引导语核对前两项禁止事项
-/
def check_a18a1f7e6601_30 : Rule :=
  ⟨"物业服务人在物业服务活动中，不得有下列行为", .ban, "将一个物业管理区域内的全部物业管理业务整体转让", "违反物业服务合同约定，降低物业服务质量和标准、减少物业服务内容、超标准收费、收取额外费用、扩大收费范围"⟩
theorem rule_a18a1f7e6601_30 (e : Evidence) (i : Position) :
    review check_a18a1f7e6601_30 e i = .prohibited ↔
    e.applies check_a18a1f7e6601_30 i (words check_a18a1f7e6601_30 i) = .yes ∧
    e.fact check_a18a1f7e6601_30 i (words check_a18a1f7e6601_30 i) = .yes :=
  positive_iff check_a18a1f7e6601_30 e i
example : tests check_a18a1f7e6601_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第九条（节选）　在维护公共卫生方面，遵守下列规定：（一）维护公共场所及公共设施整洁，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料瓶、塑料袋等废弃物，不乱倒污水；（二）遵守控制吸烟有关规定，不得在禁止吸烟场所吸烟，在非禁止吸烟区域吸烟时注意避开他人；
按引导语核对前两项的归属
-/
def check_bfd708fa97c9_9 : Rule :=
  ⟨"在维护公共卫生方面，遵守下列规定", .member, "维护公共场所及公共设施整洁，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料瓶、塑料袋等废弃物，不乱倒污水", "遵守控制吸烟有关规定，不得在禁止吸烟场所吸烟，在非禁止吸烟区域吸烟时注意避开他人"⟩
theorem rule_bfd708fa97c9_9 (e : Evidence) (i : Position) :
    review check_bfd708fa97c9_9 e i = .listed ↔
    e.applies check_bfd708fa97c9_9 i (words check_bfd708fa97c9_9 i) = .yes ∧
    e.fact check_bfd708fa97c9_9 i (words check_bfd708fa97c9_9 i) = .yes :=
  positive_iff check_bfd708fa97c9_9 e i
example : tests check_bfd708fa97c9_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十条（节选）　在文明交通出行方面，遵守下列规定：（一）驾驶机动车及非机动车辆时，遵守有关交通安全秩序规定；（二）驾驶机动车按规定使用灯光、喇叭，行经人行横道、通过积水路段时减速慢行，防止喷溅，遇行人正在通过时停车让行；
按引导语核对前两项的归属
-/
def check_bfd708fa97c9_10 : Rule :=
  ⟨"在文明交通出行方面，遵守下列规定", .member, "驾驶机动车及非机动车辆时，遵守有关交通安全秩序规定", "驾驶机动车按规定使用灯光、喇叭，行经人行横道、通过积水路段时减速慢行，防止喷溅，遇行人正在通过时停车让行"⟩
theorem rule_bfd708fa97c9_10 (e : Evidence) (i : Position) :
    review check_bfd708fa97c9_10 e i = .listed ↔
    e.applies check_bfd708fa97c9_10 i (words check_bfd708fa97c9_10 i) = .yes ∧
    e.fact check_bfd708fa97c9_10 i (words check_bfd708fa97c9_10 i) = .yes :=
  positive_iff check_bfd708fa97c9_10 e i
example : tests check_bfd708fa97c9_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十八条（节选）　在移风易俗方面，提倡下列行为：（一）用餐实行分餐制、使用公筷公勺，节约用餐，践行“光盘行动”；（二）不过度饮酒，不强行劝酒；
按引导语核对前两项的归属
-/
def check_bfd708fa97c9_18 : Rule :=
  ⟨"在移风易俗方面，提倡下列行为", .member, "用餐实行分餐制、使用公筷公勺，节约用餐，践行“光盘行动”", "不过度饮酒，不强行劝酒"⟩
theorem rule_bfd708fa97c9_18 (e : Evidence) (i : Position) :
    review check_bfd708fa97c9_18 e i = .listed ↔
    e.applies check_bfd708fa97c9_18 i (words check_bfd708fa97c9_18 i) = .yes ∧
    e.fact check_bfd708fa97c9_18 i (words check_bfd708fa97c9_18 i) = .yes :=
  positive_iff check_bfd708fa97c9_18 e i
example : tests check_bfd708fa97c9_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
