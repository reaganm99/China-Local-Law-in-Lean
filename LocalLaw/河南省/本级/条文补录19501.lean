import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十一条（节选）　没有强制性标准、企业明示的标准或质量承诺的，以相应的推荐性标准作为质量判定依据。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b58a1ca4ad30_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有强制性标准、企业明示的标准或质量承诺的" && !excepted && true then some "以相应的推荐性标准作为质量判定依据" else none
theorem rule_b58a1ca4ad30_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b58a1ca4ad30_11 s c e stage).isSome = true ↔
    s = true ∧ c "没有强制性标准、企业明示的标准或质量承诺的" = true ∧ e = false := by
  simp [check_b58a1ca4ad30_11, and_assoc, apply_ite Option.isSome]
example : check_b58a1ca4ad30_11 true (fun _ => true) false 0 = some "以相应的推荐性标准作为质量判定依据" := rfl
example : check_b58a1ca4ad30_11 true (fun _ => false) false 0 = none := rfl
example : check_b58a1ca4ad30_11 true (fun _ => true) true 0 = none := rfl
example : check_b58a1ca4ad30_11 false (fun _ => true) false 1 = none := rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第十四条（节选）　省辖市、县（市）气象主管机构应当根据当地气候特点、地理条件，设置高射炮、火箭等人工影响天气地面作业站（点），经当地人民政府同意后，报省气象主管机构会同飞行管制部门确定。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8d38401746cb_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省辖市、县（市）气象主管机构应当根据当地气候特点、地理条件，设置高射炮、火箭等人工影响天气地面作业站（点），经当地人民政府同意后" && !excepted && (stage == 3) then some "报省气象主管机构会同飞行管制部门确定" else none
theorem rule_8d38401746cb_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8d38401746cb_14 s c e stage).isSome = true ↔
    s = true ∧ c "省辖市、县（市）气象主管机构应当根据当地气候特点、地理条件，设置高射炮、火箭等人工影响天气地面作业站（点），经当地人民政府同意后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_8d38401746cb_14, and_assoc, apply_ite Option.isSome]
example : check_8d38401746cb_14 true (fun _ => true) false 3 = some "报省气象主管机构会同飞行管制部门确定" := rfl
example : check_8d38401746cb_14 true (fun _ => false) false 3 = none := rfl
example : check_8d38401746cb_14 true (fun _ => true) true 3 = none := rfl
example : check_8d38401746cb_14 true (fun _ => true) false 0 = none := rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十二条（节选）　专门委员会组成人员的代表职务被停止执行或者其代表资格终止时，其专门委员会的职务相应停止或者终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5030e1fb82bc_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "专门委员会组成人员的代表职务被停止执行或者其代表资格终止时" && !excepted && (stage == 2) then some "其专门委员会的职务相应停止或者终止" else none
theorem rule_5030e1fb82bc_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5030e1fb82bc_12 s c e stage).isSome = true ↔
    s = true ∧ c "专门委员会组成人员的代表职务被停止执行或者其代表资格终止时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_5030e1fb82bc_12, and_assoc, apply_ite Option.isSome]
example : check_5030e1fb82bc_12 true (fun _ => true) false 2 = some "其专门委员会的职务相应停止或者终止" := rfl
example : check_5030e1fb82bc_12 true (fun _ => false) false 2 = none := rfl
example : check_5030e1fb82bc_12 true (fun _ => true) true 2 = none := rfl
example : check_5030e1fb82bc_12 true (fun _ => true) false 0 = none := rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十四条（节选）　专门委员会主任委员、副主任委员、委员不是省人民代表大会常务委员会组成人员的，列席省人民代表大会常务委员会会议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5030e1fb82bc_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专门委员会主任委员、副主任委员、委员不是省人民代表大会常务委员会组成人员的" && !excepted && true then some "列席省人民代表大会常务委员会会议" else none
theorem rule_5030e1fb82bc_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5030e1fb82bc_14 s c e stage).isSome = true ↔
    s = true ∧ c "专门委员会主任委员、副主任委员、委员不是省人民代表大会常务委员会组成人员的" = true ∧ e = false := by
  simp [check_5030e1fb82bc_14, and_assoc, apply_ite Option.isSome]
example : check_5030e1fb82bc_14 true (fun _ => true) false 0 = some "列席省人民代表大会常务委员会会议" := rfl
example : check_5030e1fb82bc_14 true (fun _ => false) false 0 = none := rfl
example : check_5030e1fb82bc_14 true (fun _ => true) true 0 = none := rfl
example : check_5030e1fb82bc_14 false (fun _ => true) false 1 = none := rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十三条（节选）　集体合同期满或双方约定的终止条件出现时，该集体合同即行终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7badb2e6bccf_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "集体合同期满或双方约定的终止条件出现时" && !excepted && (stage == 2) then some "该集体合同即行终止" else none
theorem rule_7badb2e6bccf_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7badb2e6bccf_23 s c e stage).isSome = true ↔
    s = true ∧ c "集体合同期满或双方约定的终止条件出现时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7badb2e6bccf_23, and_assoc, apply_ite Option.isSome]
example : check_7badb2e6bccf_23 true (fun _ => true) false 2 = some "该集体合同即行终止" := rfl
example : check_7badb2e6bccf_23 true (fun _ => false) false 2 = none := rfl
example : check_7badb2e6bccf_23 true (fun _ => true) true 2 = none := rfl
example : check_7badb2e6bccf_23 true (fun _ => true) false 0 = none := rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十五条（节选）　企业被依法宣告破产的，欠缴职工的住房公积金本息列入第一清偿顺序。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_df76a975640b_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业被依法宣告破产的" && !excepted && true then some "欠缴职工的住房公积金本息列入第一清偿顺序" else none
theorem rule_df76a975640b_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_df76a975640b_25 s c e stage).isSome = true ↔
    s = true ∧ c "企业被依法宣告破产的" = true ∧ e = false := by
  simp [check_df76a975640b_25, and_assoc, apply_ite Option.isSome]
example : check_df76a975640b_25 true (fun _ => true) false 0 = some "欠缴职工的住房公积金本息列入第一清偿顺序" := rfl
example : check_df76a975640b_25 true (fun _ => false) false 0 = none := rfl
example : check_df76a975640b_25 true (fun _ => true) true 0 = none := rfl
example : check_df76a975640b_25 false (fun _ => true) false 1 = none := rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第五十五条（节选）　逾期未改正的，依法强制清除障碍。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_257d9f1ff3e6_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期未改正的" && !excepted && true then some "依法强制清除障碍" else none
theorem rule_257d9f1ff3e6_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_257d9f1ff3e6_55 s c e stage).isSome = true ↔
    s = true ∧ c "逾期未改正的" = true ∧ e = false := by
  simp [check_257d9f1ff3e6_55, and_assoc, apply_ite Option.isSome]
example : check_257d9f1ff3e6_55 true (fun _ => true) false 0 = some "依法强制清除障碍" := rfl
example : check_257d9f1ff3e6_55 true (fun _ => false) false 0 = none := rfl
example : check_257d9f1ff3e6_55 true (fun _ => true) true 0 = none := rfl
example : check_257d9f1ff3e6_55 false (fun _ => true) false 1 = none := rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十二条（节选）　科技成果转化过程中，通过技术市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术市场公示拟交易价格的，单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_42ea0b1b1720_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "科技成果转化过程中，通过技术市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术市场公示拟交易价格的" && !excepted && true then some "单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" else none
theorem rule_42ea0b1b1720_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_42ea0b1b1720_22 s c e stage).isSome = true ↔
    s = true ∧ c "科技成果转化过程中，通过技术市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术市场公示拟交易价格的" = true ∧ e = false := by
  simp [check_42ea0b1b1720_22, and_assoc, apply_ite Option.isSome]
example : check_42ea0b1b1720_22 true (fun _ => true) false 0 = some "单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" := rfl
example : check_42ea0b1b1720_22 true (fun _ => false) false 0 = none := rfl
example : check_42ea0b1b1720_22 true (fun _ => true) true 0 = none := rfl
example : check_42ea0b1b1720_22 false (fun _ => true) false 1 = none := rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十二条（节选）　在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化等相关工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_42ea0b1b1720_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化等相关工作" else none
theorem rule_42ea0b1b1720_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_42ea0b1b1720_42 s c e stage).isSome = true ↔
    s = true ∧ c "在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_42ea0b1b1720_42, and_assoc, apply_ite Option.isSome]
example : check_42ea0b1b1720_42 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化等相关工作" := rfl
example : check_42ea0b1b1720_42 true (fun _ => false) false 3 = none := rfl
example : check_42ea0b1b1720_42 true (fun _ => true) true 3 = none := rfl
example : check_42ea0b1b1720_42 true (fun _ => true) false 0 = none := rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十五条（节选）　企业开发新技术、新产品、新工艺发生的研究开发费用，未形成无形资产计入当期损益的，在按规定据实扣除的基础上，按照研究开发费用的百分之五十加计扣除；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5e5278600723_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业开发新技术、新产品、新工艺发生的研究开发费用，未形成无形资产计入当期损益的" && !excepted && true then some "在按规定据实扣除的基础上，按照研究开发费用的百分之五十加计扣除" else none
theorem rule_5e5278600723_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5e5278600723_15 s c e stage).isSome = true ↔
    s = true ∧ c "企业开发新技术、新产品、新工艺发生的研究开发费用，未形成无形资产计入当期损益的" = true ∧ e = false := by
  simp [check_5e5278600723_15, and_assoc, apply_ite Option.isSome]
example : check_5e5278600723_15 true (fun _ => true) false 0 = some "在按规定据实扣除的基础上，按照研究开发费用的百分之五十加计扣除" := rfl
example : check_5e5278600723_15 true (fun _ => false) false 0 = none := rfl
example : check_5e5278600723_15 true (fun _ => true) true 0 = none := rfl
example : check_5e5278600723_15 false (fun _ => true) false 1 = none := rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十条（节选）　鼓励国内外企业到本省从事高新技术研究开发及生产经营活动，其主营业务或产品符合国家重点支持高新技术领域的，经认定，享受本省高新技术企业的同等优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5e5278600723_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "鼓励国内外企业到本省从事高新技术研究开发及生产经营活动，其主营业务或产品符合国家重点支持高新技术领域的" && !excepted && true then some "经认定，享受本省高新技术企业的同等优惠" else none
theorem rule_5e5278600723_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5e5278600723_20 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励国内外企业到本省从事高新技术研究开发及生产经营活动，其主营业务或产品符合国家重点支持高新技术领域的" = true ∧ e = false := by
  simp [check_5e5278600723_20, and_assoc, apply_ite Option.isSome]
example : check_5e5278600723_20 true (fun _ => true) false 0 = some "经认定，享受本省高新技术企业的同等优惠" := rfl
example : check_5e5278600723_20 true (fun _ => false) false 0 = none := rfl
example : check_5e5278600723_20 true (fun _ => true) true 0 = none := rfl
example : check_5e5278600723_20 false (fun _ => true) false 1 = none := rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十六条（节选）　法律、行政法规或者其他国家规定授权省人民政府或者省财政部门、税务机关在规定的优惠区间内细化确定具体优惠政策标准或者具体优惠措施的，根据实际情况，按照激发市场主体活力，有利于纳税人的原则确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_79443357d75e_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法律、行政法规或者其他国家规定授权省人民政府或者省财政部门、税务机关在规定的优惠区间内细化确定具体优惠政策标准或者具体优惠措施的" && !excepted && true then some "根据实际情况，按照激发市场主体活力，有利于纳税人的原则确定" else none
theorem rule_79443357d75e_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_79443357d75e_26 s c e stage).isSome = true ↔
    s = true ∧ c "法律、行政法规或者其他国家规定授权省人民政府或者省财政部门、税务机关在规定的优惠区间内细化确定具体优惠政策标准或者具体优惠措施的" = true ∧ e = false := by
  simp [check_79443357d75e_26, and_assoc, apply_ite Option.isSome]
example : check_79443357d75e_26 true (fun _ => true) false 0 = some "根据实际情况，按照激发市场主体活力，有利于纳税人的原则确定" := rfl
example : check_79443357d75e_26 true (fun _ => false) false 0 = none := rfl
example : check_79443357d75e_26 true (fun _ => true) true 0 = none := rfl
example : check_79443357d75e_26 false (fun _ => true) false 1 = none := rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十六条（节选）　在公办学校接受高中（中等职业学校）以上学历教育期间，在学习生活上给予必要的帮助，同等条件下，优先享受奖（助）学金和贷款。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8de74ae6bae2_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在公办学校接受高中（中等职业学校）以上学历教育期间" && !excepted && (stage == 2) then some "在学习生活上给予必要的帮助，同等条件下，优先享受奖（助）学金和贷款" else none
theorem rule_8de74ae6bae2_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8de74ae6bae2_36 s c e stage).isSome = true ↔
    s = true ∧ c "在公办学校接受高中（中等职业学校）以上学历教育期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8de74ae6bae2_36, and_assoc, apply_ite Option.isSome]
example : check_8de74ae6bae2_36 true (fun _ => true) false 2 = some "在学习生活上给予必要的帮助，同等条件下，优先享受奖（助）学金和贷款" := rfl
example : check_8de74ae6bae2_36 true (fun _ => false) false 2 = none := rfl
example : check_8de74ae6bae2_36 true (fun _ => true) true 2 = none := rfl
example : check_8de74ae6bae2_36 true (fun _ => true) false 0 = none := rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十二条（节选）　农民和农业生产经营组织从事农业机械生产作业的，享受国家和省规定的农业生产电价。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_479d8f8e07ee_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农民和农业生产经营组织从事农业机械生产作业的" && !excepted && true then some "享受国家和省规定的农业生产电价" else none
theorem rule_479d8f8e07ee_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_479d8f8e07ee_22 s c e stage).isSome = true ↔
    s = true ∧ c "农民和农业生产经营组织从事农业机械生产作业的" = true ∧ e = false := by
  simp [check_479d8f8e07ee_22, and_assoc, apply_ite Option.isSome]
example : check_479d8f8e07ee_22 true (fun _ => true) false 0 = some "享受国家和省规定的农业生产电价" := rfl
example : check_479d8f8e07ee_22 true (fun _ => false) false 0 = none := rfl
example : check_479d8f8e07ee_22 true (fun _ => true) true 0 = none := rfl
example : check_479d8f8e07ee_22 false (fun _ => true) false 1 = none := rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十条（节选）　代表视察时，要积极宣传宪法、法律、法规和人民代表大会及其常务委员会的决议、决定，密切联系群众，严格遵纪守法。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_79487aff9e8d_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "代表视察时" && !excepted && (stage == 2) then some "要积极宣传宪法、法律、法规和人民代表大会及其常务委员会的决议、决定，密切联系群众，严格遵纪守法" else none
theorem rule_79487aff9e8d_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_79487aff9e8d_20 s c e stage).isSome = true ↔
    s = true ∧ c "代表视察时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_79487aff9e8d_20, and_assoc, apply_ite Option.isSome]
example : check_79487aff9e8d_20 true (fun _ => true) false 2 = some "要积极宣传宪法、法律、法规和人民代表大会及其常务委员会的决议、决定，密切联系群众，严格遵纪守法" := rfl
example : check_79487aff9e8d_20 true (fun _ => false) false 2 = none := rfl
example : check_79487aff9e8d_20 true (fun _ => true) true 2 = none := rfl
example : check_79487aff9e8d_20 true (fun _ => true) false 0 = none := rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十七条（节选）　监察委员会、人民法院、人民检察院发现规范性文件存在问题，依法向制定机关提出监察建议、司法建议、检察建议的，同时抄送接受备案的人大常委会。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d76a9909748f_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "监察委员会、人民法院、人民检察院发现规范性文件存在问题，依法向制定机关提出监察建议、司法建议、检察建议的" && !excepted && true then some "同时抄送接受备案的人大常委会" else none
theorem rule_d76a9909748f_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d76a9909748f_37 s c e stage).isSome = true ↔
    s = true ∧ c "监察委员会、人民法院、人民检察院发现规范性文件存在问题，依法向制定机关提出监察建议、司法建议、检察建议的" = true ∧ e = false := by
  simp [check_d76a9909748f_37, and_assoc, apply_ite Option.isSome]
example : check_d76a9909748f_37 true (fun _ => true) false 0 = some "同时抄送接受备案的人大常委会" := rfl
example : check_d76a9909748f_37 true (fun _ => false) false 0 = none := rfl
example : check_d76a9909748f_37 true (fun _ => true) true 0 = none := rfl
example : check_d76a9909748f_37 false (fun _ => true) false 1 = none := rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十一条（节选）　土地使用者逾期未全部支付出让金的，出让方有权解除合同，定金不予返还，并可请求违约赔偿；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_169e13b00238_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地使用者逾期未全部支付出让金的" && !excepted && true then some "出让方有权解除合同，定金不予返还，并可请求违约赔偿" else none
theorem rule_169e13b00238_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_169e13b00238_21 s c e stage).isSome = true ↔
    s = true ∧ c "土地使用者逾期未全部支付出让金的" = true ∧ e = false := by
  simp [check_169e13b00238_21, and_assoc, apply_ite Option.isSome]
example : check_169e13b00238_21 true (fun _ => true) false 0 = some "出让方有权解除合同，定金不予返还，并可请求违约赔偿" := rfl
example : check_169e13b00238_21 true (fun _ => false) false 0 = none := rfl
example : check_169e13b00238_21 true (fun _ => true) true 0 = none := rfl
example : check_169e13b00238_21 false (fun _ => true) false 1 = none := rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十五条（节选）　土地使用权转让的，土地使用权出让合同和登记文件中所载明的权利、义务随之转移。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_169e13b00238_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地使用权转让的" && !excepted && true then some "土地使用权出让合同和登记文件中所载明的权利、义务随之转移" else none
theorem rule_169e13b00238_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_169e13b00238_25 s c e stage).isSome = true ↔
    s = true ∧ c "土地使用权转让的" = true ∧ e = false := by
  simp [check_169e13b00238_25, and_assoc, apply_ite Option.isSome]
example : check_169e13b00238_25 true (fun _ => true) false 0 = some "土地使用权出让合同和登记文件中所载明的权利、义务随之转移" := rfl
example : check_169e13b00238_25 true (fun _ => false) false 0 = none := rfl
example : check_169e13b00238_25 true (fun _ => true) true 0 = none := rfl
example : check_169e13b00238_25 false (fun _ => true) false 1 = none := rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十六条（节选）　土地使用权转让的，其地上建筑物、其他附着物所有权随之转让。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_169e13b00238_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地使用权转让的" && !excepted && true then some "其地上建筑物、其他附着物所有权随之转让" else none
theorem rule_169e13b00238_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_169e13b00238_26 s c e stage).isSome = true ↔
    s = true ∧ c "土地使用权转让的" = true ∧ e = false := by
  simp [check_169e13b00238_26, and_assoc, apply_ite Option.isSome]
example : check_169e13b00238_26 true (fun _ => true) false 0 = some "其地上建筑物、其他附着物所有权随之转让" := rfl
example : check_169e13b00238_26 true (fun _ => false) false 0 = none := rfl
example : check_169e13b00238_26 true (fun _ => true) true 0 = none := rfl
example : check_169e13b00238_26 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十九条（节选）　对依照本办法规定所作处理、处罚决定不服的，当事人可依法申请行政复议或者提起诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_40d2b33f9872_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对依照本办法规定所作处理、处罚决定不服的" && !excepted && true then some "当事人可依法申请行政复议或者提起诉讼" else none
theorem rule_40d2b33f9872_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_40d2b33f9872_39 s c e stage).isSome = true ↔
    s = true ∧ c "对依照本办法规定所作处理、处罚决定不服的" = true ∧ e = false := by
  simp [check_40d2b33f9872_39, and_assoc, apply_ite Option.isSome]
example : check_40d2b33f9872_39 true (fun _ => true) false 0 = some "当事人可依法申请行政复议或者提起诉讼" := rfl
example : check_40d2b33f9872_39 true (fun _ => false) false 0 = none := rfl
example : check_40d2b33f9872_39 true (fun _ => true) true 0 = none := rfl
example : check_40d2b33f9872_39 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十九条（节选）　在选民直接选举人民代表大会代表时，选区全体选民的过半数参加投票，选举有效。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e172c3ca7463_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在选民直接选举人民代表大会代表时" && !excepted && (stage == 2) then some "选区全体选民的过半数参加投票，选举有效" else none
theorem rule_e172c3ca7463_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e172c3ca7463_49 s c e stage).isSome = true ↔
    s = true ∧ c "在选民直接选举人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e172c3ca7463_49, and_assoc, apply_ite Option.isSome]
example : check_e172c3ca7463_49 true (fun _ => true) false 2 = some "选区全体选民的过半数参加投票，选举有效" := rfl
example : check_e172c3ca7463_49 true (fun _ => false) false 2 = none := rfl
example : check_e172c3ca7463_49 true (fun _ => true) true 2 = none := rfl
example : check_e172c3ca7463_49 true (fun _ => true) false 0 = none := rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十一条（节选）　当选人数不足应选名额的，不足的名额另行选举。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d2dd28b37cc8_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当选人数不足应选名额的" && !excepted && true then some "不足的名额另行选举" else none
theorem rule_d2dd28b37cc8_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d2dd28b37cc8_21 s c e stage).isSome = true ↔
    s = true ∧ c "当选人数不足应选名额的" = true ∧ e = false := by
  simp [check_d2dd28b37cc8_21, and_assoc, apply_ite Option.isSome]
example : check_d2dd28b37cc8_21 true (fun _ => true) false 0 = some "不足的名额另行选举" := rfl
example : check_d2dd28b37cc8_21 true (fun _ => false) false 0 = none := rfl
example : check_d2dd28b37cc8_21 true (fun _ => true) true 0 = none := rfl
example : check_d2dd28b37cc8_21 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十五条（节选）　居民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d2dd28b37cc8_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "居民委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_d2dd28b37cc8_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d2dd28b37cc8_25 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_d2dd28b37cc8_25, and_assoc, apply_ite Option.isSome]
example : check_d2dd28b37cc8_25 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_d2dd28b37cc8_25 true (fun _ => false) false 0 = none := rfl
example : check_d2dd28b37cc8_25 true (fun _ => true) true 0 = none := rfl
example : check_d2dd28b37cc8_25 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十九条（节选）　婚姻关系存续期间，男女双方对夫妻共同财产享有知情权。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cdbfca7e26ee_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "婚姻关系存续期间" && !excepted && (stage == 2) then some "男女双方对夫妻共同财产享有知情权" else none
theorem rule_cdbfca7e26ee_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cdbfca7e26ee_19 s c e stage).isSome = true ↔
    s = true ∧ c "婚姻关系存续期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_cdbfca7e26ee_19, and_assoc, apply_ite Option.isSome]
example : check_cdbfca7e26ee_19 true (fun _ => true) false 2 = some "男女双方对夫妻共同财产享有知情权" := rfl
example : check_cdbfca7e26ee_19 true (fun _ => false) false 2 = none := rfl
example : check_cdbfca7e26ee_19 true (fun _ => true) true 2 = none := rfl
example : check_cdbfca7e26ee_19 true (fun _ => true) false 0 = none := rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十五条（节选）　归侨、侨眷职工获准出境定居后，允许与其共同居住的直系亲属继续租用原居住的公房；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_89606e9ec8ea_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "归侨、侨眷职工获准出境定居后" && !excepted && (stage == 3) then some "允许与其共同居住的直系亲属继续租用原居住的公房" else none
theorem rule_89606e9ec8ea_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_89606e9ec8ea_25 s c e stage).isSome = true ↔
    s = true ∧ c "归侨、侨眷职工获准出境定居后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_89606e9ec8ea_25, and_assoc, apply_ite Option.isSome]
example : check_89606e9ec8ea_25 true (fun _ => true) false 3 = some "允许与其共同居住的直系亲属继续租用原居住的公房" := rfl
example : check_89606e9ec8ea_25 true (fun _ => false) false 3 = none := rfl
example : check_89606e9ec8ea_25 true (fun _ => true) true 3 = none := rfl
example : check_89606e9ec8ea_25 true (fun _ => true) false 0 = none := rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十一条（节选）　当选人数不足应选名额的，不足的名额另行选举。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d0c5150030bb_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当选人数不足应选名额的" && !excepted && true then some "不足的名额另行选举" else none
theorem rule_d0c5150030bb_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d0c5150030bb_31 s c e stage).isSome = true ↔
    s = true ∧ c "当选人数不足应选名额的" = true ∧ e = false := by
  simp [check_d0c5150030bb_31, and_assoc, apply_ite Option.isSome]
example : check_d0c5150030bb_31 true (fun _ => true) false 0 = some "不足的名额另行选举" := rfl
example : check_d0c5150030bb_31 true (fun _ => false) false 0 = none := rfl
example : check_d0c5150030bb_31 true (fun _ => true) true 0 = none := rfl
example : check_d0c5150030bb_31 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十六条（节选）　村民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d0c5150030bb_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_d0c5150030bb_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d0c5150030bb_36 s c e stage).isSome = true ↔
    s = true ∧ c "村民委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_d0c5150030bb_36, and_assoc, apply_ite Option.isSome]
example : check_d0c5150030bb_36 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_d0c5150030bb_36 true (fun _ => false) false 0 = none := rfl
example : check_d0c5150030bb_36 true (fun _ => true) true 0 = none := rfl
example : check_d0c5150030bb_36 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十六条（节选）　残疾人持残疾人证进入旅游景区旅游的，免收门票，视力、智力残疾人和一级二级肢体残疾人的一名陪护人员免收门票。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_69a281abd2c7_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "残疾人持残疾人证进入旅游景区旅游的" && !excepted && true then some "免收门票，视力、智力残疾人和一级二级肢体残疾人的一名陪护人员免收门票" else none
theorem rule_69a281abd2c7_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_69a281abd2c7_36 s c e stage).isSome = true ↔
    s = true ∧ c "残疾人持残疾人证进入旅游景区旅游的" = true ∧ e = false := by
  simp [check_69a281abd2c7_36, and_assoc, apply_ite Option.isSome]
example : check_69a281abd2c7_36 true (fun _ => true) false 0 = some "免收门票，视力、智力残疾人和一级二级肢体残疾人的一名陪护人员免收门票" := rfl
example : check_69a281abd2c7_36 true (fun _ => false) false 0 = none := rfl
example : check_69a281abd2c7_36 true (fun _ => true) true 0 = none := rfl
example : check_69a281abd2c7_36 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第二十五条（节选）　国家未规定由管理矿山企业主管部门部门颁发矿长资格证书的，由劳动行政主管部门对矿长及主管安全、生产、技术的副矿长进行安全考核，具备安全专业知识，具有领导安全生产和处理矿山事故能力的，发给矿长安全资格证书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ecc53321c72_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家未规定由管理矿山企业主管部门部门颁发矿长资格证书的，由劳动行政主管部门对矿长及主管安全、生产、技术的副矿长进行安全考核，具备安全专业知识，具有领导安全生产和处理矿山事故能力的" && !excepted && true then some "发给矿长安全资格证书" else none
theorem rule_6ecc53321c72_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ecc53321c72_25 s c e stage).isSome = true ↔
    s = true ∧ c "国家未规定由管理矿山企业主管部门部门颁发矿长资格证书的，由劳动行政主管部门对矿长及主管安全、生产、技术的副矿长进行安全考核，具备安全专业知识，具有领导安全生产和处理矿山事故能力的" = true ∧ e = false := by
  simp [check_6ecc53321c72_25, and_assoc, apply_ite Option.isSome]
example : check_6ecc53321c72_25 true (fun _ => true) false 0 = some "发给矿长安全资格证书" := rfl
example : check_6ecc53321c72_25 true (fun _ => false) false 0 = none := rfl
example : check_6ecc53321c72_25 true (fun _ => true) true 0 = none := rfl
example : check_6ecc53321c72_25 false (fun _ => true) false 1 = none := rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十九条（节选）　申请个体采矿的，采矿权申请人应持申请书和符合要求的矿区范围图、相应的地质资料、矿产资源开采利用方案、资质条件证明、安全生产条件和环境保护方案，直接到当地县级地质矿产管理部门申请登记，办理采矿许可证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_82a48a07c49f_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "申请个体采矿的" && !excepted && true then some "采矿权申请人应持申请书和符合要求的矿区范围图、相应的地质资料、矿产资源开采利用方案、资质条件证明、安全生产条件和环境保护方案，直接到当地县级地质矿产管理部门申请登记，办理采矿许可证" else none
theorem rule_82a48a07c49f_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_82a48a07c49f_29 s c e stage).isSome = true ↔
    s = true ∧ c "申请个体采矿的" = true ∧ e = false := by
  simp [check_82a48a07c49f_29, and_assoc, apply_ite Option.isSome]
example : check_82a48a07c49f_29 true (fun _ => true) false 0 = some "采矿权申请人应持申请书和符合要求的矿区范围图、相应的地质资料、矿产资源开采利用方案、资质条件证明、安全生产条件和环境保护方案，直接到当地县级地质矿产管理部门申请登记，办理采矿许可证" := rfl
example : check_82a48a07c49f_29 true (fun _ => false) false 0 = none := rfl
example : check_82a48a07c49f_29 true (fun _ => true) true 0 = none := rfl
example : check_82a48a07c49f_29 false (fun _ => true) false 1 = none := rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十五条（节选）　基层工会具备法律规定的法人条件的，经县级以上地方总工会登记，依法取得社会团体法人资格，其工会主席为法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7ed7c9915be5_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会具备法律规定的法人条件的" && !excepted && true then some "经县级以上地方总工会登记，依法取得社会团体法人资格，其工会主席为法定代表人" else none
theorem rule_7ed7c9915be5_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7ed7c9915be5_15 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会具备法律规定的法人条件的" = true ∧ e = false := by
  simp [check_7ed7c9915be5_15, and_assoc, apply_ite Option.isSome]
example : check_7ed7c9915be5_15 true (fun _ => true) false 0 = some "经县级以上地方总工会登记，依法取得社会团体法人资格，其工会主席为法定代表人" := rfl
example : check_7ed7c9915be5_15 true (fun _ => false) false 0 = none := rfl
example : check_7ed7c9915be5_15 true (fun _ => true) true 0 = none := rfl
example : check_7ed7c9915be5_15 false (fun _ => true) false 1 = none := rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十四条（节选）　工伤职工已经评定伤残等级并经劳动能力鉴定委员会确认需要生活护理的，从工伤保险基金按月支付生活护理费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c347c7af640_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "工伤职工已经评定伤残等级并经劳动能力鉴定委员会确认需要生活护理的" && !excepted && true then some "从工伤保险基金按月支付生活护理费" else none
theorem rule_8c347c7af640_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c347c7af640_34 s c e stage).isSome = true ↔
    s = true ∧ c "工伤职工已经评定伤残等级并经劳动能力鉴定委员会确认需要生活护理的" = true ∧ e = false := by
  simp [check_8c347c7af640_34, and_assoc, apply_ite Option.isSome]
example : check_8c347c7af640_34 true (fun _ => true) false 0 = some "从工伤保险基金按月支付生活护理费" := rfl
example : check_8c347c7af640_34 true (fun _ => false) false 0 = none := rfl
example : check_8c347c7af640_34 true (fun _ => true) true 0 = none := rfl
example : check_8c347c7af640_34 false (fun _ => true) false 1 = none := rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十八条（节选）　距法定退休年龄不足一年的，按一次性伤残就业补助金的百分之十支付；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c347c7af640_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "距法定退休年龄不足一年的" && !excepted && true then some "按一次性伤残就业补助金的百分之十支付" else none
theorem rule_8c347c7af640_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c347c7af640_38 s c e stage).isSome = true ↔
    s = true ∧ c "距法定退休年龄不足一年的" = true ∧ e = false := by
  simp [check_8c347c7af640_38, and_assoc, apply_ite Option.isSome]
example : check_8c347c7af640_38 true (fun _ => true) false 0 = some "按一次性伤残就业补助金的百分之十支付" := rfl
example : check_8c347c7af640_38 true (fun _ => false) false 0 = none := rfl
example : check_8c347c7af640_38 true (fun _ => true) true 0 = none := rfl
example : check_8c347c7af640_38 false (fun _ => true) false 1 = none := rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第四十条（节选）　建设工程因用户使用不当或者发生超过设计防范标准的地震、洪水等不可抗力造成损坏的，勘察、设计、施工、监理单位不承担质量保修责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_904001405ac8_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设工程因用户使用不当或者发生超过设计防范标准的地震、洪水等不可抗力造成损坏的" && !excepted && true then some "勘察、设计、施工、监理单位不承担质量保修责任" else none
theorem rule_904001405ac8_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_904001405ac8_40 s c e stage).isSome = true ↔
    s = true ∧ c "建设工程因用户使用不当或者发生超过设计防范标准的地震、洪水等不可抗力造成损坏的" = true ∧ e = false := by
  simp [check_904001405ac8_40, and_assoc, apply_ite Option.isSome]
example : check_904001405ac8_40 true (fun _ => true) false 0 = some "勘察、设计、施工、监理单位不承担质量保修责任" := rfl
example : check_904001405ac8_40 true (fun _ => false) false 0 = none := rfl
example : check_904001405ac8_40 true (fun _ => true) true 0 = none := rfl
example : check_904001405ac8_40 false (fun _ => true) false 1 = none := rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第四十三条（节选）　建设工程在设计寿命年限内出现重大质量事故的，其工程质量的行政领导责任人，建设单位的主管责任人，勘察、设计、施工、监理等单位的法定代表人，不管调到哪里工作，担任什么职务，都要追究相应的行政和法律责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_904001405ac8_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设工程在设计寿命年限内出现重大质量事故的" && !excepted && true then some "其工程质量的行政领导责任人，建设单位的主管责任人，勘察、设计、施工、监理等单位的法定代表人，不管调到哪里工作，担任什么职务，都要追究相应的行政和法律责任" else none
theorem rule_904001405ac8_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_904001405ac8_43 s c e stage).isSome = true ↔
    s = true ∧ c "建设工程在设计寿命年限内出现重大质量事故的" = true ∧ e = false := by
  simp [check_904001405ac8_43, and_assoc, apply_ite Option.isSome]
example : check_904001405ac8_43 true (fun _ => true) false 0 = some "其工程质量的行政领导责任人，建设单位的主管责任人，勘察、设计、施工、监理等单位的法定代表人，不管调到哪里工作，担任什么职务，都要追究相应的行政和法律责任" := rfl
example : check_904001405ac8_43 true (fun _ => false) false 0 = none := rfl
example : check_904001405ac8_43 true (fun _ => true) true 0 = none := rfl
example : check_904001405ac8_43 false (fun _ => true) false 1 = none := rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十一条（节选）　已被普通高等学校录取或者正在普通高等学校就学的学生，被批准服现役的，服现役期间保留入学资格或者学籍，退出现役后两年内允许入学或者复学。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_84b20201eed3_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已被普通高等学校录取或者正在普通高等学校就学的学生，被批准服现役的" && !excepted && true then some "服现役期间保留入学资格或者学籍，退出现役后两年内允许入学或者复学" else none
theorem rule_84b20201eed3_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_84b20201eed3_41 s c e stage).isSome = true ↔
    s = true ∧ c "已被普通高等学校录取或者正在普通高等学校就学的学生，被批准服现役的" = true ∧ e = false := by
  simp [check_84b20201eed3_41, and_assoc, apply_ite Option.isSome]
example : check_84b20201eed3_41 true (fun _ => true) false 0 = some "服现役期间保留入学资格或者学籍，退出现役后两年内允许入学或者复学" := rfl
example : check_84b20201eed3_41 true (fun _ => false) false 0 = none := rfl
example : check_84b20201eed3_41 true (fun _ => true) true 0 = none := rfl
example : check_84b20201eed3_41 false (fun _ => true) false 1 = none := rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第五十条（节选）　违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务，经相关行政执法部门同意并完成相应社会服务的，可以依法从轻、减轻或者免予罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ac54bbdeaf28_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务，经相关行政执法部门同意并完成相应社会服务的" && !excepted && true then some "可以依法从轻、减轻或者免予罚款" else none
theorem rule_ac54bbdeaf28_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ac54bbdeaf28_50 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务，经相关行政执法部门同意并完成相应社会服务的" = true ∧ e = false := by
  simp [check_ac54bbdeaf28_50, and_assoc, apply_ite Option.isSome]
example : check_ac54bbdeaf28_50 true (fun _ => true) false 0 = some "可以依法从轻、减轻或者免予罚款" := rfl
example : check_ac54bbdeaf28_50 true (fun _ => false) false 0 = none := rfl
example : check_ac54bbdeaf28_50 true (fun _ => true) true 0 = none := rfl
example : check_ac54bbdeaf28_50 false (fun _ => true) false 1 = none := rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十三条（节选）　劳动部门在办理暂住人口就业证明时，应核查暂住证。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97a24fc89460_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "劳动部门在办理暂住人口就业证明时" && !excepted && (stage == 2) then some "应核查暂住证" else none
theorem rule_97a24fc89460_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97a24fc89460_13 s c e stage).isSome = true ↔
    s = true ∧ c "劳动部门在办理暂住人口就业证明时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_97a24fc89460_13, and_assoc, apply_ite Option.isSome]
example : check_97a24fc89460_13 true (fun _ => true) false 2 = some "应核查暂住证" := rfl
example : check_97a24fc89460_13 true (fun _ => false) false 2 = none := rfl
example : check_97a24fc89460_13 true (fun _ => true) true 2 = none := rfl
example : check_97a24fc89460_13 true (fun _ => true) false 0 = none := rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十五条（节选）　工商行政管理部门对暂住人口颁发营业执照、进场交易证（摊位证）时，应核查暂住证。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97a24fc89460_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "工商行政管理部门对暂住人口颁发营业执照、进场交易证（摊位证）时" && !excepted && (stage == 2) then some "应核查暂住证" else none
theorem rule_97a24fc89460_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97a24fc89460_15 s c e stage).isSome = true ↔
    s = true ∧ c "工商行政管理部门对暂住人口颁发营业执照、进场交易证（摊位证）时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_97a24fc89460_15, and_assoc, apply_ite Option.isSome]
example : check_97a24fc89460_15 true (fun _ => true) false 2 = some "应核查暂住证" := rfl
example : check_97a24fc89460_15 true (fun _ => false) false 2 = none := rfl
example : check_97a24fc89460_15 true (fun _ => true) true 2 = none := rfl
example : check_97a24fc89460_15 true (fun _ => true) false 0 = none := rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十六条（节选）　卫生部门对从事饮食服务行业的暂住人员进行健康检查和颁发卫生许可证时，应核查暂住证。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97a24fc89460_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "卫生部门对从事饮食服务行业的暂住人员进行健康检查和颁发卫生许可证时" && !excepted && (stage == 2) then some "应核查暂住证" else none
theorem rule_97a24fc89460_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97a24fc89460_16 s c e stage).isSome = true ↔
    s = true ∧ c "卫生部门对从事饮食服务行业的暂住人员进行健康检查和颁发卫生许可证时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_97a24fc89460_16, and_assoc, apply_ite Option.isSome]
example : check_97a24fc89460_16 true (fun _ => true) false 2 = some "应核查暂住证" := rfl
example : check_97a24fc89460_16 true (fun _ => false) false 2 = none := rfl
example : check_97a24fc89460_16 true (fun _ => true) true 2 = none := rfl
example : check_97a24fc89460_16 true (fun _ => true) false 0 = none := rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十条（节选）　专项维修资金的使用，经业主大会依法决定，可以根据维修范围以单元(栋)为单位进行表决，也可以采取异议表决，即持不同意见的业主专有部分占建筑物总面积三分之一以下且占总人数三分之一以下的，视为表决通过。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f97e84ca3def_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "专项维修资金的使用，经业主大会依法决定，可以根据维修范围以单元(栋)为单位进行表决，也可以采取异议表决，即持不同意见的业主专有部分占建筑物总面积三分之一以下且占总人数三分之一以下的" && !excepted && true then some "视为表决通过" else none
theorem rule_f97e84ca3def_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f97e84ca3def_70 s c e stage).isSome = true ↔
    s = true ∧ c "专项维修资金的使用，经业主大会依法决定，可以根据维修范围以单元(栋)为单位进行表决，也可以采取异议表决，即持不同意见的业主专有部分占建筑物总面积三分之一以下且占总人数三分之一以下的" = true ∧ e = false := by
  simp [check_f97e84ca3def_70, and_assoc, apply_ite Option.isSome]
example : check_f97e84ca3def_70 true (fun _ => true) false 0 = some "视为表决通过" := rfl
example : check_f97e84ca3def_70 true (fun _ => false) false 0 = none := rfl
example : check_f97e84ca3def_70 true (fun _ => true) true 0 = none := rfl
example : check_f97e84ca3def_70 false (fun _ => true) false 1 = none := rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十六条（节选）　尚未进行登记的，暂时按照测绘机构的实测面积计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f97e84ca3def_96 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "尚未进行登记的" && !excepted && true then some "暂时按照测绘机构的实测面积计算" else none
theorem rule_f97e84ca3def_96 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f97e84ca3def_96 s c e stage).isSome = true ↔
    s = true ∧ c "尚未进行登记的" = true ∧ e = false := by
  simp [check_f97e84ca3def_96, and_assoc, apply_ite Option.isSome]
example : check_f97e84ca3def_96 true (fun _ => true) false 0 = some "暂时按照测绘机构的实测面积计算" := rfl
example : check_f97e84ca3def_96 true (fun _ => false) false 0 = none := rfl
example : check_f97e84ca3def_96 true (fun _ => true) true 0 = none := rfl
example : check_f97e84ca3def_96 false (fun _ => true) false 1 = none := rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第十六条（节选）　在应对自然灾害、事故灾难、公共卫生事件和社会安全事件等重大突发公共事件期间，用于特定区域应急保障、物资配送、餐饮服务等的一次性塑料制品不适用本规定有关禁限规定。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ac3f254e8c13_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在应对自然灾害、事故灾难、公共卫生事件和社会安全事件等重大突发公共事件期间" && !excepted && (stage == 2) then some "用于特定区域应急保障、物资配送、餐饮服务等的一次性塑料制品不适用本规定有关禁限规定" else none
theorem rule_ac3f254e8c13_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ac3f254e8c13_16 s c e stage).isSome = true ↔
    s = true ∧ c "在应对自然灾害、事故灾难、公共卫生事件和社会安全事件等重大突发公共事件期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ac3f254e8c13_16, and_assoc, apply_ite Option.isSome]
example : check_ac3f254e8c13_16 true (fun _ => true) false 2 = some "用于特定区域应急保障、物资配送、餐饮服务等的一次性塑料制品不适用本规定有关禁限规定" := rfl
example : check_ac3f254e8c13_16 true (fun _ => false) false 2 = none := rfl
example : check_ac3f254e8c13_16 true (fun _ => true) true 2 = none := rfl
example : check_ac3f254e8c13_16 true (fun _ => true) false 0 = none := rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十六条（节选）　用人单位与职工订立有集体合同的，务工人员享有和履行集体合同规定的权利和义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_22cf6d0080c0_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位与职工订立有集体合同的" && !excepted && true then some "务工人员享有和履行集体合同规定的权利和义务" else none
theorem rule_22cf6d0080c0_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_22cf6d0080c0_16 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位与职工订立有集体合同的" = true ∧ e = false := by
  simp [check_22cf6d0080c0_16, and_assoc, apply_ite Option.isSome]
example : check_22cf6d0080c0_16 true (fun _ => true) false 0 = some "务工人员享有和履行集体合同规定的权利和义务" := rfl
example : check_22cf6d0080c0_16 true (fun _ => false) false 0 = none := rfl
example : check_22cf6d0080c0_16 true (fun _ => true) true 0 = none := rfl
example : check_22cf6d0080c0_16 false (fun _ => true) false 1 = none := rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十九条（节选）　机动车在狭窄道路上会车时，有条件让行的车辆应当避让没有条件让行的车辆，后进入该路段的车辆应当避让先进入该路段的车辆。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3964195a0ce9_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "机动车在狭窄道路上会车时" && !excepted && (stage == 2) then some "有条件让行的车辆应当避让没有条件让行的车辆，后进入该路段的车辆应当避让先进入该路段的车辆" else none
theorem rule_3964195a0ce9_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3964195a0ce9_29 s c e stage).isSome = true ↔
    s = true ∧ c "机动车在狭窄道路上会车时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_3964195a0ce9_29, and_assoc, apply_ite Option.isSome]
example : check_3964195a0ce9_29 true (fun _ => true) false 2 = some "有条件让行的车辆应当避让没有条件让行的车辆，后进入该路段的车辆应当避让先进入该路段的车辆" := rfl
example : check_3964195a0ce9_29 true (fun _ => false) false 2 = none := rfl
example : check_3964195a0ce9_29 true (fun _ => true) true 2 = none := rfl
example : check_3964195a0ce9_29 true (fun _ => true) false 0 = none := rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十四条（节选）　交通事故的损失是由非机动车驾驶人、行人故意造成的，机动车一方不承担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3964195a0ce9_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交通事故的损失是由非机动车驾驶人、行人故意造成的" && !excepted && true then some "机动车一方不承担赔偿责任" else none
theorem rule_3964195a0ce9_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3964195a0ce9_44 s c e stage).isSome = true ↔
    s = true ∧ c "交通事故的损失是由非机动车驾驶人、行人故意造成的" = true ∧ e = false := by
  simp [check_3964195a0ce9_44, and_assoc, apply_ite Option.isSome]
example : check_3964195a0ce9_44 true (fun _ => true) false 0 = some "机动车一方不承担赔偿责任" := rfl
example : check_3964195a0ce9_44 true (fun _ => false) false 0 = none := rfl
example : check_3964195a0ce9_44 true (fun _ => true) true 0 = none := rfl
example : check_3964195a0ce9_44 false (fun _ => true) false 1 = none := rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十四条（节选）　县级以上人民政府负责人或者受人民政府委托的审计机关负责人应当在每年年底前，向本级人民代表大会常务委员会作关于审计查出问题整改情况的报告。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cf2a0aa1c7dd_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府负责人或者受人民政府委托的审计机关负责人应当在每年年底前" && !excepted && (stage == 1) then some "向本级人民代表大会常务委员会作关于审计查出问题整改情况的报告" else none
theorem rule_cf2a0aa1c7dd_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cf2a0aa1c7dd_44 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府负责人或者受人民政府委托的审计机关负责人应当在每年年底前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_cf2a0aa1c7dd_44, and_assoc, apply_ite Option.isSome]
example : check_cf2a0aa1c7dd_44 true (fun _ => true) false 1 = some "向本级人民代表大会常务委员会作关于审计查出问题整改情况的报告" := rfl
example : check_cf2a0aa1c7dd_44 true (fun _ => false) false 1 = none := rfl
example : check_cf2a0aa1c7dd_44 true (fun _ => true) true 1 = none := rfl
example : check_cf2a0aa1c7dd_44 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
