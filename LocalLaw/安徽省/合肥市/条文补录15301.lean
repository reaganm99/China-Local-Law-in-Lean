import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十二条（节选）　三河历史文化名镇保护范围内已经建成的有污染的企业，有关部门应当责令限期治理或者搬迁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc246a44de47_12 : Rule :=
  ⟨"三河历史文化名镇保护范围内已经建成的有污染的企业", "有关部门", "", "责令限期治理或者搬迁", .duty⟩
theorem rule_bc246a44de47_12 (e : Evidence) :
    review check_bc246a44de47_12 e = outcome check_bc246a44de47_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc246a44de47_12.context = .yes ∧ e.party check_bc246a44de47_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc246a44de47_12.action = .yes ∧ qualification check_bc246a44de47_12 e = .yes :=
  review_iff check_bc246a44de47_12 e
example : tests check_bc246a44de47_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第九条（节选）　卫生、食品药品监督管理部门应当对学校的药品、食品、饮用水的安全卫生状况以及疾病预防控制工作依法进行监督检查，指导监督学校改进卫生工作，加强对为学校及学生提供服务的生产经营者的卫生监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44043b58d5e1_9 : Rule :=
  ⟨"卫生、食品药品监督管理部门", "卫生、食品药品监督管理部门", "", "对学校的药品、食品、饮用水的安全卫生状况以及疾病预防控制工作依法进行监督检查，指导监督学校改进卫生工作，加强对为学校及学生提供服务的生产经营者的卫生监督管理", .duty⟩
theorem rule_44043b58d5e1_9 (e : Evidence) :
    review check_44043b58d5e1_9 e = outcome check_44043b58d5e1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_44043b58d5e1_9.context = .yes ∧ e.party check_44043b58d5e1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44043b58d5e1_9.action = .yes ∧ qualification check_44043b58d5e1_9 e = .yes :=
  review_iff check_44043b58d5e1_9 e
example : tests check_44043b58d5e1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十四条（节选）　学校教职工发现学生行为具有危险性或者学生遭受侵害时，应当及时告诫、制止、保护，必要时与学生父母或者其他监护人沟通或者报告公安机关处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44043b58d5e1_14 : Rule :=
  ⟨"学校教职工发现学生行为具有危险性或者学生遭受侵害时，", "本分句依上下文确定的适用主体", "及时", "告诫、制止、保护，必要时与学生父母或者其他监护人沟通或者报告公安机关处理", .duty⟩
theorem rule_44043b58d5e1_14 (e : Evidence) :
    review check_44043b58d5e1_14 e = outcome check_44043b58d5e1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_44043b58d5e1_14.context = .yes ∧ e.party check_44043b58d5e1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44043b58d5e1_14.action = .yes ∧ qualification check_44043b58d5e1_14 e = .yes :=
  review_iff check_44043b58d5e1_14 e
example : tests check_44043b58d5e1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第五条（节选）　城市管理部门应当依法查处养犬影响市容环境卫生等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ed234e1bec3_5 : Rule :=
  ⟨"城市管理部门", "城市管理部门", "依法", "查处养犬影响市容环境卫生等违法行为", .duty⟩
theorem rule_0ed234e1bec3_5 (e : Evidence) :
    review check_0ed234e1bec3_5 e = outcome check_0ed234e1bec3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ed234e1bec3_5.context = .yes ∧ e.party check_0ed234e1bec3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ed234e1bec3_5.action = .yes ∧ qualification check_0ed234e1bec3_5 e = .yes :=
  review_iff check_0ed234e1bec3_5 e
example : tests check_0ed234e1bec3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十七条（节选）　市、县（市）区人民政府应当支持古树名木保护技术攻关，推广应用先进技术。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_982f50e8f9d3_17 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "支持古树名木保护技术攻关，推广应用先进技术", .duty⟩
theorem rule_982f50e8f9d3_17 (e : Evidence) :
    review check_982f50e8f9d3_17 e = outcome check_982f50e8f9d3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_982f50e8f9d3_17.context = .yes ∧ e.party check_982f50e8f9d3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_982f50e8f9d3_17.action = .yes ∧ qualification check_982f50e8f9d3_17 e = .yes :=
  review_iff check_982f50e8f9d3_17 e
example : tests check_982f50e8f9d3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十八条（节选）　自建设施的供水管网或者内部用水系统不得擅自与城市公共供水管网连接；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26073ceee461_48 : Rule :=
  ⟨"自建设施的供水管网或者内部用水系统", "本分句依上下文确定的适用主体", "", "擅自与城市公共供水管网连接", .ban⟩
theorem rule_26073ceee461_48 (e : Evidence) :
    review check_26073ceee461_48 e = outcome check_26073ceee461_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_26073ceee461_48.context = .yes ∧ e.party check_26073ceee461_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26073ceee461_48.action = .yes ∧ qualification check_26073ceee461_48 e = .yes :=
  review_iff check_26073ceee461_48 e
example : tests check_26073ceee461_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第十条（节选）　供水、供电、供气、供热、邮政、通信、有线电视、公共交通等单位，应当负责各自管线、井具、变电箱、控制柜等设施的维修、养护和使用安全，配合有关部门做好城市管理工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c30e87c6a164_10 : Rule :=
  ⟨"供水、供电、供气、供热、邮政、通信、有线电视、公共交通等单位，", "本分句依上下文确定的适用主体", "", "负责各自管线、井具、变电箱、控制柜等设施的维修、养护和使用安全，配合有关部门做好城市管理工作", .duty⟩
theorem rule_c30e87c6a164_10 (e : Evidence) :
    review check_c30e87c6a164_10 e = outcome check_c30e87c6a164_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c30e87c6a164_10.context = .yes ∧ e.party check_c30e87c6a164_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c30e87c6a164_10.action = .yes ∧ qualification check_c30e87c6a164_10 e = .yes :=
  review_iff check_c30e87c6a164_10 e
example : tests check_c30e87c6a164_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十八条（节选）　政府投资的城市绿地的养护，应当通过招标方式确定养护单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b01603cd0151_28 : Rule :=
  ⟨"政府投资的城市绿地的养护，", "本分句依上下文确定的适用主体", "", "通过招标方式确定养护单位", .duty⟩
theorem rule_b01603cd0151_28 (e : Evidence) :
    review check_b01603cd0151_28 e = outcome check_b01603cd0151_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b01603cd0151_28.context = .yes ∧ e.party check_b01603cd0151_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b01603cd0151_28.action = .yes ∧ qualification check_b01603cd0151_28 e = .yes :=
  review_iff check_b01603cd0151_28 e
example : tests check_b01603cd0151_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五条（节选）　市城乡建设部门应当做好城市轨道交通建设的监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1d4b77b5a38_5 : Rule :=
  ⟨"市城乡建设部门", "市城乡建设部门", "", "做好城市轨道交通建设的监督管理工作", .duty⟩
theorem rule_e1d4b77b5a38_5 (e : Evidence) :
    review check_e1d4b77b5a38_5 e = outcome check_e1d4b77b5a38_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d4b77b5a38_5.context = .yes ∧ e.party check_e1d4b77b5a38_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d4b77b5a38_5.action = .yes ∧ qualification check_e1d4b77b5a38_5 e = .yes :=
  review_iff check_e1d4b77b5a38_5 e
example : tests check_e1d4b77b5a38_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十七条（节选）　城市轨道交通工程开工前，市公安机关应当会同城乡建设、交通运输、城市管理等部门和城市轨道交通建设运营单位制定交通疏解方案，提前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1d4b77b5a38_17 : Rule :=
  ⟨"城市轨道交通工程开工前", "市公安机关", "", "会同城乡建设、交通运输、城市管理等部门和城市轨道交通建设运营单位制定交通疏解方案，提前向社会公告", .duty⟩
theorem rule_e1d4b77b5a38_17 (e : Evidence) :
    review check_e1d4b77b5a38_17 e = outcome check_e1d4b77b5a38_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d4b77b5a38_17.context = .yes ∧ e.party check_e1d4b77b5a38_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d4b77b5a38_17.action = .yes ∧ qualification check_e1d4b77b5a38_17 e = .yes :=
  review_iff check_e1d4b77b5a38_17 e
example : tests check_e1d4b77b5a38_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十四条（节选）　城市轨道交通运营中发生人身伤害事故的，城市轨道交通建设运营单位应当及时组织抢救人员，妥善保护现场，维持秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1d4b77b5a38_54 : Rule :=
  ⟨"城市轨道交通运营中发生人身伤害事故的", "城市轨道交通建设运营单位", "及时", "组织抢救人员，妥善保护现场，维持秩序", .duty⟩
theorem rule_e1d4b77b5a38_54 (e : Evidence) :
    review check_e1d4b77b5a38_54 e = outcome check_e1d4b77b5a38_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d4b77b5a38_54.context = .yes ∧ e.party check_e1d4b77b5a38_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d4b77b5a38_54.action = .yes ∧ qualification check_e1d4b77b5a38_54 e = .yes :=
  review_iff check_e1d4b77b5a38_54 e
example : tests check_e1d4b77b5a38_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第二十二条（节选）　供热企业一般应当自每年12月5日至次年3月5日向居民用户供热；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee7cbd50941c_22 : Rule :=
  ⟨"供热企业一般", "本分句依上下文确定的适用主体", "", "自每年12月5日至次年3月5日向居民用户供热", .duty⟩
theorem rule_ee7cbd50941c_22 (e : Evidence) :
    review check_ee7cbd50941c_22 e = outcome check_ee7cbd50941c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee7cbd50941c_22.context = .yes ∧ e.party check_ee7cbd50941c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee7cbd50941c_22.action = .yes ∧ qualification check_ee7cbd50941c_22 e = .yes :=
  review_iff check_ee7cbd50941c_22 e
example : tests check_ee7cbd50941c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十四条（节选）　市、县（市）城乡建设部门应当会同城乡规划等有关部门按照国家有关标准和规定划定集中供热设施保护范围；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee7cbd50941c_34 : Rule :=
  ⟨"市、县（市）城乡建设部门", "市、县（市）城乡建设部门", "", "会同城乡规划等有关部门按照国家有关标准和规定划定集中供热设施保护范围", .duty⟩
theorem rule_ee7cbd50941c_34 (e : Evidence) :
    review check_ee7cbd50941c_34 e = outcome check_ee7cbd50941c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee7cbd50941c_34.context = .yes ∧ e.party check_ee7cbd50941c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee7cbd50941c_34.action = .yes ∧ qualification check_ee7cbd50941c_34 e = .yes :=
  review_iff check_ee7cbd50941c_34 e
example : tests check_ee7cbd50941c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十七条（节选）　被调查单位（人）拒不签名或者盖章的，工会劳动法律监督员应当注明；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d12ec12d1618_17 : Rule :=
  ⟨"被调查单位（人）拒不签名或者盖章的，工会劳动法律监督员", "本分句依上下文确定的适用主体", "", "注明", .duty⟩
theorem rule_d12ec12d1618_17 (e : Evidence) :
    review check_d12ec12d1618_17 e = outcome check_d12ec12d1618_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d12ec12d1618_17.context = .yes ∧ e.party check_d12ec12d1618_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d12ec12d1618_17.action = .yes ∧ qualification check_d12ec12d1618_17 e = .yes :=
  review_iff check_d12ec12d1618_17 e
example : tests check_d12ec12d1618_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第九条（节选）　城市供水、排水、供气、供热、供电、通信、有线电视、消防、公共交通、园林绿地、环境卫生、无障碍设施等依附于城市道路的公共设施，应当与城市道路同步建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf2c6b460b4e_9 : Rule :=
  ⟨"城市供水、排水、供气、供热、供电、通信、有线电视、消防、公共交通、园林绿地、环境卫生、无障碍设施等依附于城市道路的公共设施，", "本分句依上下文确定的适用主体", "", "与城市道路同步建设", .duty⟩
theorem rule_bf2c6b460b4e_9 (e : Evidence) :
    review check_bf2c6b460b4e_9 e = outcome check_bf2c6b460b4e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2c6b460b4e_9.context = .yes ∧ e.party check_bf2c6b460b4e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2c6b460b4e_9.action = .yes ∧ qualification check_bf2c6b460b4e_9 e = .yes :=
  review_iff check_bf2c6b460b4e_9 e
example : tests check_bf2c6b460b4e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十五条（节选）　市政工程（含住宅小区市政工程）规划、设计方案的评审以及对市政工程实验的抽检和综合验收，应当有市政管理部门参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf2c6b460b4e_15 : Rule :=
  ⟨"市政工程（含住宅小区市政工程）规划、设计方案的评审以及对市政工程实验的抽检和综合验收，", "本分句依上下文确定的适用主体", "", "有市政管理部门参加", .duty⟩
theorem rule_bf2c6b460b4e_15 (e : Evidence) :
    review check_bf2c6b460b4e_15 e = outcome check_bf2c6b460b4e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2c6b460b4e_15.context = .yes ∧ e.party check_bf2c6b460b4e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2c6b460b4e_15.action = .yes ∧ qualification check_bf2c6b460b4e_15 e = .yes :=
  review_iff check_bf2c6b460b4e_15 e
example : tests check_bf2c6b460b4e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十六条（节选）　各部门每三年跨部门转任的公务员，不得超过本部门科级及科级以下在岗在编公务员人数的百分之十五。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f53aeecd945_16 : Rule :=
  ⟨"各部门每三年跨部门转任的公务员，", "本分句依上下文确定的适用主体", "", "超过本部门科级及科级以下在岗在编公务员人数的百分之十五", .ban⟩
theorem rule_0f53aeecd945_16 (e : Evidence) :
    review check_0f53aeecd945_16 e = outcome check_0f53aeecd945_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f53aeecd945_16.context = .yes ∧ e.party check_0f53aeecd945_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f53aeecd945_16.action = .yes ∧ qualification check_0f53aeecd945_16 e = .yes :=
  review_iff check_0f53aeecd945_16 e
example : tests check_0f53aeecd945_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十七条（节选）　文物、公安、工商、海关等部门应当依法打击走私文物行为和非法经营文物活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c88ce677dfa7_27 : Rule :=
  ⟨"文物、公安、工商、海关等部门", "文物、公安、工商、海关等部门", "依法", "打击走私文物行为和非法经营文物活动", .duty⟩
theorem rule_c88ce677dfa7_27 (e : Evidence) :
    review check_c88ce677dfa7_27 e = outcome check_c88ce677dfa7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88ce677dfa7_27.context = .yes ∧ e.party check_c88ce677dfa7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88ce677dfa7_27.action = .yes ∧ qualification check_c88ce677dfa7_27 e = .yes :=
  review_iff check_c88ce677dfa7_27 e
example : tests check_c88ce677dfa7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十七条（节选）　本市实行机动车排放检验与维护制度，在用机动车应当依法进行排放检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fa3009e1518_17 : Rule :=
  ⟨"本市实行机动车排放检验与维护制度，在用机动车", "本分句依上下文确定的适用主体", "依法", "进行排放检验", .duty⟩
theorem rule_9fa3009e1518_17 (e : Evidence) :
    review check_9fa3009e1518_17 e = outcome check_9fa3009e1518_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa3009e1518_17.context = .yes ∧ e.party check_9fa3009e1518_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa3009e1518_17.action = .yes ∧ qualification check_9fa3009e1518_17 e = .yes :=
  review_iff check_9fa3009e1518_17 e
example : tests check_9fa3009e1518_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第九条（节选）　生态环境主管部门或者其他依照本条例规定行使监督管理权的行政部门，对严重损害水环境的行为，应当责令责任者限期消除环境危害，赔偿环境损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dc5c5065217_9 : Rule :=
  ⟨"生态环境主管部门或者其他依照本条例规定行使监督管理权的行政部门，对严重损害水环境的行为，", "本分句依上下文确定的适用主体", "", "责令责任者限期消除环境危害，赔偿环境损失", .duty⟩
theorem rule_9dc5c5065217_9 (e : Evidence) :
    review check_9dc5c5065217_9 e = outcome check_9dc5c5065217_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc5c5065217_9.context = .yes ∧ e.party check_9dc5c5065217_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc5c5065217_9.action = .yes ∧ qualification check_9dc5c5065217_9 e = .yes :=
  review_iff check_9dc5c5065217_9 e
example : tests check_9dc5c5065217_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十一条（节选）　乡镇人民政府、街道办事处对水环境保护负有监督管理职责，应当即时制止违法行为，保护现场，向有关行政部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dc5c5065217_11 : Rule :=
  ⟨"乡镇人民政府、街道办事处对水环境保护负有监督管理职责，", "本分句依上下文确定的适用主体", "", "即时制止违法行为，保护现场，向有关行政部门报告", .duty⟩
theorem rule_9dc5c5065217_11 (e : Evidence) :
    review check_9dc5c5065217_11 e = outcome check_9dc5c5065217_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc5c5065217_11.context = .yes ∧ e.party check_9dc5c5065217_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc5c5065217_11.action = .yes ∧ qualification check_9dc5c5065217_11 e = .yes :=
  review_iff check_9dc5c5065217_11 e
example : tests check_9dc5c5065217_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十一条（节选）　市、县（市）区人民政府城乡建设、商务、教育、卫生健康、民政、文化旅游、林业和园林等部门，应当按照职责指导督促建设工地、宾馆、饭店、商场、市场、学校、医院、体育场所、民政服务机构、公共娱乐场所、博物馆、科技馆、文化馆、文物保护单位、旅游景区等场所做好消防安全管理，鼓励、推动相关行业实行消防安全标准化管理，并在职责范围内逐级落实行业消防安全监管责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d236f17a97c9_11 : Rule :=
  ⟨"市、县（市）区人民政府城乡建设、商务、教育、卫生健康、民政、文化旅游、林业和园林等部门，", "本分句依上下文确定的适用主体", "", "按照职责指导督促建设工地、宾馆、饭店、商场、市场、学校、医院、体育场所、民政服务机构、公共娱乐场所、博物馆、科技馆、文化馆、文物保护单位、旅游景区等场所做好消防安全管理，鼓励、推动相关行业实行消防安全标准化管理，并在职责范围内逐级落实行业消防安全监管责任", .duty⟩
theorem rule_d236f17a97c9_11 (e : Evidence) :
    review check_d236f17a97c9_11 e = outcome check_d236f17a97c9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d236f17a97c9_11.context = .yes ∧ e.party check_d236f17a97c9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d236f17a97c9_11.action = .yes ∧ qualification check_d236f17a97c9_11 e = .yes :=
  review_iff check_d236f17a97c9_11 e
example : tests check_d236f17a97c9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十四条（节选）　有固定生产经营场所且具有一定规模的个体工商户，应当履行单位消防安全职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d236f17a97c9_14 : Rule :=
  ⟨"有固定生产经营场所且具有一定规模的个体工商户，", "本分句依上下文确定的适用主体", "", "履行单位消防安全职责", .duty⟩
theorem rule_d236f17a97c9_14 (e : Evidence) :
    review check_d236f17a97c9_14 e = outcome check_d236f17a97c9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d236f17a97c9_14.context = .yes ∧ e.party check_d236f17a97c9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d236f17a97c9_14.action = .yes ∧ qualification check_d236f17a97c9_14 e = .yes :=
  review_iff check_d236f17a97c9_14 e
example : tests check_d236f17a97c9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二十四条（节选）　机动车辆在环城公园路上的行驶速度不得超过每小时40公里。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0ff3d26269a_24 : Rule :=
  ⟨"机动车辆在环城公园路上的行驶速度", "本分句依上下文确定的适用主体", "", "超过每小时40公里", .ban⟩
theorem rule_f0ff3d26269a_24 (e : Evidence) :
    review check_f0ff3d26269a_24 e = outcome check_f0ff3d26269a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0ff3d26269a_24.context = .yes ∧ e.party check_f0ff3d26269a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0ff3d26269a_24.action = .yes ∧ qualification check_f0ff3d26269a_24 e = .yes :=
  review_iff check_f0ff3d26269a_24 e
example : tests check_f0ff3d26269a_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第八条（节选）　市、县（市）区人民政府应当加强对专利、商标、著作权、地理标志、植物新品种、商业秘密、集成电路布图设计的保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5d3abf38a96_8 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "加强对专利、商标、著作权、地理标志、植物新品种、商业秘密、集成电路布图设计的保护", .duty⟩
theorem rule_f5d3abf38a96_8 (e : Evidence) :
    review check_f5d3abf38a96_8 e = outcome check_f5d3abf38a96_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5d3abf38a96_8.context = .yes ∧ e.party check_f5d3abf38a96_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5d3abf38a96_8.action = .yes ∧ qualification check_f5d3abf38a96_8 e = .yes :=
  review_iff check_f5d3abf38a96_8 e
example : tests check_f5d3abf38a96_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十二条（节选）　人民法院、人民检察院和公安、安全、司法、民政等部门，特别是主管社会治安工作的公安部门，应当在社会治安综合治理中充分发挥骨干作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4938627d94e0_12 : Rule :=
  ⟨"人民法院、人民检察院和公安、安全、司法、民政等部门，特别是主管社会治安工作的公安部门，", "本分句依上下文确定的适用主体", "", "在社会治安综合治理中充分发挥骨干作用", .duty⟩
theorem rule_4938627d94e0_12 (e : Evidence) :
    review check_4938627d94e0_12 e = outcome check_4938627d94e0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4938627d94e0_12.context = .yes ∧ e.party check_4938627d94e0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4938627d94e0_12.action = .yes ∧ qualification check_4938627d94e0_12 e = .yes :=
  review_iff check_4938627d94e0_12 e
example : tests check_4938627d94e0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十四条（节选）　学校应当将科普贯穿于教育教学活动中，组织开展科技制作、科技发明、科技考察、科技竞赛等科普活动，普及相关生理心理健康、生态环境保护、能源和资源节约、安全避险等知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b98b59b26b32_14 : Rule :=
  ⟨"学校", "学校", "", "将科普贯穿于教育教学活动中，组织开展科技制作、科技发明、科技考察、科技竞赛等科普活动，普及相关生理心理健康、生态环境保护、能源和资源节约、安全避险等知识", .duty⟩
theorem rule_b98b59b26b32_14 (e : Evidence) :
    review check_b98b59b26b32_14 e = outcome check_b98b59b26b32_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b98b59b26b32_14.context = .yes ∧ e.party check_b98b59b26b32_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b98b59b26b32_14.action = .yes ∧ qualification check_b98b59b26b32_14 e = .yes :=
  review_iff check_b98b59b26b32_14 e
example : tests check_b98b59b26b32_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十二条（节选）　市人民政府应当支持高等院校建设世界一流大学和一流学科，支持科研院所建设世界一流科研院所；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f4cb42d018c_12 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "支持高等院校建设世界一流大学和一流学科，支持科研院所建设世界一流科研院所", .duty⟩
theorem rule_9f4cb42d018c_12 (e : Evidence) :
    review check_9f4cb42d018c_12 e = outcome check_9f4cb42d018c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4cb42d018c_12.context = .yes ∧ e.party check_9f4cb42d018c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4cb42d018c_12.action = .yes ∧ qualification check_9f4cb42d018c_12 e = .yes :=
  review_iff check_9f4cb42d018c_12 e
example : tests check_9f4cb42d018c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十四条（节选）　市、县（市）区人民政府应当建立集研究开发、检验检测、成果推广等功能于一体的产业集群或者产业基地服务平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f4cb42d018c_14 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "建立集研究开发、检验检测、成果推广等功能于一体的产业集群或者产业基地服务平台", .duty⟩
theorem rule_9f4cb42d018c_14 (e : Evidence) :
    review check_9f4cb42d018c_14 e = outcome check_9f4cb42d018c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4cb42d018c_14.context = .yes ∧ e.party check_9f4cb42d018c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4cb42d018c_14.action = .yes ∧ qualification check_9f4cb42d018c_14 e = .yes :=
  review_iff check_9f4cb42d018c_14 e
example : tests check_9f4cb42d018c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十六条（节选）　市、县（市）区人民政府应当推动产业创新，推动新型显示器件、集成电路、人工智能、新能源和节能环保、新能源汽车和智能网联汽车、高端装备制造、智能家电、生物医药、现代种业、文化和科技融合等战略性新兴产业发展，推动互联网、物联网、大数据与各类产业的融合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f4cb42d018c_26 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "推动产业创新，推动新型显示器件、集成电路、人工智能、新能源和节能环保、新能源汽车和智能网联汽车、高端装备制造、智能家电、生物医药、现代种业、文化和科技融合等战略性新兴产业发展，推动互联网、物联网、大数据与各类产业的融合", .duty⟩
theorem rule_9f4cb42d018c_26 (e : Evidence) :
    review check_9f4cb42d018c_26 e = outcome check_9f4cb42d018c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4cb42d018c_26.context = .yes ∧ e.party check_9f4cb42d018c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4cb42d018c_26.action = .yes ∧ qualification check_9f4cb42d018c_26 e = .yes :=
  review_iff check_9f4cb42d018c_26 e
example : tests check_9f4cb42d018c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第二十六条（节选）　统计行政主管部门对检查中发现的问题应当向被检查对象发出《责令改正通知书》或者提出统计检查建议并责令限期整改；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a98621ecafb_26 : Rule :=
  ⟨"统计行政主管部门对检查中发现的问题", "本分句依上下文确定的适用主体", "", "向被检查对象发出《责令改正通知书》或者提出统计检查建议并责令限期整改", .duty⟩
theorem rule_5a98621ecafb_26 (e : Evidence) :
    review check_5a98621ecafb_26 e = outcome check_5a98621ecafb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a98621ecafb_26.context = .yes ∧ e.party check_5a98621ecafb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a98621ecafb_26.action = .yes ∧ qualification check_5a98621ecafb_26 e = .yes :=
  review_iff check_5a98621ecafb_26 e
example : tests check_5a98621ecafb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十条（节选）　市区以外注册登记的摩托车不得迁入市区登记。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8b59d605363_10 : Rule :=
  ⟨"市区以外注册登记的摩托车", "本分句依上下文确定的适用主体", "", "迁入市区登记", .ban⟩
theorem rule_c8b59d605363_10 (e : Evidence) :
    review check_c8b59d605363_10 e = outcome check_c8b59d605363_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b59d605363_10.context = .yes ∧ e.party check_c8b59d605363_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b59d605363_10.action = .yes ∧ qualification check_c8b59d605363_10 e = .yes :=
  review_iff check_c8b59d605363_10 e
example : tests check_c8b59d605363_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十一条（节选）　从事运输建筑垃圾和预拌混凝土等的车辆应当按照公安机关交通管理部门的规定，在驾驶室顶部、车身或者车厢后部、侧面等部位喷涂、悬挂放大号牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8b59d605363_11 : Rule :=
  ⟨"从事运输建筑垃圾和预拌混凝土等的车辆", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门的规定，在驾驶室顶部、车身或者车厢后部、侧面等部位喷涂、悬挂放大号牌", .duty⟩
theorem rule_c8b59d605363_11 (e : Evidence) :
    review check_c8b59d605363_11 e = outcome check_c8b59d605363_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b59d605363_11.context = .yes ∧ e.party check_c8b59d605363_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b59d605363_11.action = .yes ∧ qualification check_c8b59d605363_11 e = .yes :=
  review_iff check_c8b59d605363_11 e
example : tests check_c8b59d605363_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十四条（节选）　开辟、调整公共汽车、长途汽车的行驶路线和站点，建设、交通部门应当会同公安机关交通管理部门按照安全、畅通的要求确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8b59d605363_24 : Rule :=
  ⟨"开辟、调整公共汽车、长途汽车的行驶路线和站点", "建设、交通部门", "", "会同公安机关交通管理部门按照安全、畅通的要求确定", .duty⟩
theorem rule_c8b59d605363_24 (e : Evidence) :
    review check_c8b59d605363_24 e = outcome check_c8b59d605363_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b59d605363_24.context = .yes ∧ e.party check_c8b59d605363_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b59d605363_24.action = .yes ∧ qualification check_c8b59d605363_24 e = .yes :=
  review_iff check_c8b59d605363_24 e
example : tests check_c8b59d605363_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十五条（节选）　公安机关交通管理部门根据道路条件和通行需要，可以按照车型划分车道，并设置车道标志、标线。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8b59d605363_25 : Rule :=
  ⟨"公安机关交通管理部门根据道路条件和通行需要，", "本分句依上下文确定的适用主体", "", "按照车型划分车道，并设置车道标志、标线", .choice⟩
theorem rule_c8b59d605363_25 (e : Evidence) :
    review check_c8b59d605363_25 e = outcome check_c8b59d605363_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b59d605363_25.context = .yes ∧ e.party check_c8b59d605363_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b59d605363_25.action = .yes ∧ qualification check_c8b59d605363_25 e = .yes :=
  review_iff check_c8b59d605363_25 e
example : tests check_c8b59d605363_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十三条（节选）　公安机关交通管理部门可以根据道路交通状况，确定限制通行的车辆和区域，并向社会公告；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8b59d605363_33 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据道路交通状况，确定限制通行的车辆和区域，并向社会公告", .choice⟩
theorem rule_c8b59d605363_33 (e : Evidence) :
    review check_c8b59d605363_33 e = outcome check_c8b59d605363_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b59d605363_33.context = .yes ∧ e.party check_c8b59d605363_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b59d605363_33.action = .yes ∧ qualification check_c8b59d605363_33 e = .yes :=
  review_iff check_c8b59d605363_33 e
example : tests check_c8b59d605363_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十三条（节选）　公安机关交通管理部门依法扣留的车辆，驾驶人或者所有人、管理人在规定的期限内未接受处理以及因当事人原因无法依法返还的，公安机关交通管理部门可以将车辆依法拍卖、拆除、报废解体。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8b59d605363_63 : Rule :=
  ⟨"公安机关交通管理部门依法扣留的车辆，驾驶人或者所有人、管理人在规定的期限内未接受处理以及因当事人原因无法依法返还的", "公安机关交通管理部门", "", "将车辆依法拍卖、拆除、报废解体", .choice⟩
theorem rule_c8b59d605363_63 (e : Evidence) :
    review check_c8b59d605363_63 e = outcome check_c8b59d605363_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b59d605363_63.context = .yes ∧ e.party check_c8b59d605363_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b59d605363_63.action = .yes ∧ qualification check_c8b59d605363_63 e = .yes :=
  review_iff check_c8b59d605363_63 e
example : tests check_c8b59d605363_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十五条（节选）　单位或者个人不得侵占、损毁、拆除、擅自移动地震监测设施，或者危害地震观测环境、对地震观测环境造成影响。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c977261ece8_15 : Rule :=
  ⟨"单位或者个人", "单位或者个人", "", "侵占、损毁、拆除、擅自移动地震监测设施，或者危害地震观测环境、对地震观测环境造成影响", .ban⟩
theorem rule_4c977261ece8_15 (e : Evidence) :
    review check_4c977261ece8_15 e = outcome check_4c977261ece8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c977261ece8_15.context = .yes ∧ e.party check_4c977261ece8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c977261ece8_15.action = .yes ∧ qualification check_4c977261ece8_15 e = .yes :=
  review_iff check_4c977261ece8_15 e
example : tests check_4c977261ece8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十三条（节选）　市、县（市）区、乡镇人民政府及其有关部门、街道办事处、社区、村（居）民委员会应当制定地震应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c977261ece8_33 : Rule :=
  ⟨"市、县（市）区、乡镇人民政府及其有关部门、街道办事处、社区、村（居）民委员会", "市、县（市）区、乡镇人民政府及其有关部门、街道办事处、社区、村（居）民委员会", "", "制定地震应急预案", .duty⟩
theorem rule_4c977261ece8_33 (e : Evidence) :
    review check_4c977261ece8_33 e = outcome check_4c977261ece8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c977261ece8_33.context = .yes ∧ e.party check_4c977261ece8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c977261ece8_33.action = .yes ∧ qualification check_4c977261ece8_33 e = .yes :=
  review_iff check_4c977261ece8_33 e
example : tests check_4c977261ece8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十条（节选）　公安机关交通管理部门应当对互联网租赁电动自行车核发专用号牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a761f4bb454d_10 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "对互联网租赁电动自行车核发专用号牌", .duty⟩
theorem rule_a761f4bb454d_10 (e : Evidence) :
    review check_a761f4bb454d_10 e = outcome check_a761f4bb454d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a761f4bb454d_10.context = .yes ∧ e.party check_a761f4bb454d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a761f4bb454d_10.action = .yes ∧ qualification check_a761f4bb454d_10 e = .yes :=
  review_iff check_a761f4bb454d_10 e
example : tests check_a761f4bb454d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十六条（节选）　国家机关、企业事业单位、社会团体、个体工商户等，应当维护其市容和环境卫生责任区范围内的非机动车停车秩序；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a761f4bb454d_16 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、个体工商户等，", "本分句依上下文确定的适用主体", "", "维护其市容和环境卫生责任区范围内的非机动车停车秩序", .duty⟩
theorem rule_a761f4bb454d_16 (e : Evidence) :
    review check_a761f4bb454d_16 e = outcome check_a761f4bb454d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a761f4bb454d_16.context = .yes ∧ e.party check_a761f4bb454d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a761f4bb454d_16.action = .yes ∧ qualification check_a761f4bb454d_16 e = .yes :=
  review_iff check_a761f4bb454d_16 e
example : tests check_a761f4bb454d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十五条（节选）　在饮用水水源二级保护区和准保护区从事农业、苗木等种植的，应当开展测土配方施肥，使用有机肥料和生物农药，减少使用化肥和化学农药；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a377b3df02c0_15 : Rule :=
  ⟨"在饮用水水源二级保护区和准保护区从事农业、苗木等种植的，", "本分句依上下文确定的适用主体", "", "开展测土配方施肥，使用有机肥料和生物农药，减少使用化肥和化学农药", .duty⟩
theorem rule_a377b3df02c0_15 (e : Evidence) :
    review check_a377b3df02c0_15 e = outcome check_a377b3df02c0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a377b3df02c0_15.context = .yes ∧ e.party check_a377b3df02c0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a377b3df02c0_15.action = .yes ∧ qualification check_a377b3df02c0_15 e = .yes :=
  review_iff check_a377b3df02c0_15 e
example : tests check_a377b3df02c0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
