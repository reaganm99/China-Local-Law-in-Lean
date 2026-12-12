import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十二条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定法规的建议。
主体许可行为
-/
def check_e2c60e2ae236_12 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定法规的建议"⟩
theorem rule_e2c60e2ae236_12 (x : Request) :
    basis check_e2c60e2ae236_12 x = .allowed ↔ established check_e2c60e2ae236_12 x :=
  basis_iff check_e2c60e2ae236_12 x
example : tests check_e2c60e2ae236_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十五条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_e2c60e2ae236_35 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_e2c60e2ae236_35 (x : Request) :
    basis check_e2c60e2ae236_35 x = .allowed ↔ established check_e2c60e2ae236_35 x :=
  basis_iff check_e2c60e2ae236_35 x
example : tests check_e2c60e2ae236_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十五条（节选）　捐资保护、认养古桂花树的单位和个人可以在古桂花树保护牌中享有一定期限的署名权。
主体许可行为
-/
def check_1d395759dc42_15 : Rule := ⟨.may, none, some "捐资保护、认养古桂花树的单位和个人", "在古桂花树保护牌中享有一定期限的署名权"⟩
theorem rule_1d395759dc42_15 (x : Request) :
    basis check_1d395759dc42_15 x = .allowed ↔ established check_1d395759dc42_15 x :=
  basis_iff check_1d395759dc42_15 x
example : tests check_1d395759dc42_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第十一条（节选）　市、县（市、区）人民政府对在古民居保护工作中做出显著成绩的单位和个人可以给予表彰和奖励。
主体许可行为
-/
def check_d2cb3a6c9dc7_11 : Rule := ⟨.may, none, some "市、县（市、区）人民政府对在古民居保护工作中做出显著成绩的单位和个人", "给予表彰和奖励"⟩
theorem rule_d2cb3a6c9dc7_11 (x : Request) :
    basis check_d2cb3a6c9dc7_11 x = .allowed ↔ established check_d2cb3a6c9dc7_11 x :=
  basis_iff check_d2cb3a6c9dc7_11 x
example : tests check_d2cb3a6c9dc7_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十一条（节选）　农村集体经济组织可以通过合作入股、宅基地置换等方式对古民居进行保护和利用。
主体许可行为
-/
def check_d2cb3a6c9dc7_31 : Rule := ⟨.may, none, some "农村集体经济组织", "通过合作入股、宅基地置换等方式对古民居进行保护和利用"⟩
theorem rule_d2cb3a6c9dc7_31 (x : Request) :
    basis check_d2cb3a6c9dc7_31 x = .allowed ↔ established check_d2cb3a6c9dc7_31 x :=
  basis_iff check_d2cb3a6c9dc7_31 x
example : tests check_d2cb3a6c9dc7_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十八条（节选）　市、县（市、区）人民政府可以给予贷款贴息。
主体许可行为
-/
def check_d2cb3a6c9dc7_38 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "给予贷款贴息"⟩
theorem rule_d2cb3a6c9dc7_38 (x : Request) :
    basis check_d2cb3a6c9dc7_38 x = .allowed ↔ established check_d2cb3a6c9dc7_38 x :=
  basis_iff check_d2cb3a6c9dc7_38 x
example : tests check_d2cb3a6c9dc7_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第九条（节选）　任何单位和个人有权制止和举报侵占、破坏山体的行为。
主体权利行使
-/
def check_a8a6ce332521_9 : Rule := ⟨.right, none, some "任何单位和个人", "制止和举报侵占、破坏山体的行为"⟩
theorem rule_a8a6ce332521_9 (x : Request) :
    basis check_a8a6ce332521_9 x = .entitled ↔ established check_a8a6ce332521_9 x :=
  basis_iff check_a8a6ce332521_9 x
example : tests check_a8a6ce332521_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十四条（节选）　违法行为人拒不配合的，行政执法部门可以依法通知公安机关予以协助。
条件许可行为
-/
def check_fadb820f5d6d_44 : Rule := ⟨.may, some "违法行为人拒不配合的", some "行政执法部门", "依法通知公安机关予以协助"⟩
theorem rule_fadb820f5d6d_44 (x : Request) :
    basis check_fadb820f5d6d_44 x = .allowed ↔ established check_fadb820f5d6d_44 x :=
  basis_iff check_fadb820f5d6d_44 x
example : tests check_fadb820f5d6d_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十八条（节选）　有关单位不履行或者不正确履行文明行为促进工作职责的，市、县（市、区）精神文明建设指导机构可以采取约谈、责令改正、通报批评、取消参加精神文明创建相关评选活动资格或者建议监察机关追责问责等方式督促其履行职责。
条件许可行为
-/
def check_fadb820f5d6d_48 : Rule := ⟨.may, some "有关单位不履行或者不正确履行文明行为促进工作职责的", some "市、县（市、区）精神文明建设指导机构", "采取约谈、责令改正、通报批评、取消参加精神文明创建相关评选活动资格或者建议监察机关追责问责等方式督促其履行职责"⟩
theorem rule_fadb820f5d6d_48 (x : Request) :
    basis check_fadb820f5d6d_48 x = .allowed ↔ established check_fadb820f5d6d_48 x :=
  basis_iff check_fadb820f5d6d_48 x
example : tests check_fadb820f5d6d_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
