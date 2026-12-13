import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十四条（节选）　未经批准不得擅自在保护区内实施下列行为：（一）贝藻类捕捞；（二）海钓；
按引导语核对前两项的归属
-/
def check_8ea69aa23dd1_14 : Rule :=
  ⟨"未经批准不得擅自在保护区内实施下列行为", .member, "贝藻类捕捞", "海钓"⟩
theorem rule_8ea69aa23dd1_14 (e : Evidence) (i : Position) :
    review check_8ea69aa23dd1_14 e i = .listed ↔
    e.applies check_8ea69aa23dd1_14 i (words check_8ea69aa23dd1_14 i) = .yes ∧
    e.fact check_8ea69aa23dd1_14 i (words check_8ea69aa23dd1_14 i) = .yes :=
  positive_iff check_8ea69aa23dd1_14 e i
example : tests check_8ea69aa23dd1_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十八条（节选）　卫生健康部门应当根据区域内居家养老医疗服务需求,统筹区域医疗资源,指导督促医疗卫生机构为居家老年人提供下列服务:(一)健康教育、疾病诊治、康复护理、药事指导等基本医疗服务;(二)建立个人健康档案,提供优先就诊和转诊服务;
按引导语核对前两项的归属
-/
def check_85b183fcd6e9_38 : Rule :=
  ⟨"卫生健康部门应当根据区域内居家养老医疗服务需求,统筹区域医疗资源,指导督促医疗卫生机构为居家老年人提供下列服务", .member, "健康教育、疾病诊治、康复护理、药事指导等基本医疗服务", "建立个人健康档案,提供优先就诊和转诊服务"⟩
theorem rule_85b183fcd6e9_38 (e : Evidence) (i : Position) :
    review check_85b183fcd6e9_38 e i = .listed ↔
    e.applies check_85b183fcd6e9_38 i (words check_85b183fcd6e9_38 i) = .yes ∧
    e.fact check_85b183fcd6e9_38 i (words check_85b183fcd6e9_38 i) = .yes :=
  positive_iff check_85b183fcd6e9_38 e i
example : tests check_85b183fcd6e9_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第五十二条（节选）　本条例中下列用语的含义:(一)居家养老服务机构,是指从事居家养老服务的法人或者非法人组织,包括乡(镇)、街道区域性居家养老服务中心和社区(村)居家养老服务照料中心等。(二)居家养老服务设施,是指为居家老年人提供养老服务的房屋或者场地及其附属设施。
按引导语核对前两项的归属
-/
def check_85b183fcd6e9_52 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务机构,是指从事居家养老服务的法人或者非法人组织,包括乡(镇)、街道区域性居家养老服务中心和社区(村)居家养老服务照料中心等", "居家养老服务设施,是指为居家老年人提供养老服务的房屋或者场地及其附属设施"⟩
theorem rule_85b183fcd6e9_52 (e : Evidence) (i : Position) :
    review check_85b183fcd6e9_52 e i = .listed ↔
    e.applies check_85b183fcd6e9_52 i (words check_85b183fcd6e9_52 i) = .yes ∧
    e.fact check_85b183fcd6e9_52 i (words check_85b183fcd6e9_52 i) = .yes :=
  positive_iff check_85b183fcd6e9_52 e i
example : tests check_85b183fcd6e9_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第四十条（节选）　本条例中下列用语的含义：（一）大型户外广告，是指任一边长大于四米或者单面面积大于十平方米的户外广告，但是符合情形的公共交通车辆车体广告、公交停靠站（亭、牌）广告除外。（二）户外广告设置人，是指广告主和设置户外广告设施的申请人、备案人。
按引导语核对前两项的归属
-/
def check_ac2e5769b9c7_40 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "大型户外广告，是指任一边长大于四米或者单面面积大于十平方米的户外广告，但是符合情形的公共交通车辆车体广告、公交停靠站（亭、牌）广告除外", "户外广告设置人，是指广告主和设置户外广告设施的申请人、备案人"⟩
theorem rule_ac2e5769b9c7_40 (e : Evidence) (i : Position) :
    review check_ac2e5769b9c7_40 e i = .listed ↔
    e.applies check_ac2e5769b9c7_40 i (words check_ac2e5769b9c7_40 i) = .yes ∧
    e.fact check_ac2e5769b9c7_40 i (words check_ac2e5769b9c7_40 i) = .yes :=
  positive_iff check_ac2e5769b9c7_40 e i
example : tests check_ac2e5769b9c7_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第七条（节选）　鼓励下列行为：（一）见义勇为；（二）紧急现场救助；
按引导语核对前两项的归属
-/
def check_93f0a4f444e3_7 : Rule :=
  ⟨"鼓励下列行为", .member, "见义勇为", "紧急现场救助"⟩
theorem rule_93f0a4f444e3_7 (e : Evidence) (i : Position) :
    review check_93f0a4f444e3_7 e i = .listed ↔
    e.applies check_93f0a4f444e3_7 i (words check_93f0a4f444e3_7 i) = .yes ∧
    e.fact check_93f0a4f444e3_7 i (words check_93f0a4f444e3_7 i) = .yes :=
  positive_iff check_93f0a4f444e3_7 e i
example : tests check_93f0a4f444e3_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第八条（节选）　提倡下列行为：（一）遵守公共礼仪，讲究文明礼貌，在公共场所衣着得体、不大声喧哗、不说粗话脏话；（二）等候服务时依次排队，不随意插队；
按引导语核对前两项的归属
-/
def check_93f0a4f444e3_8 : Rule :=
  ⟨"提倡下列行为", .member, "遵守公共礼仪，讲究文明礼貌，在公共场所衣着得体、不大声喧哗、不说粗话脏话", "等候服务时依次排队，不随意插队"⟩
theorem rule_93f0a4f444e3_8 (e : Evidence) (i : Position) :
    review check_93f0a4f444e3_8 e i = .listed ↔
    e.applies check_93f0a4f444e3_8 i (words check_93f0a4f444e3_8 i) = .yes ∧
    e.fact check_93f0a4f444e3_8 i (words check_93f0a4f444e3_8 i) = .yes :=
  positive_iff check_93f0a4f444e3_8 e i
example : tests check_93f0a4f444e3_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十八条（节选）　风景区管理机构和有关部门应当采取下列保护措施:(一)对历史建筑、宗教建筑、摩崖石刻和碑碣等文物古迹保护范围的划定、保护标志的设立组织调查评估,建立修缮、保养和监管制度。对未列入文物保护单位(点)、历史建筑而又具有一定历史、科学、艺术价值的建(构)筑物、遗迹(址)等定期组织评估、公布,并予以保护;(二)对海岸沙滩、礁石岛屿、地形地貌等自然景观组织调查登记,保护现有景观和空间环境;
按引导语核对前两项义务
-/
def check_c9b5e131215f_18 : Rule :=
  ⟨"风景区管理机构和有关部门应当采取下列保护措施", .must, "对历史建筑、宗教建筑、摩崖石刻和碑碣等文物古迹保护范围的划定、保护标志的设立组织调查评估,建立修缮、保养和监管制度。对未列入文物保护单位(点)、历史建筑而又具有一定历史、科学、艺术价值的建(构)筑物、遗迹(址)等定期组织评估、公布,并予以保护", "对海岸沙滩、礁石岛屿、地形地貌等自然景观组织调查登记,保护现有景观和空间环境"⟩
theorem rule_c9b5e131215f_18 (e : Evidence) (i : Position) :
    review check_c9b5e131215f_18 e i = .fulfilled ↔
    e.applies check_c9b5e131215f_18 i (words check_c9b5e131215f_18 i) = .yes ∧
    e.fact check_c9b5e131215f_18 i (words check_c9b5e131215f_18 i) = .yes :=
  positive_iff check_c9b5e131215f_18 e i
example : tests check_c9b5e131215f_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四十四条（节选）　物业服务企业应当在物业管理区域内显著位置公开下列信息，并及时更新：（一）物业服务企业和项目负责人的基本情况、联系方式、物业服务咨询投诉电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
按引导语核对前两项义务
-/
def check_74c4a0b62f43_44 : Rule :=
  ⟨"物业服务企业应当在物业管理区域内显著位置公开下列信息，并及时更新", .must, "物业服务企业和项目负责人的基本情况、联系方式、物业服务咨询投诉电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等"⟩
theorem rule_74c4a0b62f43_44 (e : Evidence) (i : Position) :
    review check_74c4a0b62f43_44 e i = .fulfilled ↔
    e.applies check_74c4a0b62f43_44 i (words check_74c4a0b62f43_44 i) = .yes ∧
    e.fact check_74c4a0b62f43_44 i (words check_74c4a0b62f43_44 i) = .yes :=
  positive_iff check_74c4a0b62f43_44 e i
example : tests check_74c4a0b62f43_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第二十六条（节选）　本规定中下列用语的含义：（一）瓶装燃气，是指用钢制气瓶或者复合材料气瓶盛装的作为燃料使用的液化石油气，作为船舶、车辆动力或者工业生产使用的除外；（二）运输，是指从瓶装燃气充装站将充装完成的瓶装燃气运到瓶装燃气供应站或者便民服务点的行为；
按引导语核对前两项的归属
-/
def check_d280b65c46e7_26 : Rule :=
  ⟨"本规定中下列用语的含义", .member, "瓶装燃气，是指用钢制气瓶或者复合材料气瓶盛装的作为燃料使用的液化石油气，作为船舶、车辆动力或者工业生产使用的除外", "运输，是指从瓶装燃气充装站将充装完成的瓶装燃气运到瓶装燃气供应站或者便民服务点的行为"⟩
theorem rule_d280b65c46e7_26 (e : Evidence) (i : Position) :
    review check_d280b65c46e7_26 e i = .listed ↔
    e.applies check_d280b65c46e7_26 i (words check_d280b65c46e7_26 i) = .yes ∧
    e.fact check_d280b65c46e7_26 i (words check_d280b65c46e7_26 i) = .yes :=
  positive_iff check_d280b65c46e7_26 e i
example : tests check_d280b65c46e7_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第二十一条（节选）　电梯乘用人应当遵守电梯安全使用说明和安全注意事项的要求，服从电梯使用单位的管理，不得有下列行为:（一）倚靠电梯门或者在电梯轿厢内蹦跳、打闹、吸烟、使用明火；（二）采用扒、撬等非正常手段强行开启电梯层门、轿厢门；
按引导语核对前两项的归属
-/
def check_c08b5b96b71b_21 : Rule :=
  ⟨"电梯乘用人应当遵守电梯安全使用说明和安全注意事项的要求，服从电梯使用单位的管理，不得有下列行为", .member, "倚靠电梯门或者在电梯轿厢内蹦跳、打闹、吸烟、使用明火", "采用扒、撬等非正常手段强行开启电梯层门、轿厢门"⟩
theorem rule_c08b5b96b71b_21 (e : Evidence) (i : Position) :
    review check_c08b5b96b71b_21 e i = .listed ↔
    e.applies check_c08b5b96b71b_21 i (words check_c08b5b96b71b_21 i) = .yes ∧
    e.fact check_c08b5b96b71b_21 i (words check_c08b5b96b71b_21 i) = .yes :=
  positive_iff check_c08b5b96b71b_21 e i
example : tests check_c08b5b96b71b_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
