import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十三条（节选）　有下列情形之一的,养犬人应当自相关事项发生之日起十五日内,持养犬登记证及相关材料向城市管理行政执法部门申请办理变更或者注销登记:（一）转让或者赠予犬只的，变更后的养犬人应当与原养犬人共同办理养犬变更登记；（二）养犬人的住址、联系方式变更的，应当在变更后，办理养犬变更登记；（三）放弃饲养犬只的，应当将犬只送交犬只留检场所，并办理养犬注销登记；（四）犬只死亡或者失踪的，应当办理养犬注销登记。
择一事由的触发
-/
def check_bac08cd5f46c_13 : Rule :=
  ⟨"有下列情形之一的,养犬人应当自相关事项发生之日起十五日内,持养犬登记证及相关材料向城市管理行政执法部门申请办理变更或者注销登记:", .reason, ["转让或者赠予犬只的，变更后的养犬人应当与原养犬人共同办理养犬变更登记", "养犬人的住址、联系方式变更的，应当在变更后，办理养犬变更登记", "放弃饲养犬只的，应当将犬只送交犬只留检场所，并办理养犬注销登记", "犬只死亡或者失踪的，应当办理养犬注销登记"]⟩
theorem rule_bac08cd5f46c_13 (e : Evidence) :
    confirmed check_bac08cd5f46c_13 e = true ↔ e.sameCase = true ∧ e.common check_bac08cd5f46c_13.head = .yes ∧
      (∃ s ∈ check_bac08cd5f46c_13.items, matched check_bac08cd5f46c_13 e s = true) ∧
      (requiresAll check_bac08cd5f46c_13.mode = true → ∀ s ∈ check_bac08cd5f46c_13.items, accounted check_bac08cd5f46c_13 e s = true) :=
  confirmed_iff check_bac08cd5f46c_13 e
set_option maxRecDepth 4096 in
example : tests check_bac08cd5f46c_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十八条（节选）　城市建成区内，禁止下列噪声污染活动：（一）商业、文化娱乐经营单位产生超过国家规定的环境噪声排放标准的边界噪声；（二）在公共场所以及居民小区周边组织娱乐、集会等活动，使用音响器材干扰居民工作生活；（三）使用家电、乐器或者进行其他家庭室内娱乐活动干扰居民工作生活；（四）十二时至十四时、十九时至次日七时在已交付使用的住宅楼内进行产生环境噪声污染的工具进行施工、装修、加工等活动。
列举禁令的行为命中
-/
def check_ee8032f9c823_28 : Rule :=
  ⟨"城市建成区内，禁止下列噪声污染活动：", .prohibited, ["商业、文化娱乐经营单位产生超过国家规定的环境噪声排放标准的边界噪声", "在公共场所以及居民小区周边组织娱乐、集会等活动，使用音响器材干扰居民工作生活", "使用家电、乐器或者进行其他家庭室内娱乐活动干扰居民工作生活", "十二时至十四时、十九时至次日七时在已交付使用的住宅楼内进行产生环境噪声污染的工具进行施工、装修、加工等活动"]⟩
theorem rule_ee8032f9c823_28 (e : Evidence) :
    confirmed check_ee8032f9c823_28 e = true ↔ e.sameCase = true ∧ e.common check_ee8032f9c823_28.head = .yes ∧
      (∃ s ∈ check_ee8032f9c823_28.items, matched check_ee8032f9c823_28 e s = true) ∧
      (requiresAll check_ee8032f9c823_28.mode = true → ∀ s ∈ check_ee8032f9c823_28.items, accounted check_ee8032f9c823_28 e s = true) :=
  confirmed_iff check_ee8032f9c823_28 e
set_option maxRecDepth 4096 in
example : tests check_ee8032f9c823_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十一条（节选）　州、县（市）精神文明建设指导委员会应当履行下列职责：（一）制定文明行为促进工作规划、政策；（二）指导新时代文明实践中心建设；（三）统筹协调、组织指导文明行为促进工作；（四）监督有关单位履行文明行为促进工作职责。
职责清单中适用项目的记录
-/
def check_79ab1049284c_31 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会应当履行下列职责：", .role, ["制定文明行为促进工作规划、政策", "指导新时代文明实践中心建设", "统筹协调、组织指导文明行为促进工作", "监督有关单位履行文明行为促进工作职责"]⟩
theorem rule_79ab1049284c_31 (e : Evidence) :
    confirmed check_79ab1049284c_31 e = true ↔ e.sameCase = true ∧ e.common check_79ab1049284c_31.head = .yes ∧
      (∃ s ∈ check_79ab1049284c_31.items, matched check_79ab1049284c_31 e s = true) ∧
      (requiresAll check_79ab1049284c_31.mode = true → ∀ s ∈ check_79ab1049284c_31.items, accounted check_79ab1049284c_31 e s = true) :=
  confirmed_iff check_79ab1049284c_31 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十二条（节选）　州、县（市）精神文明建设指导委员会办事机构应当依法履行下列职责：（一）制定文明行为促进工作计划和具体措施；（二）建立健全文明行为促进工作责任制和考核制度；（三）组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建工作；（四）组织开展文明行为先进典型表彰、奖励、优待和宣传工作；（五）督促检查有关单位文明行为促进工作情况；（六）建立健全文明行为记录制度，纳入公民诚信建设体系，完善奖惩机制；（七）制定不文明行为重点治理清单并向社会公布。
职责清单中适用项目的记录
-/
def check_79ab1049284c_32 : Rule :=
  ⟨"州、县（市）精神文明建设指导委员会办事机构应当依法履行下列职责：", .role, ["制定文明行为促进工作计划和具体措施", "建立健全文明行为促进工作责任制和考核制度", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建工作", "组织开展文明行为先进典型表彰、奖励、优待和宣传工作", "督促检查有关单位文明行为促进工作情况", "建立健全文明行为记录制度，纳入公民诚信建设体系，完善奖惩机制", "制定不文明行为重点治理清单并向社会公布"]⟩
theorem rule_79ab1049284c_32 (e : Evidence) :
    confirmed check_79ab1049284c_32 e = true ↔ e.sameCase = true ∧ e.common check_79ab1049284c_32.head = .yes ∧
      (∃ s ∈ check_79ab1049284c_32.items, matched check_79ab1049284c_32 e s = true) ∧
      (requiresAll check_79ab1049284c_32.mode = true → ∀ s ∈ check_79ab1049284c_32.items, accounted check_79ab1049284c_32 e s = true) :=
  confirmed_iff check_79ab1049284c_32 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
