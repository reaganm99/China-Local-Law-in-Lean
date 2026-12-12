import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五条（节选）　制定地方性法规应当遵循下列原则：（一）依照法定的权限和程序，从国家整体利益出发，维护社会主义法制统一和尊严，不得同宪法、法律、行政法规和省地方性法规相抵触;（二）科学合理地规定公民、法人和其他组织的权利与义务，地方国家机关的权力与责任;（三）体现人民的意志，充分发扬社会主义民主，坚持立法公开，保障公民通过多种途径参与立法活动;（四）从实际出发，适应经济社会发展和全面深化改革的要求，突出本地特色;（五）地方性法规应当明确、具体，具有针对性和可执行性，对上位法已经明确规定的内容，一般不作重复性规定；（六）市人民代表大会及其常务委员会应当健全立法工作体制机制，负责立法工作的组织协调，发挥在立法工作中的主导作用。
逐项履行核对
-/
def check_d308f6e77b95_5 : Rule := ⟨.duty, "制定地方性法规应当遵循下列原则：", ["依照法定的权限和程序，从国家整体利益出发，维护社会主义法制统一和尊严，不得同宪法、法律、行政法规和省地方性法规相抵触", "科学合理地规定公民、法人和其他组织的权利与义务，地方国家机关的权力与责任", "体现人民的意志，充分发扬社会主义民主，坚持立法公开，保障公民通过多种途径参与立法活动", "从实际出发，适应经济社会发展和全面深化改革的要求，突出本地特色", "地方性法规应当明确、具体，具有针对性和可执行性，对上位法已经明确规定的内容，一般不作重复性规定", "市人民代表大会及其常务委员会应当健全立法工作体制机制，负责立法工作的组织协调，发挥在立法工作中的主导作用"]⟩
theorem rule_d308f6e77b95_5 (e : Evidence) (k : Nat) (s : String) (h : check_d308f6e77b95_5.items[k]? = some s) :
    (review check_d308f6e77b95_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d308f6e77b95_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d308f6e77b95_5 e k s h, applicable check_d308f6e77b95_5 e k s h⟩
example : probes check_d308f6e77b95_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十条（节选）　户外广告、牌匾设置不得有下列情形:（一）广告空白、残缺破损、污渍明显，损害市容市貌的；（二）有不良文化内容的；（三）图案、文字、灯光显示不全或损毁的；（四）妨碍他人生产经营或者影响居民生活的；（五）影响建筑物采光、通风、消防等正常功能的；（六）利用公共设施，占用公共场所、人行道、公共绿地的；（七）其他违反城市管理有关规定的。
逐项禁令核对
-/
def check_aa906319a45d_20 : Rule := ⟨.prohibition, "户外广告、牌匾设置不得有下列情形:", ["广告空白、残缺破损、污渍明显，损害市容市貌的", "有不良文化内容的", "图案、文字、灯光显示不全或损毁的", "妨碍他人生产经营或者影响居民生活的", "影响建筑物采光、通风、消防等正常功能的", "利用公共设施，占用公共场所、人行道、公共绿地的", "其他违反城市管理有关规定的"]⟩
theorem rule_aa906319a45d_20 (e : Evidence) (k : Nat) (s : String) (h : check_aa906319a45d_20.items[k]? = some s) :
    (review check_aa906319a45d_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aa906319a45d_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_aa906319a45d_20 e k s h, applicable check_aa906319a45d_20 e k s h⟩
example : probes check_aa906319a45d_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第八条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）在公共场所遵守公共礼仪，着装得体，不赤膊、不喧哗、不大声接打电话，使用电子设备不外放声音；（二）合理使用公共设施，不在公共座椅上躺卧；（三）等候服务依次排队，使用电梯先出后进，乘坐自动扶梯依次有序,上下楼梯靠右侧行走；（四）观看文艺演出、体育比赛，尊重演职人员、参赛选手，遵守场馆（地）秩序，服从现场管理；（五）开展广场舞等露天文体活动，合理使用场地、设施和音响器材，遵守社会生活噪声污染防治的规定，不干扰他人正常生活，在居民居住区内二十二时至次日六时不使用音响器材；（六）其他维护公共秩序的行为。
逐项履行核对
-/
def check_6158e2e1cca6_8 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列行为规范：", ["在公共场所遵守公共礼仪，着装得体，不赤膊、不喧哗、不大声接打电话，使用电子设备不外放声音", "合理使用公共设施，不在公共座椅上躺卧", "等候服务依次排队，使用电梯先出后进，乘坐自动扶梯依次有序,上下楼梯靠右侧行走", "观看文艺演出、体育比赛，尊重演职人员、参赛选手，遵守场馆（地）秩序，服从现场管理", "开展广场舞等露天文体活动，合理使用场地、设施和音响器材，遵守社会生活噪声污染防治的规定，不干扰他人正常生活，在居民居住区内二十二时至次日六时不使用音响器材", "其他维护公共秩序的行为"]⟩
theorem rule_6158e2e1cca6_8 (e : Evidence) (k : Nat) (s : String) (h : check_6158e2e1cca6_8.items[k]? = some s) :
    (review check_6158e2e1cca6_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6158e2e1cca6_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6158e2e1cca6_8 e k s h, applicable check_6158e2e1cca6_8 e k s h⟩
example : probes check_6158e2e1cca6_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第九条（节选）　公民应当维护市容和公共环境卫生，遵守下列行为规范：（一）维护市容整洁，不在树木、建筑物、构筑物、市政设施或者地面上乱喷涂、乱刻画、乱张贴；（二）维护公共环境，不违反规定排放油烟、露天烧烤食品，不在禁止吸烟场所吸烟；（三）维护公共卫生，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖、一次性餐具等废弃物，不高空抛物；（四）保护水体环境，不向河流、湖泊、水库等水体及其沿岸乱扔废弃物；（五）爱护花草树木，不践踏草坪、攀折花木；（六）爱护冰雕、雪雕等冰雪景观，不损坏、不攀爬、不踩踏；（七）爱护公共厕所设施，保持公共厕所卫生；（八）其他维护市容和公共环境卫生的行为。
逐项履行核对
-/
def check_6158e2e1cca6_9 : Rule := ⟨.duty, "公民应当维护市容和公共环境卫生，遵守下列行为规范：", ["维护市容整洁，不在树木、建筑物、构筑物、市政设施或者地面上乱喷涂、乱刻画、乱张贴", "维护公共环境，不违反规定排放油烟、露天烧烤食品，不在禁止吸烟场所吸烟", "维护公共卫生，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖、一次性餐具等废弃物，不高空抛物", "保护水体环境，不向河流、湖泊、水库等水体及其沿岸乱扔废弃物", "爱护花草树木，不践踏草坪、攀折花木", "爱护冰雕、雪雕等冰雪景观，不损坏、不攀爬、不踩踏", "爱护公共厕所设施，保持公共厕所卫生", "其他维护市容和公共环境卫生的行为"]⟩
theorem rule_6158e2e1cca6_9 (e : Evidence) (k : Nat) (s : String) (h : check_6158e2e1cca6_9.items[k]? = some s) :
    (review check_6158e2e1cca6_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6158e2e1cca6_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6158e2e1cca6_9 e k s h, applicable check_6158e2e1cca6_9 e k s h⟩
example : probes check_6158e2e1cca6_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第十一条（节选）　公民应当文明生活，遵守下列行为规范：（一）节约水、电、油、气等资源，按照规定分类投放垃圾；（二）在居住小区、居民庭院、楼道等共有区域内不违法搭建、圈占，不乱堆乱放物品；（三）在居民居住区内二十二时至次日六时，不进行房屋装修；（四）按照规定的种类及品种饲养宠物，携宠物出户应当采取必要安全措施，不干扰他人正常生活，不破坏公共环境卫生；（五）文明上网，不编造、发布、传播虚假、暴力、淫秽信息或者侵害他人合法权益的信息；（六）文明用餐，合理消费，不讲排场，不劝酒、不拼酒、不酗酒；（七）文明婚嫁，文明殡葬，文明祭奠；（八）传承优良家风，孝老爱亲，履行赡养、扶养、抚养义务，不虐待、不遗弃；（九）其他文明生活的行为。
逐项履行核对
-/
def check_6158e2e1cca6_11 : Rule := ⟨.duty, "公民应当文明生活，遵守下列行为规范：", ["节约水、电、油、气等资源，按照规定分类投放垃圾", "在居住小区、居民庭院、楼道等共有区域内不违法搭建、圈占，不乱堆乱放物品", "在居民居住区内二十二时至次日六时，不进行房屋装修", "按照规定的种类及品种饲养宠物，携宠物出户应当采取必要安全措施，不干扰他人正常生活，不破坏公共环境卫生", "文明上网，不编造、发布、传播虚假、暴力、淫秽信息或者侵害他人合法权益的信息", "文明用餐，合理消费，不讲排场，不劝酒、不拼酒、不酗酒", "文明婚嫁，文明殡葬，文明祭奠", "传承优良家风，孝老爱亲，履行赡养、扶养、抚养义务，不虐待、不遗弃", "其他文明生活的行为"]⟩
theorem rule_6158e2e1cca6_11 (e : Evidence) (k : Nat) (s : String) (h : check_6158e2e1cca6_11.items[k]? = some s) :
    (review check_6158e2e1cca6_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6158e2e1cca6_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6158e2e1cca6_11 e k s h, applicable check_6158e2e1cca6_11 e k s h⟩
example : probes check_6158e2e1cca6_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
