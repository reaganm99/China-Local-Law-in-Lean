import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十七条（节选）　在台湾同胞投资企业较集中的地区，可以依法成立台湾同胞投资企业协会。
限定方式与选择办理
-/
def check_60290c8d1d1c_17 : Rule :=
  ⟨"在台湾同胞投资企业较集中的地区", "在台湾同胞投资企业较集中的地区", "依法", "成立台湾同胞投资企业协会", .choice⟩
theorem rule_60290c8d1d1c_17 (e : Evidence) :
    review check_60290c8d1d1c_17 e = outcome check_60290c8d1d1c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_60290c8d1d1c_17.context = .yes ∧ e.party check_60290c8d1d1c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60290c8d1d1c_17.action = .yes ∧ qualification check_60290c8d1d1c_17 e = .yes :=
  review_iff check_60290c8d1d1c_17 e
example : tests check_60290c8d1d1c_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十八条（节选）　台湾同胞投资企业所需的水、电、煤、气、运输条件和通讯设施，有关部门和单位应当统筹优先安排，并按当地同行业集体企业收费标准计收费用。
适用语境与履行义务
-/
def check_60290c8d1d1c_18 : Rule :=
  ⟨"台湾同胞投资企业所需的水、电、煤、气、运输条件和通讯设施", "有关部门和单位", "", "统筹优先安排，并按当地同行业集体企业收费标准计收费用", .duty⟩
theorem rule_60290c8d1d1c_18 (e : Evidence) :
    review check_60290c8d1d1c_18 e = outcome check_60290c8d1d1c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_60290c8d1d1c_18.context = .yes ∧ e.party check_60290c8d1d1c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60290c8d1d1c_18.action = .yes ∧ qualification check_60290c8d1d1c_18 e = .yes :=
  review_iff check_60290c8d1d1c_18 e
example : tests check_60290c8d1d1c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第六条（节选）　国家机关工作人员在执行公务时，根据需要可以同时使用当地的少数民族语言或者方言。
适用语境与选择办理
-/
def check_598f5d1b749b_6 : Rule :=
  ⟨"国家机关工作人员在执行公务时", "根据需要", "", "同时使用当地的少数民族语言或者方言", .choice⟩
theorem rule_598f5d1b749b_6 (e : Evidence) :
    review check_598f5d1b749b_6 e = outcome check_598f5d1b749b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_598f5d1b749b_6.context = .yes ∧ e.party check_598f5d1b749b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_598f5d1b749b_6.action = .yes ∧ qualification check_598f5d1b749b_6 e = .yes :=
  review_iff check_598f5d1b749b_6 e
example : tests check_598f5d1b749b_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第八条（节选）　广播电台、电视台的播音、主持、采访应当以普通话为基本用语。
适用语境与履行义务
-/
def check_598f5d1b749b_8 : Rule :=
  ⟨"广播电台、电视台的播音、主持、采访", "广播电台、电视台的播音、主持、采访", "", "以普通话为基本用语", .duty⟩
theorem rule_598f5d1b749b_8 (e : Evidence) :
    review check_598f5d1b749b_8 e = outcome check_598f5d1b749b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_598f5d1b749b_8.context = .yes ∧ e.party check_598f5d1b749b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_598f5d1b749b_8.action = .yes ∧ qualification check_598f5d1b749b_8 e = .yes :=
  review_iff check_598f5d1b749b_8 e
example : tests check_598f5d1b749b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十七条（节选）　汉语标点符号和汉语拼音的使用应当符合国家颁布的规范和标准。
适用语境与履行义务
-/
def check_598f5d1b749b_17 : Rule :=
  ⟨"汉语标点符号和汉语拼音的使用", "汉语标点符号和汉语拼音的使用", "", "符合国家颁布的规范和标准", .duty⟩
theorem rule_598f5d1b749b_17 (e : Evidence) :
    review check_598f5d1b749b_17 e = outcome check_598f5d1b749b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_598f5d1b749b_17.context = .yes ∧ e.party check_598f5d1b749b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_598f5d1b749b_17.action = .yes ∧ qualification check_598f5d1b749b_17 e = .yes :=
  review_iff check_598f5d1b749b_17 e
example : tests check_598f5d1b749b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五条（节选）　各级人民政府及其相关部门应当加强城乡规划的宣传、服务和引导工作。
适用语境与履行义务
-/
def check_eb01f3285929_5 : Rule :=
  ⟨"各级人民政府及其相关部门", "各级人民政府及其相关部门", "", "加强城乡规划的宣传、服务和引导工作", .duty⟩
theorem rule_eb01f3285929_5 (e : Evidence) :
    review check_eb01f3285929_5 e = outcome check_eb01f3285929_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_5.context = .yes ∧ e.party check_eb01f3285929_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_5.action = .yes ∧ qualification check_eb01f3285929_5 e = .yes :=
  review_iff check_eb01f3285929_5 e
example : tests check_eb01f3285929_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第九条（节选）　县级以上人民政府相关行业主管部门需要单独编制本行业的城市专项规划、镇专项规划、乡专项规划的，应当会同城乡规划主管部门，依据城市总体规划、镇总体规划、乡总体规划，进一步补充、深化有关内容，与控制性详细规划相衔接，并报本级人民政府审批。
适用语境与履行义务
-/
def check_eb01f3285929_9 : Rule :=
  ⟨"县级以上人民政府相关行业主管部门需要单独编制本行业的城市专项规划、镇专项规划、乡专项规划的", "县级以上人民政府相关行业主管部门需要单独编制本行业的城市专项规划、镇专项规划、乡专项规划的", "", "会同城乡规划主管部门，依据城市总体规划、镇总体规划、乡总体规划，进一步补充、深化有关内容，与控制性详细规划相衔接，并报本级人民政府审批", .duty⟩
theorem rule_eb01f3285929_9 (e : Evidence) :
    review check_eb01f3285929_9 e = outcome check_eb01f3285929_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_9.context = .yes ∧ e.party check_eb01f3285929_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_9.action = .yes ∧ qualification check_eb01f3285929_9 e = .yes :=
  review_iff check_eb01f3285929_9 e
example : tests check_eb01f3285929_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十一条（节选）　城市总体规划、县人民政府所在地镇的总体规划报送审批前，应当先经市、县人民代表大会常务委员会审议。
适用语境与履行义务
-/
def check_eb01f3285929_11 : Rule :=
  ⟨"城市总体规划、县人民政府所在地镇的总体规划报送审批前", "城市总体规划、县人民政府所在地镇的总体规划报送审批前", "", "先经市、县人民代表大会常务委员会审议", .duty⟩
theorem rule_eb01f3285929_11 (e : Evidence) :
    review check_eb01f3285929_11 e = outcome check_eb01f3285929_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_11.context = .yes ∧ e.party check_eb01f3285929_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_11.action = .yes ∧ qualification check_eb01f3285929_11 e = .yes :=
  review_iff check_eb01f3285929_11 e
example : tests check_eb01f3285929_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十九条（节选）　自治区人民政府有关部门组织编制交通、水利、电力电信、能源、生态环境保护、防灾减灾等涉及区域空间资源利用的专项规划时，应当与自治区城镇体系规划、跨行政区域的城镇体系规划以及相关城市总体规划、镇总体规划、乡总体规划相衔接。
适用语境与履行义务
-/
def check_eb01f3285929_19 : Rule :=
  ⟨"自治区人民政府有关部门组织编制交通、水利、电力电信、能源、生态环境保护、防灾减灾等涉及区域空间资源利用的专项规划时", "自治区人民政府有关部门组织编制交通、水利、电力电信、能源、生态环境保护、防灾减灾等涉及区域空间资源利用的专项规划时", "", "与自治区城镇体系规划、跨行政区域的城镇体系规划以及相关城市总体规划、镇总体规划、乡总体规划相衔接", .duty⟩
theorem rule_eb01f3285929_19 (e : Evidence) :
    review check_eb01f3285929_19 e = outcome check_eb01f3285929_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_19.context = .yes ∧ e.party check_eb01f3285929_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_19.action = .yes ∧ qualification check_eb01f3285929_19 e = .yes :=
  review_iff check_eb01f3285929_19 e
example : tests check_eb01f3285929_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十条（节选）　南宁市的总体规划、详细规划应当统筹考虑中央、自治区直属机关等用地布局和空间安排的需要。
适用语境与履行义务
-/
def check_eb01f3285929_20 : Rule :=
  ⟨"南宁市的总体规划、详细规划", "南宁市的总体规划、详细规划", "", "统筹考虑中央、自治区直属机关等用地布局和空间安排的需要", .duty⟩
theorem rule_eb01f3285929_20 (e : Evidence) :
    review check_eb01f3285929_20 e = outcome check_eb01f3285929_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_20.context = .yes ∧ e.party check_eb01f3285929_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_20.action = .yes ∧ qualification check_eb01f3285929_20 e = .yes :=
  review_iff check_eb01f3285929_20 e
example : tests check_eb01f3285929_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十四条（节选）　涉及调整的相关批准文件、调整理由、调整依据、规划方案以及专家论证意见、公示（听证）材料等，城乡规划主管部门或者自治区人民政府确定的镇人民政府应当及时整理归档，并按照国家有关城建档案管理的规定向城建档案管理机构移交备查。
适用语境与履行义务
-/
def check_eb01f3285929_34 : Rule :=
  ⟨"涉及调整的相关批准文件、调整理由、调整依据、规划方案以及专家论证意见、公示（听证）材料等", "城乡规划主管部门或者自治区人民政府确定的镇人民政府", "", "及时整理归档，并按照国家有关城建档案管理的规定向城建档案管理机构移交备查", .duty⟩
theorem rule_eb01f3285929_34 (e : Evidence) :
    review check_eb01f3285929_34 e = outcome check_eb01f3285929_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_34.context = .yes ∧ e.party check_eb01f3285929_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_34.action = .yes ∧ qualification check_eb01f3285929_34 e = .yes :=
  review_iff check_eb01f3285929_34 e
example : tests check_eb01f3285929_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十五条（节选）　城乡规划主管部门应当结合城乡规划管理信息化建设，建立和完善城乡规划动态信息监测系统，对城乡规划实施情况进行实时监督。
适用语境与履行义务
-/
def check_eb01f3285929_55 : Rule :=
  ⟨"城乡规划主管部门", "城乡规划主管部门", "", "结合城乡规划管理信息化建设，建立和完善城乡规划动态信息监测系统，对城乡规划实施情况进行实时监督", .duty⟩
theorem rule_eb01f3285929_55 (e : Evidence) :
    review check_eb01f3285929_55 e = outcome check_eb01f3285929_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_55.context = .yes ∧ e.party check_eb01f3285929_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_55.action = .yes ∧ qualification check_eb01f3285929_55 e = .yes :=
  review_iff check_eb01f3285929_55 e
example : tests check_eb01f3285929_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十五条（节选）　查封施工现场后，城乡规划主管部门应当及时处理。
限定方式与履行义务
-/
def check_eb01f3285929_65 : Rule :=
  ⟨"查封施工现场后", "城乡规划主管部门", "及时", "处理", .duty⟩
theorem rule_eb01f3285929_65 (e : Evidence) :
    review check_eb01f3285929_65 e = outcome check_eb01f3285929_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb01f3285929_65.context = .yes ∧ e.party check_eb01f3285929_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb01f3285929_65.action = .yes ∧ qualification check_eb01f3285929_65 e = .yes :=
  review_iff check_eb01f3285929_65 e
example : tests check_eb01f3285929_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第五条（节选）　居民委员会的合法财产受法律保护，任何单位或者个人不得侵犯。
适用语境与禁止行为
-/
def check_f322ead241b9_5 : Rule :=
  ⟨"居民委员会的合法财产受法律保护", "任何单位或者个人", "", "侵犯", .ban⟩
theorem rule_f322ead241b9_5 (e : Evidence) :
    review check_f322ead241b9_5 e = outcome check_f322ead241b9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f322ead241b9_5.context = .yes ∧ e.party check_f322ead241b9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f322ead241b9_5.action = .yes ∧ qualification check_f322ead241b9_5 e = .yes :=
  review_iff check_f322ead241b9_5 e
example : tests check_f322ead241b9_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十七条（节选）　居民自治章程、居民公约应当报不设区的市、市辖区的人民政府或者街道办事处备案。
适用语境与履行义务
-/
def check_f322ead241b9_17 : Rule :=
  ⟨"居民自治章程、居民公约", "居民自治章程、居民公约", "", "报不设区的市、市辖区的人民政府或者街道办事处备案", .duty⟩
theorem rule_f322ead241b9_17 (e : Evidence) :
    review check_f322ead241b9_17 e = outcome check_f322ead241b9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f322ead241b9_17.context = .yes ∧ e.party check_f322ead241b9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f322ead241b9_17.action = .yes ∧ qualification check_f322ead241b9_17 e = .yes :=
  review_iff check_f322ead241b9_17 e
example : tests check_f322ead241b9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十八条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_f322ead241b9_18 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_f322ead241b9_18 (e : Evidence) :
    review check_f322ead241b9_18 e = outcome check_f322ead241b9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f322ead241b9_18.context = .yes ∧ e.party check_f322ead241b9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f322ead241b9_18.action = .yes ∧ qualification check_f322ead241b9_18 e = .yes :=
  review_iff check_f322ead241b9_18 e
example : tests check_f322ead241b9_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十三条（节选）　民主评议每年至少进行一次，由居务监督委员会主持，民主评议结果应当及时向居民公布。
限定方式与履行义务
-/
def check_f322ead241b9_23 : Rule :=
  ⟨"民主评议每年至少进行一次，由居务监督委员会主持", "民主评议结果", "及时", "向居民公布", .duty⟩
theorem rule_f322ead241b9_23 (e : Evidence) :
    review check_f322ead241b9_23 e = outcome check_f322ead241b9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f322ead241b9_23.context = .yes ∧ e.party check_f322ead241b9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f322ead241b9_23.action = .yes ∧ qualification check_f322ead241b9_23 e = .yes :=
  review_iff check_f322ead241b9_23 e
example : tests check_f322ead241b9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四条（节选）　各级人民政府应当重视和加强妇女权益的保障工作。
适用语境与履行义务
-/
def check_33663d30cb0a_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "重视和加强妇女权益的保障工作", .duty⟩
theorem rule_33663d30cb0a_4 (e : Evidence) :
    review check_33663d30cb0a_4 e = outcome check_33663d30cb0a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_4.context = .yes ∧ e.party check_33663d30cb0a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_4.action = .yes ∧ qualification check_33663d30cb0a_4 e = .yes :=
  review_iff check_33663d30cb0a_4 e
example : tests check_33663d30cb0a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位应当有适当数量的妇女担任领导成员。
适用语境与履行义务
-/
def check_33663d30cb0a_9 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", "国家机关、社会团体、企业事业单位", "", "有适当数量的妇女担任领导成员", .duty⟩
theorem rule_33663d30cb0a_9 (e : Evidence) :
    review check_33663d30cb0a_9 e = outcome check_33663d30cb0a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_9.context = .yes ∧ e.party check_33663d30cb0a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_9.action = .yes ∧ qualification check_33663d30cb0a_9 e = .yes :=
  review_iff check_33663d30cb0a_9 e
example : tests check_33663d30cb0a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十二条（节选）　国家机关、企业事业单位在制定规章制度或者研究涉及女职工的劳动保护、福利待遇、社会保险等切身利益事项时，应当听取本单位工会女职工委员会或者工会委员会中女职工委员的意见。
适用语境与履行义务
-/
def check_33663d30cb0a_12 : Rule :=
  ⟨"国家机关、企业事业单位在制定规章制度或者研究涉及女职工的劳动保护、福利待遇、社会保险等切身利益事项时", "国家机关、企业事业单位在制定规章制度或者研究涉及女职工的劳动保护、福利待遇、社会保险等切身利益事项时", "", "听取本单位工会女职工委员会或者工会委员会中女职工委员的意见", .duty⟩
theorem rule_33663d30cb0a_12 (e : Evidence) :
    review check_33663d30cb0a_12 e = outcome check_33663d30cb0a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_12.context = .yes ∧ e.party check_33663d30cb0a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_12.action = .yes ∧ qualification check_33663d30cb0a_12 e = .yes :=
  review_iff check_33663d30cb0a_12 e
example : tests check_33663d30cb0a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十三条（节选）　制定法规、规章和公共政策，对涉及妇女权益的重大问题，应当听取妇女联合会的意见。
适用语境与履行义务
-/
def check_33663d30cb0a_13 : Rule :=
  ⟨"制定法规、规章和公共政策，对涉及妇女权益的重大问题", "制定法规、规章和公共政策，对涉及妇女权益的重大问题", "", "听取妇女联合会的意见", .duty⟩
theorem rule_33663d30cb0a_13 (e : Evidence) :
    review check_33663d30cb0a_13 e = outcome check_33663d30cb0a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_13.context = .yes ∧ e.party check_33663d30cb0a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_13.action = .yes ∧ qualification check_33663d30cb0a_13 e = .yes :=
  review_iff check_33663d30cb0a_13 e
example : tests check_33663d30cb0a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十七条（节选）　女职工在经期、孕期、产期、哺乳期受特殊保护，用人单位不得安排女职工从事国家规定的重体力或者其他禁忌性劳动。
适用语境与禁止行为
-/
def check_33663d30cb0a_17 : Rule :=
  ⟨"女职工在经期、孕期、产期、哺乳期受特殊保护", "用人单位", "", "安排女职工从事国家规定的重体力或者其他禁忌性劳动", .ban⟩
theorem rule_33663d30cb0a_17 (e : Evidence) :
    review check_33663d30cb0a_17 e = outcome check_33663d30cb0a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_17.context = .yes ∧ e.party check_33663d30cb0a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_17.action = .yes ∧ qualification check_33663d30cb0a_17 e = .yes :=
  review_iff check_33663d30cb0a_17 e
example : tests check_33663d30cb0a_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十八条（节选）　女职工在孕期或者哺乳期不适应原工作岗位的，经本人提出申请，用人单位应当调整该期间的工作岗位或者改善相应的工作条件。
适用语境与履行义务
-/
def check_33663d30cb0a_18 : Rule :=
  ⟨"女职工在孕期或者哺乳期不适应原工作岗位的，经本人提出申请", "用人单位", "", "调整该期间的工作岗位或者改善相应的工作条件", .duty⟩
theorem rule_33663d30cb0a_18 (e : Evidence) :
    review check_33663d30cb0a_18 e = outcome check_33663d30cb0a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_18.context = .yes ∧ e.party check_33663d30cb0a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_18.action = .yes ∧ qualification check_33663d30cb0a_18 e = .yes :=
  review_iff check_33663d30cb0a_18 e
example : tests check_33663d30cb0a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十六条（节选）　父母、学校、幼儿园和其他对女性儿童少年负有监护职责的单位以及个人应当依法履行监护职责。
限定方式与履行义务
-/
def check_33663d30cb0a_26 : Rule :=
  ⟨"父母、学校、幼儿园和其他对女性儿童少年负有监护职责的单位以及个人", "父母、学校、幼儿园和其他对女性儿童少年负有监护职责的单位以及个人", "依法", "履行监护职责", .duty⟩
theorem rule_33663d30cb0a_26 (e : Evidence) :
    review check_33663d30cb0a_26 e = outcome check_33663d30cb0a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_26.context = .yes ∧ e.party check_33663d30cb0a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_26.action = .yes ∧ qualification check_33663d30cb0a_26 e = .yes :=
  review_iff check_33663d30cb0a_26 e
example : tests check_33663d30cb0a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十七条（节选）　任何单位或者个人不得向被拐卖、绑架妇女或者女性儿童少年的家属索要或者变相索要解救费用和报酬。
适用语境与禁止行为
-/
def check_33663d30cb0a_27 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "", "向被拐卖、绑架妇女或者女性儿童少年的家属索要或者变相索要解救费用和报酬", .ban⟩
theorem rule_33663d30cb0a_27 (e : Evidence) :
    review check_33663d30cb0a_27 e = outcome check_33663d30cb0a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_27.context = .yes ∧ e.party check_33663d30cb0a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_27.action = .yes ∧ qualification check_33663d30cb0a_27 e = .yes :=
  review_iff check_33663d30cb0a_27 e
example : tests check_33663d30cb0a_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十三条（节选）　妇女组织应当为受害妇女提供法律咨询、心理疏导等服务，并在受害妇女需要申请伤情鉴定、临时救助、提起诉讼时提供帮助。
适用语境与履行义务
-/
def check_33663d30cb0a_33 : Rule :=
  ⟨"妇女组织", "妇女组织", "", "为受害妇女提供法律咨询、心理疏导等服务，并在受害妇女需要申请伤情鉴定、临时救助、提起诉讼时提供帮助", .duty⟩
theorem rule_33663d30cb0a_33 (e : Evidence) :
    review check_33663d30cb0a_33 e = outcome check_33663d30cb0a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_33663d30cb0a_33.context = .yes ∧ e.party check_33663d30cb0a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33663d30cb0a_33.action = .yes ∧ qualification check_33663d30cb0a_33 e = .yes :=
  review_iff check_33663d30cb0a_33 e
example : tests check_33663d30cb0a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第六条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
适用语境与禁止行为
-/
def check_2b85398524fc_6 : Rule :=
  ⟨"企业主要负责人的近亲属", "企业主要负责人的近亲属", "", "作为本企业基层工会委员会成员的人选", .ban⟩
theorem rule_2b85398524fc_6 (e : Evidence) :
    review check_2b85398524fc_6 e = outcome check_2b85398524fc_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b85398524fc_6.context = .yes ∧ e.party check_2b85398524fc_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b85398524fc_6.action = .yes ∧ qualification check_2b85398524fc_6 e = .yes :=
  review_iff check_2b85398524fc_6 e
example : tests check_2b85398524fc_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十九条（节选）　工会应当关心、爱护劳动模范和先进生产（工作）者、五一劳动奖章获得者、工匠人才等，督促有关部门按规定落实其享受的各项待遇。
适用语境与履行义务
-/
def check_2b85398524fc_19 : Rule :=
  ⟨"工会", "工会", "", "关心、爱护劳动模范和先进生产（工作）者、五一劳动奖章获得者、工匠人才等，督促有关部门按规定落实其享受的各项待遇", .duty⟩
theorem rule_2b85398524fc_19 (e : Evidence) :
    review check_2b85398524fc_19 e = outcome check_2b85398524fc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b85398524fc_19.context = .yes ∧ e.party check_2b85398524fc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b85398524fc_19.action = .yes ∧ qualification check_2b85398524fc_19 e = .yes :=
  review_iff check_2b85398524fc_19 e
example : tests check_2b85398524fc_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十二条（节选）　工会应当协助人民政府开展就业培训、职业介绍，帮助失业人员再就业。
适用语境与履行义务
-/
def check_2b85398524fc_22 : Rule :=
  ⟨"工会", "工会", "", "协助人民政府开展就业培训、职业介绍，帮助失业人员再就业", .duty⟩
theorem rule_2b85398524fc_22 (e : Evidence) :
    review check_2b85398524fc_22 e = outcome check_2b85398524fc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b85398524fc_22.context = .yes ∧ e.party check_2b85398524fc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b85398524fc_22.action = .yes ∧ qualification check_2b85398524fc_22 e = .yes :=
  review_iff check_2b85398524fc_22 e
example : tests check_2b85398524fc_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十条（节选）　工会的财产、经费和政府、单位拨给工会使用的不动产，任何组织和个人不得侵占、挪用和任意调拨。
适用语境与禁止行为
-/
def check_2b85398524fc_30 : Rule :=
  ⟨"工会的财产、经费和政府、单位拨给工会使用的不动产", "任何组织和个人", "", "侵占、挪用和任意调拨", .ban⟩
theorem rule_2b85398524fc_30 (e : Evidence) :
    review check_2b85398524fc_30 e = outcome check_2b85398524fc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b85398524fc_30.context = .yes ∧ e.party check_2b85398524fc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b85398524fc_30.action = .yes ∧ qualification check_2b85398524fc_30 e = .yes :=
  review_iff check_2b85398524fc_30 e
example : tests check_2b85398524fc_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十二条（节选）　破产企业的工会组织撤销时，工会资产应当移交上级工会。
适用语境与履行义务
-/
def check_2b85398524fc_32 : Rule :=
  ⟨"破产企业的工会组织撤销时", "工会资产", "", "移交上级工会", .duty⟩
theorem rule_2b85398524fc_32 (e : Evidence) :
    review check_2b85398524fc_32 e = outcome check_2b85398524fc_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b85398524fc_32.context = .yes ∧ e.party check_2b85398524fc_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b85398524fc_32.action = .yes ∧ qualification check_2b85398524fc_32 e = .yes :=
  review_iff check_2b85398524fc_32 e
example : tests check_2b85398524fc_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十条（节选）　对归侨的农村配偶提出的要求到安置归侨的农、林场落户的申请，有关部门应当予以批准。
适用语境与履行义务
-/
def check_fc59ea3c9b87_10 : Rule :=
  ⟨"对归侨的农村配偶提出的要求到安置归侨的农、林场落户的申请", "有关部门", "", "予以批准", .duty⟩
theorem rule_fc59ea3c9b87_10 (e : Evidence) :
    review check_fc59ea3c9b87_10 e = outcome check_fc59ea3c9b87_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc59ea3c9b87_10.context = .yes ∧ e.party check_fc59ea3c9b87_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc59ea3c9b87_10.action = .yes ∧ qualification check_fc59ea3c9b87_10 e = .yes :=
  review_iff check_fc59ea3c9b87_10 e
example : tests check_fc59ea3c9b87_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十二条（节选）　依法拆迁归侨、侨眷私有房屋的，拆迁人应当与被拆迁人签订拆迁补偿安置协议，商定补偿办法。
适用语境与履行义务
-/
def check_fc59ea3c9b87_12 : Rule :=
  ⟨"依法拆迁归侨、侨眷私有房屋的", "拆迁人", "", "与被拆迁人签订拆迁补偿安置协议，商定补偿办法", .duty⟩
theorem rule_fc59ea3c9b87_12 (e : Evidence) :
    review check_fc59ea3c9b87_12 e = outcome check_fc59ea3c9b87_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc59ea3c9b87_12.context = .yes ∧ e.party check_fc59ea3c9b87_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc59ea3c9b87_12.action = .yes ∧ qualification check_fc59ea3c9b87_12 e = .yes :=
  review_iff check_fc59ea3c9b87_12 e
example : tests check_fc59ea3c9b87_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十三条（节选）　对经济困难的归侨、侨眷学生，县级以上人民政府及有关部门应当给予扶持和照顾。
适用语境与履行义务
-/
def check_fc59ea3c9b87_13 : Rule :=
  ⟨"对经济困难的归侨、侨眷学生", "县级以上人民政府及有关部门", "", "给予扶持和照顾", .duty⟩
theorem rule_fc59ea3c9b87_13 (e : Evidence) :
    review check_fc59ea3c9b87_13 e = outcome check_fc59ea3c9b87_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc59ea3c9b87_13.context = .yes ∧ e.party check_fc59ea3c9b87_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc59ea3c9b87_13.action = .yes ∧ qualification check_fc59ea3c9b87_13 e = .yes :=
  review_iff check_fc59ea3c9b87_13 e
example : tests check_fc59ea3c9b87_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十四条（节选）　招标人应当根据招标项目的特点和需要编制招标文件。
适用语境与履行义务
-/
def check_a840c81e489b_14 : Rule :=
  ⟨"招标人", "招标人", "", "根据招标项目的特点和需要编制招标文件", .duty⟩
theorem rule_a840c81e489b_14 (e : Evidence) :
    review check_a840c81e489b_14 e = outcome check_a840c81e489b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_14.context = .yes ∧ e.party check_a840c81e489b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_14.action = .yes ∧ qualification check_a840c81e489b_14 e = .yes :=
  review_iff check_a840c81e489b_14 e
example : tests check_a840c81e489b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十五条（节选）　招标人采取资格预审的,应当按照资格预审文件载明的条件、标准和方法对资格预审申请人进行资格审查。
适用语境与履行义务
-/
def check_a840c81e489b_15 : Rule :=
  ⟨"招标人采取资格预审的,", "招标人采取资格预审的,", "", "按照资格预审文件载明的条件、标准和方法对资格预审申请人进行资格审查", .duty⟩
theorem rule_a840c81e489b_15 (e : Evidence) :
    review check_a840c81e489b_15 e = outcome check_a840c81e489b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_15.context = .yes ∧ e.party check_a840c81e489b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_15.action = .yes ∧ qualification check_a840c81e489b_15 e = .yes :=
  review_iff check_a840c81e489b_15 e
example : tests check_a840c81e489b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十九条（节选）　投标人应当对提交投标文件的真实性负责。
适用语境与履行义务
-/
def check_a840c81e489b_19 : Rule :=
  ⟨"投标人", "投标人", "", "对提交投标文件的真实性负责", .duty⟩
theorem rule_a840c81e489b_19 (e : Evidence) :
    review check_a840c81e489b_19 e = outcome check_a840c81e489b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_19.context = .yes ∧ e.party check_a840c81e489b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_19.action = .yes ∧ qualification check_a840c81e489b_19 e = .yes :=
  review_iff check_a840c81e489b_19 e
example : tests check_a840c81e489b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十三条（节选）　自治区应当建立跨行业、跨地区的全区统一综合评标专家库。
适用语境与履行义务
-/
def check_a840c81e489b_23 : Rule :=
  ⟨"自治区", "自治区", "", "建立跨行业、跨地区的全区统一综合评标专家库", .duty⟩
theorem rule_a840c81e489b_23 (e : Evidence) :
    review check_a840c81e489b_23 e = outcome check_a840c81e489b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_23.context = .yes ∧ e.party check_a840c81e489b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_23.action = .yes ∧ qualification check_a840c81e489b_23 e = .yes :=
  review_iff check_a840c81e489b_23 e
example : tests check_a840c81e489b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十八条（节选）　经评标委员会评审，所有投标被否决或者部分投标被否决后，有效投标不足三个，导致投标明显缺乏竞争的，招标人在分析招标失败的原因采取相应措施后，应当依法重新招标。
限定方式与履行义务
-/
def check_a840c81e489b_28 : Rule :=
  ⟨"经评标委员会评审，所有投标被否决或者部分投标被否决后，有效投标不足三个，导致投标明显缺乏竞争的，招标人在分析招标失败的原因采取相应措施后", "经评标委员会评审，所有投标被否决或者部分投标被否决后，有效投标不足三个，导致投标明显缺乏竞争的，招标人在分析招标失败的原因采取相应措施后", "依法", "重新招标", .duty⟩
theorem rule_a840c81e489b_28 (e : Evidence) :
    review check_a840c81e489b_28 e = outcome check_a840c81e489b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_28.context = .yes ∧ e.party check_a840c81e489b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_28.action = .yes ∧ qualification check_a840c81e489b_28 e = .yes :=
  review_iff check_a840c81e489b_28 e
example : tests check_a840c81e489b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十九条（节选）　评标委员会完成评标后,应当向招标人提交书面评标报告。
适用语境与履行义务
-/
def check_a840c81e489b_29 : Rule :=
  ⟨"评标委员会完成评标后,", "评标委员会完成评标后,", "", "向招标人提交书面评标报告", .duty⟩
theorem rule_a840c81e489b_29 (e : Evidence) :
    review check_a840c81e489b_29 e = outcome check_a840c81e489b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_29.context = .yes ∧ e.party check_a840c81e489b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_29.action = .yes ∧ qualification check_a840c81e489b_29 e = .yes :=
  review_iff check_a840c81e489b_29 e
example : tests check_a840c81e489b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十一条（节选）　招标人不得向中标人提出压低报价、增加工作量、缩短工期或者其他违背中标人意愿的要求,并作为发出中标通知书和订立合同的条件。
适用语境与禁止行为
-/
def check_a840c81e489b_31 : Rule :=
  ⟨"招标人", "招标人", "", "向中标人提出压低报价、增加工作量、缩短工期或者其他违背中标人意愿的要求,并作为发出中标通知书和订立合同的条件", .ban⟩
theorem rule_a840c81e489b_31 (e : Evidence) :
    review check_a840c81e489b_31 e = outcome check_a840c81e489b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a840c81e489b_31.context = .yes ∧ e.party check_a840c81e489b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a840c81e489b_31.action = .yes ∧ qualification check_a840c81e489b_31 e = .yes :=
  review_iff check_a840c81e489b_31 e
example : tests check_a840c81e489b_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三条（节选）　教师应当忠于人民教育事业。
适用语境与履行义务
-/
def check_dc5ccb12a94a_3 : Rule :=
  ⟨"教师", "教师", "", "忠于人民教育事业", .duty⟩
theorem rule_dc5ccb12a94a_3 (e : Evidence) :
    review check_dc5ccb12a94a_3 e = outcome check_dc5ccb12a94a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_3.context = .yes ∧ e.party check_dc5ccb12a94a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_3.action = .yes ∧ qualification check_dc5ccb12a94a_3 e = .yes :=
  review_iff check_dc5ccb12a94a_3 e
example : tests check_dc5ccb12a94a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第七条（节选）　教师应当依照《中华人民共和国教师法》的有关规定，自觉地行使自己的权利和履行自己的义务。
适用语境与履行义务
-/
def check_dc5ccb12a94a_7 : Rule :=
  ⟨"教师", "教师", "", "依照《中华人民共和国教师法》的有关规定，自觉地行使自己的权利和履行自己的义务", .duty⟩
theorem rule_dc5ccb12a94a_7 (e : Evidence) :
    review check_dc5ccb12a94a_7 e = outcome check_dc5ccb12a94a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_7.context = .yes ∧ e.party check_dc5ccb12a94a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_7.action = .yes ∧ qualification check_dc5ccb12a94a_7 e = .yes :=
  review_iff check_dc5ccb12a94a_7 e
example : tests check_dc5ccb12a94a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十条（节选）　教师应当遵纪守法，为人师表，关爱学生，恪守职业道德。
适用语境与履行义务
-/
def check_dc5ccb12a94a_10 : Rule :=
  ⟨"教师", "教师", "", "遵纪守法，为人师表，关爱学生，恪守职业道德", .duty⟩
theorem rule_dc5ccb12a94a_10 (e : Evidence) :
    review check_dc5ccb12a94a_10 e = outcome check_dc5ccb12a94a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_10.context = .yes ∧ e.party check_dc5ccb12a94a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_10.action = .yes ∧ qualification check_dc5ccb12a94a_10 e = .yes :=
  review_iff check_dc5ccb12a94a_10 e
example : tests check_dc5ccb12a94a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十八条（节选）　各级人民政府、各有关部门、单位和学校，根据教育教学工作需要与可能，应当鼓励和支持在职教师参加业务进修和深造，并为其创造必要的条件。
适用语境与履行义务
-/
def check_dc5ccb12a94a_18 : Rule :=
  ⟨"各级人民政府、各有关部门、单位和学校，根据教育教学工作需要与可能", "各级人民政府、各有关部门、单位和学校，根据教育教学工作需要与可能", "", "鼓励和支持在职教师参加业务进修和深造，并为其创造必要的条件", .duty⟩
theorem rule_dc5ccb12a94a_18 (e : Evidence) :
    review check_dc5ccb12a94a_18 e = outcome check_dc5ccb12a94a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_18.context = .yes ∧ e.party check_dc5ccb12a94a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_18.action = .yes ∧ qualification check_dc5ccb12a94a_18 e = .yes :=
  review_iff check_dc5ccb12a94a_18 e
example : tests check_dc5ccb12a94a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十六条（节选）　任何部门、单位或者个人不得以任何理由克扣、挪用、拖欠教师工资及津贴、补贴。
适用语境与禁止行为
-/
def check_dc5ccb12a94a_26 : Rule :=
  ⟨"任何部门、单位或者个人", "任何部门、单位或者个人", "", "以任何理由克扣、挪用、拖欠教师工资及津贴、补贴", .ban⟩
theorem rule_dc5ccb12a94a_26 (e : Evidence) :
    review check_dc5ccb12a94a_26 e = outcome check_dc5ccb12a94a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_26.context = .yes ∧ e.party check_dc5ccb12a94a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_26.action = .yes ∧ qualification check_dc5ccb12a94a_26 e = .yes :=
  review_iff check_dc5ccb12a94a_26 e
example : tests check_dc5ccb12a94a_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第九条（节选）　教育、文化、新闻、广播、电视、网络等单位和公共媒体应当配合做好未成年人保护宣传教育工作。
适用语境与履行义务
-/
def check_8874921c0d76_9 : Rule :=
  ⟨"教育、文化、新闻、广播、电视、网络等单位和公共媒体", "教育、文化、新闻、广播、电视、网络等单位和公共媒体", "", "配合做好未成年人保护宣传教育工作", .duty⟩
theorem rule_8874921c0d76_9 (e : Evidence) :
    review check_8874921c0d76_9 e = outcome check_8874921c0d76_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_9.context = .yes ∧ e.party check_8874921c0d76_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_9.action = .yes ∧ qualification check_8874921c0d76_9 e = .yes :=
  review_iff check_8874921c0d76_9 e
example : tests check_8874921c0d76_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十条（节选）　家庭中的其他成年人应当协助未成年人的父母或者其他监护人保护、教育未成年人。
适用语境与履行义务
-/
def check_8874921c0d76_10 : Rule :=
  ⟨"家庭中的其他成年人", "家庭中的其他成年人", "", "协助未成年人的父母或者其他监护人保护、教育未成年人", .duty⟩
theorem rule_8874921c0d76_10 (e : Evidence) :
    review check_8874921c0d76_10 e = outcome check_8874921c0d76_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_10.context = .yes ∧ e.party check_8874921c0d76_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_10.action = .yes ∧ qualification check_8874921c0d76_10 e = .yes :=
  review_iff check_8874921c0d76_10 e
example : tests check_8874921c0d76_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十四条（节选）　父母或者其他监护人以及其他成年人应当注意未成年人的乘车安全。
适用语境与履行义务
-/
def check_8874921c0d76_14 : Rule :=
  ⟨"父母或者其他监护人以及其他成年人", "父母或者其他监护人以及其他成年人", "", "注意未成年人的乘车安全", .duty⟩
theorem rule_8874921c0d76_14 (e : Evidence) :
    review check_8874921c0d76_14 e = outcome check_8874921c0d76_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_14.context = .yes ∧ e.party check_8874921c0d76_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_14.action = .yes ∧ qualification check_8874921c0d76_14 e = .yes :=
  review_iff check_8874921c0d76_14 e
example : tests check_8874921c0d76_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十八条（节选）　学校有权对严重违反学校规章制度的未成年学生采取必要措施进行管理和教育。
适用语境与行使权利
-/
def check_8874921c0d76_18 : Rule :=
  ⟨"学校", "学校", "", "对严重违反学校规章制度的未成年学生采取必要措施进行管理和教育", .right⟩
theorem rule_8874921c0d76_18 (e : Evidence) :
    review check_8874921c0d76_18 e = outcome check_8874921c0d76_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_18.context = .yes ∧ e.party check_8874921c0d76_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_18.action = .yes ∧ qualification check_8874921c0d76_18 e = .yes :=
  review_iff check_8874921c0d76_18 e
example : tests check_8874921c0d76_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十九条（节选）　父母或者其他监护人应当听取学校、幼儿园、托儿所和教师的意见、建议。
适用语境与履行义务
-/
def check_8874921c0d76_19 : Rule :=
  ⟨"父母或者其他监护人", "父母或者其他监护人", "", "听取学校、幼儿园、托儿所和教师的意见、建议", .duty⟩
theorem rule_8874921c0d76_19 (e : Evidence) :
    review check_8874921c0d76_19 e = outcome check_8874921c0d76_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_19.context = .yes ∧ e.party check_8874921c0d76_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_19.action = .yes ∧ qualification check_8874921c0d76_19 e = .yes :=
  review_iff check_8874921c0d76_19 e
example : tests check_8874921c0d76_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十四条（节选）　教育行政部门应当加强对校园欺凌治理的指导和检查。
适用语境与履行义务
-/
def check_8874921c0d76_24 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "加强对校园欺凌治理的指导和检查", .duty⟩
theorem rule_8874921c0d76_24 (e : Evidence) :
    review check_8874921c0d76_24 e = outcome check_8874921c0d76_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_24.context = .yes ∧ e.party check_8874921c0d76_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_24.action = .yes ∧ qualification check_8874921c0d76_24 e = .yes :=
  review_iff check_8874921c0d76_24 e
example : tests check_8874921c0d76_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十八条（节选）　教育行政部门应当建立未成年学生受教育权的保护制度，对侵害未成年学生受教育权的行为予以查处。
适用语境与履行义务
-/
def check_8874921c0d76_28 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "建立未成年学生受教育权的保护制度，对侵害未成年学生受教育权的行为予以查处", .duty⟩
theorem rule_8874921c0d76_28 (e : Evidence) :
    review check_8874921c0d76_28 e = outcome check_8874921c0d76_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_28.context = .yes ∧ e.party check_8874921c0d76_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_28.action = .yes ∧ qualification check_8874921c0d76_28 e = .yes :=
  review_iff check_8874921c0d76_28 e
example : tests check_8874921c0d76_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十条（节选）　对于流浪乞讨的未成年人，应当与流浪的成年人分开救助，提供心理疏导、短期教育，帮助其寻找父母或者其他监护人。
适用语境与履行义务
-/
def check_8874921c0d76_30 : Rule :=
  ⟨"对于流浪乞讨的未成年人", "对于流浪乞讨的未成年人", "", "与流浪的成年人分开救助，提供心理疏导、短期教育，帮助其寻找父母或者其他监护人", .duty⟩
theorem rule_8874921c0d76_30 (e : Evidence) :
    review check_8874921c0d76_30 e = outcome check_8874921c0d76_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_30.context = .yes ∧ e.party check_8874921c0d76_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_30.action = .yes ∧ qualification check_8874921c0d76_30 e = .yes :=
  review_iff check_8874921c0d76_30 e
example : tests check_8874921c0d76_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十四条（节选）　服刑的未成年人没有完成义务教育的，司法行政部门、教育行政部门和刑罚执行机关应当从场地、师资、经费等方面提供保障，保证其继续接受义务教育。
适用语境与履行义务
-/
def check_8874921c0d76_44 : Rule :=
  ⟨"服刑的未成年人没有完成义务教育的", "司法行政部门、教育行政部门和刑罚执行机关", "", "从场地、师资、经费等方面提供保障，保证其继续接受义务教育", .duty⟩
theorem rule_8874921c0d76_44 (e : Evidence) :
    review check_8874921c0d76_44 e = outcome check_8874921c0d76_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_44.context = .yes ∧ e.party check_8874921c0d76_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_44.action = .yes ∧ qualification check_8874921c0d76_44 e = .yes :=
  review_iff check_8874921c0d76_44 e
example : tests check_8874921c0d76_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十五条（节选）　教育、民政、人力资源社会保障等有关部门，居民委员会、村民委员会、学校、父母或者其他监护人等应当协助社区矫正机构进行社区矫正。
适用语境与履行义务
-/
def check_8874921c0d76_45 : Rule :=
  ⟨"教育、民政、人力资源社会保障等有关部门", "居民委员会、村民委员会、学校、父母或者其他监护人等", "", "协助社区矫正机构进行社区矫正", .duty⟩
theorem rule_8874921c0d76_45 (e : Evidence) :
    review check_8874921c0d76_45 e = outcome check_8874921c0d76_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_45.context = .yes ∧ e.party check_8874921c0d76_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_45.action = .yes ∧ qualification check_8874921c0d76_45 e = .yes :=
  review_iff check_8874921c0d76_45 e
example : tests check_8874921c0d76_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十一条（节选）　监护人不明的，应当将其送至救助场所。
适用语境与履行义务
-/
def check_8874921c0d76_51 : Rule :=
  ⟨"监护人不明的", "监护人不明的", "", "将其送至救助场所", .duty⟩
theorem rule_8874921c0d76_51 (e : Evidence) :
    review check_8874921c0d76_51 e = outcome check_8874921c0d76_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_51.context = .yes ∧ e.party check_8874921c0d76_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_51.action = .yes ∧ qualification check_8874921c0d76_51 e = .yes :=
  review_iff check_8874921c0d76_51 e
example : tests check_8874921c0d76_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第八条（节选）　实行代理后，应当在九十日内依法补选产生新的村民委员会主任、副主任。
适用语境与履行义务
-/
def check_3eb5c590b56d_8 : Rule :=
  ⟨"实行代理后", "实行代理后", "", "在九十日内依法补选产生新的村民委员会主任、副主任", .duty⟩
theorem rule_3eb5c590b56d_8 (e : Evidence) :
    review check_3eb5c590b56d_8 e = outcome check_3eb5c590b56d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_8.context = .yes ∧ e.party check_3eb5c590b56d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_8.action = .yes ∧ qualification check_3eb5c590b56d_8 e = .yes :=
  review_iff check_3eb5c590b56d_8 e
example : tests check_3eb5c590b56d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十条（节选）　村民委员会及其成员应当遵守宪法、法律、法规，遵守党和国家的政策，支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识，遵守并组织实施村民自治章程、村规民约，执行村民会议、村民代表会议的决定和决议，办事公道，廉洁奉公，热心为村民服务，接受村民监督。
适用语境与履行义务
-/
def check_3eb5c590b56d_10 : Rule :=
  ⟨"村民委员会及其成员", "村民委员会及其成员", "", "遵守宪法、法律、法规，遵守党和国家的政策，支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识，遵守并组织实施村民自治章程、村规民约，执行村民会议、村民代表会议的决定和决议，办事公道，廉洁奉公，热心为村民服务，接受村民监督", .duty⟩
theorem rule_3eb5c590b56d_10 (e : Evidence) :
    review check_3eb5c590b56d_10 e = outcome check_3eb5c590b56d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_10.context = .yes ∧ e.party check_3eb5c590b56d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_10.action = .yes ∧ qualification check_3eb5c590b56d_10 e = .yes :=
  review_iff check_3eb5c590b56d_10 e
example : tests check_3eb5c590b56d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十三条（节选）　村民小组代行农村集体经济组织职能的，由村民小组会议依照有关法律的规定讨论决定属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，所作决定及实施情况应当及时向本村民小组的村民公布。
限定方式与履行义务
-/
def check_3eb5c590b56d_13 : Rule :=
  ⟨"村民小组代行农村集体经济组织职能的，由村民小组会议依照有关法律的规定讨论决定属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理", "所作决定及实施情况", "及时", "向本村民小组的村民公布", .duty⟩
theorem rule_3eb5c590b56d_13 (e : Evidence) :
    review check_3eb5c590b56d_13 e = outcome check_3eb5c590b56d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_13.context = .yes ∧ e.party check_3eb5c590b56d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_13.action = .yes ∧ qualification check_3eb5c590b56d_13 e = .yes :=
  review_iff check_3eb5c590b56d_13 e
example : tests check_3eb5c590b56d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十一条（节选）　村民代表会议作出的决定不得与村民会议的决议、决定相抵触。
适用语境与禁止行为
-/
def check_3eb5c590b56d_21 : Rule :=
  ⟨"村民代表会议作出的决定", "村民代表会议作出的决定", "", "与村民会议的决议、决定相抵触", .ban⟩
theorem rule_3eb5c590b56d_21 (e : Evidence) :
    review check_3eb5c590b56d_21 e = outcome check_3eb5c590b56d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_21.context = .yes ∧ e.party check_3eb5c590b56d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_21.action = .yes ∧ qualification check_3eb5c590b56d_21 e = .yes :=
  review_iff check_3eb5c590b56d_21 e
example : tests check_3eb5c590b56d_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十三条（节选）　村民代表应当向其推选户或者村民小组负责，并接受村民监督。
适用语境与履行义务
-/
def check_3eb5c590b56d_23 : Rule :=
  ⟨"村民代表", "村民代表", "", "向其推选户或者村民小组负责，并接受村民监督", .duty⟩
theorem rule_3eb5c590b56d_23 (e : Evidence) :
    review check_3eb5c590b56d_23 e = outcome check_3eb5c590b56d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_23.context = .yes ∧ e.party check_3eb5c590b56d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_23.action = .yes ∧ qualification check_3eb5c590b56d_23 e = .yes :=
  review_iff check_3eb5c590b56d_23 e
example : tests check_3eb5c590b56d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十四条（节选）　表决应当经到会人员的过半数通过。
适用语境与履行义务
-/
def check_3eb5c590b56d_24 : Rule :=
  ⟨"表决", "表决", "", "经到会人员的过半数通过", .duty⟩
theorem rule_3eb5c590b56d_24 (e : Evidence) :
    review check_3eb5c590b56d_24 e = outcome check_3eb5c590b56d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_24.context = .yes ∧ e.party check_3eb5c590b56d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_24.action = .yes ∧ qualification check_3eb5c590b56d_24 e = .yes :=
  review_iff check_3eb5c590b56d_24 e
example : tests check_3eb5c590b56d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十七条（节选）　村集体经济收入应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴。
适用语境与履行义务
-/
def check_3eb5c590b56d_37 : Rule :=
  ⟨"村集体经济收入", "村集体经济收入", "", "适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴", .duty⟩
theorem rule_3eb5c590b56d_37 (e : Evidence) :
    review check_3eb5c590b56d_37 e = outcome check_3eb5c590b56d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_37.context = .yes ∧ e.party check_3eb5c590b56d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_37.action = .yes ∧ qualification check_3eb5c590b56d_37 e = .yes :=
  review_iff check_3eb5c590b56d_37 e
example : tests check_3eb5c590b56d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十条（节选）　林地发包方和承包方应当签订承包合同，约定双方的权利和义务。
适用语境与履行义务
-/
def check_62b6d113b4d1_10 : Rule :=
  ⟨"林地发包方和承包方", "林地发包方和承包方", "", "签订承包合同，约定双方的权利和义务", .duty⟩
theorem rule_62b6d113b4d1_10 (e : Evidence) :
    review check_62b6d113b4d1_10 e = outcome check_62b6d113b4d1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_62b6d113b4d1_10.context = .yes ∧ e.party check_62b6d113b4d1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62b6d113b4d1_10.action = .yes ∧ qualification check_62b6d113b4d1_10 e = .yes :=
  review_iff check_62b6d113b4d1_10 e
example : tests check_62b6d113b4d1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十六条（节选）　确实需要占用、征用林地的，以及为建设项目留出通道或者划定保护范围并且在通道或者划定的保护范围内不允许种植林木的，应当依法办理占用或者征用林地手续。
适用语境与履行义务
-/
def check_62b6d113b4d1_16 : Rule :=
  ⟨"确实需要占用、征用林地的，以及为建设项目留出通道或者划定保护范围并且在通道或者划定的保护范围内不允许种植林木的", "确实需要占用、征用林地的，以及为建设项目留出通道或者划定保护范围并且在通道或者划定的保护范围内不允许种植林木的", "", "依法办理占用或者征用林地手续", .duty⟩
theorem rule_62b6d113b4d1_16 (e : Evidence) :
    review check_62b6d113b4d1_16 e = outcome check_62b6d113b4d1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_62b6d113b4d1_16.context = .yes ∧ e.party check_62b6d113b4d1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62b6d113b4d1_16.action = .yes ∧ qualification check_62b6d113b4d1_16 e = .yes :=
  review_iff check_62b6d113b4d1_16 e
example : tests check_62b6d113b4d1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十条（节选）　编制年森林采伐限额的单位剩余的年度一般人工用材林采伐限额，经自治区人民政府林业主管部门核实，可以结转下一年度使用。
适用语境与选择办理
-/
def check_62b6d113b4d1_30 : Rule :=
  ⟨"编制年森林采伐限额的单位剩余的年度一般人工用材林采伐限额，经自治区人民政府林业主管部门核实", "编制年森林采伐限额的单位剩余的年度一般人工用材林采伐限额，经自治区人民政府林业主管部门核实", "", "结转下一年度使用", .choice⟩
theorem rule_62b6d113b4d1_30 (e : Evidence) :
    review check_62b6d113b4d1_30 e = outcome check_62b6d113b4d1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_62b6d113b4d1_30.context = .yes ∧ e.party check_62b6d113b4d1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62b6d113b4d1_30.action = .yes ∧ qualification check_62b6d113b4d1_30 e = .yes :=
  review_iff check_62b6d113b4d1_30 e
example : tests check_62b6d113b4d1_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第六条（节选）　残疾人的扶养人必须对残疾人履行扶养义务。
适用语境与履行义务
-/
def check_aabcd80cb4c1_6 : Rule :=
  ⟨"残疾人的扶养人", "残疾人的扶养人", "", "对残疾人履行扶养义务", .duty⟩
theorem rule_aabcd80cb4c1_6 (e : Evidence) :
    review check_aabcd80cb4c1_6 e = outcome check_aabcd80cb4c1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_aabcd80cb4c1_6.context = .yes ∧ e.party check_aabcd80cb4c1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aabcd80cb4c1_6.action = .yes ∧ qualification check_aabcd80cb4c1_6 e = .yes :=
  review_iff check_aabcd80cb4c1_6 e
example : tests check_aabcd80cb4c1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第八条（节选）　县级以上人民政府应当建立公益性残疾人康复机构，建立健全残疾人康复服务网络。
适用语境与履行义务
-/
def check_aabcd80cb4c1_8 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立公益性残疾人康复机构，建立健全残疾人康复服务网络", .duty⟩
theorem rule_aabcd80cb4c1_8 (e : Evidence) :
    review check_aabcd80cb4c1_8 e = outcome check_aabcd80cb4c1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_aabcd80cb4c1_8.context = .yes ∧ e.party check_aabcd80cb4c1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aabcd80cb4c1_8.action = .yes ∧ qualification check_aabcd80cb4c1_8 e = .yes :=
  review_iff check_aabcd80cb4c1_8 e
example : tests check_aabcd80cb4c1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十六条（节选）　最低生活保障对象中有重度残疾、一户多残、老年残疾、智力残疾和精神残疾等情形的特殊困难家庭，县级人民政府民政部门在确定其最低生活保障差额补助时，应当给予重点照顾。
适用语境与履行义务
-/
def check_aabcd80cb4c1_26 : Rule :=
  ⟨"最低生活保障对象中有重度残疾、一户多残、老年残疾、智力残疾和精神残疾等情形的特殊困难家庭，县级人民政府民政部门在确定其最低生活保障差额补助时", "最低生活保障对象中有重度残疾、一户多残、老年残疾、智力残疾和精神残疾等情形的特殊困难家庭，县级人民政府民政部门在确定其最低生活保障差额补助时", "", "给予重点照顾", .duty⟩
theorem rule_aabcd80cb4c1_26 (e : Evidence) :
    review check_aabcd80cb4c1_26 e = outcome check_aabcd80cb4c1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_aabcd80cb4c1_26.context = .yes ∧ e.party check_aabcd80cb4c1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aabcd80cb4c1_26.action = .yes ∧ qualification check_aabcd80cb4c1_26 e = .yes :=
  review_iff check_aabcd80cb4c1_26 e
example : tests check_aabcd80cb4c1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第九条（节选）　在二十五度以上陡坡地种植经济林的，县级以上人民政府农业、林业等行政主管部门应当指导种植者科学选择树种、种植方式和抚育措施，合理确定规模，采取修建截水沟、蓄水池、排水沟、等高水平条带、边坡种草、梯地、水平台地或者横垄种植法等水土保持措施，尽量保留原有植被，防止造成水土流失。
适用语境与履行义务
-/
def check_02fabbaf05f7_9 : Rule :=
  ⟨"在二十五度以上陡坡地种植经济林的", "县级以上人民政府农业、林业等行政主管部门", "", "指导种植者科学选择树种、种植方式和抚育措施，合理确定规模，采取修建截水沟、蓄水池、排水沟、等高水平条带、边坡种草、梯地、水平台地或者横垄种植法等水土保持措施，尽量保留原有植被，防止造成水土流失", .duty⟩
theorem rule_02fabbaf05f7_9 (e : Evidence) :
    review check_02fabbaf05f7_9 e = outcome check_02fabbaf05f7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_02fabbaf05f7_9.context = .yes ∧ e.party check_02fabbaf05f7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02fabbaf05f7_9.action = .yes ∧ qualification check_02fabbaf05f7_9 e = .yes :=
  review_iff check_02fabbaf05f7_9 e
example : tests check_02fabbaf05f7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十条（节选）　在二十五度以下、五度以上的荒坡地开垦种植农作物，应当采取修建水平梯田、坡面水系整治、蓄水保土耕作等水土保持措施。
适用语境与履行义务
-/
def check_02fabbaf05f7_10 : Rule :=
  ⟨"在二十五度以下、五度以上的荒坡地开垦种植农作物", "在二十五度以下、五度以上的荒坡地开垦种植农作物", "", "采取修建水平梯田、坡面水系整治、蓄水保土耕作等水土保持措施", .duty⟩
theorem rule_02fabbaf05f7_10 (e : Evidence) :
    review check_02fabbaf05f7_10 e = outcome check_02fabbaf05f7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_02fabbaf05f7_10.context = .yes ∧ e.party check_02fabbaf05f7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02fabbaf05f7_10.action = .yes ∧ qualification check_02fabbaf05f7_10 e = .yes :=
  review_iff check_02fabbaf05f7_10 e
example : tests check_02fabbaf05f7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十四条（节选）　自治区人民政府水行政主管部门应当科学规划水土保持监测站布局，建立健全水土保持监测体系，对水土流失进行动态监测。
适用语境与履行义务
-/
def check_02fabbaf05f7_14 : Rule :=
  ⟨"自治区人民政府水行政主管部门", "自治区人民政府水行政主管部门", "", "科学规划水土保持监测站布局，建立健全水土保持监测体系，对水土流失进行动态监测", .duty⟩
theorem rule_02fabbaf05f7_14 (e : Evidence) :
    review check_02fabbaf05f7_14 e = outcome check_02fabbaf05f7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_02fabbaf05f7_14.context = .yes ∧ e.party check_02fabbaf05f7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02fabbaf05f7_14.action = .yes ∧ qualification check_02fabbaf05f7_14 e = .yes :=
  review_iff check_02fabbaf05f7_14 e
example : tests check_02fabbaf05f7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十五条（节选）　自治区人民政府水行政主管部门应当根据水土保持监测情况，每五年对水土流失事项进行公告。
适用语境与履行义务
-/
def check_02fabbaf05f7_15 : Rule :=
  ⟨"自治区人民政府水行政主管部门", "自治区人民政府水行政主管部门", "", "根据水土保持监测情况，每五年对水土流失事项进行公告", .duty⟩
theorem rule_02fabbaf05f7_15 (e : Evidence) :
    review check_02fabbaf05f7_15 e = outcome check_02fabbaf05f7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_02fabbaf05f7_15.context = .yes ∧ e.party check_02fabbaf05f7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02fabbaf05f7_15.action = .yes ∧ qualification check_02fabbaf05f7_15 e = .yes :=
  review_iff check_02fabbaf05f7_15 e
example : tests check_02fabbaf05f7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二条（节选）　在本自治区行政区域内开发、利用、节约、保护、管理水资源，防治水害，必须遵守本办法。
适用语境与履行义务
-/
def check_1082d7ebd9a5_2 : Rule :=
  ⟨"在本自治区行政区域内开发、利用、节约、保护、管理水资源，防治水害", "在本自治区行政区域内开发、利用、节约、保护、管理水资源，防治水害", "", "遵守本办法", .duty⟩
theorem rule_1082d7ebd9a5_2 (e : Evidence) :
    review check_1082d7ebd9a5_2 e = outcome check_1082d7ebd9a5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_2.context = .yes ∧ e.party check_1082d7ebd9a5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_2.action = .yes ∧ qualification check_1082d7ebd9a5_2 e = .yes :=
  review_iff check_1082d7ebd9a5_2 e
example : tests check_1082d7ebd9a5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第八条（节选）　自治区人民政府应当建立自治区水文、水资源信息管理系统数据库。
适用语境与履行义务
-/
def check_1082d7ebd9a5_8 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立自治区水文、水资源信息管理系统数据库", .duty⟩
theorem rule_1082d7ebd9a5_8 (e : Evidence) :
    review check_1082d7ebd9a5_8 e = outcome check_1082d7ebd9a5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_8.context = .yes ∧ e.party check_1082d7ebd9a5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_8.action = .yes ∧ qualification check_1082d7ebd9a5_8 e = .yes :=
  review_iff check_1082d7ebd9a5_8 e
example : tests check_1082d7ebd9a5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十二条（节选）　在水资源短缺的地区，各级人民政府应当支持兴建治旱集水工程。
适用语境与履行义务
-/
def check_1082d7ebd9a5_12 : Rule :=
  ⟨"在水资源短缺的地区", "各级人民政府", "", "支持兴建治旱集水工程", .duty⟩
theorem rule_1082d7ebd9a5_12 (e : Evidence) :
    review check_1082d7ebd9a5_12 e = outcome check_1082d7ebd9a5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_12.context = .yes ∧ e.party check_1082d7ebd9a5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_12.action = .yes ∧ qualification check_1082d7ebd9a5_12 e = .yes :=
  review_iff check_1082d7ebd9a5_12 e
example : tests check_1082d7ebd9a5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十三条（节选）　经有管理权限的县级以上人民政府水行政主管部门同意，可以在水工程保护范围内，从事不影响水工程运行和危害水工程安全的工程建设或者生产作业。
适用语境与选择办理
-/
def check_1082d7ebd9a5_13 : Rule :=
  ⟨"经有管理权限的县级以上人民政府水行政主管部门同意", "经有管理权限的县级以上人民政府水行政主管部门同意", "", "在水工程保护范围内，从事不影响水工程运行和危害水工程安全的工程建设或者生产作业", .choice⟩
theorem rule_1082d7ebd9a5_13 (e : Evidence) :
    review check_1082d7ebd9a5_13 e = outcome check_1082d7ebd9a5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_13.context = .yes ∧ e.party check_1082d7ebd9a5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_13.action = .yes ∧ qualification check_1082d7ebd9a5_13 e = .yes :=
  review_iff check_1082d7ebd9a5_13 e
example : tests check_1082d7ebd9a5_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十八条（节选）　国家所有以及由国务院水行政主管部门或者流域管理机构管理以外的新建水工程保护范围的划定，其所需经费列入工程预算，保护范围应当设立地界标志，并与主体工程同时验收。
适用语境与履行义务
-/
def check_1082d7ebd9a5_18 : Rule :=
  ⟨"国家所有以及由国务院水行政主管部门或者流域管理机构管理以外的新建水工程保护范围的划定，其所需经费列入工程预算", "保护范围", "", "设立地界标志，并与主体工程同时验收", .duty⟩
theorem rule_1082d7ebd9a5_18 (e : Evidence) :
    review check_1082d7ebd9a5_18 e = outcome check_1082d7ebd9a5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_18.context = .yes ∧ e.party check_1082d7ebd9a5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_18.action = .yes ∧ qualification check_1082d7ebd9a5_18 e = .yes :=
  review_iff check_1082d7ebd9a5_18 e
example : tests check_1082d7ebd9a5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第三十一条（节选）　取水户应当于每年年底前向原批准发放取水许可证的县级以上人民政府水行政主管部门申请下年度取水计划，并按经批准的取水量取水。
适用语境与履行义务
-/
def check_1082d7ebd9a5_31 : Rule :=
  ⟨"取水户", "取水户", "", "于每年年底前向原批准发放取水许可证的县级以上人民政府水行政主管部门申请下年度取水计划，并按经批准的取水量取水", .duty⟩
theorem rule_1082d7ebd9a5_31 (e : Evidence) :
    review check_1082d7ebd9a5_31 e = outcome check_1082d7ebd9a5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1082d7ebd9a5_31.context = .yes ∧ e.party check_1082d7ebd9a5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1082d7ebd9a5_31.action = .yes ∧ qualification check_1082d7ebd9a5_31 e = .yes :=
  review_iff check_1082d7ebd9a5_31 e
example : tests check_1082d7ebd9a5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第七条（节选）　对贯彻执行渔业法律、法规，发展渔业生产做出显著成绩或者从事渔业科学技术研究，对渔业资源增殖、保护有重大贡献以及检举、制止破坏渔业资源行为有功的单位和个人，各级人民政府应当给予奖励。
适用语境与履行义务
-/
def check_c58b2087891c_7 : Rule :=
  ⟨"对贯彻执行渔业法律、法规，发展渔业生产做出显著成绩或者从事渔业科学技术研究，对渔业资源增殖、保护有重大贡献以及检举、制止破坏渔业资源行为有功的单位和个人", "各级人民政府", "", "给予奖励", .duty⟩
theorem rule_c58b2087891c_7 (e : Evidence) :
    review check_c58b2087891c_7 e = outcome check_c58b2087891c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_7.context = .yes ∧ e.party check_c58b2087891c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_7.action = .yes ∧ qualification check_c58b2087891c_7 e = .yes :=
  review_iff check_c58b2087891c_7 e
example : tests check_c58b2087891c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第九条（节选）　各级人民政府对依法开发荒芜水域、滩涂，从事养殖、培育和推广优良品种的单位和个人，应当在资金、物资和技术等方面给予扶持。
适用语境与履行义务
-/
def check_c58b2087891c_9 : Rule :=
  ⟨"各级人民政府对依法开发荒芜水域、滩涂，从事养殖、培育和推广优良品种的单位和个人", "各级人民政府对依法开发荒芜水域、滩涂，从事养殖、培育和推广优良品种的单位和个人", "", "在资金、物资和技术等方面给予扶持", .duty⟩
theorem rule_c58b2087891c_9 (e : Evidence) :
    review check_c58b2087891c_9 e = outcome check_c58b2087891c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_9.context = .yes ∧ e.party check_c58b2087891c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_9.action = .yes ∧ qualification check_c58b2087891c_9 e = .yes :=
  review_iff check_c58b2087891c_9 e
example : tests check_c58b2087891c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十五条（节选）　县级以上人民政府渔业行政主管部门应当因地制宜，统一规划，积极采取建造人工鱼礁、设置人工鱼巢、组织人工增殖放流等措施，改造渔场环境，增殖渔业资源。
适用语境与履行义务
-/
def check_c58b2087891c_25 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "县级以上人民政府渔业行政主管部门", "", "因地制宜，统一规划，积极采取建造人工鱼礁、设置人工鱼巢、组织人工增殖放流等措施，改造渔场环境，增殖渔业资源", .duty⟩
theorem rule_c58b2087891c_25 (e : Evidence) :
    review check_c58b2087891c_25 e = outcome check_c58b2087891c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_25.context = .yes ∧ e.party check_c58b2087891c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_25.action = .yes ∧ qualification check_c58b2087891c_25 e = .yes :=
  review_iff check_c58b2087891c_25 e
example : tests check_c58b2087891c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十六条（节选）　对在江河、水库、海洋沿岸、港湾等水域人工增殖放流的单位，各级人民政府应当在资金、技术和物资上给予支持。
适用语境与履行义务
-/
def check_c58b2087891c_26 : Rule :=
  ⟨"对在江河、水库、海洋沿岸、港湾等水域人工增殖放流的单位", "各级人民政府", "", "在资金、技术和物资上给予支持", .duty⟩
theorem rule_c58b2087891c_26 (e : Evidence) :
    review check_c58b2087891c_26 e = outcome check_c58b2087891c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_26.context = .yes ∧ e.party check_c58b2087891c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_26.action = .yes ∧ qualification check_c58b2087891c_26 e = .yes :=
  review_iff check_c58b2087891c_26 e
example : tests check_c58b2087891c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十二条（节选）　收购部门发现幼体超过百分之三十时，应当拒绝收购，并报渔政监督管理机构处理。
适用语境与履行义务
-/
def check_c58b2087891c_32 : Rule :=
  ⟨"收购部门发现幼体超过百分之三十时", "收购部门发现幼体超过百分之三十时", "", "拒绝收购，并报渔政监督管理机构处理", .duty⟩
theorem rule_c58b2087891c_32 (e : Evidence) :
    review check_c58b2087891c_32 e = outcome check_c58b2087891c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_32.context = .yes ∧ e.party check_c58b2087891c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_32.action = .yes ∧ qualification check_c58b2087891c_32 e = .yes :=
  review_iff check_c58b2087891c_32 e
example : tests check_c58b2087891c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十四条（节选）　各级人民政府渔业行政主管部门应当加强对渔业水域污染情况的监测。
适用语境与履行义务
-/
def check_c58b2087891c_34 : Rule :=
  ⟨"各级人民政府渔业行政主管部门", "各级人民政府渔业行政主管部门", "", "加强对渔业水域污染情况的监测", .duty⟩
theorem rule_c58b2087891c_34 (e : Evidence) :
    review check_c58b2087891c_34 e = outcome check_c58b2087891c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_34.context = .yes ∧ e.party check_c58b2087891c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_34.action = .yes ∧ qualification check_c58b2087891c_34 e = .yes :=
  review_iff check_c58b2087891c_34 e
example : tests check_c58b2087891c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十条（节选）　县级以上人民政府有关主管部门应当根据各自职责和业务范围，建立健全专业监测站点和网络。
适用语境与履行义务
-/
def check_1f21668d2bba_30 : Rule :=
  ⟨"县级以上人民政府有关主管部门", "县级以上人民政府有关主管部门", "", "根据各自职责和业务范围，建立健全专业监测站点和网络", .duty⟩
theorem rule_1f21668d2bba_30 (e : Evidence) :
    review check_1f21668d2bba_30 e = outcome check_1f21668d2bba_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_30.context = .yes ∧ e.party check_1f21668d2bba_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_30.action = .yes ∧ qualification check_1f21668d2bba_30 e = .yes :=
  review_iff check_1f21668d2bba_30 e
example : tests check_1f21668d2bba_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第五十一条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应当向社会公开抢险救灾、救济、社会捐助等款物的分配和使用等情况，并接受有关部门的审计和监督。
适用语境与履行义务
-/
def check_1f21668d2bba_51 : Rule :=
  ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会", "县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会", "", "向社会公开抢险救灾、救济、社会捐助等款物的分配和使用等情况，并接受有关部门的审计和监督", .duty⟩
theorem rule_1f21668d2bba_51 (e : Evidence) :
    review check_1f21668d2bba_51 e = outcome check_1f21668d2bba_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_51.context = .yes ∧ e.party check_1f21668d2bba_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_51.action = .yes ∧ qualification check_1f21668d2bba_51 e = .yes :=
  review_iff check_1f21668d2bba_51 e
example : tests check_1f21668d2bba_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第五条（节选）　边境市、县（市、区）红十字会可以根据国际合作协议和国家有关工作机制，开展国际人道救助、志愿服务、红十字青少年等工作。
适用语境与选择办理
-/
def check_bedbd3cbe742_5 : Rule :=
  ⟨"边境市、县（市、区）红十字会", "边境市、县（市、区）红十字会", "", "根据国际合作协议和国家有关工作机制，开展国际人道救助、志愿服务、红十字青少年等工作", .choice⟩
theorem rule_bedbd3cbe742_5 (e : Evidence) :
    review check_bedbd3cbe742_5 e = outcome check_bedbd3cbe742_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedbd3cbe742_5.context = .yes ∧ e.party check_bedbd3cbe742_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedbd3cbe742_5.action = .yes ∧ qualification check_bedbd3cbe742_5 e = .yes :=
  review_iff check_bedbd3cbe742_5 e
example : tests check_bedbd3cbe742_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当确定专职人员负责老年人权益保障工作。
适用语境与履行义务
-/
def check_d3d3cafba063_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "确定专职人员负责老年人权益保障工作", .duty⟩
theorem rule_d3d3cafba063_4 (e : Evidence) :
    review check_d3d3cafba063_4 e = outcome check_d3d3cafba063_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_4.context = .yes ∧ e.party check_d3d3cafba063_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_4.action = .yes ∧ qualification check_d3d3cafba063_4 e = .yes :=
  review_iff check_d3d3cafba063_4 e
example : tests check_d3d3cafba063_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位、居民委员会、村民委员会、城乡社区以及其他组织，应当开展敬老、爱老、助老活动。
适用语境与履行义务
-/
def check_d3d3cafba063_9 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、居民委员会、村民委员会、城乡社区以及其他组织", "国家机关、社会团体、企业事业单位、居民委员会、村民委员会、城乡社区以及其他组织", "", "开展敬老、爱老、助老活动", .duty⟩
theorem rule_d3d3cafba063_9 (e : Evidence) :
    review check_d3d3cafba063_9 e = outcome check_d3d3cafba063_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_9.context = .yes ∧ e.party check_d3d3cafba063_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_9.action = .yes ∧ qualification check_d3d3cafba063_9 e = .yes :=
  review_iff check_d3d3cafba063_9 e
example : tests check_d3d3cafba063_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十条（节选）　老年人养老以居家为基础，家庭成员应当自觉承担家庭责任，尊重、关心和照料老年人。
适用语境与履行义务
-/
def check_d3d3cafba063_10 : Rule :=
  ⟨"老年人养老以居家为基础", "家庭成员", "", "自觉承担家庭责任，尊重、关心和照料老年人", .duty⟩
theorem rule_d3d3cafba063_10 (e : Evidence) :
    review check_d3d3cafba063_10 e = outcome check_d3d3cafba063_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_10.context = .yes ∧ e.party check_d3d3cafba063_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_10.action = .yes ∧ qualification check_d3d3cafba063_10 e = .yes :=
  review_iff check_d3d3cafba063_10 e
example : tests check_d3d3cafba063_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十四条（节选）　老年人离婚、再婚后的家庭生活，赡养人或者其他亲属不得干涉。
适用语境与禁止行为
-/
def check_d3d3cafba063_14 : Rule :=
  ⟨"老年人离婚、再婚后的家庭生活", "赡养人或者其他亲属", "", "干涉", .ban⟩
theorem rule_d3d3cafba063_14 (e : Evidence) :
    review check_d3d3cafba063_14 e = outcome check_d3d3cafba063_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_14.context = .yes ∧ e.party check_d3d3cafba063_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_14.action = .yes ∧ qualification check_d3d3cafba063_14 e = .yes :=
  review_iff check_d3d3cafba063_14 e
example : tests check_d3d3cafba063_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十三条（节选）　老年人可以与居民委员会、村民委员会、集体经济组织、养老机构或者法定继承人以外的个人签订遗赠扶养、以地养老、以房养老协议或者其他扶助养老协议。
适用语境与选择办理
-/
def check_d3d3cafba063_23 : Rule :=
  ⟨"老年人", "老年人", "", "与居民委员会、村民委员会、集体经济组织、养老机构或者法定继承人以外的个人签订遗赠扶养、以地养老、以房养老协议或者其他扶助养老协议", .choice⟩
theorem rule_d3d3cafba063_23 (e : Evidence) :
    review check_d3d3cafba063_23 e = outcome check_d3d3cafba063_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_23.context = .yes ∧ e.party check_d3d3cafba063_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_23.action = .yes ∧ qualification check_d3d3cafba063_23 e = .yes :=
  review_iff check_d3d3cafba063_23 e
example : tests check_d3d3cafba063_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十四条（节选）　县级以上人民政府应当制定社会养老服务发展规划和养老服务设施建设规划，推进养老服务业制度、标准、设施、人才队伍建设，构建居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系，满足老年人养老服务需求。
适用语境与履行义务
-/
def check_d3d3cafba063_24 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定社会养老服务发展规划和养老服务设施建设规划，推进养老服务业制度、标准、设施、人才队伍建设，构建居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系，满足老年人养老服务需求", .duty⟩
theorem rule_d3d3cafba063_24 (e : Evidence) :
    review check_d3d3cafba063_24 e = outcome check_d3d3cafba063_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_24.context = .yes ∧ e.party check_d3d3cafba063_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_24.action = .yes ∧ qualification check_d3d3cafba063_24 e = .yes :=
  review_iff check_d3d3cafba063_24 e
example : tests check_d3d3cafba063_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十三条（节选）　县级以上人民政府应当把养老护理人员技能培训纳入城乡就业培训范围，对符合条件的参加养老护理职业培训和职业技能鉴定的从业人员按照国家和自治区有关规定给予相关补贴。
适用语境与履行义务
-/
def check_d3d3cafba063_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "把养老护理人员技能培训纳入城乡就业培训范围，对符合条件的参加养老护理职业培训和职业技能鉴定的从业人员按照国家和自治区有关规定给予相关补贴", .duty⟩
theorem rule_d3d3cafba063_33 (e : Evidence) :
    review check_d3d3cafba063_33 e = outcome check_d3d3cafba063_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_33.context = .yes ∧ e.party check_d3d3cafba063_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_33.action = .yes ∧ qualification check_d3d3cafba063_33 e = .yes :=
  review_iff check_d3d3cafba063_33 e
example : tests check_d3d3cafba063_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十条（节选）　实施老年人家庭无障碍设施改造计划，应当优先安排贫困、病残、高龄、独居、空巢、失能等特殊困难老年人家庭，并给予适当补助。
适用语境与履行义务
-/
def check_d3d3cafba063_50 : Rule :=
  ⟨"实施老年人家庭无障碍设施改造计划", "实施老年人家庭无障碍设施改造计划", "", "优先安排贫困、病残、高龄、独居、空巢、失能等特殊困难老年人家庭，并给予适当补助", .duty⟩
theorem rule_d3d3cafba063_50 (e : Evidence) :
    review check_d3d3cafba063_50 e = outcome check_d3d3cafba063_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_50.context = .yes ∧ e.party check_d3d3cafba063_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_50.action = .yes ∧ qualification check_d3d3cafba063_50 e = .yes :=
  review_iff check_d3d3cafba063_50 e
example : tests check_d3d3cafba063_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十四条（节选）　县级以上人民政府应当制定扶持政策，培育和发展基层老年协会等老年人组织，加强老年人组织规范化建设，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展。
适用语境与履行义务
-/
def check_d3d3cafba063_54 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定扶持政策，培育和发展基层老年协会等老年人组织，加强老年人组织规范化建设，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展", .duty⟩
theorem rule_d3d3cafba063_54 (e : Evidence) :
    review check_d3d3cafba063_54 e = outcome check_d3d3cafba063_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d3cafba063_54.context = .yes ∧ e.party check_d3d3cafba063_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d3cafba063_54.action = .yes ∧ qualification check_d3d3cafba063_54 e = .yes :=
  review_iff check_d3d3cafba063_54 e
example : tests check_d3d3cafba063_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二条（节选）　在本自治区行政区域内从事能源开发、利用、监督管理以及有关节能活动的单位和个人，应当遵守本办法。
适用语境与履行义务
-/
def check_42a2ead5104d_2 : Rule :=
  ⟨"在本自治区行政区域内从事能源开发、利用、监督管理以及有关节能活动的单位和个人", "在本自治区行政区域内从事能源开发、利用、监督管理以及有关节能活动的单位和个人", "", "遵守本办法", .duty⟩
theorem rule_42a2ead5104d_2 (e : Evidence) :
    review check_42a2ead5104d_2 e = outcome check_42a2ead5104d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_42a2ead5104d_2.context = .yes ∧ e.party check_42a2ead5104d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42a2ead5104d_2.action = .yes ∧ qualification check_42a2ead5104d_2 e = .yes :=
  review_iff check_42a2ead5104d_2 e
example : tests check_42a2ead5104d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三条（节选）　节能工作应当坚持政府主导、市场调节、技术推进和以企业为主体、全社会共同参与的原则。
适用语境与履行义务
-/
def check_42a2ead5104d_3 : Rule :=
  ⟨"节能工作", "节能工作", "", "坚持政府主导、市场调节、技术推进和以企业为主体、全社会共同参与的原则", .duty⟩
theorem rule_42a2ead5104d_3 (e : Evidence) :
    review check_42a2ead5104d_3 e = outcome check_42a2ead5104d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_42a2ead5104d_3.context = .yes ∧ e.party check_42a2ead5104d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42a2ead5104d_3.action = .yes ∧ qualification check_42a2ead5104d_3 e = .yes :=
  review_iff check_42a2ead5104d_3 e
example : tests check_42a2ead5104d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
