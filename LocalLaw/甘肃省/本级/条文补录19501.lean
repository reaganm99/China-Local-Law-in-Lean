import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十五条（节选）　听证会开始后,由工作人员宣布会场纪律，并由听证主持人介绍举行听证会的目的和听证问题，以及听证人、听证陈述人等有关情况。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a407cbedce81_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "听证会开始后" && !excepted && (stage == 3) then some "由工作人员宣布会场纪律，并由听证主持人介绍举行听证会的目的和听证问题，以及听证人、听证陈述人等有关情况" else none
theorem rule_a407cbedce81_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a407cbedce81_15 s c e stage).isSome = true ↔
    s = true ∧ c "听证会开始后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a407cbedce81_15, and_assoc, apply_ite Option.isSome]
example : check_a407cbedce81_15 true (fun _ => true) false 3 = some "由工作人员宣布会场纪律，并由听证主持人介绍举行听证会的目的和听证问题，以及听证人、听证陈述人等有关情况" := rfl
example : check_a407cbedce81_15 true (fun _ => false) false 3 = none := rfl
example : check_a407cbedce81_15 true (fun _ => true) true 3 = none := rfl
example : check_a407cbedce81_15 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十一条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟，经会议主持人许可，发言时间可以适当延长。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_12b985e4e692_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的" && !excepted && true then some "每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟，经会议主持人许可，发言时间可以适当延长" else none
theorem rule_12b985e4e692_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_12b985e4e692_61 s c e stage).isSome = true ↔
    s = true ∧ c "主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的" = true ∧ e = false := by
  simp [check_12b985e4e692_61, and_assoc, apply_ite Option.isSome]
example : check_12b985e4e692_61 true (fun _ => true) false 0 = some "每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟，经会议主持人许可，发言时间可以适当延长" := rfl
example : check_12b985e4e692_61 true (fun _ => false) false 0 = none := rfl
example : check_12b985e4e692_61 true (fun _ => true) true 0 = none := rfl
example : check_12b985e4e692_61 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十四条（节选）　研究开发机构、高等院校和科技中介服务机构利用财政资金支持形成的，不涉及国防、国家安全、国家利益、重大社会公共利益的科技成果的使用权、处置权和收益权，全部下放给项目承担单位。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b231509666f4_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "研究开发机构、高等院校和科技中介服务机构利用财政资金支持形成的" && !excepted && true then some "不涉及国防、国家安全、国家利益、重大社会公共利益的科技成果的使用权、处置权和收益权，全部下放给项目承担单位" else none
theorem rule_b231509666f4_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b231509666f4_24 s c e stage).isSome = true ↔
    s = true ∧ c "研究开发机构、高等院校和科技中介服务机构利用财政资金支持形成的" = true ∧ e = false := by
  simp [check_b231509666f4_24, and_assoc, apply_ite Option.isSome]
example : check_b231509666f4_24 true (fun _ => true) false 0 = some "不涉及国防、国家安全、国家利益、重大社会公共利益的科技成果的使用权、处置权和收益权，全部下放给项目承担单位" := rfl
example : check_b231509666f4_24 true (fun _ => false) false 0 = none := rfl
example : check_b231509666f4_24 true (fun _ => true) true 0 = none := rfl
example : check_b231509666f4_24 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第四十八条（节选）　养老服务机构符合现行政策规定条件的，享受减税降费相关优惠政策，用电、用水、用气、用热享受居民生活类价格政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cc23b9ca1c1b_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "养老服务机构符合现行政策规定条件的" && !excepted && true then some "享受减税降费相关优惠政策，用电、用水、用气、用热享受居民生活类价格政策" else none
theorem rule_cc23b9ca1c1b_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cc23b9ca1c1b_48 s c e stage).isSome = true ↔
    s = true ∧ c "养老服务机构符合现行政策规定条件的" = true ∧ e = false := by
  simp [check_cc23b9ca1c1b_48, and_assoc, apply_ite Option.isSome]
example : check_cc23b9ca1c1b_48 true (fun _ => true) false 0 = some "享受减税降费相关优惠政策，用电、用水、用气、用热享受居民生活类价格政策" := rfl
example : check_cc23b9ca1c1b_48 true (fun _ => false) false 0 = none := rfl
example : check_cc23b9ca1c1b_48 true (fun _ => true) true 0 = none := rfl
example : check_cc23b9ca1c1b_48 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十七条（节选）　备案审查工作机构可以采取走出去、请进来等方式，每年定期或者不定期组织力量分片区、分行业，通过实地调研、现场审查指导、集中研究讨论等开展规范性文件巡回指导审查工作，对发现违反本条例第二十三条规定的，提出指导性意见，推动基层备案审查工作提质增效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d8449a05defa_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "备案审查工作机构可以采取走出去、请进来等方式，每年定期或者不定期组织力量分片区、分行业，通过实地调研、现场审查指导、集中研究讨论等开展规范性文件巡回指导审查工作，对发现违反本条例第二十三条规定的" && !excepted && true then some "提出指导性意见，推动基层备案审查工作提质增效" else none
theorem rule_d8449a05defa_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d8449a05defa_47 s c e stage).isSome = true ↔
    s = true ∧ c "备案审查工作机构可以采取走出去、请进来等方式，每年定期或者不定期组织力量分片区、分行业，通过实地调研、现场审查指导、集中研究讨论等开展规范性文件巡回指导审查工作，对发现违反本条例第二十三条规定的" = true ∧ e = false := by
  simp [check_d8449a05defa_47, and_assoc, apply_ite Option.isSome]
example : check_d8449a05defa_47 true (fun _ => true) false 0 = some "提出指导性意见，推动基层备案审查工作提质增效" := rfl
example : check_d8449a05defa_47 true (fun _ => false) false 0 = none := rfl
example : check_d8449a05defa_47 true (fun _ => true) true 0 = none := rfl
example : check_d8449a05defa_47 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十二条（节选）　每年十一月底前，常务委员会主任会议听取常务委员会法制工作机构关于立法规划调整和下一年度立法计划征集、编制情况的汇报。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_32091514bb1a_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "每年十一月底前" && !excepted && (stage == 1) then some "常务委员会主任会议听取常务委员会法制工作机构关于立法规划调整和下一年度立法计划征集、编制情况的汇报" else none
theorem rule_32091514bb1a_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_32091514bb1a_22 s c e stage).isSome = true ↔
    s = true ∧ c "每年十一月底前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_32091514bb1a_22, and_assoc, apply_ite Option.isSome]
example : check_32091514bb1a_22 true (fun _ => true) false 1 = some "常务委员会主任会议听取常务委员会法制工作机构关于立法规划调整和下一年度立法计划征集、编制情况的汇报" := rfl
example : check_32091514bb1a_22 true (fun _ => false) false 1 = none := rfl
example : check_32091514bb1a_22 true (fun _ => true) true 1 = none := rfl
example : check_32091514bb1a_22 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十六条（节选）　报请批准的地方性法规、自治条例和单行条例，在交付省人民代表大会常务委员会表决前，报请机关要求撤回的，经常务委员会主任会议同意，并向常务委员会会议报告后，审查即行终止。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_32091514bb1a_76 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "报请批准的地方性法规、自治条例和单行条例，在交付省人民代表大会常务委员会表决前，报请机关要求撤回的，经常务委员会主任会议同意，并向常务委员会会议报告后" && !excepted && (stage == 3) then some "审查即行终止" else none
theorem rule_32091514bb1a_76 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_32091514bb1a_76 s c e stage).isSome = true ↔
    s = true ∧ c "报请批准的地方性法规、自治条例和单行条例，在交付省人民代表大会常务委员会表决前，报请机关要求撤回的，经常务委员会主任会议同意，并向常务委员会会议报告后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_32091514bb1a_76, and_assoc, apply_ite Option.isSome]
example : check_32091514bb1a_76 true (fun _ => true) false 3 = some "审查即行终止" := rfl
example : check_32091514bb1a_76 true (fun _ => false) false 3 = none := rfl
example : check_32091514bb1a_76 true (fun _ => true) true 3 = none := rfl
example : check_32091514bb1a_76 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十八条（节选）　对选民登记后迁出原选区的，列入新迁入的选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c41837ddbaee_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民登记后迁出原选区的" && !excepted && true then some "列入新迁入的选区的选民名单" else none
theorem rule_c41837ddbaee_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c41837ddbaee_28 s c e stage).isSome = true ↔
    s = true ∧ c "对选民登记后迁出原选区的" = true ∧ e = false := by
  simp [check_c41837ddbaee_28, and_assoc, apply_ite Option.isSome]
example : check_c41837ddbaee_28 true (fun _ => true) false 0 = some "列入新迁入的选区的选民名单" := rfl
example : check_c41837ddbaee_28 true (fun _ => false) false 0 = none := rfl
example : check_c41837ddbaee_28 true (fun _ => true) true 0 = none := rfl
example : check_c41837ddbaee_28 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十四条（节选）　选民直接选举人民代表大会代表和县级以上地方各级人民代表大会选举上一级人民代表大会代表，当选代表人数少于应选代表名额，不足的名额在另行选举时，仍需实行差额选举。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c41837ddbaee_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "选民直接选举人民代表大会代表和县级以上地方各级人民代表大会选举上一级人民代表大会代表，当选代表人数少于应选代表名额，不足的名额在另行选举时" && !excepted && (stage == 2) then some "仍需实行差额选举" else none
theorem rule_c41837ddbaee_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c41837ddbaee_44 s c e stage).isSome = true ↔
    s = true ∧ c "选民直接选举人民代表大会代表和县级以上地方各级人民代表大会选举上一级人民代表大会代表，当选代表人数少于应选代表名额，不足的名额在另行选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_c41837ddbaee_44, and_assoc, apply_ite Option.isSome]
example : check_c41837ddbaee_44 true (fun _ => true) false 2 = some "仍需实行差额选举" := rfl
example : check_c41837ddbaee_44 true (fun _ => false) false 2 = none := rfl
example : check_c41837ddbaee_44 true (fun _ => true) true 2 = none := rfl
example : check_c41837ddbaee_44 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十一条（节选）　省、设区的市、自治州人民代表大会常务委员会对于必须经过罢免程序撤销代表资格的，不能因该代表提出辞职而停止罢免。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c41837ddbaee_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省、设区的市、自治州人民代表大会常务委员会对于必须经过罢免程序撤销代表资格的" && !excepted && true then some "不能因该代表提出辞职而停止罢免" else none
theorem rule_c41837ddbaee_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c41837ddbaee_51 s c e stage).isSome = true ↔
    s = true ∧ c "省、设区的市、自治州人民代表大会常务委员会对于必须经过罢免程序撤销代表资格的" = true ∧ e = false := by
  simp [check_c41837ddbaee_51, and_assoc, apply_ite Option.isSome]
example : check_c41837ddbaee_51 true (fun _ => true) false 0 = some "不能因该代表提出辞职而停止罢免" := rfl
example : check_c41837ddbaee_51 true (fun _ => false) false 0 = none := rfl
example : check_c41837ddbaee_51 true (fun _ => true) true 0 = none := rfl
example : check_c41837ddbaee_51 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十五条（节选）　专项工作报告不能按照规定如期送交的，报告机关应当说明原因，由主任会议决定不列入当次常务委员会会议议程，可以根据情况列入下一次或者以后的常务委员会会议议程。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e774851a4655_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专项工作报告不能按照规定如期送交的" && !excepted && true then some "报告机关应当说明原因，由主任会议决定不列入当次常务委员会会议议程，可以根据情况列入下一次或者以后的常务委员会会议议程" else none
theorem rule_e774851a4655_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e774851a4655_15 s c e stage).isSome = true ↔
    s = true ∧ c "专项工作报告不能按照规定如期送交的" = true ∧ e = false := by
  simp [check_e774851a4655_15, and_assoc, apply_ite Option.isSome]
example : check_e774851a4655_15 true (fun _ => true) false 0 = some "报告机关应当说明原因，由主任会议决定不列入当次常务委员会会议议程，可以根据情况列入下一次或者以后的常务委员会会议议程" := rfl
example : check_e774851a4655_15 true (fun _ => false) false 0 = none := rfl
example : check_e774851a4655_15 true (fun _ => true) true 0 = none := rfl
example : check_e774851a4655_15 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第八条（节选）　基层工会组织具备法人条件的，依法取得社会团体法人资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_78619d819541_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备法人条件的" && !excepted && true then some "依法取得社会团体法人资格" else none
theorem rule_78619d819541_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_78619d819541_8 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备法人条件的" = true ∧ e = false := by
  simp [check_78619d819541_8, and_assoc, apply_ite Option.isSome]
example : check_78619d819541_8 true (fun _ => true) false 0 = some "依法取得社会团体法人资格" := rfl
example : check_78619d819541_8 true (fun _ => false) false 0 = none := rfl
example : check_78619d819541_8 true (fun _ => true) true 0 = none := rfl
example : check_78619d819541_8 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十六条（节选）　工程项目因故中止施工的，住房和城乡建设主管部门或者建设工程质量安全监督机构对工程项目中止监督，建设单位负责中止期间的监督管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_40eb5e28222a_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "工程项目因故中止施工的" && !excepted && true then some "住房和城乡建设主管部门或者建设工程质量安全监督机构对工程项目中止监督，建设单位负责中止期间的监督管理" else none
theorem rule_40eb5e28222a_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_40eb5e28222a_46 s c e stage).isSome = true ↔
    s = true ∧ c "工程项目因故中止施工的" = true ∧ e = false := by
  simp [check_40eb5e28222a_46, and_assoc, apply_ite Option.isSome]
example : check_40eb5e28222a_46 true (fun _ => true) false 0 = some "住房和城乡建设主管部门或者建设工程质量安全监督机构对工程项目中止监督，建设单位负责中止期间的监督管理" := rfl
example : check_40eb5e28222a_46 true (fun _ => false) false 0 = none := rfl
example : check_40eb5e28222a_46 true (fun _ => true) true 0 = none := rfl
example : check_40eb5e28222a_46 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十一条（节选）　解除强制隔离戒毒的，强制隔离戒毒场所应当在解除强制隔离戒毒三日前通知强制隔离戒毒决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、其户籍所在地或者现居住地公安派出所将其领回。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1856cfe5cbc9_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "解除强制隔离戒毒的" && !excepted && true then some "强制隔离戒毒场所应当在解除强制隔离戒毒三日前通知强制隔离戒毒决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、其户籍所在地或者现居住地公安派出所将其领回" else none
theorem rule_1856cfe5cbc9_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1856cfe5cbc9_41 s c e stage).isSome = true ↔
    s = true ∧ c "解除强制隔离戒毒的" = true ∧ e = false := by
  simp [check_1856cfe5cbc9_41, and_assoc, apply_ite Option.isSome]
example : check_1856cfe5cbc9_41 true (fun _ => true) false 0 = some "强制隔离戒毒场所应当在解除强制隔离戒毒三日前通知强制隔离戒毒决定机关，出具解除强制隔离戒毒证明书送达戒毒人员本人，并通知其家属、所在单位、其户籍所在地或者现居住地公安派出所将其领回" := rfl
example : check_1856cfe5cbc9_41 true (fun _ => false) false 0 = none := rfl
example : check_1856cfe5cbc9_41 true (fun _ => true) true 0 = none := rfl
example : check_1856cfe5cbc9_41 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十七条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车时，在城市道路上应当提前三十米、公路上应当提前一百米开启转向灯，不得急停猛拐。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_00d78b626194_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "机动车转弯、变更车道、超车、掉头、靠路边停车时" && !excepted && (stage == 2) then some "在城市道路上应当提前三十米、公路上应当提前一百米开启转向灯，不得急停猛拐" else none
theorem rule_00d78b626194_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_00d78b626194_57 s c e stage).isSome = true ↔
    s = true ∧ c "机动车转弯、变更车道、超车、掉头、靠路边停车时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_00d78b626194_57, and_assoc, apply_ite Option.isSome]
example : check_00d78b626194_57 true (fun _ => true) false 2 = some "在城市道路上应当提前三十米、公路上应当提前一百米开启转向灯，不得急停猛拐" := rfl
example : check_00d78b626194_57 true (fun _ => false) false 2 = none := rfl
example : check_00d78b626194_57 true (fun _ => true) true 2 = none := rfl
example : check_00d78b626194_57 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十四条（节选）　城市道路划设公交专用车道的，在规定时间内，只允许公共汽车通行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_00d78b626194_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城市道路划设公交专用车道的" && !excepted && true then some "在规定时间内，只允许公共汽车通行" else none
theorem rule_00d78b626194_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_00d78b626194_64 s c e stage).isSome = true ↔
    s = true ∧ c "城市道路划设公交专用车道的" = true ∧ e = false := by
  simp [check_00d78b626194_64, and_assoc, apply_ite Option.isSome]
example : check_00d78b626194_64 true (fun _ => true) false 0 = some "在规定时间内，只允许公共汽车通行" := rfl
example : check_00d78b626194_64 true (fun _ => false) false 0 = none := rfl
example : check_00d78b626194_64 true (fun _ => true) true 0 = none := rfl
example : check_00d78b626194_64 false (fun _ => true) false 1 = none := rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十二条（节选）　寄件人交寄邮件、快件和邮政企业、快递企业收寄邮件、快件时，应当遵守国家关于禁止寄递或者限制寄递物品的规定。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8bdce6e75612_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "寄件人交寄邮件、快件和邮政企业、快递企业收寄邮件、快件时" && !excepted && (stage == 2) then some "应当遵守国家关于禁止寄递或者限制寄递物品的规定" else none
theorem rule_8bdce6e75612_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8bdce6e75612_42 s c e stage).isSome = true ↔
    s = true ∧ c "寄件人交寄邮件、快件和邮政企业、快递企业收寄邮件、快件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8bdce6e75612_42, and_assoc, apply_ite Option.isSome]
example : check_8bdce6e75612_42 true (fun _ => true) false 2 = some "应当遵守国家关于禁止寄递或者限制寄递物品的规定" := rfl
example : check_8bdce6e75612_42 true (fun _ => false) false 2 = none := rfl
example : check_8bdce6e75612_42 true (fun _ => true) true 2 = none := rfl
example : check_8bdce6e75612_42 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二十一条（节选）　地震观测环境保护范围内的新建、扩建、改建建设工程，自然资源主管部门应当在依法批准土地使用权、核发选址意见书或者规划许可证前，征求地震工作主管部门的意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6f8d478bc6cb_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "地震观测环境保护范围内的新建、扩建、改建建设工程，自然资源主管部门应当在依法批准土地使用权、核发选址意见书或者规划许可证前" && !excepted && (stage == 1) then some "征求地震工作主管部门的意见" else none
theorem rule_6f8d478bc6cb_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6f8d478bc6cb_21 s c e stage).isSome = true ↔
    s = true ∧ c "地震观测环境保护范围内的新建、扩建、改建建设工程，自然资源主管部门应当在依法批准土地使用权、核发选址意见书或者规划许可证前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_6f8d478bc6cb_21, and_assoc, apply_ite Option.isSome]
example : check_6f8d478bc6cb_21 true (fun _ => true) false 1 = some "征求地震工作主管部门的意见" := rfl
example : check_6f8d478bc6cb_21 true (fun _ => false) false 1 = none := rfl
example : check_6f8d478bc6cb_21 true (fun _ => true) true 1 = none := rfl
example : check_6f8d478bc6cb_21 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十四条（节选）　工资专项集体合同期限一般为一年，期满两个月前，双方依照本条例规定的程序续订或者重新订立。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b260650b176f_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "工资专项集体合同期限一般为一年，期满两个月前" && !excepted && (stage == 1) then some "双方依照本条例规定的程序续订或者重新订立" else none
theorem rule_b260650b176f_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b260650b176f_44 s c e stage).isSome = true ↔
    s = true ∧ c "工资专项集体合同期限一般为一年，期满两个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_b260650b176f_44, and_assoc, apply_ite Option.isSome]
example : check_b260650b176f_44 true (fun _ => true) false 1 = some "双方依照本条例规定的程序续订或者重新订立" := rfl
example : check_b260650b176f_44 true (fun _ => false) false 1 = none := rfl
example : check_b260650b176f_44 true (fun _ => true) true 1 = none := rfl
example : check_b260650b176f_44 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第二十三条（节选）　非物质文化遗产代表性项目因客观环境改变，不再呈现活态文化特性而自然消亡的，经县级以上人民政府文化和旅游主管部门组织专家评估调查核实后，报请本级人民政府批准退出名录，并向社会公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3ff8b573fae6_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "非物质文化遗产代表性项目因客观环境改变，不再呈现活态文化特性而自然消亡的，经县级以上人民政府文化和旅游主管部门组织专家评估调查核实后" && !excepted && (stage == 3) then some "报请本级人民政府批准退出名录，并向社会公布" else none
theorem rule_3ff8b573fae6_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3ff8b573fae6_23 s c e stage).isSome = true ↔
    s = true ∧ c "非物质文化遗产代表性项目因客观环境改变，不再呈现活态文化特性而自然消亡的，经县级以上人民政府文化和旅游主管部门组织专家评估调查核实后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_3ff8b573fae6_23, and_assoc, apply_ite Option.isSome]
example : check_3ff8b573fae6_23 true (fun _ => true) false 3 = some "报请本级人民政府批准退出名录，并向社会公布" := rfl
example : check_3ff8b573fae6_23 true (fun _ => false) false 3 = none := rfl
example : check_3ff8b573fae6_23 true (fun _ => true) true 3 = none := rfl
example : check_3ff8b573fae6_23 true (fun _ => true) false 0 = none := rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门在高标准农田建设前，应当查清土地权属现状，涉及土地权属调整的，应当充分尊重权利人意愿，在高标准农田建成后，依法进行土地确权，办理土地变更登记手续，发放土地权利证书，及时更新地籍档案资料。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_49d6357abb60_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府及其有关部门在高标准农田建设前，应当查清土地权属现状，涉及土地权属调整的，应当充分尊重权利人意愿，在高标准农田建成后" && !excepted && (stage == 3) then some "依法进行土地确权，办理土地变更登记手续，发放土地权利证书，及时更新地籍档案资料" else none
theorem rule_49d6357abb60_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_49d6357abb60_27 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府及其有关部门在高标准农田建设前，应当查清土地权属现状，涉及土地权属调整的，应当充分尊重权利人意愿，在高标准农田建成后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_49d6357abb60_27, and_assoc, apply_ite Option.isSome]
example : check_49d6357abb60_27 true (fun _ => true) false 3 = some "依法进行土地确权，办理土地变更登记手续，发放土地权利证书，及时更新地籍档案资料" := rfl
example : check_49d6357abb60_27 true (fun _ => false) false 3 = none := rfl
example : check_49d6357abb60_27 true (fun _ => true) true 3 = none := rfl
example : check_49d6357abb60_27 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
