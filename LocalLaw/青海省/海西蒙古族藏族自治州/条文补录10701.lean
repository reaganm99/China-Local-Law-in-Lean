import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四十八条（节选）　自治州人民政府有关部门起草的单行条例和地方性法规草案中涉及两个以上部门行政管理权限或者对其他重大问题有分歧意见的，州人民政府在提出法规案前应当负责做好协调工作。
前件与履行记录
-/
def check_8d757626c2e2_48 : Rule :=
  ⟨"自治州人民政府有关部门起草的单行条例和地方性法规草案中涉及两个以上部门行政管理权限或者对其他重大问题有分歧意见的，州人民政府在提出法规案前", .condition, "应当负责做好协调工作"⟩
theorem rule_8d757626c2e2_48 (e : Evidence) :
    review check_8d757626c2e2_48 e = .supports ↔ e.scope check_8d757626c2e2_48.lead = .yes ∧
      e.subject check_8d757626c2e2_48.lead = .yes ∧ frameMatches check_8d757626c2e2_48 e = .yes ∧ e.excepted = .no ∧
      found check_8d757626c2e2_48 e true = true ∧ found check_8d757626c2e2_48 e false = false :=
  support_iff check_8d757626c2e2_48 e
example : tests check_8d757626c2e2_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十一条（节选）　开发、利用水资源，应当统筹安排，优先开发、利用地表水，合理开采地下水，鼓励开发、利用雨（雪）水、洪水资源、矿井水和再生水。
主语或事项与履行记录
-/
def check_0c97cf09bbbb_11 : Rule :=
  ⟨"开发、利用水资源，", .subject, "应当统筹安排，优先开发、利用地表水，合理开采地下水，鼓励开发、利用雨（雪）水、洪水资源、矿井水和再生水"⟩
theorem rule_0c97cf09bbbb_11 (e : Evidence) :
    review check_0c97cf09bbbb_11 e = .supports ↔ e.scope check_0c97cf09bbbb_11.lead = .yes ∧
      e.subject check_0c97cf09bbbb_11.lead = .yes ∧ frameMatches check_0c97cf09bbbb_11 e = .yes ∧ e.excepted = .no ∧
      found check_0c97cf09bbbb_11 e true = true ∧ found check_0c97cf09bbbb_11 e false = false :=
  support_iff check_0c97cf09bbbb_11 e
example : tests check_0c97cf09bbbb_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十九条（节选）　新建、改建、扩建城乡基础设施、居住小区等建设项目，应当同步规划建设雨（雪）水收集利用和污水处理回用设施，采取雨污分流、渗透路面、地表水径流控制和雨（雪）水综合利用等措施，提高水资源的综合利用效率。
主语或事项与履行记录
-/
def check_0c97cf09bbbb_19 : Rule :=
  ⟨"新建、改建、扩建城乡基础设施、居住小区等建设项目，", .subject, "应当同步规划建设雨（雪）水收集利用和污水处理回用设施，采取雨污分流、渗透路面、地表水径流控制和雨（雪）水综合利用等措施，提高水资源的综合利用效率"⟩
theorem rule_0c97cf09bbbb_19 (e : Evidence) :
    review check_0c97cf09bbbb_19 e = .supports ↔ e.scope check_0c97cf09bbbb_19.lead = .yes ∧
      e.subject check_0c97cf09bbbb_19.lead = .yes ∧ frameMatches check_0c97cf09bbbb_19 e = .yes ∧ e.excepted = .no ∧
      found check_0c97cf09bbbb_19 e true = true ∧ found check_0c97cf09bbbb_19 e false = false :=
  support_iff check_0c97cf09bbbb_19 e
example : tests check_0c97cf09bbbb_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三条（节选）　促进生态旅游高质量发展应当牢固树立和践行绿水青山就是金山银山的理念，坚持生态保护优先、绿色低碳循环发展，拓展国际视野、突出地域特色，科学合理利用、深化融合创新，提高发展质量、全民共建共享的原则，以生态塑造旅游品质、以旅游彰显生态价值，实现生态效益、社会效益和经济效益相统一。
主语或事项与履行记录
-/
def check_4c63a627c2ee_3 : Rule :=
  ⟨"促进生态旅游高质量发展", .subject, "应当牢固树立和践行绿水青山就是金山银山的理念，坚持生态保护优先、绿色低碳循环发展，拓展国际视野、突出地域特色，科学合理利用、深化融合创新，提高发展质量、全民共建共享的原则，以生态塑造旅游品质、以旅游彰显生态价值，实现生态效益、社会效益和经济效益相统一"⟩
theorem rule_4c63a627c2ee_3 (e : Evidence) :
    review check_4c63a627c2ee_3 e = .supports ↔ e.scope check_4c63a627c2ee_3.lead = .yes ∧
      e.subject check_4c63a627c2ee_3.lead = .yes ∧ frameMatches check_4c63a627c2ee_3 e = .yes ∧ e.excepted = .no ∧
      found check_4c63a627c2ee_3 e true = true ∧ found check_4c63a627c2ee_3 e false = false :=
  support_iff check_4c63a627c2ee_3 e
set_option maxRecDepth 4096 in
example : tests check_4c63a627c2ee_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十七条（节选）　州、县（市）人民政府、大柴旦行委文化和旅游主管部门应当增强旅游服务质量意识，加强旅游服务质量监管和提升工作，及时解决影响旅游服务质量的突出问题。
主语或事项与履行记录
-/
def check_4c63a627c2ee_17 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委文化和旅游主管部门", .subject, "应当增强旅游服务质量意识，加强旅游服务质量监管和提升工作，及时解决影响旅游服务质量的突出问题"⟩
theorem rule_4c63a627c2ee_17 (e : Evidence) :
    review check_4c63a627c2ee_17 e = .supports ↔ e.scope check_4c63a627c2ee_17.lead = .yes ∧
      e.subject check_4c63a627c2ee_17.lead = .yes ∧ frameMatches check_4c63a627c2ee_17 e = .yes ∧ e.excepted = .no ∧
      found check_4c63a627c2ee_17 e true = true ∧ found check_4c63a627c2ee_17 e false = false :=
  support_iff check_4c63a627c2ee_17 e
example : tests check_4c63a627c2ee_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十条（节选）　州、县（市）人民政府、大柴旦行委应当培育吃住行游购娱、商养学闲情奇旅游要素，提升景区、住宿、餐饮、交通、旅行社、娱乐购物等产品供给能力和服务水平，鼓励和支持发展夜间旅游经济。
主语或事项与履行记录
-/
def check_4c63a627c2ee_20 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委", .subject, "应当培育吃住行游购娱、商养学闲情奇旅游要素，提升景区、住宿、餐饮、交通、旅行社、娱乐购物等产品供给能力和服务水平，鼓励和支持发展夜间旅游经济"⟩
theorem rule_4c63a627c2ee_20 (e : Evidence) :
    review check_4c63a627c2ee_20 e = .supports ↔ e.scope check_4c63a627c2ee_20.lead = .yes ∧
      e.subject check_4c63a627c2ee_20.lead = .yes ∧ frameMatches check_4c63a627c2ee_20 e = .yes ∧ e.excepted = .no ∧
      found check_4c63a627c2ee_20 e true = true ∧ found check_4c63a627c2ee_20 e false = false :=
  support_iff check_4c63a627c2ee_20 e
example : tests check_4c63a627c2ee_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十一条（节选）　州、县（市）人民政府、大柴旦行委应当积极争取项目、资金，加大优势企业、龙头企业培育力度，鼓励和支持创办本地文化旅游企业，引进国际国内生态文化旅游品牌企业，保护各种所有制企业的产权和自主经营权，营造市场化、法治化、国际化的营商环境。
主语或事项与履行记录
-/
def check_4c63a627c2ee_21 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委", .subject, "应当积极争取项目、资金，加大优势企业、龙头企业培育力度，鼓励和支持创办本地文化旅游企业，引进国际国内生态文化旅游品牌企业，保护各种所有制企业的产权和自主经营权，营造市场化、法治化、国际化的营商环境"⟩
theorem rule_4c63a627c2ee_21 (e : Evidence) :
    review check_4c63a627c2ee_21 e = .supports ↔ e.scope check_4c63a627c2ee_21.lead = .yes ∧
      e.subject check_4c63a627c2ee_21.lead = .yes ∧ frameMatches check_4c63a627c2ee_21 e = .yes ∧ e.excepted = .no ∧
      found check_4c63a627c2ee_21 e true = true ∧ found check_4c63a627c2ee_21 e false = false :=
  support_iff check_4c63a627c2ee_21 e
example : tests check_4c63a627c2ee_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
