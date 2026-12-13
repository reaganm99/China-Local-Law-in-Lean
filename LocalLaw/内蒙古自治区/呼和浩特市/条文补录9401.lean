import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十七条（节选）　砍伐除第二十八条规定以外的树木达二十株以上的，按照本条例第二十五条的规定履行审批手续。
按明文援引核对办理
-/
def check_e4c762e9c138_27 : Rule :=
  ⟨"砍伐除第二十八条规定以外的树木达二十株以上的，", "按照", "本条例第二十五条的规定", "履行审批手续", .direct⟩
theorem rule_e4c762e9c138_27 (e : Evidence) :
    review check_e4c762e9c138_27 e = success check_e4c762e9c138_27.mode ↔
    e.scope check_e4c762e9c138_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e4c762e9c138_27.authority = .yes ∧ e.version check_e4c762e9c138_27.authority = .yes ∧
    route check_e4c762e9c138_27 e = .yes ∧ e.performed check_e4c762e9c138_27.act = .yes ∧
    e.conformity check_e4c762e9c138_27.authority check_e4c762e9c138_27.act = .yes :=
  success_iff check_e4c762e9c138_27 e
example : tests check_e4c762e9c138_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十七条（节选）　市、旗县区人民政府人力资源和社会保障行政部门会同教育等部门构建覆盖不同创业群体、不同创业阶段的创业培训体系，对创业者开展创业培训，按照规定给予培训补贴。
按明文援引核对办理
-/
def check_b867e2a67988_17 : Rule :=
  ⟨"市、旗县区人民政府人力资源和社会保障行政部门会同教育等部门构建覆盖不同创业群体、不同创业阶段的创业培训体系，对创业者开展创业培训，", "按照", "规定", "给予培训补贴", .direct⟩
theorem rule_b867e2a67988_17 (e : Evidence) :
    review check_b867e2a67988_17 e = success check_b867e2a67988_17.mode ↔
    e.scope check_b867e2a67988_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b867e2a67988_17.authority = .yes ∧ e.version check_b867e2a67988_17.authority = .yes ∧
    route check_b867e2a67988_17 e = .yes ∧ e.performed check_b867e2a67988_17.act = .yes ∧
    e.conformity check_b867e2a67988_17.authority check_b867e2a67988_17.act = .yes :=
  success_iff check_b867e2a67988_17 e
example : tests check_b867e2a67988_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十八条（节选）　市、旗县区人民政府建立创业担保贷款担保基金，健全政府性融资担保机构运营管理担保基金和创业担保贷款风险补偿机制，为创业者和小微企业提供创业担保贷款，按照规定给予贷款贴息。
按明文援引核对办理
-/
def check_b867e2a67988_18 : Rule :=
  ⟨"市、旗县区人民政府建立创业担保贷款担保基金，健全政府性融资担保机构运营管理担保基金和创业担保贷款风险补偿机制，为创业者和小微企业提供创业担保贷款，", "按照", "规定", "给予贷款贴息", .direct⟩
theorem rule_b867e2a67988_18 (e : Evidence) :
    review check_b867e2a67988_18 e = success check_b867e2a67988_18.mode ↔
    e.scope check_b867e2a67988_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b867e2a67988_18.authority = .yes ∧ e.version check_b867e2a67988_18.authority = .yes ∧
    route check_b867e2a67988_18 e = .yes ∧ e.performed check_b867e2a67988_18.act = .yes ∧
    e.conformity check_b867e2a67988_18.authority check_b867e2a67988_18.act = .yes :=
  success_iff check_b867e2a67988_18 e
example : tests check_b867e2a67988_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十四条（节选）　市、旗县区精神文明建设委员会及其工作机构组织开展文明城市、文明村镇、文明社区、文明单位、文明家庭、文明校园等群众性精神文明创建活动，对表现突出、成效显著的按照有关规定予以表彰、奖励。
按明文援引核对办理
-/
def check_693b3424b1c4_24 : Rule :=
  ⟨"市、旗县区精神文明建设委员会及其工作机构组织开展文明城市、文明村镇、文明社区、文明单位、文明家庭、文明校园等群众性精神文明创建活动，对表现突出、成效显著的", "按照", "有关规定", "予以表彰、奖励", .direct⟩
theorem rule_693b3424b1c4_24 (e : Evidence) :
    review check_693b3424b1c4_24 e = success check_693b3424b1c4_24.mode ↔
    e.scope check_693b3424b1c4_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_693b3424b1c4_24.authority = .yes ∧ e.version check_693b3424b1c4_24.authority = .yes ∧
    route check_693b3424b1c4_24 e = .yes ∧ e.performed check_693b3424b1c4_24.act = .yes ∧
    e.conformity check_693b3424b1c4_24.authority check_693b3424b1c4_24.act = .yes :=
  success_iff check_693b3424b1c4_24 e
example : tests check_693b3424b1c4_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第八条（节选）　对村庄、集镇的性质、规模、发展方向和总体布局规划作重大变更的，依照本条例第七条规定办理。
按明文援引核对办理
-/
def check_5da3b8f500b4_8 : Rule :=
  ⟨"对村庄、集镇的性质、规模、发展方向和总体布局规划作重大变更的，", "依照", "本条例第七条规定", "办理", .direct⟩
theorem rule_5da3b8f500b4_8 (e : Evidence) :
    review check_5da3b8f500b4_8 e = success check_5da3b8f500b4_8.mode ↔
    e.scope check_5da3b8f500b4_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5da3b8f500b4_8.authority = .yes ∧ e.version check_5da3b8f500b4_8.authority = .yes ∧
    route check_5da3b8f500b4_8 e = .yes ∧ e.performed check_5da3b8f500b4_8.act = .yes ∧
    e.conformity check_5da3b8f500b4_8.authority check_5da3b8f500b4_8.act = .yes :=
  success_iff check_5da3b8f500b4_8 e
example : tests check_5da3b8f500b4_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十二条（节选）　外国人，香港、澳门特别行政区居民，台湾同胞和华侨在本市死亡的，其遗体处理按照国家有关规定办理。
按明文援引核对办理
-/
def check_8804e5c6d0ff_12 : Rule :=
  ⟨"外国人，香港、澳门特别行政区居民，台湾同胞和华侨在本市死亡的，其遗体处理", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_8804e5c6d0ff_12 (e : Evidence) :
    review check_8804e5c6d0ff_12 e = success check_8804e5c6d0ff_12.mode ↔
    e.scope check_8804e5c6d0ff_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8804e5c6d0ff_12.authority = .yes ∧ e.version check_8804e5c6d0ff_12.authority = .yes ∧
    route check_8804e5c6d0ff_12 e = .yes ∧ e.performed check_8804e5c6d0ff_12.act = .yes ∧
    e.conformity check_8804e5c6d0ff_12.authority check_8804e5c6d0ff_12.act = .yes :=
  success_iff check_8804e5c6d0ff_12 e
example : tests check_8804e5c6d0ff_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十二条（节选）　对社会治理工作成绩突出的组织和个人，由有关部门按照规定给予表彰和奖励。
按明文援引核对办理
-/
def check_926fa9078f70_12 : Rule :=
  ⟨"对社会治理工作成绩突出的组织和个人，由有关部门", "按照", "规定", "给予表彰和奖励", .direct⟩
theorem rule_926fa9078f70_12 (e : Evidence) :
    review check_926fa9078f70_12 e = success check_926fa9078f70_12.mode ↔
    e.scope check_926fa9078f70_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_926fa9078f70_12.authority = .yes ∧ e.version check_926fa9078f70_12.authority = .yes ∧
    route check_926fa9078f70_12 e = .yes ∧ e.performed check_926fa9078f70_12.act = .yes ∧
    e.conformity check_926fa9078f70_12.authority check_926fa9078f70_12.act = .yes :=
  success_iff check_926fa9078f70_12 e
example : tests check_926fa9078f70_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
