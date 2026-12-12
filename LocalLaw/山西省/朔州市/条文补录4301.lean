import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第十一条（节选）　申请养犬登记的单位，应当符合下列条件：（一）能够独立承担法律责任;（二）有犬笼、犬舍和围墙等圈养设施；（三）有看管犬只的专门人员；（四）有健全的养犬安全管理制度；（五）养犬场所设在远离公共场所和居民聚居区;（六）法律法规规定的其他条件。
逐项履行核对
-/
def check_764cad82d8c7_11 : Rule := ⟨.duty, "申请养犬登记的单位，应当符合下列条件：", ["能够独立承担法律责任", "有犬笼、犬舍和围墙等圈养设施", "有看管犬只的专门人员", "有健全的养犬安全管理制度", "养犬场所设在远离公共场所和居民聚居区", "法律法规规定的其他条件"]⟩
theorem rule_764cad82d8c7_11 (e : Evidence) (k : Nat) (s : String) (h : check_764cad82d8c7_11.items[k]? = some s) :
    (review check_764cad82d8c7_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_764cad82d8c7_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_764cad82d8c7_11 e k s h, applicable check_764cad82d8c7_11 e k s h⟩
example : probes check_764cad82d8c7_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第十二条（节选）　申请养犬登记的个人，应当符合下列条件：（一）有完全民事行为能力;（二）有固定住所并独户居住。
逐项履行核对
-/
def check_764cad82d8c7_12 : Rule := ⟨.duty, "申请养犬登记的个人，应当符合下列条件：", ["有完全民事行为能力", "有固定住所并独户居住"]⟩
theorem rule_764cad82d8c7_12 (e : Evidence) (k : Nat) (s : String) (h : check_764cad82d8c7_12.items[k]? = some s) :
    (review check_764cad82d8c7_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_764cad82d8c7_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_764cad82d8c7_12 e k s h, applicable check_764cad82d8c7_12 e k s h⟩
example : probes check_764cad82d8c7_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第二十一条（节选）　运输煤炭、煤矸石、粉煤灰、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取下列扬尘污染防治措施：（一）运输车辆应当采取密闭、苫盖或者其他措施，防止沿途遗撒、飘散，运输途中不得随意倾倒，堆放；（二）运输车辆冲洗干净后方可驶出作业场所；（三）运输车辆应当按照规定时间、路线行驶。
逐项履行核对
-/
def check_3aa44e4adc25_21 : Rule := ⟨.duty, "运输煤炭、煤矸石、粉煤灰、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取下列扬尘污染防治措施：", ["运输车辆应当采取密闭、苫盖或者其他措施，防止沿途遗撒、飘散，运输途中不得随意倾倒，堆放", "运输车辆冲洗干净后方可驶出作业场所", "运输车辆应当按照规定时间、路线行驶"]⟩
theorem rule_3aa44e4adc25_21 (e : Evidence) (k : Nat) (s : String) (h : check_3aa44e4adc25_21.items[k]? = some s) :
    (review check_3aa44e4adc25_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3aa44e4adc25_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3aa44e4adc25_21 e k s h, applicable check_3aa44e4adc25_21 e k s h⟩
example : probes check_3aa44e4adc25_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第六条（节选）　湿地公园管理机构负责湿地公园日常保护管理工作，依法履行下列职责：（一）宣传和贯彻湿地公园的有关法律法规和政策，组织开展湿地保护宣传教育；（二）组织编制、实施湿地公园总体规划，保护和合理利用资源，实施湿地功能建设;（三）法律、法规规定的其它职责。
逐项分工核对
-/
def check_e0fcf0415bfe_6 : Rule := ⟨.responsibility, "湿地公园管理机构负责湿地公园日常保护管理工作，依法履行下列职责：", ["宣传和贯彻湿地公园的有关法律法规和政策，组织开展湿地保护宣传教育", "组织编制、实施湿地公园总体规划，保护和合理利用资源，实施湿地功能建设", "法律、法规规定的其它职责"]⟩
theorem rule_e0fcf0415bfe_6 (e : Evidence) (k : Nat) (s : String) (h : check_e0fcf0415bfe_6.items[k]? = some s) :
    (review check_e0fcf0415bfe_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e0fcf0415bfe_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_e0fcf0415bfe_6 e k s h, applicable check_e0fcf0415bfe_6 e k s h⟩
example : probes check_e0fcf0415bfe_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十五条（节选）　禁止在长城及古堡上从事下列活动：（一）取土、取砖（石）、开沟、挖渠、修建坟墓；（二）种植、养殖、放牧；（三）探矿、采矿、采石、采砂；（四）刻划、涂污或者擅自攀爬、踩踏；（五）依托长城及古堡建造建筑物、构筑物；（六）架设、安装与长城及古堡保护无关的设施、设备；（七）驾驶交通工具或者利用交通工具等跨越长城及古堡；（八）排放污水、倾倒固体废弃物；（九）展示可能损坏长城及古堡的器具；（十）有组织地在未辟为参观游览区的长城及古堡举行活动；（十一）法律、法规禁止从事的其他活动。
逐项禁令核对
-/
def check_daef48505913_15 : Rule := ⟨.prohibition, "禁止在长城及古堡上从事下列活动：", ["取土、取砖（石）、开沟、挖渠、修建坟墓", "种植、养殖、放牧", "探矿、采矿、采石、采砂", "刻划、涂污或者擅自攀爬、踩踏", "依托长城及古堡建造建筑物、构筑物", "架设、安装与长城及古堡保护无关的设施、设备", "驾驶交通工具或者利用交通工具等跨越长城及古堡", "排放污水、倾倒固体废弃物", "展示可能损坏长城及古堡的器具", "有组织地在未辟为参观游览区的长城及古堡举行活动", "法律、法规禁止从事的其他活动"]⟩
theorem rule_daef48505913_15 (e : Evidence) (k : Nat) (s : String) (h : check_daef48505913_15.items[k]? = some s) :
    (review check_daef48505913_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_daef48505913_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_daef48505913_15 e k s h, applicable check_daef48505913_15 e k s h⟩
example : probes check_daef48505913_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
