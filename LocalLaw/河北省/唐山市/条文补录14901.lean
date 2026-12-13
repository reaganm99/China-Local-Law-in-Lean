import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十六条（节选）　市、县级人民政府文化和旅游、公安、交通运输、市场监督管理、应急管理等部门应当共同加强监督和检查，督促和指导旅游经营者加强对从业人员的安全教育和培训，督促和指导旅游经营者改善服务设施和游览条件，按照国家和旅游行业标准，实行规范化、标准化服务，保证安全运营，提高旅游服务质量和水平。
明示主体的整句履行义务
-/
def check_7d91180beef9_36 : Rule :=
  ⟨"市、县级人民政府文化和旅游、公安、交通运输、市场监督管理、应急管理等部门", "市、县级人民政府文化和旅游、公安、交通运输、市场监督管理、应急管理等部门", "", "共同加强监督和检查，督促和指导旅游经营者加强对从业人员的安全教育和培训，督促和指导旅游经营者改善服务设施和游览条件，按照国家和旅游行业标准，实行规范化、标准化服务，保证安全运营，提高旅游服务质量和水平", .duty⟩
theorem rule_7d91180beef9_36 (e : Evidence) :
    review check_7d91180beef9_36 e = outcome check_7d91180beef9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d91180beef9_36.context = .yes ∧ e.party check_7d91180beef9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d91180beef9_36.action = .yes ∧ qualification check_7d91180beef9_36 e = .yes :=
  review_iff check_7d91180beef9_36 e
example : tests check_7d91180beef9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四十条（节选）　交通运输主管部门应当会同公安、市场监督管理、城市管理综合行政执法等有关部门，依据国家有关规定建立以安全营运、经营行为、服务质量、行车规范、管理水平、乘客满意度和履行社会责任为主要内容的服务质量信誉考核制度，每年定期在新闻媒体或者网站向社会公布服务质量考评结果，并将考核结果作为出租汽车相关许可、车辆经营权延续或者收回的重要依据。
明示主体的整句履行义务
-/
def check_339beb2e424b_40 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "", "会同公安、市场监督管理、城市管理综合行政执法等有关部门，依据国家有关规定建立以安全营运、经营行为、服务质量、行车规范、管理水平、乘客满意度和履行社会责任为主要内容的服务质量信誉考核制度，每年定期在新闻媒体或者网站向社会公布服务质量考评结果，并将考核结果作为出租汽车相关许可、车辆经营权延续或者收回的重要依据", .duty⟩
theorem rule_339beb2e424b_40 (e : Evidence) :
    review check_339beb2e424b_40 e = outcome check_339beb2e424b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_339beb2e424b_40.context = .yes ∧ e.party check_339beb2e424b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_339beb2e424b_40.action = .yes ∧ qualification check_339beb2e424b_40 e = .yes :=
  review_iff check_339beb2e424b_40 e
example : tests check_339beb2e424b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第十六条（节选）　卫生健康主管部门、医疗卫生机构应当搞好文明行医、文明就医宣传，注重医患沟通，加强医护人员职业道德建设，进一步优化服务流程，提升服务质量，维护公平有序、方便快捷的就医环境。
明示主体的整句履行义务
-/
def check_0630051f09c8_16 : Rule :=
  ⟨"卫生健康主管部门、医疗卫生机构", "卫生健康主管部门、医疗卫生机构", "", "搞好文明行医、文明就医宣传，注重医患沟通，加强医护人员职业道德建设，进一步优化服务流程，提升服务质量，维护公平有序、方便快捷的就医环境", .duty⟩
theorem rule_0630051f09c8_16 (e : Evidence) :
    review check_0630051f09c8_16 e = outcome check_0630051f09c8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0630051f09c8_16.context = .yes ∧ e.party check_0630051f09c8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0630051f09c8_16.action = .yes ∧ qualification check_0630051f09c8_16 e = .yes :=
  review_iff check_0630051f09c8_16 e
example : tests check_0630051f09c8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十四条（节选）　港口经营人应当按照所制定的应急预案内容定期组织演练，开展演练评估工作，及时修订完善应急预案。
明示主体的整句履行义务
-/
def check_931d96bd138a_34 : Rule :=
  ⟨"港口经营人", "港口经营人", "", "按照所制定的应急预案内容定期组织演练，开展演练评估工作，及时修订完善应急预案", .duty⟩
theorem rule_931d96bd138a_34 (e : Evidence) :
    review check_931d96bd138a_34 e = outcome check_931d96bd138a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_931d96bd138a_34.context = .yes ∧ e.party check_931d96bd138a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931d96bd138a_34.action = .yes ∧ qualification check_931d96bd138a_34 e = .yes :=
  review_iff check_931d96bd138a_34 e
example : tests check_931d96bd138a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第十九条（节选）　市、县级人民政府应当制定并落实医疗卫生服务体系规划，科学配置医疗卫生资源，加强县级医院、乡镇卫生院、村卫生室、社区卫生服务中心（站）和专业公共卫生机构等的建设，建立健全农村医疗卫生服务网络和城市社区卫生服务网络，为居民获得基本医疗卫生服务提供保障。
明示主体的整句履行义务
-/
def check_7a147b275d23_19 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "制定并落实医疗卫生服务体系规划，科学配置医疗卫生资源，加强县级医院、乡镇卫生院、村卫生室、社区卫生服务中心（站）和专业公共卫生机构等的建设，建立健全农村医疗卫生服务网络和城市社区卫生服务网络，为居民获得基本医疗卫生服务提供保障", .duty⟩
theorem rule_7a147b275d23_19 (e : Evidence) :
    review check_7a147b275d23_19 e = outcome check_7a147b275d23_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a147b275d23_19.context = .yes ∧ e.party check_7a147b275d23_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a147b275d23_19.action = .yes ∧ qualification check_7a147b275d23_19 e = .yes :=
  review_iff check_7a147b275d23_19 e
example : tests check_7a147b275d23_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第六条（节选）　各级国家机关、社会团体、企事业单位、村（居）民自治组织应当根据献血计划动员和组织本单位或者本区域内适龄公民积极参与无偿自愿献血。
明示主体的整句履行义务
-/
def check_effd397e1e1c_6 : Rule :=
  ⟨"各级国家机关、社会团体、企事业单位、村（居）民自治组织", "各级国家机关、社会团体、企事业单位、村（居）民自治组织", "", "根据献血计划动员和组织本单位或者本区域内适龄公民积极参与无偿自愿献血", .duty⟩
theorem rule_effd397e1e1c_6 (e : Evidence) :
    review check_effd397e1e1c_6 e = outcome check_effd397e1e1c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_effd397e1e1c_6.context = .yes ∧ e.party check_effd397e1e1c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_effd397e1e1c_6.action = .yes ∧ qualification check_effd397e1e1c_6 e = .yes :=
  review_iff check_effd397e1e1c_6 e
example : tests check_effd397e1e1c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
