import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第四条（节选）　市、县（区）人民政府应当加强组织领导，建立和完善制止餐饮浪费行为的综合治理体系，统筹协调制止餐饮浪费行为工作，并保障所需经费。
并列四项任务
-/
def check_a359bb679691_4 : Rule := ⟨"市、县（区）人民政府", "加强组织领导", "建立和完善制止餐饮浪费行为的综合治理体系", ["统筹协调制止餐饮浪费行为工作", "并保障所需经费"]⟩
theorem rule_a359bb679691_4 (x : Record) :
    review check_a359bb679691_4 x = .missing ↔ gap check_a359bb679691_4 x :=
  missing_iff check_a359bb679691_4 x
example : tests check_a359bb679691_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十三条（节选）　市、县（区）网信部门应当加强网络空间治理，引导树立节约健康文明的饮食文化。
并列两项任务
-/
def check_a359bb679691_23 : Rule := ⟨"市、县（区）网信部门", "加强网络空间治理", "引导树立节约健康文明的饮食文化", []⟩
theorem rule_a359bb679691_23 (x : Record) :
    review check_a359bb679691_23 x = .missing ↔ gap check_a359bb679691_23 x :=
  missing_iff check_a359bb679691_23 x
example : tests check_a359bb679691_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十三条（节选）　市、埇桥区人民政府应当促进金融机构与夹沟香稻米生产经营者开展合作，鼓励金融机构开发适合夹沟香稻米生产经营者特点的金融产品和服务。
并列两项任务
-/
def check_5457261f9b26_13 : Rule := ⟨"市、埇桥区人民政府", "促进金融机构与夹沟香稻米生产经营者开展合作", "鼓励金融机构开发适合夹沟香稻米生产经营者特点的金融产品和服务", []⟩
theorem rule_5457261f9b26_13 (x : Record) :
    review check_5457261f9b26_13 x = .missing ↔ gap check_5457261f9b26_13 x :=
  missing_iff check_5457261f9b26_13 x
example : tests check_5457261f9b26_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十五条（节选）　市、埇桥区人民政府农业农村、市场监督管理等部门应当建立健全监督管理协作机制，依法查处夹沟香稻米生产经营活动中产品质量安全、知识产权保护等方面的违法行为，维护夹沟香稻米市场秩序。
并列三项任务
-/
def check_5457261f9b26_15 : Rule := ⟨"市、埇桥区人民政府农业农村、市场监督管理等部门", "建立健全监督管理协作机制", "依法查处夹沟香稻米生产经营活动中产品质量安全、知识产权保护等方面的违法行为", ["维护夹沟香稻米市场秩序"]⟩
theorem rule_5457261f9b26_15 (x : Record) :
    review check_5457261f9b26_15 x = .missing ↔ gap check_5457261f9b26_15 x :=
  missing_iff check_5457261f9b26_15 x
example : tests check_5457261f9b26_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十六条（节选）　市、县（区）精神文明建设指导委员会及其他有关部门应当组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动，提升全民道德素质和社会文明程度。
并列两项任务
-/
def check_144c768c5c3d_26 : Rule := ⟨"市、县（区）精神文明建设指导委员会及其他有关部门", "组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动", "提升全民道德素质和社会文明程度", []⟩
theorem rule_144c768c5c3d_26 (x : Record) :
    review check_144c768c5c3d_26 x = .missing ↔ gap check_144c768c5c3d_26 x :=
  missing_iff check_144c768c5c3d_26 x
example : tests check_144c768c5c3d_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第三十一条（节选）　公安机关交通管理部门、交通运输部门应当加强交通安全宣传和交通管理，倡导文明出行。
并列两项任务
-/
def check_144c768c5c3d_31 : Rule := ⟨"公安机关交通管理部门、交通运输部门", "加强交通安全宣传和交通管理", "倡导文明出行", []⟩
theorem rule_144c768c5c3d_31 (x : Record) :
    review check_144c768c5c3d_31 x = .missing ↔ gap check_144c768c5c3d_31 x :=
  missing_iff check_144c768c5c3d_31 x
example : tests check_144c768c5c3d_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第三十七条（节选）　市、县（区）人民政府及有关部门应当加强村容村貌整治，改善农村环境。
并列两项任务
-/
def check_144c768c5c3d_37 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强村容村貌整治", "改善农村环境", []⟩
theorem rule_144c768c5c3d_37 (x : Record) :
    review check_144c768c5c3d_37 x = .missing ↔ gap check_144c768c5c3d_37 x :=
  missing_iff check_144c768c5c3d_37 x
example : tests check_144c768c5c3d_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十三条（节选）　市、县（区）人民政府文化和旅游部门应当指导开发淮海战役红色旅游线路、景点景区，培育淮海战役红色旅游品牌，加快淮海战役红色旅游与乡村旅游、研学旅游、科技旅游等业态融合发展。
并列三项任务
-/
def check_194f2de6a466_33 : Rule := ⟨"市、县（区）人民政府文化和旅游部门", "指导开发淮海战役红色旅游线路、景点景区", "培育淮海战役红色旅游品牌", ["加快淮海战役红色旅游与乡村旅游、研学旅游、科技旅游等业态融合发展"]⟩
theorem rule_194f2de6a466_33 (x : Record) :
    review check_194f2de6a466_33 x = .missing ↔ gap check_194f2de6a466_33 x :=
  missing_iff check_194f2de6a466_33 x
example : tests check_194f2de6a466_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第四十条（节选）　市、县（区）人民政府及其有关部门、淮海战役红色资源相关管理单位应当加强红色资源保护传承领域人才培养和队伍建设，组织开展管理人员、保护修复人员、讲解人员业务能力培训，提高职业素养和服务能力。
并列三项任务
-/
def check_194f2de6a466_40 : Rule := ⟨"市、县（区）人民政府及其有关部门、淮海战役红色资源相关管理单位", "加强红色资源保护传承领域人才培养和队伍建设", "组织开展管理人员、保护修复人员、讲解人员业务能力培训", ["提高职业素养和服务能力"]⟩
theorem rule_194f2de6a466_40 (x : Record) :
    review check_194f2de6a466_40 x = .missing ↔ gap check_194f2de6a466_40 x :=
  missing_iff check_194f2de6a466_40 x
example : tests check_194f2de6a466_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第四十二条（节选）　市、县（区）人大常委会应当充分发挥各级人大代表作用，组织人大代表围绕淮海战役红色资源保护情况开展专项调研和视察等活动。
并列两项任务
-/
def check_194f2de6a466_42 : Rule := ⟨"市、县（区）人大常委会", "充分发挥各级人大代表作用", "组织人大代表围绕淮海战役红色资源保护情况开展专项调研和视察等活动", []⟩
theorem rule_194f2de6a466_42 (x : Record) :
    review check_194f2de6a466_42 x = .missing ↔ gap check_194f2de6a466_42 x :=
  missing_iff check_194f2de6a466_42 x
example : tests check_194f2de6a466_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第七条（节选）　市、砀山县人民政府农业农村、林业等有关部门应当加强对砀山酥梨种质资源的保护和利用，组织培育砀山酥梨优良品种，建立砀山酥梨种质资源圃。
并列三项任务
-/
def check_e0b3d5aa808d_7 : Rule := ⟨"市、砀山县人民政府农业农村、林业等有关部门", "加强对砀山酥梨种质资源的保护和利用", "组织培育砀山酥梨优良品种", ["建立砀山酥梨种质资源圃"]⟩
theorem rule_e0b3d5aa808d_7 (x : Record) :
    review check_e0b3d5aa808d_7 x = .missing ↔ gap check_e0b3d5aa808d_7 x :=
  missing_iff check_e0b3d5aa808d_7 x
example : tests check_e0b3d5aa808d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第八条（节选）　市、砀山县人民政府及其农业农村、科技部门应当加强与高等院校、科研院所的合作，开展砀山酥梨新品种、新技术、新装备、产业运营新模式的研发和砀山酥梨品质提升关键技术攻关。
并列两项任务
-/
def check_e0b3d5aa808d_8 : Rule := ⟨"市、砀山县人民政府及其农业农村、科技部门", "加强与高等院校、科研院所的合作", "开展砀山酥梨新品种、新技术、新装备、产业运营新模式的研发和砀山酥梨品质提升关键技术攻关", []⟩
theorem rule_e0b3d5aa808d_8 (x : Record) :
    review check_e0b3d5aa808d_8 x = .missing ↔ gap check_e0b3d5aa808d_8 x :=
  missing_iff check_e0b3d5aa808d_8 x
example : tests check_e0b3d5aa808d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第十六条（节选）　市、砀山县人民政府商务、交通运输、邮政管理等部门、单位应当推动砀山酥梨电商和冷链物流产业发展，支持砀山酥梨生产经营者通过与电商平台合作、开展直播带货等方式，拓宽砀山酥梨及其制品销售渠道。
并列三项任务
-/
def check_e0b3d5aa808d_16 : Rule := ⟨"市、砀山县人民政府商务、交通运输、邮政管理等部门、单位", "推动砀山酥梨电商和冷链物流产业发展", "支持砀山酥梨生产经营者通过与电商平台合作、开展直播带货等方式", ["拓宽砀山酥梨及其制品销售渠道"]⟩
theorem rule_e0b3d5aa808d_16 (x : Record) :
    review check_e0b3d5aa808d_16 x = .missing ↔ gap check_e0b3d5aa808d_16 x :=
  missing_iff check_e0b3d5aa808d_16 x
example : tests check_e0b3d5aa808d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第二十一条（节选）　砀山酥梨产业有关行业协会应当加强行业自律和诚信建设，推动砀山酥梨有关行业标准、地方标准和生产规程的运用，引导会员申请使用砀山酥梨地理标志专用标志、地理标志证明商标。
并列三项任务
-/
def check_e0b3d5aa808d_21 : Rule := ⟨"砀山酥梨产业有关行业协会", "加强行业自律和诚信建设", "推动砀山酥梨有关行业标准、地方标准和生产规程的运用", ["引导会员申请使用砀山酥梨地理标志专用标志、地理标志证明商标"]⟩
theorem rule_e0b3d5aa808d_21 (x : Record) :
    review check_e0b3d5aa808d_21 x = .missing ↔ gap check_e0b3d5aa808d_21 x :=
  missing_iff check_e0b3d5aa808d_21 x
example : tests check_e0b3d5aa808d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第二十二条（节选）　市、砀山县人民政府市场监督管理部门和农业农村、公安等部门应当建立执法协作机制，依法查处侵犯砀山酥梨生产经营者注册商标专用权、冒用砀山酥梨地理标志专用标志等违法行为。
并列两项任务
-/
def check_e0b3d5aa808d_22 : Rule := ⟨"市、砀山县人民政府市场监督管理部门和农业农村、公安等部门", "建立执法协作机制", "依法查处侵犯砀山酥梨生产经营者注册商标专用权、冒用砀山酥梨地理标志专用标志等违法行为", []⟩
theorem rule_e0b3d5aa808d_22 (x : Record) :
    review check_e0b3d5aa808d_22 x = .missing ↔ gap check_e0b3d5aa808d_22 x :=
  missing_iff check_e0b3d5aa808d_22 x
example : tests check_e0b3d5aa808d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第十六条（节选）　市、埇桥区人民政府及其有关部门应当支持符离集烧鸡产业科技创新和技术研发，加强产业关键核心技术攻关与资金投入，推进符离集烧鸡产业创新升级。
并列三项任务
-/
def check_0f1cb2e3f6ed_16 : Rule := ⟨"市、埇桥区人民政府及其有关部门", "支持符离集烧鸡产业科技创新和技术研发", "加强产业关键核心技术攻关与资金投入", ["推进符离集烧鸡产业创新升级"]⟩
theorem rule_0f1cb2e3f6ed_16 (x : Record) :
    review check_0f1cb2e3f6ed_16 x = .missing ↔ gap check_0f1cb2e3f6ed_16 x :=
  missing_iff check_0f1cb2e3f6ed_16 x
example : tests check_0f1cb2e3f6ed_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第十八条（节选）　市、埇桥区人民政府市场监管、农业农村等部门应当加强符离集烧鸡食品安全、知识产权等方面的监督管理，依法查处符离集烧鸡生产经营活动中的违法行为。
并列两项任务
-/
def check_0f1cb2e3f6ed_18 : Rule := ⟨"市、埇桥区人民政府市场监管、农业农村等部门", "加强符离集烧鸡食品安全、知识产权等方面的监督管理", "依法查处符离集烧鸡生产经营活动中的违法行为", []⟩
theorem rule_0f1cb2e3f6ed_18 (x : Record) :
    review check_0f1cb2e3f6ed_18 x = .missing ↔ gap check_0f1cb2e3f6ed_18 x :=
  missing_iff check_0f1cb2e3f6ed_18 x
example : tests check_0f1cb2e3f6ed_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十六条（节选）　市、县（区）人民政府应当确定备用饮用水水源地，保障应急供水。
并列两项任务
-/
def check_3287b0b949c7_16 : Rule := ⟨"市、县（区）人民政府", "确定备用饮用水水源地", "保障应急供水", []⟩
theorem rule_3287b0b949c7_16 (x : Record) :
    review check_3287b0b949c7_16 x = .missing ↔ gap check_3287b0b949c7_16 x :=
  missing_iff check_3287b0b949c7_16 x
example : tests check_3287b0b949c7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第三条（节选）　市、县（区）人民政府应当加强对高标准农田建设和保护工作的领导，建立工作协调机制，协调解决工作中的重大问题。
并列三项任务
-/
def check_0245da39adc3_3 : Rule := ⟨"市、县（区）人民政府", "加强对高标准农田建设和保护工作的领导", "建立工作协调机制", ["协调解决工作中的重大问题"]⟩
theorem rule_0245da39adc3_3 (x : Record) :
    review check_0245da39adc3_3 x = .missing ↔ gap check_0245da39adc3_3 x :=
  missing_iff check_0245da39adc3_3 x
example : tests check_0245da39adc3_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
