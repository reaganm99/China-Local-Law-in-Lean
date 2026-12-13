import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十六条（节选）　约定专利申请权归属的合同、专利申请权转让合同、专利权转让合同、专利权质押合同、专利实施许可合同，其签订地或者履行地在本市的，自合同订立之日起３０日内，到市管理专利工作的部门备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fdfd0380d46d_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "约定专利申请权归属的合同、专利申请权转让合同、专利权转让合同、专利权质押合同、专利实施许可合同，其签订地或者履行地在本市的" && !excepted && true then some "自合同订立之日起３０日内，到市管理专利工作的部门备案" else none
theorem rule_fdfd0380d46d_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fdfd0380d46d_16 s c e stage).isSome = true ↔
    s = true ∧ c "约定专利申请权归属的合同、专利申请权转让合同、专利权转让合同、专利权质押合同、专利实施许可合同，其签订地或者履行地在本市的" = true ∧ e = false := by
  simp [check_fdfd0380d46d_16, and_assoc, apply_ite Option.isSome]
example : check_fdfd0380d46d_16 true (fun _ => true) false 0 = some "自合同订立之日起３０日内，到市管理专利工作的部门备案" := rfl
example : check_fdfd0380d46d_16 true (fun _ => false) false 0 = none := rfl
example : check_fdfd0380d46d_16 true (fun _ => true) true 0 = none := rfl
example : check_fdfd0380d46d_16 false (fun _ => true) false 1 = none := rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十九条（节选）　市人民代表大会常务委员会对提出议案、建议和办理议案、建议作出显著成绩的，予以表彰。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_17f5b6d06518_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会常务委员会对提出议案、建议和办理议案、建议作出显著成绩的" && !excepted && true then some "予以表彰" else none
theorem rule_17f5b6d06518_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_17f5b6d06518_39 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会常务委员会对提出议案、建议和办理议案、建议作出显著成绩的" = true ∧ e = false := by
  simp [check_17f5b6d06518_39, and_assoc, apply_ite Option.isSome]
example : check_17f5b6d06518_39 true (fun _ => true) false 0 = some "予以表彰" := rfl
example : check_17f5b6d06518_39 true (fun _ => false) false 0 = none := rfl
example : check_17f5b6d06518_39 true (fun _ => true) true 0 = none := rfl
example : check_17f5b6d06518_39 false (fun _ => true) false 1 = none := rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十条（节选）　企业、事业单位进行技术转让，或者在技术转让过程中发生的与技术转让有关的技术咨询、技术服务、技术培训所得，年净收入在30万元以下的，暂免征企业所得税。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ce65f8a77d3f_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业、事业单位进行技术转让，或者在技术转让过程中发生的与技术转让有关的技术咨询、技术服务、技术培训所得，年净收入在30万元以下的" && !excepted && true then some "暂免征企业所得税" else none
theorem rule_ce65f8a77d3f_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ce65f8a77d3f_20 s c e stage).isSome = true ↔
    s = true ∧ c "企业、事业单位进行技术转让，或者在技术转让过程中发生的与技术转让有关的技术咨询、技术服务、技术培训所得，年净收入在30万元以下的" = true ∧ e = false := by
  simp [check_ce65f8a77d3f_20, and_assoc, apply_ite Option.isSome]
example : check_ce65f8a77d3f_20 true (fun _ => true) false 0 = some "暂免征企业所得税" := rfl
example : check_ce65f8a77d3f_20 true (fun _ => false) false 0 = none := rfl
example : check_ce65f8a77d3f_20 true (fun _ => true) true 0 = none := rfl
example : check_ce65f8a77d3f_20 false (fun _ => true) false 1 = none := rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十二条（节选）　属市人民政府为促进科技成果转化而资助的应用性研究项目，其项目完成后一年内未组织实施转化的，暂停政府资助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ce65f8a77d3f_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "属市人民政府为促进科技成果转化而资助的应用性研究项目，其项目完成后一年内未组织实施转化的" && !excepted && true then some "暂停政府资助" else none
theorem rule_ce65f8a77d3f_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ce65f8a77d3f_22 s c e stage).isSome = true ↔
    s = true ∧ c "属市人民政府为促进科技成果转化而资助的应用性研究项目，其项目完成后一年内未组织实施转化的" = true ∧ e = false := by
  simp [check_ce65f8a77d3f_22, and_assoc, apply_ite Option.isSome]
example : check_ce65f8a77d3f_22 true (fun _ => true) false 0 = some "暂停政府资助" := rfl
example : check_ce65f8a77d3f_22 true (fun _ => false) false 0 = none := rfl
example : check_ce65f8a77d3f_22 true (fun _ => true) true 0 = none := rfl
example : check_ce65f8a77d3f_22 false (fun _ => true) false 1 = none := rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第五十一条（节选）　当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的，纠纷化解组织依法予以处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a15f76180be2_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的" && !excepted && true then some "纠纷化解组织依法予以处理" else none
theorem rule_a15f76180be2_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a15f76180be2_51 s c e stage).isSome = true ↔
    s = true ∧ c "当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的" = true ∧ e = false := by
  simp [check_a15f76180be2_51, and_assoc, apply_ite Option.isSome]
example : check_a15f76180be2_51 true (fun _ => true) false 0 = some "纠纷化解组织依法予以处理" := rfl
example : check_a15f76180be2_51 true (fun _ => false) false 0 = none := rfl
example : check_a15f76180be2_51 true (fun _ => true) true 0 = none := rfl
example : check_a15f76180be2_51 false (fun _ => true) false 1 = none := rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第十六条（节选）　被许可人取得许可后，无正当理由不投入符合要求的车辆营运超过一百八十日，或者营运后连续一百八十日以上停运的，视为自动终止经营，由交通运输主管部门收回对应车辆经营权；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4def67cc9945_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被许可人取得许可后，无正当理由不投入符合要求的车辆营运超过一百八十日，或者营运后连续一百八十日以上停运的" && !excepted && true then some "视为自动终止经营，由交通运输主管部门收回对应车辆经营权" else none
theorem rule_4def67cc9945_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4def67cc9945_16 s c e stage).isSome = true ↔
    s = true ∧ c "被许可人取得许可后，无正当理由不投入符合要求的车辆营运超过一百八十日，或者营运后连续一百八十日以上停运的" = true ∧ e = false := by
  simp [check_4def67cc9945_16, and_assoc, apply_ite Option.isSome]
example : check_4def67cc9945_16 true (fun _ => true) false 0 = some "视为自动终止经营，由交通运输主管部门收回对应车辆经营权" := rfl
example : check_4def67cc9945_16 true (fun _ => false) false 0 = none := rfl
example : check_4def67cc9945_16 true (fun _ => true) true 0 = none := rfl
example : check_4def67cc9945_16 false (fun _ => true) false 1 = none := rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十七条（节选）　本条例以面积为单位进行处罚的，不足一平方米按一平方米计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9ac0f760eb03_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例以面积为单位进行处罚的" && !excepted && true then some "不足一平方米按一平方米计算" else none
theorem rule_9ac0f760eb03_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9ac0f760eb03_57 s c e stage).isSome = true ↔
    s = true ∧ c "本条例以面积为单位进行处罚的" = true ∧ e = false := by
  simp [check_9ac0f760eb03_57, and_assoc, apply_ite Option.isSome]
example : check_9ac0f760eb03_57 true (fun _ => true) false 0 = some "不足一平方米按一平方米计算" := rfl
example : check_9ac0f760eb03_57 true (fun _ => false) false 0 = none := rfl
example : check_9ac0f760eb03_57 true (fun _ => true) true 0 = none := rfl
example : check_9ac0f760eb03_57 false (fun _ => true) false 1 = none := rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十五条（节选）　应当受到罚款、警告、通报批评行政处罚的不文明行为人自愿参加社会服务的，行政处罚的实施机关可以安排其参加相应的社会服务，根据其完成社会服务情况，依法从轻、减轻或者不予行政处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5d0326d43d71_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "应当受到罚款、警告、通报批评行政处罚的不文明行为人自愿参加社会服务的" && !excepted && true then some "行政处罚的实施机关可以安排其参加相应的社会服务，根据其完成社会服务情况，依法从轻、减轻或者不予行政处罚" else none
theorem rule_5d0326d43d71_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5d0326d43d71_45 s c e stage).isSome = true ↔
    s = true ∧ c "应当受到罚款、警告、通报批评行政处罚的不文明行为人自愿参加社会服务的" = true ∧ e = false := by
  simp [check_5d0326d43d71_45, and_assoc, apply_ite Option.isSome]
example : check_5d0326d43d71_45 true (fun _ => true) false 0 = some "行政处罚的实施机关可以安排其参加相应的社会服务，根据其完成社会服务情况，依法从轻、减轻或者不予行政处罚" := rfl
example : check_5d0326d43d71_45 true (fun _ => false) false 0 = none := rfl
example : check_5d0326d43d71_45 true (fun _ => true) true 0 = none := rfl
example : check_5d0326d43d71_45 false (fun _ => true) false 1 = none := rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十五条（节选）　智能网联汽车发生道路交通安全违法行为，配备驾驶人或者随车安全员的，公安机关交通管理部门依法对驾驶人或者随车安全员进行处理；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b436d893e56e_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "智能网联汽车发生道路交通安全违法行为，配备驾驶人或者随车安全员的" && !excepted && true then some "公安机关交通管理部门依法对驾驶人或者随车安全员进行处理" else none
theorem rule_b436d893e56e_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b436d893e56e_35 s c e stage).isSome = true ↔
    s = true ∧ c "智能网联汽车发生道路交通安全违法行为，配备驾驶人或者随车安全员的" = true ∧ e = false := by
  simp [check_b436d893e56e_35, and_assoc, apply_ite Option.isSome]
example : check_b436d893e56e_35 true (fun _ => true) false 0 = some "公安机关交通管理部门依法对驾驶人或者随车安全员进行处理" := rfl
example : check_b436d893e56e_35 true (fun _ => false) false 0 = none := rfl
example : check_b436d893e56e_35 true (fun _ => true) true 0 = none := rfl
example : check_b436d893e56e_35 false (fun _ => true) false 1 = none := rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三十条（节选）　捐献其他成分血的，献血量按照国家、省、市有关规定折算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6e3473c9354e_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "捐献其他成分血的" && !excepted && true then some "献血量按照国家、省、市有关规定折算" else none
theorem rule_6e3473c9354e_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6e3473c9354e_30 s c e stage).isSome = true ↔
    s = true ∧ c "捐献其他成分血的" = true ∧ e = false := by
  simp [check_6e3473c9354e_30, and_assoc, apply_ite Option.isSome]
example : check_6e3473c9354e_30 true (fun _ => true) false 0 = some "献血量按照国家、省、市有关规定折算" := rfl
example : check_6e3473c9354e_30 true (fun _ => false) false 0 = none := rfl
example : check_6e3473c9354e_30 true (fun _ => true) true 0 = none := rfl
example : check_6e3473c9354e_30 false (fun _ => true) false 1 = none := rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第十五条（节选）　环境保护部门或者其他依照本规定行使监督管理权的部门，发现违反本规定行为或者接到对违反本规定行为的举报后不予查处的，或者有其他未依照本规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员由其所在单位或者监察机关给予行政处分；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ed78de65167_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "环境保护部门或者其他依照本规定行使监督管理权的部门，发现违反本规定行为或者接到对违反本规定行为的举报后不予查处的，或者有其他未依照本规定履行职责的行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员由其所在单位或者监察机关给予行政处分" else none
theorem rule_4ed78de65167_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ed78de65167_15 s c e stage).isSome = true ↔
    s = true ∧ c "环境保护部门或者其他依照本规定行使监督管理权的部门，发现违反本规定行为或者接到对违反本规定行为的举报后不予查处的，或者有其他未依照本规定履行职责的行为的" = true ∧ e = false := by
  simp [check_4ed78de65167_15, and_assoc, apply_ite Option.isSome]
example : check_4ed78de65167_15 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员由其所在单位或者监察机关给予行政处分" := rfl
example : check_4ed78de65167_15 true (fun _ => false) false 0 = none := rfl
example : check_4ed78de65167_15 true (fun _ => true) true 0 = none := rfl
example : check_4ed78de65167_15 false (fun _ => true) false 1 = none := rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第二十一条（节选）　利用本市财政性资金设立的科学技术项目，经该项目管理部门组织的专家委员会认定，市科学技术主管部门批准，其原始记录能够证明属于探索性强、风险高的科学技术项目，且科学技术人员已经履行了勤勉尽责义务仍不能完成该项目的，不影响其项目结题和继续申请利用财政性资金设立的科学技术项目。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7255433f243b_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用本市财政性资金设立的科学技术项目，经该项目管理部门组织的专家委员会认定，市科学技术主管部门批准，其原始记录能够证明属于探索性强、风险高的科学技术项目，且科学技术人员已经履行了勤勉尽责义务仍不能完成该项目的" && !excepted && true then some "不影响其项目结题和继续申请利用财政性资金设立的科学技术项目" else none
theorem rule_7255433f243b_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7255433f243b_21 s c e stage).isSome = true ↔
    s = true ∧ c "利用本市财政性资金设立的科学技术项目，经该项目管理部门组织的专家委员会认定，市科学技术主管部门批准，其原始记录能够证明属于探索性强、风险高的科学技术项目，且科学技术人员已经履行了勤勉尽责义务仍不能完成该项目的" = true ∧ e = false := by
  simp [check_7255433f243b_21, and_assoc, apply_ite Option.isSome]
example : check_7255433f243b_21 true (fun _ => true) false 0 = some "不影响其项目结题和继续申请利用财政性资金设立的科学技术项目" := rfl
example : check_7255433f243b_21 true (fun _ => false) false 0 = none := rfl
example : check_7255433f243b_21 true (fun _ => true) true 0 = none := rfl
example : check_7255433f243b_21 false (fun _ => true) false 1 = none := rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三十六条（节选）　市人大常委会举行会议审查市本级决算草案时，听取和审议市人民政府关于市本级决算草案的报告、审计工作报告和财政经济委员会的审查结果报告，并作出决议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_335eeeeaddca_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人大常委会举行会议审查市本级决算草案时" && !excepted && (stage == 2) then some "听取和审议市人民政府关于市本级决算草案的报告、审计工作报告和财政经济委员会的审查结果报告，并作出决议" else none
theorem rule_335eeeeaddca_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_335eeeeaddca_36 s c e stage).isSome = true ↔
    s = true ∧ c "市人大常委会举行会议审查市本级决算草案时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_335eeeeaddca_36, and_assoc, apply_ite Option.isSome]
example : check_335eeeeaddca_36 true (fun _ => true) false 2 = some "听取和审议市人民政府关于市本级决算草案的报告、审计工作报告和财政经济委员会的审查结果报告，并作出决议" := rfl
example : check_335eeeeaddca_36 true (fun _ => false) false 2 = none := rfl
example : check_335eeeeaddca_36 true (fun _ => true) true 2 = none := rfl
example : check_335eeeeaddca_36 true (fun _ => true) false 0 = none := rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十九条（节选）　开发区内的外商投资企业外汇自求平衡，外汇不能平衡的，可经外汇管理部门批准予以调剂或向指定银行购汇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_159c8e3f5e67_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发区内的外商投资企业外汇自求平衡，外汇不能平衡的" && !excepted && true then some "可经外汇管理部门批准予以调剂或向指定银行购汇" else none
theorem rule_159c8e3f5e67_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_159c8e3f5e67_19 s c e stage).isSome = true ↔
    s = true ∧ c "开发区内的外商投资企业外汇自求平衡，外汇不能平衡的" = true ∧ e = false := by
  simp [check_159c8e3f5e67_19, and_assoc, apply_ite Option.isSome]
example : check_159c8e3f5e67_19 true (fun _ => true) false 0 = some "可经外汇管理部门批准予以调剂或向指定银行购汇" := rfl
example : check_159c8e3f5e67_19 true (fun _ => false) false 0 = none := rfl
example : check_159c8e3f5e67_19 true (fun _ => true) true 0 = none := rfl
example : check_159c8e3f5e67_19 false (fun _ => true) false 1 = none := rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十六条（节选）　外国投资者将其从企业分得的利润直接再投资于该企业，增加注册资本，或者作为资本投资开办其他外商投资企业，经营其不少于５年的，经申请税务机关核准，退还其再投资部分已缴纳所得税的40％税款；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_159c8e3f5e67_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "外国投资者将其从企业分得的利润直接再投资于该企业，增加注册资本，或者作为资本投资开办其他外商投资企业，经营其不少于５年的" && !excepted && true then some "经申请税务机关核准，退还其再投资部分已缴纳所得税的40％税款" else none
theorem rule_159c8e3f5e67_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_159c8e3f5e67_26 s c e stage).isSome = true ↔
    s = true ∧ c "外国投资者将其从企业分得的利润直接再投资于该企业，增加注册资本，或者作为资本投资开办其他外商投资企业，经营其不少于５年的" = true ∧ e = false := by
  simp [check_159c8e3f5e67_26, and_assoc, apply_ite Option.isSome]
example : check_159c8e3f5e67_26 true (fun _ => true) false 0 = some "经申请税务机关核准，退还其再投资部分已缴纳所得税的40％税款" := rfl
example : check_159c8e3f5e67_26 true (fun _ => false) false 0 = none := rfl
example : check_159c8e3f5e67_26 true (fun _ => true) true 0 = none := rfl
example : check_159c8e3f5e67_26 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
