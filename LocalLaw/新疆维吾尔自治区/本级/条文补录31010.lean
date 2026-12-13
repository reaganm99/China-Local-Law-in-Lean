import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十条（节选）　沙化土地所在地区的各级人民政府应当有计划地推广应用各种节水技术措施，严格执行农业用水灌溉定额，提高水资源利用率。
整句前提与履行义务
-/
def check_dfe7bd8f41df_20 : Rule :=
  ⟨"沙化土地所在地区的各级人民政府", "沙化土地所在地区的各级人民政府", "", "有计划地推广应用各种节水技术措施，严格执行农业用水灌溉定额，提高水资源利用率", .duty⟩
theorem rule_dfe7bd8f41df_20 (e : Evidence) :
    review check_dfe7bd8f41df_20 e = outcome check_dfe7bd8f41df_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfe7bd8f41df_20.context = .yes ∧ e.party check_dfe7bd8f41df_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfe7bd8f41df_20.action = .yes ∧ qualification check_dfe7bd8f41df_20 e = .yes :=
  review_iff check_dfe7bd8f41df_20 e
example : tests check_dfe7bd8f41df_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十四条（节选）　沙化土地所在地区的各级人民政府应当因地制宜采取人工固沙造林种草、飞播固沙造林种草、封沙育林育草、退化植被修复以及合理调配生态用水等措施，对沙化土地实施综合治理。
整句前提与履行义务
-/
def check_dfe7bd8f41df_24 : Rule :=
  ⟨"沙化土地所在地区的各级人民政府", "沙化土地所在地区的各级人民政府", "", "因地制宜采取人工固沙造林种草、飞播固沙造林种草、封沙育林育草、退化植被修复以及合理调配生态用水等措施，对沙化土地实施综合治理", .duty⟩
theorem rule_dfe7bd8f41df_24 (e : Evidence) :
    review check_dfe7bd8f41df_24 e = outcome check_dfe7bd8f41df_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfe7bd8f41df_24.context = .yes ∧ e.party check_dfe7bd8f41df_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfe7bd8f41df_24.action = .yes ∧ qualification check_dfe7bd8f41df_24 e = .yes :=
  review_iff check_dfe7bd8f41df_24 e
example : tests check_dfe7bd8f41df_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十五条（节选）　沙化土地所在地区的各级人民政府应当对沙化耕地采取轮作、秸秆还田、培肥地力以及冬春季免耕留茬等保护性耕作措施，防止土地持续沙化。
整句前提与履行义务
-/
def check_dfe7bd8f41df_25 : Rule :=
  ⟨"沙化土地所在地区的各级人民政府", "沙化土地所在地区的各级人民政府", "", "对沙化耕地采取轮作、秸秆还田、培肥地力以及冬春季免耕留茬等保护性耕作措施，防止土地持续沙化", .duty⟩
theorem rule_dfe7bd8f41df_25 (e : Evidence) :
    review check_dfe7bd8f41df_25 e = outcome check_dfe7bd8f41df_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfe7bd8f41df_25.context = .yes ∧ e.party check_dfe7bd8f41df_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfe7bd8f41df_25.action = .yes ∧ qualification check_dfe7bd8f41df_25 e = .yes :=
  review_iff check_dfe7bd8f41df_25 e
example : tests check_dfe7bd8f41df_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第二十七条（节选）　沙化土地所在地区的县级以上人民政府应当组织气象主管机构和生态环境、农业农村、林业草原、水行政等有关部门根据气候条件，依法开展人工增雨（雪）作业，促进沙化土地生态保护和修复。
整句前提与履行义务
-/
def check_dfe7bd8f41df_27 : Rule :=
  ⟨"沙化土地所在地区的县级以上人民政府", "沙化土地所在地区的县级以上人民政府", "", "组织气象主管机构和生态环境、农业农村、林业草原、水行政等有关部门根据气候条件，依法开展人工增雨（雪）作业，促进沙化土地生态保护和修复", .duty⟩
theorem rule_dfe7bd8f41df_27 (e : Evidence) :
    review check_dfe7bd8f41df_27 e = outcome check_dfe7bd8f41df_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfe7bd8f41df_27.context = .yes ∧ e.party check_dfe7bd8f41df_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfe7bd8f41df_27.action = .yes ∧ qualification check_dfe7bd8f41df_27 e = .yes :=
  review_iff check_dfe7bd8f41df_27 e
example : tests check_dfe7bd8f41df_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十八条（节选）　特殊情况下，自治区防汛指挥机构可以宣布提前或者延长防汛期。
整句前提与选择办理
-/
def check_752bd0e5a611_18 : Rule :=
  ⟨"特殊情况下", "自治区防汛指挥机构", "", "宣布提前或者延长防汛期", .choice⟩
theorem rule_752bd0e5a611_18 (e : Evidence) :
    review check_752bd0e5a611_18 e = outcome check_752bd0e5a611_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_752bd0e5a611_18.context = .yes ∧ e.party check_752bd0e5a611_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_752bd0e5a611_18.action = .yes ∧ qualification check_752bd0e5a611_18 e = .yes :=
  review_iff check_752bd0e5a611_18 e
example : tests check_752bd0e5a611_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十一条（节选）　县级以上人民政府防汛指挥机构负责防汛抗洪的决策指挥、组织协调和监督检查
明示办理主体与职责范围
-/
def subjects_752bd0e5a611_21 : List String := ["县级以上人民政府防汛指挥机构"]
def check_752bd0e5a611_21 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_752bd0e5a611_21 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府防汛指挥机构负责防汛抗洪的决策指挥、组织协调和监督检查" then "已见履职记录" else "未见履职记录")
  else none
theorem rule_752bd0e5a611_21 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_752bd0e5a611_21 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_752bd0e5a611_21 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_752bd0e5a611_21]
example : check_752bd0e5a611_21 "县级以上人民政府防汛指挥机构" true true false (fun _ => true) = some "已见履职记录" := by decide
example : check_752bd0e5a611_21 "县级以上人民政府防汛指挥机构" true true false (fun _ => false) = some "未见履职记录" := by decide
example : check_752bd0e5a611_21 "未列入" true true false (fun _ => true) = none := by decide
example : check_752bd0e5a611_21 "县级以上人民政府防汛指挥机构" true true true (fun _ => true) = none := by decide
example : check_752bd0e5a611_21 "县级以上人民政府防汛指挥机构" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第二十二条（节选）　有防汛任务的部门和单位应当组建防汛抢险队伍，服从防汛指挥机构的调度指挥，建立防汛岗位责任制，明确防汛责任人。
整句前提与履行义务
-/
def check_752bd0e5a611_22 : Rule :=
  ⟨"有防汛任务的部门和单位", "有防汛任务的部门和单位", "", "组建防汛抢险队伍，服从防汛指挥机构的调度指挥，建立防汛岗位责任制，明确防汛责任人", .duty⟩
theorem rule_752bd0e5a611_22 (e : Evidence) :
    review check_752bd0e5a611_22 e = outcome check_752bd0e5a611_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_752bd0e5a611_22.context = .yes ∧ e.party check_752bd0e5a611_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_752bd0e5a611_22.action = .yes ∧ qualification check_752bd0e5a611_22 e = .yes :=
  review_iff check_752bd0e5a611_22 e
example : tests check_752bd0e5a611_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第三十六条（节选）　受洪水威胁地区的油田、管道、铁路、公路、矿山、电力、通信等企业、事业单位应当按照防洪规划的要求，兴建必要的防洪自保工程。
整句前提与履行义务
-/
def check_752bd0e5a611_36 : Rule :=
  ⟨"受洪水威胁地区的油田、管道、铁路、公路、矿山、电力、通信等企业、事业单位", "受洪水威胁地区的油田、管道、铁路、公路、矿山、电力、通信等企业、事业单位", "", "按照防洪规划的要求，兴建必要的防洪自保工程", .duty⟩
theorem rule_752bd0e5a611_36 (e : Evidence) :
    review check_752bd0e5a611_36 e = outcome check_752bd0e5a611_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_752bd0e5a611_36.context = .yes ∧ e.party check_752bd0e5a611_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_752bd0e5a611_36.action = .yes ∧ qualification check_752bd0e5a611_36 e = .yes :=
  review_iff check_752bd0e5a611_36 e
example : tests check_752bd0e5a611_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第十条（节选）　防震减灾规划应当符合本级国民经济和社会发展规划的要求，并与土地利用总体规划、城乡规划相衔接。
整句前提与履行义务
-/
def check_314815dd714e_10 : Rule :=
  ⟨"防震减灾规划", "防震减灾规划", "", "符合本级国民经济和社会发展规划的要求，并与土地利用总体规划、城乡规划相衔接", .duty⟩
theorem rule_314815dd714e_10 (e : Evidence) :
    review check_314815dd714e_10 e = outcome check_314815dd714e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_10.context = .yes ∧ e.party check_314815dd714e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_10.action = .yes ∧ qualification check_314815dd714e_10 e = .yes :=
  review_iff check_314815dd714e_10 e
example : tests check_314815dd714e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十七条（节选）　设计单位应当按照抗震设防要求和工程建设强制性标准进行抗震设计，并对抗震设计质量以及出具的施工图设计文件准确性负责。
整句前提与履行义务
-/
def check_314815dd714e_27 : Rule :=
  ⟨"设计单位", "设计单位", "", "按照抗震设防要求和工程建设强制性标准进行抗震设计，并对抗震设计质量以及出具的施工图设计文件准确性负责", .duty⟩
theorem rule_314815dd714e_27 (e : Evidence) :
    review check_314815dd714e_27 e = outcome check_314815dd714e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_27.context = .yes ∧ e.party check_314815dd714e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_27.action = .yes ∧ qualification check_314815dd714e_27 e = .yes :=
  review_iff check_314815dd714e_27 e
example : tests check_314815dd714e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十一条（节选）　地震应急预案应当根据实际情况适时修订，并按照原程序报送备案。
同一事项的主体范围与履行义务
-/
def check_314815dd714e_31 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "地震应急预案", "", "根据实际情况适时修订，并按照原程序报送备案", .duty⟩
theorem rule_314815dd714e_31 (e : Evidence) :
    review check_314815dd714e_31 e = outcome check_314815dd714e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_31.context = .yes ∧ e.party check_314815dd714e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_31.action = .yes ∧ qualification check_314815dd714e_31 e = .yes :=
  review_iff check_314815dd714e_31 e
example : tests check_314815dd714e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十四条（节选）　当地人民政府应当公告地震可能影响的区域范围和程度
明示义务主体与共同条件
-/
def subjects_314815dd714e_34 : List String := ["当地人民政府"]
def check_314815dd714e_34 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_314815dd714e_34 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "当地人民政府应当公告地震可能影响的区域范围和程度" then "已记载履行" else "缺履行记录")
  else none
theorem rule_314815dd714e_34 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_314815dd714e_34 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_314815dd714e_34 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_314815dd714e_34]
example : check_314815dd714e_34 "当地人民政府" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_314815dd714e_34 "当地人民政府" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_314815dd714e_34 "未列入" true true false (fun _ => true) = none := by decide
example : check_314815dd714e_34 "当地人民政府" true true true (fun _ => true) = none := by decide
example : check_314815dd714e_34 "当地人民政府" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十五条（节选）　破坏性地震临震预报期内未发生地震，原发布机关应当做出撤销或者延期的决定，并向社会公布。
整句前提与履行义务
-/
def check_314815dd714e_35 : Rule :=
  ⟨"破坏性地震临震预报期内未发生地震", "原发布机关", "", "做出撤销或者延期的决定，并向社会公布", .duty⟩
theorem rule_314815dd714e_35 (e : Evidence) :
    review check_314815dd714e_35 e = outcome check_314815dd714e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_35.context = .yes ∧ e.party check_314815dd714e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_35.action = .yes ∧ qualification check_314815dd714e_35 e = .yes :=
  review_iff check_314815dd714e_35 e
example : tests check_314815dd714e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十条（节选）　公安机关应当加强治安管理，维护社会秩序。
整句前提与履行义务
-/
def check_314815dd714e_40 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强治安管理，维护社会秩序", .duty⟩
theorem rule_314815dd714e_40 (e : Evidence) :
    review check_314815dd714e_40 e = outcome check_314815dd714e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_40.context = .yes ∧ e.party check_314815dd714e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_40.action = .yes ∧ qualification check_314815dd714e_40 e = .yes :=
  review_iff check_314815dd714e_40 e
example : tests check_314815dd714e_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十一条（节选）　地震灾区人民政府及有关部门应当优先恢复交通运输、通信、供水、排水、供电、供气、输油等工程，为受灾人员生活和生产经营提供条件。
整句前提与履行义务
-/
def check_314815dd714e_41 : Rule :=
  ⟨"地震灾区人民政府及有关部门", "地震灾区人民政府及有关部门", "优先", "恢复交通运输、通信、供水、排水、供电、供气、输油等工程，为受灾人员生活和生产经营提供条件", .duty⟩
theorem rule_314815dd714e_41 (e : Evidence) :
    review check_314815dd714e_41 e = outcome check_314815dd714e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_41.context = .yes ∧ e.party check_314815dd714e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_41.action = .yes ∧ qualification check_314815dd714e_41 e = .yes :=
  review_iff check_314815dd714e_41 e
example : tests check_314815dd714e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十二条（节选）　重大、较大、一般地震灾害发生后，自治区人民政府应当根据实际需要组织编制地震灾后恢复重建规划。
整句前提与履行义务
-/
def check_314815dd714e_42 : Rule :=
  ⟨"重大、较大、一般地震灾害发生后", "自治区人民政府", "", "根据实际需要组织编制地震灾后恢复重建规划", .duty⟩
theorem rule_314815dd714e_42 (e : Evidence) :
    review check_314815dd714e_42 e = outcome check_314815dd714e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_42.context = .yes ∧ e.party check_314815dd714e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_42.action = .yes ∧ qualification check_314815dd714e_42 e = .yes :=
  review_iff check_314815dd714e_42 e
example : tests check_314815dd714e_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十五条（节选）　县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门应当加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查
明示义务主体与共同条件
-/
def subjects_314815dd714e_45 : List String := ["县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门"]
def check_314815dd714e_45 (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_314815dd714e_45 ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门应当加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查" then "已记载履行" else "缺履行记录")
  else none
theorem rule_314815dd714e_45 (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_314815dd714e_45 p same applicable exempt done).isSome = true ↔
      p ∈ subjects_314815dd714e_45 ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_314815dd714e_45]
example : check_314815dd714e_45 "县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门" true true false (fun _ => true) = some "已记载履行" := by decide
example : check_314815dd714e_45 "县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门" true true false (fun _ => false) = some "缺履行记录" := by decide
example : check_314815dd714e_45 "未列入" true true false (fun _ => true) = none := by decide
example : check_314815dd714e_45 "县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门" true true true (fun _ => true) = none := by decide
example : check_314815dd714e_45 "县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门" false true false (fun _ => true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第四十六条（节选）　县级以上人民政府财政、审计、民政等有关部门应当加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理。
整句前提与履行义务
-/
def check_314815dd714e_46 : Rule :=
  ⟨"县级以上人民政府财政、审计、民政等有关部门", "县级以上人民政府财政、审计、民政等有关部门", "", "加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理", .duty⟩
theorem rule_314815dd714e_46 (e : Evidence) :
    review check_314815dd714e_46 e = outcome check_314815dd714e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_314815dd714e_46.context = .yes ∧ e.party check_314815dd714e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314815dd714e_46.action = .yes ∧ qualification check_314815dd714e_46 e = .yes :=
  review_iff check_314815dd714e_46 e
example : tests check_314815dd714e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
