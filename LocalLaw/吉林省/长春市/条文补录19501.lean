import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十九条（节选）　市中级人民法院院长提请任免市中级人民法院及其派出的人民法院其他审判人员、市人民检察院检察长提请任免市人民检察院及其派出的人民检察院其他检察人员以及撤销上述人员职务的，其人事任免案由提请机关报市人大人事代表选举委员会审议并提出报告，由主任会议决定是否提请市人大常委会会议审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ca8334b4bb06_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市中级人民法院院长提请任免市中级人民法院及其派出的人民法院其他审判人员、市人民检察院检察长提请任免市人民检察院及其派出的人民检察院其他检察人员以及撤销上述人员职务的" && !excepted && true then some "其人事任免案由提请机关报市人大人事代表选举委员会审议并提出报告，由主任会议决定是否提请市人大常委会会议审议" else none
theorem rule_ca8334b4bb06_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ca8334b4bb06_19 s c e stage).isSome = true ↔
    s = true ∧ c "市中级人民法院院长提请任免市中级人民法院及其派出的人民法院其他审判人员、市人民检察院检察长提请任免市人民检察院及其派出的人民检察院其他检察人员以及撤销上述人员职务的" = true ∧ e = false := by
  simp [check_ca8334b4bb06_19, and_assoc, apply_ite Option.isSome]
example : check_ca8334b4bb06_19 true (fun _ => true) false 0 = some "其人事任免案由提请机关报市人大人事代表选举委员会审议并提出报告，由主任会议决定是否提请市人大常委会会议审议" := rfl
example : check_ca8334b4bb06_19 true (fun _ => false) false 0 = none := rfl
example : check_ca8334b4bb06_19 true (fun _ => true) true 0 = none := rfl
example : check_ca8334b4bb06_19 false (fun _ => true) false 1 = none := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十九条（节选）　由市人大常委会任命的国家机关工作人员，因工作机构撤销或者合并不再担任原职务和在职期间去世的，不再履行免职程序，由提请机关报市人大常委会备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ca8334b4bb06_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "由市人大常委会任命的国家机关工作人员，因工作机构撤销或者合并不再担任原职务和在职期间去世的" && !excepted && true then some "不再履行免职程序，由提请机关报市人大常委会备案" else none
theorem rule_ca8334b4bb06_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ca8334b4bb06_29 s c e stage).isSome = true ↔
    s = true ∧ c "由市人大常委会任命的国家机关工作人员，因工作机构撤销或者合并不再担任原职务和在职期间去世的" = true ∧ e = false := by
  simp [check_ca8334b4bb06_29, and_assoc, apply_ite Option.isSome]
example : check_ca8334b4bb06_29 true (fun _ => true) false 0 = some "不再履行免职程序，由提请机关报市人大常委会备案" := rfl
example : check_ca8334b4bb06_29 true (fun _ => false) false 0 = none := rfl
example : check_ca8334b4bb06_29 true (fun _ => true) true 0 = none := rfl
example : check_ca8334b4bb06_29 false (fun _ => true) false 1 = none := rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十三条（节选）　列入常务委员会会议议程的质询案，提案人要求撤回的，经主任会议研究决定，常务委员会会议同意，对该质询案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9873515ea450_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入常务委员会会议议程的质询案，提案人要求撤回的" && !excepted && true then some "经主任会议研究决定，常务委员会会议同意，对该质询案的审议即行终止" else none
theorem rule_9873515ea450_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9873515ea450_43 s c e stage).isSome = true ↔
    s = true ∧ c "列入常务委员会会议议程的质询案，提案人要求撤回的" = true ∧ e = false := by
  simp [check_9873515ea450_43, and_assoc, apply_ite Option.isSome]
example : check_9873515ea450_43 true (fun _ => true) false 0 = some "经主任会议研究决定，常务委员会会议同意，对该质询案的审议即行终止" := rfl
example : check_9873515ea450_43 true (fun _ => false) false 0 = none := rfl
example : check_9873515ea450_43 true (fun _ => true) true 0 = none := rfl
example : check_9873515ea450_43 false (fun _ => true) false 1 = none := rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十八条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba56b5dabdff_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的" && !excepted && true then some "其常务委员会组成人员、专门委员会组成人员的职务相应终止" else none
theorem rule_ba56b5dabdff_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba56b5dabdff_58 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的" = true ∧ e = false := by
  simp [check_ba56b5dabdff_58, and_assoc, apply_ite Option.isSome]
example : check_ba56b5dabdff_58 true (fun _ => true) false 0 = some "其常务委员会组成人员、专门委员会组成人员的职务相应终止" := rfl
example : check_ba56b5dabdff_58 true (fun _ => false) false 0 = none := rfl
example : check_ba56b5dabdff_58 true (fun _ => true) true 0 = none := rfl
example : check_ba56b5dabdff_58 false (fun _ => true) false 1 = none := rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七十三条（节选）　前款规定的人员在市人民代表大会会议期间辞职或者被罢免的，以市人民代表大会公告予以公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba56b5dabdff_73 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "前款规定的人员在市人民代表大会会议期间辞职或者被罢免的" && !excepted && true then some "以市人民代表大会公告予以公布" else none
theorem rule_ba56b5dabdff_73 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba56b5dabdff_73 s c e stage).isSome = true ↔
    s = true ∧ c "前款规定的人员在市人民代表大会会议期间辞职或者被罢免的" = true ∧ e = false := by
  simp [check_ba56b5dabdff_73, and_assoc, apply_ite Option.isSome]
example : check_ba56b5dabdff_73 true (fun _ => true) false 0 = some "以市人民代表大会公告予以公布" := rfl
example : check_ba56b5dabdff_73 true (fun _ => false) false 0 = none := rfl
example : check_ba56b5dabdff_73 true (fun _ => true) true 0 = none := rfl
example : check_ba56b5dabdff_73 false (fun _ => true) false 1 = none := rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十三条（节选）　同一用户不同类别的用水应当分表计量，由于用户原因不能分表计量的，从高适用水价；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7b8391d0e3f8_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "同一用户不同类别的用水应当分表计量，由于用户原因不能分表计量的" && !excepted && true then some "从高适用水价" else none
theorem rule_7b8391d0e3f8_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7b8391d0e3f8_43 s c e stage).isSome = true ↔
    s = true ∧ c "同一用户不同类别的用水应当分表计量，由于用户原因不能分表计量的" = true ∧ e = false := by
  simp [check_7b8391d0e3f8_43, and_assoc, apply_ite Option.isSome]
example : check_7b8391d0e3f8_43 true (fun _ => true) false 0 = some "从高适用水价" := rfl
example : check_7b8391d0e3f8_43 true (fun _ => false) false 0 = none := rfl
example : check_7b8391d0e3f8_43 true (fun _ => true) true 0 = none := rfl
example : check_7b8391d0e3f8_43 false (fun _ => true) false 1 = none := rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十七条（节选）　属于用户责任造成水表无法计量的，当月水费按照前三个月中最高月用水量计收；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7b8391d0e3f8_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "属于用户责任造成水表无法计量的" && !excepted && true then some "当月水费按照前三个月中最高月用水量计收" else none
theorem rule_7b8391d0e3f8_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7b8391d0e3f8_47 s c e stage).isSome = true ↔
    s = true ∧ c "属于用户责任造成水表无法计量的" = true ∧ e = false := by
  simp [check_7b8391d0e3f8_47, and_assoc, apply_ite Option.isSome]
example : check_7b8391d0e3f8_47 true (fun _ => true) false 0 = some "当月水费按照前三个月中最高月用水量计收" := rfl
example : check_7b8391d0e3f8_47 true (fun _ => false) false 0 = none := rfl
example : check_7b8391d0e3f8_47 true (fun _ => true) true 0 = none := rfl
example : check_7b8391d0e3f8_47 false (fun _ => true) false 1 = none := rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十八条（节选）　农业科研单位和有关院校应当把农业生产中需要解决的技术问题列为研究课题，其科研成果符合第十六条规定的，可以通过农业技术推广机构推广，也可以直接向农业劳动者和农业生产经营者推广。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f2cfa542b52f_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农业科研单位和有关院校应当把农业生产中需要解决的技术问题列为研究课题，其科研成果符合第十六条规定的" && !excepted && true then some "可以通过农业技术推广机构推广，也可以直接向农业劳动者和农业生产经营者推广" else none
theorem rule_f2cfa542b52f_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f2cfa542b52f_18 s c e stage).isSome = true ↔
    s = true ∧ c "农业科研单位和有关院校应当把农业生产中需要解决的技术问题列为研究课题，其科研成果符合第十六条规定的" = true ∧ e = false := by
  simp [check_f2cfa542b52f_18, and_assoc, apply_ite Option.isSome]
example : check_f2cfa542b52f_18 true (fun _ => true) false 0 = some "可以通过农业技术推广机构推广，也可以直接向农业劳动者和农业生产经营者推广" := rfl
example : check_f2cfa542b52f_18 true (fun _ => false) false 0 = none := rfl
example : check_f2cfa542b52f_18 true (fun _ => true) true 0 = none := rfl
example : check_f2cfa542b52f_18 false (fun _ => true) false 1 = none := rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十三条（节选）　常务委员会决定提请代表大会会议审议的法规案，应当在会议举行的３０日前，将法规草案发给代表。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3808b0159140_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会决定提请代表大会会议审议的法规案，应当在会议举行的３０日前" && !excepted && (stage == 1) then some "将法规草案发给代表" else none
theorem rule_3808b0159140_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3808b0159140_13 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会决定提请代表大会会议审议的法规案，应当在会议举行的３０日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_3808b0159140_13, and_assoc, apply_ite Option.isSome]
example : check_3808b0159140_13 true (fun _ => true) false 1 = some "将法规草案发给代表" := rfl
example : check_3808b0159140_13 true (fun _ => false) false 1 = none := rfl
example : check_3808b0159140_13 true (fun _ => true) true 1 = none := rfl
example : check_3808b0159140_13 true (fun _ => true) false 0 = none := rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十三条（节选）　认为记载的权利人、标的物、权利比例等事项有错误的，有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9f45e7c83c59_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "认为记载的权利人、标的物、权利比例等事项有错误的" && !excepted && true then some "有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续" else none
theorem rule_9f45e7c83c59_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9f45e7c83c59_33 s c e stage).isSome = true ↔
    s = true ∧ c "认为记载的权利人、标的物、权利比例等事项有错误的" = true ∧ e = false := by
  simp [check_9f45e7c83c59_33, and_assoc, apply_ite Option.isSome]
example : check_9f45e7c83c59_33 true (fun _ => true) false 0 = some "有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续" := rfl
example : check_9f45e7c83c59_33 true (fun _ => false) false 0 = none := rfl
example : check_9f45e7c83c59_33 true (fun _ => true) true 0 = none := rfl
example : check_9f45e7c83c59_33 false (fun _ => true) false 1 = none := rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第二十七条（节选）　房地产开发企业申请房屋所有权初始登记时，应当对建筑区划内依法属于全体业主共有的公共场所、公共服务设施和物业服务用房等房屋一并申请登记，由登记机构在房屋登记簿上予以记载，不颁发房屋权属证书。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d00e61dcbfa1_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "房地产开发企业申请房屋所有权初始登记时" && !excepted && (stage == 2) then some "应当对建筑区划内依法属于全体业主共有的公共场所、公共服务设施和物业服务用房等房屋一并申请登记，由登记机构在房屋登记簿上予以记载，不颁发房屋权属证书" else none
theorem rule_d00e61dcbfa1_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d00e61dcbfa1_27 s c e stage).isSome = true ↔
    s = true ∧ c "房地产开发企业申请房屋所有权初始登记时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d00e61dcbfa1_27, and_assoc, apply_ite Option.isSome]
example : check_d00e61dcbfa1_27 true (fun _ => true) false 2 = some "应当对建筑区划内依法属于全体业主共有的公共场所、公共服务设施和物业服务用房等房屋一并申请登记，由登记机构在房屋登记簿上予以记载，不颁发房屋权属证书" := rfl
example : check_d00e61dcbfa1_27 true (fun _ => false) false 2 = none := rfl
example : check_d00e61dcbfa1_27 true (fun _ => true) true 2 = none := rfl
example : check_d00e61dcbfa1_27 true (fun _ => true) false 0 = none := rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十七条（节选）　携运禁止出境的档案或者其复制件出境的，海关依法处理后，应当将没收的档案或者其复制件移交给有关档案馆。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7edb59493f97_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "携运禁止出境的档案或者其复制件出境的，海关依法处理后" && !excepted && (stage == 3) then some "应当将没收的档案或者其复制件移交给有关档案馆" else none
theorem rule_7edb59493f97_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7edb59493f97_17 s c e stage).isSome = true ↔
    s = true ∧ c "携运禁止出境的档案或者其复制件出境的，海关依法处理后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_7edb59493f97_17, and_assoc, apply_ite Option.isSome]
example : check_7edb59493f97_17 true (fun _ => true) false 3 = some "应当将没收的档案或者其复制件移交给有关档案馆" := rfl
example : check_7edb59493f97_17 true (fun _ => false) false 3 = none := rfl
example : check_7edb59493f97_17 true (fun _ => true) true 3 = none := rfl
example : check_7edb59493f97_17 true (fun _ => true) false 0 = none := rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十八条（节选）　非农业建设经批准占用永久基本农田的，其农田水利、水土保持等基础设施的补偿费由原投资方按投资比例收回，并重新用于永久基本农田基础设施建设。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ed6aa9107147_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非农业建设经批准占用永久基本农田的" && !excepted && true then some "其农田水利、水土保持等基础设施的补偿费由原投资方按投资比例收回，并重新用于永久基本农田基础设施建设" else none
theorem rule_ed6aa9107147_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ed6aa9107147_18 s c e stage).isSome = true ↔
    s = true ∧ c "非农业建设经批准占用永久基本农田的" = true ∧ e = false := by
  simp [check_ed6aa9107147_18, and_assoc, apply_ite Option.isSome]
example : check_ed6aa9107147_18 true (fun _ => true) false 0 = some "其农田水利、水土保持等基础设施的补偿费由原投资方按投资比例收回，并重新用于永久基本农田基础设施建设" := rfl
example : check_ed6aa9107147_18 true (fun _ => false) false 0 = none := rfl
example : check_ed6aa9107147_18 true (fun _ => true) true 0 = none := rfl
example : check_ed6aa9107147_18 false (fun _ => true) false 1 = none := rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十三条（节选）　政府设立的天使投资机构、高等学校、研究开发机构、国有独资企业（公司）以及国有资本控股公司的相关负责人根据法律法规和本单位依法制定的规章制度，开展科技成果转化工作，履行了民主决策程序、监督管理职责、信息公示义务及合理注意义务的，即视为已经履行勤勉尽责义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_61cff7ee9619_73 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "政府设立的天使投资机构、高等学校、研究开发机构、国有独资企业（公司）以及国有资本控股公司的相关负责人根据法律法规和本单位依法制定的规章制度，开展科技成果转化工作，履行了民主决策程序、监督管理职责、信息公示义务及合理注意义务的" && !excepted && true then some "即视为已经履行勤勉尽责义务" else none
theorem rule_61cff7ee9619_73 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_61cff7ee9619_73 s c e stage).isSome = true ↔
    s = true ∧ c "政府设立的天使投资机构、高等学校、研究开发机构、国有独资企业（公司）以及国有资本控股公司的相关负责人根据法律法规和本单位依法制定的规章制度，开展科技成果转化工作，履行了民主决策程序、监督管理职责、信息公示义务及合理注意义务的" = true ∧ e = false := by
  simp [check_61cff7ee9619_73, and_assoc, apply_ite Option.isSome]
example : check_61cff7ee9619_73 true (fun _ => true) false 0 = some "即视为已经履行勤勉尽责义务" := rfl
example : check_61cff7ee9619_73 true (fun _ => false) false 0 = none := rfl
example : check_61cff7ee9619_73 true (fun _ => true) true 0 = none := rfl
example : check_61cff7ee9619_73 false (fun _ => true) false 1 = none := rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十一条（节选）　拒不出站的，移送公安机关依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2ed894ca30c5_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "拒不出站的" && !excepted && true then some "移送公安机关依法处理" else none
theorem rule_2ed894ca30c5_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2ed894ca30c5_31 s c e stage).isSome = true ↔
    s = true ∧ c "拒不出站的" = true ∧ e = false := by
  simp [check_2ed894ca30c5_31, and_assoc, apply_ite Option.isSome]
example : check_2ed894ca30c5_31 true (fun _ => true) false 0 = some "移送公安机关依法处理" := rfl
example : check_2ed894ca30c5_31 true (fun _ => false) false 0 = none := rfl
example : check_2ed894ca30c5_31 true (fun _ => true) true 0 = none := rfl
example : check_2ed894ca30c5_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
