import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十八条（节选）　自治区人民代表大会会议期间，专门委员会对自治区人民代表大会主席团交付审议的代表议案，应当召开委员会全体会议进行审议后，向大会主席团提出审议结果报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e269e9779c04_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会会议期间，专门委员会对自治区人民代表大会主席团交付审议的代表议案，应当召开委员会全体会议进行审议后" && !excepted && (stage == 3) then some "向大会主席团提出审议结果报告" else none
theorem rule_e269e9779c04_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e269e9779c04_18 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会会议期间，专门委员会对自治区人民代表大会主席团交付审议的代表议案，应当召开委员会全体会议进行审议后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e269e9779c04_18, and_assoc, apply_ite Option.isSome]
example : check_e269e9779c04_18 true (fun _ => true) false 3 = some "向大会主席团提出审议结果报告" := rfl
example : check_e269e9779c04_18 true (fun _ => false) false 3 = none := rfl
example : check_e269e9779c04_18 true (fun _ => true) true 3 = none := rfl
example : check_e269e9779c04_18 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二十四条（节选）　常委会通过本自治区国家机关工作人员的人事任免后，发文通知有关机关，并及时在常委会公报上刊载，在《广西日报》、广西人大网等媒体上公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b669e38535e_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常委会通过本自治区国家机关工作人员的人事任免后" && !excepted && (stage == 3) then some "发文通知有关机关，并及时在常委会公报上刊载，在《广西日报》、广西人大网等媒体上公布" else none
theorem rule_5b669e38535e_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b669e38535e_24 s c e stage).isSome = true ↔
    s = true ∧ c "常委会通过本自治区国家机关工作人员的人事任免后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5b669e38535e_24, and_assoc, apply_ite Option.isSome]
example : check_5b669e38535e_24 true (fun _ => true) false 3 = some "发文通知有关机关，并及时在常委会公报上刊载，在《广西日报》、广西人大网等媒体上公布" := rfl
example : check_5b669e38535e_24 true (fun _ => false) false 3 = none := rfl
example : check_5b669e38535e_24 true (fun _ => true) true 3 = none := rfl
example : check_5b669e38535e_24 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第九条（节选）　自治区人民代表大会常务委员会在自治区人民代表大会会议举行的一个月前，将开会日期、地点和建议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b0c84ee8f95e_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会常务委员会在自治区人民代表大会会议举行的一个月前" && !excepted && (stage == 1) then some "将开会日期、地点和建议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表" else none
theorem rule_b0c84ee8f95e_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b0c84ee8f95e_9 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会常务委员会在自治区人民代表大会会议举行的一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_b0c84ee8f95e_9, and_assoc, apply_ite Option.isSome]
example : check_b0c84ee8f95e_9 true (fun _ => true) false 1 = some "将开会日期、地点和建议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表" := rfl
example : check_b0c84ee8f95e_9 true (fun _ => false) false 1 = none := rfl
example : check_b0c84ee8f95e_9 true (fun _ => true) true 1 = none := rfl
example : check_b0c84ee8f95e_9 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十一条（节选）　自治区人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其所任的自治区人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b0c84ee8f95e_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的" && !excepted && true then some "其所任的自治区人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止" else none
theorem rule_b0c84ee8f95e_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b0c84ee8f95e_51 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的" = true ∧ e = false := by
  simp [check_b0c84ee8f95e_51, and_assoc, apply_ite Option.isSome]
example : check_b0c84ee8f95e_51 true (fun _ => true) false 0 = some "其所任的自治区人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止" := rfl
example : check_b0c84ee8f95e_51 true (fun _ => false) false 0 = none := rfl
example : check_b0c84ee8f95e_51 true (fun _ => true) true 0 = none := rfl
example : check_b0c84ee8f95e_51 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十三条（节选）　依照法律、法规及本条例规定，应当提交职工（代表）大会审议通过、决定的事项而未提交的，企业就此事项作出的决定无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b25e711425e5_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依照法律、法规及本条例规定，应当提交职工（代表）大会审议通过、决定的事项而未提交的" && !excepted && true then some "企业就此事项作出的决定无效" else none
theorem rule_b25e711425e5_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b25e711425e5_33 s c e stage).isSome = true ↔
    s = true ∧ c "依照法律、法规及本条例规定，应当提交职工（代表）大会审议通过、决定的事项而未提交的" = true ∧ e = false := by
  simp [check_b25e711425e5_33, and_assoc, apply_ite Option.isSome]
example : check_b25e711425e5_33 true (fun _ => true) false 0 = some "企业就此事项作出的决定无效" := rfl
example : check_b25e711425e5_33 true (fun _ => false) false 0 = none := rfl
example : check_b25e711425e5_33 true (fun _ => true) true 0 = none := rfl
example : check_b25e711425e5_33 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十一条（节选）　散装水泥、预拌混凝土和预拌砂浆的生产企业，生产符合国家有关资源综合利用、环境保护、节能节水及其他税收优惠政策规定的，依法享受相关税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bb61ac1fccbc_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "散装水泥、预拌混凝土和预拌砂浆的生产企业，生产符合国家有关资源综合利用、环境保护、节能节水及其他税收优惠政策规定的" && !excepted && true then some "依法享受相关税收优惠" else none
theorem rule_bb61ac1fccbc_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bb61ac1fccbc_11 s c e stage).isSome = true ↔
    s = true ∧ c "散装水泥、预拌混凝土和预拌砂浆的生产企业，生产符合国家有关资源综合利用、环境保护、节能节水及其他税收优惠政策规定的" = true ∧ e = false := by
  simp [check_bb61ac1fccbc_11, and_assoc, apply_ite Option.isSome]
example : check_bb61ac1fccbc_11 true (fun _ => true) false 0 = some "依法享受相关税收优惠" := rfl
example : check_bb61ac1fccbc_11 true (fun _ => false) false 0 = none := rfl
example : check_bb61ac1fccbc_11 true (fun _ => true) true 0 = none := rfl
example : check_bb61ac1fccbc_11 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第九条（节选）　本条例第七条第一款规定实行登记管理的农业机械，初次申领农业机械号牌、行驶证的，应当在申请注册登记前，对农业机械进行安全技术检验，取得安全技术检验合格证明。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_db16ac8789e5_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本条例第七条第一款规定实行登记管理的农业机械，初次申领农业机械号牌、行驶证的，应当在申请注册登记前" && !excepted && (stage == 1) then some "对农业机械进行安全技术检验，取得安全技术检验合格证明" else none
theorem rule_db16ac8789e5_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_db16ac8789e5_9 s c e stage).isSome = true ↔
    s = true ∧ c "本条例第七条第一款规定实行登记管理的农业机械，初次申领农业机械号牌、行驶证的，应当在申请注册登记前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_db16ac8789e5_9, and_assoc, apply_ite Option.isSome]
example : check_db16ac8789e5_9 true (fun _ => true) false 1 = some "对农业机械进行安全技术检验，取得安全技术检验合格证明" := rfl
example : check_db16ac8789e5_9 true (fun _ => false) false 1 = none := rfl
example : check_db16ac8789e5_9 true (fun _ => true) true 1 = none := rfl
example : check_db16ac8789e5_9 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第六条（节选）　农村集体经济组织将农民集体所有的自然资源、资产或者依法由其使用的国家自然资源发包后，其所有权不变。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b4bc875ad85_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "农村集体经济组织将农民集体所有的自然资源、资产或者依法由其使用的国家自然资源发包后" && !excepted && (stage == 3) then some "其所有权不变" else none
theorem rule_3b4bc875ad85_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b4bc875ad85_6 s c e stage).isSome = true ↔
    s = true ∧ c "农村集体经济组织将农民集体所有的自然资源、资产或者依法由其使用的国家自然资源发包后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_3b4bc875ad85_6, and_assoc, apply_ite Option.isSome]
example : check_3b4bc875ad85_6 true (fun _ => true) false 3 = some "其所有权不变" := rfl
example : check_3b4bc875ad85_6 true (fun _ => false) false 3 = none := rfl
example : check_3b4bc875ad85_6 true (fun _ => true) true 3 = none := rfl
example : check_3b4bc875ad85_6 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十三条（节选）　合同部分无效，不影响其他部分效力的，其他部分仍然有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b4bc875ad85_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "合同部分无效，不影响其他部分效力的" && !excepted && true then some "其他部分仍然有效" else none
theorem rule_3b4bc875ad85_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b4bc875ad85_23 s c e stage).isSome = true ↔
    s = true ∧ c "合同部分无效，不影响其他部分效力的" = true ∧ e = false := by
  simp [check_3b4bc875ad85_23, and_assoc, apply_ite Option.isSome]
example : check_3b4bc875ad85_23 true (fun _ => true) false 0 = some "其他部分仍然有效" := rfl
example : check_3b4bc875ad85_23 true (fun _ => false) false 0 = none := rfl
example : check_3b4bc875ad85_23 true (fun _ => true) true 0 = none := rfl
example : check_3b4bc875ad85_23 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第八条（节选）　农村经济组织所有的土地、企业和其他资产依法实行承包、租赁、参股、联营、股份合作等经营方式的，资产的所有权不变。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7fdd8cbc6f7a_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农村经济组织所有的土地、企业和其他资产依法实行承包、租赁、参股、联营、股份合作等经营方式的" && !excepted && true then some "资产的所有权不变" else none
theorem rule_7fdd8cbc6f7a_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7fdd8cbc6f7a_8 s c e stage).isSome = true ↔
    s = true ∧ c "农村经济组织所有的土地、企业和其他资产依法实行承包、租赁、参股、联营、股份合作等经营方式的" = true ∧ e = false := by
  simp [check_7fdd8cbc6f7a_8, and_assoc, apply_ite Option.isSome]
example : check_7fdd8cbc6f7a_8 true (fun _ => true) false 0 = some "资产的所有权不变" := rfl
example : check_7fdd8cbc6f7a_8 true (fun _ => false) false 0 = none := rfl
example : check_7fdd8cbc6f7a_8 true (fun _ => true) true 0 = none := rfl
example : check_7fdd8cbc6f7a_8 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，逐级报请自治区人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2d3e0481cbb_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" && !excepted && true then some "逐级报请自治区人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求" else none
theorem rule_e2d3e0481cbb_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2d3e0481cbb_24 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" = true ∧ e = false := by
  simp [check_e2d3e0481cbb_24, and_assoc, apply_ite Option.isSome]
example : check_e2d3e0481cbb_24 true (fun _ => true) false 0 = some "逐级报请自治区人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求" := rfl
example : check_e2d3e0481cbb_24 true (fun _ => false) false 0 = none := rfl
example : check_e2d3e0481cbb_24 true (fun _ => true) true 0 = none := rfl
example : check_e2d3e0481cbb_24 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十三条（节选）　制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2d3e0481cbb_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" && !excepted && true then some "审查中止" else none
theorem rule_e2d3e0481cbb_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2d3e0481cbb_33 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" = true ∧ e = false := by
  simp [check_e2d3e0481cbb_33, and_assoc, apply_ite Option.isSome]
example : check_e2d3e0481cbb_33 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_e2d3e0481cbb_33 true (fun _ => false) false 0 = none := rfl
example : check_e2d3e0481cbb_33 true (fun _ => true) true 0 = none := rfl
example : check_e2d3e0481cbb_33 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第七条（节选）　县、乡两级人民代表大会换届选举期间，自治区、设区的市人民代表大会常务委员会设选举工作办公室，受本级人民代表大会常务委员会领导，指导本行政区域内县级以下人民代表大会代表的选举工作。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d618a471594d_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县、乡两级人民代表大会换届选举期间" && !excepted && (stage == 2) then some "自治区、设区的市人民代表大会常务委员会设选举工作办公室，受本级人民代表大会常务委员会领导，指导本行政区域内县级以下人民代表大会代表的选举工作" else none
theorem rule_d618a471594d_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d618a471594d_7 s c e stage).isSome = true ↔
    s = true ∧ c "县、乡两级人民代表大会换届选举期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d618a471594d_7, and_assoc, apply_ite Option.isSome]
example : check_d618a471594d_7 true (fun _ => true) false 2 = some "自治区、设区的市人民代表大会常务委员会设选举工作办公室，受本级人民代表大会常务委员会领导，指导本行政区域内县级以下人民代表大会代表的选举工作" := rfl
example : check_d618a471594d_7 true (fun _ => false) false 2 = none := rfl
example : check_d618a471594d_7 true (fun _ => true) true 2 = none := rfl
example : check_d618a471594d_7 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十三条（节选）　各级人民代表大会代表在任期内调离或者迁出本行政区域的，其代表资格自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d618a471594d_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "各级人民代表大会代表在任期内调离或者迁出本行政区域的" && !excepted && true then some "其代表资格自行终止" else none
theorem rule_d618a471594d_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d618a471594d_53 s c e stage).isSome = true ↔
    s = true ∧ c "各级人民代表大会代表在任期内调离或者迁出本行政区域的" = true ∧ e = false := by
  simp [check_d618a471594d_53, and_assoc, apply_ite Option.isSome]
example : check_d618a471594d_53 true (fun _ => true) false 0 = some "其代表资格自行终止" := rfl
example : check_d618a471594d_53 true (fun _ => false) false 0 = none := rfl
example : check_d618a471594d_53 true (fun _ => true) true 0 = none := rfl
example : check_d618a471594d_53 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第七条（节选）　工会主席、副主席和经费审查委员会主任任职期间，享受国家、自治区、市、县有关规定的待遇。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b85398524fc_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "工会主席、副主席和经费审查委员会主任任职期间" && !excepted && (stage == 2) then some "享受国家、自治区、市、县有关规定的待遇" else none
theorem rule_2b85398524fc_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b85398524fc_7 s c e stage).isSome = true ↔
    s = true ∧ c "工会主席、副主席和经费审查委员会主任任职期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_2b85398524fc_7, and_assoc, apply_ite Option.isSome]
example : check_2b85398524fc_7 true (fun _ => true) false 2 = some "享受国家、自治区、市、县有关规定的待遇" := rfl
example : check_2b85398524fc_7 true (fun _ => false) false 2 = none := rfl
example : check_2b85398524fc_7 true (fun _ => true) true 2 = none := rfl
example : check_2b85398524fc_7 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十六条（节选）　用人单位自上级工会批准筹建工会组织的次月起，由上级工会按照工会法有关经费数额的规定对其收取建会筹备金，待工会建立后，按照工会经费管理的规定返还给该工会。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b85398524fc_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "用人单位自上级工会批准筹建工会组织的次月起，由上级工会按照工会法有关经费数额的规定对其收取建会筹备金，待工会建立后" && !excepted && (stage == 3) then some "按照工会经费管理的规定返还给该工会" else none
theorem rule_2b85398524fc_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b85398524fc_26 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位自上级工会批准筹建工会组织的次月起，由上级工会按照工会法有关经费数额的规定对其收取建会筹备金，待工会建立后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2b85398524fc_26, and_assoc, apply_ite Option.isSome]
example : check_2b85398524fc_26 true (fun _ => true) false 3 = some "按照工会经费管理的规定返还给该工会" := rfl
example : check_2b85398524fc_26 true (fun _ => false) false 3 = none := rfl
example : check_2b85398524fc_26 true (fun _ => true) true 3 = none := rfl
example : check_2b85398524fc_26 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十三条（节选）　依法必须进行招标的项目,招标人采用公开招标方式的,应当至少各选择一家国家和自治区指定的媒介发布资格预审公告和招标公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a840c81e489b_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依法必须进行招标的项目,招标人采用公开招标方式的" && !excepted && true then some "应当至少各选择一家国家和自治区指定的媒介发布资格预审公告和招标公告" else none
theorem rule_a840c81e489b_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a840c81e489b_13 s c e stage).isSome = true ↔
    s = true ∧ c "依法必须进行招标的项目,招标人采用公开招标方式的" = true ∧ e = false := by
  simp [check_a840c81e489b_13, and_assoc, apply_ite Option.isSome]
example : check_a840c81e489b_13 true (fun _ => true) false 0 = some "应当至少各选择一家国家和自治区指定的媒介发布资格预审公告和招标公告" := rfl
example : check_a840c81e489b_13 true (fun _ => false) false 0 = none := rfl
example : check_a840c81e489b_13 true (fun _ => true) true 0 = none := rfl
example : check_a840c81e489b_13 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第五条（节选）　自治区人民代表大会闭会期间，自治区人民代表大会常务委员会任命或者决定任命的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4bc314b5ed1b_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会闭会期间，自治区人民代表大会常务委员会任命或者决定任命的下列国家工作人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "进行宪法宣誓" else none
theorem rule_4bc314b5ed1b_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4bc314b5ed1b_5 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会闭会期间，自治区人民代表大会常务委员会任命或者决定任命的下列国家工作人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4bc314b5ed1b_5, and_assoc, apply_ite Option.isSome]
example : check_4bc314b5ed1b_5 true (fun _ => true) false 3 = some "进行宪法宣誓" := rfl
example : check_4bc314b5ed1b_5 true (fun _ => false) false 3 = none := rfl
example : check_4bc314b5ed1b_5 true (fun _ => true) true 3 = none := rfl
example : check_4bc314b5ed1b_5 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第六条（节选）　自治区人民代表大会常务委员会任命的下列审判人员，在依照法定程序产生后，进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4bc314b5ed1b_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会常务委员会任命的下列审判人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "进行宪法宣誓" else none
theorem rule_4bc314b5ed1b_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4bc314b5ed1b_6 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会常务委员会任命的下列审判人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4bc314b5ed1b_6, and_assoc, apply_ite Option.isSome]
example : check_4bc314b5ed1b_6 true (fun _ => true) false 3 = some "进行宪法宣誓" := rfl
example : check_4bc314b5ed1b_6 true (fun _ => false) false 3 = none := rfl
example : check_4bc314b5ed1b_6 true (fun _ => true) true 3 = none := rfl
example : check_4bc314b5ed1b_6 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第七条（节选）　自治区人民代表大会常务委员会任命的下列检察人员，在依照法定程序产生后，进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4bc314b5ed1b_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会常务委员会任命的下列检察人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "进行宪法宣誓" else none
theorem rule_4bc314b5ed1b_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4bc314b5ed1b_7 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会常务委员会任命的下列检察人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4bc314b5ed1b_7, and_assoc, apply_ite Option.isSome]
example : check_4bc314b5ed1b_7 true (fun _ => true) false 3 = some "进行宪法宣誓" := rfl
example : check_4bc314b5ed1b_7 true (fun _ => false) false 3 = none := rfl
example : check_4bc314b5ed1b_7 true (fun _ => true) true 3 = none := rfl
example : check_4bc314b5ed1b_7 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十条（节选）　办理《收据领购证》时，需向财政部门报送单位证明和经办人员《会计证》；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a4b86dedb239_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "办理《收据领购证》时" && !excepted && (stage == 2) then some "需向财政部门报送单位证明和经办人员《会计证》" else none
theorem rule_a4b86dedb239_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a4b86dedb239_10 s c e stage).isSome = true ↔
    s = true ∧ c "办理《收据领购证》时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a4b86dedb239_10, and_assoc, apply_ite Option.isSome]
example : check_a4b86dedb239_10 true (fun _ => true) false 2 = some "需向财政部门报送单位证明和经办人员《会计证》" := rfl
example : check_a4b86dedb239_10 true (fun _ => false) false 2 = none := rfl
example : check_a4b86dedb239_10 true (fun _ => true) true 2 = none := rfl
example : check_a4b86dedb239_10 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十条（节选）　建设、购买、运营绿色建筑的，外墙保温层的建筑面积不计入建筑容积率。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc71b5b9cbe7_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设、购买、运营绿色建筑的" && !excepted && true then some "外墙保温层的建筑面积不计入建筑容积率" else none
theorem rule_bc71b5b9cbe7_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc71b5b9cbe7_30 s c e stage).isSome = true ↔
    s = true ∧ c "建设、购买、运营绿色建筑的" = true ∧ e = false := by
  simp [check_bc71b5b9cbe7_30, and_assoc, apply_ite Option.isSome]
example : check_bc71b5b9cbe7_30 true (fun _ => true) false 0 = some "外墙保温层的建筑面积不计入建筑容积率" := rfl
example : check_bc71b5b9cbe7_30 true (fun _ => false) false 0 = none := rfl
example : check_bc71b5b9cbe7_30 true (fun _ => true) true 0 = none := rfl
example : check_bc71b5b9cbe7_30 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十六条（节选）　渠道经过山地的，渠堤外坡脚以外各十米至三十米为保护范围；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2a70b631d5a6_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "渠道经过山地的" && !excepted && true then some "渠堤外坡脚以外各十米至三十米为保护范围" else none
theorem rule_2a70b631d5a6_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2a70b631d5a6_26 s c e stage).isSome = true ↔
    s = true ∧ c "渠道经过山地的" = true ∧ e = false := by
  simp [check_2a70b631d5a6_26, and_assoc, apply_ite Option.isSome]
example : check_2a70b631d5a6_26 true (fun _ => true) false 0 = some "渠堤外坡脚以外各十米至三十米为保护范围" := rfl
example : check_2a70b631d5a6_26 true (fun _ => false) false 0 = none := rfl
example : check_2a70b631d5a6_26 true (fun _ => true) true 0 = none := rfl
example : check_2a70b631d5a6_26 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十八条（节选）　燃气管理、市场监督管理、应急管理等有关部门依法对燃气经营者进行燃气安全监督检查时，对有根据认为不符合保障安全生产的国家标准或者行业标准的设施、设备、器材以及违法储存、使用、经营、运输的燃气应当予以查封或者扣押，对违法储存、使用、经营燃气的作业场所予以查封，并依法作出处理决定。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b298f7706940_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "燃气管理、市场监督管理、应急管理等有关部门依法对燃气经营者进行燃气安全监督检查时" && !excepted && (stage == 2) then some "对有根据认为不符合保障安全生产的国家标准或者行业标准的设施、设备、器材以及违法储存、使用、经营、运输的燃气应当予以查封或者扣押，对违法储存、使用、经营燃气的作业场所予以查封，并依法作出处理决定" else none
theorem rule_b298f7706940_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b298f7706940_48 s c e stage).isSome = true ↔
    s = true ∧ c "燃气管理、市场监督管理、应急管理等有关部门依法对燃气经营者进行燃气安全监督检查时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b298f7706940_48, and_assoc, apply_ite Option.isSome]
example : check_b298f7706940_48 true (fun _ => true) false 2 = some "对有根据认为不符合保障安全生产的国家标准或者行业标准的设施、设备、器材以及违法储存、使用、经营、运输的燃气应当予以查封或者扣押，对违法储存、使用、经营燃气的作业场所予以查封，并依法作出处理决定" := rfl
example : check_b298f7706940_48 true (fun _ => false) false 2 = none := rfl
example : check_b298f7706940_48 true (fun _ => true) true 2 = none := rfl
example : check_b298f7706940_48 true (fun _ => true) false 0 = none := rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十条（节选）　接受学前教育和高中阶段教育的，减免学费等相关费用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6bd0c9510954_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "接受学前教育和高中阶段教育的" && !excepted && true then some "减免学费等相关费用" else none
theorem rule_6bd0c9510954_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6bd0c9510954_40 s c e stage).isSome = true ↔
    s = true ∧ c "接受学前教育和高中阶段教育的" = true ∧ e = false := by
  simp [check_6bd0c9510954_40, and_assoc, apply_ite Option.isSome]
example : check_6bd0c9510954_40 true (fun _ => true) false 0 = some "减免学费等相关费用" := rfl
example : check_6bd0c9510954_40 true (fun _ => false) false 0 = none := rfl
example : check_6bd0c9510954_40 true (fun _ => true) true 0 = none := rfl
example : check_6bd0c9510954_40 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十三条（节选）　在著作权保护期内使用该作品的，需经自治区人民政府著作权行政管理部门许可并按规定支付报酬，此项收入上交同级财政。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_efda952372af_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在著作权保护期内使用该作品的" && !excepted && true then some "需经自治区人民政府著作权行政管理部门许可并按规定支付报酬，此项收入上交同级财政" else none
theorem rule_efda952372af_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_efda952372af_13 s c e stage).isSome = true ↔
    s = true ∧ c "在著作权保护期内使用该作品的" = true ∧ e = false := by
  simp [check_efda952372af_13, and_assoc, apply_ite Option.isSome]
example : check_efda952372af_13 true (fun _ => true) false 0 = some "需经自治区人民政府著作权行政管理部门许可并按规定支付报酬，此项收入上交同级财政" := rfl
example : check_efda952372af_13 true (fun _ => false) false 0 = none := rfl
example : check_efda952372af_13 true (fun _ => true) true 0 = none := rfl
example : check_efda952372af_13 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十五条（节选）　图书出版单位出版外国或者台湾、香港、澳门地区的图书，音像制品、电子出版物出版单位出版外国或者台湾、香港、澳门地区的音像制品和电子出版物，以及音像制品、电子出版物复制单位接受外国或者台湾、香港、澳门地区的音像制品、电子出版物制作者委托复制音像制品、电子出版物的，根据国民待遇原则办理有关审核、认证、登记、备案手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_efda952372af_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "图书出版单位出版外国或者台湾、香港、澳门地区的图书，音像制品、电子出版物出版单位出版外国或者台湾、香港、澳门地区的音像制品和电子出版物，以及音像制品、电子出版物复制单位接受外国或者台湾、香港、澳门地区的音像制品、电子出版物制作者委托复制音像制品、电子出版物的" && !excepted && true then some "根据国民待遇原则办理有关审核、认证、登记、备案手续" else none
theorem rule_efda952372af_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_efda952372af_15 s c e stage).isSome = true ↔
    s = true ∧ c "图书出版单位出版外国或者台湾、香港、澳门地区的图书，音像制品、电子出版物出版单位出版外国或者台湾、香港、澳门地区的音像制品和电子出版物，以及音像制品、电子出版物复制单位接受外国或者台湾、香港、澳门地区的音像制品、电子出版物制作者委托复制音像制品、电子出版物的" = true ∧ e = false := by
  simp [check_efda952372af_15, and_assoc, apply_ite Option.isSome]
example : check_efda952372af_15 true (fun _ => true) false 0 = some "根据国民待遇原则办理有关审核、认证、登记、备案手续" := rfl
example : check_efda952372af_15 true (fun _ => false) false 0 = none := rfl
example : check_efda952372af_15 true (fun _ => true) true 0 = none := rfl
example : check_efda952372af_15 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第九条（节选）　行政事业性收费方案，属于全自治区范围的，由自治区归口业务主管部门提出，属设区的市、县（市、区）范围的，由同级人民政府提出，经自治区价格主管部门会同财政主管部门审核后下达执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_78251c3ff5b0_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政事业性收费方案，属于全自治区范围的，由自治区归口业务主管部门提出，属设区的市、县（市、区）范围的" && !excepted && true then some "由同级人民政府提出，经自治区价格主管部门会同财政主管部门审核后下达执行" else none
theorem rule_78251c3ff5b0_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_78251c3ff5b0_9 s c e stage).isSome = true ↔
    s = true ∧ c "行政事业性收费方案，属于全自治区范围的，由自治区归口业务主管部门提出，属设区的市、县（市、区）范围的" = true ∧ e = false := by
  simp [check_78251c3ff5b0_9, and_assoc, apply_ite Option.isSome]
example : check_78251c3ff5b0_9 true (fun _ => true) false 0 = some "由同级人民政府提出，经自治区价格主管部门会同财政主管部门审核后下达执行" := rfl
example : check_78251c3ff5b0_9 true (fun _ => false) false 0 = none := rfl
example : check_78251c3ff5b0_9 true (fun _ => true) true 0 = none := rfl
example : check_78251c3ff5b0_9 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十四条（节选）　对拒不执行的，可以暂停财政拨款或者停止拨付与财政违法行为直接有关的款项，已经拨付的，责令其暂停使用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_39c6fad0c7ba_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对拒不执行的，可以暂停财政拨款或者停止拨付与财政违法行为直接有关的款项，已经拨付的" && !excepted && true then some "责令其暂停使用" else none
theorem rule_39c6fad0c7ba_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_39c6fad0c7ba_24 s c e stage).isSome = true ↔
    s = true ∧ c "对拒不执行的，可以暂停财政拨款或者停止拨付与财政违法行为直接有关的款项，已经拨付的" = true ∧ e = false := by
  simp [check_39c6fad0c7ba_24, and_assoc, apply_ite Option.isSome]
example : check_39c6fad0c7ba_24 true (fun _ => true) false 0 = some "责令其暂停使用" := rfl
example : check_39c6fad0c7ba_24 true (fun _ => false) false 0 = none := rfl
example : check_39c6fad0c7ba_24 true (fun _ => true) true 0 = none := rfl
example : check_39c6fad0c7ba_24 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十七条（节选）　双方都有过错的，按照各自过错的比例分担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2ae4e0e4396f_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "双方都有过错的" && !excepted && true then some "按照各自过错的比例分担赔偿责任" else none
theorem rule_2ae4e0e4396f_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2ae4e0e4396f_47 s c e stage).isSome = true ↔
    s = true ∧ c "双方都有过错的" = true ∧ e = false := by
  simp [check_2ae4e0e4396f_47, and_assoc, apply_ite Option.isSome]
example : check_2ae4e0e4396f_47 true (fun _ => true) false 0 = some "按照各自过错的比例分担赔偿责任" := rfl
example : check_2ae4e0e4396f_47 true (fun _ => false) false 0 = none := rfl
example : check_2ae4e0e4396f_47 true (fun _ => true) true 0 = none := rfl
example : check_2ae4e0e4396f_47 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十七条（节选）　违反本条例第二十五条第六款规定，擅自将已经建成或者投入使用的停车场停用或者改作他用的，由公安机关交通管理部门责令限期恢复使用，逾期不恢复的，从停用或者改作他用之日起按照每日每平方米二元处以罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2ae4e0e4396f_77 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第二十五条第六款规定，擅自将已经建成或者投入使用的停车场停用或者改作他用的，由公安机关交通管理部门责令限期恢复使用，逾期不恢复的" && !excepted && true then some "从停用或者改作他用之日起按照每日每平方米二元处以罚款" else none
theorem rule_2ae4e0e4396f_77 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2ae4e0e4396f_77 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第二十五条第六款规定，擅自将已经建成或者投入使用的停车场停用或者改作他用的，由公安机关交通管理部门责令限期恢复使用，逾期不恢复的" = true ∧ e = false := by
  simp [check_2ae4e0e4396f_77, and_assoc, apply_ite Option.isSome]
example : check_2ae4e0e4396f_77 true (fun _ => true) false 0 = some "从停用或者改作他用之日起按照每日每平方米二元处以罚款" := rfl
example : check_2ae4e0e4396f_77 true (fun _ => false) false 0 = none := rfl
example : check_2ae4e0e4396f_77 true (fun _ => true) true 0 = none := rfl
example : check_2ae4e0e4396f_77 false (fun _ => true) false 1 = none := rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十六条（节选）　县级以上人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后，将与预算、预算调整方案、决算、预算执行情况、审计及整改情况报告等相关的决议、决定、审查结果报告向社会公开。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_716111822760_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后" && !excepted && (stage == 3) then some "将与预算、预算调整方案、决算、预算执行情况、审计及整改情况报告等相关的决议、决定、审查结果报告向社会公开" else none
theorem rule_716111822760_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_716111822760_56 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民代表大会常务委员会在本级人民代表大会或者常务委员会会议结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_716111822760_56, and_assoc, apply_ite Option.isSome]
example : check_716111822760_56 true (fun _ => true) false 3 = some "将与预算、预算调整方案、决算、预算执行情况、审计及整改情况报告等相关的决议、决定、审查结果报告向社会公开" := rfl
example : check_716111822760_56 true (fun _ => false) false 3 = none := rfl
example : check_716111822760_56 true (fun _ => true) true 3 = none := rfl
example : check_716111822760_56 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
