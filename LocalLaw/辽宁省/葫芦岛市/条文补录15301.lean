import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十一条（节选）　市场监督管理、住房和城乡建设、生态环境、自然资源、卫生健康、农业农村、水利、民政、公安、交通运输、文化旅游、城市管理、消防救援等主管部门、机构，应当加强对不文明行为的日常检查，及时发现、制止、查处不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23b6aaa64ac6_31 : Rule :=
  ⟨"市场监督管理、住房和城乡建设、生态环境、自然资源、卫生健康、农业农村、水利、民政、公安、交通运输、文化旅游、城市管理、消防救援等主管部门、机构，", "本分句依上下文确定的适用主体", "", "加强对不文明行为的日常检查，及时发现、制止、查处不文明行为", .duty⟩
theorem rule_23b6aaa64ac6_31 (e : Evidence) :
    review check_23b6aaa64ac6_31 e = outcome check_23b6aaa64ac6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_23b6aaa64ac6_31.context = .yes ∧ e.party check_23b6aaa64ac6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23b6aaa64ac6_31.action = .yes ∧ qualification check_23b6aaa64ac6_31 e = .yes :=
  review_iff check_23b6aaa64ac6_31 e
example : tests check_23b6aaa64ac6_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第八条（节选）　停车设施的规划与建设应当坚持配建停车设施为主、路外公共停车设施为辅、路内停车为补充的原则，将商业街区、居住区、中小学校、大型医院等供需矛盾突出区域列为规划和建设重点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ddcb8b48d9d_8 : Rule :=
  ⟨"停车设施的规划与建设", "停车设施的规划与建设", "", "坚持配建停车设施为主、路外公共停车设施为辅、路内停车为补充的原则，将商业街区、居住区、中小学校、大型医院等供需矛盾突出区域列为规划和建设重点", .duty⟩
theorem rule_5ddcb8b48d9d_8 (e : Evidence) :
    review check_5ddcb8b48d9d_8 e = outcome check_5ddcb8b48d9d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ddcb8b48d9d_8.context = .yes ∧ e.party check_5ddcb8b48d9d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ddcb8b48d9d_8.action = .yes ∧ qualification check_5ddcb8b48d9d_8 e = .yes :=
  review_iff check_5ddcb8b48d9d_8 e
example : tests check_5ddcb8b48d9d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第二十六条（节选）　市、县（市）区人民政府民政部门应当建立公共服务数据平台，与殡葬服务机构实现信息、数据共享，为公众提供治丧信息服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2973d5493536_26 : Rule :=
  ⟨"市、县（市）区人民政府民政部门", "市、县（市）区人民政府民政部门", "", "建立公共服务数据平台，与殡葬服务机构实现信息、数据共享，为公众提供治丧信息服务", .duty⟩
theorem rule_2973d5493536_26 (e : Evidence) :
    review check_2973d5493536_26 e = outcome check_2973d5493536_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2973d5493536_26.context = .yes ∧ e.party check_2973d5493536_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2973d5493536_26.action = .yes ∧ qualification check_2973d5493536_26 e = .yes :=
  review_iff check_2973d5493536_26 e
example : tests check_2973d5493536_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第四条（节选）　发展改革、财政、生态环境、自然资源、市场监督管理、海警、海关、应急管理、消防救援等有关单位，应当按照各自职责做好渔港、海洋渔业船舶管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a5e490a7b2b_4 : Rule :=
  ⟨"发展改革、财政、生态环境、自然资源、市场监督管理、海警、海关、应急管理、消防救援等有关单位，", "本分句依上下文确定的适用主体", "", "按照各自职责做好渔港、海洋渔业船舶管理的相关工作", .duty⟩
theorem rule_2a5e490a7b2b_4 (e : Evidence) :
    review check_2a5e490a7b2b_4 e = outcome check_2a5e490a7b2b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a5e490a7b2b_4.context = .yes ∧ e.party check_2a5e490a7b2b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a5e490a7b2b_4.action = .yes ∧ qualification check_2a5e490a7b2b_4 e = .yes :=
  review_iff check_2a5e490a7b2b_4 e
example : tests check_2a5e490a7b2b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第五条（节选）　渔业行政主管部门、渔业船舶检验监管部门、海事管理机构、公安机关等单位，应当加强协调配合，建立健全信息沟通、通报、共享等协作管理机制，提高对渔港和海洋渔业船舶综合监督管理效能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a5e490a7b2b_5 : Rule :=
  ⟨"渔业行政主管部门、渔业船舶检验监管部门、海事管理机构、公安机关等单位，", "本分句依上下文确定的适用主体", "", "加强协调配合，建立健全信息沟通、通报、共享等协作管理机制，提高对渔港和海洋渔业船舶综合监督管理效能", .duty⟩
theorem rule_2a5e490a7b2b_5 (e : Evidence) :
    review check_2a5e490a7b2b_5 e = outcome check_2a5e490a7b2b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a5e490a7b2b_5.context = .yes ∧ e.party check_2a5e490a7b2b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a5e490a7b2b_5.action = .yes ∧ qualification check_2a5e490a7b2b_5 e = .yes :=
  review_iff check_2a5e490a7b2b_5 e
example : tests check_2a5e490a7b2b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第二十六条（节选）　渔港经营者应当依照法律、法规和有关规定，落实安全生产主体责任，改善安全生产条件，建立健全全员安全生产责任制和安全生产规章制度，构建安全风险分级管控和隐患排查治理双重预防机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a5e490a7b2b_26 : Rule :=
  ⟨"渔港经营者", "渔港经营者", "", "依照法律、法规和有关规定，落实安全生产主体责任，改善安全生产条件，建立健全全员安全生产责任制和安全生产规章制度，构建安全风险分级管控和隐患排查治理双重预防机制", .duty⟩
theorem rule_2a5e490a7b2b_26 (e : Evidence) :
    review check_2a5e490a7b2b_26 e = outcome check_2a5e490a7b2b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a5e490a7b2b_26.context = .yes ∧ e.party check_2a5e490a7b2b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a5e490a7b2b_26.action = .yes ∧ qualification check_2a5e490a7b2b_26 e = .yes :=
  review_iff check_2a5e490a7b2b_26 e
example : tests check_2a5e490a7b2b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十八条（节选）　互联网电动自行车租赁企业应当履行企业主体责任，配备必要管理人员，按照要求设置电子围栏，随车提供安全头盔，加强车辆检测、维护和停放秩序管理，并将车辆投放和租用等信息按照规定报送有关主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e10219e9434_38 : Rule :=
  ⟨"互联网电动自行车租赁企业", "互联网电动自行车租赁企业", "", "履行企业主体责任，配备必要管理人员，按照要求设置电子围栏，随车提供安全头盔，加强车辆检测、维护和停放秩序管理，并将车辆投放和租用等信息按照规定报送有关主管部门备案", .duty⟩
theorem rule_0e10219e9434_38 (e : Evidence) :
    review check_0e10219e9434_38 e = outcome check_0e10219e9434_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e10219e9434_38.context = .yes ∧ e.party check_0e10219e9434_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e10219e9434_38.action = .yes ∧ qualification check_0e10219e9434_38 e = .yes :=
  review_iff check_0e10219e9434_38 e
example : tests check_0e10219e9434_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
