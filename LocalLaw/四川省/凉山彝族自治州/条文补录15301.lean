import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第三条（节选）　在自治州行政区域内从事中医药活动的组织和个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_3 : Rule :=
  ⟨"在自治州行政区域内从事中医药活动的组织和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_570e1d1c54eb_3 (e : Evidence) :
    review check_570e1d1c54eb_3 e = outcome check_570e1d1c54eb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_3.context = .yes ∧ e.party check_570e1d1c54eb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_3.action = .yes ∧ qualification check_570e1d1c54eb_3 e = .yes :=
  review_iff check_570e1d1c54eb_3 e
example : tests check_570e1d1c54eb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第六条（节选）　自治州、县（市）人民政府林业和草原主管部门应当会同市场监督管理、中医药、科技等部门编制全州野生动植物药材资源开发与保护规划，开展中药材资源动态监测，建立药用野生动植物名录，掌握全州中药材资源状况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_6 : Rule :=
  ⟨"自治州、县（市）人民政府林业和草原主管部门", "自治州、县（市）人民政府林业和草原主管部门", "", "会同市场监督管理、中医药、科技等部门编制全州野生动植物药材资源开发与保护规划，开展中药材资源动态监测，建立药用野生动植物名录，掌握全州中药材资源状况", .duty⟩
theorem rule_570e1d1c54eb_6 (e : Evidence) :
    review check_570e1d1c54eb_6 e = outcome check_570e1d1c54eb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_6.context = .yes ∧ e.party check_570e1d1c54eb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_6.action = .yes ∧ qualification check_570e1d1c54eb_6 e = .yes :=
  review_iff check_570e1d1c54eb_6 e
example : tests check_570e1d1c54eb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第九条（节选）　自治州、县（市）人民政府应当充分发挥中医药在乡村振兴中的重要作用，持续巩固拓展脱贫攻坚成果同乡村振兴有效衔接，培育中药材产业重点县（市），支持行政区域内特色道地中药（彝药、藏药）材省级标准的制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_9 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "充分发挥中医药在乡村振兴中的重要作用，持续巩固拓展脱贫攻坚成果同乡村振兴有效衔接，培育中药材产业重点县（市），支持行政区域内特色道地中药（彝药、藏药）材省级标准的制定", .duty⟩
theorem rule_570e1d1c54eb_9 (e : Evidence) :
    review check_570e1d1c54eb_9 e = outcome check_570e1d1c54eb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_9.context = .yes ∧ e.party check_570e1d1c54eb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_9.action = .yes ∧ qualification check_570e1d1c54eb_9 e = .yes :=
  review_iff check_570e1d1c54eb_9 e
example : tests check_570e1d1c54eb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十二条（节选）　自治州、县（市）人民政府应当在世界传统医药日等宣传活动中规范开展中医药文化和知识的宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_12 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "在世界传统医药日等宣传活动中规范开展中医药文化和知识的宣传", .duty⟩
theorem rule_570e1d1c54eb_12 (e : Evidence) :
    review check_570e1d1c54eb_12 e = outcome check_570e1d1c54eb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_12.context = .yes ∧ e.party check_570e1d1c54eb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_12.action = .yes ∧ qualification check_570e1d1c54eb_12 e = .yes :=
  review_iff check_570e1d1c54eb_12 e
example : tests check_570e1d1c54eb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十三条（节选）　自治州人民政府应当建立健全中医药院校教育、毕业后教育、继续教育相结合，师承教育贯穿始终的中医药人才培养体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_13 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "建立健全中医药院校教育、毕业后教育、继续教育相结合，师承教育贯穿始终的中医药人才培养体系", .duty⟩
theorem rule_570e1d1c54eb_13 (e : Evidence) :
    review check_570e1d1c54eb_13 e = outcome check_570e1d1c54eb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_13.context = .yes ∧ e.party check_570e1d1c54eb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_13.action = .yes ∧ qualification check_570e1d1c54eb_13 e = .yes :=
  review_iff check_570e1d1c54eb_13 e
example : tests check_570e1d1c54eb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十四条（节选）　自治州、县（市）人民政府中医药主管部门应当会同相关部门组织收集、整理、保存、传承中医药古籍文献、著名中医药专家的学术思想和诊疗经验以及民间中医药技术方法，加强对单方、验方、秘方、专有技术的研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_14 : Rule :=
  ⟨"自治州、县（市）人民政府中医药主管部门", "自治州、县（市）人民政府中医药主管部门", "", "会同相关部门组织收集、整理、保存、传承中医药古籍文献、著名中医药专家的学术思想和诊疗经验以及民间中医药技术方法，加强对单方、验方、秘方、专有技术的研究", .duty⟩
theorem rule_570e1d1c54eb_14 (e : Evidence) :
    review check_570e1d1c54eb_14 e = outcome check_570e1d1c54eb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_14.context = .yes ∧ e.party check_570e1d1c54eb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_14.action = .yes ∧ qualification check_570e1d1c54eb_14 e = .yes :=
  review_iff check_570e1d1c54eb_14 e
example : tests check_570e1d1c54eb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十五条（节选）　自治州、县（市）人民政府应当加大对行政区域内彝医药、藏医药等独具特色的少数民族医药的扶持和保护力度，建立少数民族医药数据库，完善少数民族医药科学理论体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_15 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加大对行政区域内彝医药、藏医药等独具特色的少数民族医药的扶持和保护力度，建立少数民族医药数据库，完善少数民族医药科学理论体系", .duty⟩
theorem rule_570e1d1c54eb_15 (e : Evidence) :
    review check_570e1d1c54eb_15 e = outcome check_570e1d1c54eb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_15.context = .yes ∧ e.party check_570e1d1c54eb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_15.action = .yes ∧ qualification check_570e1d1c54eb_15 e = .yes :=
  review_iff check_570e1d1c54eb_15 e
example : tests check_570e1d1c54eb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当推动“互联网+”中医药健康服务，加强中医医疗机构信息化以及中医药信息化公共服务平台建设，发展中医远程医疗、移动医疗、智慧医疗等新型医疗服务和线上线下一体化服务模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_21 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "推动“互联网+”中医药健康服务，加强中医医疗机构信息化以及中医药信息化公共服务平台建设，发展中医远程医疗、移动医疗、智慧医疗等新型医疗服务和线上线下一体化服务模式", .duty⟩
theorem rule_570e1d1c54eb_21 (e : Evidence) :
    review check_570e1d1c54eb_21 e = outcome check_570e1d1c54eb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_21.context = .yes ∧ e.party check_570e1d1c54eb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_21.action = .yes ∧ qualification check_570e1d1c54eb_21 e = .yes :=
  review_iff check_570e1d1c54eb_21 e
example : tests check_570e1d1c54eb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十二条（节选）　自治州、县（市）人民政府中医药主管部门应当实施中医药健康促进行动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_22 : Rule :=
  ⟨"自治州、县（市）人民政府中医药主管部门", "自治州、县（市）人民政府中医药主管部门", "", "实施中医药健康促进行动", .duty⟩
theorem rule_570e1d1c54eb_22 (e : Evidence) :
    review check_570e1d1c54eb_22 e = outcome check_570e1d1c54eb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_22.context = .yes ∧ e.party check_570e1d1c54eb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_22.action = .yes ∧ qualification check_570e1d1c54eb_22 e = .yes :=
  review_iff check_570e1d1c54eb_22 e
example : tests check_570e1d1c54eb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十三条（节选）　社区卫生服务中心、乡镇卫生院、社区卫生服务站以及有条件的村卫生室应当合理配备中医药专业技术人员，并运用和推广中医药适宜技术。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_23 : Rule :=
  ⟨"社区卫生服务中心、乡镇卫生院、社区卫生服务站以及有条件的村卫生室", "本分句依上下文确定的适用主体", "", "合理配备中医药专业技术人员，并运用和推广中医药适宜技术", .duty⟩
theorem rule_570e1d1c54eb_23 (e : Evidence) :
    review check_570e1d1c54eb_23 e = outcome check_570e1d1c54eb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_23.context = .yes ∧ e.party check_570e1d1c54eb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_23.action = .yes ∧ qualification check_570e1d1c54eb_23 e = .yes :=
  review_iff check_570e1d1c54eb_23 e
example : tests check_570e1d1c54eb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十四条（节选）　自治州人力资源社会保障、中医药主管部门应当将中医药学才能、医德医风作为基层中医药高级职称定向评价、定向使用的主要评价标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_24 : Rule :=
  ⟨"自治州人力资源社会保障、中医药主管部门", "自治州人力资源社会保障、中医药主管部门", "", "将中医药学才能、医德医风作为基层中医药高级职称定向评价、定向使用的主要评价标准", .duty⟩
theorem rule_570e1d1c54eb_24 (e : Evidence) :
    review check_570e1d1c54eb_24 e = outcome check_570e1d1c54eb_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_24.context = .yes ∧ e.party check_570e1d1c54eb_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_24.action = .yes ∧ qualification check_570e1d1c54eb_24 e = .yes :=
  review_iff check_570e1d1c54eb_24 e
example : tests check_570e1d1c54eb_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十六条（节选）　自治州、县（市）人民政府市场监督管理、中医药、发展改革等部门应当结合各自职责依法加强中药上市产品的监督管理，完善全过程质量追溯体系，综合考虑中药材的道地性、生长年份、采收加工等方面因素，建立等级标准和价格机制，促进中药饮片和中成药质量提升。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_570e1d1c54eb_26 : Rule :=
  ⟨"自治州、县（市）人民政府市场监督管理、中医药、发展改革等部门", "自治州、县（市）人民政府市场监督管理、中医药、发展改革等部门", "", "结合各自职责依法加强中药上市产品的监督管理，完善全过程质量追溯体系，综合考虑中药材的道地性、生长年份、采收加工等方面因素，建立等级标准和价格机制，促进中药饮片和中成药质量提升", .duty⟩
theorem rule_570e1d1c54eb_26 (e : Evidence) :
    review check_570e1d1c54eb_26 e = outcome check_570e1d1c54eb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_26.context = .yes ∧ e.party check_570e1d1c54eb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_26.action = .yes ∧ qualification check_570e1d1c54eb_26 e = .yes :=
  review_iff check_570e1d1c54eb_26 e
example : tests check_570e1d1c54eb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十三条（节选）　任何单位和个人应当按照城市市容和环境卫生主管部门的规定，将垃圾分类投入指定的生活垃圾收集容器或者收集场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fbb5c80a713_43 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "按照城市市容和环境卫生主管部门的规定，将垃圾分类投入指定的生活垃圾收集容器或者收集场所", .duty⟩
theorem rule_5fbb5c80a713_43 (e : Evidence) :
    review check_5fbb5c80a713_43 e = outcome check_5fbb5c80a713_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_43.context = .yes ∧ e.party check_5fbb5c80a713_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_43.action = .yes ∧ qualification check_5fbb5c80a713_43 e = .yes :=
  review_iff check_5fbb5c80a713_43 e
example : tests check_5fbb5c80a713_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十六条（节选）　安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府和街道办事处应当加强农业面源污染防治工作，推广有机肥使用，实施化肥农药减量增效行动，促进农作物秸秆综合利用，推进畜禽粪污资源化利用、病死畜禽无害化处理体系建设，改造提升粪污处理设施，探索建立农业面源污染治理激励或者补偿机制，促进农业全面绿色转型。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25d18bb74d44_26 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府和街道办事处", "安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府和街道办事处", "", "加强农业面源污染防治工作，推广有机肥使用，实施化肥农药减量增效行动，促进农作物秸秆综合利用，推进畜禽粪污资源化利用、病死畜禽无害化处理体系建设，改造提升粪污处理设施，探索建立农业面源污染治理激励或者补偿机制，促进农业全面绿色转型", .duty⟩
theorem rule_25d18bb74d44_26 (e : Evidence) :
    review check_25d18bb74d44_26 e = outcome check_25d18bb74d44_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_26.context = .yes ∧ e.party check_25d18bb74d44_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_26.action = .yes ∧ qualification check_25d18bb74d44_26 e = .yes :=
  review_iff check_25d18bb74d44_26 e
example : tests check_25d18bb74d44_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十四条（节选）　可能发生水污染事故的企业事业单位，应当制定有关水污染事故应急方案，完善应急措施，消除风险隐患，储备应急物资，定期组织演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25d18bb74d44_34 : Rule :=
  ⟨"可能发生水污染事故的企业事业单位，", "本分句依上下文确定的适用主体", "", "制定有关水污染事故应急方案，完善应急措施，消除风险隐患，储备应急物资，定期组织演练", .duty⟩
theorem rule_25d18bb74d44_34 (e : Evidence) :
    review check_25d18bb74d44_34 e = outcome check_25d18bb74d44_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_34.context = .yes ∧ e.party check_25d18bb74d44_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_34.action = .yes ∧ qualification check_25d18bb74d44_34 e = .yes :=
  review_iff check_25d18bb74d44_34 e
example : tests check_25d18bb74d44_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十一条（节选）　卫生健康、应急管理等部门和医疗机构、红十字会组织应当积极开展社会化救护培训，提升公民自救互救能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73fb3fb68f61_21 : Rule :=
  ⟨"卫生健康、应急管理等部门和医疗机构、红十字会组织", "卫生健康、应急管理等部门和医疗机构、红十字会组织", "", "积极开展社会化救护培训，提升公民自救互救能力", .duty⟩
theorem rule_73fb3fb68f61_21 (e : Evidence) :
    review check_73fb3fb68f61_21 e = outcome check_73fb3fb68f61_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_21.context = .yes ∧ e.party check_73fb3fb68f61_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_21.action = .yes ∧ qualification check_73fb3fb68f61_21 e = .yes :=
  review_iff check_73fb3fb68f61_21 e
example : tests check_73fb3fb68f61_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十七条（节选）　公安、交通运输、卫生健康、教育、市场监督管理、文化和旅游、自然资源、生态环境、商务、民政、城乡建设、城市管理、农业农村等部门应当按照各自职责，及时纠正不文明行为，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73fb3fb68f61_27 : Rule :=
  ⟨"公安、交通运输、卫生健康、教育、市场监督管理、文化和旅游、自然资源、生态环境、商务、民政、城乡建设、城市管理、农业农村等部门", "公安、交通运输、卫生健康、教育、市场监督管理、文化和旅游、自然资源、生态环境、商务、民政、城乡建设、城市管理、农业农村等部门", "", "按照各自职责，及时纠正不文明行为，依法查处违法行为", .duty⟩
theorem rule_73fb3fb68f61_27 (e : Evidence) :
    review check_73fb3fb68f61_27 e = outcome check_73fb3fb68f61_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_27.context = .yes ∧ e.party check_73fb3fb68f61_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_27.action = .yes ∧ qualification check_73fb3fb68f61_27 e = .yes :=
  review_iff check_73fb3fb68f61_27 e
example : tests check_73fb3fb68f61_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十五条（节选）　物业服务人应当依法依约对本物业服务区域内的电动自行车实施服务管理，落实消防安全责任制度，制定灭火和应急疏散预案，定期巡查所管理区域，及时消除消防安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_023a6a3a325c_25 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "依法", "依约对本物业服务区域内的电动自行车实施服务管理，落实消防安全责任制度，制定灭火和应急疏散预案，定期巡查所管理区域，及时消除消防安全隐患", .duty⟩
theorem rule_023a6a3a325c_25 (e : Evidence) :
    review check_023a6a3a325c_25 e = outcome check_023a6a3a325c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_023a6a3a325c_25.context = .yes ∧ e.party check_023a6a3a325c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_023a6a3a325c_25.action = .yes ∧ qualification check_023a6a3a325c_25 e = .yes :=
  review_iff check_023a6a3a325c_25 e
example : tests check_023a6a3a325c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第十六条（节选）　被检查的单位和个人应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baacb5e44359_16 : Rule :=
  ⟨"被检查的单位和个人", "被检查的单位和个人", "", "予以配合", .duty⟩
theorem rule_baacb5e44359_16 (e : Evidence) :
    review check_baacb5e44359_16 e = outcome check_baacb5e44359_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_baacb5e44359_16.context = .yes ∧ e.party check_baacb5e44359_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baacb5e44359_16.action = .yes ∧ qualification check_baacb5e44359_16 e = .yes :=
  review_iff check_baacb5e44359_16 e
example : tests check_baacb5e44359_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
