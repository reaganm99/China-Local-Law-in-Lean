import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第九条（节选）　城管行政执法部门履行下列职责:（一）查处养犬影响市容环境卫生的行为;（二）收缴占道售犬设施;（三）其他依法应当履行的职责。
逐项分工核对
-/
def check_fe3a14d16910_9 : Rule := ⟨.responsibility, "城管行政执法部门履行下列职责:", ["查处养犬影响市容环境卫生的行为", "收缴占道售犬设施", "其他依法应当履行的职责"]⟩
theorem rule_fe3a14d16910_9 (e : Evidence) (k : Nat) (s : String) (h : check_fe3a14d16910_9.items[k]? = some s) :
    (review check_fe3a14d16910_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fe3a14d16910_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_fe3a14d16910_9 e k s h, applicable check_fe3a14d16910_9 e k s h⟩
example : probes check_fe3a14d16910_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第六条（节选）　人社部门履行下列劳动保障监察职责：（一）宣传劳动保障法律、法规和规章，督促用人单位贯彻执行；（二）检查用人单位遵守劳动保障法律、法规和规章的情况；（三）受理对违反劳动保障法律、法规或者规章行为的举报、投诉；（四）依法纠正和查处违反劳动保障法律、法规和规章的行为；（五）建立用人单位劳动保障诚信档案及劳动保障诚信等级评价制度；（六）法律、法规和规章规定的其他职责。
逐项分工核对
-/
def check_0827004afcca_6 : Rule := ⟨.responsibility, "人社部门履行下列劳动保障监察职责：", ["宣传劳动保障法律、法规和规章，督促用人单位贯彻执行", "检查用人单位遵守劳动保障法律、法规和规章的情况", "受理对违反劳动保障法律、法规或者规章行为的举报、投诉", "依法纠正和查处违反劳动保障法律、法规和规章的行为", "建立用人单位劳动保障诚信档案及劳动保障诚信等级评价制度", "法律、法规和规章规定的其他职责"]⟩
theorem rule_0827004afcca_6 (e : Evidence) (k : Nat) (s : String) (h : check_0827004afcca_6.items[k]? = some s) :
    (review check_0827004afcca_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0827004afcca_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_0827004afcca_6 e k s h, applicable check_0827004afcca_6 e k s h⟩
example : probes check_0827004afcca_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十六条（节选）　历史城区更新应当符合保护规划的要求，严格控制建设强度，确保公共利益优先，实施下列保护措施：（一）合理确定历史城区用地构成,不得增加除绿地等公共开放空间以外的用地；（二）控制历史城区人口数量，保护和改善城区居民居住环境；（三）减小建筑密度、控制建筑容量和建筑高度；（四）建设和改善公共服务配套设施、市政基础设施和交通设施。
逐项履行核对
-/
def check_826390397154_36 : Rule := ⟨.duty, "历史城区更新应当符合保护规划的要求，严格控制建设强度，确保公共利益优先，实施下列保护措施：", ["合理确定历史城区用地构成,不得增加除绿地等公共开放空间以外的用地", "控制历史城区人口数量，保护和改善城区居民居住环境", "减小建筑密度、控制建筑容量和建筑高度", "建设和改善公共服务配套设施、市政基础设施和交通设施"]⟩
theorem rule_826390397154_36 (e : Evidence) (k : Nat) (s : String) (h : check_826390397154_36.items[k]? = some s) :
    (review check_826390397154_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_826390397154_36 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_826390397154_36 e k s h, applicable check_826390397154_36 e k s h⟩
example : probes check_826390397154_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第九条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）在公共场所遵守公共礼仪，着装得体，不赤膊、不喧哗、不大声接打电话，使用电子设备不外放声音；（二）合理使用公共设施，不在公共座椅上躺卧；（三）等候服务依次排队，使用电梯先出后进，乘坐自动扶梯依次有序,上下楼梯靠右侧行走；（四）观看文艺演出、体育比赛，尊重演职人员、参赛选手，遵守场馆（地）秩序，服从现场管理；（五）开展广场舞等露天文体活动，合理使用场地、设施和音响器材，遵守社会生活噪声污染防治的规定，不干扰他人正常生活，在居民居住区内二十二时至次日六时不使用音响器材；（六）其他维护公共秩序的行为。
逐项履行核对
-/
def check_0f638236db51_9 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列行为规范：", ["在公共场所遵守公共礼仪，着装得体，不赤膊、不喧哗、不大声接打电话，使用电子设备不外放声音", "合理使用公共设施，不在公共座椅上躺卧", "等候服务依次排队，使用电梯先出后进，乘坐自动扶梯依次有序,上下楼梯靠右侧行走", "观看文艺演出、体育比赛，尊重演职人员、参赛选手，遵守场馆（地）秩序，服从现场管理", "开展广场舞等露天文体活动，合理使用场地、设施和音响器材，遵守社会生活噪声污染防治的规定，不干扰他人正常生活，在居民居住区内二十二时至次日六时不使用音响器材", "其他维护公共秩序的行为"]⟩
theorem rule_0f638236db51_9 (e : Evidence) (k : Nat) (s : String) (h : check_0f638236db51_9.items[k]? = some s) :
    (review check_0f638236db51_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f638236db51_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f638236db51_9 e k s h, applicable check_0f638236db51_9 e k s h⟩
example : probes check_0f638236db51_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十条（节选）　公民应当维护市容和公共环境卫生，遵守下列行为规范：（一）维护市容整洁，按照规定及时清扫冰雪，不在树木、建筑物、构筑物、市政设施或者地面上乱喷涂、乱刻画、乱张贴；（二）维护公共环境，不违反规定排放油烟、露天烧烤食品，不在禁止吸烟场所吸烟；（三）维护公共卫生，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖、一次性餐具等废弃物，不从高空抛撒废弃物；（四）保护水体环境，不向河流、湖泊、水库等水体及其沿岸乱扔废弃物；（五）爱护花草树木，不践踏草坪、攀折花木；（六）爱护冰雕、雪雕等冰雪景观，不损坏、不攀爬、不踩踏；（七）爱护公共厕所设施，保持公共厕所卫生；（八）其他维护市容和公共环境卫生的行为。
逐项履行核对
-/
def check_0f638236db51_10 : Rule := ⟨.duty, "公民应当维护市容和公共环境卫生，遵守下列行为规范：", ["维护市容整洁，按照规定及时清扫冰雪，不在树木、建筑物、构筑物、市政设施或者地面上乱喷涂、乱刻画、乱张贴", "维护公共环境，不违反规定排放油烟、露天烧烤食品，不在禁止吸烟场所吸烟", "维护公共卫生，不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖、一次性餐具等废弃物，不从高空抛撒废弃物", "保护水体环境，不向河流、湖泊、水库等水体及其沿岸乱扔废弃物", "爱护花草树木，不践踏草坪、攀折花木", "爱护冰雕、雪雕等冰雪景观，不损坏、不攀爬、不踩踏", "爱护公共厕所设施，保持公共厕所卫生", "其他维护市容和公共环境卫生的行为"]⟩
theorem rule_0f638236db51_10 (e : Evidence) (k : Nat) (s : String) (h : check_0f638236db51_10.items[k]? = some s) :
    (review check_0f638236db51_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f638236db51_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f638236db51_10 e k s h, applicable check_0f638236db51_10 e k s h⟩
example : probes check_0f638236db51_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十二条（节选）　公民应当文明生活，遵守下列行为规范：（一）节约水、电、油、气等资源，按照规定分类投放垃圾；（二）在居住小区、居民庭院、楼道等共有区域内不违法搭建、圈占，不乱堆乱放物品；（三）在居民居住区内二十一时至次日七时，不进行房屋装修；（四）按照规定的种类及品种饲养宠物，携宠物出户应当采取必要安全措施，不干扰他人正常生活，不破坏公共环境卫生；（五）文明上网，不编造、发布、传播虚假、暴力、淫秽信息或者侵害他人合法权益的信息；（六）文明用餐，合理消费，不讲排场，不劝酒、不拼酒、不酗酒；（七）文明婚嫁，文明殡葬，文明祭奠；（八）传承优良家风，孝老爱亲，履行赡养、扶养、抚养义务，不虐待、不遗弃；（九）其他文明生活的行为。
逐项履行核对
-/
def check_0f638236db51_12 : Rule := ⟨.duty, "公民应当文明生活，遵守下列行为规范：", ["节约水、电、油、气等资源，按照规定分类投放垃圾", "在居住小区、居民庭院、楼道等共有区域内不违法搭建、圈占，不乱堆乱放物品", "在居民居住区内二十一时至次日七时，不进行房屋装修", "按照规定的种类及品种饲养宠物，携宠物出户应当采取必要安全措施，不干扰他人正常生活，不破坏公共环境卫生", "文明上网，不编造、发布、传播虚假、暴力、淫秽信息或者侵害他人合法权益的信息", "文明用餐，合理消费，不讲排场，不劝酒、不拼酒、不酗酒", "文明婚嫁，文明殡葬，文明祭奠", "传承优良家风，孝老爱亲，履行赡养、扶养、抚养义务，不虐待、不遗弃", "其他文明生活的行为"]⟩
theorem rule_0f638236db51_12 (e : Evidence) (k : Nat) (s : String) (h : check_0f638236db51_12.items[k]? = some s) :
    (review check_0f638236db51_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f638236db51_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f638236db51_12 e k s h, applicable check_0f638236db51_12 e k s h⟩
example : probes check_0f638236db51_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十六条（节选）　任何单位和个人不得有下列行为:（一）恢复或者建立宗族墓地;（二）返迁或者重建已迁移、平毁的坟墓;（三）将骨灰装棺埋葬。
逐项禁令核对
-/
def check_1b7ca53c8619_26 : Rule := ⟨.prohibition, "任何单位和个人不得有下列行为:", ["恢复或者建立宗族墓地", "返迁或者重建已迁移、平毁的坟墓", "将骨灰装棺埋葬"]⟩
theorem rule_1b7ca53c8619_26 (e : Evidence) (k : Nat) (s : String) (h : check_1b7ca53c8619_26.items[k]? = some s) :
    (review check_1b7ca53c8619_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b7ca53c8619_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1b7ca53c8619_26 e k s h, applicable check_1b7ca53c8619_26 e k s h⟩
example : probes check_1b7ca53c8619_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
