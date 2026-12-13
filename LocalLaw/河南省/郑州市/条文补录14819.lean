import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十一条（节选）　市区以外的客运出租汽车不得从事起点和终点同在本市市区内的收费载客经营活动。
适用语境与禁止行为
-/
def check_ab3eb89e0c19_21 : Rule :=
  ⟨"市区以外的客运出租汽车", "市区以外的客运出租汽车", "", "从事起点和终点同在本市市区内的收费载客经营活动", .ban⟩
theorem rule_ab3eb89e0c19_21 (e : Evidence) :
    review check_ab3eb89e0c19_21 e = outcome check_ab3eb89e0c19_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab3eb89e0c19_21.context = .yes ∧ e.party check_ab3eb89e0c19_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab3eb89e0c19_21.action = .yes ∧ qualification check_ab3eb89e0c19_21 e = .yes :=
  review_iff check_ab3eb89e0c19_21 e
example : tests check_ab3eb89e0c19_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第四条（节选）　政府投资应当重点投向基础性和公益性项目。
适用语境与履行义务
-/
def check_e6eb2030c465_4 : Rule :=
  ⟨"政府投资", "政府投资", "", "重点投向基础性和公益性项目", .duty⟩
theorem rule_e6eb2030c465_4 (e : Evidence) :
    review check_e6eb2030c465_4 e = outcome check_e6eb2030c465_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6eb2030c465_4.context = .yes ∧ e.party check_e6eb2030c465_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6eb2030c465_4.action = .yes ∧ qualification check_e6eb2030c465_4 e = .yes :=
  review_iff check_e6eb2030c465_4 e
example : tests check_e6eb2030c465_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第五条（节选）　政府投资项目申请立项时，有关部门或者单位应当向市投资主管部门提交项目建议书。
适用语境与履行义务
-/
def check_e6eb2030c465_5 : Rule :=
  ⟨"政府投资项目申请立项时", "有关部门或者单位", "", "向市投资主管部门提交项目建议书", .duty⟩
theorem rule_e6eb2030c465_5 (e : Evidence) :
    review check_e6eb2030c465_5 e = outcome check_e6eb2030c465_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6eb2030c465_5.context = .yes ∧ e.party check_e6eb2030c465_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6eb2030c465_5.action = .yes ∧ qualification check_e6eb2030c465_5 e = .yes :=
  review_iff check_e6eb2030c465_5 e
example : tests check_e6eb2030c465_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十条（节选）　对总投资五千万元以上的项目，应当审批项目建议书、可行性研究报告和初步设计。
适用语境与履行义务
-/
def check_e6eb2030c465_10 : Rule :=
  ⟨"对总投资五千万元以上的项目", "对总投资五千万元以上的项目", "", "审批项目建议书、可行性研究报告和初步设计", .duty⟩
theorem rule_e6eb2030c465_10 (e : Evidence) :
    review check_e6eb2030c465_10 e = outcome check_e6eb2030c465_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6eb2030c465_10.context = .yes ∧ e.party check_e6eb2030c465_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6eb2030c465_10.action = .yes ∧ qualification check_e6eb2030c465_10 e = .yes :=
  review_iff check_e6eb2030c465_10 e
example : tests check_e6eb2030c465_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十二条（节选）　市投资主管部门在审批政府投资项目时，应当组织市财政、城乡规划建设、自然资源、生态环境等有关部门进行论证。
适用语境与履行义务
-/
def check_e6eb2030c465_12 : Rule :=
  ⟨"市投资主管部门在审批政府投资项目时", "市投资主管部门在审批政府投资项目时", "", "组织市财政、城乡规划建设、自然资源、生态环境等有关部门进行论证", .duty⟩
theorem rule_e6eb2030c465_12 (e : Evidence) :
    review check_e6eb2030c465_12 e = outcome check_e6eb2030c465_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6eb2030c465_12.context = .yes ∧ e.party check_e6eb2030c465_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6eb2030c465_12.action = .yes ∧ qualification check_e6eb2030c465_12 e = .yes :=
  review_iff check_e6eb2030c465_12 e
example : tests check_e6eb2030c465_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十二条（节选）　政府投资项目应当通过市公共资源交易平台，依法公开招标或者政府采购。
适用语境与履行义务
-/
def check_e6eb2030c465_22 : Rule :=
  ⟨"政府投资项目", "政府投资项目", "", "通过市公共资源交易平台，依法公开招标或者政府采购", .duty⟩
theorem rule_e6eb2030c465_22 (e : Evidence) :
    review check_e6eb2030c465_22 e = outcome check_e6eb2030c465_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6eb2030c465_22.context = .yes ∧ e.party check_e6eb2030c465_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6eb2030c465_22.action = .yes ∧ qualification check_e6eb2030c465_22 e = .yes :=
  review_iff check_e6eb2030c465_22 e
example : tests check_e6eb2030c465_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十五条（节选）　政府投资项目建成后，建设单位应当按规定编制竣工决算，报市财政部门审批。
适用语境与履行义务
-/
def check_e6eb2030c465_25 : Rule :=
  ⟨"政府投资项目建成后", "建设单位", "", "按规定编制竣工决算，报市财政部门审批", .duty⟩
theorem rule_e6eb2030c465_25 (e : Evidence) :
    review check_e6eb2030c465_25 e = outcome check_e6eb2030c465_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6eb2030c465_25.context = .yes ∧ e.party check_e6eb2030c465_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6eb2030c465_25.action = .yes ∧ qualification check_e6eb2030c465_25 e = .yes :=
  review_iff check_e6eb2030c465_25 e
example : tests check_e6eb2030c465_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三条（节选）　物业管理应当坚持党的领导、政府监管、业主自治、专业服务、行业自律的原则。
适用语境与履行义务
-/
def check_b41c2e8766ba_3 : Rule :=
  ⟨"物业管理", "物业管理", "", "坚持党的领导、政府监管、业主自治、专业服务、行业自律的原则", .duty⟩
theorem rule_b41c2e8766ba_3 (e : Evidence) :
    review check_b41c2e8766ba_3 e = outcome check_b41c2e8766ba_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_3.context = .yes ∧ e.party check_b41c2e8766ba_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_3.action = .yes ∧ qualification check_b41c2e8766ba_3 e = .yes :=
  review_iff check_b41c2e8766ba_3 e
example : tests check_b41c2e8766ba_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十三条（节选）　建设单位对提交文件资料的真实性、完整性负责，不得隐匿、篡改、伪造。
适用语境与禁止行为
-/
def check_b41c2e8766ba_13 : Rule :=
  ⟨"建设单位对提交文件资料的真实性、完整性负责", "建设单位对提交文件资料的真实性、完整性负责", "", "隐匿、篡改、伪造", .ban⟩
theorem rule_b41c2e8766ba_13 (e : Evidence) :
    review check_b41c2e8766ba_13 e = outcome check_b41c2e8766ba_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_13.context = .yes ∧ e.party check_b41c2e8766ba_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_13.action = .yes ∧ qualification check_b41c2e8766ba_13 e = .yes :=
  review_iff check_b41c2e8766ba_13 e
example : tests check_b41c2e8766ba_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十五条（节选）　物业服务人可以将物业服务区域内的秩序维护、清洁、绿化、共有部分和共用设施设备的维修养护等专项服务事项，委托给专业性服务组织或者其他第三人。
适用语境与选择办理
-/
def check_b41c2e8766ba_35 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "将物业服务区域内的秩序维护、清洁、绿化、共有部分和共用设施设备的维修养护等专项服务事项，委托给专业性服务组织或者其他第三人", .choice⟩
theorem rule_b41c2e8766ba_35 (e : Evidence) :
    review check_b41c2e8766ba_35 e = outcome check_b41c2e8766ba_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_35.context = .yes ∧ e.party check_b41c2e8766ba_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_35.action = .yes ∧ qualification check_b41c2e8766ba_35 e = .yes :=
  review_iff check_b41c2e8766ba_35 e
example : tests check_b41c2e8766ba_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十条（节选）　物业服务人可以根据物业服务区域居民宠物代管、车辆租借、家电维修、家政保洁、助老托幼等生活需求，与业主或者物业使用人依法订立个性化服务合同，提供有偿服务。
适用语境与选择办理
-/
def check_b41c2e8766ba_40 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "根据物业服务区域居民宠物代管、车辆租借、家电维修、家政保洁、助老托幼等生活需求，与业主或者物业使用人依法订立个性化服务合同，提供有偿服务", .choice⟩
theorem rule_b41c2e8766ba_40 (e : Evidence) :
    review check_b41c2e8766ba_40 e = outcome check_b41c2e8766ba_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_40.context = .yes ∧ e.party check_b41c2e8766ba_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_40.action = .yes ∧ qualification check_b41c2e8766ba_40 e = .yes :=
  review_iff check_b41c2e8766ba_40 e
example : tests check_b41c2e8766ba_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十二条（节选）　因维修、养护或者保护公共利益，业主、物业使用人、相关单位确需临时挖掘道路、绿地、其他场地的，应当征得业主委员会和物业服务人的同意，并与物业服务人协商确定施工方案，接受物业服务人现场检查。
适用语境与履行义务
-/
def check_b41c2e8766ba_52 : Rule :=
  ⟨"因维修、养护或者保护公共利益，业主、物业使用人、相关单位确需临时挖掘道路、绿地、其他场地的", "因维修、养护或者保护公共利益，业主、物业使用人、相关单位确需临时挖掘道路、绿地、其他场地的", "", "征得业主委员会和物业服务人的同意，并与物业服务人协商确定施工方案，接受物业服务人现场检查", .duty⟩
theorem rule_b41c2e8766ba_52 (e : Evidence) :
    review check_b41c2e8766ba_52 e = outcome check_b41c2e8766ba_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b41c2e8766ba_52.context = .yes ∧ e.party check_b41c2e8766ba_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b41c2e8766ba_52.action = .yes ∧ qualification check_b41c2e8766ba_52 e = .yes :=
  review_iff check_b41c2e8766ba_52 e
example : tests check_b41c2e8766ba_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
