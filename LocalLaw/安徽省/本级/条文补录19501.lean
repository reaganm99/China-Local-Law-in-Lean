import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第四十六条（节选）　经营性人力资源服务机构应当在每年3月底前，向登记注册地设区的市或者县（市、区）人民政府人力资源社会保障行政部门提交经营情况年度报告，并对报告的真实性、合法性负责。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9979e6132a52_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "经营性人力资源服务机构应当在每年3月底前" && !excepted && (stage == 1) then some "向登记注册地设区的市或者县（市、区）人民政府人力资源社会保障行政部门提交经营情况年度报告，并对报告的真实性、合法性负责" else none
theorem rule_9979e6132a52_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9979e6132a52_46 s c e stage).isSome = true ↔
    s = true ∧ c "经营性人力资源服务机构应当在每年3月底前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_9979e6132a52_46, and_assoc, apply_ite Option.isSome]
example : check_9979e6132a52_46 true (fun _ => true) false 1 = some "向登记注册地设区的市或者县（市、区）人民政府人力资源社会保障行政部门提交经营情况年度报告，并对报告的真实性、合法性负责" := rfl
example : check_9979e6132a52_46 true (fun _ => false) false 1 = none := rfl
example : check_9979e6132a52_46 true (fun _ => true) true 1 = none := rfl
example : check_9979e6132a52_46 true (fun _ => true) false 0 = none := rfl

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第四条（节选）　省人大及其常委会会议的时间、地点和建议会议审议的主要议题应当于会议召开7日前，在新闻媒体上公布。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0d81353fb96d_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人大及其常委会会议的时间、地点和建议会议审议的主要议题应当于会议召开7日前" && !excepted && (stage == 1) then some "在新闻媒体上公布" else none
theorem rule_0d81353fb96d_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0d81353fb96d_4 s c e stage).isSome = true ↔
    s = true ∧ c "省人大及其常委会会议的时间、地点和建议会议审议的主要议题应当于会议召开7日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_0d81353fb96d_4, and_assoc, apply_ite Option.isSome]
example : check_0d81353fb96d_4 true (fun _ => true) false 1 = some "在新闻媒体上公布" := rfl
example : check_0d81353fb96d_4 true (fun _ => false) false 1 = none := rfl
example : check_0d81353fb96d_4 true (fun _ => true) true 1 = none := rfl
example : check_0d81353fb96d_4 true (fun _ => true) false 0 = none := rfl

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第五条（节选）　公民申请旁听省人大及其常委会会议，应当持本人身份证和单位或者村（居）民委员会介绍信于会议召开３日前，到省人大常委会办公厅办理登记，路途较远或者交通不便的可以在会议召开５日前，以信函或者传真形式提交申请和身份证、介绍信复印件，经同意后，在会议召开前，持申请材料到省人大常委会办公厅办理登记，领取旁听证。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0d81353fb96d_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公民申请旁听省人大及其常委会会议，应当持本人身份证和单位或者村（居）民委员会介绍信于会议召开３日前，到省人大常委会办公厅办理登记，路途较远或者交通不便的可以在会议召开５日前，以信函或者传真形式提交申请和身份证、介绍信复印件，经同意后，在会议召开前" && !excepted && (stage == 1) then some "持申请材料到省人大常委会办公厅办理登记，领取旁听证" else none
theorem rule_0d81353fb96d_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0d81353fb96d_5 s c e stage).isSome = true ↔
    s = true ∧ c "公民申请旁听省人大及其常委会会议，应当持本人身份证和单位或者村（居）民委员会介绍信于会议召开３日前，到省人大常委会办公厅办理登记，路途较远或者交通不便的可以在会议召开５日前，以信函或者传真形式提交申请和身份证、介绍信复印件，经同意后，在会议召开前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_0d81353fb96d_5, and_assoc, apply_ite Option.isSome]
example : check_0d81353fb96d_5 true (fun _ => true) false 1 = some "持申请材料到省人大常委会办公厅办理登记，领取旁听证" := rfl
example : check_0d81353fb96d_5 true (fun _ => false) false 1 = none := rfl
example : check_0d81353fb96d_5 true (fun _ => true) true 1 = none := rfl
example : check_0d81353fb96d_5 true (fun _ => true) false 0 = none := rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十六条（节选）　省人民政府、省高级人民法院和省人民检察院所属机构撤销的，原由省人民代表大会常务委员会任命的工作人员的职务，由省人民政府、省高级人民法院和省人民检察院分别报常务委员会注销，不再提请免职。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_71f958398023_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人民政府、省高级人民法院和省人民检察院所属机构撤销的" && !excepted && true then some "原由省人民代表大会常务委员会任命的工作人员的职务，由省人民政府、省高级人民法院和省人民检察院分别报常务委员会注销，不再提请免职" else none
theorem rule_71f958398023_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_71f958398023_16 s c e stage).isSome = true ↔
    s = true ∧ c "省人民政府、省高级人民法院和省人民检察院所属机构撤销的" = true ∧ e = false := by
  simp [check_71f958398023_16, and_assoc, apply_ite Option.isSome]
example : check_71f958398023_16 true (fun _ => true) false 0 = some "原由省人民代表大会常务委员会任命的工作人员的职务，由省人民政府、省高级人民法院和省人民检察院分别报常务委员会注销，不再提请免职" := rfl
example : check_71f958398023_16 true (fun _ => false) false 0 = none := rfl
example : check_71f958398023_16 true (fun _ => true) true 0 = none := rfl
example : check_71f958398023_16 false (fun _ => true) false 1 = none := rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十八条（节选）　拟提请常务委员会会议审议的议案和报告，一般应当在常务委员会会议举行二十日前，报送常务委员会办公厅。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2ae63ddb6c9a_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "拟提请常务委员会会议审议的议案和报告，一般应当在常务委员会会议举行二十日前" && !excepted && (stage == 1) then some "报送常务委员会办公厅" else none
theorem rule_2ae63ddb6c9a_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2ae63ddb6c9a_18 s c e stage).isSome = true ↔
    s = true ∧ c "拟提请常务委员会会议审议的议案和报告，一般应当在常务委员会会议举行二十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_2ae63ddb6c9a_18, and_assoc, apply_ite Option.isSome]
example : check_2ae63ddb6c9a_18 true (fun _ => true) false 1 = some "报送常务委员会办公厅" := rfl
example : check_2ae63ddb6c9a_18 true (fun _ => false) false 1 = none := rfl
example : check_2ae63ddb6c9a_18 true (fun _ => true) true 1 = none := rfl
example : check_2ae63ddb6c9a_18 true (fun _ => true) false 0 = none := rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第五十九条（节选）　对财政资金支持的战略性新兴产业集聚发展有关项目，未取得预期成果或者效益，实施主体已经履行应尽职责的，经主管部门组织专家评审后，可以终止该项目，免于追究实施主体相关责任。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7e7f5cd456b2_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对财政资金支持的战略性新兴产业集聚发展有关项目，未取得预期成果或者效益，实施主体已经履行应尽职责的，经主管部门组织专家评审后" && !excepted && (stage == 3) then some "可以终止该项目，免于追究实施主体相关责任" else none
theorem rule_7e7f5cd456b2_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7e7f5cd456b2_59 s c e stage).isSome = true ↔
    s = true ∧ c "对财政资金支持的战略性新兴产业集聚发展有关项目，未取得预期成果或者效益，实施主体已经履行应尽职责的，经主管部门组织专家评审后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_7e7f5cd456b2_59, and_assoc, apply_ite Option.isSome]
example : check_7e7f5cd456b2_59 true (fun _ => true) false 3 = some "可以终止该项目，免于追究实施主体相关责任" := rfl
example : check_7e7f5cd456b2_59 true (fun _ => false) false 3 = none := rfl
example : check_7e7f5cd456b2_59 true (fun _ => true) true 3 = none := rfl
example : check_7e7f5cd456b2_59 true (fun _ => true) false 0 = none := rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第十二条（节选）　水泥、预拌混凝土、预拌砂浆生产企业利用固体废弃物达到国家规定要求的，享受国家规定的资源综合利用税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ac211aa3058c_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水泥、预拌混凝土、预拌砂浆生产企业利用固体废弃物达到国家规定要求的" && !excepted && true then some "享受国家规定的资源综合利用税收优惠" else none
theorem rule_ac211aa3058c_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ac211aa3058c_12 s c e stage).isSome = true ↔
    s = true ∧ c "水泥、预拌混凝土、预拌砂浆生产企业利用固体废弃物达到国家规定要求的" = true ∧ e = false := by
  simp [check_ac211aa3058c_12, and_assoc, apply_ite Option.isSome]
example : check_ac211aa3058c_12 true (fun _ => true) false 0 = some "享受国家规定的资源综合利用税收优惠" := rfl
example : check_ac211aa3058c_12 true (fun _ => false) false 0 = none := rfl
example : check_ac211aa3058c_12 true (fun _ => true) true 0 = none := rfl
example : check_ac211aa3058c_12 false (fun _ => true) false 1 = none := rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第三十一条（节选）　研究开发机构、高等院校和国有企业科技成果通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并公示的，单位负责人及相关人员在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b856d81d772a_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "研究开发机构、高等院校和国有企业科技成果通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并公示的" && !excepted && true then some "单位负责人及相关人员在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" else none
theorem rule_b856d81d772a_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b856d81d772a_31 s c e stage).isSome = true ↔
    s = true ∧ c "研究开发机构、高等院校和国有企业科技成果通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并公示的" = true ∧ e = false := by
  simp [check_b856d81d772a_31, and_assoc, apply_ite Option.isSome]
example : check_b856d81d772a_31 true (fun _ => true) false 0 = some "单位负责人及相关人员在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" := rfl
example : check_b856d81d772a_31 true (fun _ => false) false 0 = none := rfl
example : check_b856d81d772a_31 true (fun _ => true) true 0 = none := rfl
example : check_b856d81d772a_31 false (fun _ => true) false 1 = none := rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第三十七条（节选）　政府设立的研究开发机构、高等院校实施科技成果转化所获收益，全部留归单位，纳入单位预算，不上缴国库，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科技研发与成果转化等相关工作，并对技术转移机构的运行和发展给予保障。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b856d81d772a_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "政府设立的研究开发机构、高等院校实施科技成果转化所获收益，全部留归单位，纳入单位预算，不上缴国库，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科技研发与成果转化等相关工作，并对技术转移机构的运行和发展给予保障" else none
theorem rule_b856d81d772a_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b856d81d772a_37 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的研究开发机构、高等院校实施科技成果转化所获收益，全部留归单位，纳入单位预算，不上缴国库，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b856d81d772a_37, and_assoc, apply_ite Option.isSome]
example : check_b856d81d772a_37 true (fun _ => true) false 3 = some "主要用于科技研发与成果转化等相关工作，并对技术转移机构的运行和发展给予保障" := rfl
example : check_b856d81d772a_37 true (fun _ => false) false 3 = none := rfl
example : check_b856d81d772a_37 true (fun _ => true) true 3 = none := rfl
example : check_b856d81d772a_37 true (fun _ => true) false 0 = none := rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十一条（节选）　新型墙体材料生产项目符合国家产业政策的，自然资源部门按照有关政策优先安排建设项目用地。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f331111242ed_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新型墙体材料生产项目符合国家产业政策的" && !excepted && true then some "自然资源部门按照有关政策优先安排建设项目用地" else none
theorem rule_f331111242ed_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f331111242ed_11 s c e stage).isSome = true ↔
    s = true ∧ c "新型墙体材料生产项目符合国家产业政策的" = true ∧ e = false := by
  simp [check_f331111242ed_11, and_assoc, apply_ite Option.isSome]
example : check_f331111242ed_11 true (fun _ => true) false 0 = some "自然资源部门按照有关政策优先安排建设项目用地" := rfl
example : check_f331111242ed_11 true (fun _ => false) false 0 = none := rfl
example : check_f331111242ed_11 true (fun _ => true) true 0 = none := rfl
example : check_f331111242ed_11 false (fun _ => true) false 1 = none := rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第六十四条（节选）　常务委员会对应当进行法律监督的事项没有监督的，上一级常务委员会应当责成其履行监督职责，常务委员会应当将履行监督职责情况向上一级常务委员会报告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4c700194e7f5_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "常务委员会对应当进行法律监督的事项没有监督的" && !excepted && true then some "上一级常务委员会应当责成其履行监督职责，常务委员会应当将履行监督职责情况向上一级常务委员会报告" else none
theorem rule_4c700194e7f5_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4c700194e7f5_64 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会对应当进行法律监督的事项没有监督的" = true ∧ e = false := by
  simp [check_4c700194e7f5_64, and_assoc, apply_ite Option.isSome]
example : check_4c700194e7f5_64 true (fun _ => true) false 0 = some "上一级常务委员会应当责成其履行监督职责，常务委员会应当将履行监督职责情况向上一级常务委员会报告" := rfl
example : check_4c700194e7f5_64 true (fun _ => false) false 0 = none := rfl
example : check_4c700194e7f5_64 true (fun _ => true) true 0 = none := rfl
example : check_4c700194e7f5_64 false (fun _ => true) false 1 = none := rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十二条（节选）　制定机关根据审查意见，同意对规范性文件予以修改或者废止，并书面提出明确处理计划和时限的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b59bc37483d7_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见，同意对规范性文件予以修改或者废止，并书面提出明确处理计划和时限的" && !excepted && true then some "审查中止" else none
theorem rule_b59bc37483d7_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b59bc37483d7_32 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见，同意对规范性文件予以修改或者废止，并书面提出明确处理计划和时限的" = true ∧ e = false := by
  simp [check_b59bc37483d7_32, and_assoc, apply_ite Option.isSome]
example : check_b59bc37483d7_32 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_b59bc37483d7_32 true (fun _ => false) false 0 = none := rfl
example : check_b59bc37483d7_32 true (fun _ => true) true 0 = none := rfl
example : check_b59bc37483d7_32 false (fun _ => true) false 1 = none := rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十八条（节选）　一个选区应选代表超过三名的，选举无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8238333422ae_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "一个选区应选代表超过三名的" && !excepted && true then some "选举无效" else none
theorem rule_8238333422ae_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8238333422ae_18 s c e stage).isSome = true ↔
    s = true ∧ c "一个选区应选代表超过三名的" = true ∧ e = false := by
  simp [check_8238333422ae_18, and_assoc, apply_ite Option.isSome]
example : check_8238333422ae_18 true (fun _ => true) false 0 = some "选举无效" := rfl
example : check_8238333422ae_18 true (fun _ => false) false 0 = none := rfl
example : check_8238333422ae_18 true (fun _ => true) true 0 = none := rfl
example : check_8238333422ae_18 false (fun _ => true) false 1 = none := rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十三条（节选）　对选民经登记后迁出原选区的，列入新迁入的选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8238333422ae_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民经登记后迁出原选区的" && !excepted && true then some "列入新迁入的选区的选民名单" else none
theorem rule_8238333422ae_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8238333422ae_23 s c e stage).isSome = true ↔
    s = true ∧ c "对选民经登记后迁出原选区的" = true ∧ e = false := by
  simp [check_8238333422ae_23, and_assoc, apply_ite Option.isSome]
example : check_8238333422ae_23 true (fun _ => true) false 0 = some "列入新迁入的选区的选民名单" := rfl
example : check_8238333422ae_23 true (fun _ => false) false 0 = none := rfl
example : check_8238333422ae_23 true (fun _ => true) true 0 = none := rfl
example : check_8238333422ae_23 false (fun _ => true) false 1 = none := rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十四条（节选）　选举日前，选民小组应对选民人数进行一次核实。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8238333422ae_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "选举日前" && !excepted && (stage == 1) then some "选民小组应对选民人数进行一次核实" else none
theorem rule_8238333422ae_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8238333422ae_34 s c e stage).isSome = true ↔
    s = true ∧ c "选举日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_8238333422ae_34, and_assoc, apply_ite Option.isSome]
example : check_8238333422ae_34 true (fun _ => true) false 1 = some "选民小组应对选民人数进行一次核实" := rfl
example : check_8238333422ae_34 true (fun _ => false) false 1 = none := rfl
example : check_8238333422ae_34 true (fun _ => true) true 1 = none := rfl
example : check_8238333422ae_34 true (fun _ => true) false 0 = none := rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十四条（节选）　投票选举时，主持人应向选民或者全体代表报告本选区的选民人数或者本选举单位的代表人数、参加投票的人数和委托投票的人数，宣布正式代表候选人名单，说明应选的代表名额、投票的方法和注意事项，然后当众检查票箱，依次投票选举。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8238333422ae_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "投票选举时" && !excepted && (stage == 2) then some "主持人应向选民或者全体代表报告本选区的选民人数或者本选举单位的代表人数、参加投票的人数和委托投票的人数，宣布正式代表候选人名单，说明应选的代表名额、投票的方法和注意事项，然后当众检查票箱，依次投票选举" else none
theorem rule_8238333422ae_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8238333422ae_44 s c e stage).isSome = true ↔
    s = true ∧ c "投票选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8238333422ae_44, and_assoc, apply_ite Option.isSome]
example : check_8238333422ae_44 true (fun _ => true) false 2 = some "主持人应向选民或者全体代表报告本选区的选民人数或者本选举单位的代表人数、参加投票的人数和委托投票的人数，宣布正式代表候选人名单，说明应选的代表名额、投票的方法和注意事项，然后当众检查票箱，依次投票选举" := rfl
example : check_8238333422ae_44 true (fun _ => false) false 2 = none := rfl
example : check_8238333422ae_44 true (fun _ => true) true 2 = none := rfl
example : check_8238333422ae_44 true (fun _ => true) false 0 = none := rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第四条（节选）　土地权属争议处理后，需要重新确认所有权和使用权的，以当事人之间达成的协议、处理机关的调解协议或处理决定为依据，申请不动产登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a790cf29f769_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "土地权属争议处理后，需要重新确认所有权和使用权的" && !excepted && true then some "以当事人之间达成的协议、处理机关的调解协议或处理决定为依据，申请不动产登记" else none
theorem rule_a790cf29f769_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a790cf29f769_4 s c e stage).isSome = true ↔
    s = true ∧ c "土地权属争议处理后，需要重新确认所有权和使用权的" = true ∧ e = false := by
  simp [check_a790cf29f769_4, and_assoc, apply_ite Option.isSome]
example : check_a790cf29f769_4 true (fun _ => true) false 0 = some "以当事人之间达成的协议、处理机关的调解协议或处理决定为依据，申请不动产登记" := rfl
example : check_a790cf29f769_4 true (fun _ => false) false 0 = none := rfl
example : check_a790cf29f769_4 true (fun _ => true) true 0 = none := rfl
example : check_a790cf29f769_4 false (fun _ => true) false 1 = none := rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十二条（节选）　未经批准的，补办用地审批手续后，确定使用权；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a790cf29f769_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "未经批准的，补办用地审批手续后" && !excepted && (stage == 3) then some "确定使用权" else none
theorem rule_a790cf29f769_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a790cf29f769_22 s c e stage).isSome = true ↔
    s = true ∧ c "未经批准的，补办用地审批手续后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a790cf29f769_22, and_assoc, apply_ite Option.isSome]
example : check_a790cf29f769_22 true (fun _ => true) false 3 = some "确定使用权" := rfl
example : check_a790cf29f769_22 true (fun _ => false) false 3 = none := rfl
example : check_a790cf29f769_22 true (fun _ => true) true 3 = none := rfl
example : check_a790cf29f769_22 true (fun _ => true) false 0 = none := rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十六条（节选）　国家在不同时期对同一块土地重复划拨、征收，土地权属有争议的，按照目前实际使用情况或根据最后一次划拨、征收文件确定使用权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a790cf29f769_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家在不同时期对同一块土地重复划拨、征收，土地权属有争议的" && !excepted && true then some "按照目前实际使用情况或根据最后一次划拨、征收文件确定使用权" else none
theorem rule_a790cf29f769_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a790cf29f769_26 s c e stage).isSome = true ↔
    s = true ∧ c "国家在不同时期对同一块土地重复划拨、征收，土地权属有争议的" = true ∧ e = false := by
  simp [check_a790cf29f769_26, and_assoc, apply_ite Option.isSome]
example : check_a790cf29f769_26 true (fun _ => true) false 0 = some "按照目前实际使用情况或根据最后一次划拨、征收文件确定使用权" := rfl
example : check_a790cf29f769_26 true (fun _ => false) false 0 = none := rfl
example : check_a790cf29f769_26 true (fun _ => true) true 0 = none := rfl
example : check_a790cf29f769_26 false (fun _ => true) false 1 = none := rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第四十一条（节选）　本省过去有关土地权属争议处理的规定，凡与本条例规定相抵触的，一律按本条例执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a790cf29f769_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本省过去有关土地权属争议处理的规定，凡与本条例规定相抵触的" && !excepted && true then some "一律按本条例执行" else none
theorem rule_a790cf29f769_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a790cf29f769_41 s c e stage).isSome = true ↔
    s = true ∧ c "本省过去有关土地权属争议处理的规定，凡与本条例规定相抵触的" = true ∧ e = false := by
  simp [check_a790cf29f769_41, and_assoc, apply_ite Option.isSome]
example : check_a790cf29f769_41 true (fun _ => true) false 0 = some "一律按本条例执行" := rfl
example : check_a790cf29f769_41 true (fun _ => false) false 0 = none := rfl
example : check_a790cf29f769_41 true (fun _ => true) true 0 = none := rfl
example : check_a790cf29f769_41 false (fun _ => true) false 1 = none := rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十四条（节选）　房地产转让时，房屋所有权和该房屋占用范围内土地使用权同时转让。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3134aba95732_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "房地产转让时" && !excepted && (stage == 2) then some "房屋所有权和该房屋占用范围内土地使用权同时转让" else none
theorem rule_3134aba95732_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3134aba95732_14 s c e stage).isSome = true ↔
    s = true ∧ c "房地产转让时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_3134aba95732_14, and_assoc, apply_ite Option.isSome]
example : check_3134aba95732_14 true (fun _ => true) false 2 = some "房屋所有权和该房屋占用范围内土地使用权同时转让" := rfl
example : check_3134aba95732_14 true (fun _ => false) false 2 = none := rfl
example : check_3134aba95732_14 true (fun _ => true) true 2 = none := rfl
example : check_3134aba95732_14 true (fun _ => true) false 0 = none := rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十八条（节选）　县级以上人民政府相关部门工作人员在学前教育管理工作中滥用职权、玩忽职守、徇私舞弊的，依法予以处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4a2203e96636_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府相关部门工作人员在学前教育管理工作中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "依法予以处理" else none
theorem rule_4a2203e96636_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4a2203e96636_58 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府相关部门工作人员在学前教育管理工作中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_4a2203e96636_58, and_assoc, apply_ite Option.isSome]
example : check_4a2203e96636_58 true (fun _ => true) false 0 = some "依法予以处理" := rfl
example : check_4a2203e96636_58 true (fun _ => false) false 0 = none := rfl
example : check_4a2203e96636_58 true (fun _ => true) true 0 = none := rfl
example : check_4a2203e96636_58 false (fun _ => true) false 1 = none := rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第六十条（节选）　国家工作人员在宗教事务管理工作中滥用职权、玩忽职守、徇私舞弊，应当给予处分的，依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_761811f510b9_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家工作人员在宗教事务管理工作中滥用职权、玩忽职守、徇私舞弊，应当给予处分的" && !excepted && true then some "依法给予处分" else none
theorem rule_761811f510b9_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_761811f510b9_60 s c e stage).isSome = true ↔
    s = true ∧ c "国家工作人员在宗教事务管理工作中滥用职权、玩忽职守、徇私舞弊，应当给予处分的" = true ∧ e = false := by
  simp [check_761811f510b9_60, and_assoc, apply_ite Option.isSome]
example : check_761811f510b9_60 true (fun _ => true) false 0 = some "依法给予处分" := rfl
example : check_761811f510b9_60 true (fun _ => false) false 0 = none := rfl
example : check_761811f510b9_60 true (fun _ => true) true 0 = none := rfl
example : check_761811f510b9_60 false (fun _ => true) false 1 = none := rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第八条（节选）　基层工会组织具备法人条件的，经地方总工会审核登记后，依法取得社会团体法人资格。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_62a0a78be093_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备法人条件的，经地方总工会审核登记后" && !excepted && (stage == 3) then some "依法取得社会团体法人资格" else none
theorem rule_62a0a78be093_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_62a0a78be093_8 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备法人条件的，经地方总工会审核登记后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_62a0a78be093_8, and_assoc, apply_ite Option.isSome]
example : check_62a0a78be093_8 true (fun _ => true) false 3 = some "依法取得社会团体法人资格" := rfl
example : check_62a0a78be093_8 true (fun _ => false) false 3 = none := rfl
example : check_62a0a78be093_8 true (fun _ => true) true 3 = none := rfl
example : check_62a0a78be093_8 true (fun _ => true) false 0 = none := rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第九条（节选）　鼓励和支持归侨、侨眷利用侨汇、外币存款和境外亲友或社团馈赠的款物投资兴办企业，符合条件的，依法享受有关投资优惠待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5efa481b26e_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "鼓励和支持归侨、侨眷利用侨汇、外币存款和境外亲友或社团馈赠的款物投资兴办企业，符合条件的" && !excepted && true then some "依法享受有关投资优惠待遇" else none
theorem rule_e5efa481b26e_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5efa481b26e_9 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励和支持归侨、侨眷利用侨汇、外币存款和境外亲友或社团馈赠的款物投资兴办企业，符合条件的" = true ∧ e = false := by
  simp [check_e5efa481b26e_9, and_assoc, apply_ite Option.isSome]
example : check_e5efa481b26e_9 true (fun _ => true) false 0 = some "依法享受有关投资优惠待遇" := rfl
example : check_e5efa481b26e_9 true (fun _ => false) false 0 = none := rfl
example : check_e5efa481b26e_9 true (fun _ => true) true 0 = none := rfl
example : check_e5efa481b26e_9 false (fun _ => true) false 1 = none := rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十条（节选）　有关部门在选派人员出国留学、进修时，在同等条件下可优先安排归侨、侨眷。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5efa481b26e_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "有关部门在选派人员出国留学、进修时" && !excepted && (stage == 2) then some "在同等条件下可优先安排归侨、侨眷" else none
theorem rule_e5efa481b26e_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5efa481b26e_20 s c e stage).isSome = true ↔
    s = true ∧ c "有关部门在选派人员出国留学、进修时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e5efa481b26e_20, and_assoc, apply_ite Option.isSome]
example : check_e5efa481b26e_20 true (fun _ => true) false 2 = some "在同等条件下可优先安排归侨、侨眷" := rfl
example : check_e5efa481b26e_20 true (fun _ => false) false 2 = none := rfl
example : check_e5efa481b26e_20 true (fun _ => true) true 2 = none := rfl
example : check_e5efa481b26e_20 true (fun _ => true) false 0 = none := rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十三条（节选）　在国家机关、社会团体和企业事业单位工作的归侨职工，连续工龄男满三十年，女满二十五年的，退休时按有关规定增发退休补贴费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5efa481b26e_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在国家机关、社会团体和企业事业单位工作的归侨职工，连续工龄男满三十年，女满二十五年的" && !excepted && true then some "退休时按有关规定增发退休补贴费" else none
theorem rule_e5efa481b26e_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5efa481b26e_23 s c e stage).isSome = true ↔
    s = true ∧ c "在国家机关、社会团体和企业事业单位工作的归侨职工，连续工龄男满三十年，女满二十五年的" = true ∧ e = false := by
  simp [check_e5efa481b26e_23, and_assoc, apply_ite Option.isSome]
example : check_e5efa481b26e_23 true (fun _ => true) false 0 = some "退休时按有关规定增发退休补贴费" := rfl
example : check_e5efa481b26e_23 true (fun _ => false) false 0 = none := rfl
example : check_e5efa481b26e_23 true (fun _ => true) true 0 = none := rfl
example : check_e5efa481b26e_23 false (fun _ => true) false 1 = none := rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十三条（节选）　师资培训经费由各级人民政府及有关部门按照本地区、本部门在职教职工年工资总额的1.5％的标准，在编制年度预算时，统筹安排。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c27c6e89571_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "师资培训经费由各级人民政府及有关部门按照本地区、本部门在职教职工年工资总额的1.5％的标准，在编制年度预算时" && !excepted && (stage == 2) then some "统筹安排" else none
theorem rule_1c27c6e89571_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c27c6e89571_13 s c e stage).isSome = true ↔
    s = true ∧ c "师资培训经费由各级人民政府及有关部门按照本地区、本部门在职教职工年工资总额的1.5％的标准，在编制年度预算时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_1c27c6e89571_13, and_assoc, apply_ite Option.isSome]
example : check_1c27c6e89571_13 true (fun _ => true) false 2 = some "统筹安排" := rfl
example : check_1c27c6e89571_13 true (fun _ => false) false 2 = none := rfl
example : check_1c27c6e89571_13 true (fun _ => true) true 2 = none := rfl
example : check_1c27c6e89571_13 true (fun _ => true) false 0 = none := rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十四条（节选）　无烟草专卖批发企业许可证，向卷烟、雪茄烟零售经营企业和个人提供货源，或者一次销售卷烟、雪茄烟五十条以上的，视为无烟草专卖批发企业许可证从事烟草制品批发业务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_88171c16cdfe_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无烟草专卖批发企业许可证，向卷烟、雪茄烟零售经营企业和个人提供货源，或者一次销售卷烟、雪茄烟五十条以上的" && !excepted && true then some "视为无烟草专卖批发企业许可证从事烟草制品批发业务" else none
theorem rule_88171c16cdfe_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_88171c16cdfe_14 s c e stage).isSome = true ↔
    s = true ∧ c "无烟草专卖批发企业许可证，向卷烟、雪茄烟零售经营企业和个人提供货源，或者一次销售卷烟、雪茄烟五十条以上的" = true ∧ e = false := by
  simp [check_88171c16cdfe_14, and_assoc, apply_ite Option.isSome]
example : check_88171c16cdfe_14 true (fun _ => true) false 0 = some "视为无烟草专卖批发企业许可证从事烟草制品批发业务" := rfl
example : check_88171c16cdfe_14 true (fun _ => false) false 0 = none := rfl
example : check_88171c16cdfe_14 true (fun _ => true) true 0 = none := rfl
example : check_88171c16cdfe_14 false (fun _ => true) false 1 = none := rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十六条（节选）　交通事故的损失是由非机动车驾驶人、行人故意造成的，机动车一方不承担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aef7a980b8d3_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交通事故的损失是由非机动车驾驶人、行人故意造成的" && !excepted && true then some "机动车一方不承担赔偿责任" else none
theorem rule_aef7a980b8d3_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aef7a980b8d3_56 s c e stage).isSome = true ↔
    s = true ∧ c "交通事故的损失是由非机动车驾驶人、行人故意造成的" = true ∧ e = false := by
  simp [check_aef7a980b8d3_56, and_assoc, apply_ite Option.isSome]
example : check_aef7a980b8d3_56 true (fun _ => true) false 0 = some "机动车一方不承担赔偿责任" := rfl
example : check_aef7a980b8d3_56 true (fun _ => false) false 0 = none := rfl
example : check_aef7a980b8d3_56 true (fun _ => true) true 0 = none := rfl
example : check_aef7a980b8d3_56 false (fun _ => true) false 1 = none := rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第八十条（节选）　出售已达到报废标准的机动车的，没收违法所得，处销售金额等额的罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aef7a980b8d3_80 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "出售已达到报废标准的机动车的" && !excepted && true then some "没收违法所得，处销售金额等额的罚款" else none
theorem rule_aef7a980b8d3_80 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aef7a980b8d3_80 s c e stage).isSome = true ↔
    s = true ∧ c "出售已达到报废标准的机动车的" = true ∧ e = false := by
  simp [check_aef7a980b8d3_80, and_assoc, apply_ite Option.isSome]
example : check_aef7a980b8d3_80 true (fun _ => true) false 0 = some "没收违法所得，处销售金额等额的罚款" := rfl
example : check_aef7a980b8d3_80 true (fun _ => false) false 0 = none := rfl
example : check_aef7a980b8d3_80 true (fun _ => true) true 0 = none := rfl
example : check_aef7a980b8d3_80 false (fun _ => true) false 1 = none := rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十三条（节选）　参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定办理异地就医备案手续后，可以持社会保障卡在本省以外的定点医疗机构就医，发生的医疗费用可以直接结算。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8762c8b02065_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定办理异地就医备案手续后" && !excepted && (stage == 3) then some "可以持社会保障卡在本省以外的定点医疗机构就医，发生的医疗费用可以直接结算" else none
theorem rule_8762c8b02065_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8762c8b02065_13 s c e stage).isSome = true ↔
    s = true ∧ c "参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定办理异地就医备案手续后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_8762c8b02065_13, and_assoc, apply_ite Option.isSome]
example : check_8762c8b02065_13 true (fun _ => true) false 3 = some "可以持社会保障卡在本省以外的定点医疗机构就医，发生的医疗费用可以直接结算" := rfl
example : check_8762c8b02065_13 true (fun _ => false) false 3 = none := rfl
example : check_8762c8b02065_13 true (fun _ => true) true 3 = none := rfl
example : check_8762c8b02065_13 true (fun _ => true) false 0 = none := rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第三十九条（节选）　当事人未取得林权证的，以稳定山林权、划定自留山、确定林业生产责任制以来县级以上人民政府颁发的山林权证明作为林权争议处理依据。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bad1e7055965_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人未取得林权证的" && !excepted && true then some "以稳定山林权、划定自留山、确定林业生产责任制以来县级以上人民政府颁发的山林权证明作为林权争议处理依据" else none
theorem rule_bad1e7055965_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bad1e7055965_39 s c e stage).isSome = true ↔
    s = true ∧ c "当事人未取得林权证的" = true ∧ e = false := by
  simp [check_bad1e7055965_39, and_assoc, apply_ite Option.isSome]
example : check_bad1e7055965_39 true (fun _ => true) false 0 = some "以稳定山林权、划定自留山、确定林业生产责任制以来县级以上人民政府颁发的山林权证明作为林权争议处理依据" := rfl
example : check_bad1e7055965_39 true (fun _ => false) false 0 = none := rfl
example : check_bad1e7055965_39 true (fun _ => true) true 0 = none := rfl
example : check_bad1e7055965_39 false (fun _ => true) false 1 = none := rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第三十二条（节选）　水上交通事故成因无法查清的，或者因不可抗力发生水上交通事故的，海事管理机构出具水上交通事故证明，载明水上交通事故发生的时间、地点、当事人和调查事实，送达当事人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_43af8a84b3e8_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水上交通事故成因无法查清的，或者因不可抗力发生水上交通事故的" && !excepted && true then some "海事管理机构出具水上交通事故证明，载明水上交通事故发生的时间、地点、当事人和调查事实，送达当事人" else none
theorem rule_43af8a84b3e8_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_43af8a84b3e8_32 s c e stage).isSome = true ↔
    s = true ∧ c "水上交通事故成因无法查清的，或者因不可抗力发生水上交通事故的" = true ∧ e = false := by
  simp [check_43af8a84b3e8_32, and_assoc, apply_ite Option.isSome]
example : check_43af8a84b3e8_32 true (fun _ => true) false 0 = some "海事管理机构出具水上交通事故证明，载明水上交通事故发生的时间、地点、当事人和调查事实，送达当事人" := rfl
example : check_43af8a84b3e8_32 true (fun _ => false) false 0 = none := rfl
example : check_43af8a84b3e8_32 true (fun _ => true) true 0 = none := rfl
example : check_43af8a84b3e8_32 false (fun _ => true) false 1 = none := rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十一条（节选）　执行分时电价的，窃电时间段无法查明时，居民用户按照平段的电价标准计算，其他用户按照高峰时段的电价标准计算。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d623e5a040e0_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "执行分时电价的，窃电时间段无法查明时" && !excepted && (stage == 2) then some "居民用户按照平段的电价标准计算，其他用户按照高峰时段的电价标准计算" else none
theorem rule_d623e5a040e0_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d623e5a040e0_31 s c e stage).isSome = true ↔
    s = true ∧ c "执行分时电价的，窃电时间段无法查明时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d623e5a040e0_31, and_assoc, apply_ite Option.isSome]
example : check_d623e5a040e0_31 true (fun _ => true) false 2 = some "居民用户按照平段的电价标准计算，其他用户按照高峰时段的电价标准计算" := rfl
example : check_d623e5a040e0_31 true (fun _ => false) false 2 = none := rfl
example : check_d623e5a040e0_31 true (fun _ => true) true 2 = none := rfl
example : check_d623e5a040e0_31 true (fun _ => true) false 0 = none := rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第二十二条（节选）　采矿权申请人自收到地质矿产主管部门的预申请批准文件后，开采中型规模矿产资源在1年内、小型规模矿产资源在6个月内、小矿矿产资源在3个月内，履行完项目立项或企业设立等审批手续，按审批权限向地质矿产主管部门申请办理采矿登记，领取采矿许可证。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a5e857bb1b65_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "采矿权申请人自收到地质矿产主管部门的预申请批准文件后" && !excepted && (stage == 3) then some "开采中型规模矿产资源在1年内、小型规模矿产资源在6个月内、小矿矿产资源在3个月内，履行完项目立项或企业设立等审批手续，按审批权限向地质矿产主管部门申请办理采矿登记，领取采矿许可证" else none
theorem rule_a5e857bb1b65_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a5e857bb1b65_22 s c e stage).isSome = true ↔
    s = true ∧ c "采矿权申请人自收到地质矿产主管部门的预申请批准文件后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a5e857bb1b65_22, and_assoc, apply_ite Option.isSome]
example : check_a5e857bb1b65_22 true (fun _ => true) false 3 = some "开采中型规模矿产资源在1年内、小型规模矿产资源在6个月内、小矿矿产资源在3个月内，履行完项目立项或企业设立等审批手续，按审批权限向地质矿产主管部门申请办理采矿登记，领取采矿许可证" := rfl
example : check_a5e857bb1b65_22 true (fun _ => false) false 3 = none := rfl
example : check_a5e857bb1b65_22 true (fun _ => true) true 3 = none := rfl
example : check_a5e857bb1b65_22 true (fun _ => true) false 0 = none := rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十条（节选）　申领前款所列交通工具驾驶证照的，依法不予受理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5438c35b5889_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "申领前款所列交通工具驾驶证照的" && !excepted && true then some "依法不予受理" else none
theorem rule_5438c35b5889_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5438c35b5889_30 s c e stage).isSome = true ↔
    s = true ∧ c "申领前款所列交通工具驾驶证照的" = true ∧ e = false := by
  simp [check_5438c35b5889_30, and_assoc, apply_ite Option.isSome]
example : check_5438c35b5889_30 true (fun _ => true) false 0 = some "依法不予受理" := rfl
example : check_5438c35b5889_30 true (fun _ => false) false 0 = none := rfl
example : check_5438c35b5889_30 true (fun _ => true) true 0 = none := rfl
example : check_5438c35b5889_30 false (fun _ => true) false 1 = none := rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第四十四条（节选）　解除强制隔离戒毒的，强制隔离戒毒场所应当在国家规定的期限内通知强制隔离戒毒决定机关，并通知强制隔离戒毒人员家属、所在单位、户籍地或者现居住地公安派出所按期将其领回。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5438c35b5889_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "解除强制隔离戒毒的" && !excepted && true then some "强制隔离戒毒场所应当在国家规定的期限内通知强制隔离戒毒决定机关，并通知强制隔离戒毒人员家属、所在单位、户籍地或者现居住地公安派出所按期将其领回" else none
theorem rule_5438c35b5889_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5438c35b5889_44 s c e stage).isSome = true ↔
    s = true ∧ c "解除强制隔离戒毒的" = true ∧ e = false := by
  simp [check_5438c35b5889_44, and_assoc, apply_ite Option.isSome]
example : check_5438c35b5889_44 true (fun _ => true) false 0 = some "强制隔离戒毒场所应当在国家规定的期限内通知强制隔离戒毒决定机关，并通知强制隔离戒毒人员家属、所在单位、户籍地或者现居住地公安派出所按期将其领回" := rfl
example : check_5438c35b5889_44 true (fun _ => false) false 0 = none := rfl
example : check_5438c35b5889_44 true (fun _ => true) true 0 = none := rfl
example : check_5438c35b5889_44 false (fun _ => true) false 1 = none := rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第二十三条（节选）　依照本条例第十九条、第二十条、第二十一条、第二十二条规定，应当追究有关人员行政责任的，县级以上人民政府法制工作机构可以向监察机关和有关机关提出给予行政处分等方面的建议，由监察机关或者有关机关依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8caffbd33df9_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依照本条例第十九条、第二十条、第二十一条、第二十二条规定，应当追究有关人员行政责任的" && !excepted && true then some "县级以上人民政府法制工作机构可以向监察机关和有关机关提出给予行政处分等方面的建议，由监察机关或者有关机关依法处理" else none
theorem rule_8caffbd33df9_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8caffbd33df9_23 s c e stage).isSome = true ↔
    s = true ∧ c "依照本条例第十九条、第二十条、第二十一条、第二十二条规定，应当追究有关人员行政责任的" = true ∧ e = false := by
  simp [check_8caffbd33df9_23, and_assoc, apply_ite Option.isSome]
example : check_8caffbd33df9_23 true (fun _ => true) false 0 = some "县级以上人民政府法制工作机构可以向监察机关和有关机关提出给予行政处分等方面的建议，由监察机关或者有关机关依法处理" := rfl
example : check_8caffbd33df9_23 true (fun _ => false) false 0 = none := rfl
example : check_8caffbd33df9_23 true (fun _ => true) true 0 = none := rfl
example : check_8caffbd33df9_23 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
