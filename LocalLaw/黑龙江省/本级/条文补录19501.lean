import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十八条（节选）　没有标价的，按照同类合法生产、销售的产品的市场价格计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d5e72f3df432_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有标价的" && !excepted && true then some "按照同类合法生产、销售的产品的市场价格计算" else none
theorem rule_d5e72f3df432_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d5e72f3df432_48 s c e stage).isSome = true ↔
    s = true ∧ c "没有标价的" = true ∧ e = false := by
  simp [check_d5e72f3df432_48, and_assoc, apply_ite Option.isSome]
example : check_d5e72f3df432_48 true (fun _ => true) false 0 = some "按照同类合法生产、销售的产品的市场价格计算" := rfl
example : check_d5e72f3df432_48 true (fun _ => false) false 0 = none := rfl
example : check_d5e72f3df432_48 true (fun _ => true) true 0 = none := rfl
example : check_d5e72f3df432_48 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十八条（节选）　企业、事业单位依照法律、法规及本条例规定，应当提交职工代表大会讨论通过或者决定的事项而未提交的，做出的决议、决定无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6093593b1cdf_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业、事业单位依照法律、法规及本条例规定，应当提交职工代表大会讨论通过或者决定的事项而未提交的" && !excepted && true then some "做出的决议、决定无效" else none
theorem rule_6093593b1cdf_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6093593b1cdf_28 s c e stage).isSome = true ↔
    s = true ∧ c "企业、事业单位依照法律、法规及本条例规定，应当提交职工代表大会讨论通过或者决定的事项而未提交的" = true ∧ e = false := by
  simp [check_6093593b1cdf_28, and_assoc, apply_ite Option.isSome]
example : check_6093593b1cdf_28 true (fun _ => true) false 0 = some "做出的决议、决定无效" := rfl
example : check_6093593b1cdf_28 true (fun _ => false) false 0 = none := rfl
example : check_6093593b1cdf_28 true (fun _ => true) true 0 = none := rfl
example : check_6093593b1cdf_28 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第四十一条（节选）　利用体育经营项目从事赌博和封建迷信活动的，由体育行政部门协助公安机关责令停止违法活动，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bb38994544c2_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用体育经营项目从事赌博和封建迷信活动的" && !excepted && true then some "由体育行政部门协助公安机关责令停止违法活动，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚" else none
theorem rule_bb38994544c2_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bb38994544c2_41 s c e stage).isSome = true ↔
    s = true ∧ c "利用体育经营项目从事赌博和封建迷信活动的" = true ∧ e = false := by
  simp [check_bb38994544c2_41, and_assoc, apply_ite Option.isSome]
example : check_bb38994544c2_41 true (fun _ => true) false 0 = some "由体育行政部门协助公安机关责令停止违法活动，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚" := rfl
example : check_bb38994544c2_41 true (fun _ => false) false 0 = none := rfl
example : check_bb38994544c2_41 true (fun _ => true) true 0 = none := rfl
example : check_bb38994544c2_41 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第三十四条（节选）　国家设立的研究开发机构、高等学校转化科技成果所获得的收入全部留归本单位，纳入单位预算，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化等相关工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2406d99cb28_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国家设立的研究开发机构、高等学校转化科技成果所获得的收入全部留归本单位，纳入单位预算，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化等相关工作" else none
theorem rule_e2406d99cb28_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2406d99cb28_34 s c e stage).isSome = true ↔
    s = true ∧ c "国家设立的研究开发机构、高等学校转化科技成果所获得的收入全部留归本单位，纳入单位预算，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e2406d99cb28_34, and_assoc, apply_ite Option.isSome]
example : check_e2406d99cb28_34 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化等相关工作" := rfl
example : check_e2406d99cb28_34 true (fun _ => false) false 3 = none := rfl
example : check_e2406d99cb28_34 true (fun _ => true) true 3 = none := rfl
example : check_e2406d99cb28_34 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十二条（节选）　审计结束后，审计组应当提出审计组报告,征求被审计单位或者人员的意见后，提交单位负责人审定，形成审计报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8a8b0246b34_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "审计结束后，审计组应当提出审计组报告,征求被审计单位或者人员的意见后" && !excepted && (stage == 3) then some "提交单位负责人审定，形成审计报告" else none
theorem rule_b8a8b0246b34_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8a8b0246b34_22 s c e stage).isSome = true ↔
    s = true ∧ c "审计结束后，审计组应当提出审计组报告,征求被审计单位或者人员的意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b8a8b0246b34_22, and_assoc, apply_ite Option.isSome]
example : check_b8a8b0246b34_22 true (fun _ => true) false 3 = some "提交单位负责人审定，形成审计报告" := rfl
example : check_b8a8b0246b34_22 true (fun _ => false) false 3 = none := rfl
example : check_b8a8b0246b34_22 true (fun _ => true) true 3 = none := rfl
example : check_b8a8b0246b34_22 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十六条（节选）　承包合同被确认无效后，应停止执行。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0df572eb6a0a_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "承包合同被确认无效后" && !excepted && (stage == 3) then some "应停止执行" else none
theorem rule_0df572eb6a0a_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0df572eb6a0a_16 s c e stage).isSome = true ↔
    s = true ∧ c "承包合同被确认无效后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_0df572eb6a0a_16, and_assoc, apply_ite Option.isSome]
example : check_0df572eb6a0a_16 true (fun _ => true) false 3 = some "应停止执行" := rfl
example : check_0df572eb6a0a_16 true (fun _ => false) false 3 = none := rfl
example : check_0df572eb6a0a_16 true (fun _ => true) true 3 = none := rfl
example : check_0df572eb6a0a_16 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第四十五条（节选）　本条例施行前，已经核定公布为文物保护单位，或者认定为不可移动文物和历史建筑的，其核定或者认定继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6a7768162515_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例施行前，已经核定公布为文物保护单位，或者认定为不可移动文物和历史建筑的" && !excepted && true then some "其核定或者认定继续有效" else none
theorem rule_6a7768162515_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6a7768162515_45 s c e stage).isSome = true ↔
    s = true ∧ c "本条例施行前，已经核定公布为文物保护单位，或者认定为不可移动文物和历史建筑的" = true ∧ e = false := by
  simp [check_6a7768162515_45, and_assoc, apply_ite Option.isSome]
example : check_6a7768162515_45 true (fun _ => true) false 0 = some "其核定或者认定继续有效" := rfl
example : check_6a7768162515_45 true (fun _ => false) false 0 = none := rfl
example : check_6a7768162515_45 true (fun _ => true) true 0 = none := rfl
example : check_6a7768162515_45 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十六条（节选）　单独选举县级人民代表大会代表时，乡一级设立选举工作领导小组。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_187968d4aeae_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单独选举县级人民代表大会代表时" && !excepted && (stage == 2) then some "乡一级设立选举工作领导小组" else none
theorem rule_187968d4aeae_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_187968d4aeae_16 s c e stage).isSome = true ↔
    s = true ∧ c "单独选举县级人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_187968d4aeae_16, and_assoc, apply_ite Option.isSome]
example : check_187968d4aeae_16 true (fun _ => true) false 2 = some "乡一级设立选举工作领导小组" := rfl
example : check_187968d4aeae_16 true (fun _ => false) false 2 = none := rfl
example : check_187968d4aeae_16 true (fun _ => true) true 2 = none := rfl
example : check_187968d4aeae_16 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十条（节选）　各选区选民和各政党、各人民团体提名推荐的代表候选人由选举委员会汇总后，将代表候选人名单及代表候选人的基本情况在选举日的十五日以前以选区为单位公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_187968d4aeae_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "各选区选民和各政党、各人民团体提名推荐的代表候选人由选举委员会汇总后" && !excepted && (stage == 3) then some "将代表候选人名单及代表候选人的基本情况在选举日的十五日以前以选区为单位公布" else none
theorem rule_187968d4aeae_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_187968d4aeae_40 s c e stage).isSome = true ↔
    s = true ∧ c "各选区选民和各政党、各人民团体提名推荐的代表候选人由选举委员会汇总后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_187968d4aeae_40, and_assoc, apply_ite Option.isSome]
example : check_187968d4aeae_40 true (fun _ => true) false 3 = some "将代表候选人名单及代表候选人的基本情况在选举日的十五日以前以选区为单位公布" := rfl
example : check_187968d4aeae_40 true (fun _ => false) false 3 = none := rfl
example : check_187968d4aeae_40 true (fun _ => true) true 3 = none := rfl
example : check_187968d4aeae_40 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十九条（节选）　分时计费的用电户窃电，无法确定窃电时段的，窃电金额按照分时计费电价的平段电价计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad98c66443ab_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "分时计费的用电户窃电，无法确定窃电时段的" && !excepted && true then some "窃电金额按照分时计费电价的平段电价计算" else none
theorem rule_ad98c66443ab_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad98c66443ab_19 s c e stage).isSome = true ↔
    s = true ∧ c "分时计费的用电户窃电，无法确定窃电时段的" = true ∧ e = false := by
  simp [check_ad98c66443ab_19, and_assoc, apply_ite Option.isSome]
example : check_ad98c66443ab_19 true (fun _ => true) false 0 = some "窃电金额按照分时计费电价的平段电价计算" := rfl
example : check_ad98c66443ab_19 true (fun _ => false) false 0 = none := rfl
example : check_ad98c66443ab_19 true (fun _ => true) true 0 = none := rfl
example : check_ad98c66443ab_19 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二十条（节选）　房屋转让的，供用电合同的权利义务自房屋交付之日一并转移给房屋受让方；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad98c66443ab_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋转让的" && !excepted && true then some "供用电合同的权利义务自房屋交付之日一并转移给房屋受让方" else none
theorem rule_ad98c66443ab_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad98c66443ab_20 s c e stage).isSome = true ↔
    s = true ∧ c "房屋转让的" = true ∧ e = false := by
  simp [check_ad98c66443ab_20, and_assoc, apply_ite Option.isSome]
example : check_ad98c66443ab_20 true (fun _ => true) false 0 = some "供用电合同的权利义务自房屋交付之日一并转移给房屋受让方" := rfl
example : check_ad98c66443ab_20 true (fun _ => false) false 0 = none := rfl
example : check_ad98c66443ab_20 true (fun _ => true) true 0 = none := rfl
example : check_ad98c66443ab_20 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第四十九条（节选）　违反本条例规定，涉嫌犯罪的，依法移送司法机关处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad98c66443ab_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，涉嫌犯罪的" && !excepted && true then some "依法移送司法机关处理" else none
theorem rule_ad98c66443ab_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad98c66443ab_49 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，涉嫌犯罪的" = true ∧ e = false := by
  simp [check_ad98c66443ab_49, and_assoc, apply_ite Option.isSome]
example : check_ad98c66443ab_49 true (fun _ => true) false 0 = some "依法移送司法机关处理" := rfl
example : check_ad98c66443ab_49 true (fun _ => false) false 0 = none := rfl
example : check_ad98c66443ab_49 true (fun _ => true) true 0 = none := rfl
example : check_ad98c66443ab_49 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十一条（节选）　备案审查工作机构、有关专门委员会、常务委员会工作机构认为规范性文件可能存在本条例第二十八条、第二十九条所列情形的，可以采取座谈、情况通报等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况，制定机关应当予以配合。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f488c3c61add_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "备案审查工作机构、有关专门委员会、常务委员会工作机构认为规范性文件可能存在本条例第二十八条、第二十九条所列情形的" && !excepted && true then some "可以采取座谈、情况通报等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况，制定机关应当予以配合" else none
theorem rule_f488c3c61add_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f488c3c61add_31 s c e stage).isSome = true ↔
    s = true ∧ c "备案审查工作机构、有关专门委员会、常务委员会工作机构认为规范性文件可能存在本条例第二十八条、第二十九条所列情形的" = true ∧ e = false := by
  simp [check_f488c3c61add_31, and_assoc, apply_ite Option.isSome]
example : check_f488c3c61add_31 true (fun _ => true) false 0 = some "可以采取座谈、情况通报等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况，制定机关应当予以配合" := rfl
example : check_f488c3c61add_31 true (fun _ => false) false 0 = none := rfl
example : check_f488c3c61add_31 true (fun _ => true) true 0 = none := rfl
example : check_f488c3c61add_31 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第七条（节选）　法律、法规规定应当先经本级人大常委会审议的重大事项，地方政府在报上级政府审批前，应当依法先提请本级人大常委会审议。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bfd7338bf585_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "法律、法规规定应当先经本级人大常委会审议的重大事项，地方政府在报上级政府审批前" && !excepted && (stage == 1) then some "应当依法先提请本级人大常委会审议" else none
theorem rule_bfd7338bf585_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bfd7338bf585_7 s c e stage).isSome = true ↔
    s = true ∧ c "法律、法规规定应当先经本级人大常委会审议的重大事项，地方政府在报上级政府审批前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_bfd7338bf585_7, and_assoc, apply_ite Option.isSome]
example : check_bfd7338bf585_7 true (fun _ => true) false 1 = some "应当依法先提请本级人大常委会审议" := rfl
example : check_bfd7338bf585_7 true (fun _ => false) false 1 = none := rfl
example : check_bfd7338bf585_7 true (fun _ => true) true 1 = none := rfl
example : check_bfd7338bf585_7 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十六条（节选）　河道管理范围外缘，有堤防的，以堤防背水面坡脚以外30米确定；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_65200513a5f1_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "河道管理范围外缘，有堤防的" && !excepted && true then some "以堤防背水面坡脚以外30米确定" else none
theorem rule_65200513a5f1_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_65200513a5f1_16 s c e stage).isSome = true ↔
    s = true ∧ c "河道管理范围外缘，有堤防的" = true ∧ e = false := by
  simp [check_65200513a5f1_16, and_assoc, apply_ite Option.isSome]
example : check_65200513a5f1_16 true (fun _ => true) false 0 = some "以堤防背水面坡脚以外30米确定" := rfl
example : check_65200513a5f1_16 true (fun _ => false) false 0 = none := rfl
example : check_65200513a5f1_16 true (fun _ => true) true 0 = none := rfl
example : check_65200513a5f1_16 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十二条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地规模范围外，将永久基本农田以外的农用地转为建设用地的，报省人民政府批准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c35184502caf_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在国土空间规划确定的城市和村庄、集镇建设用地规模范围外，将永久基本农田以外的农用地转为建设用地的" && !excepted && true then some "报省人民政府批准" else none
theorem rule_c35184502caf_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c35184502caf_32 s c e stage).isSome = true ↔
    s = true ∧ c "在国土空间规划确定的城市和村庄、集镇建设用地规模范围外，将永久基本农田以外的农用地转为建设用地的" = true ∧ e = false := by
  simp [check_c35184502caf_32, and_assoc, apply_ite Option.isSome]
example : check_c35184502caf_32 true (fun _ => true) false 0 = some "报省人民政府批准" := rfl
example : check_c35184502caf_32 true (fun _ => false) false 0 = none := rfl
example : check_c35184502caf_32 true (fun _ => true) true 0 = none := rfl
example : check_c35184502caf_32 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十一条（节选）　城市人民政府在编制年度财政预算时，应按当地少数民族人口数量安排一定额度的少数民族事业补助费，由民族工作部门掌握，用于解决少数民族发展经济、教育、科学、文化、卫生事业和社会福利事业的特殊需要。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ffe702c5e8ef_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "城市人民政府在编制年度财政预算时" && !excepted && (stage == 2) then some "应按当地少数民族人口数量安排一定额度的少数民族事业补助费，由民族工作部门掌握，用于解决少数民族发展经济、教育、科学、文化、卫生事业和社会福利事业的特殊需要" else none
theorem rule_ffe702c5e8ef_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ffe702c5e8ef_11 s c e stage).isSome = true ↔
    s = true ∧ c "城市人民政府在编制年度财政预算时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ffe702c5e8ef_11, and_assoc, apply_ite Option.isSome]
example : check_ffe702c5e8ef_11 true (fun _ => true) false 2 = some "应按当地少数民族人口数量安排一定额度的少数民族事业补助费，由民族工作部门掌握，用于解决少数民族发展经济、教育、科学、文化、卫生事业和社会福利事业的特殊需要" := rfl
example : check_ffe702c5e8ef_11 true (fun _ => false) false 2 = none := rfl
example : check_ffe702c5e8ef_11 true (fun _ => true) true 2 = none := rfl
example : check_ffe702c5e8ef_11 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十三条（节选）　过去交出的，应收回计租或作价出售。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3cb78e362f64_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "过去交出的" && !excepted && true then some "应收回计租或作价出售" else none
theorem rule_3cb78e362f64_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3cb78e362f64_23 s c e stage).isSome = true ↔
    s = true ∧ c "过去交出的" = true ∧ e = false := by
  simp [check_3cb78e362f64_23, and_assoc, apply_ite Option.isSome]
example : check_3cb78e362f64_23 true (fun _ => true) false 0 = some "应收回计租或作价出售" := rfl
example : check_3cb78e362f64_23 true (fun _ => false) false 0 = none := rfl
example : check_3cb78e362f64_23 true (fun _ => true) true 0 = none := rfl
example : check_3cb78e362f64_23 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十二条（节选）　对房产主管部门处理不服的，自接到处理通知书之日起六个月内，可向当地人民法院起诉;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3cb78e362f64_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对房产主管部门处理不服的" && !excepted && true then some "自接到处理通知书之日起六个月内，可向当地人民法院起诉" else none
theorem rule_3cb78e362f64_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3cb78e362f64_42 s c e stage).isSome = true ↔
    s = true ∧ c "对房产主管部门处理不服的" = true ∧ e = false := by
  simp [check_3cb78e362f64_42, and_assoc, apply_ite Option.isSome]
example : check_3cb78e362f64_42 true (fun _ => true) false 0 = some "自接到处理通知书之日起六个月内，可向当地人民法院起诉" := rfl
example : check_3cb78e362f64_42 true (fun _ => false) false 0 = none := rfl
example : check_3cb78e362f64_42 true (fun _ => true) true 0 = none := rfl
example : check_3cb78e362f64_42 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第二十二条（节选）　未约定的，管道燃气经营企业负责燃气计量装置前燃气设施的运行、维护、抢修和更新改造；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a5e361c8c30_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "未约定的" && !excepted && true then some "管道燃气经营企业负责燃气计量装置前燃气设施的运行、维护、抢修和更新改造" else none
theorem rule_0a5e361c8c30_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a5e361c8c30_22 s c e stage).isSome = true ↔
    s = true ∧ c "未约定的" = true ∧ e = false := by
  simp [check_0a5e361c8c30_22, and_assoc, apply_ite Option.isSome]
example : check_0a5e361c8c30_22 true (fun _ => true) false 0 = some "管道燃气经营企业负责燃气计量装置前燃气设施的运行、维护、抢修和更新改造" := rfl
example : check_0a5e361c8c30_22 true (fun _ => false) false 0 = none := rfl
example : check_0a5e361c8c30_22 true (fun _ => true) true 0 = none := rfl
example : check_0a5e361c8c30_22 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十九条（节选）　女性失业人员在领取失业保险金期间生育，并符合国家计划生育规定的，经当地社会保险经办机构批准，一次性发给本人3个月失业保险金的生育补助金。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fe251720b6fc_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "女性失业人员在领取失业保险金期间生育，并符合国家计划生育规定的" && !excepted && true then some "经当地社会保险经办机构批准，一次性发给本人3个月失业保险金的生育补助金" else none
theorem rule_fe251720b6fc_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fe251720b6fc_29 s c e stage).isSome = true ↔
    s = true ∧ c "女性失业人员在领取失业保险金期间生育，并符合国家计划生育规定的" = true ∧ e = false := by
  simp [check_fe251720b6fc_29, and_assoc, apply_ite Option.isSome]
example : check_fe251720b6fc_29 true (fun _ => true) false 0 = some "经当地社会保险经办机构批准，一次性发给本人3个月失业保险金的生育补助金" := rfl
example : check_fe251720b6fc_29 true (fun _ => false) false 0 = none := rfl
example : check_fe251720b6fc_29 true (fun _ => true) true 0 = none := rfl
example : check_fe251720b6fc_29 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第七条（节选）　捐赠的设备、仪器在使用过程中，捐赠人自愿提供需要更换的零部件的，按捐赠物品办理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7cfc5bd2fa3b_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "捐赠的设备、仪器在使用过程中，捐赠人自愿提供需要更换的零部件的" && !excepted && true then some "按捐赠物品办理" else none
theorem rule_7cfc5bd2fa3b_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7cfc5bd2fa3b_7 s c e stage).isSome = true ↔
    s = true ∧ c "捐赠的设备、仪器在使用过程中，捐赠人自愿提供需要更换的零部件的" = true ∧ e = false := by
  simp [check_7cfc5bd2fa3b_7, and_assoc, apply_ite Option.isSome]
example : check_7cfc5bd2fa3b_7 true (fun _ => true) false 0 = some "按捐赠物品办理" := rfl
example : check_7cfc5bd2fa3b_7 true (fun _ => false) false 0 = none := rfl
example : check_7cfc5bd2fa3b_7 true (fun _ => true) true 0 = none := rfl
example : check_7cfc5bd2fa3b_7 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十四条（节选）　违背捐赠人意愿，擅自改变捐赠款物用途的，由其主管部门责令限期改正，对直接责任人给予警告、通报批评，造成损失的，赔偿损失。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7cfc5bd2fa3b_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违背捐赠人意愿，擅自改变捐赠款物用途的，由其主管部门责令限期改正，对直接责任人给予警告、通报批评，造成损失的" && !excepted && true then some "赔偿损失" else none
theorem rule_7cfc5bd2fa3b_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7cfc5bd2fa3b_24 s c e stage).isSome = true ↔
    s = true ∧ c "违背捐赠人意愿，擅自改变捐赠款物用途的，由其主管部门责令限期改正，对直接责任人给予警告、通报批评，造成损失的" = true ∧ e = false := by
  simp [check_7cfc5bd2fa3b_24, and_assoc, apply_ite Option.isSome]
example : check_7cfc5bd2fa3b_24 true (fun _ => true) false 0 = some "赔偿损失" := rfl
example : check_7cfc5bd2fa3b_24 true (fun _ => false) false 0 = none := rfl
example : check_7cfc5bd2fa3b_24 true (fun _ => true) true 0 = none := rfl
example : check_7cfc5bd2fa3b_24 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十六条（节选）　捐赠人违反具有救灾扶贫等社会公益、道德义务性质的捐赠协议，不交付捐赠款物的，受赠人可按协议要求其交付。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7cfc5bd2fa3b_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "捐赠人违反具有救灾扶贫等社会公益、道德义务性质的捐赠协议，不交付捐赠款物的" && !excepted && true then some "受赠人可按协议要求其交付" else none
theorem rule_7cfc5bd2fa3b_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7cfc5bd2fa3b_26 s c e stage).isSome = true ↔
    s = true ∧ c "捐赠人违反具有救灾扶贫等社会公益、道德义务性质的捐赠协议，不交付捐赠款物的" = true ∧ e = false := by
  simp [check_7cfc5bd2fa3b_26, and_assoc, apply_ite Option.isSome]
example : check_7cfc5bd2fa3b_26 true (fun _ => true) false 0 = some "受赠人可按协议要求其交付" := rfl
example : check_7cfc5bd2fa3b_26 true (fun _ => false) false 0 = none := rfl
example : check_7cfc5bd2fa3b_26 true (fun _ => true) true 0 = none := rfl
example : check_7cfc5bd2fa3b_26 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十三条（节选）　有关专门委员会或者常务委员会工作部门、办公厅（室）负责汇总整理本办法第十二条中所列问题，与本级人民政府、监察委员会、人民法院和人民检察院有关部门沟通协调后，提出下一年度拟向常务委员会报告的专项工作清单。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4c1bc09cc0a7_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "有关专门委员会或者常务委员会工作部门、办公厅（室）负责汇总整理本办法第十二条中所列问题，与本级人民政府、监察委员会、人民法院和人民检察院有关部门沟通协调后" && !excepted && (stage == 3) then some "提出下一年度拟向常务委员会报告的专项工作清单" else none
theorem rule_4c1bc09cc0a7_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4c1bc09cc0a7_13 s c e stage).isSome = true ↔
    s = true ∧ c "有关专门委员会或者常务委员会工作部门、办公厅（室）负责汇总整理本办法第十二条中所列问题，与本级人民政府、监察委员会、人民法院和人民检察院有关部门沟通协调后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4c1bc09cc0a7_13, and_assoc, apply_ite Option.isSome]
example : check_4c1bc09cc0a7_13 true (fun _ => true) false 3 = some "提出下一年度拟向常务委员会报告的专项工作清单" := rfl
example : check_4c1bc09cc0a7_13 true (fun _ => false) false 3 = none := rfl
example : check_4c1bc09cc0a7_13 true (fun _ => true) true 3 = none := rfl
example : check_4c1bc09cc0a7_13 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十三条（节选）　在国家机关、社会团体、国有企业事业单位工作的归侨职工，工龄满三十年以上退休的，退休金中的原标准工资的不足部分由所在单位补足。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4a7fc570db0b_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在国家机关、社会团体、国有企业事业单位工作的归侨职工，工龄满三十年以上退休的" && !excepted && true then some "退休金中的原标准工资的不足部分由所在单位补足" else none
theorem rule_4a7fc570db0b_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4a7fc570db0b_13 s c e stage).isSome = true ↔
    s = true ∧ c "在国家机关、社会团体、国有企业事业单位工作的归侨职工，工龄满三十年以上退休的" = true ∧ e = false := by
  simp [check_4a7fc570db0b_13, and_assoc, apply_ite Option.isSome]
example : check_4a7fc570db0b_13 true (fun _ => true) false 0 = some "退休金中的原标准工资的不足部分由所在单位补足" := rfl
example : check_4a7fc570db0b_13 true (fun _ => false) false 0 = none := rfl
example : check_4a7fc570db0b_13 true (fun _ => true) true 0 = none := rfl
example : check_4a7fc570db0b_13 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十四条（节选）　在自然灾害和突发事件中执行公务时，有红十字标志的人员、物资和交通工具有优先通行的权利，并免收过桥、过路费。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc1c7fcb64f3_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在自然灾害和突发事件中执行公务时" && !excepted && (stage == 2) then some "有红十字标志的人员、物资和交通工具有优先通行的权利，并免收过桥、过路费" else none
theorem rule_bc1c7fcb64f3_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc1c7fcb64f3_14 s c e stage).isSome = true ↔
    s = true ∧ c "在自然灾害和突发事件中执行公务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_bc1c7fcb64f3_14, and_assoc, apply_ite Option.isSome]
example : check_bc1c7fcb64f3_14 true (fun _ => true) false 2 = some "有红十字标志的人员、物资和交通工具有优先通行的权利，并免收过桥、过路费" := rfl
example : check_bc1c7fcb64f3_14 true (fun _ => false) false 2 = none := rfl
example : check_bc1c7fcb64f3_14 true (fun _ => true) true 2 = none := rfl
example : check_bc1c7fcb64f3_14 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十八条（节选）　被审计单位违反本条例规定，有下列行为之一的，由审计机关责令改正，可以通报批评，给予警告;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8b5bce993c6_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被审计单位违反本条例规定，有下列行为之一的" && !excepted && true then some "由审计机关责令改正，可以通报批评，给予警告" else none
theorem rule_b8b5bce993c6_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8b5bce993c6_48 s c e stage).isSome = true ↔
    s = true ∧ c "被审计单位违反本条例规定，有下列行为之一的" = true ∧ e = false := by
  simp [check_b8b5bce993c6_48, and_assoc, apply_ite Option.isSome]
example : check_b8b5bce993c6_48 true (fun _ => true) false 0 = some "由审计机关责令改正，可以通报批评，给予警告" := rfl
example : check_b8b5bce993c6_48 true (fun _ => false) false 0 = none := rfl
example : check_b8b5bce993c6_48 true (fun _ => true) true 0 = none := rfl
example : check_b8b5bce993c6_48 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第四十六条（节选）　违反本条例规定，居家和社区养老服务组织和个人未依法办理相关登记手续开展服务活动的，所在地县级以上人民政府民政、市场监管等部门依法查处。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fce799a30c2e_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，居家和社区养老服务组织和个人未依法办理相关登记手续开展服务活动的" && !excepted && true then some "所在地县级以上人民政府民政、市场监管等部门依法查处" else none
theorem rule_fce799a30c2e_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fce799a30c2e_46 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，居家和社区养老服务组织和个人未依法办理相关登记手续开展服务活动的" = true ∧ e = false := by
  simp [check_fce799a30c2e_46, and_assoc, apply_ite Option.isSome]
example : check_fce799a30c2e_46 true (fun _ => true) false 0 = some "所在地县级以上人民政府民政、市场监管等部门依法查处" := rfl
example : check_fce799a30c2e_46 true (fun _ => false) false 0 = none := rfl
example : check_fce799a30c2e_46 true (fun _ => true) true 0 = none := rfl
example : check_fce799a30c2e_46 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十一条（节选）　基层工会组织具备《中华人民共和国民法典》规定的法人条件的，依法取得社会团体法人资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d15cef4cd80c_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备《中华人民共和国民法典》规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格" else none
theorem rule_d15cef4cd80c_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d15cef4cd80c_11 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备《中华人民共和国民法典》规定的法人条件的" = true ∧ e = false := by
  simp [check_d15cef4cd80c_11, and_assoc, apply_ite Option.isSome]
example : check_d15cef4cd80c_11 true (fun _ => true) false 0 = some "依法取得社会团体法人资格" := rfl
example : check_d15cef4cd80c_11 true (fun _ => false) false 0 = none := rfl
example : check_d15cef4cd80c_11 true (fun _ => true) true 0 = none := rfl
example : check_d15cef4cd80c_11 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十八条（节选）　志愿者、志愿服务组织提供虚假志愿服务信息或者在志愿服务中有违法行为的，依法记入志愿服务信用档案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_73d48fc7b4ed_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "志愿者、志愿服务组织提供虚假志愿服务信息或者在志愿服务中有违法行为的" && !excepted && true then some "依法记入志愿服务信用档案" else none
theorem rule_73d48fc7b4ed_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_73d48fc7b4ed_48 s c e stage).isSome = true ↔
    s = true ∧ c "志愿者、志愿服务组织提供虚假志愿服务信息或者在志愿服务中有违法行为的" = true ∧ e = false := by
  simp [check_73d48fc7b4ed_48, and_assoc, apply_ite Option.isSome]
example : check_73d48fc7b4ed_48 true (fun _ => true) false 0 = some "依法记入志愿服务信用档案" := rfl
example : check_73d48fc7b4ed_48 true (fun _ => false) false 0 = none := rfl
example : check_73d48fc7b4ed_48 true (fun _ => true) true 0 = none := rfl
example : check_73d48fc7b4ed_48 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十一条（节选）　技术出让方是公民和其他组织的，履行的技术合同，由主管地方税务机关代开《黑龙江省其它经营发票》，扣缴个人所得税后，取得技术交易所得。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_67b1e7f64844_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "技术出让方是公民和其他组织的，履行的技术合同，由主管地方税务机关代开《黑龙江省其它经营发票》，扣缴个人所得税后" && !excepted && (stage == 3) then some "取得技术交易所得" else none
theorem rule_67b1e7f64844_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_67b1e7f64844_21 s c e stage).isSome = true ↔
    s = true ∧ c "技术出让方是公民和其他组织的，履行的技术合同，由主管地方税务机关代开《黑龙江省其它经营发票》，扣缴个人所得税后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_67b1e7f64844_21, and_assoc, apply_ite Option.isSome]
example : check_67b1e7f64844_21 true (fun _ => true) false 3 = some "取得技术交易所得" := rfl
example : check_67b1e7f64844_21 true (fun _ => false) false 3 = none := rfl
example : check_67b1e7f64844_21 true (fun _ => true) true 3 = none := rfl
example : check_67b1e7f64844_21 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十二条（节选）　专业技术人员利用业余时间和本人的物资、技术条件从事技术交易活动的，收入归己。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_67b1e7f64844_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专业技术人员利用业余时间和本人的物资、技术条件从事技术交易活动的" && !excepted && true then some "收入归己" else none
theorem rule_67b1e7f64844_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_67b1e7f64844_22 s c e stage).isSome = true ↔
    s = true ∧ c "专业技术人员利用业余时间和本人的物资、技术条件从事技术交易活动的" = true ∧ e = false := by
  simp [check_67b1e7f64844_22, and_assoc, apply_ite Option.isSome]
example : check_67b1e7f64844_22 true (fun _ => true) false 0 = some "收入归己" := rfl
example : check_67b1e7f64844_22 true (fun _ => false) false 0 = none := rfl
example : check_67b1e7f64844_22 true (fun _ => true) true 0 = none := rfl
example : check_67b1e7f64844_22 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四十五条（节选）　新闻媒体在报道未成年人及与未成年人有关的违法犯罪行为时，不得使用未成年人照片等真实身份信息或者可以推断出未成年人及其家属真实身份的信息。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8e306630cda0_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "新闻媒体在报道未成年人及与未成年人有关的违法犯罪行为时" && !excepted && (stage == 2) then some "不得使用未成年人照片等真实身份信息或者可以推断出未成年人及其家属真实身份的信息" else none
theorem rule_8e306630cda0_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8e306630cda0_45 s c e stage).isSome = true ↔
    s = true ∧ c "新闻媒体在报道未成年人及与未成年人有关的违法犯罪行为时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8e306630cda0_45, and_assoc, apply_ite Option.isSome]
example : check_8e306630cda0_45 true (fun _ => true) false 2 = some "不得使用未成年人照片等真实身份信息或者可以推断出未成年人及其家属真实身份的信息" := rfl
example : check_8e306630cda0_45 true (fun _ => false) false 2 = none := rfl
example : check_8e306630cda0_45 true (fun _ => true) true 2 = none := rfl
example : check_8e306630cda0_45 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二十六条（节选）　婴幼儿监护人应当在领取出生医学证明后，到当地妇幼保健机构登记，签订保健保偿合同，领取儿童保健手册（卡），带领婴幼儿接受定期的健康检查和卫生保健指导。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2faecfb8e650_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "婴幼儿监护人应当在领取出生医学证明后" && !excepted && (stage == 3) then some "到当地妇幼保健机构登记，签订保健保偿合同，领取儿童保健手册（卡），带领婴幼儿接受定期的健康检查和卫生保健指导" else none
theorem rule_2faecfb8e650_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2faecfb8e650_26 s c e stage).isSome = true ↔
    s = true ∧ c "婴幼儿监护人应当在领取出生医学证明后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2faecfb8e650_26, and_assoc, apply_ite Option.isSome]
example : check_2faecfb8e650_26 true (fun _ => true) false 3 = some "到当地妇幼保健机构登记，签订保健保偿合同，领取儿童保健手册（卡），带领婴幼儿接受定期的健康检查和卫生保健指导" := rfl
example : check_2faecfb8e650_26 true (fun _ => false) false 3 = none := rfl
example : check_2faecfb8e650_26 true (fun _ => true) true 3 = none := rfl
example : check_2faecfb8e650_26 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十二条（节选）　社会组织或者公民个人以不动产用于办学，原有不动产过户到民办学校名下，并且不属于买卖、赠予或者交换行为的，在办理过户手续时，只收取证照工本费。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_22f965fc617c_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "社会组织或者公民个人以不动产用于办学，原有不动产过户到民办学校名下，并且不属于买卖、赠予或者交换行为的，在办理过户手续时" && !excepted && (stage == 2) then some "只收取证照工本费" else none
theorem rule_22f965fc617c_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_22f965fc617c_42 s c e stage).isSome = true ↔
    s = true ∧ c "社会组织或者公民个人以不动产用于办学，原有不动产过户到民办学校名下，并且不属于买卖、赠予或者交换行为的，在办理过户手续时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_22f965fc617c_42, and_assoc, apply_ite Option.isSome]
example : check_22f965fc617c_42 true (fun _ => true) false 2 = some "只收取证照工本费" := rfl
example : check_22f965fc617c_42 true (fun _ => false) false 2 = none := rfl
example : check_22f965fc617c_42 true (fun _ => true) true 2 = none := rfl
example : check_22f965fc617c_42 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十六条（节选）　在分配和供应良种、化肥、农药、柴油等生产资料时，对民族乡给予照顾，优先供应。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8d80eb2d91e9_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在分配和供应良种、化肥、农药、柴油等生产资料时" && !excepted && (stage == 2) then some "对民族乡给予照顾，优先供应" else none
theorem rule_8d80eb2d91e9_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8d80eb2d91e9_16 s c e stage).isSome = true ↔
    s = true ∧ c "在分配和供应良种、化肥、农药、柴油等生产资料时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8d80eb2d91e9_16, and_assoc, apply_ite Option.isSome]
example : check_8d80eb2d91e9_16 true (fun _ => true) false 2 = some "对民族乡给予照顾，优先供应" := rfl
example : check_8d80eb2d91e9_16 true (fun _ => false) false 2 = none := rfl
example : check_8d80eb2d91e9_16 true (fun _ => true) true 2 = none := rfl
example : check_8d80eb2d91e9_16 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第十四条（节选）　按照本条例的规定，进行气候可行性论证的规划和建设项目，规划实施和项目建设单位应当在规划实施过程中和项目完成后，组织气候环境的跟踪监测和气候影响评价，并向省气象主管机构报送结果。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3fdf289c8f88_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "按照本条例的规定，进行气候可行性论证的规划和建设项目，规划实施和项目建设单位应当在规划实施过程中和项目完成后" && !excepted && (stage == 3) then some "组织气候环境的跟踪监测和气候影响评价，并向省气象主管机构报送结果" else none
theorem rule_3fdf289c8f88_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3fdf289c8f88_14 s c e stage).isSome = true ↔
    s = true ∧ c "按照本条例的规定，进行气候可行性论证的规划和建设项目，规划实施和项目建设单位应当在规划实施过程中和项目完成后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_3fdf289c8f88_14, and_assoc, apply_ite Option.isSome]
example : check_3fdf289c8f88_14 true (fun _ => true) false 3 = some "组织气候环境的跟踪监测和气候影响评价，并向省气象主管机构报送结果" := rfl
example : check_3fdf289c8f88_14 true (fun _ => false) false 3 = none := rfl
example : check_3fdf289c8f88_14 true (fun _ => true) true 3 = none := rfl
example : check_3fdf289c8f88_14 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三十一条（节选）　拒不改正或者已经造成严重后果的,按照权限对单位责任人和直接责任人处五万元以下的罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d08e0b01843_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "拒不改正或者已经造成严重后果的" && !excepted && true then some "按照权限对单位责任人和直接责任人处五万元以下的罚款" else none
theorem rule_4d08e0b01843_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d08e0b01843_31 s c e stage).isSome = true ↔
    s = true ∧ c "拒不改正或者已经造成严重后果的" = true ∧ e = false := by
  simp [check_4d08e0b01843_31, and_assoc, apply_ite Option.isSome]
example : check_4d08e0b01843_31 true (fun _ => true) false 0 = some "按照权限对单位责任人和直接责任人处五万元以下的罚款" := rfl
example : check_4d08e0b01843_31 true (fun _ => false) false 0 = none := rfl
example : check_4d08e0b01843_31 true (fun _ => true) true 0 = none := rfl
example : check_4d08e0b01843_31 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十条（节选）　饮水水源工程附近有旅游区的，应采取保护措施，防止污染水质。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8db6c6f9919e_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "饮水水源工程附近有旅游区的" && !excepted && true then some "应采取保护措施，防止污染水质" else none
theorem rule_8db6c6f9919e_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8db6c6f9919e_20 s c e stage).isSome = true ↔
    s = true ∧ c "饮水水源工程附近有旅游区的" = true ∧ e = false := by
  simp [check_8db6c6f9919e_20, and_assoc, apply_ite Option.isSome]
example : check_8db6c6f9919e_20 true (fun _ => true) false 0 = some "应采取保护措施，防止污染水质" := rfl
example : check_8db6c6f9919e_20 true (fun _ => false) false 0 = none := rfl
example : check_8db6c6f9919e_20 true (fun _ => true) true 0 = none := rfl
example : check_8db6c6f9919e_20 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十条（节选）　价格鉴证人员有下列情形之一的，应当回避，办案机构或者当事人有权申请其回避；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_70c73e77f330_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "价格鉴证人员有下列情形之一的" && !excepted && true then some "应当回避，办案机构或者当事人有权申请其回避" else none
theorem rule_70c73e77f330_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_70c73e77f330_10 s c e stage).isSome = true ↔
    s = true ∧ c "价格鉴证人员有下列情形之一的" = true ∧ e = false := by
  simp [check_70c73e77f330_10, and_assoc, apply_ite Option.isSome]
example : check_70c73e77f330_10 true (fun _ => true) false 0 = some "应当回避，办案机构或者当事人有权申请其回避" := rfl
example : check_70c73e77f330_10 true (fun _ => false) false 0 = none := rfl
example : check_70c73e77f330_10 true (fun _ => true) true 0 = none := rfl
example : check_70c73e77f330_10 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十一条（节选）　违反本条例，有下列行为之一的，由县级以上卫生和计划生育行政部门予以取缔，没收违法所得，并处以5万元至10万元罚款;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0bad8bc0616e_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例，有下列行为之一的" && !excepted && true then some "由县级以上卫生和计划生育行政部门予以取缔，没收违法所得，并处以5万元至10万元罚款" else none
theorem rule_0bad8bc0616e_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0bad8bc0616e_41 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例，有下列行为之一的" = true ∧ e = false := by
  simp [check_0bad8bc0616e_41, and_assoc, apply_ite Option.isSome]
example : check_0bad8bc0616e_41 true (fun _ => true) false 0 = some "由县级以上卫生和计划生育行政部门予以取缔，没收违法所得，并处以5万元至10万元罚款" := rfl
example : check_0bad8bc0616e_41 true (fun _ => false) false 0 = none := rfl
example : check_0bad8bc0616e_41 true (fun _ => true) true 0 = none := rfl
example : check_0bad8bc0616e_41 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十九条（节选）　收购、销售无矿产品专用发票的矿产品的，没收矿产品和违法所得，处以违法所得一倍以下的罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0ec45ceee83f_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "收购、销售无矿产品专用发票的矿产品的" && !excepted && true then some "没收矿产品和违法所得，处以违法所得一倍以下的罚款" else none
theorem rule_0ec45ceee83f_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0ec45ceee83f_59 s c e stage).isSome = true ↔
    s = true ∧ c "收购、销售无矿产品专用发票的矿产品的" = true ∧ e = false := by
  simp [check_0ec45ceee83f_59, and_assoc, apply_ite Option.isSome]
example : check_0ec45ceee83f_59 true (fun _ => true) false 0 = some "没收矿产品和违法所得，处以违法所得一倍以下的罚款" := rfl
example : check_0ec45ceee83f_59 true (fun _ => false) false 0 = none := rfl
example : check_0ec45ceee83f_59 true (fun _ => true) true 0 = none := rfl
example : check_0ec45ceee83f_59 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十三条（节选）　行政机关和法律、法规授权的具有管理社会公共事务职能的组织受理行政裁决或者行政复议申请后，依法可以调解的，应当先行调解，调解不成的，作出行政裁决或者行政复议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_982cf178c284_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政机关和法律、法规授权的具有管理社会公共事务职能的组织受理行政裁决或者行政复议申请后，依法可以调解的，应当先行调解，调解不成的" && !excepted && true then some "作出行政裁决或者行政复议决定" else none
theorem rule_982cf178c284_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_982cf178c284_33 s c e stage).isSome = true ↔
    s = true ∧ c "行政机关和法律、法规授权的具有管理社会公共事务职能的组织受理行政裁决或者行政复议申请后，依法可以调解的，应当先行调解，调解不成的" = true ∧ e = false := by
  simp [check_982cf178c284_33, and_assoc, apply_ite Option.isSome]
example : check_982cf178c284_33 true (fun _ => true) false 0 = some "作出行政裁决或者行政复议决定" := rfl
example : check_982cf178c284_33 true (fun _ => false) false 0 = none := rfl
example : check_982cf178c284_33 true (fun _ => true) true 0 = none := rfl
example : check_982cf178c284_33 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十二条（节选）　经过人民法院确认效力的调解协议，一方当事人不履行的，对方当事人可以依法向有管辖权的人民法院申请强制执行，人民法院应当及时执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_982cf178c284_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经过人民法院确认效力的调解协议，一方当事人不履行的" && !excepted && true then some "对方当事人可以依法向有管辖权的人民法院申请强制执行，人民法院应当及时执行" else none
theorem rule_982cf178c284_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_982cf178c284_42 s c e stage).isSome = true ↔
    s = true ∧ c "经过人民法院确认效力的调解协议，一方当事人不履行的" = true ∧ e = false := by
  simp [check_982cf178c284_42, and_assoc, apply_ite Option.isSome]
example : check_982cf178c284_42 true (fun _ => true) false 0 = some "对方当事人可以依法向有管辖权的人民法院申请强制执行，人民法院应当及时执行" := rfl
example : check_982cf178c284_42 true (fun _ => false) false 0 = none := rfl
example : check_982cf178c284_42 true (fun _ => true) true 0 = none := rfl
example : check_982cf178c284_42 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十三条（节选）　获得县级以上科普奖项或者具有科普创作成果的，在专业技术职务任职资格评审中，同等条件下予以优先。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5fb3084b58f7_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "获得县级以上科普奖项或者具有科普创作成果的" && !excepted && true then some "在专业技术职务任职资格评审中，同等条件下予以优先" else none
theorem rule_5fb3084b58f7_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5fb3084b58f7_43 s c e stage).isSome = true ↔
    s = true ∧ c "获得县级以上科普奖项或者具有科普创作成果的" = true ∧ e = false := by
  simp [check_5fb3084b58f7_43, and_assoc, apply_ite Option.isSome]
example : check_5fb3084b58f7_43 true (fun _ => true) false 0 = some "在专业技术职务任职资格评审中，同等条件下予以优先" := rfl
example : check_5fb3084b58f7_43 true (fun _ => false) false 0 = none := rfl
example : check_5fb3084b58f7_43 true (fun _ => true) true 0 = none := rfl
example : check_5fb3084b58f7_43 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零一条（节选）　公民、法人或者其他组织认为高速公路限速标志标明的最高限速与高速公路实际安全通行条件不相符的，可以提出意见或者建议，公安机关交通管理部门、高速公路管理机构和高速公路经营企业应当及时予以评估和调整。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3f68cd1e21b_101 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民、法人或者其他组织认为高速公路限速标志标明的最高限速与高速公路实际安全通行条件不相符的" && !excepted && true then some "可以提出意见或者建议，公安机关交通管理部门、高速公路管理机构和高速公路经营企业应当及时予以评估和调整" else none
theorem rule_d3f68cd1e21b_101 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3f68cd1e21b_101 s c e stage).isSome = true ↔
    s = true ∧ c "公民、法人或者其他组织认为高速公路限速标志标明的最高限速与高速公路实际安全通行条件不相符的" = true ∧ e = false := by
  simp [check_d3f68cd1e21b_101, and_assoc, apply_ite Option.isSome]
example : check_d3f68cd1e21b_101 true (fun _ => true) false 0 = some "可以提出意见或者建议，公安机关交通管理部门、高速公路管理机构和高速公路经营企业应当及时予以评估和调整" := rfl
example : check_d3f68cd1e21b_101 true (fun _ => false) false 0 = none := rfl
example : check_d3f68cd1e21b_101 true (fun _ => true) true 0 = none := rfl
example : check_d3f68cd1e21b_101 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零二条（节选）　警车、消防车、救护车、工程救险车、救援车、清障车在执行紧急任务时，可以在应急车道内行驶，其他机动车不得在应急车道内行驶。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3f68cd1e21b_102 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "警车、消防车、救护车、工程救险车、救援车、清障车在执行紧急任务时" && !excepted && (stage == 2) then some "可以在应急车道内行驶，其他机动车不得在应急车道内行驶" else none
theorem rule_d3f68cd1e21b_102 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3f68cd1e21b_102 s c e stage).isSome = true ↔
    s = true ∧ c "警车、消防车、救护车、工程救险车、救援车、清障车在执行紧急任务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d3f68cd1e21b_102, and_assoc, apply_ite Option.isSome]
example : check_d3f68cd1e21b_102 true (fun _ => true) false 2 = some "可以在应急车道内行驶，其他机动车不得在应急车道内行驶" := rfl
example : check_d3f68cd1e21b_102 true (fun _ => false) false 2 = none := rfl
example : check_d3f68cd1e21b_102 true (fun _ => true) true 2 = none := rfl
example : check_d3f68cd1e21b_102 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百一十条（节选）　机动车交通事故责任强制保险财产损失责任限额范围内的交通事故，当事人依照有关规定可以自行协商处理的，可以直接到保险公司申请理赔，保险公司应当依法及时办理理赔。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3f68cd1e21b_110 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "机动车交通事故责任强制保险财产损失责任限额范围内的交通事故，当事人依照有关规定可以自行协商处理的" && !excepted && true then some "可以直接到保险公司申请理赔，保险公司应当依法及时办理理赔" else none
theorem rule_d3f68cd1e21b_110 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3f68cd1e21b_110 s c e stage).isSome = true ↔
    s = true ∧ c "机动车交通事故责任强制保险财产损失责任限额范围内的交通事故，当事人依照有关规定可以自行协商处理的" = true ∧ e = false := by
  simp [check_d3f68cd1e21b_110, and_assoc, apply_ite Option.isSome]
example : check_d3f68cd1e21b_110 true (fun _ => true) false 0 = some "可以直接到保险公司申请理赔，保险公司应当依法及时办理理赔" := rfl
example : check_d3f68cd1e21b_110 true (fun _ => false) false 0 = none := rfl
example : check_d3f68cd1e21b_110 true (fun _ => true) true 0 = none := rfl
example : check_d3f68cd1e21b_110 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十五条（节选）　违反道路交通安全管理规定应当处以拘留、吊销或者暂扣机动车驾驶证的,依据《中华人民共和国道路交通安全法》的规定处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3f68cd1e21b_155 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反道路交通安全管理规定应当处以拘留、吊销或者暂扣机动车驾驶证的" && !excepted && true then some "依据《中华人民共和国道路交通安全法》的规定处罚" else none
theorem rule_d3f68cd1e21b_155 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3f68cd1e21b_155 s c e stage).isSome = true ↔
    s = true ∧ c "违反道路交通安全管理规定应当处以拘留、吊销或者暂扣机动车驾驶证的" = true ∧ e = false := by
  simp [check_d3f68cd1e21b_155, and_assoc, apply_ite Option.isSome]
example : check_d3f68cd1e21b_155 true (fun _ => true) false 0 = some "依据《中华人民共和国道路交通安全法》的规定处罚" := rfl
example : check_d3f68cd1e21b_155 true (fun _ => false) false 0 = none := rfl
example : check_d3f68cd1e21b_155 true (fun _ => true) true 0 = none := rfl
example : check_d3f68cd1e21b_155 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十八条（节选）　集体合同有效期满或者双方约定的终止条件出现以及用人单位被吊销营业执照、责令关闭、撤销或者依法破产、决定解散的，集体合同即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_13379cd1c1cf_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体合同有效期满或者双方约定的终止条件出现以及用人单位被吊销营业执照、责令关闭、撤销或者依法破产、决定解散的" && !excepted && true then some "集体合同即行终止" else none
theorem rule_13379cd1c1cf_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_13379cd1c1cf_38 s c e stage).isSome = true ↔
    s = true ∧ c "集体合同有效期满或者双方约定的终止条件出现以及用人单位被吊销营业执照、责令关闭、撤销或者依法破产、决定解散的" = true ∧ e = false := by
  simp [check_13379cd1c1cf_38, and_assoc, apply_ite Option.isSome]
example : check_13379cd1c1cf_38 true (fun _ => true) false 0 = some "集体合同即行终止" := rfl
example : check_13379cd1c1cf_38 true (fun _ => false) false 0 = none := rfl
example : check_13379cd1c1cf_38 true (fun _ => true) true 0 = none := rfl
example : check_13379cd1c1cf_38 false (fun _ => true) false 1 = none := rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三十五条（节选）　食品标识所使用的文字应当为规范汉字，同时使用外文进行标注的，外文内容应当与中文内容相对应，且外文字高不得大于规范汉字字高。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0060519ef94d_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "食品标识所使用的文字应当为规范汉字，同时使用外文进行标注的" && !excepted && true then some "外文内容应当与中文内容相对应，且外文字高不得大于规范汉字字高" else none
theorem rule_0060519ef94d_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0060519ef94d_35 s c e stage).isSome = true ↔
    s = true ∧ c "食品标识所使用的文字应当为规范汉字，同时使用外文进行标注的" = true ∧ e = false := by
  simp [check_0060519ef94d_35, and_assoc, apply_ite Option.isSome]
example : check_0060519ef94d_35 true (fun _ => true) false 0 = some "外文内容应当与中文内容相对应，且外文字高不得大于规范汉字字高" := rfl
example : check_0060519ef94d_35 true (fun _ => false) false 0 = none := rfl
example : check_0060519ef94d_35 true (fun _ => true) true 0 = none := rfl
example : check_0060519ef94d_35 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
