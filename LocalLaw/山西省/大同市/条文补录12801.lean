import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第九条（节选）　市人民代表大会常务委员会实施法律监督的范围和内容：（一）市人民政府发布的规章、决定、命令；（二）县、区人民代表大会及其常务委员会作出的决议、决定。
列举事项的分项归属
-/
def check_d204bd00ac2f_9 : Rule :=
  ⟨"市人民代表大会常务委员会实施法律监督的范围和内容：", .candidate, ["市人民政府发布的规章、决定、命令", "县、区人民代表大会及其常务委员会作出的决议、决定"]⟩
theorem rule_d204bd00ac2f_9 (e : Evidence) :
    confirmed check_d204bd00ac2f_9 e = true ↔ e.sameCase = true ∧ e.common check_d204bd00ac2f_9.head = .yes ∧
      (∃ s ∈ check_d204bd00ac2f_9.items, matched check_d204bd00ac2f_9 e s = true) ∧
      (requiresAll check_d204bd00ac2f_9.mode = true → ∀ s ∈ check_d204bd00ac2f_9.items, accounted check_d204bd00ac2f_9 e s = true) :=
  confirmed_iff check_d204bd00ac2f_9 e
set_option maxRecDepth 4096 in
example : tests check_d204bd00ac2f_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十条（节选）　市人民代表大会常务委员会实施工作监督的范围和内容：（一）市人民政府、市中级人民法院和市人民检察院及其他有关部门遵守和执行宪法、法律、行政法规、地方性法规、上级和本级人民代表大会及其常务委员会决议、决定的情况；（二）市人民代表大会通过的市人民政府工作报告、市中级人民法院工作报告和市人民检察院工作报告的执行情况；（三）市人民代表大会通过的国民经济和社会发展计划、财政预算的执行情况，国民经济和社会发展计划、财政预算的调整或者部分变更及其执行情况；（四）市人民政府管理的预算外资金的使用情况；（五）关系经济社会改革发展稳定中的重大事项；（六）办理市人民代表大会及其常务委员会交办的代表提出的建议、批评、意见的情况；（七）市人民代表大会常务委员会应当实施工作监督的其他事项。
列举事项的分项归属
-/
def check_d204bd00ac2f_10 : Rule :=
  ⟨"市人民代表大会常务委员会实施工作监督的范围和内容：", .candidate, ["市人民政府、市中级人民法院和市人民检察院及其他有关部门遵守和执行宪法、法律、行政法规、地方性法规、上级和本级人民代表大会及其常务委员会决议、决定的情况", "市人民代表大会通过的市人民政府工作报告、市中级人民法院工作报告和市人民检察院工作报告的执行情况", "市人民代表大会通过的国民经济和社会发展计划、财政预算的执行情况，国民经济和社会发展计划、财政预算的调整或者部分变更及其执行情况", "市人民政府管理的预算外资金的使用情况", "关系经济社会改革发展稳定中的重大事项", "办理市人民代表大会及其常务委员会交办的代表提出的建议、批评、意见的情况", "市人民代表大会常务委员会应当实施工作监督的其他事项"]⟩
theorem rule_d204bd00ac2f_10 (e : Evidence) :
    confirmed check_d204bd00ac2f_10 e = true ↔ e.sameCase = true ∧ e.common check_d204bd00ac2f_10.head = .yes ∧
      (∃ s ∈ check_d204bd00ac2f_10.items, matched check_d204bd00ac2f_10 e s = true) ∧
      (requiresAll check_d204bd00ac2f_10.mode = true → ∀ s ∈ check_d204bd00ac2f_10.items, accounted check_d204bd00ac2f_10 e s = true) :=
  confirmed_iff check_d204bd00ac2f_10 e
set_option maxRecDepth 4096 in
example : tests check_d204bd00ac2f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第二十七条（节选）　市人民代表大会常务委员会对决算草案和预算执行情况报告重点审查的内容包括:（一）预算收支平衡情况;（二）重点支出的安排和资金到位情况;（三）预算超收收入的安排和使用情况;（四）市人民代表大会关于批准预算的决议的执行情况；（五）市人民政府财政部门按照批准的年度预算，向预算单位批复预算和资金拨付情况；（六）部门预算的执行情况及部门预算中专项资金的使用情况；（七）各类转移支付情况，包括上级财政返还、补助和补助下级支出情况；（八）总预备费的使用和上年结余资金情况；（九）实行政府采购和国库集中支付的情况；（十）有预算支出的本级重点建设项目的资金使用情况；（十一）本级财政年度国债转贷、外国政府和国际金融组织贷款的安排使用情况和当年偿还借贷余额情况。
列举事项的分项归属
-/
def check_d204bd00ac2f_27 : Rule :=
  ⟨"市人民代表大会常务委员会对决算草案和预算执行情况报告重点审查的内容包括:", .candidate, ["预算收支平衡情况", "重点支出的安排和资金到位情况", "预算超收收入的安排和使用情况", "市人民代表大会关于批准预算的决议的执行情况", "市人民政府财政部门按照批准的年度预算，向预算单位批复预算和资金拨付情况", "部门预算的执行情况及部门预算中专项资金的使用情况", "各类转移支付情况，包括上级财政返还、补助和补助下级支出情况", "总预备费的使用和上年结余资金情况", "实行政府采购和国库集中支付的情况", "有预算支出的本级重点建设项目的资金使用情况", "本级财政年度国债转贷、外国政府和国际金融组织贷款的安排使用情况和当年偿还借贷余额情况"]⟩
theorem rule_d204bd00ac2f_27 (e : Evidence) :
    confirmed check_d204bd00ac2f_27 e = true ↔ e.sameCase = true ∧ e.common check_d204bd00ac2f_27.head = .yes ∧
      (∃ s ∈ check_d204bd00ac2f_27.items, matched check_d204bd00ac2f_27 e s = true) ∧
      (requiresAll check_d204bd00ac2f_27.mode = true → ∀ s ∈ check_d204bd00ac2f_27.items, accounted check_d204bd00ac2f_27 e s = true) :=
  confirmed_iff check_d204bd00ac2f_27 e
set_option maxRecDepth 4096 in
example : tests check_d204bd00ac2f_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十条（节选）　质询的范围：（一）实施宪法、法律、行政法规和地方性法规方面的重大问题；（二）执行上级和本市人民代表大会及其常务委员会决议、决定方面的重大问题；（三）执行国民经济和社会发展计划方面的重大问题；（四）执行财政预算方面的重大问题；（五）国家机关主要负责人严重失职、渎职的问题；（六）其他需要质询的事项。
列举事项的分项归属
-/
def check_d204bd00ac2f_60 : Rule :=
  ⟨"质询的范围：", .candidate, ["实施宪法、法律、行政法规和地方性法规方面的重大问题", "执行上级和本市人民代表大会及其常务委员会决议、决定方面的重大问题", "执行国民经济和社会发展计划方面的重大问题", "执行财政预算方面的重大问题", "国家机关主要负责人严重失职、渎职的问题", "其他需要质询的事项"]⟩
theorem rule_d204bd00ac2f_60 (e : Evidence) :
    confirmed check_d204bd00ac2f_60 e = true ↔ e.sameCase = true ∧ e.common check_d204bd00ac2f_60.head = .yes ∧
      (∃ s ∈ check_d204bd00ac2f_60.items, matched check_d204bd00ac2f_60 e s = true) ∧
      (requiresAll check_d204bd00ac2f_60.mode = true → ∀ s ∈ check_d204bd00ac2f_60.items, accounted check_d204bd00ac2f_60 e s = true) :=
  confirmed_iff check_d204bd00ac2f_60 e
set_option maxRecDepth 4096 in
example : tests check_d204bd00ac2f_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十六条（节选）　常务主席会议处理下列事项：（一）对属于主席团职权范围内的事项向主席团提出建议，并对会议日程作必要调整；（二）召开各代表团团长会议，听取各代表团对各项议案和其他事项的审议意见，或者就有关议案的重大问题进行讨论，还可以就重大问题召集代表团推选的代表进行讨论，并将讨论的情况和建议向主席团报告；（三）向主席团提出建议，召开全体会议就议案和有关报告进行大会发言；（四）根据主席团的授权，处理主席团职权范围内的其他事项。
列举事项的分项归属
-/
def check_c1021ec9d121_16 : Rule :=
  ⟨"常务主席会议处理下列事项：", .candidate, ["对属于主席团职权范围内的事项向主席团提出建议，并对会议日程作必要调整", "召开各代表团团长会议，听取各代表团对各项议案和其他事项的审议意见，或者就有关议案的重大问题进行讨论，还可以就重大问题召集代表团推选的代表进行讨论，并将讨论的情况和建议向主席团报告", "向主席团提出建议，召开全体会议就议案和有关报告进行大会发言", "根据主席团的授权，处理主席团职权范围内的其他事项"]⟩
theorem rule_c1021ec9d121_16 (e : Evidence) :
    confirmed check_c1021ec9d121_16 e = true ↔ e.sameCase = true ∧ e.common check_c1021ec9d121_16.head = .yes ∧
      (∃ s ∈ check_c1021ec9d121_16.items, matched check_c1021ec9d121_16 e s = true) ∧
      (requiresAll check_c1021ec9d121_16.mode = true → ∀ s ∈ check_c1021ec9d121_16.items, accounted check_c1021ec9d121_16 e s = true) :=
  confirmed_iff check_c1021ec9d121_16 e
set_option maxRecDepth 4096 in
example : tests check_c1021ec9d121_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第八条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止或者解释本市的地方性法规的事项；（二）需要由市人民代表大会及其常务委员会作出决定或者决议的重大问题的事项；（三）应当由市人民代表大会及其常务委员会决定或者批准的其他事项。
列举事项的分项归属
-/
def check_d7a4c312e6e7_8 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止或者解释本市的地方性法规的事项", "需要由市人民代表大会及其常务委员会作出决定或者决议的重大问题的事项", "应当由市人民代表大会及其常务委员会决定或者批准的其他事项"]⟩
theorem rule_d7a4c312e6e7_8 (e : Evidence) :
    confirmed check_d7a4c312e6e7_8 e = true ↔ e.sameCase = true ∧ e.common check_d7a4c312e6e7_8.head = .yes ∧
      (∃ s ∈ check_d7a4c312e6e7_8.items, matched check_d7a4c312e6e7_8 e s = true) ∧
      (requiresAll check_d7a4c312e6e7_8.mode = true → ∀ s ∈ check_d7a4c312e6e7_8.items, accounted check_d7a4c312e6e7_8 e s = true) :=
  confirmed_iff check_d7a4c312e6e7_8 e
set_option maxRecDepth 4096 in
example : tests check_d7a4c312e6e7_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十五条（节选）　下列事项可以作为质询案提出：（一）实施宪法、法律、行政法规和地方性法规方面的事项；（二）贯彻国家方针、政策方面的事项；（三）执行上级和本级人民代表大会及其常务委员会决议、决定方面的事项；（四）重大决策和工作方面的事项；（五）重大失职和渎职的事项；（六）其他需要质询的事项。
列举事项的分项归属
-/
def check_d7a4c312e6e7_25 : Rule :=
  ⟨"下列事项可以作为质询案提出：", .candidate, ["实施宪法、法律、行政法规和地方性法规方面的事项", "贯彻国家方针、政策方面的事项", "执行上级和本级人民代表大会及其常务委员会决议、决定方面的事项", "重大决策和工作方面的事项", "重大失职和渎职的事项", "其他需要质询的事项"]⟩
theorem rule_d7a4c312e6e7_25 (e : Evidence) :
    confirmed check_d7a4c312e6e7_25 e = true ↔ e.sameCase = true ∧ e.common check_d7a4c312e6e7_25.head = .yes ∧
      (∃ s ∈ check_d7a4c312e6e7_25.items, matched check_d7a4c312e6e7_25 e s = true) ∧
      (requiresAll check_d7a4c312e6e7_25.mode = true → ∀ s ∈ check_d7a4c312e6e7_25.items, accounted check_d7a4c312e6e7_25 e s = true) :=
  confirmed_iff check_d7a4c312e6e7_25 e
set_option maxRecDepth 4096 in
example : tests check_d7a4c312e6e7_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十条（节选）　县（区）人民政府交通运输主管部门及依法授权的农村公路养护管理机构，具体负责本行政区域内农村公路的日常养护管理工作：（一）负责拟定农村公路养护建议计划，按照批准的计划组织实施；（二）组织农村公路养护工程的招投标和发包工作；（三）对农村公路养护质量进行日常检查；（四）负责农村公路路政管理和路产路权保护；（五）协调指导乡（镇）人民政府及村民委员会做好农村公路及其附属设施的保护工作。
列举事项的分项归属
-/
def check_fdc9dd0261d6_10 : Rule :=
  ⟨"县（区）人民政府交通运输主管部门及依法授权的农村公路养护管理机构，具体负责本行政区域内农村公路的日常养护管理工作：", .candidate, ["负责拟定农村公路养护建议计划，按照批准的计划组织实施", "组织农村公路养护工程的招投标和发包工作", "对农村公路养护质量进行日常检查", "负责农村公路路政管理和路产路权保护", "协调指导乡（镇）人民政府及村民委员会做好农村公路及其附属设施的保护工作"]⟩
theorem rule_fdc9dd0261d6_10 (e : Evidence) :
    confirmed check_fdc9dd0261d6_10 e = true ↔ e.sameCase = true ∧ e.common check_fdc9dd0261d6_10.head = .yes ∧
      (∃ s ∈ check_fdc9dd0261d6_10.items, matched check_fdc9dd0261d6_10 e s = true) ∧
      (requiresAll check_fdc9dd0261d6_10.mode = true → ∀ s ∈ check_fdc9dd0261d6_10.items, accounted check_fdc9dd0261d6_10 e s = true) :=
  confirmed_iff check_fdc9dd0261d6_10 e
set_option maxRecDepth 4096 in
example : tests check_fdc9dd0261d6_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第十二条（节选）　下列事项由业主共同决定：（一）制定和修改业主大会议事规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会成员；（四）选聘和解聘物业服务企业；（五）筹集和使用专项维修资金；（六）改建、重建建筑物及其附属设施；（七）有关共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_e3545483c009_12 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改业主大会议事规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会成员", "选聘和解聘物业服务企业", "筹集和使用专项维修资金", "改建、重建建筑物及其附属设施", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_e3545483c009_12 (e : Evidence) :
    confirmed check_e3545483c009_12 e = true ↔ e.sameCase = true ∧ e.common check_e3545483c009_12.head = .yes ∧
      (∃ s ∈ check_e3545483c009_12.items, matched check_e3545483c009_12 e s = true) ∧
      (requiresAll check_e3545483c009_12.mode = true → ∀ s ∈ check_e3545483c009_12.items, accounted check_e3545483c009_12 e s = true) :=
  confirmed_iff check_e3545483c009_12 e
set_option maxRecDepth 4096 in
example : tests check_e3545483c009_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
