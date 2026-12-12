import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第十六条（节选）　施工单位重点承担下列海绵城市建设工程质量责任：（一）按照设计图施工，不得擅自去除、降低或者削减相关海绵设施的具体功能、标准和内容；（二）确保工程所需建筑材料、建筑构配件和设备采购质量，并按程序进行检验和抽样送检；（三）做好海绵设施中隐蔽工程的质量检查和记录，并在工程隐蔽前通知工程质量检测单位进行检测。
逐项分工核对
-/
def check_b3a2da714978_16 : Rule := ⟨.responsibility, "施工单位重点承担下列海绵城市建设工程质量责任：", ["按照设计图施工，不得擅自去除、降低或者削减相关海绵设施的具体功能、标准和内容", "确保工程所需建筑材料、建筑构配件和设备采购质量，并按程序进行检验和抽样送检", "做好海绵设施中隐蔽工程的质量检查和记录，并在工程隐蔽前通知工程质量检测单位进行检测"]⟩
theorem rule_b3a2da714978_16 (e : Evidence) (k : Nat) (s : String) (h : check_b3a2da714978_16.items[k]? = some s) :
    (review check_b3a2da714978_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b3a2da714978_16 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b3a2da714978_16 e k s h, applicable check_b3a2da714978_16 e k s h⟩
example : probes check_b3a2da714978_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第十七条（节选）　监理单位重点承担下列海绵城市建设工程质量责任：（一）对施工过程中出现的质量缺陷和质量隐患，应当及时向建设单位报告，并督促整改；（二）加强对工程原材料的见证取样检测，保证进场原材料先检后用，对检测不合格的原材料应当进行退场处理；（三）加强对海绵设施隐蔽工程施工的监理工作，确保按图施工。
逐项分工核对
-/
def check_b3a2da714978_17 : Rule := ⟨.responsibility, "监理单位重点承担下列海绵城市建设工程质量责任：", ["对施工过程中出现的质量缺陷和质量隐患，应当及时向建设单位报告，并督促整改", "加强对工程原材料的见证取样检测，保证进场原材料先检后用，对检测不合格的原材料应当进行退场处理", "加强对海绵设施隐蔽工程施工的监理工作，确保按图施工"]⟩
theorem rule_b3a2da714978_17 (e : Evidence) (k : Nat) (s : String) (h : check_b3a2da714978_17.items[k]? = some s) :
    (review check_b3a2da714978_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b3a2da714978_17 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b3a2da714978_17 e k s h, applicable check_b3a2da714978_17 e k s h⟩
example : probes check_b3a2da714978_17 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十二条（节选）　传承人享有下列权利：（一）传授、展示技艺；（二）开展讲学、文艺创作和学术研究等活动；（三）提出非物质文化遗产保护的意见、建议；（四）申请市、县（区）人民政府有关部门对传承活动给予支持；（五）获得市、县（区）人民政府给予的补助和奖励；（六）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_db93bfc20414_12 : Rule := ⟨.right, "传承人享有下列权利：", ["传授、展示技艺", "开展讲学、文艺创作和学术研究等活动", "提出非物质文化遗产保护的意见、建议", "申请市、县（区）人民政府有关部门对传承活动给予支持", "获得市、县（区）人民政府给予的补助和奖励", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_db93bfc20414_12 (e : Evidence) (k : Nat) (s : String) (h : check_db93bfc20414_12.items[k]? = some s) :
    (review check_db93bfc20414_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_db93bfc20414_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_db93bfc20414_12 e k s h, applicable check_db93bfc20414_12 e k s h⟩
example : probes check_db93bfc20414_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
