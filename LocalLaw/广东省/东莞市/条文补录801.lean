import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第四条（节选）　其他有关部门应当按照各自职责做好优化营商环境相关工作。
职责分工事项
-/
def check_1b25e04c884f_4 : Rule := ⟨.allocated, "其他有关部门", "做好优化营商环境相关工作"⟩
theorem rule_1b25e04c884f_4 (x : Record) :
    assess check_1b25e04c884f_4 x = .missing ↔
      x.inScope check_1b25e04c884f_4.office check_1b25e04c884f_4.matter = .yes ∧
      allocation check_1b25e04c884f_4 x = .yes ∧ x.performed check_1b25e04c884f_4.office check_1b25e04c884f_4.matter = .no :=
  missing_iff _ _
example : tests check_1b25e04c884f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_77da23ff9927_19 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关的工作机构", "组织实施"⟩
theorem rule_77da23ff9927_19 (x : Record) :
    assess check_77da23ff9927_19 x = .missing ↔
      x.inScope check_77da23ff9927_19.office check_77da23ff9927_19.matter = .yes ∧
      allocation check_77da23ff9927_19 x = .yes ∧ x.performed check_77da23ff9927_19.office check_77da23ff9927_19.matter = .no :=
  missing_iff _ _
example : tests check_77da23ff9927_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第五条（节选）　市自然资源部门负责综合协调、管理城中村改造工作。
直接负责事项
-/
def check_6f9e7ad19338_5 : Rule := ⟨.direct, "市自然资源部门", "综合协调、管理城中村改造工作"⟩
theorem rule_6f9e7ad19338_5 (x : Record) :
    assess check_6f9e7ad19338_5 x = .missing ↔
      x.inScope check_6f9e7ad19338_5.office check_6f9e7ad19338_5.matter = .yes ∧
      allocation check_6f9e7ad19338_5 x = .yes ∧ x.performed check_6f9e7ad19338_5.office check_6f9e7ad19338_5.matter = .no :=
  missing_iff _ _
example : tests check_6f9e7ad19338_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第五条（节选）　生态环境、自然资源等主管部门和市场监督管理部门、公安机关按照各自职责，做好城市管理综合执法相关工作。
职责分工事项
-/
def check_ddb2befdfc25_5 : Rule := ⟨.allocated, "生态环境、自然资源等主管部门和市场监督管理部门、公安机关", "做好城市管理综合执法相关工作"⟩
theorem rule_ddb2befdfc25_5 (x : Record) :
    assess check_ddb2befdfc25_5 x = .missing ↔
      x.inScope check_ddb2befdfc25_5.office check_ddb2befdfc25_5.matter = .yes ∧
      allocation check_ddb2befdfc25_5 x = .yes ∧ x.performed check_ddb2befdfc25_5.office check_ddb2befdfc25_5.matter = .no :=
  missing_iff _ _
example : tests check_ddb2befdfc25_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第四条（节选）　市住房城乡建设、交通运输、水务、发展改革等部门负责对其主管的工程项目的建筑垃圾源头减量以及相关污染环境防治等活动进行指导和监督管理。
直接负责事项
-/
def check_cc5fd54fd3b5_4 : Rule := ⟨.direct, "市住房城乡建设、交通运输、水务、发展改革等部门", "对其主管的工程项目的建筑垃圾源头减量以及相关污染环境防治等活动进行指导和监督管理"⟩
theorem rule_cc5fd54fd3b5_4 (x : Record) :
    assess check_cc5fd54fd3b5_4 x = .missing ↔
      x.inScope check_cc5fd54fd3b5_4.office check_cc5fd54fd3b5_4.matter = .yes ∧
      allocation check_cc5fd54fd3b5_4 x = .yes ∧ x.performed check_cc5fd54fd3b5_4.office check_cc5fd54fd3b5_4.matter = .no :=
  missing_iff _ _
example : tests check_cc5fd54fd3b5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第四条（节选）　市自然资源、住房城乡建设、市场监管、应急管理、公安、气象、轨道交通等部门应当按照各自职责做好户外广告设施和招牌设置的管理工作。
职责分工事项
-/
def check_4e484efeb2e1_4 : Rule := ⟨.allocated, "市自然资源、住房城乡建设、市场监管、应急管理、公安、气象、轨道交通等部门", "做好户外广告设施和招牌设置的管理工作"⟩
theorem rule_4e484efeb2e1_4 (x : Record) :
    assess check_4e484efeb2e1_4 x = .missing ↔
      x.inScope check_4e484efeb2e1_4.office check_4e484efeb2e1_4.matter = .yes ∧
      allocation check_4e484efeb2e1_4 x = .yes ∧ x.performed check_4e484efeb2e1_4.office check_4e484efeb2e1_4.matter = .no :=
  missing_iff _ _
example : tests check_4e484efeb2e1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第五条（节选）　市发展改革、工业和信息化、财政、住房城乡建设、交通运输、农业农村、市场监管、城市管理综合执法等部门和海事管理机构应当按照各自职责做好挥发性有机物污染防治监督管理工作。
职责分工事项
-/
def check_f323c20a92b8_5 : Rule := ⟨.allocated, "市发展改革、工业和信息化、财政、住房城乡建设、交通运输、农业农村、市场监管、城市管理综合执法等部门和海事管理机构", "做好挥发性有机物污染防治监督管理工作"⟩
theorem rule_f323c20a92b8_5 (x : Record) :
    assess check_f323c20a92b8_5 x = .missing ↔
      x.inScope check_f323c20a92b8_5.office check_f323c20a92b8_5.matter = .yes ∧
      allocation check_f323c20a92b8_5 x = .yes ∧ x.performed check_f323c20a92b8_5.office check_f323c20a92b8_5.matter = .no :=
  missing_iff _ _
example : tests check_f323c20a92b8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第五条（节选）　市精神文明建设委员会办事机构负责全市文明行为促进工作的组织、协调、督促、检查等工作。
直接负责事项
-/
def check_c6ed0a405891_5 : Rule := ⟨.direct, "市精神文明建设委员会办事机构", "全市文明行为促进工作的组织、协调、督促、检查等工作"⟩
theorem rule_c6ed0a405891_5 (x : Record) :
    assess check_c6ed0a405891_5 x = .missing ↔
      x.inScope check_c6ed0a405891_5.office check_c6ed0a405891_5.matter = .yes ∧
      allocation check_c6ed0a405891_5 x = .yes ∧ x.performed check_c6ed0a405891_5.office check_c6ed0a405891_5.matter = .no :=
  missing_iff _ _
example : tests check_c6ed0a405891_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第四条（节选）　市自然资源、生态环境、发展改革、工业和信息化、住房城乡建设、农业农村、林业、城市管理综合执法、财政等相关部门应当在各自职责范围内，做好水土流失的预防、治理和水土保持的监督、管理工作。
职责分工事项
-/
def check_de37a1221e66_4 : Rule := ⟨.allocated, "市自然资源、生态环境、发展改革、工业和信息化、住房城乡建设、农业农村、林业、城市管理综合执法、财政等相关部门", "做好水土流失的预防、治理和水土保持的监督、管理工作"⟩
theorem rule_de37a1221e66_4 (x : Record) :
    assess check_de37a1221e66_4 x = .missing ↔
      x.inScope check_de37a1221e66_4.office check_de37a1221e66_4.matter = .yes ∧
      allocation check_de37a1221e66_4 x = .yes ∧ x.performed check_de37a1221e66_4.office check_de37a1221e66_4.matter = .no :=
  missing_iff _ _
example : tests check_de37a1221e66_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第六条（节选）　市自然资源部门负责审查物业管理区域内共有部分的规划配置情况；
直接负责事项
-/
def check_0c0536d35958_6 : Rule := ⟨.direct, "市自然资源部门", "审查物业管理区域内共有部分的规划配置情况"⟩
theorem rule_0c0536d35958_6 (x : Record) :
    assess check_0c0536d35958_6 x = .missing ↔
      x.inScope check_0c0536d35958_6.office check_0c0536d35958_6.matter = .yes ∧
      allocation check_0c0536d35958_6 x = .yes ∧ x.performed check_0c0536d35958_6.office check_0c0536d35958_6.matter = .no :=
  missing_iff _ _
example : tests check_0c0536d35958_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十四条（节选）　市人民政府负责组织建设医疗废物集中处置设施。
直接负责事项
-/
def check_01c1ef5b7e52_34 : Rule := ⟨.direct, "市人民政府", "组织建设医疗废物集中处置设施"⟩
theorem rule_01c1ef5b7e52_34 (x : Record) :
    assess check_01c1ef5b7e52_34 x = .missing ↔
      x.inScope check_01c1ef5b7e52_34.office check_01c1ef5b7e52_34.matter = .yes ∧
      allocation check_01c1ef5b7e52_34 x = .yes ∧ x.performed check_01c1ef5b7e52_34.office check_01c1ef5b7e52_34.matter = .no :=
  missing_iff _ _
example : tests check_01c1ef5b7e52_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第六条（节选）　公安机关交通管理部门负责电动自行车登记和道路通行安全管理。
直接负责事项
-/
def check_005da758baf8_6 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车登记和道路通行安全管理"⟩
theorem rule_005da758baf8_6 (x : Record) :
    assess check_005da758baf8_6 x = .missing ↔
      x.inScope check_005da758baf8_6.office check_005da758baf8_6.matter = .yes ∧
      allocation check_005da758baf8_6 x = .yes ∧ x.performed check_005da758baf8_6.office check_005da758baf8_6.matter = .no :=
  missing_iff _ _
example : tests check_005da758baf8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
