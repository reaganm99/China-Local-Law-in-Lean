import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十三条（节选）　个体工商户利用自有住房从事科技、信息、文化、修理等服务行业的，自从业之日起五年内免收土地有偿使用费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0ba4a75d5e8c_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "个体工商户利用自有住房从事科技、信息、文化、修理等服务行业的" && !excepted && true then some "自从业之日起五年内免收土地有偿使用费" else none
theorem rule_0ba4a75d5e8c_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0ba4a75d5e8c_23 s c e stage).isSome = true ↔
    s = true ∧ c "个体工商户利用自有住房从事科技、信息、文化、修理等服务行业的" = true ∧ e = false := by
  simp [check_0ba4a75d5e8c_23, and_assoc, apply_ite Option.isSome]
example : check_0ba4a75d5e8c_23 true (fun _ => true) false 0 = some "自从业之日起五年内免收土地有偿使用费" := rfl
example : check_0ba4a75d5e8c_23 true (fun _ => false) false 0 = none := rfl
example : check_0ba4a75d5e8c_23 true (fun _ => true) true 0 = none := rfl
example : check_0ba4a75d5e8c_23 false (fun _ => true) false 1 = none := rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第十六条（节选）　为本省提供智力服务的国外、省外高层次人才，在服务期间，本人及其配偶、未成年子女享受当地居民同等待遇。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f96a3e24ac96_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "为本省提供智力服务的国外、省外高层次人才，在服务期间" && !excepted && (stage == 2) then some "本人及其配偶、未成年子女享受当地居民同等待遇" else none
theorem rule_f96a3e24ac96_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f96a3e24ac96_16 s c e stage).isSome = true ↔
    s = true ∧ c "为本省提供智力服务的国外、省外高层次人才，在服务期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_f96a3e24ac96_16, and_assoc, apply_ite Option.isSome]
example : check_f96a3e24ac96_16 true (fun _ => true) false 2 = some "本人及其配偶、未成年子女享受当地居民同等待遇" := rfl
example : check_f96a3e24ac96_16 true (fun _ => false) false 2 = none := rfl
example : check_f96a3e24ac96_16 true (fun _ => true) true 2 = none := rfl
example : check_f96a3e24ac96_16 true (fun _ => true) false 0 = none := rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十四条（节选）　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_97c3cc85b930_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会会议对地方性法规案进行第三次审议或者多次审议时" && !excepted && (stage == 2) then some "由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议" else none
theorem rule_97c3cc85b930_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_97c3cc85b930_44 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会会议对地方性法规案进行第三次审议或者多次审议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_97c3cc85b930_44, and_assoc, apply_ite Option.isSome]
example : check_97c3cc85b930_44 true (fun _ => true) false 2 = some "由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议" := rfl
example : check_97c3cc85b930_44 true (fun _ => false) false 2 = none := rfl
example : check_97c3cc85b930_44 true (fun _ => true) true 2 = none := rfl
example : check_97c3cc85b930_44 true (fun _ => true) false 0 = none := rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十条（节选）　省高级人民法院院长或者代理院长、省人民检察院检察长或者代理检察长提名的地方国家机关工作人员，在省人民代表大会换届后，继续担任原职务的不再重新任命，职务变动或者退休的应当提请省人大常委会依法任免。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07c036b9f43e_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省高级人民法院院长或者代理院长、省人民检察院检察长或者代理检察长提名的地方国家机关工作人员，在省人民代表大会换届后" && !excepted && (stage == 3) then some "继续担任原职务的不再重新任命，职务变动或者退休的应当提请省人大常委会依法任免" else none
theorem rule_07c036b9f43e_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07c036b9f43e_20 s c e stage).isSome = true ↔
    s = true ∧ c "省高级人民法院院长或者代理院长、省人民检察院检察长或者代理检察长提名的地方国家机关工作人员，在省人民代表大会换届后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_07c036b9f43e_20, and_assoc, apply_ite Option.isSome]
example : check_07c036b9f43e_20 true (fun _ => true) false 3 = some "继续担任原职务的不再重新任命，职务变动或者退休的应当提请省人大常委会依法任免" := rfl
example : check_07c036b9f43e_20 true (fun _ => false) false 3 = none := rfl
example : check_07c036b9f43e_20 true (fun _ => true) true 3 = none := rfl
example : check_07c036b9f43e_20 true (fun _ => true) false 0 = none := rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十二条（节选）　对交付表决的议案，有法规案的，先表决法规案，再表决其他议案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3160e2171dd0_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对交付表决的议案，有法规案的" && !excepted && true then some "先表决法规案，再表决其他议案" else none
theorem rule_3160e2171dd0_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3160e2171dd0_42 s c e stage).isSome = true ↔
    s = true ∧ c "对交付表决的议案，有法规案的" = true ∧ e = false := by
  simp [check_3160e2171dd0_42, and_assoc, apply_ite Option.isSome]
example : check_3160e2171dd0_42 true (fun _ => true) false 0 = some "先表决法规案，再表决其他议案" := rfl
example : check_3160e2171dd0_42 true (fun _ => false) false 0 = none := rfl
example : check_3160e2171dd0_42 true (fun _ => true) true 0 = none := rfl
example : check_3160e2171dd0_42 false (fun _ => true) false 1 = none := rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第八条（节选）　企业工会具备法人条件的，经依法登记取得社会团体法人资格，工会主席为法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7f8c9d6542a0_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业工会具备法人条件的" && !excepted && true then some "经依法登记取得社会团体法人资格，工会主席为法定代表人" else none
theorem rule_7f8c9d6542a0_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7f8c9d6542a0_8 s c e stage).isSome = true ↔
    s = true ∧ c "企业工会具备法人条件的" = true ∧ e = false := by
  simp [check_7f8c9d6542a0_8, and_assoc, apply_ite Option.isSome]
example : check_7f8c9d6542a0_8 true (fun _ => true) false 0 = some "经依法登记取得社会团体法人资格，工会主席为法定代表人" := rfl
example : check_7f8c9d6542a0_8 true (fun _ => false) false 0 = none := rfl
example : check_7f8c9d6542a0_8 true (fun _ => true) true 0 = none := rfl
example : check_7f8c9d6542a0_8 false (fun _ => true) false 1 = none := rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十一条（节选）　农机监理机构处理农机事故时，负责处理事故现场、认定事故责任、处罚事故责任者、作出事故处理决定、对损害赔偿进行调解。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_20cb3e65ad13_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "农机监理机构处理农机事故时" && !excepted && (stage == 2) then some "负责处理事故现场、认定事故责任、处罚事故责任者、作出事故处理决定、对损害赔偿进行调解" else none
theorem rule_20cb3e65ad13_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_20cb3e65ad13_21 s c e stage).isSome = true ↔
    s = true ∧ c "农机监理机构处理农机事故时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_20cb3e65ad13_21, and_assoc, apply_ite Option.isSome]
example : check_20cb3e65ad13_21 true (fun _ => true) false 2 = some "负责处理事故现场、认定事故责任、处罚事故责任者、作出事故处理决定、对损害赔偿进行调解" := rfl
example : check_20cb3e65ad13_21 true (fun _ => false) false 2 = none := rfl
example : check_20cb3e65ad13_21 true (fun _ => true) true 2 = none := rfl
example : check_20cb3e65ad13_21 true (fun _ => true) false 0 = none := rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十七条（节选）　农药管理人员进行执法检查时，应当出示执法证，在执法检查中可以向被检查单位和个人索取有关资料、抽取样品进行检测，被检查单位和个人不得拒绝。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7d44156e580f_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "农药管理人员进行执法检查时" && !excepted && (stage == 2) then some "应当出示执法证，在执法检查中可以向被检查单位和个人索取有关资料、抽取样品进行检测，被检查单位和个人不得拒绝" else none
theorem rule_7d44156e580f_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7d44156e580f_17 s c e stage).isSome = true ↔
    s = true ∧ c "农药管理人员进行执法检查时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7d44156e580f_17, and_assoc, apply_ite Option.isSome]
example : check_7d44156e580f_17 true (fun _ => true) false 2 = some "应当出示执法证，在执法检查中可以向被检查单位和个人索取有关资料、抽取样品进行检测，被检查单位和个人不得拒绝" := rfl
example : check_7d44156e580f_17 true (fun _ => false) false 2 = none := rfl
example : check_7d44156e580f_17 true (fun _ => true) true 2 = none := rfl
example : check_7d44156e580f_17 true (fun _ => true) false 0 = none := rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十八条（节选）　违反本条例第五条第一款规定，农药管理人员未经培训、考核或者考核不合格上岗的，由县级以上农业行政主管部门责令限期改正，逾期不改的，对直接负责的主管人员和其他直接责任人员给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7d44156e580f_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第五条第一款规定，农药管理人员未经培训、考核或者考核不合格上岗的，由县级以上农业行政主管部门责令限期改正，逾期不改的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员给予行政处分" else none
theorem rule_7d44156e580f_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7d44156e580f_18 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第五条第一款规定，农药管理人员未经培训、考核或者考核不合格上岗的，由县级以上农业行政主管部门责令限期改正，逾期不改的" = true ∧ e = false := by
  simp [check_7d44156e580f_18, and_assoc, apply_ite Option.isSome]
example : check_7d44156e580f_18 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员给予行政处分" := rfl
example : check_7d44156e580f_18 true (fun _ => false) false 0 = none := rfl
example : check_7d44156e580f_18 true (fun _ => true) true 0 = none := rfl
example : check_7d44156e580f_18 false (fun _ => true) false 1 = none := rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十一条（节选）　从事印刷、复制经营活动的单位和个人，必须经负责新闻出版工作的行政部门审核批准后，向当地公安部门和工商行政管理部门依法登记。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2599469c35d0_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "从事印刷、复制经营活动的单位和个人，必须经负责新闻出版工作的行政部门审核批准后" && !excepted && (stage == 3) then some "向当地公安部门和工商行政管理部门依法登记" else none
theorem rule_2599469c35d0_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2599469c35d0_21 s c e stage).isSome = true ↔
    s = true ∧ c "从事印刷、复制经营活动的单位和个人，必须经负责新闻出版工作的行政部门审核批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2599469c35d0_21, and_assoc, apply_ite Option.isSome]
example : check_2599469c35d0_21 true (fun _ => true) false 3 = some "向当地公安部门和工商行政管理部门依法登记" := rfl
example : check_2599469c35d0_21 true (fun _ => false) false 3 = none := rfl
example : check_2599469c35d0_21 true (fun _ => true) true 3 = none := rfl
example : check_2599469c35d0_21 true (fun _ => true) false 0 = none := rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第九条（节选）　根据国家有关规定，用人单位当年招用失业人员达到企业从业人员总数60％的，经县级税务机关审查批准，可免征企业所得税3年。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1a799242c1e6_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "根据国家有关规定，用人单位当年招用失业人员达到企业从业人员总数60％的" && !excepted && true then some "经县级税务机关审查批准，可免征企业所得税3年" else none
theorem rule_1a799242c1e6_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1a799242c1e6_9 s c e stage).isSome = true ↔
    s = true ∧ c "根据国家有关规定，用人单位当年招用失业人员达到企业从业人员总数60％的" = true ∧ e = false := by
  simp [check_1a799242c1e6_9, and_assoc, apply_ite Option.isSome]
example : check_1a799242c1e6_9 true (fun _ => true) false 0 = some "经县级税务机关审查批准，可免征企业所得税3年" := rfl
example : check_1a799242c1e6_9 true (fun _ => false) false 0 = none := rfl
example : check_1a799242c1e6_9 true (fun _ => true) true 0 = none := rfl
example : check_1a799242c1e6_9 false (fun _ => true) false 1 = none := rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第六条（节选）　县级以上卫生行政部门制定医疗机构设置规划，应当经上一级卫生行政部门审核后，报本级人民政府批准实施，并向社会公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb51bd8a8dac_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上卫生行政部门制定医疗机构设置规划，应当经上一级卫生行政部门审核后" && !excepted && (stage == 3) then some "报本级人民政府批准实施，并向社会公布" else none
theorem rule_eb51bd8a8dac_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb51bd8a8dac_6 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上卫生行政部门制定医疗机构设置规划，应当经上一级卫生行政部门审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_eb51bd8a8dac_6, and_assoc, apply_ite Option.isSome]
example : check_eb51bd8a8dac_6 true (fun _ => true) false 3 = some "报本级人民政府批准实施，并向社会公布" := rfl
example : check_eb51bd8a8dac_6 true (fun _ => false) false 3 = none := rfl
example : check_eb51bd8a8dac_6 true (fun _ => true) true 3 = none := rfl
example : check_eb51bd8a8dac_6 true (fun _ => true) false 0 = none := rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第八条（节选）　个人申请设置诊所的，即为该诊所的负责人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb51bd8a8dac_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "个人申请设置诊所的" && !excepted && true then some "即为该诊所的负责人" else none
theorem rule_eb51bd8a8dac_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb51bd8a8dac_8 s c e stage).isSome = true ↔
    s = true ∧ c "个人申请设置诊所的" = true ∧ e = false := by
  simp [check_eb51bd8a8dac_8, and_assoc, apply_ite Option.isSome]
example : check_eb51bd8a8dac_8 true (fun _ => true) false 0 = some "即为该诊所的负责人" := rfl
example : check_eb51bd8a8dac_8 true (fun _ => false) false 0 = none := rfl
example : check_eb51bd8a8dac_8 true (fun _ => true) true 0 = none := rfl
example : check_eb51bd8a8dac_8 false (fun _ => true) false 1 = none := rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第九条（节选）　申报省级历史文化名城的，在所申报的历史文化名城保护范围内至少有一个历史文化街区。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de6d0d43c97f_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "申报省级历史文化名城的" && !excepted && true then some "在所申报的历史文化名城保护范围内至少有一个历史文化街区" else none
theorem rule_de6d0d43c97f_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de6d0d43c97f_9 s c e stage).isSome = true ↔
    s = true ∧ c "申报省级历史文化名城的" = true ∧ e = false := by
  simp [check_de6d0d43c97f_9, and_assoc, apply_ite Option.isSome]
example : check_de6d0d43c97f_9 true (fun _ => true) false 0 = some "在所申报的历史文化名城保护范围内至少有一个历史文化街区" := rfl
example : check_de6d0d43c97f_9 true (fun _ => false) false 0 = none := rfl
example : check_de6d0d43c97f_9 true (fun _ => true) true 0 = none := rfl
example : check_de6d0d43c97f_9 false (fun _ => true) false 1 = none := rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十六条（节选）　统计选票时，选民委托其他选民代为投票，作为选民参加投票选举计算。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dbd3652ddcc7_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "统计选票时" && !excepted && (stage == 2) then some "选民委托其他选民代为投票，作为选民参加投票选举计算" else none
theorem rule_dbd3652ddcc7_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dbd3652ddcc7_46 s c e stage).isSome = true ↔
    s = true ∧ c "统计选票时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_dbd3652ddcc7_46, and_assoc, apply_ite Option.isSome]
example : check_dbd3652ddcc7_46 true (fun _ => true) false 2 = some "选民委托其他选民代为投票，作为选民参加投票选举计算" := rfl
example : check_dbd3652ddcc7_46 true (fun _ => false) false 2 = none := rfl
example : check_dbd3652ddcc7_46 true (fun _ => true) true 2 = none := rfl
example : check_dbd3652ddcc7_46 true (fun _ => true) false 0 = none := rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十二条（节选）　县乡两级人大代表迁出或者调离本行政区域的、要求辞去代表职务被接受的、未经批准两次不出席本级人民代表大会会议的、代表职务被罢免的、丧失中华人民共和国国籍的、依法被剥夺政治权利的、丧失行为能力的，其代表资格终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dbd3652ddcc7_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县乡两级人大代表迁出或者调离本行政区域的、要求辞去代表职务被接受的、未经批准两次不出席本级人民代表大会会议的、代表职务被罢免的、丧失中华人民共和国国籍的、依法被剥夺政治权利的、丧失行为能力的" && !excepted && true then some "其代表资格终止" else none
theorem rule_dbd3652ddcc7_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dbd3652ddcc7_62 s c e stage).isSome = true ↔
    s = true ∧ c "县乡两级人大代表迁出或者调离本行政区域的、要求辞去代表职务被接受的、未经批准两次不出席本级人民代表大会会议的、代表职务被罢免的、丧失中华人民共和国国籍的、依法被剥夺政治权利的、丧失行为能力的" = true ∧ e = false := by
  simp [check_dbd3652ddcc7_62, and_assoc, apply_ite Option.isSome]
example : check_dbd3652ddcc7_62 true (fun _ => true) false 0 = some "其代表资格终止" := rfl
example : check_dbd3652ddcc7_62 true (fun _ => false) false 0 = none := rfl
example : check_dbd3652ddcc7_62 true (fun _ => true) true 0 = none := rfl
example : check_dbd3652ddcc7_62 false (fun _ => true) false 1 = none := rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二条（节选）　代表在本级人民代表大会会议期间和闭会期间，分别向本级人大及其常委会提出对各方面工作的建议、批评和意见是执行代表职务，参加管理国家各项事务的一项重要工作。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e934690c6559_2 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "代表在本级人民代表大会会议期间和闭会期间" && !excepted && (stage == 2) then some "分别向本级人大及其常委会提出对各方面工作的建议、批评和意见是执行代表职务，参加管理国家各项事务的一项重要工作" else none
theorem rule_e934690c6559_2 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e934690c6559_2 s c e stage).isSome = true ↔
    s = true ∧ c "代表在本级人民代表大会会议期间和闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e934690c6559_2, and_assoc, apply_ite Option.isSome]
example : check_e934690c6559_2 true (fun _ => true) false 2 = some "分别向本级人大及其常委会提出对各方面工作的建议、批评和意见是执行代表职务，参加管理国家各项事务的一项重要工作" := rfl
example : check_e934690c6559_2 true (fun _ => false) false 2 = none := rfl
example : check_e934690c6559_2 true (fun _ => true) true 2 = none := rfl
example : check_e934690c6559_2 true (fun _ => true) false 0 = none := rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十条（节选）　经大会秘书处或者代表工作机构审查，不列为代表建议、批评和意见的，转为代表来信处理或者提供给有关部门参阅，并告知相关代表。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e934690c6559_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经大会秘书处或者代表工作机构审查，不列为代表建议、批评和意见的" && !excepted && true then some "转为代表来信处理或者提供给有关部门参阅，并告知相关代表" else none
theorem rule_e934690c6559_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e934690c6559_10 s c e stage).isSome = true ↔
    s = true ∧ c "经大会秘书处或者代表工作机构审查，不列为代表建议、批评和意见的" = true ∧ e = false := by
  simp [check_e934690c6559_10, and_assoc, apply_ite Option.isSome]
example : check_e934690c6559_10 true (fun _ => true) false 0 = some "转为代表来信处理或者提供给有关部门参阅，并告知相关代表" := rfl
example : check_e934690c6559_10 true (fun _ => false) false 0 = none := rfl
example : check_e934690c6559_10 true (fun _ => true) true 0 = none := rfl
example : check_e934690c6559_10 false (fun _ => true) false 1 = none := rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十一条（节选）　代表要求撤回所提出的建议、批评和意见，应当填写《代表建议、批评和意见撤回登记表》交大会秘书处或者代表工作机构后，处理工作即行终止。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e934690c6559_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "代表要求撤回所提出的建议、批评和意见，应当填写《代表建议、批评和意见撤回登记表》交大会秘书处或者代表工作机构后" && !excepted && (stage == 3) then some "处理工作即行终止" else none
theorem rule_e934690c6559_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e934690c6559_11 s c e stage).isSome = true ↔
    s = true ∧ c "代表要求撤回所提出的建议、批评和意见，应当填写《代表建议、批评和意见撤回登记表》交大会秘书处或者代表工作机构后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e934690c6559_11, and_assoc, apply_ite Option.isSome]
example : check_e934690c6559_11 true (fun _ => true) false 3 = some "处理工作即行终止" := rfl
example : check_e934690c6559_11 true (fun _ => false) false 3 = none := rfl
example : check_e934690c6559_11 true (fun _ => true) true 3 = none := rfl
example : check_e934690c6559_11 true (fun _ => true) false 0 = none := rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第六条（节选）　凡不符合本办法第五条规定的，其当选的代表资格无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_123ccfc81673_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "凡不符合本办法第五条规定的" && !excepted && true then some "其当选的代表资格无效" else none
theorem rule_123ccfc81673_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_123ccfc81673_6 s c e stage).isSome = true ↔
    s = true ∧ c "凡不符合本办法第五条规定的" = true ∧ e = false := by
  simp [check_123ccfc81673_6, and_assoc, apply_ite Option.isSome]
example : check_123ccfc81673_6 true (fun _ => true) false 0 = some "其当选的代表资格无效" := rfl
example : check_123ccfc81673_6 true (fun _ => false) false 0 = none := rfl
example : check_123ccfc81673_6 true (fun _ => true) true 0 = none := rfl
example : check_123ccfc81673_6 false (fun _ => true) false 1 = none := rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十五条（节选）　制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_82e591382a37_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" && !excepted && true then some "审查中止" else none
theorem rule_82e591382a37_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_82e591382a37_35 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" = true ∧ e = false := by
  simp [check_82e591382a37_35, and_assoc, apply_ite Option.isSome]
example : check_82e591382a37_35 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_82e591382a37_35 true (fun _ => false) false 0 = none := rfl
example : check_82e591382a37_35 true (fun _ => true) true 0 = none := rfl
example : check_82e591382a37_35 false (fun _ => true) false 1 = none := rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第八条（节选）　两个或者两个以上的申请人分别就同一品种申请注册登记的，给予最先申请的人注册登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d5fb545428a6_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "两个或者两个以上的申请人分别就同一品种申请注册登记的" && !excepted && true then some "给予最先申请的人注册登记" else none
theorem rule_d5fb545428a6_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d5fb545428a6_8 s c e stage).isSome = true ↔
    s = true ∧ c "两个或者两个以上的申请人分别就同一品种申请注册登记的" = true ∧ e = false := by
  simp [check_d5fb545428a6_8, and_assoc, apply_ite Option.isSome]
example : check_d5fb545428a6_8 true (fun _ => true) false 0 = some "给予最先申请的人注册登记" := rfl
example : check_d5fb545428a6_8 true (fun _ => false) false 0 = none := rfl
example : check_d5fb545428a6_8 true (fun _ => true) true 0 = none := rfl
example : check_d5fb545428a6_8 false (fun _ => true) false 1 = none := rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十一条（节选）　开采地热水资源，用于商业经营的，凭取水许可证向地质矿产行政主管部门申请办理相应的采矿许可证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_edc736bcaab6_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开采地热水资源，用于商业经营的" && !excepted && true then some "凭取水许可证向地质矿产行政主管部门申请办理相应的采矿许可证" else none
theorem rule_edc736bcaab6_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_edc736bcaab6_11 s c e stage).isSome = true ↔
    s = true ∧ c "开采地热水资源，用于商业经营的" = true ∧ e = false := by
  simp [check_edc736bcaab6_11, and_assoc, apply_ite Option.isSome]
example : check_edc736bcaab6_11 true (fun _ => true) false 0 = some "凭取水许可证向地质矿产行政主管部门申请办理相应的采矿许可证" := rfl
example : check_edc736bcaab6_11 true (fun _ => false) false 0 = none := rfl
example : check_edc736bcaab6_11 true (fun _ => true) true 0 = none := rfl
example : check_edc736bcaab6_11 false (fun _ => true) false 1 = none := rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十四条（节选）　本条例第十三条所列企业接收的大、中专毕业生或者其他专业技术人员，在办理落户手续时，各自治州、市人民政府和地区行政公署的户籍管理部门可根据国家户政管理有关规定，结合本地实际给予相应的优惠。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_68a1d5296313_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本条例第十三条所列企业接收的大、中专毕业生或者其他专业技术人员，在办理落户手续时" && !excepted && (stage == 2) then some "各自治州、市人民政府和地区行政公署的户籍管理部门可根据国家户政管理有关规定，结合本地实际给予相应的优惠" else none
theorem rule_68a1d5296313_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_68a1d5296313_14 s c e stage).isSome = true ↔
    s = true ∧ c "本条例第十三条所列企业接收的大、中专毕业生或者其他专业技术人员，在办理落户手续时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_68a1d5296313_14, and_assoc, apply_ite Option.isSome]
example : check_68a1d5296313_14 true (fun _ => true) false 2 = some "各自治州、市人民政府和地区行政公署的户籍管理部门可根据国家户政管理有关规定，结合本地实际给予相应的优惠" := rfl
example : check_68a1d5296313_14 true (fun _ => false) false 2 = none := rfl
example : check_68a1d5296313_14 true (fun _ => true) true 2 = none := rfl
example : check_68a1d5296313_14 true (fun _ => true) false 0 = none := rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第三条（节选）　参加失业保险的职工失业后，依法享受失业保险待遇。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5613db692789_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参加失业保险的职工失业后" && !excepted && (stage == 3) then some "依法享受失业保险待遇" else none
theorem rule_5613db692789_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5613db692789_3 s c e stage).isSome = true ↔
    s = true ∧ c "参加失业保险的职工失业后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5613db692789_3, and_assoc, apply_ite Option.isSome]
example : check_5613db692789_3 true (fun _ => true) false 3 = some "依法享受失业保险待遇" := rfl
example : check_5613db692789_3 true (fun _ => false) false 3 = none := rfl
example : check_5613db692789_3 true (fun _ => true) true 3 = none := rfl
example : check_5613db692789_3 true (fun _ => true) false 0 = none := rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第二十八条（节选）　用人单位和职工跨统筹地或者跨省转迁的，凭有关证明到失业保险机构办理失业保险转迁手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5613db692789_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位和职工跨统筹地或者跨省转迁的" && !excepted && true then some "凭有关证明到失业保险机构办理失业保险转迁手续" else none
theorem rule_5613db692789_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5613db692789_28 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位和职工跨统筹地或者跨省转迁的" = true ∧ e = false := by
  simp [check_5613db692789_28, and_assoc, apply_ite Option.isSome]
example : check_5613db692789_28 true (fun _ => true) false 0 = some "凭有关证明到失业保险机构办理失业保险转迁手续" := rfl
example : check_5613db692789_28 true (fun _ => false) false 0 = none := rfl
example : check_5613db692789_28 true (fun _ => true) true 0 = none := rfl
example : check_5613db692789_28 false (fun _ => true) false 1 = none := rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第五十二条（节选）　代表被依法终止代表资格的，其所担任的人民代表大会常务委员会组成人员、专门委员会组成人员，乡、民族乡、镇的人民代表大会主席、副主席的职务相应终止或者撤销，并予以公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_45c62a798ac7_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表被依法终止代表资格的" && !excepted && true then some "其所担任的人民代表大会常务委员会组成人员、专门委员会组成人员，乡、民族乡、镇的人民代表大会主席、副主席的职务相应终止或者撤销，并予以公告" else none
theorem rule_45c62a798ac7_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_45c62a798ac7_52 s c e stage).isSome = true ↔
    s = true ∧ c "代表被依法终止代表资格的" = true ∧ e = false := by
  simp [check_45c62a798ac7_52, and_assoc, apply_ite Option.isSome]
example : check_45c62a798ac7_52 true (fun _ => true) false 0 = some "其所担任的人民代表大会常务委员会组成人员、专门委员会组成人员，乡、民族乡、镇的人民代表大会主席、副主席的职务相应终止或者撤销，并予以公告" := rfl
example : check_45c62a798ac7_52 true (fun _ => false) false 0 = none := rfl
example : check_45c62a798ac7_52 true (fun _ => true) true 0 = none := rfl
example : check_45c62a798ac7_52 false (fun _ => true) false 1 = none := rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第八条（节选）　基层工会组织具备民法典规定的法人条件的，依法取得社会团体法人资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_422f3b11db0d_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备民法典规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格" else none
theorem rule_422f3b11db0d_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_422f3b11db0d_8 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备民法典规定的法人条件的" = true ∧ e = false := by
  simp [check_422f3b11db0d_8, and_assoc, apply_ite Option.isSome]
example : check_422f3b11db0d_8 true (fun _ => true) false 0 = some "依法取得社会团体法人资格" := rfl
example : check_422f3b11db0d_8 true (fun _ => false) false 0 = none := rfl
example : check_422f3b11db0d_8 true (fun _ => true) true 0 = none := rfl
example : check_422f3b11db0d_8 false (fun _ => true) false 1 = none := rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十八条（节选）　捐赠人向慈善组织捐赠实物、有价证券、股权和知识产权的，依法免征权利转让的相关行政事业性费用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_df51939f6279_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "捐赠人向慈善组织捐赠实物、有价证券、股权和知识产权的" && !excepted && true then some "依法免征权利转让的相关行政事业性费用" else none
theorem rule_df51939f6279_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_df51939f6279_28 s c e stage).isSome = true ↔
    s = true ∧ c "捐赠人向慈善组织捐赠实物、有价证券、股权和知识产权的" = true ∧ e = false := by
  simp [check_df51939f6279_28, and_assoc, apply_ite Option.isSome]
example : check_df51939f6279_28 true (fun _ => true) false 0 = some "依法免征权利转让的相关行政事业性费用" := rfl
example : check_df51939f6279_28 true (fun _ => false) false 0 = none := rfl
example : check_df51939f6279_28 true (fun _ => true) true 0 = none := rfl
example : check_df51939f6279_28 false (fun _ => true) false 1 = none := rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第十七条（节选）　运载散装水泥、预拌混凝土和预拌砂浆的专用车辆需要通过禁行路段或者因施工需要在禁止停车的地点临时停车的，凭当地散装水泥管理机构出具的证明，经公安机关交通管理部门同意并按照规定办理相关通行手续，在确保安全和符合环保要求的前提下，按照指定的时间、路线通行或者临时停车。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8d5c6e2b6953_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "运载散装水泥、预拌混凝土和预拌砂浆的专用车辆需要通过禁行路段或者因施工需要在禁止停车的地点临时停车的" && !excepted && true then some "凭当地散装水泥管理机构出具的证明，经公安机关交通管理部门同意并按照规定办理相关通行手续，在确保安全和符合环保要求的前提下，按照指定的时间、路线通行或者临时停车" else none
theorem rule_8d5c6e2b6953_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8d5c6e2b6953_17 s c e stage).isSome = true ↔
    s = true ∧ c "运载散装水泥、预拌混凝土和预拌砂浆的专用车辆需要通过禁行路段或者因施工需要在禁止停车的地点临时停车的" = true ∧ e = false := by
  simp [check_8d5c6e2b6953_17, and_assoc, apply_ite Option.isSome]
example : check_8d5c6e2b6953_17 true (fun _ => true) false 0 = some "凭当地散装水泥管理机构出具的证明，经公安机关交通管理部门同意并按照规定办理相关通行手续，在确保安全和符合环保要求的前提下，按照指定的时间、路线通行或者临时停车" := rfl
example : check_8d5c6e2b6953_17 true (fun _ => false) false 0 = none := rfl
example : check_8d5c6e2b6953_17 true (fun _ => true) true 0 = none := rfl
example : check_8d5c6e2b6953_17 false (fun _ => true) false 1 = none := rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四十条（节选）　国家机关和事业单位擅自超过核定人员编制及违反相关规定配备人员的，有关部门不予办理人员任免手续或者补员手续，财政部门不予核拨相应经费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9e3bf129cc3b_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家机关和事业单位擅自超过核定人员编制及违反相关规定配备人员的" && !excepted && true then some "有关部门不予办理人员任免手续或者补员手续，财政部门不予核拨相应经费" else none
theorem rule_9e3bf129cc3b_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9e3bf129cc3b_40 s c e stage).isSome = true ↔
    s = true ∧ c "国家机关和事业单位擅自超过核定人员编制及违反相关规定配备人员的" = true ∧ e = false := by
  simp [check_9e3bf129cc3b_40, and_assoc, apply_ite Option.isSome]
example : check_9e3bf129cc3b_40 true (fun _ => true) false 0 = some "有关部门不予办理人员任免手续或者补员手续，财政部门不予核拨相应经费" := rfl
example : check_9e3bf129cc3b_40 true (fun _ => false) false 0 = none := rfl
example : check_9e3bf129cc3b_40 true (fun _ => true) true 0 = none := rfl
example : check_9e3bf129cc3b_40 false (fun _ => true) false 1 = none := rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第三十三条（节选）　使用逾期运输证运输木材的，按照无证运输处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_92400f06f3dc_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用逾期运输证运输木材的" && !excepted && true then some "按照无证运输处理" else none
theorem rule_92400f06f3dc_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_92400f06f3dc_33 s c e stage).isSome = true ↔
    s = true ∧ c "使用逾期运输证运输木材的" = true ∧ e = false := by
  simp [check_92400f06f3dc_33, and_assoc, apply_ite Option.isSome]
example : check_92400f06f3dc_33 true (fun _ => true) false 0 = some "按照无证运输处理" := rfl
example : check_92400f06f3dc_33 true (fun _ => false) false 0 = none := rfl
example : check_92400f06f3dc_33 true (fun _ => true) true 0 = none := rfl
example : check_92400f06f3dc_33 false (fun _ => true) false 1 = none := rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第五条（节选）　德泽水库库区为德泽水库正常蓄水位1790米水面及沿岸外延2000米的范围，区域范围超过一级山脊线的，按照一级山脊线划定；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2acda9c27ecf_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "德泽水库库区为德泽水库正常蓄水位1790米水面及沿岸外延2000米的范围，区域范围超过一级山脊线的" && !excepted && true then some "按照一级山脊线划定" else none
theorem rule_2acda9c27ecf_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2acda9c27ecf_5 s c e stage).isSome = true ↔
    s = true ∧ c "德泽水库库区为德泽水库正常蓄水位1790米水面及沿岸外延2000米的范围，区域范围超过一级山脊线的" = true ∧ e = false := by
  simp [check_2acda9c27ecf_5, and_assoc, apply_ite Option.isSome]
example : check_2acda9c27ecf_5 true (fun _ => true) false 0 = some "按照一级山脊线划定" := rfl
example : check_2acda9c27ecf_5 true (fun _ => false) false 0 = none := rfl
example : check_2acda9c27ecf_5 true (fun _ => true) true 0 = none := rfl
example : check_2acda9c27ecf_5 false (fun _ => true) false 1 = none := rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十六条（节选）　公安机关依法履行社会治安管理职责，在办理治安、交通事故的案件中，对符合和解、调解条件的，依法协调当事人和解、调解。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_107e7062defb_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关依法履行社会治安管理职责，在办理治安、交通事故的案件中，对符合和解、调解条件的" && !excepted && true then some "依法协调当事人和解、调解" else none
theorem rule_107e7062defb_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_107e7062defb_16 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关依法履行社会治安管理职责，在办理治安、交通事故的案件中，对符合和解、调解条件的" = true ∧ e = false := by
  simp [check_107e7062defb_16, and_assoc, apply_ite Option.isSome]
example : check_107e7062defb_16 true (fun _ => true) false 0 = some "依法协调当事人和解、调解" := rfl
example : check_107e7062defb_16 true (fun _ => false) false 0 = none := rfl
example : check_107e7062defb_16 true (fun _ => true) true 0 = none := rfl
example : check_107e7062defb_16 false (fun _ => true) false 1 = none := rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三十五条（节选）　发生自然灾害、事故灾难、公共卫生等突发事件时，执行救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利，执行救助任务的车辆经省人民政府批准，在本省范围内依法免交车辆通行费。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_73c3d006b287_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生自然灾害、事故灾难、公共卫生等突发事件时" && !excepted && (stage == 2) then some "执行救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利，执行救助任务的车辆经省人民政府批准，在本省范围内依法免交车辆通行费" else none
theorem rule_73c3d006b287_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_73c3d006b287_35 s c e stage).isSome = true ↔
    s = true ∧ c "发生自然灾害、事故灾难、公共卫生等突发事件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_73c3d006b287_35, and_assoc, apply_ite Option.isSome]
example : check_73c3d006b287_35 true (fun _ => true) false 2 = some "执行救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利，执行救助任务的车辆经省人民政府批准，在本省范围内依法免交车辆通行费" := rfl
example : check_73c3d006b287_35 true (fun _ => false) false 2 = none := rfl
example : check_73c3d006b287_35 true (fun _ => true) true 2 = none := rfl
example : check_73c3d006b287_35 true (fun _ => true) false 0 = none := rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十九条（节选）　企业、事业单位不依法成立职工代表大会或者职工大会的，由县级以上人民政府劳动和社会保障、人事行政部门督促其限期建立，逾期不建立的，给予通报批评。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_70e25de10976_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业、事业单位不依法成立职工代表大会或者职工大会的，由县级以上人民政府劳动和社会保障、人事行政部门督促其限期建立，逾期不建立的" && !excepted && true then some "给予通报批评" else none
theorem rule_70e25de10976_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_70e25de10976_29 s c e stage).isSome = true ↔
    s = true ∧ c "企业、事业单位不依法成立职工代表大会或者职工大会的，由县级以上人民政府劳动和社会保障、人事行政部门督促其限期建立，逾期不建立的" = true ∧ e = false := by
  simp [check_70e25de10976_29, and_assoc, apply_ite Option.isSome]
example : check_70e25de10976_29 true (fun _ => true) false 0 = some "给予通报批评" := rfl
example : check_70e25de10976_29 true (fun _ => false) false 0 = none := rfl
example : check_70e25de10976_29 true (fun _ => true) true 0 = none := rfl
example : check_70e25de10976_29 false (fun _ => true) false 1 = none := rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第二十七条（节选）　职工因病或者非因工死亡后，其遗属和符合条件的供养直系亲属享有国家和本省规定的相关抚恤待遇。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_64f566872831_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "职工因病或者非因工死亡后" && !excepted && (stage == 3) then some "其遗属和符合条件的供养直系亲属享有国家和本省规定的相关抚恤待遇" else none
theorem rule_64f566872831_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_64f566872831_27 s c e stage).isSome = true ↔
    s = true ∧ c "职工因病或者非因工死亡后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_64f566872831_27, and_assoc, apply_ite Option.isSome]
example : check_64f566872831_27 true (fun _ => true) false 3 = some "其遗属和符合条件的供养直系亲属享有国家和本省规定的相关抚恤待遇" := rfl
example : check_64f566872831_27 true (fun _ => false) false 3 = none := rfl
example : check_64f566872831_27 true (fun _ => true) true 3 = none := rfl
example : check_64f566872831_27 true (fun _ => true) false 0 = none := rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第九条（节选）　补选为省、自治州、设区的市的人民代表大会代表的，经本级人民代表大会常务委员会根据代表资格审查委员会的报告确认代表资格有效后，发给代表证。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e154f41831cd_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "补选为省、自治州、设区的市的人民代表大会代表的，经本级人民代表大会常务委员会根据代表资格审查委员会的报告确认代表资格有效后" && !excepted && (stage == 3) then some "发给代表证" else none
theorem rule_e154f41831cd_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e154f41831cd_9 s c e stage).isSome = true ↔
    s = true ∧ c "补选为省、自治州、设区的市的人民代表大会代表的，经本级人民代表大会常务委员会根据代表资格审查委员会的报告确认代表资格有效后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e154f41831cd_9, and_assoc, apply_ite Option.isSome]
example : check_e154f41831cd_9 true (fun _ => true) false 3 = some "发给代表证" := rfl
example : check_e154f41831cd_9 true (fun _ => false) false 3 = none := rfl
example : check_e154f41831cd_9 true (fun _ => true) true 3 = none := rfl
example : check_e154f41831cd_9 true (fun _ => true) false 0 = none := rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十三条（节选）　不听劝阻的，通知公安机关交通管理部门处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3448b42a8954_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不听劝阻的" && !excepted && true then some "通知公安机关交通管理部门处理" else none
theorem rule_3448b42a8954_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3448b42a8954_53 s c e stage).isSome = true ↔
    s = true ∧ c "不听劝阻的" = true ∧ e = false := by
  simp [check_3448b42a8954_53, and_assoc, apply_ite Option.isSome]
example : check_3448b42a8954_53 true (fun _ => true) false 0 = some "通知公安机关交通管理部门处理" := rfl
example : check_3448b42a8954_53 true (fun _ => false) false 0 = none := rfl
example : check_3448b42a8954_53 true (fun _ => true) true 0 = none := rfl
example : check_3448b42a8954_53 false (fun _ => true) false 1 = none := rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十七条（节选）　在确定班车客运线路类别时，对于县城城区与州（市）人民政府所在地城市市区相连或者重叠的，属跨省、州（市）客运班线的，该城区按照州（市）所在地确定线路类别；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6110da471c08_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在确定班车客运线路类别时，对于县城城区与州（市）人民政府所在地城市市区相连或者重叠的，属跨省、州（市）客运班线的" && !excepted && true then some "该城区按照州（市）所在地确定线路类别" else none
theorem rule_6110da471c08_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6110da471c08_17 s c e stage).isSome = true ↔
    s = true ∧ c "在确定班车客运线路类别时，对于县城城区与州（市）人民政府所在地城市市区相连或者重叠的，属跨省、州（市）客运班线的" = true ∧ e = false := by
  simp [check_6110da471c08_17, and_assoc, apply_ite Option.isSome]
example : check_6110da471c08_17 true (fun _ => true) false 0 = some "该城区按照州（市）所在地确定线路类别" := rfl
example : check_6110da471c08_17 true (fun _ => false) false 0 = none := rfl
example : check_6110da471c08_17 true (fun _ => true) true 0 = none := rfl
example : check_6110da471c08_17 false (fun _ => true) false 1 = none := rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第十七条（节选）　集体合同期满或者双方约定的终止条件出现时，该集体合同即行终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_400fe869816a_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "集体合同期满或者双方约定的终止条件出现时" && !excepted && (stage == 2) then some "该集体合同即行终止" else none
theorem rule_400fe869816a_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_400fe869816a_17 s c e stage).isSome = true ↔
    s = true ∧ c "集体合同期满或者双方约定的终止条件出现时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_400fe869816a_17, and_assoc, apply_ite Option.isSome]
example : check_400fe869816a_17 true (fun _ => true) false 2 = some "该集体合同即行终止" := rfl
example : check_400fe869816a_17 true (fun _ => false) false 2 = none := rfl
example : check_400fe869816a_17 true (fun _ => true) true 2 = none := rfl
example : check_400fe869816a_17 true (fun _ => true) false 0 = none := rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第三条（节选）　前款规定的收入属于应当纳税范围的，依法纳税后按照非税收入管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_177328e32259_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "前款规定的收入属于应当纳税范围的" && !excepted && true then some "依法纳税后按照非税收入管理" else none
theorem rule_177328e32259_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_177328e32259_3 s c e stage).isSome = true ↔
    s = true ∧ c "前款规定的收入属于应当纳税范围的" = true ∧ e = false := by
  simp [check_177328e32259_3, and_assoc, apply_ite Option.isSome]
example : check_177328e32259_3 true (fun _ => true) false 0 = some "依法纳税后按照非税收入管理" := rfl
example : check_177328e32259_3 true (fun _ => false) false 0 = none := rfl
example : check_177328e32259_3 true (fun _ => true) true 0 = none := rfl
example : check_177328e32259_3 false (fun _ => true) false 1 = none := rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第十六条（节选）　缴款人按照有关规定提出减缴、免缴、缓缴非税收入书面申请的，经执收单位或者受委托单位审核后，报财政及相关部门按照审批权限办理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_177328e32259_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "缴款人按照有关规定提出减缴、免缴、缓缴非税收入书面申请的，经执收单位或者受委托单位审核后" && !excepted && (stage == 3) then some "报财政及相关部门按照审批权限办理" else none
theorem rule_177328e32259_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_177328e32259_16 s c e stage).isSome = true ↔
    s = true ∧ c "缴款人按照有关规定提出减缴、免缴、缓缴非税收入书面申请的，经执收单位或者受委托单位审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_177328e32259_16, and_assoc, apply_ite Option.isSome]
example : check_177328e32259_16 true (fun _ => true) false 3 = some "报财政及相关部门按照审批权限办理" := rfl
example : check_177328e32259_16 true (fun _ => false) false 3 = none := rfl
example : check_177328e32259_16 true (fun _ => true) true 3 = none := rfl
example : check_177328e32259_16 true (fun _ => true) false 0 = none := rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十一条（节选）　公安机关接到举报或者发现未成年人有严重不良行为的，应当及时制止，依法调查处理，并可以责令其父母或者其他监护人消除或者减轻违法后果，采取措施严加管教。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad2cf94bfbcd_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关接到举报或者发现未成年人有严重不良行为的" && !excepted && true then some "应当及时制止，依法调查处理，并可以责令其父母或者其他监护人消除或者减轻违法后果，采取措施严加管教" else none
theorem rule_ad2cf94bfbcd_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad2cf94bfbcd_31 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关接到举报或者发现未成年人有严重不良行为的" = true ∧ e = false := by
  simp [check_ad2cf94bfbcd_31, and_assoc, apply_ite Option.isSome]
example : check_ad2cf94bfbcd_31 true (fun _ => true) false 0 = some "应当及时制止，依法调查处理，并可以责令其父母或者其他监护人消除或者减轻违法后果，采取措施严加管教" := rfl
example : check_ad2cf94bfbcd_31 true (fun _ => false) false 0 = none := rfl
example : check_ad2cf94bfbcd_31 true (fun _ => true) true 0 = none := rfl
example : check_ad2cf94bfbcd_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
