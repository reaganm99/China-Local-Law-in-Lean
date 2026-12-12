import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十条（节选）　在人民调解活动中，当事人享有下列权利：（一）可以委托代理人参加调解；（二）自主决定接受、不接受或者终止调解；（三）要求有关人民调解员回避；（四）表达真实意愿，提出合理要求，不受压制强迫；（五）自愿达成调解协议。
逐项权利核对
-/
def check_619a5241e8c3_20 : Rule := ⟨.right, "在人民调解活动中，当事人享有下列权利：", ["可以委托代理人参加调解", "自主决定接受、不接受或者终止调解", "要求有关人民调解员回避", "表达真实意愿，提出合理要求，不受压制强迫", "自愿达成调解协议"]⟩
theorem rule_619a5241e8c3_20 (e : Evidence) (k : Nat) (s : String) (h : check_619a5241e8c3_20.items[k]? = some s) :
    (review check_619a5241e8c3_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_619a5241e8c3_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_619a5241e8c3_20 e k s h, applicable check_619a5241e8c3_20 e k s h⟩
example : probes check_619a5241e8c3_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第十条（节选）　县级以上人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：（一）给予适当的资金支持；（二）在不改变用地性质、不减少停车泊位的前提下，可以按照公共停车场总建筑面积百分之三十的比例配套建设附属商业设施，并按照国家规定办理相关手续；（三）建设项目同步配套建设地下停车场的，地下停车场面积不计入容积率；（四）利用存量建设用地建设的，涉及划拨建设用地使用权出让、出租或者转让的，在原土地用途符合规划相关标准的前提下，可以不改变土地用途，允许补缴土地出让金、租金，办理协议出让或者出租手续。
逐项权限核对
-/
def check_c803c10c221d_10 : Rule := ⟨.option, "县级以上人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：", ["给予适当的资金支持", "在不改变用地性质、不减少停车泊位的前提下，可以按照公共停车场总建筑面积百分之三十的比例配套建设附属商业设施，并按照国家规定办理相关手续", "建设项目同步配套建设地下停车场的，地下停车场面积不计入容积率", "利用存量建设用地建设的，涉及划拨建设用地使用权出让、出租或者转让的，在原土地用途符合规划相关标准的前提下，可以不改变土地用途，允许补缴土地出让金、租金，办理协议出让或者出租手续"]⟩
theorem rule_c803c10c221d_10 (e : Evidence) (k : Nat) (s : String) (h : check_c803c10c221d_10.items[k]? = some s) :
    (review check_c803c10c221d_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c803c10c221d_10 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_c803c10c221d_10 e k s h, applicable check_c803c10c221d_10 e k s h⟩
example : probes check_c803c10c221d_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第六条（节选）　县级以上人民政府应当履行下列职责：（一）将消防工作纳入国民经济和社会发展规划，消防规划纳入国土空间总体规划，消防安全责任制纳入目标考核管理；（二）将消防工作所需经费列入本级财政预算，保障消防工作与经济社会发展相适应；（三）建立消防工作联席会议制度，定期研究解决消防重大问题；（四）建立应急反应和处置机制，组织制定应急预案；（五）建立消防救援队、专职消防队，加强灭火救援力量建设;（六）组织开展消防安全监督检查和专项治理;（七）组织开展经常性的消防宣传教育，提高公民消防安全意识。
逐项履行核对
-/
def check_cf892b4be120_6 : Rule := ⟨.duty, "县级以上人民政府应当履行下列职责：", ["将消防工作纳入国民经济和社会发展规划，消防规划纳入国土空间总体规划，消防安全责任制纳入目标考核管理", "将消防工作所需经费列入本级财政预算，保障消防工作与经济社会发展相适应", "建立消防工作联席会议制度，定期研究解决消防重大问题", "建立应急反应和处置机制，组织制定应急预案", "建立消防救援队、专职消防队，加强灭火救援力量建设", "组织开展消防安全监督检查和专项治理", "组织开展经常性的消防宣传教育，提高公民消防安全意识"]⟩
theorem rule_cf892b4be120_6 (e : Evidence) (k : Nat) (s : String) (h : check_cf892b4be120_6.items[k]? = some s) :
    (review check_cf892b4be120_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cf892b4be120_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cf892b4be120_6 e k s h, applicable check_cf892b4be120_6 e k s h⟩
example : probes check_cf892b4be120_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十七条（节选）　社区服务管理机构应当根据社区服务管理的需要，设立集中办事服务窗口，办理下列事项：（一）提供公共服务和社会综合管理事务的服务管理事项；（二）协助政府职能部门和政府职能部门委托的服务管理事项；（三）政府职能部门在社区开展的有关行政管理事项；（四）社区居民需要、可以集中办理的其他服务事项。
逐项履行核对
-/
def check_9eca3a134421_27 : Rule := ⟨.duty, "社区服务管理机构应当根据社区服务管理的需要，设立集中办事服务窗口，办理下列事项：", ["提供公共服务和社会综合管理事务的服务管理事项", "协助政府职能部门和政府职能部门委托的服务管理事项", "政府职能部门在社区开展的有关行政管理事项", "社区居民需要、可以集中办理的其他服务事项"]⟩
theorem rule_9eca3a134421_27 (e : Evidence) (k : Nat) (s : String) (h : check_9eca3a134421_27.items[k]? = some s) :
    (review check_9eca3a134421_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9eca3a134421_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9eca3a134421_27 e k s h, applicable check_9eca3a134421_27 e k s h⟩
example : probes check_9eca3a134421_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第九条（节选）　任何单位和个人不得有下列行为：（一）承建违法建设项目;（二）为违法建设提供水、电接驳;（三）利用违法建（构）筑物开展租赁活动。
逐项禁令核对
-/
def check_00a22f5ba829_9 : Rule := ⟨.prohibition, "任何单位和个人不得有下列行为：", ["承建违法建设项目", "为违法建设提供水、电接驳", "利用违法建（构）筑物开展租赁活动"]⟩
theorem rule_00a22f5ba829_9 (e : Evidence) (k : Nat) (s : String) (h : check_00a22f5ba829_9.items[k]? = some s) :
    (review check_00a22f5ba829_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_00a22f5ba829_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_00a22f5ba829_9 e k s h, applicable check_00a22f5ba829_9 e k s h⟩
example : probes check_00a22f5ba829_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十五条（节选）　管委会应当采取下列措施为企业提供公正透明、优质高效、规范便捷的服务：（一）制定统一的管理服务规范或者标准，依法公开政务服务信息；（二）设立政务服务集中办理场所和网上办事大厅，实行一表申报、一口受理、并联审批、限时办结、统一送达文书等制度；（三）加强电子政务建设，建立信息资源共享平台、企业信用信息系统及其相关配套制度；（四）保障和服务企业的其他措施。
逐项履行核对
-/
def check_61a23c41406f_25 : Rule := ⟨.duty, "管委会应当采取下列措施为企业提供公正透明、优质高效、规范便捷的服务：", ["制定统一的管理服务规范或者标准，依法公开政务服务信息", "设立政务服务集中办理场所和网上办事大厅，实行一表申报、一口受理、并联审批、限时办结、统一送达文书等制度", "加强电子政务建设，建立信息资源共享平台、企业信用信息系统及其相关配套制度", "保障和服务企业的其他措施"]⟩
theorem rule_61a23c41406f_25 (e : Evidence) (k : Nat) (s : String) (h : check_61a23c41406f_25.items[k]? = some s) :
    (review check_61a23c41406f_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_61a23c41406f_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_61a23c41406f_25 e k s h, applicable check_61a23c41406f_25 e k s h⟩
example : probes check_61a23c41406f_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
