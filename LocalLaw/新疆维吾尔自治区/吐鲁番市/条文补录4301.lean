import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十三条（节选）　从事生活垃圾清扫、收集、运输的企业，不得实施下列行为：（一）任意倾倒、抛洒或者堆放生活垃圾;（二）在运输过程中沿途丢弃、遗撒生活垃圾;（三）法律、法规规定的其他损害公共环境卫生的行为。
逐项禁令核对
-/
def check_e4f296a0cd49_13 : Rule := ⟨.prohibition, "从事生活垃圾清扫、收集、运输的企业，不得实施下列行为：", ["任意倾倒、抛洒或者堆放生活垃圾", "在运输过程中沿途丢弃、遗撒生活垃圾", "法律、法规规定的其他损害公共环境卫生的行为"]⟩
theorem rule_e4f296a0cd49_13 (e : Evidence) (k : Nat) (s : String) (h : check_e4f296a0cd49_13.items[k]? = some s) :
    (review check_e4f296a0cd49_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e4f296a0cd49_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e4f296a0cd49_13 e k s h, applicable check_e4f296a0cd49_13 e k s h⟩
example : probes check_e4f296a0cd49_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第七条（节选）　市、区（县）气象主管机构应当为重点区域内的相关单位做好下列服务工作：（一）指导制定大风灾害应急预案，开展大风灾害防御科普宣传和专业人员培训；（二）为其获取大风预警和大风灾害预警信号提供便利。
逐项履行核对
-/
def check_afc1b4cfc2f7_7 : Rule := ⟨.duty, "市、区（县）气象主管机构应当为重点区域内的相关单位做好下列服务工作：", ["指导制定大风灾害应急预案，开展大风灾害防御科普宣传和专业人员培训", "为其获取大风预警和大风灾害预警信号提供便利"]⟩
theorem rule_afc1b4cfc2f7_7 (e : Evidence) (k : Nat) (s : String) (h : check_afc1b4cfc2f7_7.items[k]? = some s) :
    (review check_afc1b4cfc2f7_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_afc1b4cfc2f7_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_afc1b4cfc2f7_7 e k s h, applicable check_afc1b4cfc2f7_7 e k s h⟩
example : probes check_afc1b4cfc2f7_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十二条（节选）　公民应当遵守下列交通文明行为规范：（一）规范使用灯光和喇叭;（二）在拥堵路段互相礼让，依次有序通行;（三）车辆行经人行横道时应当主动减速行驶，礼让、避让行人;（四）主动让行警车、消防车、救护车、工程抢险车和其他有紧急情况的车辆;（五）有序停放车辆;（六）摩托车、电动车应当在规定道路上行驶，按规定停车和载人载物，驾乘人员在车辆行驶中应当佩戴安全头盔，驾驶人员不接打电话；（七）行人通过路口或者横过道路时，应当走人行横道或者过街设施,通过有交通信号灯的人行横道时，应当按照交通信号灯指示通行,不得跨越道路隔离设施;（八）法律、法规规定的其他行为。
逐项履行核对
-/
def check_830dcdfbbb1d_12 : Rule := ⟨.duty, "公民应当遵守下列交通文明行为规范：", ["规范使用灯光和喇叭", "在拥堵路段互相礼让，依次有序通行", "车辆行经人行横道时应当主动减速行驶，礼让、避让行人", "主动让行警车、消防车、救护车、工程抢险车和其他有紧急情况的车辆", "有序停放车辆", "摩托车、电动车应当在规定道路上行驶，按规定停车和载人载物，驾乘人员在车辆行驶中应当佩戴安全头盔，驾驶人员不接打电话", "行人通过路口或者横过道路时，应当走人行横道或者过街设施,通过有交通信号灯的人行横道时，应当按照交通信号灯指示通行,不得跨越道路隔离设施", "法律、法规规定的其他行为"]⟩
theorem rule_830dcdfbbb1d_12 (e : Evidence) (k : Nat) (s : String) (h : check_830dcdfbbb1d_12.items[k]? = some s) :
    (review check_830dcdfbbb1d_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_830dcdfbbb1d_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_830dcdfbbb1d_12 e k s h, applicable check_830dcdfbbb1d_12 e k s h⟩
example : probes check_830dcdfbbb1d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十三条（节选）　公民应当遵守下列社区公共文明行为规范：（一）团结和睦、邻里互助、尊老爱幼、扶弱助残；（二）维护社区公共环境，按规定分类投放垃圾；（三）在指定区域为电动车充电;（四）装修房屋应当及时清理建筑垃圾，不得干扰他人正常生活;（五）不得占用公共区域、消防通道，停放车辆、堆放私人物品。
逐项履行核对
-/
def check_830dcdfbbb1d_13 : Rule := ⟨.duty, "公民应当遵守下列社区公共文明行为规范：", ["团结和睦、邻里互助、尊老爱幼、扶弱助残", "维护社区公共环境，按规定分类投放垃圾", "在指定区域为电动车充电", "装修房屋应当及时清理建筑垃圾，不得干扰他人正常生活", "不得占用公共区域、消防通道，停放车辆、堆放私人物品"]⟩
theorem rule_830dcdfbbb1d_13 (e : Evidence) (k : Nat) (s : String) (h : check_830dcdfbbb1d_13.items[k]? = some s) :
    (review check_830dcdfbbb1d_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_830dcdfbbb1d_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_830dcdfbbb1d_13 e k s h, applicable check_830dcdfbbb1d_13 e k s h⟩
example : probes check_830dcdfbbb1d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十六条（节选）　学校应当遵守下列规范：（一）坚持立德树人,加强中华优秀传统文化教育,培育优良校风、教风、学风;（二）加强师德师风建设,规范教育教学行为,禁止侮辱、谩骂、殴打、体罚学生;（三）加强学生孝亲尊师、礼仪礼节、心理健康、爱护公物等文明行为教育;（四）净化、绿化、美化校园环境，完善校园文化设施，建设文明校园;（五）加强法治宣传教育，防止校园欺凌，建设安全校园。
逐项履行核对
-/
def check_830dcdfbbb1d_16 : Rule := ⟨.duty, "学校应当遵守下列规范：", ["坚持立德树人,加强中华优秀传统文化教育,培育优良校风、教风、学风", "加强师德师风建设,规范教育教学行为,禁止侮辱、谩骂、殴打、体罚学生", "加强学生孝亲尊师、礼仪礼节、心理健康、爱护公物等文明行为教育", "净化、绿化、美化校园环境，完善校园文化设施，建设文明校园", "加强法治宣传教育，防止校园欺凌，建设安全校园"]⟩
theorem rule_830dcdfbbb1d_16 (e : Evidence) (k : Nat) (s : String) (h : check_830dcdfbbb1d_16.items[k]? = some s) :
    (review check_830dcdfbbb1d_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_830dcdfbbb1d_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_830dcdfbbb1d_16 e k s h, applicable check_830dcdfbbb1d_16 e k s h⟩
example : probes check_830dcdfbbb1d_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
