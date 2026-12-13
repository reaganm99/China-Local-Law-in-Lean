import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十五条（节选）　对属于本行政管理部门职权范围内的审批办证申请，申请材料齐全、符合法定形式的，工作人员应当当场受理；申请材料不齐全或者不符合法定形式的，应当当场或者5日内一次书面告知申请人需要补正的全部内容，并出具已收到申请材料目录的回执。
两处明示条件及对应事项核对
-/
def check_f9422a839238_25 : Rule :=
  ⟨"对属于本行政管理部门职权范围内的审批办证申请，申请材料齐全、符合法定形式的", "工作人员应当当场受理", "申请材料不齐全或者不符合法定形式的", "应当当场或者5日内一次书面告知申请人需要补正的全部内容，并出具已收到申请材料目录的回执", .independent⟩
theorem rule_f9422a839238_25 (e : Evidence) :
    ((review check_f9422a839238_25 e).1 = .refer check_f9422a839238_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f9422a839238_25.first = .yes) ∧
    ((review check_f9422a839238_25 e).2 = .refer check_f9422a839238_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f9422a839238_25.second = .yes ∧ additional check_f9422a839238_25 e = .yes) :=
  review_iff check_f9422a839238_25 e
set_option maxRecDepth 4096 in
example : tests check_f9422a839238_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十九条（节选）　违反本条例规定，不交纳水土流失防治费、水土保持设施补偿费的，由水行政主管部门责令其限期交纳；逾期不交纳的，按照省有关规定加收滞纳金。
后续条件和初始情形分开核对
-/
def check_57e9a59c4355_29 : Rule :=
  ⟨"违反本条例规定，不交纳水土流失防治费、水土保持设施补偿费的", "由水行政主管部门责令其限期交纳", "逾期不交纳的", "按照省有关规定加收滞纳金", .later⟩
theorem rule_57e9a59c4355_29 (e : Evidence) :
    ((review check_57e9a59c4355_29 e).1 = .refer check_57e9a59c4355_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57e9a59c4355_29.first = .yes) ∧
    ((review check_57e9a59c4355_29 e).2 = .refer check_57e9a59c4355_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57e9a59c4355_29.second = .yes ∧ additional check_57e9a59c4355_29 e = .yes) :=
  review_iff check_57e9a59c4355_29 e
set_option maxRecDepth 4096 in
example : tests check_57e9a59c4355_29 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十八条（节选）　建设单位在主体工程竣工后的第二个绿化季节仍未完成附属绿化工程的，由城市绿化主管部门责令限期完成；逾期不完成的，由城市绿化主管部门组织绿化专业单位代为绿化，所需费用由建设单位承担。
后续条件和初始情形分开核对
-/
def check_a6ecceefda9d_18 : Rule :=
  ⟨"建设单位在主体工程竣工后的第二个绿化季节仍未完成附属绿化工程的", "由城市绿化主管部门责令限期完成", "逾期不完成的", "由城市绿化主管部门组织绿化专业单位代为绿化，所需费用由建设单位承担", .later⟩
theorem rule_a6ecceefda9d_18 (e : Evidence) :
    ((review check_a6ecceefda9d_18 e).1 = .refer check_a6ecceefda9d_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6ecceefda9d_18.first = .yes) ∧
    ((review check_a6ecceefda9d_18 e).2 = .refer check_a6ecceefda9d_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6ecceefda9d_18.second = .yes ∧ additional check_a6ecceefda9d_18 e = .yes) :=
  review_iff check_a6ecceefda9d_18 e
set_option maxRecDepth 4096 in
example : tests check_a6ecceefda9d_18 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十四条（节选）　承担市政工程设施养护、维修的单位没有按国家和省、市规定的技术规范和标准，对市政工程设施进行养护、维修的，由市政行政管理部门责令其改正；造成严重后果的，应当依法承担民事责任。
两处明示条件及对应事项核对
-/
def check_626236e74fa5_44 : Rule :=
  ⟨"承担市政工程设施养护、维修的单位没有按国家和省、市规定的技术规范和标准，对市政工程设施进行养护、维修的", "由市政行政管理部门责令其改正", "造成严重后果的", "应当依法承担民事责任", .independent⟩
theorem rule_626236e74fa5_44 (e : Evidence) :
    ((review check_626236e74fa5_44 e).1 = .refer check_626236e74fa5_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_626236e74fa5_44.first = .yes) ∧
    ((review check_626236e74fa5_44 e).2 = .refer check_626236e74fa5_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_626236e74fa5_44.second = .yes ∧ additional check_626236e74fa5_44 e = .yes) :=
  review_iff check_626236e74fa5_44 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_44 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十条（节选）　超过年限需要继续使用的，墓主应当向公墓管理单位办理延期手续；逾期1年未办理延期手续的，公墓管理单位可以自行处理。
后续条件和初始情形分开核对
-/
def check_0929beb286f5_30 : Rule :=
  ⟨"超过年限需要继续使用的", "墓主应当向公墓管理单位办理延期手续", "逾期1年未办理延期手续的", "公墓管理单位可以自行处理", .later⟩
theorem rule_0929beb286f5_30 (e : Evidence) :
    ((review check_0929beb286f5_30 e).1 = .refer check_0929beb286f5_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0929beb286f5_30.first = .yes) ∧
    ((review check_0929beb286f5_30 e).2 = .refer check_0929beb286f5_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0929beb286f5_30.second = .yes ∧ additional check_0929beb286f5_30 e = .yes) :=
  review_iff check_0929beb286f5_30 e
set_option maxRecDepth 4096 in
example : tests check_0929beb286f5_30 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十一条（节选）　符合条件的，予以确认；不符合条件的，书面告知申报人。
两处明示条件及对应事项核对
-/
def check_9d688e19a9fb_11 : Rule :=
  ⟨"符合条件的", "予以确认", "不符合条件的", "书面告知申报人", .independent⟩
theorem rule_9d688e19a9fb_11 (e : Evidence) :
    ((review check_9d688e19a9fb_11 e).1 = .refer check_9d688e19a9fb_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d688e19a9fb_11.first = .yes) ∧
    ((review check_9d688e19a9fb_11 e).2 = .refer check_9d688e19a9fb_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d688e19a9fb_11.second = .yes ∧ additional check_9d688e19a9fb_11 e = .yes) :=
  review_iff check_9d688e19a9fb_11 e
set_option maxRecDepth 4096 in
example : tests check_9d688e19a9fb_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十六条（节选）　见义勇为牺牲或者致残丧失劳动能力人员，其配偶、直系亲属没有生活来源的，由劳动和社会保障部门免费提供劳动技能培训、鉴定，推荐就业；从事个体经营的，享受国家、省、市规定的优惠政策。
两处明示条件及对应事项核对
-/
def check_9d688e19a9fb_26 : Rule :=
  ⟨"见义勇为牺牲或者致残丧失劳动能力人员，其配偶、直系亲属没有生活来源的", "由劳动和社会保障部门免费提供劳动技能培训、鉴定，推荐就业", "从事个体经营的", "享受国家、省、市规定的优惠政策", .independent⟩
theorem rule_9d688e19a9fb_26 (e : Evidence) :
    ((review check_9d688e19a9fb_26 e).1 = .refer check_9d688e19a9fb_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d688e19a9fb_26.first = .yes) ∧
    ((review check_9d688e19a9fb_26 e).2 = .refer check_9d688e19a9fb_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9d688e19a9fb_26.second = .yes ∧ additional check_9d688e19a9fb_26 e = .yes) :=
  review_iff check_9d688e19a9fb_26 e
set_option maxRecDepth 4096 in
example : tests check_9d688e19a9fb_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
