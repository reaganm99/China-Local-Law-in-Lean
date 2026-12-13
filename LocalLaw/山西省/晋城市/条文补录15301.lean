import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十四条（节选）　建设农村自建房应当避让灾害易发区域，符合抗震、防洪等基本安全要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f22978287496_14 : Rule :=
  ⟨"建设农村自建房", "本分句依上下文确定的适用主体", "", "避让灾害易发区域，符合抗震、防洪等基本安全要求", .duty⟩
theorem rule_f22978287496_14 (e : Evidence) :
    review check_f22978287496_14 e = outcome check_f22978287496_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f22978287496_14.context = .yes ∧ e.party check_f22978287496_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f22978287496_14.action = .yes ∧ qualification check_f22978287496_14 e = .yes :=
  review_iff check_f22978287496_14 e
example : tests check_f22978287496_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十八条（节选）　乡（镇）人民政府、街道办事处对排查和鉴定发现的安全隐患问题，应当逐一列出清单并通告相关村民委员会；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f22978287496_38 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处对排查和鉴定发现的安全隐患问题，", "本分句依上下文确定的适用主体", "", "逐一列出清单并通告相关村民委员会", .duty⟩
theorem rule_f22978287496_38 (e : Evidence) :
    review check_f22978287496_38 e = outcome check_f22978287496_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f22978287496_38.context = .yes ∧ e.party check_f22978287496_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f22978287496_38.action = .yes ∧ qualification check_f22978287496_38 e = .yes :=
  review_iff check_f22978287496_38 e
example : tests check_f22978287496_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第三条（节选）　基层医疗卫生服务事业应当坚持以人民为中心，为人民健康服务，坚持政府主导、社会参与、彰显公益、医防并重的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e566fd6e885a_3 : Rule :=
  ⟨"基层医疗卫生服务事业", "本分句依上下文确定的适用主体", "", "坚持以人民为中心，为人民健康服务，坚持政府主导、社会参与、彰显公益、医防并重的原则", .duty⟩
theorem rule_e566fd6e885a_3 (e : Evidence) :
    review check_e566fd6e885a_3 e = outcome check_e566fd6e885a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e566fd6e885a_3.context = .yes ∧ e.party check_e566fd6e885a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e566fd6e885a_3.action = .yes ∧ qualification check_e566fd6e885a_3 e = .yes :=
  review_iff check_e566fd6e885a_3 e
example : tests check_e566fd6e885a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第二十五条（节选）　基层医疗卫生机构对经评估符合条件的失能失智的老年人、残疾人、康复期患者或者其他行动不便的人员，可以提供上门治疗、随访管理、康复、护理、安宁疗护、健康指导、家庭病床等服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e566fd6e885a_25 : Rule :=
  ⟨"基层医疗卫生机构对经评估符合条件的失能失智的老年人、残疾人、康复期患者或者其他行动不便的人员，", "本分句依上下文确定的适用主体", "", "提供上门治疗、随访管理、康复、护理、安宁疗护、健康指导、家庭病床等服务", .choice⟩
theorem rule_e566fd6e885a_25 (e : Evidence) :
    review check_e566fd6e885a_25 e = outcome check_e566fd6e885a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e566fd6e885a_25.context = .yes ∧ e.party check_e566fd6e885a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e566fd6e885a_25.action = .yes ∧ qualification check_e566fd6e885a_25 e = .yes :=
  review_iff check_e566fd6e885a_25 e
example : tests check_e566fd6e885a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当根据国家相关规范要求加强基层医疗卫生机构标准化建设，改善基层医疗卫生机构诊疗条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e566fd6e885a_39 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据国家相关规范要求加强基层医疗卫生机构标准化建设，改善基层医疗卫生机构诊疗条件", .duty⟩
theorem rule_e566fd6e885a_39 (e : Evidence) :
    review check_e566fd6e885a_39 e = outcome check_e566fd6e885a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e566fd6e885a_39.context = .yes ∧ e.party check_e566fd6e885a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e566fd6e885a_39.action = .yes ∧ qualification check_e566fd6e885a_39 e = .yes :=
  review_iff check_e566fd6e885a_39 e
example : tests check_e566fd6e885a_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十六条（节选）　应急响应结束后，市、县（市、区）人民政府应当及时开展应急预案实施情况的评估，适时修改完善应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a6dbf91c731_16 : Rule :=
  ⟨"应急响应结束后", "市、县（市、区）人民政府", "及时", "开展应急预案实施情况的评估，适时修改完善应急预案", .duty⟩
theorem rule_4a6dbf91c731_16 (e : Evidence) :
    review check_4a6dbf91c731_16 e = outcome check_4a6dbf91c731_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a6dbf91c731_16.context = .yes ∧ e.party check_4a6dbf91c731_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a6dbf91c731_16.action = .yes ∧ qualification check_4a6dbf91c731_16 e = .yes :=
  review_iff check_4a6dbf91c731_16 e
example : tests check_4a6dbf91c731_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第二十三条（节选）　因紧急情况或者举办大型活动等原因，公安机关交通管理部门可以主动或者根据活动举办者申请，在道路范围内确定临时停车区，或者暂停道路临时停车泊位的使用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75f9b2eea2da_23 : Rule :=
  ⟨"因紧急情况或者举办大型活动等原因", "公安机关交通管理部门", "", "主动或者根据活动举办者申请，在道路范围内确定临时停车区，或者暂停道路临时停车泊位的使用", .choice⟩
theorem rule_75f9b2eea2da_23 (e : Evidence) :
    review check_75f9b2eea2da_23 e = outcome check_75f9b2eea2da_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_75f9b2eea2da_23.context = .yes ∧ e.party check_75f9b2eea2da_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75f9b2eea2da_23.action = .yes ∧ qualification check_75f9b2eea2da_23 e = .yes :=
  review_iff check_75f9b2eea2da_23 e
example : tests check_75f9b2eea2da_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当做好引调水工程设施安全保护有关工作，防范和制止危害引调水工程设施安全的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_597826c4111f_38 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "做好引调水工程设施安全保护有关工作，防范和制止危害引调水工程设施安全的行为", .duty⟩
theorem rule_597826c4111f_38 (e : Evidence) :
    review check_597826c4111f_38 e = outcome check_597826c4111f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_597826c4111f_38.context = .yes ∧ e.party check_597826c4111f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_597826c4111f_38.action = .yes ∧ qualification check_597826c4111f_38 e = .yes :=
  review_iff check_597826c4111f_38 e
example : tests check_597826c4111f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第十六条（节选）　本条例实施前购置的符合强制性国家标准的电动车，自本条例实施之日起六个月内，电动车所有人应当向公安机关交通管理部门申请办理注册登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_148d9875ddd9_16 : Rule :=
  ⟨"本条例实施前购置的符合强制性国家标准的电动车，自本条例实施之日起六个月内", "电动车所有人", "", "向公安机关交通管理部门申请办理注册登记", .duty⟩
theorem rule_148d9875ddd9_16 (e : Evidence) :
    review check_148d9875ddd9_16 e = outcome check_148d9875ddd9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_148d9875ddd9_16.context = .yes ∧ e.party check_148d9875ddd9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_148d9875ddd9_16.action = .yes ∧ qualification check_148d9875ddd9_16 e = .yes :=
  review_iff check_148d9875ddd9_16 e
example : tests check_148d9875ddd9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第四十七条（节选）　对无人竞拍的扣留车辆，公安机关交通管理部门应当按照规定送交有经营资质的回收机构予以拆除、解体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_148d9875ddd9_47 : Rule :=
  ⟨"对无人竞拍的扣留车辆", "公安机关交通管理部门", "", "按照规定送交有经营资质的回收机构予以拆除、解体", .duty⟩
theorem rule_148d9875ddd9_47 (e : Evidence) :
    review check_148d9875ddd9_47 e = outcome check_148d9875ddd9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_148d9875ddd9_47.context = .yes ∧ e.party check_148d9875ddd9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_148d9875ddd9_47.action = .yes ∧ qualification check_148d9875ddd9_47 e = .yes :=
  review_iff check_148d9875ddd9_47 e
example : tests check_148d9875ddd9_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
