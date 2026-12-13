import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第十六条（节选）　在下列情况下使用注册登记园艺植物新品种的，可以不经注册登记人许可，不向其支付使用费，但不得侵犯品种注册登记人依照本条例享有的其他权益:（一）利用注册登记品种进行育种及其他科研活动；（二）农民自繁自用注册登记品种的繁殖材料。
按共同前提逐项核对前两项归属
-/
def check_d5fb545428a6_16 : Rule :=
  ⟨"在下列情况下使用注册登记园艺植物新品种的，可以不经注册登记人许可，不向其支付使用费，但不得侵犯品种注册登记人依照本条例享有的其他权益", .member, "利用注册登记品种进行育种及其他科研活动", "农民自繁自用注册登记品种的繁殖材料"⟩
theorem rule_d5fb545428a6_16 (e : Evidence) (i : Position) :
    review check_d5fb545428a6_16 e i = .listed ↔
    e.applies check_d5fb545428a6_16 i (words check_d5fb545428a6_16 i) = .yes ∧
    e.fact check_d5fb545428a6_16 i (words check_d5fb545428a6_16 i) = .yes :=
  positive_iff check_d5fb545428a6_16 e i
example : tests check_d5fb545428a6_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门对困境未成年人实施分类保障：（一）对孤儿纳入孤儿基本生活保障；对家庭困难的未成年人，符合最低生活保障条件的，纳入保障范围；对获得最低生活保障后生活仍有困难的未成年人，应当采取必要措施给予生活保障。（二）对无劳动能力、无生活来源、无法定抚养义务人或者其法定抚养义务人无履行义务能力的未成年人，符合条件的应当纳入特困人员救助供养范围。
按共同前提逐项核对前两项归属
-/
def check_56303d26da9f_34 : Rule :=
  ⟨"县级以上人民政府及其有关部门对困境未成年人实施分类保障", .member, "对孤儿纳入孤儿基本生活保障；对家庭困难的未成年人，符合最低生活保障条件的，纳入保障范围；对获得最低生活保障后生活仍有困难的未成年人，应当采取必要措施给予生活保障", "对无劳动能力、无生活来源、无法定抚养义务人或者其法定抚养义务人无履行义务能力的未成年人，符合条件的应当纳入特困人员救助供养范围"⟩
theorem rule_56303d26da9f_34 (e : Evidence) (i : Position) :
    review check_56303d26da9f_34 e i = .listed ↔
    e.applies check_56303d26da9f_34 i (words check_56303d26da9f_34 i) = .yes ∧
    e.fact check_56303d26da9f_34 i (words check_56303d26da9f_34 i) = .yes :=
  positive_iff check_56303d26da9f_34 e i
example : tests check_56303d26da9f_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十二条（节选）　除下列活动外，保护区核心保护区内禁止人为活动：（一）为保护保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；（二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
按共同前提逐项核对前两项归属
-/
def check_073a43434952_22 : Rule :=
  ⟨"除下列活动外，保护区核心保护区内禁止人为活动", .member, "为保护保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动", "原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造"⟩
theorem rule_073a43434952_22 (e : Evidence) (i : Position) :
    review check_073a43434952_22 e i = .listed ↔
    e.applies check_073a43434952_22 i (words check_073a43434952_22 i) = .yes ∧
    e.fact check_073a43434952_22 i (words check_073a43434952_22 i) = .yes :=
  positive_iff check_073a43434952_22 e i
example : tests check_073a43434952_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第三十二条（节选）　列入国家发布的消防行业特有工种或者国家消防职业标准的从业人员应当通过消防行业职业技能鉴定，方可上岗；下列人员中未列入的，应当经过专门培训机构培训，并经考试合格，方可上岗：（一）消防安全重点单位的消防安全管理人和专、兼职消防人员；（二）使用、生产、储存、经营、运输、销毁易燃易爆危险品单位的从业人员；
按共同前提逐项核对前两项归属
-/
def check_0495550ab552_32 : Rule :=
  ⟨"列入国家发布的消防行业特有工种或者国家消防职业标准的从业人员应当通过消防行业职业技能鉴定，方可上岗；下列人员中未列入的，应当经过专门培训机构培训，并经考试合格，方可上岗", .member, "消防安全重点单位的消防安全管理人和专、兼职消防人员", "使用、生产、储存、经营、运输、销毁易燃易爆危险品单位的从业人员"⟩
theorem rule_0495550ab552_32 (e : Evidence) (i : Position) :
    review check_0495550ab552_32 e i = .listed ↔
    e.applies check_0495550ab552_32 i (words check_0495550ab552_32 i) = .yes ∧
    e.fact check_0495550ab552_32 i (words check_0495550ab552_32 i) = .yes :=
  positive_iff check_0495550ab552_32 e i
example : tests check_0495550ab552_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第三十九条（节选）　消防救援机构应当按照国家规定承担下列事故、事件人员生命抢救工作：（一）危险化学品泄漏事故；（二）道路交通事故；
按共同前提逐项核对前两项归属
-/
def check_0495550ab552_39 : Rule :=
  ⟨"消防救援机构应当按照国家规定承担下列事故、事件人员生命抢救工作", .member, "危险化学品泄漏事故", "道路交通事故"⟩
theorem rule_0495550ab552_39 (e : Evidence) (i : Position) :
    review check_0495550ab552_39 e i = .listed ↔
    e.applies check_0495550ab552_39 i (words check_0495550ab552_39 i) = .yes ∧
    e.fact check_0495550ab552_39 i (words check_0495550ab552_39 i) = .yes :=
  positive_iff check_0495550ab552_39 e i
example : tests check_0495550ab552_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十六条（节选）　电信设施安全保护范围按照下列规定确定：（一）架空设施保护范围：城镇区内、外架空通信光（电）缆分别向两侧水平延伸0.75米、2米，并垂直于地面所形成的两平行面内的区域；（二）地面设施保护范围：室外通信设备及配套设备水平向外延伸1米，野外通信基站（机房、杆塔）水平向外延伸3米；
按共同前提逐项核对前两项归属
-/
def check_8c89f888c171_26 : Rule :=
  ⟨"电信设施安全保护范围按照下列规定确定", .member, "架空设施保护范围：城镇区内、外架空通信光（电）缆分别向两侧水平延伸0.75米、2米，并垂直于地面所形成的两平行面内的区域", "地面设施保护范围：室外通信设备及配套设备水平向外延伸1米，野外通信基站（机房、杆塔）水平向外延伸3米"⟩
theorem rule_8c89f888c171_26 (e : Evidence) (i : Position) :
    review check_8c89f888c171_26 e i = .listed ↔
    e.applies check_8c89f888c171_26 i (words check_8c89f888c171_26 i) = .yes ∧
    e.fact check_8c89f888c171_26 i (words check_8c89f888c171_26 i) = .yes :=
  positive_iff check_8c89f888c171_26 e i
example : tests check_8c89f888c171_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十四条（节选）　电力线路设施的保护范围：（一）架空电力线路：杆塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉，导线跨越航道的保护设施，巡（保）线站，巡视检修专用道路、船舶和桥梁、电气化铁路高压接触网、标志牌及其他有关辅助设施；（二）电力电缆线路：架空、地下、水底电力电缆和电缆联结装置，电缆管道（隧道、沟）、电缆桥、电缆井、盖板、人孔、标石、水线标志牌及其他有关辅助设施；
按共同前提逐项核对前两项归属
-/
def check_b5cedd6ce132_14 : Rule :=
  ⟨"电力线路设施的保护范围", .member, "架空电力线路：杆塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉，导线跨越航道的保护设施，巡（保）线站，巡视检修专用道路、船舶和桥梁、电气化铁路高压接触网、标志牌及其他有关辅助设施", "电力电缆线路：架空、地下、水底电力电缆和电缆联结装置，电缆管道（隧道、沟）、电缆桥、电缆井、盖板、人孔、标石、水线标志牌及其他有关辅助设施"⟩
theorem rule_b5cedd6ce132_14 (e : Evidence) (i : Position) :
    review check_b5cedd6ce132_14 e i = .listed ↔
    e.applies check_b5cedd6ce132_14 i (words check_b5cedd6ce132_14 i) = .yes ∧
    e.fact check_b5cedd6ce132_14 i (words check_b5cedd6ce132_14 i) = .yes :=
  positive_iff check_b5cedd6ce132_14 e i
example : tests check_b5cedd6ce132_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第二十一条（节选）　禁止任何单位和个人在架空电力线路保护区内从事下列可能危及电力线路及人员安全的行为：（一）堆放谷物、草料、垃圾、矿渣，易燃、易爆物；（二）烧窑、烧荒、开挖鱼塘、垂钓；
按共同前提逐项核对前两项归属
-/
def check_b5cedd6ce132_21 : Rule :=
  ⟨"禁止任何单位和个人在架空电力线路保护区内从事下列可能危及电力线路及人员安全的行为", .member, "堆放谷物、草料、垃圾、矿渣，易燃、易爆物", "烧窑、烧荒、开挖鱼塘、垂钓"⟩
theorem rule_b5cedd6ce132_21 (e : Evidence) (i : Position) :
    review check_b5cedd6ce132_21 e i = .listed ↔
    e.applies check_b5cedd6ce132_21 i (words check_b5cedd6ce132_21 i) = .yes ∧
    e.fact check_b5cedd6ce132_21 i (words check_b5cedd6ce132_21 i) = .yes :=
  positive_iff check_b5cedd6ce132_21 e i
example : tests check_b5cedd6ce132_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十八条（节选）　国家机关及其工作人员违反本条例，有下列情形之一的，由上级行政机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未制定、修订、报告备案突发事件应急预案的；（二）未组建应急救援队伍或者未按照有关要求组织开展应急培训、演练的；
按共同前提逐项核对前两项归属
-/
def check_52075afc5d6d_38 : Rule :=
  ⟨"国家机关及其工作人员违反本条例，有下列情形之一的，由上级行政机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未制定、修订、报告备案突发事件应急预案的", "未组建应急救援队伍或者未按照有关要求组织开展应急培训、演练的"⟩
theorem rule_52075afc5d6d_38 (e : Evidence) (i : Position) :
    review check_52075afc5d6d_38 e i = .listed ↔
    e.applies check_52075afc5d6d_38 i (words check_52075afc5d6d_38 i) = .yes ∧
    e.fact check_52075afc5d6d_38 i (words check_52075afc5d6d_38 i) = .yes :=
  positive_iff check_52075afc5d6d_38 e i
example : tests check_52075afc5d6d_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第八十五条（节选）　在限速60公里以上（不含60公里）道路，驾驶机动车超过规定时速未达10%的，处警告；超过规定时速10%以上未达20%的，处100元罚款；超过规定时速20%以上未达50%的，处200元罚款；超过规定时速50%以上的，按下列规定处罚：（一）在限速80公里以下道路，超过规定时速50%以上的，处500元罚款；驾驶客运机动车、中型以上载货汽车、危险化学品运输车超过规定时速50%以上的，处1000元罚款；（二）在限速100公里以下道路，超过规定时速50%以上的，处1000元罚款；驾驶客运机动车、中型以上载货汽车、危险化学品运输车超过规定时速50%以上的，处1500元罚款；
按共同前提逐项核对前两项归属
-/
def check_3448b42a8954_85 : Rule :=
  ⟨"在限速60公里以上（不含60公里）道路，驾驶机动车超过规定时速未达10%的，处警告；超过规定时速10%以上未达20%的，处100元罚款；超过规定时速20%以上未达50%的，处200元罚款；超过规定时速50%以上的，按下列规定处罚", .member, "在限速80公里以下道路，超过规定时速50%以上的，处500元罚款；驾驶客运机动车、中型以上载货汽车、危险化学品运输车超过规定时速50%以上的，处1000元罚款", "在限速100公里以下道路，超过规定时速50%以上的，处1000元罚款；驾驶客运机动车、中型以上载货汽车、危险化学品运输车超过规定时速50%以上的，处1500元罚款"⟩
theorem rule_3448b42a8954_85 (e : Evidence) (i : Position) :
    review check_3448b42a8954_85 e i = .listed ↔
    e.applies check_3448b42a8954_85 i (words check_3448b42a8954_85 i) = .yes ∧
    e.fact check_3448b42a8954_85 i (words check_3448b42a8954_85 i) = .yes :=
  positive_iff check_3448b42a8954_85 e i
example : tests check_3448b42a8954_85 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
