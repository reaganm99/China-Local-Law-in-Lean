import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第八条（节选）　常务委员会审议下列事项，并可以作出决议或决定:（一）本省政治、经济、教育、科学、文化、卫生、体育、环境和资源保护、民政、民族、宗教、侨务等工作的重大事项;（二）本省国民经济和社会发展计划的部分变更及预算的调整方案;（三）省本级财政决算草案;（四）省人民政府、省高级人民法院、省人民检察院的专项工作报告;（五）被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的决定、命令、规章，省高级人民法院、省人民检察院的规定、办法，下一级人民代表大会及其常务委员会的决议、决定;（六）提请省人民代表大会审议的常务委员会工作报告;（七）常务委员会组成人员依法提出的质询案;（八）省人民代表大会主席团交付审议的事项;（九）主任会议提请的地方性法规解释文件和拟提请省人民代表大会审议的地方性法规案;（十）授予荣誉称号;（十一）需由常务委员会审议的其他事项。
列举事项的分项归属
-/
def check_091aa65d4696_8 : Rule :=
  ⟨"常务委员会审议下列事项，并可以作出决议或决定:", .candidate, ["本省政治、经济、教育、科学、文化、卫生、体育、环境和资源保护、民政、民族、宗教、侨务等工作的重大事项", "本省国民经济和社会发展计划的部分变更及预算的调整方案", "省本级财政决算草案", "省人民政府、省高级人民法院、省人民检察院的专项工作报告", "被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的决定、命令、规章，省高级人民法院、省人民检察院的规定、办法，下一级人民代表大会及其常务委员会的决议、决定", "提请省人民代表大会审议的常务委员会工作报告", "常务委员会组成人员依法提出的质询案", "省人民代表大会主席团交付审议的事项", "主任会议提请的地方性法规解释文件和拟提请省人民代表大会审议的地方性法规案", "授予荣誉称号", "需由常务委员会审议的其他事项"]⟩
theorem rule_091aa65d4696_8 (e : Evidence) :
    confirmed check_091aa65d4696_8 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_8.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_8.items, matched check_091aa65d4696_8 e s = true) ∧
      (requiresAll check_091aa65d4696_8.mode = true → ∀ s ∈ check_091aa65d4696_8.items, accounted check_091aa65d4696_8 e s = true) :=
  confirmed_iff check_091aa65d4696_8 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十条（节选）　监督的主要内容是:（一）执行宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定的情况;（二）执行省人民代表大会通过的国民经济和社会发展计划、财政预算的情况;（三）对全国人民代表大会代表、省人民代表大会代表和人民群众对省人民政府及其所属工作部门、省高级人民法院、省人民检察院及其工作人员的申诉和意见的办理情况;（四）省人民代表大会及其常务委员会选举或者任命的国家机关工作人员履行职责和廉政的情况;（五）对省人民代表大会代表提出的议案、建议、批评和意见的办理情况;（六）需由常务委员会监督的其他事项。
列举事项的分项归属
-/
def check_091aa65d4696_10 : Rule :=
  ⟨"监督的主要内容是:", .candidate, ["执行宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定的情况", "执行省人民代表大会通过的国民经济和社会发展计划、财政预算的情况", "对全国人民代表大会代表、省人民代表大会代表和人民群众对省人民政府及其所属工作部门、省高级人民法院、省人民检察院及其工作人员的申诉和意见的办理情况", "省人民代表大会及其常务委员会选举或者任命的国家机关工作人员履行职责和廉政的情况", "对省人民代表大会代表提出的议案、建议、批评和意见的办理情况", "需由常务委员会监督的其他事项"]⟩
theorem rule_091aa65d4696_10 (e : Evidence) :
    confirmed check_091aa65d4696_10 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_10.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_10.items, matched check_091aa65d4696_10 e s = true) ∧
      (requiresAll check_091aa65d4696_10.mode = true → ∀ s ∈ check_091aa65d4696_10.items, accounted check_091aa65d4696_10 e s = true) :=
  confirmed_iff check_091aa65d4696_10 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十八条（节选）　主任会议处理常务委员会的重要日常工作:（一）提出常务委员会的工作规划和年度工作计划;（二）决定常务委员会会议的会期，拟定会议议程草案;（三）决定交由有关专门委员会审议的议案和提请常务委员会会议审议的地方性法规案、任免案和其他议案;（四）听取省人民政府及其所属工作部门、省高级人民法院、省人民检察院的专题工作汇报;（五）决定质询案的答复形式;（六）研究专门委员会、工作委员会、办公厅、研究室、信访局下属机构设置等重要事项;（七）指导和协调各专门委员会的日常工作;（八）处理常务委员会的其他重要日常工作。
列举事项的分项归属
-/
def check_091aa65d4696_38 : Rule :=
  ⟨"主任会议处理常务委员会的重要日常工作:", .candidate, ["提出常务委员会的工作规划和年度工作计划", "决定常务委员会会议的会期，拟定会议议程草案", "决定交由有关专门委员会审议的议案和提请常务委员会会议审议的地方性法规案、任免案和其他议案", "听取省人民政府及其所属工作部门、省高级人民法院、省人民检察院的专题工作汇报", "决定质询案的答复形式", "研究专门委员会、工作委员会、办公厅、研究室、信访局下属机构设置等重要事项", "指导和协调各专门委员会的日常工作", "处理常务委员会的其他重要日常工作"]⟩
theorem rule_091aa65d4696_38 (e : Evidence) :
    confirmed check_091aa65d4696_38 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_38.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_38.items, matched check_091aa65d4696_38 e s = true) ∧
      (requiresAll check_091aa65d4696_38.mode = true → ∀ s ∈ check_091aa65d4696_38.items, accounted check_091aa65d4696_38 e s = true) :=
  confirmed_iff check_091aa65d4696_38 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十五条（节选）　专门委员会的主要职责是:（一）审议省人民代表大会主席团或常务委员会主任会议交付的议案，提出审议报告;（二）向省人民代表大会主席团或常务委员会提出属于省人民代表大会或常务委员会职权范围内的议案;（三）负责起草、组织起草和审议地方性法规案;（四）审议常务委员会交付的被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的决定、命令，省高级人民法院、省人民检察院的规定、办法，下一级人民代表大会及其常务委员会的决议和决定，提出审议报告;（五）具体组织实施常务委员会对宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定的执行情况的检查;（六）有关专门委员会审议常务委员会交付的被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的规章，提出审议报告；（七）有关专门委员会审议较大的市的人民代表大会及其常务委员会报请常务委员会批准的有关地方性法规，提出审议报告;（八）对属于省人民代表大会及其常务委员会职权范围内同本委员会有关的问题进行调查研究，提出建议;（九）审议省人民代表大会主席团或常务委员会主任会议交付的同本委员会有关的质询案，听取受质询机关对质询案的答复，必要时向省人民代表大会主席团或常务委员会提出报告;（十）需由专门委员会承办的其他事项。
职责清单中适用项目的记录
-/
def check_091aa65d4696_45 : Rule :=
  ⟨"专门委员会的主要职责是:", .role, ["审议省人民代表大会主席团或常务委员会主任会议交付的议案，提出审议报告", "向省人民代表大会主席团或常务委员会提出属于省人民代表大会或常务委员会职权范围内的议案", "负责起草、组织起草和审议地方性法规案", "审议常务委员会交付的被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的决定、命令，省高级人民法院、省人民检察院的规定、办法，下一级人民代表大会及其常务委员会的决议和决定，提出审议报告", "具体组织实施常务委员会对宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定的执行情况的检查", "有关专门委员会审议常务委员会交付的被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的规章，提出审议报告", "有关专门委员会审议较大的市的人民代表大会及其常务委员会报请常务委员会批准的有关地方性法规，提出审议报告", "对属于省人民代表大会及其常务委员会职权范围内同本委员会有关的问题进行调查研究，提出建议", "审议省人民代表大会主席团或常务委员会主任会议交付的同本委员会有关的质询案，听取受质询机关对质询案的答复，必要时向省人民代表大会主席团或常务委员会提出报告", "需由专门委员会承办的其他事项"]⟩
theorem rule_091aa65d4696_45 (e : Evidence) :
    confirmed check_091aa65d4696_45 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_45.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_45.items, matched check_091aa65d4696_45 e s = true) ∧
      (requiresAll check_091aa65d4696_45.mode = true → ∀ s ∈ check_091aa65d4696_45.items, accounted check_091aa65d4696_45 e s = true) :=
  confirmed_iff check_091aa65d4696_45 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十七条（节选）　工作委员会的主要职责是:（一）负责起草、组织起草和研究地方性法规案;（二）审查常务委员会或主任会议交付的被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的决定、命令，省高级人民法院、省人民检察院的规定、办法，下一级人民代表大会及其常务委员会的决议和决定，提出审查报告;（三）具体组织实施常务委员会对宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定的执行情况的检查;（四）办理省人民代表大会代表提出的有关议案、建议、批评和意见;（五）对属于省人民代表大会及其常务委员会职权范围内同本委员会有关的问题进行调查研究，提出建议;（六）有关工作委员会承办与全国人民代表大会代表、省人民代表大会代表的联系事宜、代表的来信来访以及人事任免、代表视察、换届选举等事宜;（七）需由工作委员会承办的其他事项。
职责清单中适用项目的记录
-/
def check_091aa65d4696_47 : Rule :=
  ⟨"工作委员会的主要职责是:", .role, ["负责起草、组织起草和研究地方性法规案", "审查常务委员会或主任会议交付的被认为同宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定相抵触的省人民政府的决定、命令，省高级人民法院、省人民检察院的规定、办法，下一级人民代表大会及其常务委员会的决议和决定，提出审查报告", "具体组织实施常务委员会对宪法、法律、行政法规、全国人民代表大会及其常务委员会决议、决定和省人民代表大会及其常务委员会通过的地方性法规、决议、决定的执行情况的检查", "办理省人民代表大会代表提出的有关议案、建议、批评和意见", "对属于省人民代表大会及其常务委员会职权范围内同本委员会有关的问题进行调查研究，提出建议", "有关工作委员会承办与全国人民代表大会代表、省人民代表大会代表的联系事宜、代表的来信来访以及人事任免、代表视察、换届选举等事宜", "需由工作委员会承办的其他事项"]⟩
theorem rule_091aa65d4696_47 (e : Evidence) :
    confirmed check_091aa65d4696_47 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_47.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_47.items, matched check_091aa65d4696_47 e s = true) ∧
      (requiresAll check_091aa65d4696_47.mode = true → ∀ s ∈ check_091aa65d4696_47.items, accounted check_091aa65d4696_47 e s = true) :=
  confirmed_iff check_091aa65d4696_47 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_47 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十九条（节选）　办公厅的主要职责是:（一）承办省人民代表大会会议的有关筹备工作，常务委员会会议、主任会议、秘书长会议的会务、资料工作;（二）负责常务委员会有关报告、文件等文稿的起草;（三）受理人民群众对省人民政府及其所属工作部门、省高级人民法院、省人民检察院及其工作人员的申诉和意见;（四）处理常务委员会会议期间常务委员会组成人员提出的建议、批评和意见;（五）需由办公厅承办的其他事项。
职责清单中适用项目的记录
-/
def check_091aa65d4696_49 : Rule :=
  ⟨"办公厅的主要职责是:", .role, ["承办省人民代表大会会议的有关筹备工作，常务委员会会议、主任会议、秘书长会议的会务、资料工作", "负责常务委员会有关报告、文件等文稿的起草", "受理人民群众对省人民政府及其所属工作部门、省高级人民法院、省人民检察院及其工作人员的申诉和意见", "处理常务委员会会议期间常务委员会组成人员提出的建议、批评和意见", "需由办公厅承办的其他事项"]⟩
theorem rule_091aa65d4696_49 (e : Evidence) :
    confirmed check_091aa65d4696_49 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_49.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_49.items, matched check_091aa65d4696_49 e s = true) ∧
      (requiresAll check_091aa65d4696_49.mode = true → ∀ s ∈ check_091aa65d4696_49.items, accounted check_091aa65d4696_49 e s = true) :=
  confirmed_iff check_091aa65d4696_49 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_49 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第五十条（节选）　研究室的主要职责是:（一）负责人民代表大会制度理论和人大工作的调查研究与宣传;（二）负责常务委员会有关报告、文件等文稿的起草;（三）组织和承办省人民代表大会、常务委员会会议以及其他重大活动的宣传报道;（四）编辑和发行刊物，收集和整理有关资料;（五）需由研究室承办的其他事项。
职责清单中适用项目的记录
-/
def check_091aa65d4696_50 : Rule :=
  ⟨"研究室的主要职责是:", .role, ["负责人民代表大会制度理论和人大工作的调查研究与宣传", "负责常务委员会有关报告、文件等文稿的起草", "组织和承办省人民代表大会、常务委员会会议以及其他重大活动的宣传报道", "编辑和发行刊物，收集和整理有关资料", "需由研究室承办的其他事项"]⟩
theorem rule_091aa65d4696_50 (e : Evidence) :
    confirmed check_091aa65d4696_50 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_50.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_50.items, matched check_091aa65d4696_50 e s = true) ∧
      (requiresAll check_091aa65d4696_50.mode = true → ∀ s ∈ check_091aa65d4696_50.items, accounted check_091aa65d4696_50 e s = true) :=
  confirmed_iff check_091aa65d4696_50 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_50 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第五十一条（节选）　信访局的主要职责是:（一）受理、接待人民群众来信、来访;（二）办理属于常务委员会职权范围内的信访事项;（三）办理全国人民代表大会常务委员会交办、转办的信访事项;（四）需由信访局承办的其他事项。
职责清单中适用项目的记录
-/
def check_091aa65d4696_51 : Rule :=
  ⟨"信访局的主要职责是:", .role, ["受理、接待人民群众来信、来访", "办理属于常务委员会职权范围内的信访事项", "办理全国人民代表大会常务委员会交办、转办的信访事项", "需由信访局承办的其他事项"]⟩
theorem rule_091aa65d4696_51 (e : Evidence) :
    confirmed check_091aa65d4696_51 e = true ↔ e.sameCase = true ∧ e.common check_091aa65d4696_51.head = .yes ∧
      (∃ s ∈ check_091aa65d4696_51.items, matched check_091aa65d4696_51 e s = true) ∧
      (requiresAll check_091aa65d4696_51.mode = true → ∀ s ∈ check_091aa65d4696_51.items, accounted check_091aa65d4696_51 e s = true) :=
  confirmed_iff check_091aa65d4696_51 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_51 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十七条（节选）　常务主席会议处理下列事项：（一）对属于主席团职权范围内的事项向主席团提出建议，并对会议日程作必要调整；（二）召开各代表团团长会议，听取各代表团对各项议案和其他事项的审议意见，或者就有关议案的重大问题进行讨论，还可以就重大问题召集代表团推选的代表进行讨论，并将讨论的情况和建议向主席团报告；（三）向主席团提出建议，召开全体会议就议案和有关报告进行大会发言；（四）根据主席团的授权，处理主席团职权范围内的其他事项。
列举事项的分项归属
-/
def check_0e2a86c0d302_17 : Rule :=
  ⟨"常务主席会议处理下列事项：", .candidate, ["对属于主席团职权范围内的事项向主席团提出建议，并对会议日程作必要调整", "召开各代表团团长会议，听取各代表团对各项议案和其他事项的审议意见，或者就有关议案的重大问题进行讨论，还可以就重大问题召集代表团推选的代表进行讨论，并将讨论的情况和建议向主席团报告", "向主席团提出建议，召开全体会议就议案和有关报告进行大会发言", "根据主席团的授权，处理主席团职权范围内的其他事项"]⟩
theorem rule_0e2a86c0d302_17 (e : Evidence) :
    confirmed check_0e2a86c0d302_17 e = true ↔ e.sameCase = true ∧ e.common check_0e2a86c0d302_17.head = .yes ∧
      (∃ s ∈ check_0e2a86c0d302_17.items, matched check_0e2a86c0d302_17 e s = true) ∧
      (requiresAll check_0e2a86c0d302_17.mode = true → ∀ s ∈ check_0e2a86c0d302_17.items, accounted check_0e2a86c0d302_17 e s = true) :=
  confirmed_iff check_0e2a86c0d302_17 e
set_option maxRecDepth 4096 in
example : tests check_0e2a86c0d302_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第七条（节选）　集体合同的内容包括:（一）劳动报酬;（二）工作时间;（三）休息休假;（四）保险福利;（五）职业培训;（六）劳动安全卫生;（七）女职工和未成年工的特殊保护;（八）职工下岗及经济性裁减人员的条件和程序;（九）集体合同的期限;（十）双方的权利和义务;（十一）因履行集体合同发生争议的处理;（十二）违约责任;（十三）双方认为应约定的其他内容。
列举事项的分项归属
-/
def check_ba35a0ef2261_7 : Rule :=
  ⟨"集体合同的内容包括:", .candidate, ["劳动报酬", "工作时间", "休息休假", "保险福利", "职业培训", "劳动安全卫生", "女职工和未成年工的特殊保护", "职工下岗及经济性裁减人员的条件和程序", "集体合同的期限", "双方的权利和义务", "因履行集体合同发生争议的处理", "违约责任", "双方认为应约定的其他内容"]⟩
theorem rule_ba35a0ef2261_7 (e : Evidence) :
    confirmed check_ba35a0ef2261_7 e = true ↔ e.sameCase = true ∧ e.common check_ba35a0ef2261_7.head = .yes ∧
      (∃ s ∈ check_ba35a0ef2261_7.items, matched check_ba35a0ef2261_7 e s = true) ∧
      (requiresAll check_ba35a0ef2261_7.mode = true → ∀ s ∈ check_ba35a0ef2261_7.items, accounted check_ba35a0ef2261_7 e s = true) :=
  confirmed_iff check_ba35a0ef2261_7 e
set_option maxRecDepth 4096 in
example : tests check_ba35a0ef2261_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第九条（节选）　选区选举工作组的职责：（一）划分选民小组；（二）组织选民学习选举法、本细则和有关选举的规定；（三）办理选民登记，发选民证；（四）组织选民提名推荐、酝酿、协商代表候选人，向选举委员会汇报选民的意见；（五）监制票箱，组织投票选举；（六）协同选举委员会派出的人员主持本选区的投票选举，统计选票，向选举委员会报告选举结果。
职责清单中适用项目的记录
-/
def check_4d4f4eb0ccae_9 : Rule :=
  ⟨"选区选举工作组的职责：", .role, ["划分选民小组", "组织选民学习选举法、本细则和有关选举的规定", "办理选民登记，发选民证", "组织选民提名推荐、酝酿、协商代表候选人，向选举委员会汇报选民的意见", "监制票箱，组织投票选举", "协同选举委员会派出的人员主持本选区的投票选举，统计选票，向选举委员会报告选举结果"]⟩
theorem rule_4d4f4eb0ccae_9 (e : Evidence) :
    confirmed check_4d4f4eb0ccae_9 e = true ↔ e.sameCase = true ∧ e.common check_4d4f4eb0ccae_9.head = .yes ∧
      (∃ s ∈ check_4d4f4eb0ccae_9.items, matched check_4d4f4eb0ccae_9 e s = true) ∧
      (requiresAll check_4d4f4eb0ccae_9.mode = true → ∀ s ∈ check_4d4f4eb0ccae_9.items, accounted check_4d4f4eb0ccae_9 e s = true) :=
  confirmed_iff check_4d4f4eb0ccae_9 e
set_option maxRecDepth 4096 in
example : tests check_4d4f4eb0ccae_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十条（节选）　选民小组的职责：（一）召集选民学习选举法、本细则和有关选举的规定；（二）召集选民提名推荐、酝酿、协商代表候选人，介绍代表候选人的情况，向选区选举工作组汇报选民的意见；（三）召集选民参加投票选举。
职责清单中适用项目的记录
-/
def check_4d4f4eb0ccae_10 : Rule :=
  ⟨"选民小组的职责：", .role, ["召集选民学习选举法、本细则和有关选举的规定", "召集选民提名推荐、酝酿、协商代表候选人，介绍代表候选人的情况，向选区选举工作组汇报选民的意见", "召集选民参加投票选举"]⟩
theorem rule_4d4f4eb0ccae_10 (e : Evidence) :
    confirmed check_4d4f4eb0ccae_10 e = true ↔ e.sameCase = true ∧ e.common check_4d4f4eb0ccae_10.head = .yes ∧
      (∃ s ∈ check_4d4f4eb0ccae_10.items, matched check_4d4f4eb0ccae_10 e s = true) ∧
      (requiresAll check_4d4f4eb0ccae_10.mode = true → ∀ s ∈ check_4d4f4eb0ccae_10.items, accounted check_4d4f4eb0ccae_10 e s = true) :=
  confirmed_iff check_4d4f4eb0ccae_10 e
set_option maxRecDepth 4096 in
example : tests check_4d4f4eb0ccae_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十八条（节选）　改变或者撤销法规、规章的权限是：（一）省人民代表大会有权改变或者撤销其常务委员会制定和批准的不适当的法规；（二）省、设区的市的人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章；（三）省人民政府有权改变或者撤销设区的市人民政府制定的不适当的规章。
列举事项的分项归属
-/
def check_5801dd930fe3_88 : Rule :=
  ⟨"改变或者撤销法规、规章的权限是：", .candidate, ["省人民代表大会有权改变或者撤销其常务委员会制定和批准的不适当的法规", "省、设区的市的人民代表大会常务委员会有权撤销本级人民政府制定的不适当的规章", "省人民政府有权改变或者撤销设区的市人民政府制定的不适当的规章"]⟩
theorem rule_5801dd930fe3_88 (e : Evidence) :
    confirmed check_5801dd930fe3_88 e = true ↔ e.sameCase = true ∧ e.common check_5801dd930fe3_88.head = .yes ∧
      (∃ s ∈ check_5801dd930fe3_88.items, matched check_5801dd930fe3_88 e s = true) ∧
      (requiresAll check_5801dd930fe3_88.mode = true → ∀ s ∈ check_5801dd930fe3_88.items, accounted check_5801dd930fe3_88 e s = true) :=
  confirmed_iff check_5801dd930fe3_88 e
set_option maxRecDepth 4096 in
example : tests check_5801dd930fe3_88 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十四条（节选）　人民代表大会闭会期间，代表可以应邀参加省、设区的市的人民代表大会专门委员会、常务委员会工作机构和办事机构开展的下列活动：（一）起草五年立法规划草案、年度立法计划草案和监督工作计划草案；（二）起草、审议法规草案，围绕立法工作开展的调研、座谈会、征求意见会、论证会等活动；（三）听取“一府两院”工作情况汇报，开展执法检查、满意度测评、专题询问，办理代表议案、建议、批评和意见，审查计划预算执行情况和计划预算草案等活动；（四）围绕常务委员会审议议题和相关法规草案、报告等开展的活动；（五）围绕拟决定的重大事项、出台的重要文件开展的征求意见等活动；（六）围绕群众信访事项开展的调查、分析、核实、提出处理意见、督办等活动；（七）围绕本级人民代表大会对外交往开展的出访、接待等活动；（八）其他需要代表参加的活动。
列举事项的分项归属
-/
def check_7c3410b654ad_24 : Rule :=
  ⟨"人民代表大会闭会期间，代表可以应邀参加省、设区的市的人民代表大会专门委员会、常务委员会工作机构和办事机构开展的下列活动：", .candidate, ["起草五年立法规划草案、年度立法计划草案和监督工作计划草案", "起草、审议法规草案，围绕立法工作开展的调研、座谈会、征求意见会、论证会等活动", "听取“一府两院”工作情况汇报，开展执法检查、满意度测评、专题询问，办理代表议案、建议、批评和意见，审查计划预算执行情况和计划预算草案等活动", "围绕常务委员会审议议题和相关法规草案、报告等开展的活动", "围绕拟决定的重大事项、出台的重要文件开展的征求意见等活动", "围绕群众信访事项开展的调查、分析、核实、提出处理意见、督办等活动", "围绕本级人民代表大会对外交往开展的出访、接待等活动", "其他需要代表参加的活动"]⟩
theorem rule_7c3410b654ad_24 (e : Evidence) :
    confirmed check_7c3410b654ad_24 e = true ↔ e.sameCase = true ∧ e.common check_7c3410b654ad_24.head = .yes ∧
      (∃ s ∈ check_7c3410b654ad_24.items, matched check_7c3410b654ad_24 e s = true) ∧
      (requiresAll check_7c3410b654ad_24.mode = true → ∀ s ∈ check_7c3410b654ad_24.items, accounted check_7c3410b654ad_24 e s = true) :=
  confirmed_iff check_7c3410b654ad_24 e
set_option maxRecDepth 4096 in
example : tests check_7c3410b654ad_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十六条（节选）　村务监督委员会对下列事项进行监督：（一）村务决策和村务公开情况；（二）村民委员会、村民小组代行管理的村集体资金资产资源管理情况，村级其他财务管理情况；（三）村基础设施和公共服务建设等工程项目立项、招标投标、预算决算、建设施工、质量验收情况；（四）扶贫、社会救助等惠农政策措施落实情况；（五）农村精神文明建设情况；（六）村民自治章程、村规民约的执行情况；（七）村民委员会成员、村民小组成员履行职责及廉洁自律情况；（八）法律、法规规定的其他应当监督的事项。
列举事项的分项归属
-/
def check_496b186005d9_26 : Rule :=
  ⟨"村务监督委员会对下列事项进行监督：", .candidate, ["村务决策和村务公开情况", "村民委员会、村民小组代行管理的村集体资金资产资源管理情况，村级其他财务管理情况", "村基础设施和公共服务建设等工程项目立项、招标投标、预算决算、建设施工、质量验收情况", "扶贫、社会救助等惠农政策措施落实情况", "农村精神文明建设情况", "村民自治章程、村规民约的执行情况", "村民委员会成员、村民小组成员履行职责及廉洁自律情况", "法律、法规规定的其他应当监督的事项"]⟩
theorem rule_496b186005d9_26 (e : Evidence) :
    confirmed check_496b186005d9_26 e = true ↔ e.sameCase = true ∧ e.common check_496b186005d9_26.head = .yes ∧
      (∃ s ∈ check_496b186005d9_26.items, matched check_496b186005d9_26 e s = true) ∧
      (requiresAll check_496b186005d9_26.mode = true → ∀ s ∈ check_496b186005d9_26.items, accounted check_496b186005d9_26 e s = true) :=
  confirmed_iff check_496b186005d9_26 e
set_option maxRecDepth 4096 in
example : tests check_496b186005d9_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第八条（节选）　其主要职责是:（一）组织实施有关技术市场的法律、法规;（二）负责技术贸易机构和技术经纪人的管理;（三）管理技术合同的认定登记，负责技术市场的统计分析;（四）组织、交流、发布技术信息，协调和监督技术贸易活动;（五）负责技术市场管理人员和经营人员的培训、考核;（六）会同有关部门对技术贸易活动中违反本条例的行为进行检查处理;（七）法律、法规规定的其他技术市场管理职责。
职责清单中适用项目的记录
-/
def check_6dd7ebcc7278_8 : Rule :=
  ⟨"其主要职责是:", .role, ["组织实施有关技术市场的法律、法规", "负责技术贸易机构和技术经纪人的管理", "管理技术合同的认定登记，负责技术市场的统计分析", "组织、交流、发布技术信息，协调和监督技术贸易活动", "负责技术市场管理人员和经营人员的培训、考核", "会同有关部门对技术贸易活动中违反本条例的行为进行检查处理", "法律、法规规定的其他技术市场管理职责"]⟩
theorem rule_6dd7ebcc7278_8 (e : Evidence) :
    confirmed check_6dd7ebcc7278_8 e = true ↔ e.sameCase = true ∧ e.common check_6dd7ebcc7278_8.head = .yes ∧
      (∃ s ∈ check_6dd7ebcc7278_8.items, matched check_6dd7ebcc7278_8 e s = true) ∧
      (requiresAll check_6dd7ebcc7278_8.mode = true → ∀ s ∈ check_6dd7ebcc7278_8.items, accounted check_6dd7ebcc7278_8 e s = true) :=
  confirmed_iff check_6dd7ebcc7278_8 e
set_option maxRecDepth 4096 in
example : tests check_6dd7ebcc7278_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四条（节选）　县级以上人民政府残疾人工作委员会应当组织、协调、指导、督促有关部门做好残疾人事业的工作，其主要职责是:（一）宣传有关残疾人保障的法律、法规，并对其实施情况进行监督检查;（二）建立残疾人工作考核机制，每年对各成员单位履行残疾人工作职责情况进行考核评估;（三）组织开展涉及残疾人保障重大事项的调查研究，向人民政府或者有关部门提出意见和建议;（四）督促有关部门查处侵害残疾人合法权益的行为;（五）做好残疾人保障其他方面的工作。
职责清单中适用项目的记录
-/
def check_1f7b732711b3_4 : Rule :=
  ⟨"县级以上人民政府残疾人工作委员会应当组织、协调、指导、督促有关部门做好残疾人事业的工作，其主要职责是:", .role, ["宣传有关残疾人保障的法律、法规，并对其实施情况进行监督检查", "建立残疾人工作考核机制，每年对各成员单位履行残疾人工作职责情况进行考核评估", "组织开展涉及残疾人保障重大事项的调查研究，向人民政府或者有关部门提出意见和建议", "督促有关部门查处侵害残疾人合法权益的行为", "做好残疾人保障其他方面的工作"]⟩
theorem rule_1f7b732711b3_4 (e : Evidence) :
    confirmed check_1f7b732711b3_4 e = true ↔ e.sameCase = true ∧ e.common check_1f7b732711b3_4.head = .yes ∧
      (∃ s ∈ check_1f7b732711b3_4.items, matched check_1f7b732711b3_4 e s = true) ∧
      (requiresAll check_1f7b732711b3_4.mode = true → ∀ s ∈ check_1f7b732711b3_4.items, accounted check_1f7b732711b3_4 e s = true) :=
  confirmed_iff check_1f7b732711b3_4 e
set_option maxRecDepth 4096 in
example : tests check_1f7b732711b3_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十四条（节选）　物业服务事项包含下列内容：（一）共用部位、共用设施设备的运行、维护和管理；（二）公共区域的环境卫生维护；（三）公共绿化的养护和管理；（四）公共区域的秩序维护；（五）装饰装修服务管理；（六）物业服务档案、资料管理；（七）法律、法规规定或者合同约定的其他事项。
列举事项的分项归属
-/
def check_17b1f4937134_34 : Rule :=
  ⟨"物业服务事项包含下列内容：", .candidate, ["共用部位、共用设施设备的运行、维护和管理", "公共区域的环境卫生维护", "公共绿化的养护和管理", "公共区域的秩序维护", "装饰装修服务管理", "物业服务档案、资料管理", "法律、法规规定或者合同约定的其他事项"]⟩
theorem rule_17b1f4937134_34 (e : Evidence) :
    confirmed check_17b1f4937134_34 e = true ↔ e.sameCase = true ∧ e.common check_17b1f4937134_34.head = .yes ∧
      (∃ s ∈ check_17b1f4937134_34.items, matched check_17b1f4937134_34 e s = true) ∧
      (requiresAll check_17b1f4937134_34.mode = true → ∀ s ∈ check_17b1f4937134_34.items, accounted check_17b1f4937134_34 e s = true) :=
  confirmed_iff check_17b1f4937134_34 e
set_option maxRecDepth 4096 in
example : tests check_17b1f4937134_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
