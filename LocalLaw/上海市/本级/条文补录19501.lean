import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十四条（节选）　单建地下建设项目单独办理地下建设用地使用权、房屋所有权首次登记的，应当在办理房屋所有权首次登记时，一并办理出入口、通风口等地上建筑物、构筑物的首次登记。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bf55877ae53a_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单建地下建设项目单独办理地下建设用地使用权、房屋所有权首次登记的，应当在办理房屋所有权首次登记时" && !excepted && (stage == 2) then some "一并办理出入口、通风口等地上建筑物、构筑物的首次登记" else none
theorem rule_bf55877ae53a_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bf55877ae53a_24 s c e stage).isSome = true ↔
    s = true ∧ c "单建地下建设项目单独办理地下建设用地使用权、房屋所有权首次登记的，应当在办理房屋所有权首次登记时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_bf55877ae53a_24, and_assoc, apply_ite Option.isSome]
example : check_bf55877ae53a_24 true (fun _ => true) false 2 = some "一并办理出入口、通风口等地上建筑物、构筑物的首次登记" := rfl
example : check_bf55877ae53a_24 true (fun _ => false) false 2 = none := rfl
example : check_bf55877ae53a_24 true (fun _ => true) true 2 = none := rfl
example : check_bf55877ae53a_24 true (fun _ => true) false 0 = none := rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第六条（节选）　对于污染、破坏中华鲟生存的生态环境的行为，法律规定的有关组织向人民法院提起公益诉讼的，市渔业行政主管部门依法给予支持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_33c7f98e845e_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对于污染、破坏中华鲟生存的生态环境的行为，法律规定的有关组织向人民法院提起公益诉讼的" && !excepted && true then some "市渔业行政主管部门依法给予支持" else none
theorem rule_33c7f98e845e_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_33c7f98e845e_6 s c e stage).isSome = true ↔
    s = true ∧ c "对于污染、破坏中华鲟生存的生态环境的行为，法律规定的有关组织向人民法院提起公益诉讼的" = true ∧ e = false := by
  simp [check_33c7f98e845e_6, and_assoc, apply_ite Option.isSome]
example : check_33c7f98e845e_6 true (fun _ => true) false 0 = some "市渔业行政主管部门依法给予支持" := rfl
example : check_33c7f98e845e_6 true (fun _ => false) false 0 = none := rfl
example : check_33c7f98e845e_6 true (fun _ => true) true 0 = none := rfl
example : check_33c7f98e845e_6 false (fun _ => true) false 1 = none := rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第十三条（节选）　列入大会议程的代表议案在交付大会表决前，提出议案的部分代表要求撤回，坚持提出该议案的代表不足十人的，经市人民代表大会主席团同意，大会对该议案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8b14ba6289a5_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入大会议程的代表议案在交付大会表决前，提出议案的部分代表要求撤回，坚持提出该议案的代表不足十人的" && !excepted && true then some "经市人民代表大会主席团同意，大会对该议案的审议即行终止" else none
theorem rule_8b14ba6289a5_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8b14ba6289a5_13 s c e stage).isSome = true ↔
    s = true ∧ c "列入大会议程的代表议案在交付大会表决前，提出议案的部分代表要求撤回，坚持提出该议案的代表不足十人的" = true ∧ e = false := by
  simp [check_8b14ba6289a5_13, and_assoc, apply_ite Option.isSome]
example : check_8b14ba6289a5_13 true (fun _ => true) false 0 = some "经市人民代表大会主席团同意，大会对该议案的审议即行终止" := rfl
example : check_8b14ba6289a5_13 true (fun _ => false) false 0 = none := rfl
example : check_8b14ba6289a5_13 true (fun _ => true) true 0 = none := rfl
example : check_8b14ba6289a5_13 false (fun _ => true) false 1 = none := rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四十九条（节选）　常务委员会组成人员通过网络视频方式出席会议的，采用举手方式或者其他方式表决。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_38835c5162f5_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "常务委员会组成人员通过网络视频方式出席会议的" && !excepted && true then some "采用举手方式或者其他方式表决" else none
theorem rule_38835c5162f5_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_38835c5162f5_49 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会组成人员通过网络视频方式出席会议的" = true ∧ e = false := by
  simp [check_38835c5162f5_49, and_assoc, apply_ite Option.isSome]
example : check_38835c5162f5_49 true (fun _ => true) false 0 = some "采用举手方式或者其他方式表决" := rfl
example : check_38835c5162f5_49 true (fun _ => false) false 0 = none := rfl
example : check_38835c5162f5_49 true (fun _ => true) true 0 = none := rfl
example : check_38835c5162f5_49 false (fun _ => true) false 1 = none := rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十六条（节选）　市人民代表大会选举的国家机关组成人员在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7de648ef3620_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会选举的国家机关组成人员在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_7de648ef3620_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7de648ef3620_56 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会选举的国家机关组成人员在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_7de648ef3620_56, and_assoc, apply_ite Option.isSome]
example : check_7de648ef3620_56 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_7de648ef3620_56 true (fun _ => false) false 3 = none := rfl
example : check_7de648ef3620_56 true (fun _ => true) true 3 = none := rfl
example : check_7de648ef3620_56 true (fun _ => true) false 0 = none := rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十五条（节选）　在主席团对质询案作出处理决定前，提案人要求撤回的，对该质询案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7de648ef3620_65 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在主席团对质询案作出处理决定前，提案人要求撤回的" && !excepted && true then some "对该质询案的审议即行终止" else none
theorem rule_7de648ef3620_65 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7de648ef3620_65 s c e stage).isSome = true ↔
    s = true ∧ c "在主席团对质询案作出处理决定前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_7de648ef3620_65, and_assoc, apply_ite Option.isSome]
example : check_7de648ef3620_65 true (fun _ => true) false 0 = some "对该质询案的审议即行终止" := rfl
example : check_7de648ef3620_65 true (fun _ => false) false 0 = none := rfl
example : check_7de648ef3620_65 true (fun _ => true) true 0 = none := rfl
example : check_7de648ef3620_65 false (fun _ => true) false 1 = none := rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十三条（节选）　主席团成员或者列席主席团会议的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不得超过八分钟，第二次不得超过五分钟。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7de648ef3620_73 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "主席团成员或者列席主席团会议的代表在主席团每次会议上发言的" && !excepted && true then some "每人可以就同一议题发言两次，第一次不得超过八分钟，第二次不得超过五分钟" else none
theorem rule_7de648ef3620_73 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7de648ef3620_73 s c e stage).isSome = true ↔
    s = true ∧ c "主席团成员或者列席主席团会议的代表在主席团每次会议上发言的" = true ∧ e = false := by
  simp [check_7de648ef3620_73, and_assoc, apply_ite Option.isSome]
example : check_7de648ef3620_73 true (fun _ => true) false 0 = some "每人可以就同一议题发言两次，第一次不得超过八分钟，第二次不得超过五分钟" := rfl
example : check_7de648ef3620_73 true (fun _ => false) false 0 = none := rfl
example : check_7de648ef3620_73 true (fun _ => true) true 0 = none := rfl
example : check_7de648ef3620_73 false (fun _ => true) false 1 = none := rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十七条（节选）　前款规定的人员在市人民代表大会会议期间辞职或者被罢免的，以市人民代表大会公告予以公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7de648ef3620_77 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "前款规定的人员在市人民代表大会会议期间辞职或者被罢免的" && !excepted && true then some "以市人民代表大会公告予以公布" else none
theorem rule_7de648ef3620_77 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7de648ef3620_77 s c e stage).isSome = true ↔
    s = true ∧ c "前款规定的人员在市人民代表大会会议期间辞职或者被罢免的" = true ∧ e = false := by
  simp [check_7de648ef3620_77, and_assoc, apply_ite Option.isSome]
example : check_7de648ef3620_77 true (fun _ => true) false 0 = some "以市人民代表大会公告予以公布" := rfl
example : check_7de648ef3620_77 true (fun _ => false) false 0 = none := rfl
example : check_7de648ef3620_77 true (fun _ => true) true 0 = none := rfl
example : check_7de648ef3620_77 false (fun _ => true) false 1 = none := rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第八条（节选）　建立以政府价格主管部门监督检查为主体的，有社会监督、消费者监督、新闻舆论监督、行业监督等共同参与的价格监督体系。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_af5ba4684db7_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建立以政府价格主管部门监督检查为主体的" && !excepted && true then some "有社会监督、消费者监督、新闻舆论监督、行业监督等共同参与的价格监督体系" else none
theorem rule_af5ba4684db7_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_af5ba4684db7_8 s c e stage).isSome = true ↔
    s = true ∧ c "建立以政府价格主管部门监督检查为主体的" = true ∧ e = false := by
  simp [check_af5ba4684db7_8, and_assoc, apply_ite Option.isSome]
example : check_af5ba4684db7_8 true (fun _ => true) false 0 = some "有社会监督、消费者监督、新闻舆论监督、行业监督等共同参与的价格监督体系" := rfl
example : check_af5ba4684db7_8 true (fun _ => false) false 0 = none := rfl
example : check_af5ba4684db7_8 true (fun _ => true) true 0 = none := rfl
example : check_af5ba4684db7_8 false (fun _ => true) false 1 = none := rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十四条（节选）　市公积金管理中心应当在每年三月底前，向社会公布经市公积金管委会审议的上年度住房公积金年报，包括住房公积金归集和使用的情况、财务报告和其他需要说明的情况。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0ef1299d72aa_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市公积金管理中心应当在每年三月底前" && !excepted && (stage == 1) then some "向社会公布经市公积金管委会审议的上年度住房公积金年报，包括住房公积金归集和使用的情况、财务报告和其他需要说明的情况" else none
theorem rule_0ef1299d72aa_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0ef1299d72aa_14 s c e stage).isSome = true ↔
    s = true ∧ c "市公积金管理中心应当在每年三月底前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_0ef1299d72aa_14, and_assoc, apply_ite Option.isSome]
example : check_0ef1299d72aa_14 true (fun _ => true) false 1 = some "向社会公布经市公积金管委会审议的上年度住房公积金年报，包括住房公积金归集和使用的情况、财务报告和其他需要说明的情况" := rfl
example : check_0ef1299d72aa_14 true (fun _ => false) false 1 = none := rfl
example : check_0ef1299d72aa_14 true (fun _ => true) true 1 = none := rfl
example : check_0ef1299d72aa_14 true (fun _ => true) false 0 = none := rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十七条（节选）　宅基地房屋出租用于居住的，鼓励农村集体经济组织自行或者通过与住房租赁企业合作等方式，引导村民统一出租，实行统一管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9246deba8e8_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "宅基地房屋出租用于居住的" && !excepted && true then some "鼓励农村集体经济组织自行或者通过与住房租赁企业合作等方式，引导村民统一出租，实行统一管理" else none
theorem rule_c9246deba8e8_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9246deba8e8_47 s c e stage).isSome = true ↔
    s = true ∧ c "宅基地房屋出租用于居住的" = true ∧ e = false := by
  simp [check_c9246deba8e8_47, and_assoc, apply_ite Option.isSome]
example : check_c9246deba8e8_47 true (fun _ => true) false 0 = some "鼓励农村集体经济组织自行或者通过与住房租赁企业合作等方式，引导村民统一出租，实行统一管理" := rfl
example : check_c9246deba8e8_47 true (fun _ => false) false 0 = none := rfl
example : check_c9246deba8e8_47 true (fun _ => true) true 0 = none := rfl
example : check_c9246deba8e8_47 false (fun _ => true) false 1 = none := rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十六条（节选）　研发机构、高等院校、国有企业的相关负责人根据法律法规和本单位依法制定的规章制度，开展科技成果转化工作，履行了民主决策程序、合理注意义务和监督管理职责的，即视为已履行勤勉尽责义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b064a02fb8d5_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "研发机构、高等院校、国有企业的相关负责人根据法律法规和本单位依法制定的规章制度，开展科技成果转化工作，履行了民主决策程序、合理注意义务和监督管理职责的" && !excepted && true then some "即视为已履行勤勉尽责义务" else none
theorem rule_b064a02fb8d5_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b064a02fb8d5_26 s c e stage).isSome = true ↔
    s = true ∧ c "研发机构、高等院校、国有企业的相关负责人根据法律法规和本单位依法制定的规章制度，开展科技成果转化工作，履行了民主决策程序、合理注意义务和监督管理职责的" = true ∧ e = false := by
  simp [check_b064a02fb8d5_26, and_assoc, apply_ite Option.isSome]
example : check_b064a02fb8d5_26 true (fun _ => true) false 0 = some "即视为已履行勤勉尽责义务" := rfl
example : check_b064a02fb8d5_26 true (fun _ => false) false 0 = none := rfl
example : check_b064a02fb8d5_26 true (fun _ => true) true 0 = none := rfl
example : check_b064a02fb8d5_26 false (fun _ => true) false 1 = none := rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第六十条（节选）　本条例施行前已依法为犬只办理养犬登记的，继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bd4abe27c286_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例施行前已依法为犬只办理养犬登记的" && !excepted && true then some "继续有效" else none
theorem rule_bd4abe27c286_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bd4abe27c286_60 s c e stage).isSome = true ↔
    s = true ∧ c "本条例施行前已依法为犬只办理养犬登记的" = true ∧ e = false := by
  simp [check_bd4abe27c286_60, and_assoc, apply_ite Option.isSome]
example : check_bd4abe27c286_60 true (fun _ => true) false 0 = some "继续有效" := rfl
example : check_bd4abe27c286_60 true (fun _ => false) false 0 = none := rfl
example : check_bd4abe27c286_60 true (fun _ => true) true 0 = none := rfl
example : check_bd4abe27c286_60 false (fun _ => true) false 1 = none := rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十条（节选）　特困人员、最低生活保障家庭成员、最低生活保障边缘家庭成员中六十周岁以上老年人，以及按照规定确定的其他医疗救助对象，参加本市城乡居民基本医疗保险的，对其个人缴费部分给予部分或者全额资助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ce5b2d44e722_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "特困人员、最低生活保障家庭成员、最低生活保障边缘家庭成员中六十周岁以上老年人，以及按照规定确定的其他医疗救助对象，参加本市城乡居民基本医疗保险的" && !excepted && true then some "对其个人缴费部分给予部分或者全额资助" else none
theorem rule_ce5b2d44e722_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ce5b2d44e722_20 s c e stage).isSome = true ↔
    s = true ∧ c "特困人员、最低生活保障家庭成员、最低生活保障边缘家庭成员中六十周岁以上老年人，以及按照规定确定的其他医疗救助对象，参加本市城乡居民基本医疗保险的" = true ∧ e = false := by
  simp [check_ce5b2d44e722_20, and_assoc, apply_ite Option.isSome]
example : check_ce5b2d44e722_20 true (fun _ => true) false 0 = some "对其个人缴费部分给予部分或者全额资助" := rfl
example : check_ce5b2d44e722_20 true (fun _ => false) false 0 = none := rfl
example : check_ce5b2d44e722_20 true (fun _ => true) true 0 = none := rfl
example : check_ce5b2d44e722_20 false (fun _ => true) false 1 = none := rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十条（节选）　采用公证提存方式的，经营者依法与消费者签订书面合同，并共同向公证机构申请办理提存公证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_99fe222c87bb_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采用公证提存方式的" && !excepted && true then some "经营者依法与消费者签订书面合同，并共同向公证机构申请办理提存公证" else none
theorem rule_99fe222c87bb_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_99fe222c87bb_20 s c e stage).isSome = true ↔
    s = true ∧ c "采用公证提存方式的" = true ∧ e = false := by
  simp [check_99fe222c87bb_20, and_assoc, apply_ite Option.isSome]
example : check_99fe222c87bb_20 true (fun _ => true) false 0 = some "经营者依法与消费者签订书面合同，并共同向公证机构申请办理提存公证" := rfl
example : check_99fe222c87bb_20 true (fun _ => false) false 0 = none := rfl
example : check_99fe222c87bb_20 true (fun _ => true) true 0 = none := rfl
example : check_99fe222c87bb_20 false (fun _ => true) false 1 = none := rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十五条（节选）　本条例实施前已经使用的地名，由市地名办汇编入地名录的，视为依照本条例批准的地名。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ca0bdcdcb82c_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例实施前已经使用的地名，由市地名办汇编入地名录的" && !excepted && true then some "视为依照本条例批准的地名" else none
theorem rule_ca0bdcdcb82c_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ca0bdcdcb82c_25 s c e stage).isSome = true ↔
    s = true ∧ c "本条例实施前已经使用的地名，由市地名办汇编入地名录的" = true ∧ e = false := by
  simp [check_ca0bdcdcb82c_25, and_assoc, apply_ite Option.isSome]
example : check_ca0bdcdcb82c_25 true (fun _ => true) false 0 = some "视为依照本条例批准的地名" := rfl
example : check_ca0bdcdcb82c_25 true (fun _ => false) false 0 = none := rfl
example : check_ca0bdcdcb82c_25 true (fun _ => true) true 0 = none := rfl
example : check_ca0bdcdcb82c_25 false (fun _ => true) false 1 = none := rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十六条（节选）　区域更新方案经认定后，更新项目建设单位依法办理立项、土地、规划、建设等手续；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6b4826a0ef79_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "区域更新方案经认定后" && !excepted && (stage == 3) then some "更新项目建设单位依法办理立项、土地、规划、建设等手续" else none
theorem rule_6b4826a0ef79_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6b4826a0ef79_26 s c e stage).isSome = true ↔
    s = true ∧ c "区域更新方案经认定后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6b4826a0ef79_26, and_assoc, apply_ite Option.isSome]
example : check_6b4826a0ef79_26 true (fun _ => true) false 3 = some "更新项目建设单位依法办理立项、土地、规划、建设等手续" := rfl
example : check_6b4826a0ef79_26 true (fun _ => false) false 3 = none := rfl
example : check_6b4826a0ef79_26 true (fun _ => true) true 3 = none := rfl
example : check_6b4826a0ef79_26 true (fun _ => true) false 0 = none := rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第四十二条（节选）　表现突出、成绩显著的，市和区人民政府给予表彰或者奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_65cd11a7a5ee_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "表现突出、成绩显著的" && !excepted && true then some "市和区人民政府给予表彰或者奖励" else none
theorem rule_65cd11a7a5ee_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_65cd11a7a5ee_42 s c e stage).isSome = true ↔
    s = true ∧ c "表现突出、成绩显著的" = true ∧ e = false := by
  simp [check_65cd11a7a5ee_42, and_assoc, apply_ite Option.isSome]
example : check_65cd11a7a5ee_42 true (fun _ => true) false 0 = some "市和区人民政府给予表彰或者奖励" := rfl
example : check_65cd11a7a5ee_42 true (fun _ => false) false 0 = none := rfl
example : check_65cd11a7a5ee_42 true (fun _ => true) true 0 = none := rfl
example : check_65cd11a7a5ee_42 false (fun _ => true) false 1 = none := rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十四条（节选）　出现高温天气或者异常天气时，应当限制或者禁止室外露天作业。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d7062fcb715b_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "出现高温天气或者异常天气时" && !excepted && (stage == 2) then some "应当限制或者禁止室外露天作业" else none
theorem rule_d7062fcb715b_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d7062fcb715b_34 s c e stage).isSome = true ↔
    s = true ∧ c "出现高温天气或者异常天气时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d7062fcb715b_34, and_assoc, apply_ite Option.isSome]
example : check_d7062fcb715b_34 true (fun _ => true) false 2 = some "应当限制或者禁止室外露天作业" := rfl
example : check_d7062fcb715b_34 true (fun _ => false) false 2 = none := rfl
example : check_d7062fcb715b_34 true (fun _ => true) true 2 = none := rfl
example : check_d7062fcb715b_34 true (fun _ => true) false 0 = none := rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十三条（节选）　婚前医学检查的当事人对检查结果有异议，可以按照本条例第四十五条第一款的规定申请医学技术鉴定，经鉴定后，取得《母婴保健医学技术鉴定证明》。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_014077948906_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "婚前医学检查的当事人对检查结果有异议，可以按照本条例第四十五条第一款的规定申请医学技术鉴定，经鉴定后" && !excepted && (stage == 3) then some "取得《母婴保健医学技术鉴定证明》" else none
theorem rule_014077948906_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_014077948906_23 s c e stage).isSome = true ↔
    s = true ∧ c "婚前医学检查的当事人对检查结果有异议，可以按照本条例第四十五条第一款的规定申请医学技术鉴定，经鉴定后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_014077948906_23, and_assoc, apply_ite Option.isSome]
example : check_014077948906_23 true (fun _ => true) false 3 = some "取得《母婴保健医学技术鉴定证明》" := rfl
example : check_014077948906_23 true (fun _ => false) false 3 = none := rfl
example : check_014077948906_23 true (fun _ => true) true 3 = none := rfl
example : check_014077948906_23 true (fun _ => true) false 0 = none := rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十三条（节选）　凡未经许可，进入养殖经营者的水域垂钓的，应赔偿损失，由渔政监督管理机构追回渔获物；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9902f1bb7bab_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "凡未经许可，进入养殖经营者的水域垂钓的" && !excepted && true then some "应赔偿损失，由渔政监督管理机构追回渔获物" else none
theorem rule_9902f1bb7bab_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9902f1bb7bab_23 s c e stage).isSome = true ↔
    s = true ∧ c "凡未经许可，进入养殖经营者的水域垂钓的" = true ∧ e = false := by
  simp [check_9902f1bb7bab_23, and_assoc, apply_ite Option.isSome]
example : check_9902f1bb7bab_23 true (fun _ => true) false 0 = some "应赔偿损失，由渔政监督管理机构追回渔获物" := rfl
example : check_9902f1bb7bab_23 true (fun _ => false) false 0 = none := rfl
example : check_9902f1bb7bab_23 true (fun _ => true) true 0 = none := rfl
example : check_9902f1bb7bab_23 false (fun _ => true) false 1 = none := rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十四条（节选）　渔政监督管理机构对违法行为进行处罚时，应将处罚决定书送达当事人执行。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9902f1bb7bab_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "渔政监督管理机构对违法行为进行处罚时" && !excepted && (stage == 2) then some "应将处罚决定书送达当事人执行" else none
theorem rule_9902f1bb7bab_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9902f1bb7bab_24 s c e stage).isSome = true ↔
    s = true ∧ c "渔政监督管理机构对违法行为进行处罚时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9902f1bb7bab_24, and_assoc, apply_ite Option.isSome]
example : check_9902f1bb7bab_24 true (fun _ => true) false 2 = some "应将处罚决定书送达当事人执行" := rfl
example : check_9902f1bb7bab_24 true (fun _ => false) false 2 = none := rfl
example : check_9902f1bb7bab_24 true (fun _ => true) true 2 = none := rfl
example : check_9902f1bb7bab_24 true (fun _ => true) false 0 = none := rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十二条（节选）　经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的，不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f4f5dee5a30b_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的" && !excepted && true then some "不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任" else none
theorem rule_f4f5dee5a30b_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f4f5dee5a30b_32 s c e stage).isSome = true ↔
    s = true ∧ c "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的" = true ∧ e = false := by
  simp [check_f4f5dee5a30b_32, and_assoc, apply_ite Option.isSome]
example : check_f4f5dee5a30b_32 true (fun _ => true) false 0 = some "不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任" := rfl
example : check_f4f5dee5a30b_32 true (fun _ => false) false 0 = none := rfl
example : check_f4f5dee5a30b_32 true (fun _ => true) true 0 = none := rfl
example : check_f4f5dee5a30b_32 false (fun _ => true) false 1 = none := rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第九条（节选）　每年四月“全国爱国卫生月”期间，本市集中组织开展爱国卫生与健康促进相关活动。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_998b11a0c8b4_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "每年四月“全国爱国卫生月”期间" && !excepted && (stage == 2) then some "本市集中组织开展爱国卫生与健康促进相关活动" else none
theorem rule_998b11a0c8b4_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_998b11a0c8b4_9 s c e stage).isSome = true ↔
    s = true ∧ c "每年四月“全国爱国卫生月”期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_998b11a0c8b4_9, and_assoc, apply_ite Option.isSome]
example : check_998b11a0c8b4_9 true (fun _ => true) false 2 = some "本市集中组织开展爱国卫生与健康促进相关活动" := rfl
example : check_998b11a0c8b4_9 true (fun _ => false) false 2 = none := rfl
example : check_998b11a0c8b4_9 true (fun _ => true) true 2 = none := rfl
example : check_998b11a0c8b4_9 true (fun _ => true) false 0 = none := rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十三条（节选）　开发区内的外商投资企业，按规定纳税有困难的，经企业申请、税务部门批准，可减征或免征工商统一税。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7e9c7fa3b794_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发区内的外商投资企业，按规定纳税有困难的" && !excepted && true then some "经企业申请、税务部门批准，可减征或免征工商统一税" else none
theorem rule_7e9c7fa3b794_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7e9c7fa3b794_23 s c e stage).isSome = true ↔
    s = true ∧ c "开发区内的外商投资企业，按规定纳税有困难的" = true ∧ e = false := by
  simp [check_7e9c7fa3b794_23, and_assoc, apply_ite Option.isSome]
example : check_7e9c7fa3b794_23 true (fun _ => true) false 0 = some "经企业申请、税务部门批准，可减征或免征工商统一税" := rfl
example : check_7e9c7fa3b794_23 true (fun _ => false) false 0 = none := rfl
example : check_7e9c7fa3b794_23 true (fun _ => true) true 0 = none := rfl
example : check_7e9c7fa3b794_23 false (fun _ => true) false 1 = none := rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十条（节选）　本市有关部门公布的统计数据与本级人民政府统计机构公布的相同指标的统计数据不一致的，以政府统计机构公布的统计数据为准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_09241ef1afe9_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本市有关部门公布的统计数据与本级人民政府统计机构公布的相同指标的统计数据不一致的" && !excepted && true then some "以政府统计机构公布的统计数据为准" else none
theorem rule_09241ef1afe9_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_09241ef1afe9_30 s c e stage).isSome = true ↔
    s = true ∧ c "本市有关部门公布的统计数据与本级人民政府统计机构公布的相同指标的统计数据不一致的" = true ∧ e = false := by
  simp [check_09241ef1afe9_30, and_assoc, apply_ite Option.isSome]
example : check_09241ef1afe9_30 true (fun _ => true) false 0 = some "以政府统计机构公布的统计数据为准" := rfl
example : check_09241ef1afe9_30 true (fun _ => false) false 0 = none := rfl
example : check_09241ef1afe9_30 true (fun _ => true) true 0 = none := rfl
example : check_09241ef1afe9_30 false (fun _ => true) false 1 = none := rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第三十三条（节选）　法律法规规定应当提交职工代表大会审议的事项，未按照法定程序提交的，企事业单位的工会有权以书面形式要求纠正，企事业单位应当根据工会的要求予以纠正，并给予书面答复。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e3e8cbd58a1_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法律法规规定应当提交职工代表大会审议的事项，未按照法定程序提交的" && !excepted && true then some "企事业单位的工会有权以书面形式要求纠正，企事业单位应当根据工会的要求予以纠正，并给予书面答复" else none
theorem rule_2e3e8cbd58a1_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e3e8cbd58a1_33 s c e stage).isSome = true ↔
    s = true ∧ c "法律法规规定应当提交职工代表大会审议的事项，未按照法定程序提交的" = true ∧ e = false := by
  simp [check_2e3e8cbd58a1_33, and_assoc, apply_ite Option.isSome]
example : check_2e3e8cbd58a1_33 true (fun _ => true) false 0 = some "企事业单位的工会有权以书面形式要求纠正，企事业单位应当根据工会的要求予以纠正，并给予书面答复" := rfl
example : check_2e3e8cbd58a1_33 true (fun _ => false) false 0 = none := rfl
example : check_2e3e8cbd58a1_33 true (fun _ => true) true 0 = none := rfl
example : check_2e3e8cbd58a1_33 false (fun _ => true) false 1 = none := rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十条（节选）　开展遗体捐献接受工作的单位，受市红十字会委托后，方能开展遗体捐献接受工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ab8a3b0368e8_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "开展遗体捐献接受工作的单位，受市红十字会委托后" && !excepted && (stage == 3) then some "方能开展遗体捐献接受工作" else none
theorem rule_ab8a3b0368e8_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ab8a3b0368e8_10 s c e stage).isSome = true ↔
    s = true ∧ c "开展遗体捐献接受工作的单位，受市红十字会委托后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ab8a3b0368e8_10, and_assoc, apply_ite Option.isSome]
example : check_ab8a3b0368e8_10 true (fun _ => true) false 3 = some "方能开展遗体捐献接受工作" := rfl
example : check_ab8a3b0368e8_10 true (fun _ => false) false 3 = none := rfl
example : check_ab8a3b0368e8_10 true (fun _ => true) true 3 = none := rfl
example : check_ab8a3b0368e8_10 true (fun _ => true) false 0 = none := rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第八条（节选）　因集体协商达不成一致或者未能签订集体合同的，协商代表履行代表职责的期限为自担任协商代表起六个月。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1a6e6038a7bd_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因集体协商达不成一致或者未能签订集体合同的" && !excepted && true then some "协商代表履行代表职责的期限为自担任协商代表起六个月" else none
theorem rule_1a6e6038a7bd_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1a6e6038a7bd_8 s c e stage).isSome = true ↔
    s = true ∧ c "因集体协商达不成一致或者未能签订集体合同的" = true ∧ e = false := by
  simp [check_1a6e6038a7bd_8, and_assoc, apply_ite Option.isSome]
example : check_1a6e6038a7bd_8 true (fun _ => true) false 0 = some "协商代表履行代表职责的期限为自担任协商代表起六个月" := rfl
example : check_1a6e6038a7bd_8 true (fun _ => false) false 0 = none := rfl
example : check_1a6e6038a7bd_8 true (fun _ => true) true 0 = none := rfl
example : check_1a6e6038a7bd_8 false (fun _ => true) false 1 = none := rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十八条（节选）　违反本条例规定，造成事故隐患或者导致事故发生，致使国家利益或者社会公共利益受到侵害的，人民检察院依法探索在城市公共安全等领域开展检察公益诉讼工作。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ce655c35f24_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，造成事故隐患或者导致事故发生，致使国家利益或者社会公共利益受到侵害的" && !excepted && true then some "人民检察院依法探索在城市公共安全等领域开展检察公益诉讼工作" else none
theorem rule_6ce655c35f24_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ce655c35f24_38 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，造成事故隐患或者导致事故发生，致使国家利益或者社会公共利益受到侵害的" = true ∧ e = false := by
  simp [check_6ce655c35f24_38, and_assoc, apply_ite Option.isSome]
example : check_6ce655c35f24_38 true (fun _ => true) false 0 = some "人民检察院依法探索在城市公共安全等领域开展检察公益诉讼工作" := rfl
example : check_6ce655c35f24_38 true (fun _ => false) false 0 = none := rfl
example : check_6ce655c35f24_38 true (fun _ => true) true 0 = none := rfl
example : check_6ce655c35f24_38 false (fun _ => true) false 1 = none := rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十八条（节选）　市和区人大财经委、人大常委会预算工委应当在本级人民代表大会会议举行前，组织本级政府财政、国有资产管理、人力资源和社会保障、医疗保障等部门为本级人大代表解读预算草案。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b22b1f1488f_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市和区人大财经委、人大常委会预算工委应当在本级人民代表大会会议举行前" && !excepted && (stage == 1) then some "组织本级政府财政、国有资产管理、人力资源和社会保障、医疗保障等部门为本级人大代表解读预算草案" else none
theorem rule_9b22b1f1488f_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b22b1f1488f_28 s c e stage).isSome = true ↔
    s = true ∧ c "市和区人大财经委、人大常委会预算工委应当在本级人民代表大会会议举行前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_9b22b1f1488f_28, and_assoc, apply_ite Option.isSome]
example : check_9b22b1f1488f_28 true (fun _ => true) false 1 = some "组织本级政府财政、国有资产管理、人力资源和社会保障、医疗保障等部门为本级人大代表解读预算草案" := rfl
example : check_9b22b1f1488f_28 true (fun _ => false) false 1 = none := rfl
example : check_9b22b1f1488f_28 true (fun _ => true) true 1 = none := rfl
example : check_9b22b1f1488f_28 true (fun _ => true) false 0 = none := rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十九条（节选）　市、区人大常委会或者主任会议在本级人民代表大会会议举行前，听取本级人大财经委、人大常委会预算工委对预算草案的初步审查情况和意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b22b1f1488f_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市、区人大常委会或者主任会议在本级人民代表大会会议举行前" && !excepted && (stage == 1) then some "听取本级人大财经委、人大常委会预算工委对预算草案的初步审查情况和意见" else none
theorem rule_9b22b1f1488f_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b22b1f1488f_29 s c e stage).isSome = true ↔
    s = true ∧ c "市、区人大常委会或者主任会议在本级人民代表大会会议举行前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_9b22b1f1488f_29, and_assoc, apply_ite Option.isSome]
example : check_9b22b1f1488f_29 true (fun _ => true) false 1 = some "听取本级人大财经委、人大常委会预算工委对预算草案的初步审查情况和意见" := rfl
example : check_9b22b1f1488f_29 true (fun _ => false) false 1 = none := rfl
example : check_9b22b1f1488f_29 true (fun _ => true) true 1 = none := rfl
example : check_9b22b1f1488f_29 true (fun _ => true) false 0 = none := rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十条（节选）　各级政府一般应当在本级人民代表大会会议举行的五日前，向本级人大常委会或者乡、镇人大主席团提交预算草案及其报告的正式文本。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b22b1f1488f_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "各级政府一般应当在本级人民代表大会会议举行的五日前" && !excepted && (stage == 1) then some "向本级人大常委会或者乡、镇人大主席团提交预算草案及其报告的正式文本" else none
theorem rule_9b22b1f1488f_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b22b1f1488f_30 s c e stage).isSome = true ↔
    s = true ∧ c "各级政府一般应当在本级人民代表大会会议举行的五日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_9b22b1f1488f_30, and_assoc, apply_ite Option.isSome]
example : check_9b22b1f1488f_30 true (fun _ => true) false 1 = some "向本级人大常委会或者乡、镇人大主席团提交预算草案及其报告的正式文本" := rfl
example : check_9b22b1f1488f_30 true (fun _ => false) false 1 = none := rfl
example : check_9b22b1f1488f_30 true (fun _ => true) true 1 = none := rfl
example : check_9b22b1f1488f_30 true (fun _ => true) false 0 = none := rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十九条（节选）　经各级人民代表大会批准的一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算，在预算执行中依照《中华人民共和国预算法》的规定必须调整的，各级政府应当编制预算调整方案，市、区政府报本级人大常委会审查和批准，乡、镇政府报本级人民代表大会审查和批准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b22b1f1488f_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经各级人民代表大会批准的一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算，在预算执行中依照《中华人民共和国预算法》的规定必须调整的" && !excepted && true then some "各级政府应当编制预算调整方案，市、区政府报本级人大常委会审查和批准，乡、镇政府报本级人民代表大会审查和批准" else none
theorem rule_9b22b1f1488f_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b22b1f1488f_39 s c e stage).isSome = true ↔
    s = true ∧ c "经各级人民代表大会批准的一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算，在预算执行中依照《中华人民共和国预算法》的规定必须调整的" = true ∧ e = false := by
  simp [check_9b22b1f1488f_39, and_assoc, apply_ite Option.isSome]
example : check_9b22b1f1488f_39 true (fun _ => true) false 0 = some "各级政府应当编制预算调整方案，市、区政府报本级人大常委会审查和批准，乡、镇政府报本级人民代表大会审查和批准" := rfl
example : check_9b22b1f1488f_39 true (fun _ => false) false 0 = none := rfl
example : check_9b22b1f1488f_39 true (fun _ => true) true 0 = none := rfl
example : check_9b22b1f1488f_39 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
