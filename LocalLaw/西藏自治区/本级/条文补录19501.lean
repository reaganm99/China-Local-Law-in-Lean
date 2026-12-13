import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十一条（节选）　经自治区人大常委会任命的国家机关工作人员，在其任职机构名称改变、机构撤销或者合并时，原任职务自行解除，不再办理免职手续；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6075cdd2f89f_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "经自治区人大常委会任命的国家机关工作人员，在其任职机构名称改变、机构撤销或者合并时" && !excepted && (stage == 2) then some "原任职务自行解除，不再办理免职手续" else none
theorem rule_6075cdd2f89f_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6075cdd2f89f_11 s c e stage).isSome = true ↔
    s = true ∧ c "经自治区人大常委会任命的国家机关工作人员，在其任职机构名称改变、机构撤销或者合并时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_6075cdd2f89f_11, and_assoc, apply_ite Option.isSome]
example : check_6075cdd2f89f_11 true (fun _ => true) false 2 = some "原任职务自行解除，不再办理免职手续" := rfl
example : check_6075cdd2f89f_11 true (fun _ => false) false 2 = none := rfl
example : check_6075cdd2f89f_11 true (fun _ => true) true 2 = none := rfl
example : check_6075cdd2f89f_11 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十一条（节选）　常务委员会全体会议听取议案说明后，召开分组会议进行审议；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fa0928595963_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会全体会议听取议案说明后" && !excepted && (stage == 3) then some "召开分组会议进行审议" else none
theorem rule_fa0928595963_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fa0928595963_21 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会全体会议听取议案说明后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_fa0928595963_21, and_assoc, apply_ite Option.isSome]
example : check_fa0928595963_21 true (fun _ => true) false 3 = some "召开分组会议进行审议" := rfl
example : check_fa0928595963_21 true (fun _ => false) false 3 = none := rfl
example : check_fa0928595963_21 true (fun _ => true) true 3 = none := rfl
example : check_fa0928595963_21 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十二条（节选）　县级以上地方各级人民代表大会或者常务委员会在补选上一级人民代表大会代表时，代表候选人获得全体代表或者常务委员会组成人员过半数的赞成票，始得当选。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_41dd7a62095c_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上地方各级人民代表大会或者常务委员会在补选上一级人民代表大会代表时" && !excepted && (stage == 2) then some "代表候选人获得全体代表或者常务委员会组成人员过半数的赞成票，始得当选" else none
theorem rule_41dd7a62095c_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_41dd7a62095c_12 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上地方各级人民代表大会或者常务委员会在补选上一级人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_41dd7a62095c_12, and_assoc, apply_ite Option.isSome]
example : check_41dd7a62095c_12 true (fun _ => true) false 2 = some "代表候选人获得全体代表或者常务委员会组成人员过半数的赞成票，始得当选" := rfl
example : check_41dd7a62095c_12 true (fun _ => false) false 2 = none := rfl
example : check_41dd7a62095c_12 true (fun _ => true) true 2 = none := rfl
example : check_41dd7a62095c_12 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第三条（节选）　自治区各级国家机关在执行职务时，藏语文和国家通用语言文字具有同等效力。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_530fdc978db8_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区各级国家机关在执行职务时" && !excepted && (stage == 2) then some "藏语文和国家通用语言文字具有同等效力" else none
theorem rule_530fdc978db8_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_530fdc978db8_3 s c e stage).isSome = true ↔
    s = true ∧ c "自治区各级国家机关在执行职务时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_530fdc978db8_3, and_assoc, apply_ite Option.isSome]
example : check_530fdc978db8_3 true (fun _ => true) false 2 = some "藏语文和国家通用语言文字具有同等效力" := rfl
example : check_530fdc978db8_3 true (fun _ => false) false 2 = none := rfl
example : check_530fdc978db8_3 true (fun _ => true) true 2 = none := rfl
example : check_530fdc978db8_3 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十九条（节选）　活佛严重违反教义教规或者被追究刑事责任的，依法取消其活佛资格，收回活佛证书，按程序撤销宗教教职人员身份，并予以公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_72b689561d53_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "活佛严重违反教义教规或者被追究刑事责任的" && !excepted && true then some "依法取消其活佛资格，收回活佛证书，按程序撤销宗教教职人员身份，并予以公告" else none
theorem rule_72b689561d53_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_72b689561d53_39 s c e stage).isSome = true ↔
    s = true ∧ c "活佛严重违反教义教规或者被追究刑事责任的" = true ∧ e = false := by
  simp [check_72b689561d53_39, and_assoc, apply_ite Option.isSome]
example : check_72b689561d53_39 true (fun _ => true) false 0 = some "依法取消其活佛资格，收回活佛证书，按程序撤销宗教教职人员身份，并予以公告" := rfl
example : check_72b689561d53_39 true (fun _ => false) false 0 = none := rfl
example : check_72b689561d53_39 true (fun _ => true) true 0 = none := rfl
example : check_72b689561d53_39 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十三条（节选）　利用财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化等相关工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_62a7c8aac3fc_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "利用财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化等相关工作" else none
theorem rule_62a7c8aac3fc_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_62a7c8aac3fc_43 s c e stage).isSome = true ↔
    s = true ∧ c "利用财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，在对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_62a7c8aac3fc_43, and_assoc, apply_ite Option.isSome]
example : check_62a7c8aac3fc_43 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化等相关工作" := rfl
example : check_62a7c8aac3fc_43 true (fun _ => false) false 3 = none := rfl
example : check_62a7c8aac3fc_43 true (fun _ => true) true 3 = none := rfl
example : check_62a7c8aac3fc_43 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十九条（节选）　代表被依法终止代表资格的，其所担任的人民代表大会常务委员会组成人员、专门委员会组成人员或者乡、民族乡、镇的人民代表大会主席、副主席的职务相应终止或者撤销，并予以公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0dd80e945d31_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表被依法终止代表资格的" && !excepted && true then some "其所担任的人民代表大会常务委员会组成人员、专门委员会组成人员或者乡、民族乡、镇的人民代表大会主席、副主席的职务相应终止或者撤销，并予以公告" else none
theorem rule_0dd80e945d31_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0dd80e945d31_29 s c e stage).isSome = true ↔
    s = true ∧ c "代表被依法终止代表资格的" = true ∧ e = false := by
  simp [check_0dd80e945d31_29, and_assoc, apply_ite Option.isSome]
example : check_0dd80e945d31_29 true (fun _ => true) false 0 = some "其所担任的人民代表大会常务委员会组成人员、专门委员会组成人员或者乡、民族乡、镇的人民代表大会主席、副主席的职务相应终止或者撤销，并予以公告" := rfl
example : check_0dd80e945d31_29 true (fun _ => false) false 0 = none := rfl
example : check_0dd80e945d31_29 true (fun _ => true) true 0 = none := rfl
example : check_0dd80e945d31_29 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十一条（节选）　在选民直接选举人民代表大会的代表时，选区全体选民的过半数参加投票，选举有效。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_758e72528b0c_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在选民直接选举人民代表大会的代表时" && !excepted && (stage == 2) then some "选区全体选民的过半数参加投票，选举有效" else none
theorem rule_758e72528b0c_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_758e72528b0c_51 s c e stage).isSome = true ↔
    s = true ∧ c "在选民直接选举人民代表大会的代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_758e72528b0c_51, and_assoc, apply_ite Option.isSome]
example : check_758e72528b0c_51 true (fun _ => true) false 2 = some "选区全体选民的过半数参加投票，选举有效" := rfl
example : check_758e72528b0c_51 true (fun _ => false) false 2 = none := rfl
example : check_758e72528b0c_51 true (fun _ => true) true 2 = none := rfl
example : check_758e72528b0c_51 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十七条（节选）　农牧民专业合作社的生产设施用地和生产性配套辅助设施用地，符合国家和自治区有关规定的，按照农用地管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d65b11640eb8_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农牧民专业合作社的生产设施用地和生产性配套辅助设施用地，符合国家和自治区有关规定的" && !excepted && true then some "按照农用地管理" else none
theorem rule_d65b11640eb8_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d65b11640eb8_37 s c e stage).isSome = true ↔
    s = true ∧ c "农牧民专业合作社的生产设施用地和生产性配套辅助设施用地，符合国家和自治区有关规定的" = true ∧ e = false := by
  simp [check_d65b11640eb8_37, and_assoc, apply_ite Option.isSome]
example : check_d65b11640eb8_37 true (fun _ => true) false 0 = some "按照农用地管理" := rfl
example : check_d65b11640eb8_37 true (fun _ => false) false 0 = none := rfl
example : check_d65b11640eb8_37 true (fun _ => true) true 0 = none := rfl
example : check_d65b11640eb8_37 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十九条（节选）　在县和县以下任教10年以上仍在教师岗位工作的教师的子女，报考本自治区的师范院校的，录取时给予适当照顾。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ebbc5830e5a_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在县和县以下任教10年以上仍在教师岗位工作的教师的子女，报考本自治区的师范院校的" && !excepted && true then some "录取时给予适当照顾" else none
theorem rule_6ebbc5830e5a_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ebbc5830e5a_19 s c e stage).isSome = true ↔
    s = true ∧ c "在县和县以下任教10年以上仍在教师岗位工作的教师的子女，报考本自治区的师范院校的" = true ∧ e = false := by
  simp [check_6ebbc5830e5a_19, and_assoc, apply_ite Option.isSome]
example : check_6ebbc5830e5a_19 true (fun _ => true) false 0 = some "录取时给予适当照顾" := rfl
example : check_6ebbc5830e5a_19 true (fun _ => false) false 0 = none := rfl
example : check_6ebbc5830e5a_19 true (fun _ => true) true 0 = none := rfl
example : check_6ebbc5830e5a_19 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五十一条（节选）　农牧区享受最低生活保障的残疾人参加新型农牧区合作医疗的，其个人缴费部分由县（市、区）人民政府代缴。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1dfd55235607_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农牧区享受最低生活保障的残疾人参加新型农牧区合作医疗的" && !excepted && true then some "其个人缴费部分由县（市、区）人民政府代缴" else none
theorem rule_1dfd55235607_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1dfd55235607_51 s c e stage).isSome = true ↔
    s = true ∧ c "农牧区享受最低生活保障的残疾人参加新型农牧区合作医疗的" = true ∧ e = false := by
  simp [check_1dfd55235607_51, and_assoc, apply_ite Option.isSome]
example : check_1dfd55235607_51 true (fun _ => true) false 0 = some "其个人缴费部分由县（市、区）人民政府代缴" := rfl
example : check_1dfd55235607_51 true (fun _ => false) false 0 = none := rfl
example : check_1dfd55235607_51 true (fun _ => true) true 0 = none := rfl
example : check_1dfd55235607_51 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第五十条（节选）　违反本办法规定，开办生产建设项目或者从事其他生产建设活动造成水土流失不进行治理的，县级以上人民政府水行政主管部门责令限期治理，逾期仍不治理的，可指定有治理能力的单位代为治理，所需费用由违法行为人承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e236ca883642_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本办法规定，开办生产建设项目或者从事其他生产建设活动造成水土流失不进行治理的，县级以上人民政府水行政主管部门责令限期治理，逾期仍不治理的" && !excepted && true then some "可指定有治理能力的单位代为治理，所需费用由违法行为人承担" else none
theorem rule_e236ca883642_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e236ca883642_50 s c e stage).isSome = true ↔
    s = true ∧ c "违反本办法规定，开办生产建设项目或者从事其他生产建设活动造成水土流失不进行治理的，县级以上人民政府水行政主管部门责令限期治理，逾期仍不治理的" = true ∧ e = false := by
  simp [check_e236ca883642_50, and_assoc, apply_ite Option.isSome]
example : check_e236ca883642_50 true (fun _ => true) false 0 = some "可指定有治理能力的单位代为治理，所需费用由违法行为人承担" := rfl
example : check_e236ca883642_50 true (fun _ => false) false 0 = none := rfl
example : check_e236ca883642_50 true (fun _ => true) true 0 = none := rfl
example : check_e236ca883642_50 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十九条（节选）　经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的，不免除经营者对该奖励、赠与或者奖品、赠品及服务所承担的退货、更换、重作、修理以及其他义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb986fca3ed3_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的" && !excepted && true then some "不免除经营者对该奖励、赠与或者奖品、赠品及服务所承担的退货、更换、重作、修理以及其他义务" else none
theorem rule_eb986fca3ed3_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb986fca3ed3_39 s c e stage).isSome = true ↔
    s = true ∧ c "经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的" = true ∧ e = false := by
  simp [check_eb986fca3ed3_39, and_assoc, apply_ite Option.isSome]
example : check_eb986fca3ed3_39 true (fun _ => true) false 0 = some "不免除经营者对该奖励、赠与或者奖品、赠品及服务所承担的退货、更换、重作、修理以及其他义务" := rfl
example : check_eb986fca3ed3_39 true (fun _ => false) false 0 = none := rfl
example : check_eb986fca3ed3_39 true (fun _ => true) true 0 = none := rfl
example : check_eb986fca3ed3_39 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十一条（节选）　领取养殖使用证的单位和个人，无正当理由满一年未从事养殖生产，或者放养量低于当地同类养殖水域平均放养量60％的，视为荒芜。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aa2f8c3a4e9c_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "领取养殖使用证的单位和个人，无正当理由满一年未从事养殖生产，或者放养量低于当地同类养殖水域平均放养量60％的" && !excepted && true then some "视为荒芜" else none
theorem rule_aa2f8c3a4e9c_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aa2f8c3a4e9c_11 s c e stage).isSome = true ↔
    s = true ∧ c "领取养殖使用证的单位和个人，无正当理由满一年未从事养殖生产，或者放养量低于当地同类养殖水域平均放养量60％的" = true ∧ e = false := by
  simp [check_aa2f8c3a4e9c_11, and_assoc, apply_ite Option.isSome]
example : check_aa2f8c3a4e9c_11 true (fun _ => true) false 0 = some "视为荒芜" := rfl
example : check_aa2f8c3a4e9c_11 true (fun _ => false) false 0 = none := rfl
example : check_aa2f8c3a4e9c_11 true (fun _ => true) true 0 = none := rfl
example : check_aa2f8c3a4e9c_11 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十一条（节选）　社会力量兴办科普事业或者投资建设科普场馆（站）设施的，享受国家和自治区对科普事业实行的税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2d48b415f45_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社会力量兴办科普事业或者投资建设科普场馆（站）设施的" && !excepted && true then some "享受国家和自治区对科普事业实行的税收优惠" else none
theorem rule_e2d48b415f45_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2d48b415f45_11 s c e stage).isSome = true ↔
    s = true ∧ c "社会力量兴办科普事业或者投资建设科普场馆（站）设施的" = true ∧ e = false := by
  simp [check_e2d48b415f45_11, and_assoc, apply_ite Option.isSome]
example : check_e2d48b415f45_11 true (fun _ => true) false 0 = some "享受国家和自治区对科普事业实行的税收优惠" := rfl
example : check_e2d48b415f45_11 true (fun _ => false) false 0 = none := rfl
example : check_e2d48b415f45_11 true (fun _ => true) true 0 = none := rfl
example : check_e2d48b415f45_11 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十三条（节选）　保护范围和建设控制地带内新建、改建、扩建建(构)筑物以及绿化、供水、供电、供暖、取水等活动，其工程设计方案应当经文物、住房和城乡建设、水利、电力、生态环境、消防等部门审核同意后，依法报批。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc75d3aab00d_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "保护范围和建设控制地带内新建、改建、扩建建(构)筑物以及绿化、供水、供电、供暖、取水等活动，其工程设计方案应当经文物、住房和城乡建设、水利、电力、生态环境、消防等部门审核同意后" && !excepted && (stage == 3) then some "依法报批" else none
theorem rule_bc75d3aab00d_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc75d3aab00d_13 s c e stage).isSome = true ↔
    s = true ∧ c "保护范围和建设控制地带内新建、改建、扩建建(构)筑物以及绿化、供水、供电、供暖、取水等活动，其工程设计方案应当经文物、住房和城乡建设、水利、电力、生态环境、消防等部门审核同意后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_bc75d3aab00d_13, and_assoc, apply_ite Option.isSome]
example : check_bc75d3aab00d_13 true (fun _ => true) false 3 = some "依法报批" := rfl
example : check_bc75d3aab00d_13 true (fun _ => false) false 3 = none := rfl
example : check_bc75d3aab00d_13 true (fun _ => true) true 3 = none := rfl
example : check_bc75d3aab00d_13 true (fun _ => true) false 0 = none := rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第十三条（节选）　国家和自治区出资勘查的，接受委托勘查的单位为探矿权申请人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_94352a7cabee_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家和自治区出资勘查的" && !excepted && true then some "接受委托勘查的单位为探矿权申请人" else none
theorem rule_94352a7cabee_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_94352a7cabee_13 s c e stage).isSome = true ↔
    s = true ∧ c "国家和自治区出资勘查的" = true ∧ e = false := by
  simp [check_94352a7cabee_13, and_assoc, apply_ite Option.isSome]
example : check_94352a7cabee_13 true (fun _ => true) false 0 = some "接受委托勘查的单位为探矿权申请人" := rfl
example : check_94352a7cabee_13 true (fun _ => false) false 0 = none := rfl
example : check_94352a7cabee_13 true (fun _ => true) true 0 = none := rfl
example : check_94352a7cabee_13 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第二十七条（节选）　有犯罪嫌疑的，移送司法机关处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0ca0e597db78_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有犯罪嫌疑的" && !excepted && true then some "移送司法机关处理" else none
theorem rule_0ca0e597db78_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0ca0e597db78_27 s c e stage).isSome = true ↔
    s = true ∧ c "有犯罪嫌疑的" = true ∧ e = false := by
  simp [check_0ca0e597db78_27, and_assoc, apply_ite Option.isSome]
example : check_0ca0e597db78_27 true (fun _ => true) false 0 = some "移送司法机关处理" := rfl
example : check_0ca0e597db78_27 true (fun _ => false) false 0 = none := rfl
example : check_0ca0e597db78_27 true (fun _ => true) true 0 = none := rfl
example : check_0ca0e597db78_27 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
