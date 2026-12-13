import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十条（节选）　价格认定结论书应当载明下列内容：（一）提出机关名称；（二）涉案财物名称、数量等基本情况；（三）价格认定的目的、内容、范围和基准日；（四）价格认定的依据、方法和过程；（五）价格认定结论；（六）价格认定限定条件；（七）其他需要说明的情况。
逐项要求的履行记录
-/
def check_597bb242d9a8_20 : Rule :=
  ⟨"价格认定结论书应当载明下列内容：", .duty, ["提出机关名称", "涉案财物名称、数量等基本情况", "价格认定的目的、内容、范围和基准日", "价格认定的依据、方法和过程", "价格认定结论", "价格认定限定条件", "其他需要说明的情况"]⟩
theorem rule_597bb242d9a8_20 (e : Evidence) :
    confirmed check_597bb242d9a8_20 e = true ↔ e.sameCase = true ∧ e.common check_597bb242d9a8_20.head = .yes ∧
      (∃ s ∈ check_597bb242d9a8_20.items, matched check_597bb242d9a8_20 e s = true) ∧
      (requiresAll check_597bb242d9a8_20.mode = true → ∀ s ∈ check_597bb242d9a8_20.items, accounted check_597bb242d9a8_20 e s = true) :=
  confirmed_iff check_597bb242d9a8_20 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十五条（节选）　禁止下列行为：（一）在公共场所随地吐痰、便溺，乱扔瓜果皮（壳）、纸屑、烟头、口香糖、废旧电池、饮料瓶、塑料袋等废弃物；（二）随意倾倒、抛撒、堆放或者焚烧垃圾；（三）在非指定地点倾倒污水、渣土和粪便；（四）在楼道乱堆乱放杂物以及随意在公共设施、建筑物和树木上涂写、刻画、粘贴影响市容环境卫生的各种广告；（五）在垃圾收集容器内焚烧树叶或者其他废弃物；（六）破坏公共卫生设施；（七）其他违反公共卫生规范的行为。
列举禁令的行为命中
-/
def check_a50b22545b23_15 : Rule :=
  ⟨"禁止下列行为：", .prohibited, ["在公共场所随地吐痰、便溺，乱扔瓜果皮（壳）、纸屑、烟头、口香糖、废旧电池、饮料瓶、塑料袋等废弃物", "随意倾倒、抛撒、堆放或者焚烧垃圾", "在非指定地点倾倒污水、渣土和粪便", "在楼道乱堆乱放杂物以及随意在公共设施、建筑物和树木上涂写、刻画、粘贴影响市容环境卫生的各种广告", "在垃圾收集容器内焚烧树叶或者其他废弃物", "破坏公共卫生设施", "其他违反公共卫生规范的行为"]⟩
theorem rule_a50b22545b23_15 (e : Evidence) :
    confirmed check_a50b22545b23_15 e = true ↔ e.sameCase = true ∧ e.common check_a50b22545b23_15.head = .yes ∧
      (∃ s ∈ check_a50b22545b23_15.items, matched check_a50b22545b23_15 e s = true) ∧
      (requiresAll check_a50b22545b23_15.mode = true → ∀ s ∈ check_a50b22545b23_15.items, accounted check_a50b22545b23_15 e s = true) :=
  confirmed_iff check_a50b22545b23_15 e
set_option maxRecDepth 4096 in
example : tests check_a50b22545b23_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十五条（节选）　倡导公民养成文明健康绿色环保的生活方式，遵守下列公共卫生文明行为：（一）文明用餐，自觉保持勤洗手、分餐公筷等卫生习惯；（二）呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏应当遮掩口鼻；（三）自觉排队，文明礼让；（四）优先选择步行、骑行、公共交通工具等绿色出行方式；（五）使用环保用品，减少使用一次性用品；（六）文明养宠，保持宠物健康卫生；（七）其他维护公共卫生的行为。
列举事项的分项归属
-/
def check_a50b22545b23_25 : Rule :=
  ⟨"倡导公民养成文明健康绿色环保的生活方式，遵守下列公共卫生文明行为：", .candidate, ["文明用餐，自觉保持勤洗手、分餐公筷等卫生习惯", "呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏应当遮掩口鼻", "自觉排队，文明礼让", "优先选择步行、骑行、公共交通工具等绿色出行方式", "使用环保用品，减少使用一次性用品", "文明养宠，保持宠物健康卫生", "其他维护公共卫生的行为"]⟩
theorem rule_a50b22545b23_25 (e : Evidence) :
    confirmed check_a50b22545b23_25 e = true ↔ e.sameCase = true ∧ e.common check_a50b22545b23_25.head = .yes ∧
      (∃ s ∈ check_a50b22545b23_25.items, matched check_a50b22545b23_25 e s = true) ∧
      (requiresAll check_a50b22545b23_25.mode = true → ∀ s ∈ check_a50b22545b23_25.items, accounted check_a50b22545b23_25 e s = true) :=
  confirmed_iff check_a50b22545b23_25 e
set_option maxRecDepth 4096 in
example : tests check_a50b22545b23_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门对本行政区域内物业管理活动依法实施监督管理，具体履行下列职责：（一）研究制定物业管理活动相关政策；（二）指导街道办事处、乡镇人民政府开展物业管理相关工作；（三）制定临时管理规约、管理规约、前期物业服务合同、物业服务合同等示范文本；（四）指导和监督前期物业服务项目招标投标、物业承接查验、物业服务人退出交接等活动；（五）会同财政部门对住宅专项维修资金交存、管理和使用情况进行监督管理；（六）对物业服务质量进行监督检查；（七）建立健全物业服务信用管理体系；（八）建立健全物业管理数字化信息平台；（九）组织开展物业管理相关法律、法规的宣传和培训；（十）法律、法规和规章规定的其他监督管理职责。
职责清单中适用项目的记录
-/
def check_4ff48313a194_5 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门对本行政区域内物业管理活动依法实施监督管理，具体履行下列职责：", .role, ["研究制定物业管理活动相关政策", "指导街道办事处、乡镇人民政府开展物业管理相关工作", "制定临时管理规约、管理规约、前期物业服务合同、物业服务合同等示范文本", "指导和监督前期物业服务项目招标投标、物业承接查验、物业服务人退出交接等活动", "会同财政部门对住宅专项维修资金交存、管理和使用情况进行监督管理", "对物业服务质量进行监督检查", "建立健全物业服务信用管理体系", "建立健全物业管理数字化信息平台", "组织开展物业管理相关法律、法规的宣传和培训", "法律、法规和规章规定的其他监督管理职责"]⟩
theorem rule_4ff48313a194_5 (e : Evidence) :
    confirmed check_4ff48313a194_5 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_5.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_5.items, matched check_4ff48313a194_5 e s = true) ∧
      (requiresAll check_4ff48313a194_5.mode = true → ∀ s ∈ check_4ff48313a194_5.items, accounted check_4ff48313a194_5 e s = true) :=
  confirmed_iff check_4ff48313a194_5 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七条（节选）　街道办事处、乡镇人民政府在同级党组织领导下，负责组织、指导和监督本辖区内物业管理活动，依法履行下列职责：（一）组织和指导成立业主大会筹备组、业主委员会换届筹备组；（二）指导和协助业主大会的成立、业主委员会的选举和换届，加强对业主委员会的人选推荐和审核把关；（三）监督业主大会、业主委员会履行职责；（四）对物业管理区域内的物业服务实施监督管理；（五）参加物业承接查验，指导和监督辖区内物业管理项目的移交和接管；（六）建立物业管理纠纷调解、投诉和举报处理机制，调解物业管理纠纷，处理物业管理相关投诉和举报；（七）协调解决老旧住宅区物业突出问题；（八）法律、法规和规章规定的其他物业管理相关职责。
职责清单中适用项目的记录
-/
def check_4ff48313a194_7 : Rule :=
  ⟨"街道办事处、乡镇人民政府在同级党组织领导下，负责组织、指导和监督本辖区内物业管理活动，依法履行下列职责：", .role, ["组织和指导成立业主大会筹备组、业主委员会换届筹备组", "指导和协助业主大会的成立、业主委员会的选举和换届，加强对业主委员会的人选推荐和审核把关", "监督业主大会、业主委员会履行职责", "对物业管理区域内的物业服务实施监督管理", "参加物业承接查验，指导和监督辖区内物业管理项目的移交和接管", "建立物业管理纠纷调解、投诉和举报处理机制，调解物业管理纠纷，处理物业管理相关投诉和举报", "协调解决老旧住宅区物业突出问题", "法律、法规和规章规定的其他物业管理相关职责"]⟩
theorem rule_4ff48313a194_7 (e : Evidence) :
    confirmed check_4ff48313a194_7 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_7.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_7.items, matched check_4ff48313a194_7 e s = true) ∧
      (requiresAll check_4ff48313a194_7.mode = true → ∀ s ∈ check_4ff48313a194_7.items, accounted check_4ff48313a194_7 e s = true) :=
  confirmed_iff check_4ff48313a194_7 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十三条（节选）　业主大会筹备组应当履行下列职责：（一）确认业主身份、业主人数以及所拥有专有部分面积；（二）确定召开业主大会成立会议的时间、地点、形式和内容；（三）草拟管理规约、业主大会议事规则以及业主委员会工作规则；（四）确定业主大会成立会议表决权计票方法；（五）提出业主委员会选举方案、入选条件，提出业主委员会候选人名单和选举办法；（六）需要在业主大会成立会议上决定的其他事项。
职责清单中适用项目的记录
-/
def check_4ff48313a194_23 : Rule :=
  ⟨"业主大会筹备组应当履行下列职责：", .role, ["确认业主身份、业主人数以及所拥有专有部分面积", "确定召开业主大会成立会议的时间、地点、形式和内容", "草拟管理规约、业主大会议事规则以及业主委员会工作规则", "确定业主大会成立会议表决权计票方法", "提出业主委员会选举方案、入选条件，提出业主委员会候选人名单和选举办法", "需要在业主大会成立会议上决定的其他事项"]⟩
theorem rule_4ff48313a194_23 (e : Evidence) :
    confirmed check_4ff48313a194_23 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_23.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_23.items, matched check_4ff48313a194_23 e s = true) ∧
      (requiresAll check_4ff48313a194_23.mode = true → ∀ s ∈ check_4ff48313a194_23.items, accounted check_4ff48313a194_23 e s = true) :=
  confirmed_iff check_4ff48313a194_23 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十四条（节选）　下列事项由业主大会决定：（一）制定和修改业主大会议事规则以及业主委员会工作规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会委员；（四）选聘和解聘物业服务人；（五）使用建筑物及其附属设施的住宅专项维修资金；（六）筹集建筑物及其附属设施的住宅专项维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分的用途或者利用共有部分、共用设施设备从事经营以及所得收益的管理、分配和使用；（九）业主大会、业主委员会工作经费的筹集、管理和使用，以及业主委员会委员津贴的来源、支付标准；（十）有关共有和共同管理权的其他重大事项。
列举事项的分项归属
-/
def check_4ff48313a194_24 : Rule :=
  ⟨"下列事项由业主大会决定：", .candidate, ["制定和修改业主大会议事规则以及业主委员会工作规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会委员", "选聘和解聘物业服务人", "使用建筑物及其附属设施的住宅专项维修资金", "筹集建筑物及其附属设施的住宅专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分、共用设施设备从事经营以及所得收益的管理、分配和使用", "业主大会、业主委员会工作经费的筹集、管理和使用，以及业主委员会委员津贴的来源、支付标准", "有关共有和共同管理权的其他重大事项"]⟩
theorem rule_4ff48313a194_24 (e : Evidence) :
    confirmed check_4ff48313a194_24 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_24.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_24.items, matched check_4ff48313a194_24 e s = true) ∧
      (requiresAll check_4ff48313a194_24.mode = true → ∀ s ∈ check_4ff48313a194_24.items, accounted check_4ff48313a194_24 e s = true) :=
  confirmed_iff check_4ff48313a194_24 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十五条（节选）　业主委员会委员不得有下列行为：（一）挪用、侵占业主共有财产；（二）非法索取、收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；（三）利用委员资格要求物业服务人减免物业费等谋取私利；（四）未妥善保管会计凭证、会计账簿、财务会计报告等会计资料，伪造、变造、隐匿、故意销毁会计资料或者不按照规定提供、移交会计资料；（五）其他有损业主共同利益或者可能影响其公正履行职责的行为。
列举禁令的行为命中
-/
def check_4ff48313a194_35 : Rule :=
  ⟨"业主委员会委员不得有下列行为：", .prohibited, ["挪用、侵占业主共有财产", "非法索取、收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬", "利用委员资格要求物业服务人减免物业费等谋取私利", "未妥善保管会计凭证、会计账簿、财务会计报告等会计资料，伪造、变造、隐匿、故意销毁会计资料或者不按照规定提供、移交会计资料", "其他有损业主共同利益或者可能影响其公正履行职责的行为"]⟩
theorem rule_4ff48313a194_35 (e : Evidence) :
    confirmed check_4ff48313a194_35 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_35.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_35.items, matched check_4ff48313a194_35 e s = true) ∧
      (requiresAll check_4ff48313a194_35.mode = true → ∀ s ∈ check_4ff48313a194_35.items, accounted check_4ff48313a194_35 e s = true) :=
  confirmed_iff check_4ff48313a194_35 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十六条（节选）　业主委员会委员有下列情形之一，由业主委员会三分之一以上委员或者百分之二十以上业主提议，业主大会或者业主委员会根据业主大会的授权终止其委员资格：（一）以书面方式向业主大会提出辞职请求的；（二）超越职责权限或者不执行业主大会决议、决定，不履行委员职责的；（三）不符合本条例第二十九条规定条件的；（四）有本条例第三十五条规定行为的；（五）不适合担任业主委员会委员的其他情形。
择一事由的触发
-/
def check_4ff48313a194_36 : Rule :=
  ⟨"业主委员会委员有下列情形之一，由业主委员会三分之一以上委员或者百分之二十以上业主提议，业主大会或者业主委员会根据业主大会的授权终止其委员资格：", .reason, ["以书面方式向业主大会提出辞职请求的", "超越职责权限或者不执行业主大会决议、决定，不履行委员职责的", "不符合本条例第二十九条规定条件的", "有本条例第三十五条规定行为的", "不适合担任业主委员会委员的其他情形"]⟩
theorem rule_4ff48313a194_36 (e : Evidence) :
    confirmed check_4ff48313a194_36 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_36.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_36.items, matched check_4ff48313a194_36 e s = true) ∧
      (requiresAll check_4ff48313a194_36.mode = true → ∀ s ∈ check_4ff48313a194_36.items, accounted check_4ff48313a194_36 e s = true) :=
  confirmed_iff check_4ff48313a194_36 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十八条（节选）　有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：（一）不具备成立业主大会条件；（二）具备成立业主大会条件，但因各种原因未能成立；（三）召开业主大会会议，未能选举产生业主委员会；（四）需要重新选举业主委员会，但因各种原因未能选举产生。
择一事由的触发
-/
def check_4ff48313a194_38 : Rule :=
  ⟨"有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：", .reason, ["不具备成立业主大会条件", "具备成立业主大会条件，但因各种原因未能成立", "召开业主大会会议，未能选举产生业主委员会", "需要重新选举业主委员会，但因各种原因未能选举产生"]⟩
theorem rule_4ff48313a194_38 (e : Evidence) :
    confirmed check_4ff48313a194_38 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_38.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_38.items, matched check_4ff48313a194_38 e s = true) ∧
      (requiresAll check_4ff48313a194_38.mode = true → ∀ s ∈ check_4ff48313a194_38.items, accounted check_4ff48313a194_38 e s = true) :=
  confirmed_iff check_4ff48313a194_38 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十一条（节选）　玛纳斯非物质文化遗产保护的内容包括：（一）玛纳斯史诗的不同口头唱本、传承文本、手抄本；（二）玛纳斯史诗演唱旋律、曲调、节奏等传统演唱艺术；（三）玛纳斯非物质文化遗产相关的服装、头饰、传统乐器、道具等；（四）玛纳斯非物质文化遗产相关的历史文献资料、档案、影像资料、实物等；（五）玛纳斯非物质文化遗产相关的遗迹、纪念建筑等；（六）玛纳斯非物质文化遗产的其他表现形式。
列举事项的分项归属
-/
def check_f1681b35eb3d_11 : Rule :=
  ⟨"玛纳斯非物质文化遗产保护的内容包括：", .candidate, ["玛纳斯史诗的不同口头唱本、传承文本、手抄本", "玛纳斯史诗演唱旋律、曲调、节奏等传统演唱艺术", "玛纳斯非物质文化遗产相关的服装、头饰、传统乐器、道具等", "玛纳斯非物质文化遗产相关的历史文献资料、档案、影像资料、实物等", "玛纳斯非物质文化遗产相关的遗迹、纪念建筑等", "玛纳斯非物质文化遗产的其他表现形式"]⟩
theorem rule_f1681b35eb3d_11 (e : Evidence) :
    confirmed check_f1681b35eb3d_11 e = true ↔ e.sameCase = true ∧ e.common check_f1681b35eb3d_11.head = .yes ∧
      (∃ s ∈ check_f1681b35eb3d_11.items, matched check_f1681b35eb3d_11 e s = true) ∧
      (requiresAll check_f1681b35eb3d_11.mode = true → ∀ s ∈ check_f1681b35eb3d_11.items, accounted check_f1681b35eb3d_11 e s = true) :=
  confirmed_iff check_f1681b35eb3d_11 e
set_option maxRecDepth 4096 in
example : tests check_f1681b35eb3d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第七条（节选）　有下列情形之一的，每年至少开展一次勘查投入监督检查：（一）在矿业权人勘查开采信息管理系统中按照国家规定的比例随机摇号确定的；（二）近三年内因未达到最低勘查投入标准被责令改正的；（三）公民、法人或者其他组织举报需要开展核查的。
择一事由的触发
-/
def check_55eebc574f1b_7 : Rule :=
  ⟨"有下列情形之一的，每年至少开展一次勘查投入监督检查：", .reason, ["在矿业权人勘查开采信息管理系统中按照国家规定的比例随机摇号确定的", "近三年内因未达到最低勘查投入标准被责令改正的", "公民、法人或者其他组织举报需要开展核查的"]⟩
theorem rule_55eebc574f1b_7 (e : Evidence) :
    confirmed check_55eebc574f1b_7 e = true ↔ e.sameCase = true ∧ e.common check_55eebc574f1b_7.head = .yes ∧
      (∃ s ∈ check_55eebc574f1b_7.items, matched check_55eebc574f1b_7 e s = true) ∧
      (requiresAll check_55eebc574f1b_7.mode = true → ∀ s ∈ check_55eebc574f1b_7.items, accounted check_55eebc574f1b_7 e s = true) :=
  confirmed_iff check_55eebc574f1b_7 e
set_option maxRecDepth 4096 in
example : tests check_55eebc574f1b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第九条（节选）　其主要职责是：（一）负责自治区矿产资源管理，维护矿产资源的国家所有权；（二）对矿产资源开发进行监督管理；（三）负责地质环境的保护管理；（四）负责地质勘查的行业管理；（五）依法对自治区矿产资源进行规划，并对矿产资源分配实施统一管理；（六）协同水行政主管部门管理本行政区域地下水资源。
职责清单中适用项目的记录
-/
def check_262cd64c1084_9 : Rule :=
  ⟨"其主要职责是：", .role, ["负责自治区矿产资源管理，维护矿产资源的国家所有权", "对矿产资源开发进行监督管理", "负责地质环境的保护管理", "负责地质勘查的行业管理", "依法对自治区矿产资源进行规划，并对矿产资源分配实施统一管理", "协同水行政主管部门管理本行政区域地下水资源"]⟩
theorem rule_262cd64c1084_9 (e : Evidence) :
    confirmed check_262cd64c1084_9 e = true ↔ e.sameCase = true ∧ e.common check_262cd64c1084_9.head = .yes ∧
      (∃ s ∈ check_262cd64c1084_9.items, matched check_262cd64c1084_9 e s = true) ∧
      (requiresAll check_262cd64c1084_9.mode = true → ∀ s ∈ check_262cd64c1084_9.items, accounted check_262cd64c1084_9 e s = true) :=
  confirmed_iff check_262cd64c1084_9 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十四条（节选）　申请采矿权必须符合下列条件：（一）有经批准的可行性研究报告、采矿设计或者开采方案；（二）矿区范围已经审核批准；（三）有与开采矿种和开采规模相适应的资金、技术装备；（四）国家和自治区规定的其他条件。
逐项要求的履行记录
-/
def check_262cd64c1084_24 : Rule :=
  ⟨"申请采矿权必须符合下列条件：", .duty, ["有经批准的可行性研究报告、采矿设计或者开采方案", "矿区范围已经审核批准", "有与开采矿种和开采规模相适应的资金、技术装备", "国家和自治区规定的其他条件"]⟩
theorem rule_262cd64c1084_24 (e : Evidence) :
    confirmed check_262cd64c1084_24 e = true ↔ e.sameCase = true ∧ e.common check_262cd64c1084_24.head = .yes ∧
      (∃ s ∈ check_262cd64c1084_24.items, matched check_262cd64c1084_24 e s = true) ∧
      (requiresAll check_262cd64c1084_24.mode = true → ∀ s ∈ check_262cd64c1084_24.items, accounted check_262cd64c1084_24 e s = true) :=
  confirmed_iff check_262cd64c1084_24 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十条（节选）　采矿权人有下列情况之一的，应当向原颁发采矿许可证的地质矿产主管部门提交有关主管部门批准的文件，申请办理变更登记手续，换领采矿许可证：（一）变更开采范围或者矿区范围的；（二）变更开采矿种或者开采方式的；（三）变更企业名称的；（四）转让采矿权或者变更采矿权人名称的。
择一事由的触发
-/
def check_262cd64c1084_30 : Rule :=
  ⟨"采矿权人有下列情况之一的，应当向原颁发采矿许可证的地质矿产主管部门提交有关主管部门批准的文件，申请办理变更登记手续，换领采矿许可证：", .reason, ["变更开采范围或者矿区范围的", "变更开采矿种或者开采方式的", "变更企业名称的", "转让采矿权或者变更采矿权人名称的"]⟩
theorem rule_262cd64c1084_30 (e : Evidence) :
    confirmed check_262cd64c1084_30 e = true ↔ e.sameCase = true ∧ e.common check_262cd64c1084_30.head = .yes ∧
      (∃ s ∈ check_262cd64c1084_30.items, matched check_262cd64c1084_30 e s = true) ∧
      (requiresAll check_262cd64c1084_30.mode = true → ∀ s ∈ check_262cd64c1084_30.items, accounted check_262cd64c1084_30 e s = true) :=
  confirmed_iff check_262cd64c1084_30 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第八条（节选）　社会教育的主要形式包括：（一）举办社会科学讲座、论坛、研讨会、座谈会、宣讲、报告会，组织对话、咨询、培训、展览、演出以及各类知识竞赛等；（二）利用场馆、常设展厅等公共场所和历史人文资源，建立社会科学普及基地；（三）建设新时代文明实践中心，开展社会科学普及活动；（四）通过民族团结一家亲与民族团结联谊等活动，普及社会科学知识；（五）编写、制作、出版社会科学普及图书、音像制品、电子出版物和网络出版物，制作和发布社会科学普及公益广告；（六）利用各类媒体普及社会科学知识；（七）开展其他形式的社会科学普及活动。
列举事项的分项归属
-/
def check_2908167ed3f8_8 : Rule :=
  ⟨"社会教育的主要形式包括：", .candidate, ["举办社会科学讲座、论坛、研讨会、座谈会、宣讲、报告会，组织对话、咨询、培训、展览、演出以及各类知识竞赛等", "利用场馆、常设展厅等公共场所和历史人文资源，建立社会科学普及基地", "建设新时代文明实践中心，开展社会科学普及活动", "通过民族团结一家亲与民族团结联谊等活动，普及社会科学知识", "编写、制作、出版社会科学普及图书、音像制品、电子出版物和网络出版物，制作和发布社会科学普及公益广告", "利用各类媒体普及社会科学知识", "开展其他形式的社会科学普及活动"]⟩
theorem rule_2908167ed3f8_8 (e : Evidence) :
    confirmed check_2908167ed3f8_8 e = true ↔ e.sameCase = true ∧ e.common check_2908167ed3f8_8.head = .yes ∧
      (∃ s ∈ check_2908167ed3f8_8.items, matched check_2908167ed3f8_8 e s = true) ∧
      (requiresAll check_2908167ed3f8_8.mode = true → ∀ s ∈ check_2908167ed3f8_8.items, accounted check_2908167ed3f8_8 e s = true) :=
  confirmed_iff check_2908167ed3f8_8 e
set_option maxRecDepth 4096 in
example : tests check_2908167ed3f8_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十条（节选）　集体企业、集体控股企业职工代表大会是企业的权力机构，行使下列职权：（一）制定、修改企业章程、职工奖惩办法及其他重要规章制度。（二）听取和审议企业职工各项社会保险费缴纳情况，业务招待费使用情况，实行厂务公开及签订和履行集体合同、劳动合同情况的报告。（三）审议通过企业经营方针和中长期发展规划，年度经营计划和投资方案，财务预决算报告，企业改革、改制方案，企业破产实施方案，职工培训计划，集体合同草案，厂务公开实施细则，经济责任制方案，劳动用工方案，劳动安全卫生和女职工劳动保护措施。（四）审议决定企业经营者或者职工代表提出的涉及企业经营管理方面的重大事项；审议决定职工工资（奖金）调整、分配方案、职工福利费使用方案等有关职工生活福利的重大事项。（五）依法选举、罢免、聘用、解聘企业高级管理人员；依照企业章程选举、罢免、更换职工董事、职工监事及参加平等协商、劳动争议调解组织的职工代表，并听取他们的工作汇报。（六）向政府和有关部门推荐劳动模范和先进工作者。（七）法律、法规和企业章程规定的其他职权。
列举事项的分项归属
-/
def check_f5bd4de48afe_10 : Rule :=
  ⟨"集体企业、集体控股企业职工代表大会是企业的权力机构，行使下列职权：", .candidate, ["制定、修改企业章程、职工奖惩办法及其他重要规章制度", "听取和审议企业职工各项社会保险费缴纳情况，业务招待费使用情况，实行厂务公开及签订和履行集体合同、劳动合同情况的报告", "审议通过企业经营方针和中长期发展规划，年度经营计划和投资方案，财务预决算报告，企业改革、改制方案，企业破产实施方案，职工培训计划，集体合同草案，厂务公开实施细则，经济责任制方案，劳动用工方案，劳动安全卫生和女职工劳动保护措施", "审议决定企业经营者或者职工代表提出的涉及企业经营管理方面的重大事项；审议决定职工工资（奖金）调整、分配方案、职工福利费使用方案等有关职工生活福利的重大事项", "依法选举、罢免、聘用、解聘企业高级管理人员；依照企业章程选举、罢免、更换职工董事、职工监事及参加平等协商、劳动争议调解组织的职工代表，并听取他们的工作汇报", "向政府和有关部门推荐劳动模范和先进工作者", "法律、法规和企业章程规定的其他职权"]⟩
theorem rule_f5bd4de48afe_10 (e : Evidence) :
    confirmed check_f5bd4de48afe_10 e = true ↔ e.sameCase = true ∧ e.common check_f5bd4de48afe_10.head = .yes ∧
      (∃ s ∈ check_f5bd4de48afe_10.items, matched check_f5bd4de48afe_10 e s = true) ∧
      (requiresAll check_f5bd4de48afe_10.mode = true → ∀ s ∈ check_f5bd4de48afe_10.items, accounted check_f5bd4de48afe_10 e s = true) :=
  confirmed_iff check_f5bd4de48afe_10 e
set_option maxRecDepth 4096 in
example : tests check_f5bd4de48afe_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十一条（节选）　非公有制企业职工代表大会依法行使知情、审议、协商、监督等民主管理的权利，行使下列职权：（一）听取业主或者经营者关于企业生产经营管理情况的报告，提出意见和建议。（二）审议通过集体合同草案及涉及职工利益的重要规章制度。（三）协商议定厂务公开的具体内容，企业工资调整、经济性裁员、劳动安全卫生和女职工劳动保护措施，职工培训计划、职工奖惩办法、职工福利费的使用方案等与职工切身利益密切相关的其他事项。（四）监督企业贯彻实施《工会法》、《劳动法》等有关法律、法规，以及缴纳职工各项社会保险费用、实行厂务公开、签订和履行集体合同、劳动合同的情况。（五）根据企业要求，民主评议企业经营管理人员，并提出奖惩建议；选举、罢免职工一方参加平等协商、劳动争议调解组织的代表及公司制企业的职工董事、职工监事。（六）向政府和有关部门推荐劳动模范和先进工作者。（七）依照法律、法规规定，或者经企业与工会协商确定需由职工代表大会行使的其他职权。
列举事项的分项归属
-/
def check_f5bd4de48afe_11 : Rule :=
  ⟨"非公有制企业职工代表大会依法行使知情、审议、协商、监督等民主管理的权利，行使下列职权：", .candidate, ["听取业主或者经营者关于企业生产经营管理情况的报告，提出意见和建议", "审议通过集体合同草案及涉及职工利益的重要规章制度", "协商议定厂务公开的具体内容，企业工资调整、经济性裁员、劳动安全卫生和女职工劳动保护措施，职工培训计划、职工奖惩办法、职工福利费的使用方案等与职工切身利益密切相关的其他事项", "监督企业贯彻实施《工会法》、《劳动法》等有关法律、法规，以及缴纳职工各项社会保险费用、实行厂务公开、签订和履行集体合同、劳动合同的情况", "根据企业要求，民主评议企业经营管理人员，并提出奖惩建议；选举、罢免职工一方参加平等协商、劳动争议调解组织的代表及公司制企业的职工董事、职工监事", "向政府和有关部门推荐劳动模范和先进工作者", "依照法律、法规规定，或者经企业与工会协商确定需由职工代表大会行使的其他职权"]⟩
theorem rule_f5bd4de48afe_11 (e : Evidence) :
    confirmed check_f5bd4de48afe_11 e = true ↔ e.sameCase = true ∧ e.common check_f5bd4de48afe_11.head = .yes ∧
      (∃ s ∈ check_f5bd4de48afe_11.items, matched check_f5bd4de48afe_11 e s = true) ∧
      (requiresAll check_f5bd4de48afe_11.mode = true → ∀ s ∈ check_f5bd4de48afe_11.items, accounted check_f5bd4de48afe_11 e s = true) :=
  confirmed_iff check_f5bd4de48afe_11 e
set_option maxRecDepth 4096 in
example : tests check_f5bd4de48afe_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十条（节选）　职工代表的权利：（一）对本单位涉及职工权益的事项有知情权、建议权，在职工代表大会上有选举权、被选举权和表决权。（二）有权参加职工代表大会及其工作机构对本单位执行职工代表大会决议、决定、办法、方案和落实提案情况的监督检查，有权参加对本单位领导人员的评议和质询。（三）因参加职工代表大会或经本单位同意参加工会组织的行使职工代表职权的其他活动而占用工作时间的，其工资福利及其他待遇不受影响。
列举事项的分项归属
-/
def check_f5bd4de48afe_20 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["对本单位涉及职工权益的事项有知情权、建议权，在职工代表大会上有选举权、被选举权和表决权", "有权参加职工代表大会及其工作机构对本单位执行职工代表大会决议、决定、办法、方案和落实提案情况的监督检查，有权参加对本单位领导人员的评议和质询", "因参加职工代表大会或经本单位同意参加工会组织的行使职工代表职权的其他活动而占用工作时间的，其工资福利及其他待遇不受影响"]⟩
theorem rule_f5bd4de48afe_20 (e : Evidence) :
    confirmed check_f5bd4de48afe_20 e = true ↔ e.sameCase = true ∧ e.common check_f5bd4de48afe_20.head = .yes ∧
      (∃ s ∈ check_f5bd4de48afe_20.items, matched check_f5bd4de48afe_20 e s = true) ∧
      (requiresAll check_f5bd4de48afe_20.mode = true → ∀ s ∈ check_f5bd4de48afe_20.items, accounted check_f5bd4de48afe_20 e s = true) :=
  confirmed_iff check_f5bd4de48afe_20 e
set_option maxRecDepth 4096 in
example : tests check_f5bd4de48afe_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十三条（节选）　企业事业单位、社会组织工会委员会作为职工代表大会的工作机构，履行下列职责：（一）组织职工选举职工代表。（二）征集职工代表提案，提出职工代表大会建议议题，主持职工代表大会筹备工作和会议组织工作。（三）提出职工代表大会主席团、专门委员会或者专门小组的设立方案；组织专门委员会或者专门小组、职工代表开展日常的巡视、监督和调查研究，向职工代表大会提出建议；监督检查本单位执行职工代表大会决议、决定和办理、落实提案的情况；组织职工落实职工代表大会的决议、决定。（四）定期培训职工代表，向职工代表进行民主管理的宣传教育，组织职工代表学习法律、法规、政策和企业管理知识，提高职工代表的素质。（五）建立与职工代表的联系制度，受理职工代表的申诉和建议，维护职工代表的合法权益。（六）提名职工董事、职工监事候选人。（七）组织企业事业单位、社会组织民主管理的其他工作。
职责清单中适用项目的记录
-/
def check_f5bd4de48afe_33 : Rule :=
  ⟨"企业事业单位、社会组织工会委员会作为职工代表大会的工作机构，履行下列职责：", .role, ["组织职工选举职工代表", "征集职工代表提案，提出职工代表大会建议议题，主持职工代表大会筹备工作和会议组织工作", "提出职工代表大会主席团、专门委员会或者专门小组的设立方案；组织专门委员会或者专门小组、职工代表开展日常的巡视、监督和调查研究，向职工代表大会提出建议；监督检查本单位执行职工代表大会决议、决定和办理、落实提案的情况；组织职工落实职工代表大会的决议、决定", "定期培训职工代表，向职工代表进行民主管理的宣传教育，组织职工代表学习法律、法规、政策和企业管理知识，提高职工代表的素质", "建立与职工代表的联系制度，受理职工代表的申诉和建议，维护职工代表的合法权益", "提名职工董事、职工监事候选人", "组织企业事业单位、社会组织民主管理的其他工作"]⟩
theorem rule_f5bd4de48afe_33 (e : Evidence) :
    confirmed check_f5bd4de48afe_33 e = true ↔ e.sameCase = true ∧ e.common check_f5bd4de48afe_33.head = .yes ∧
      (∃ s ∈ check_f5bd4de48afe_33.items, matched check_f5bd4de48afe_33 e s = true) ∧
      (requiresAll check_f5bd4de48afe_33.mode = true → ∀ s ∈ check_f5bd4de48afe_33.items, accounted check_f5bd4de48afe_33 e s = true) :=
  confirmed_iff check_f5bd4de48afe_33 e
set_option maxRecDepth 4096 in
example : tests check_f5bd4de48afe_33 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十八条（节选）　对严格规范公正文明执法情况的监督主要包括下列内容：（一）行政执法装备配备等行政执法保障标准落实情况；（二）行政执法人员教育培训情况；（三）行政执法人员行政执法证件管理、使用情况；（四）执法主体、执法权限、执法程序是否合法；（五）执法方式、执法决定是否合法，是否与违法行为的事实、性质、情节以及社会危害程度相当；（六）执法决定是否畸轻畸重、显失公平；（七）其他影响行政执法合法性、适当性的情况。
列举事项的分项归属
-/
def check_a1852eeacfb2_18 : Rule :=
  ⟨"对严格规范公正文明执法情况的监督主要包括下列内容：", .candidate, ["行政执法装备配备等行政执法保障标准落实情况", "行政执法人员教育培训情况", "行政执法人员行政执法证件管理、使用情况", "执法主体、执法权限、执法程序是否合法", "执法方式、执法决定是否合法，是否与违法行为的事实、性质、情节以及社会危害程度相当", "执法决定是否畸轻畸重、显失公平", "其他影响行政执法合法性、适当性的情况"]⟩
theorem rule_a1852eeacfb2_18 (e : Evidence) :
    confirmed check_a1852eeacfb2_18 e = true ↔ e.sameCase = true ∧ e.common check_a1852eeacfb2_18.head = .yes ∧
      (∃ s ∈ check_a1852eeacfb2_18.items, matched check_a1852eeacfb2_18 e s = true) ∧
      (requiresAll check_a1852eeacfb2_18.mode = true → ∀ s ∈ check_a1852eeacfb2_18.items, accounted check_a1852eeacfb2_18 e s = true) :=
  confirmed_iff check_a1852eeacfb2_18 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第五条（节选）　人大街道工作委员会履行下列职责：（一）宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；（二）组织街道辖区内的人大代表围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题开展视察和专题调研；（三）联系街道辖区内的人大代表，协助人大代表提出议案或者建议、批评和意见，为人大代表执行代表职务提供服务保障；（四）协调并督促街道办事处、区市直属部门设在街道的机构办理人大代表建议、批评和意见；（五）听取和反映街道辖区内的人大代表、人民群众对各方面工作提出的建议、批评和意见；（六）组织街道辖区内的区市人大代表开展联系选民、向选民报告履职情况等活动，协助区市人大常委会建立代表履职档案；（七）开展基层立法联系工作，收集法律、法规实施中的问题和意见建议，反映人民群众立法诉求；（八）根据区市人大常委会监督工作安排，组织街道辖区内的人大代表听取街道办事处、区市直属部门设在街道的机构的专项工作报告，对街道执行预算、国有资产管理和执法行为等依法进行监督；（九）协助区市人大常委会做好街道辖区内的区市人大代表的选举、罢免、补选等工作。（十）办理区市人大常委会交办的执法检查、专项工作评议、调查研究以及其他工作。
职责清单中适用项目的记录
-/
def check_1c65f2acec7a_5 : Rule :=
  ⟨"人大街道工作委员会履行下列职责：", .role, ["宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定", "组织街道辖区内的人大代表围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题开展视察和专题调研", "联系街道辖区内的人大代表，协助人大代表提出议案或者建议、批评和意见，为人大代表执行代表职务提供服务保障", "协调并督促街道办事处、区市直属部门设在街道的机构办理人大代表建议、批评和意见", "听取和反映街道辖区内的人大代表、人民群众对各方面工作提出的建议、批评和意见", "组织街道辖区内的区市人大代表开展联系选民、向选民报告履职情况等活动，协助区市人大常委会建立代表履职档案", "开展基层立法联系工作，收集法律、法规实施中的问题和意见建议，反映人民群众立法诉求", "根据区市人大常委会监督工作安排，组织街道辖区内的人大代表听取街道办事处、区市直属部门设在街道的机构的专项工作报告，对街道执行预算、国有资产管理和执法行为等依法进行监督", "协助区市人大常委会做好街道辖区内的区市人大代表的选举、罢免、补选等工作", "办理区市人大常委会交办的执法检查、专项工作评议、调查研究以及其他工作"]⟩
theorem rule_1c65f2acec7a_5 (e : Evidence) :
    confirmed check_1c65f2acec7a_5 e = true ↔ e.sameCase = true ∧ e.common check_1c65f2acec7a_5.head = .yes ∧
      (∃ s ∈ check_1c65f2acec7a_5.items, matched check_1c65f2acec7a_5 e s = true) ∧
      (requiresAll check_1c65f2acec7a_5.mode = true → ∀ s ∈ check_1c65f2acec7a_5.items, accounted check_1c65f2acec7a_5 e s = true) :=
  confirmed_iff check_1c65f2acec7a_5 e
set_option maxRecDepth 4096 in
example : tests check_1c65f2acec7a_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十二条（节选）　任何单位和个人不得实施下列行为：（一）组织、运送无有效证件人员出入边境管理区；（二）为无有效证件人员出入边境管理区提供便利条件；（三）在边境管理区收留、安置无有效证件人员；（四）未经批准，擅自进入边境特别控制区；（五）组织、运送他人擅自进入边境特别控制区；（六）为擅自进入边境特别控制区人员提供便利条件；（七）法律、法规规定其他违反边境管理区、边境特别控制区管理的行为。
列举禁令的行为命中
-/
def check_a83d2f297a4a_22 : Rule :=
  ⟨"任何单位和个人不得实施下列行为：", .prohibited, ["组织、运送无有效证件人员出入边境管理区", "为无有效证件人员出入边境管理区提供便利条件", "在边境管理区收留、安置无有效证件人员", "未经批准，擅自进入边境特别控制区", "组织、运送他人擅自进入边境特别控制区", "为擅自进入边境特别控制区人员提供便利条件", "法律、法规规定其他违反边境管理区、边境特别控制区管理的行为"]⟩
theorem rule_a83d2f297a4a_22 (e : Evidence) :
    confirmed check_a83d2f297a4a_22 e = true ↔ e.sameCase = true ∧ e.common check_a83d2f297a4a_22.head = .yes ∧
      (∃ s ∈ check_a83d2f297a4a_22.items, matched check_a83d2f297a4a_22 e s = true) ∧
      (requiresAll check_a83d2f297a4a_22.mode = true → ∀ s ∈ check_a83d2f297a4a_22.items, accounted check_a83d2f297a4a_22 e s = true) :=
  confirmed_iff check_a83d2f297a4a_22 e
set_option maxRecDepth 4096 in
example : tests check_a83d2f297a4a_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十二条（节选）　机动车维修经营者不得实施下列行为：（一）超越备案的经营范围从事机动车维修经营；（二）擅自增减维修作业项目；（三）采取非法和不正当手段招揽业务；（四）签发虚假机动车维修竣工出厂合格证；（五）法律、法规禁止实施的其他行为。
列举禁令的行为命中
-/
def check_cf90d061170f_22 : Rule :=
  ⟨"机动车维修经营者不得实施下列行为：", .prohibited, ["超越备案的经营范围从事机动车维修经营", "擅自增减维修作业项目", "采取非法和不正当手段招揽业务", "签发虚假机动车维修竣工出厂合格证", "法律、法规禁止实施的其他行为"]⟩
theorem rule_cf90d061170f_22 (e : Evidence) :
    confirmed check_cf90d061170f_22 e = true ↔ e.sameCase = true ∧ e.common check_cf90d061170f_22.head = .yes ∧
      (∃ s ∈ check_cf90d061170f_22.items, matched check_cf90d061170f_22 e s = true) ∧
      (requiresAll check_cf90d061170f_22.mode = true → ∀ s ∈ check_cf90d061170f_22.items, accounted check_cf90d061170f_22 e s = true) :=
  confirmed_iff check_cf90d061170f_22 e
set_option maxRecDepth 4096 in
example : tests check_cf90d061170f_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十七条（节选）　邮政企业以及代办邮政业务的单位和个人不得实施下列行为：（一）拒绝办理依法应当办理的邮政业务；（二）盗窃、冒领、私自开拆、隐匿、毁弃、或者非法检查他人邮件；（三）擅自中止对用户的邮政服务；（四）搭售邮品或者限制用户使用、选择邮政服务项目；（五）擅自改变由政府定价的邮政业务资费标准、收费项目；（六）违法提供用户使用邮政服务的信息；（七）法律、法规禁止实施的其他行为。
列举禁令的行为命中
-/
def check_2a37d639f7de_27 : Rule :=
  ⟨"邮政企业以及代办邮政业务的单位和个人不得实施下列行为：", .prohibited, ["拒绝办理依法应当办理的邮政业务", "盗窃、冒领、私自开拆、隐匿、毁弃、或者非法检查他人邮件", "擅自中止对用户的邮政服务", "搭售邮品或者限制用户使用、选择邮政服务项目", "擅自改变由政府定价的邮政业务资费标准、收费项目", "违法提供用户使用邮政服务的信息", "法律、法规禁止实施的其他行为"]⟩
theorem rule_2a37d639f7de_27 (e : Evidence) :
    confirmed check_2a37d639f7de_27 e = true ↔ e.sameCase = true ∧ e.common check_2a37d639f7de_27.head = .yes ∧
      (∃ s ∈ check_2a37d639f7de_27.items, matched check_2a37d639f7de_27 e s = true) ∧
      (requiresAll check_2a37d639f7de_27.mode = true → ∀ s ∈ check_2a37d639f7de_27.items, accounted check_2a37d639f7de_27 e s = true) :=
  confirmed_iff check_2a37d639f7de_27 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十六条（节选）　快递企业及其工作人员不得实施下列行为：（一）私自开拆、隐匿、毁弃、扣留、倒卖、盗窃快件；（二）相互串通操纵市场价格，损害其他快递企业或者用户的合法权益；（三）冒用他人名称、商标标识和企业标识，扰乱市场经营秩序；（四）利用带有快递专用标识的车辆或者出租、出借带有快递专用标识的车辆从事快件运递以外的活动；（五）法律、法规禁止实施的其他行为。
列举禁令的行为命中
-/
def check_2a37d639f7de_36 : Rule :=
  ⟨"快递企业及其工作人员不得实施下列行为：", .prohibited, ["私自开拆、隐匿、毁弃、扣留、倒卖、盗窃快件", "相互串通操纵市场价格，损害其他快递企业或者用户的合法权益", "冒用他人名称、商标标识和企业标识，扰乱市场经营秩序", "利用带有快递专用标识的车辆或者出租、出借带有快递专用标识的车辆从事快件运递以外的活动", "法律、法规禁止实施的其他行为"]⟩
theorem rule_2a37d639f7de_36 (e : Evidence) :
    confirmed check_2a37d639f7de_36 e = true ↔ e.sameCase = true ∧ e.common check_2a37d639f7de_36.head = .yes ∧
      (∃ s ∈ check_2a37d639f7de_36.items, matched check_2a37d639f7de_36 e s = true) ∧
      (requiresAll check_2a37d639f7de_36.mode = true → ∀ s ∈ check_2a37d639f7de_36.items, accounted check_2a37d639f7de_36 e s = true) :=
  confirmed_iff check_2a37d639f7de_36 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十一条（节选）　协商代表应当履行下列职责：（一）收集、研究与集体协商有关的情况和资料；（二）拟定协商议题，如实向对方提供与协商有关的情况和资料；（三）参加集体协商，真实反映本方意愿，提出协商意见；（四）听取和收集本方意见，接受本方对集体协商有关问题的询问，向本方及时通报或者反馈协商情况；（五）参加集体协商争议的处理；（六）监督集体合同以及其他双方协商一致事项的履行；（七）法律、法规、规章规定的其他职责。
职责清单中适用项目的记录
-/
def check_505ecf508649_21 : Rule :=
  ⟨"协商代表应当履行下列职责：", .role, ["收集、研究与集体协商有关的情况和资料", "拟定协商议题，如实向对方提供与协商有关的情况和资料", "参加集体协商，真实反映本方意愿，提出协商意见", "听取和收集本方意见，接受本方对集体协商有关问题的询问，向本方及时通报或者反馈协商情况", "参加集体协商争议的处理", "监督集体合同以及其他双方协商一致事项的履行", "法律、法规、规章规定的其他职责"]⟩
theorem rule_505ecf508649_21 (e : Evidence) :
    confirmed check_505ecf508649_21 e = true ↔ e.sameCase = true ∧ e.common check_505ecf508649_21.head = .yes ∧
      (∃ s ∈ check_505ecf508649_21.items, matched check_505ecf508649_21 e s = true) ∧
      (requiresAll check_505ecf508649_21.mode = true → ∀ s ∈ check_505ecf508649_21.items, accounted check_505ecf508649_21 e s = true) :=
  confirmed_iff check_505ecf508649_21 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十七条（节选）　集体合同草案可以由一方起草，也可以由双方共同起草，主要包括以下内容：（一）用人单位名称、住所和双方首席协商代表姓名、职务等基本情况；（二）协商一致的劳动关系有关事项；（三）合同期限；（四）变更、解除、终止合同的条件和程序；（五）履行合同发生争议时的协商处理办法；（六）违约责任。
列举事项的分项归属
-/
def check_505ecf508649_27 : Rule :=
  ⟨"集体合同草案可以由一方起草，也可以由双方共同起草，主要包括以下内容：", .candidate, ["用人单位名称、住所和双方首席协商代表姓名、职务等基本情况", "协商一致的劳动关系有关事项", "合同期限", "变更、解除、终止合同的条件和程序", "履行合同发生争议时的协商处理办法", "违约责任"]⟩
theorem rule_505ecf508649_27 (e : Evidence) :
    confirmed check_505ecf508649_27 e = true ↔ e.sameCase = true ∧ e.common check_505ecf508649_27.head = .yes ∧
      (∃ s ∈ check_505ecf508649_27.items, matched check_505ecf508649_27 e s = true) ∧
      (requiresAll check_505ecf508649_27.mode = true → ∀ s ∈ check_505ecf508649_27.items, accounted check_505ecf508649_27 e s = true) :=
  confirmed_iff check_505ecf508649_27 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十七条（节选）　集贸市场、集中经营区的开办者或者食品柜台的出租者、展销会的举办者应当履行以下职责：（一）查验食品经营者的登记证、备案卡和从业人员有效健康证明；（二）检查食品经营者的生产经营环境和条件，发现有违反食品安全相关规定的，应当及时制止并报告市场监督管理部门；（三）举办临时性食品展销活动，应当提前五日向所在地县（市、区）市场监督管理部门备案；（四）建立食品经营者档案，记载食品经营者的基本情况、经营项目、商品信息、不良信用记录等，指导并督促食品经营者建立生产经营台账，执行食品安全制度。
职责清单中适用项目的记录
-/
def check_60dd0b435128_17 : Rule :=
  ⟨"集贸市场、集中经营区的开办者或者食品柜台的出租者、展销会的举办者应当履行以下职责：", .role, ["查验食品经营者的登记证、备案卡和从业人员有效健康证明", "检查食品经营者的生产经营环境和条件，发现有违反食品安全相关规定的，应当及时制止并报告市场监督管理部门", "举办临时性食品展销活动，应当提前五日向所在地县（市、区）市场监督管理部门备案", "建立食品经营者档案，记载食品经营者的基本情况、经营项目、商品信息、不良信用记录等，指导并督促食品经营者建立生产经营台账，执行食品安全制度"]⟩
theorem rule_60dd0b435128_17 (e : Evidence) :
    confirmed check_60dd0b435128_17 e = true ↔ e.sameCase = true ∧ e.common check_60dd0b435128_17.head = .yes ∧
      (∃ s ∈ check_60dd0b435128_17.items, matched check_60dd0b435128_17 e s = true) ∧
      (requiresAll check_60dd0b435128_17.mode = true → ∀ s ∈ check_60dd0b435128_17.items, accounted check_60dd0b435128_17 e s = true) :=
  confirmed_iff check_60dd0b435128_17 e
set_option maxRecDepth 4096 in
example : tests check_60dd0b435128_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
