import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十八条（节选）　住房城乡建设、自然资源、发展改革、财政、人力资源社会保障等相关主管部门应当按照各自职责共同落实人才住房保障工作。
职责分工事项
-/
def check_f33efc3ecf96_38 : Rule := ⟨.allocated, "住房城乡建设、自然资源、发展改革、财政、人力资源社会保障等相关主管部门", "共同落实人才住房保障工作"⟩
theorem rule_f33efc3ecf96_38 (x : Record) :
    assess check_f33efc3ecf96_38 x = .missing ↔
      x.inScope check_f33efc3ecf96_38.office check_f33efc3ecf96_38.matter = .yes ∧
      allocation check_f33efc3ecf96_38 x = .yes ∧ x.performed check_f33efc3ecf96_38.office check_f33efc3ecf96_38.matter = .no :=
  missing_iff _ _
example : tests check_f33efc3ecf96_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第五条（节选）　市农村环境卫生主管部门负责农村生活垃圾治理的综合协调、督促指导和监督管理等工作。
直接负责事项
-/
def check_c1ef0ed3419a_5 : Rule := ⟨.direct, "市农村环境卫生主管部门", "农村生活垃圾治理的综合协调、督促指导和监督管理等工作"⟩
theorem rule_c1ef0ed3419a_5 (x : Record) :
    assess check_c1ef0ed3419a_5 x = .missing ↔
      x.inScope check_c1ef0ed3419a_5.office check_c1ef0ed3419a_5.matter = .yes ∧
      allocation check_c1ef0ed3419a_5 x = .yes ∧ x.performed check_c1ef0ed3419a_5.office check_c1ef0ed3419a_5.matter = .no :=
  missing_iff _ _
example : tests check_c1ef0ed3419a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第十一条（节选）　村民委员会负责组织开展村道等公共场所的清扫保洁。
直接负责事项
-/
def check_c1ef0ed3419a_11 : Rule := ⟨.direct, "村民委员会", "组织开展村道等公共场所的清扫保洁"⟩
theorem rule_c1ef0ed3419a_11 (x : Record) :
    assess check_c1ef0ed3419a_11 x = .missing ↔
      x.inScope check_c1ef0ed3419a_11.office check_c1ef0ed3419a_11.matter = .yes ∧
      allocation check_c1ef0ed3419a_11 x = .yes ∧ x.performed check_c1ef0ed3419a_11.office check_c1ef0ed3419a_11.matter = .no :=
  missing_iff _ _
example : tests check_c1ef0ed3419a_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十七条（节选）　市人民代表大会有关的专门委员会或者常务委员会有关工作机构在各自职责范围内具体组织实施。
职责分工事项
-/
def check_e7f25b64f67b_17 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会或者常务委员会有关工作机构", "具体组织实施"⟩
theorem rule_e7f25b64f67b_17 (x : Record) :
    assess check_e7f25b64f67b_17 x = .missing ↔
      x.inScope check_e7f25b64f67b_17.office check_e7f25b64f67b_17.matter = .yes ∧
      allocation check_e7f25b64f67b_17 x = .yes ∧ x.performed check_e7f25b64f67b_17.office check_e7f25b64f67b_17.matter = .no :=
  missing_iff _ _
example : tests check_e7f25b64f67b_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第六条（节选）　文化广电旅游体育主管部门负责国有恐龙化石收藏单位的监督管理以及恐龙地质遗迹资源的合理利用工作。
直接负责事项
-/
def check_ba3344b437b2_6 : Rule := ⟨.direct, "文化广电旅游体育主管部门", "国有恐龙化石收藏单位的监督管理以及恐龙地质遗迹资源的合理利用工作"⟩
theorem rule_ba3344b437b2_6 (x : Record) :
    assess check_ba3344b437b2_6 x = .missing ↔
      x.inScope check_ba3344b437b2_6.office check_ba3344b437b2_6.matter = .yes ∧
      allocation check_ba3344b437b2_6 x = .yes ∧ x.performed check_ba3344b437b2_6.office check_ba3344b437b2_6.matter = .no :=
  missing_iff _ _
example : tests check_ba3344b437b2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第九条（节选）　恐龙地质遗迹保护联席会议办公室负责组织成立市恐龙地质遗迹保护专家委员会。
直接负责事项
-/
def check_ba3344b437b2_9 : Rule := ⟨.direct, "恐龙地质遗迹保护联席会议办公室", "组织成立市恐龙地质遗迹保护专家委员会"⟩
theorem rule_ba3344b437b2_9 (x : Record) :
    assess check_ba3344b437b2_9 x = .missing ↔
      x.inScope check_ba3344b437b2_9.office check_ba3344b437b2_9.matter = .yes ∧
      allocation check_ba3344b437b2_9 x = .yes ∧ x.performed check_ba3344b437b2_9.office check_ba3344b437b2_9.matter = .no :=
  missing_iff _ _
example : tests check_ba3344b437b2_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第五条（节选）　生态环境主管部门负责新丰江水库集水区域水污染防治的统一监督管理工作。
直接负责事项
-/
def check_55b6f8f85cc9_5 : Rule := ⟨.direct, "生态环境主管部门", "新丰江水库集水区域水污染防治的统一监督管理工作"⟩
theorem rule_55b6f8f85cc9_5 (x : Record) :
    assess check_55b6f8f85cc9_5 x = .missing ↔
      x.inScope check_55b6f8f85cc9_5.office check_55b6f8f85cc9_5.matter = .yes ∧
      allocation check_55b6f8f85cc9_5 x = .yes ∧ x.performed check_55b6f8f85cc9_5.office check_55b6f8f85cc9_5.matter = .no :=
  missing_iff _ _
example : tests check_55b6f8f85cc9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十条（节选）　新丰江林业管理局负责清理其职责范围内的水面垃圾、水浮莲等漂浮物。
直接负责事项
-/
def check_55b6f8f85cc9_20 : Rule := ⟨.direct, "新丰江林业管理局", "清理其职责范围内的水面垃圾、水浮莲等漂浮物"⟩
theorem rule_55b6f8f85cc9_20 (x : Record) :
    assess check_55b6f8f85cc9_20 x = .missing ↔
      x.inScope check_55b6f8f85cc9_20.office check_55b6f8f85cc9_20.matter = .yes ∧
      allocation check_55b6f8f85cc9_20 x = .yes ∧ x.performed check_55b6f8f85cc9_20.office check_55b6f8f85cc9_20.matter = .no :=
  missing_iff _ _
example : tests check_55b6f8f85cc9_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第四条（节选）　电力行政主管部门负责本行政区域内电网建设和供电服务的指导、协调和监督管理。
直接负责事项
-/
def check_b7c49c099cb0_4 : Rule := ⟨.direct, "电力行政主管部门", "本行政区域内电网建设和供电服务的指导、协调和监督管理"⟩
theorem rule_b7c49c099cb0_4 (x : Record) :
    assess check_b7c49c099cb0_4 x = .missing ↔
      x.inScope check_b7c49c099cb0_4.office check_b7c49c099cb0_4.matter = .yes ∧
      allocation check_b7c49c099cb0_4 x = .yes ∧ x.performed check_b7c49c099cb0_4.office check_b7c49c099cb0_4.matter = .no :=
  missing_iff _ _
example : tests check_b7c49c099cb0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第六条（节选）　退役军人事务行政主管部门负责本行政区域内涉及烈士纪念设施有关方面的革命旧址的保护、管理和利用工作。
直接负责事项
-/
def check_3639ae57cd04_6 : Rule := ⟨.direct, "退役军人事务行政主管部门", "本行政区域内涉及烈士纪念设施有关方面的革命旧址的保护、管理和利用工作"⟩
theorem rule_3639ae57cd04_6 (x : Record) :
    assess check_3639ae57cd04_6 x = .missing ↔
      x.inScope check_3639ae57cd04_6.office check_3639ae57cd04_6.matter = .yes ∧
      allocation check_3639ae57cd04_6 x = .yes ∧ x.performed check_3639ae57cd04_6.office check_3639ae57cd04_6.matter = .no :=
  missing_iff _ _
example : tests check_3639ae57cd04_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十四条（节选）　县（区）文化、退役军人事务、住房和城乡建设行政主管部门应当根据各自职责分工，与革命旧址保护管理责任人签订保护管理协议。
职责分工事项
-/
def check_3639ae57cd04_24 : Rule := ⟨.allocated, "县（区）文化、退役军人事务、住房和城乡建设行政主管部门", "与革命旧址保护管理责任人签订保护管理协议"⟩
theorem rule_3639ae57cd04_24 (x : Record) :
    assess check_3639ae57cd04_24 x = .missing ↔
      x.inScope check_3639ae57cd04_24.office check_3639ae57cd04_24.matter = .yes ∧
      allocation check_3639ae57cd04_24 x = .yes ∧ x.performed check_3639ae57cd04_24.office check_3639ae57cd04_24.matter = .no :=
  missing_iff _ _
example : tests check_3639ae57cd04_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
