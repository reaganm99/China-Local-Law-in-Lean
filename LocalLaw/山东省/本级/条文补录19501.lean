import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第九条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_54d1c01650ec_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会常务委员会在省人民代表大会会议举行的一个月前" && !excepted && (stage == 1) then some "将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表" else none
theorem rule_54d1c01650ec_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_54d1c01650ec_9 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会常务委员会在省人民代表大会会议举行的一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_54d1c01650ec_9, and_assoc, apply_ite Option.isSome]
example : check_54d1c01650ec_9 true (fun _ => true) false 1 = some "将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表" := rfl
example : check_54d1c01650ec_9 true (fun _ => false) false 1 = none := rfl
example : check_54d1c01650ec_9 true (fun _ => true) true 1 = none := rfl
example : check_54d1c01650ec_9 true (fun _ => true) false 0 = none := rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第五十四条（节选）　供热企业提供生产用热的，其经营许可管理适用本条例的有关规定，供用热双方的权利义务通过供用热合同约定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a01acc47c94e_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "供热企业提供生产用热的" && !excepted && true then some "其经营许可管理适用本条例的有关规定，供用热双方的权利义务通过供用热合同约定" else none
theorem rule_a01acc47c94e_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a01acc47c94e_54 s c e stage).isSome = true ↔
    s = true ∧ c "供热企业提供生产用热的" = true ∧ e = false := by
  simp [check_a01acc47c94e_54, and_assoc, apply_ite Option.isSome]
example : check_a01acc47c94e_54 true (fun _ => true) false 0 = some "其经营许可管理适用本条例的有关规定，供用热双方的权利义务通过供用热合同约定" := rfl
example : check_a01acc47c94e_54 true (fun _ => false) false 0 = none := rfl
example : check_a01acc47c94e_54 true (fun _ => true) true 0 = none := rfl
example : check_a01acc47c94e_54 false (fun _ => true) false 1 = none := rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十条（节选）　本省以外的高层次人才及其创新创业团队在本省独立或者联合实施科技成果转化的，享受本省的有关优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e048484a5eee_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本省以外的高层次人才及其创新创业团队在本省独立或者联合实施科技成果转化的" && !excepted && true then some "享受本省的有关优惠" else none
theorem rule_e048484a5eee_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e048484a5eee_30 s c e stage).isSome = true ↔
    s = true ∧ c "本省以外的高层次人才及其创新创业团队在本省独立或者联合实施科技成果转化的" = true ∧ e = false := by
  simp [check_e048484a5eee_30, and_assoc, apply_ite Option.isSome]
example : check_e048484a5eee_30 true (fun _ => true) false 0 = some "享受本省的有关优惠" := rfl
example : check_e048484a5eee_30 true (fun _ => false) false 0 = none := rfl
example : check_e048484a5eee_30 true (fun _ => true) true 0 = none := rfl
example : check_e048484a5eee_30 false (fun _ => true) false 1 = none := rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十条（节选）　符合探望配偶、父母条件的职工，其配偶与父亲或母亲同居一地的，职工在探望配偶时，即可同时探望其父亲或者母亲，因此，不能再享受探望父母的待遇。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fab5dfd5c1aa_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "符合探望配偶、父母条件的职工，其配偶与父亲或母亲同居一地的，职工在探望配偶时" && !excepted && (stage == 2) then some "即可同时探望其父亲或者母亲，因此，不能再享受探望父母的待遇" else none
theorem rule_fab5dfd5c1aa_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fab5dfd5c1aa_10 s c e stage).isSome = true ↔
    s = true ∧ c "符合探望配偶、父母条件的职工，其配偶与父亲或母亲同居一地的，职工在探望配偶时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fab5dfd5c1aa_10, and_assoc, apply_ite Option.isSome]
example : check_fab5dfd5c1aa_10 true (fun _ => true) false 2 = some "即可同时探望其父亲或者母亲，因此，不能再享受探望父母的待遇" := rfl
example : check_fab5dfd5c1aa_10 true (fun _ => false) false 2 = none := rfl
example : check_fab5dfd5c1aa_10 true (fun _ => true) true 2 = none := rfl
example : check_fab5dfd5c1aa_10 true (fun _ => true) false 0 = none := rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十二条（节选）　职工在探亲期间，因病超过了假期，必须有公社以上医疗单位证明，经所在单位行政领导批准，可按病假处理。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fab5dfd5c1aa_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "职工在探亲期间" && !excepted && (stage == 2) then some "因病超过了假期，必须有公社以上医疗单位证明，经所在单位行政领导批准，可按病假处理" else none
theorem rule_fab5dfd5c1aa_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fab5dfd5c1aa_12 s c e stage).isSome = true ↔
    s = true ∧ c "职工在探亲期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fab5dfd5c1aa_12, and_assoc, apply_ite Option.isSome]
example : check_fab5dfd5c1aa_12 true (fun _ => true) false 2 = some "因病超过了假期，必须有公社以上医疗单位证明，经所在单位行政领导批准，可按病假处理" := rfl
example : check_fab5dfd5c1aa_12 true (fun _ => false) false 2 = none := rfl
example : check_fab5dfd5c1aa_12 true (fun _ => true) true 2 = none := rfl
example : check_fab5dfd5c1aa_12 true (fun _ => true) false 0 = none := rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第二十二条（节选）　本实施细则实行后，1958年9月16日山东省人民委员会《关于执行国务院〈关于工人、职员回家探亲的假期和工资待遇规定〉的实施细则》同时予以废止。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fab5dfd5c1aa_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本实施细则实行后" && !excepted && (stage == 3) then some "1958年9月16日山东省人民委员会《关于执行国务院〈关于工人、职员回家探亲的假期和工资待遇规定〉的实施细则》同时予以废止" else none
theorem rule_fab5dfd5c1aa_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fab5dfd5c1aa_22 s c e stage).isSome = true ↔
    s = true ∧ c "本实施细则实行后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_fab5dfd5c1aa_22, and_assoc, apply_ite Option.isSome]
example : check_fab5dfd5c1aa_22 true (fun _ => true) false 3 = some "1958年9月16日山东省人民委员会《关于执行国务院〈关于工人、职员回家探亲的假期和工资待遇规定〉的实施细则》同时予以废止" := rfl
example : check_fab5dfd5c1aa_22 true (fun _ => false) false 3 = none := rfl
example : check_fab5dfd5c1aa_22 true (fun _ => true) true 3 = none := rfl
example : check_fab5dfd5c1aa_22 true (fun _ => true) false 0 = none := rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十四条（节选）　集体争议案件或者因履行集体合同发生的争议案件，劳动人事争议仲裁委员会采取公告送达方式送达仲裁文书的，自公告之日起十五日即视为送达。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad20becafe1b_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体争议案件或者因履行集体合同发生的争议案件，劳动人事争议仲裁委员会采取公告送达方式送达仲裁文书的" && !excepted && true then some "自公告之日起十五日即视为送达" else none
theorem rule_ad20becafe1b_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad20becafe1b_44 s c e stage).isSome = true ↔
    s = true ∧ c "集体争议案件或者因履行集体合同发生的争议案件，劳动人事争议仲裁委员会采取公告送达方式送达仲裁文书的" = true ∧ e = false := by
  simp [check_ad20becafe1b_44, and_assoc, apply_ite Option.isSome]
example : check_ad20becafe1b_44 true (fun _ => true) false 0 = some "自公告之日起十五日即视为送达" := rfl
example : check_ad20becafe1b_44 true (fun _ => false) false 0 = none := rfl
example : check_ad20becafe1b_44 true (fun _ => true) true 0 = none := rfl
example : check_ad20becafe1b_44 false (fun _ => true) false 1 = none := rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十五条（节选）　用人单位与劳动者在解除或者终止固定期限劳动合同之日起三个月内，再次与劳动者订立固定期限劳动合同的，视为连续订立二次固定期限劳动合同。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7912c8cb29ce_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位与劳动者在解除或者终止固定期限劳动合同之日起三个月内，再次与劳动者订立固定期限劳动合同的" && !excepted && true then some "视为连续订立二次固定期限劳动合同" else none
theorem rule_7912c8cb29ce_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7912c8cb29ce_15 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位与劳动者在解除或者终止固定期限劳动合同之日起三个月内，再次与劳动者订立固定期限劳动合同的" = true ∧ e = false := by
  simp [check_7912c8cb29ce_15, and_assoc, apply_ite Option.isSome]
example : check_7912c8cb29ce_15 true (fun _ => true) false 0 = some "视为连续订立二次固定期限劳动合同" := rfl
example : check_7912c8cb29ce_15 true (fun _ => false) false 0 = none := rfl
example : check_7912c8cb29ce_15 true (fun _ => true) true 0 = none := rfl
example : check_7912c8cb29ce_15 false (fun _ => true) false 1 = none := rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第五十七条（节选）　南水北调通过胶东调水工程输水的，其工程管理、水质保护、监督保障等有关活动适用《山东省胶东调水条例》。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fc34e37477a7_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "南水北调通过胶东调水工程输水的" && !excepted && true then some "其工程管理、水质保护、监督保障等有关活动适用《山东省胶东调水条例》" else none
theorem rule_fc34e37477a7_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fc34e37477a7_57 s c e stage).isSome = true ↔
    s = true ∧ c "南水北调通过胶东调水工程输水的" = true ∧ e = false := by
  simp [check_fc34e37477a7_57, and_assoc, apply_ite Option.isSome]
example : check_fc34e37477a7_57 true (fun _ => true) false 0 = some "其工程管理、水质保护、监督保障等有关活动适用《山东省胶东调水条例》" := rfl
example : check_fc34e37477a7_57 true (fun _ => false) false 0 = none := rfl
example : check_fc34e37477a7_57 true (fun _ => true) true 0 = none := rfl
example : check_fc34e37477a7_57 false (fun _ => true) false 1 = none := rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第十九条（节选）　历史建筑由城市、县人民政府保护主管部门会同同级文物主管部门组织专家论证后，报本级人民政府确定公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e7762a63ea7_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "历史建筑由城市、县人民政府保护主管部门会同同级文物主管部门组织专家论证后" && !excepted && (stage == 3) then some "报本级人民政府确定公布" else none
theorem rule_0e7762a63ea7_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e7762a63ea7_19 s c e stage).isSome = true ↔
    s = true ∧ c "历史建筑由城市、县人民政府保护主管部门会同同级文物主管部门组织专家论证后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_0e7762a63ea7_19, and_assoc, apply_ite Option.isSome]
example : check_0e7762a63ea7_19 true (fun _ => true) false 3 = some "报本级人民政府确定公布" := rfl
example : check_0e7762a63ea7_19 true (fun _ => false) false 3 = none := rfl
example : check_0e7762a63ea7_19 true (fun _ => true) true 3 = none := rfl
example : check_0e7762a63ea7_19 true (fun _ => true) false 0 = none := rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第九条（节选）　选举不设区的市、市辖区、县人民代表大会代表时，乡、民族乡、镇、城市街道等设立选举工作指导组，作为上一级选举委员会的派出机构，指导所辖选区的选举工作。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1e09e07284c3_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "选举不设区的市、市辖区、县人民代表大会代表时" && !excepted && (stage == 2) then some "乡、民族乡、镇、城市街道等设立选举工作指导组，作为上一级选举委员会的派出机构，指导所辖选区的选举工作" else none
theorem rule_1e09e07284c3_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1e09e07284c3_9 s c e stage).isSome = true ↔
    s = true ∧ c "选举不设区的市、市辖区、县人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_1e09e07284c3_9, and_assoc, apply_ite Option.isSome]
example : check_1e09e07284c3_9 true (fun _ => true) false 2 = some "乡、民族乡、镇、城市街道等设立选举工作指导组，作为上一级选举委员会的派出机构，指导所辖选区的选举工作" := rfl
example : check_1e09e07284c3_9 true (fun _ => false) false 2 = none := rfl
example : check_1e09e07284c3_9 true (fun _ => true) true 2 = none := rfl
example : check_1e09e07284c3_9 true (fun _ => true) false 0 = none := rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十四条（节选）　市辖区的人民政府驻地不在本行政区域内的，其所属机关、团体和企业、事业组织的职工，参加本行政区的人民代表大会代表的选举，不参加驻地县级人民代表大会代表的选举。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1e09e07284c3_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市辖区的人民政府驻地不在本行政区域内的" && !excepted && true then some "其所属机关、团体和企业、事业组织的职工，参加本行政区的人民代表大会代表的选举，不参加驻地县级人民代表大会代表的选举" else none
theorem rule_1e09e07284c3_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1e09e07284c3_14 s c e stage).isSome = true ↔
    s = true ∧ c "市辖区的人民政府驻地不在本行政区域内的" = true ∧ e = false := by
  simp [check_1e09e07284c3_14, and_assoc, apply_ite Option.isSome]
example : check_1e09e07284c3_14 true (fun _ => true) false 0 = some "其所属机关、团体和企业、事业组织的职工，参加本行政区的人民代表大会代表的选举，不参加驻地县级人民代表大会代表的选举" := rfl
example : check_1e09e07284c3_14 true (fun _ => false) false 0 = none := rfl
example : check_1e09e07284c3_14 true (fun _ => true) true 0 = none := rfl
example : check_1e09e07284c3_14 false (fun _ => true) false 1 = none := rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，逐级报请省人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3e603cd6703c_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" && !excepted && true then some "逐级报请省人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求" else none
theorem rule_3e603cd6703c_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3e603cd6703c_23 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" = true ∧ e = false := by
  simp [check_3e603cd6703c_23, and_assoc, apply_ite Option.isSome]
example : check_3e603cd6703c_23 true (fun _ => true) false 0 = some "逐级报请省人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求" := rfl
example : check_3e603cd6703c_23 true (fun _ => false) false 0 = none := rfl
example : check_3e603cd6703c_23 true (fun _ => true) true 0 = none := rfl
example : check_3e603cd6703c_23 false (fun _ => true) false 1 = none := rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第三十一条（节选）　制定机关按照审查意见对规范性文件进行修改或者废止的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3e603cd6703c_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关按照审查意见对规范性文件进行修改或者废止的" && !excepted && true then some "审查终止" else none
theorem rule_3e603cd6703c_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3e603cd6703c_31 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关按照审查意见对规范性文件进行修改或者废止的" = true ∧ e = false := by
  simp [check_3e603cd6703c_31, and_assoc, apply_ite Option.isSome]
example : check_3e603cd6703c_31 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_3e603cd6703c_31 true (fun _ => false) false 0 = none := rfl
example : check_3e603cd6703c_31 true (fun _ => true) true 0 = none := rfl
example : check_3e603cd6703c_31 false (fun _ => true) false 1 = none := rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十八条（节选）　对不符合国家安全要求的，提出处置意见。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_68e7e3060abe_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对不符合国家安全要求的" && !excepted && true then some "提出处置意见" else none
theorem rule_68e7e3060abe_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_68e7e3060abe_18 s c e stage).isSome = true ↔
    s = true ∧ c "对不符合国家安全要求的" = true ∧ e = false := by
  simp [check_68e7e3060abe_18, and_assoc, apply_ite Option.isSome]
example : check_68e7e3060abe_18 true (fun _ => true) false 0 = some "提出处置意见" := rfl
example : check_68e7e3060abe_18 true (fun _ => false) false 0 = none := rfl
example : check_68e7e3060abe_18 true (fun _ => true) true 0 = none := rfl
example : check_68e7e3060abe_18 false (fun _ => true) false 1 = none := rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十一条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请省人民代表大会审议的，提请省人民代表大会会议审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a3ad8d73c99_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请省人民代表大会审议的" && !excepted && true then some "提请省人民代表大会会议审议" else none
theorem rule_0a3ad8d73c99_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a3ad8d73c99_51 s c e stage).isSome = true ↔
    s = true ∧ c "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请省人民代表大会审议的" = true ∧ e = false := by
  simp [check_0a3ad8d73c99_51, and_assoc, apply_ite Option.isSome]
example : check_0a3ad8d73c99_51 true (fun _ => true) false 0 = some "提请省人民代表大会会议审议" := rfl
example : check_0a3ad8d73c99_51 true (fun _ => false) false 0 = none := rfl
example : check_0a3ad8d73c99_51 true (fun _ => true) true 0 = none := rfl
example : check_0a3ad8d73c99_51 false (fun _ => true) false 1 = none := rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十一条（节选）　交付省人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该地方性法规的，会后可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a3ad8d73c99_81 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交付省人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该地方性法规的" && !excepted && true then some "会后可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程" else none
theorem rule_0a3ad8d73c99_81 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a3ad8d73c99_81 s c e stage).isSome = true ↔
    s = true ∧ c "交付省人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该地方性法规的" = true ∧ e = false := by
  simp [check_0a3ad8d73c99_81, and_assoc, apply_ite Option.isSome]
example : check_0a3ad8d73c99_81 true (fun _ => true) false 0 = some "会后可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程" := rfl
example : check_0a3ad8d73c99_81 true (fun _ => false) false 0 = none := rfl
example : check_0a3ad8d73c99_81 true (fun _ => true) true 0 = none := rfl
example : check_0a3ad8d73c99_81 false (fun _ => true) false 1 = none := rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十五条（节选）　对未取得建设用地规划许可证的建设单位和个人批准用地的，县级以上人民政府依法撤销有关批准文件。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7633544400d9_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对未取得建设用地规划许可证的建设单位和个人批准用地的" && !excepted && true then some "县级以上人民政府依法撤销有关批准文件" else none
theorem rule_7633544400d9_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7633544400d9_45 s c e stage).isSome = true ↔
    s = true ∧ c "对未取得建设用地规划许可证的建设单位和个人批准用地的" = true ∧ e = false := by
  simp [check_7633544400d9_45, and_assoc, apply_ite Option.isSome]
example : check_7633544400d9_45 true (fun _ => true) false 0 = some "县级以上人民政府依法撤销有关批准文件" := rfl
example : check_7633544400d9_45 true (fun _ => false) false 0 = none := rfl
example : check_7633544400d9_45 true (fun _ => true) true 0 = none := rfl
example : check_7633544400d9_45 false (fun _ => true) false 1 = none := rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第三十条（节选）　按照本条例规定应当缴纳土地复垦费的单位和个人，不按规定的期限和数量缴纳的，有关人民政府土地行政主管部门应当责令其限期缴纳，逾期仍不缴纳的，依法申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8b9c7bb76098_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "按照本条例规定应当缴纳土地复垦费的单位和个人，不按规定的期限和数量缴纳的，有关人民政府土地行政主管部门应当责令其限期缴纳，逾期仍不缴纳的" && !excepted && true then some "依法申请人民法院强制执行" else none
theorem rule_8b9c7bb76098_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8b9c7bb76098_30 s c e stage).isSome = true ↔
    s = true ∧ c "按照本条例规定应当缴纳土地复垦费的单位和个人，不按规定的期限和数量缴纳的，有关人民政府土地行政主管部门应当责令其限期缴纳，逾期仍不缴纳的" = true ∧ e = false := by
  simp [check_8b9c7bb76098_30, and_assoc, apply_ite Option.isSome]
example : check_8b9c7bb76098_30 true (fun _ => true) false 0 = some "依法申请人民法院强制执行" := rfl
example : check_8b9c7bb76098_30 true (fun _ => false) false 0 = none := rfl
example : check_8b9c7bb76098_30 true (fun _ => true) true 0 = none := rfl
example : check_8b9c7bb76098_30 false (fun _ => true) false 1 = none := rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十七条（节选）　民事商事仲裁裁决被人民法院依法裁定撤销或者不予执行的，当事人就同一纠纷可以根据双方重新达成的仲裁协议申请仲裁，也可以依法向人民法院提起诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9c7edd3960be_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民事商事仲裁裁决被人民法院依法裁定撤销或者不予执行的" && !excepted && true then some "当事人就同一纠纷可以根据双方重新达成的仲裁协议申请仲裁，也可以依法向人民法院提起诉讼" else none
theorem rule_9c7edd3960be_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9c7edd3960be_37 s c e stage).isSome = true ↔
    s = true ∧ c "民事商事仲裁裁决被人民法院依法裁定撤销或者不予执行的" = true ∧ e = false := by
  simp [check_9c7edd3960be_37, and_assoc, apply_ite Option.isSome]
example : check_9c7edd3960be_37 true (fun _ => true) false 0 = some "当事人就同一纠纷可以根据双方重新达成的仲裁协议申请仲裁，也可以依法向人民法院提起诉讼" := rfl
example : check_9c7edd3960be_37 true (fun _ => false) false 0 = none := rfl
example : check_9c7edd3960be_37 true (fun _ => true) true 0 = none := rfl
example : check_9c7edd3960be_37 false (fun _ => true) false 1 = none := rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十条（节选）　认为记载的权利人、标的物、权利比例等事项有错误的，有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4a21d4f72ac0_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "认为记载的权利人、标的物、权利比例等事项有错误的" && !excepted && true then some "有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续" else none
theorem rule_4a21d4f72ac0_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4a21d4f72ac0_50 s c e stage).isSome = true ↔
    s = true ∧ c "认为记载的权利人、标的物、权利比例等事项有错误的" = true ∧ e = false := by
  simp [check_4a21d4f72ac0_50, and_assoc, apply_ite Option.isSome]
example : check_4a21d4f72ac0_50 true (fun _ => true) false 0 = some "有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续" := rfl
example : check_4a21d4f72ac0_50 true (fun _ => false) false 0 = none := rfl
example : check_4a21d4f72ac0_50 true (fun _ => true) true 0 = none := rfl
example : check_4a21d4f72ac0_50 false (fun _ => true) false 1 = none := rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十六条（节选）　违反本条例规定，县级以上人民政府公安、生态环境、住房城乡建设、交通运输、卫生健康、应急管理、市场监督管理、广播电视、城市管理等部门及其工作人员未依法履行与学校安全相关的管理职责的，由本级人民政府或者上级主管部门责令限期改正，逾期不改正的，予以通报批评；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a9a199b748f7_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，县级以上人民政府公安、生态环境、住房城乡建设、交通运输、卫生健康、应急管理、市场监督管理、广播电视、城市管理等部门及其工作人员未依法履行与学校安全相关的管理职责的，由本级人民政府或者上级主管部门责令限期改正，逾期不改正的" && !excepted && true then some "予以通报批评" else none
theorem rule_a9a199b748f7_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a9a199b748f7_56 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，县级以上人民政府公安、生态环境、住房城乡建设、交通运输、卫生健康、应急管理、市场监督管理、广播电视、城市管理等部门及其工作人员未依法履行与学校安全相关的管理职责的，由本级人民政府或者上级主管部门责令限期改正，逾期不改正的" = true ∧ e = false := by
  simp [check_a9a199b748f7_56, and_assoc, apply_ite Option.isSome]
example : check_a9a199b748f7_56 true (fun _ => true) false 0 = some "予以通报批评" := rfl
example : check_a9a199b748f7_56 true (fun _ => false) false 0 = none := rfl
example : check_a9a199b748f7_56 true (fun _ => true) true 0 = none := rfl
example : check_a9a199b748f7_56 false (fun _ => true) false 1 = none := rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十三条（节选）　发生前款所列事故或者事件时，宗教活动场所应当立即报告所在地的公安、应急管理、宗教事务等部门。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7c497a7af6eb_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生前款所列事故或者事件时" && !excepted && (stage == 2) then some "宗教活动场所应当立即报告所在地的公安、应急管理、宗教事务等部门" else none
theorem rule_7c497a7af6eb_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7c497a7af6eb_23 s c e stage).isSome = true ↔
    s = true ∧ c "发生前款所列事故或者事件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7c497a7af6eb_23, and_assoc, apply_ite Option.isSome]
example : check_7c497a7af6eb_23 true (fun _ => true) false 2 = some "宗教活动场所应当立即报告所在地的公安、应急管理、宗教事务等部门" := rfl
example : check_7c497a7af6eb_23 true (fun _ => false) false 2 = none := rfl
example : check_7c497a7af6eb_23 true (fun _ => true) true 2 = none := rfl
example : check_7c497a7af6eb_23 true (fun _ => true) false 0 = none := rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二十一条（节选）　已经当选居民委员会成员的，当选无效，并取消其本届内再次当选的资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4af06e34dada_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已经当选居民委员会成员的" && !excepted && true then some "当选无效，并取消其本届内再次当选的资格" else none
theorem rule_4af06e34dada_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4af06e34dada_21 s c e stage).isSome = true ↔
    s = true ∧ c "已经当选居民委员会成员的" = true ∧ e = false := by
  simp [check_4af06e34dada_21, and_assoc, apply_ite Option.isSome]
example : check_4af06e34dada_21 true (fun _ => true) false 0 = some "当选无效，并取消其本届内再次当选的资格" := rfl
example : check_4af06e34dada_21 true (fun _ => false) false 0 = none := rfl
example : check_4af06e34dada_21 true (fun _ => true) true 0 = none := rfl
example : check_4af06e34dada_21 false (fun _ => true) false 1 = none := rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二十四条（节选）　居民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4af06e34dada_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "居民委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_4af06e34dada_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4af06e34dada_24 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_4af06e34dada_24, and_assoc, apply_ite Option.isSome]
example : check_4af06e34dada_24 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_4af06e34dada_24 true (fun _ => false) false 0 = none := rfl
example : check_4af06e34dada_24 true (fun _ => true) true 0 = none := rfl
example : check_4af06e34dada_24 false (fun _ => true) false 1 = none := rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十九条（节选）　基层工会组织具备《中华人民共和国民法典》规定的法人条件的，依法取得社会团体法人资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b99f33e7e036_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备《中华人民共和国民法典》规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格" else none
theorem rule_b99f33e7e036_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b99f33e7e036_19 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备《中华人民共和国民法典》规定的法人条件的" = true ∧ e = false := by
  simp [check_b99f33e7e036_19, and_assoc, apply_ite Option.isSome]
example : check_b99f33e7e036_19 true (fun _ => true) false 0 = some "依法取得社会团体法人资格" := rfl
example : check_b99f33e7e036_19 true (fun _ => false) false 0 = none := rfl
example : check_b99f33e7e036_19 true (fun _ => true) true 0 = none := rfl
example : check_b99f33e7e036_19 false (fun _ => true) false 1 = none := rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十九条（节选）　开标后，投标人终止或者部分终止投标文件效力的，视为废标，其投标保证金不予退还，该投标人不得计入投标人数。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6abcebca8cd5_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开标后，投标人终止或者部分终止投标文件效力的" && !excepted && true then some "视为废标，其投标保证金不予退还，该投标人不得计入投标人数" else none
theorem rule_6abcebca8cd5_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6abcebca8cd5_29 s c e stage).isSome = true ↔
    s = true ∧ c "开标后，投标人终止或者部分终止投标文件效力的" = true ∧ e = false := by
  simp [check_6abcebca8cd5_29, and_assoc, apply_ite Option.isSome]
example : check_6abcebca8cd5_29 true (fun _ => true) false 0 = some "视为废标，其投标保证金不予退还，该投标人不得计入投标人数" := rfl
example : check_6abcebca8cd5_29 true (fun _ => false) false 0 = none := rfl
example : check_6abcebca8cd5_29 true (fun _ => true) true 0 = none := rfl
example : check_6abcebca8cd5_29 false (fun _ => true) false 1 = none := rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第三十一条（节选）　村民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6b19ac689f38_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_6b19ac689f38_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6b19ac689f38_31 s c e stage).isSome = true ↔
    s = true ∧ c "村民委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_6b19ac689f38_31, and_assoc, apply_ite Option.isSome]
example : check_6b19ac689f38_31 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_6b19ac689f38_31 true (fun _ => false) false 0 = none := rfl
example : check_6b19ac689f38_31 true (fun _ => true) true 0 = none := rfl
example : check_6b19ac689f38_31 false (fun _ => true) false 1 = none := rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十三条（节选）　一次献血四百毫升的，按两次献血计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a7041358959_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "一次献血四百毫升的" && !excepted && true then some "按两次献血计算" else none
theorem rule_0a7041358959_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a7041358959_13 s c e stage).isSome = true ↔
    s = true ∧ c "一次献血四百毫升的" = true ∧ e = false := by
  simp [check_0a7041358959_13, and_assoc, apply_ite Option.isSome]
example : check_0a7041358959_13 true (fun _ => true) false 0 = some "按两次献血计算" := rfl
example : check_0a7041358959_13 true (fun _ => false) false 0 = none := rfl
example : check_0a7041358959_13 true (fun _ => true) true 0 = none := rfl
example : check_0a7041358959_13 false (fun _ => true) false 1 = none := rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十七条（节选）　交通事故死亡人员身份无法确认的，死亡人员所得赔偿款由道路交通事故社会救助基金管理机构代为保管，待死亡人员身份确认后由其转交。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f8d99323e4e3_67 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交通事故死亡人员身份无法确认的" && !excepted && true then some "死亡人员所得赔偿款由道路交通事故社会救助基金管理机构代为保管，待死亡人员身份确认后由其转交" else none
theorem rule_f8d99323e4e3_67 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f8d99323e4e3_67 s c e stage).isSome = true ↔
    s = true ∧ c "交通事故死亡人员身份无法确认的" = true ∧ e = false := by
  simp [check_f8d99323e4e3_67, and_assoc, apply_ite Option.isSome]
example : check_f8d99323e4e3_67 true (fun _ => true) false 0 = some "死亡人员所得赔偿款由道路交通事故社会救助基金管理机构代为保管，待死亡人员身份确认后由其转交" := rfl
example : check_f8d99323e4e3_67 true (fun _ => false) false 0 = none := rfl
example : check_f8d99323e4e3_67 true (fun _ => true) true 0 = none := rfl
example : check_f8d99323e4e3_67 false (fun _ => true) false 1 = none := rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十三条（节选）　慈善信托受托人应当按照信托目的，履行诚信、谨慎、有效管理的义务，不得利用慈善信托财产为自己谋取利益，不得将慈善信托财产转为其固有财产。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5f75e283cdf8_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "慈善信托受托人应当按照信托目的" && !excepted && true then some "履行诚信、谨慎、有效管理的义务，不得利用慈善信托财产为自己谋取利益，不得将慈善信托财产转为其固有财产" else none
theorem rule_5f75e283cdf8_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5f75e283cdf8_43 s c e stage).isSome = true ↔
    s = true ∧ c "慈善信托受托人应当按照信托目的" = true ∧ e = false := by
  simp [check_5f75e283cdf8_43, and_assoc, apply_ite Option.isSome]
example : check_5f75e283cdf8_43 true (fun _ => true) false 0 = some "履行诚信、谨慎、有效管理的义务，不得利用慈善信托财产为自己谋取利益，不得将慈善信托财产转为其固有财产" := rfl
example : check_5f75e283cdf8_43 true (fun _ => false) false 0 = none := rfl
example : check_5f75e283cdf8_43 true (fun _ => true) true 0 = none := rfl
example : check_5f75e283cdf8_43 false (fun _ => true) false 1 = none := rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第六十三条（节选）　民营经济组织涉及外商投资的，同时适用外商投资法律、法规的相关规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_84990a8038d7_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民营经济组织涉及外商投资的" && !excepted && true then some "同时适用外商投资法律、法规的相关规定" else none
theorem rule_84990a8038d7_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_84990a8038d7_63 s c e stage).isSome = true ↔
    s = true ∧ c "民营经济组织涉及外商投资的" = true ∧ e = false := by
  simp [check_84990a8038d7_63, and_assoc, apply_ite Option.isSome]
example : check_84990a8038d7_63 true (fun _ => true) false 0 = some "同时适用外商投资法律、法规的相关规定" := rfl
example : check_84990a8038d7_63 true (fun _ => false) false 0 = none := rfl
example : check_84990a8038d7_63 true (fun _ => true) true 0 = none := rfl
example : check_84990a8038d7_63 false (fun _ => true) false 1 = none := rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十五条（节选）　渡口运营人应当按照渡船核定的载客、载货定额售票、检票，发现渡船超定额载客、载货的，应当及时报告所在地海事管理机构，并禁止渡船驶离渡口。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_be691cf34257_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "渡口运营人应当按照渡船核定的载客、载货定额售票、检票，发现渡船超定额载客、载货的" && !excepted && true then some "应当及时报告所在地海事管理机构，并禁止渡船驶离渡口" else none
theorem rule_be691cf34257_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_be691cf34257_25 s c e stage).isSome = true ↔
    s = true ∧ c "渡口运营人应当按照渡船核定的载客、载货定额售票、检票，发现渡船超定额载客、载货的" = true ∧ e = false := by
  simp [check_be691cf34257_25, and_assoc, apply_ite Option.isSome]
example : check_be691cf34257_25 true (fun _ => true) false 0 = some "应当及时报告所在地海事管理机构，并禁止渡船驶离渡口" := rfl
example : check_be691cf34257_25 true (fun _ => false) false 0 = none := rfl
example : check_be691cf34257_25 true (fun _ => true) true 0 = none := rfl
example : check_be691cf34257_25 false (fun _ => true) false 1 = none := rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十六条（节选）　同一建筑物由两个以上单位使用或者管理的，共用各方依法对自己使用或者管理部分的消防安全负责；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ca9dd422bfcd_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "同一建筑物由两个以上单位使用或者管理的" && !excepted && true then some "共用各方依法对自己使用或者管理部分的消防安全负责" else none
theorem rule_ca9dd422bfcd_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ca9dd422bfcd_36 s c e stage).isSome = true ↔
    s = true ∧ c "同一建筑物由两个以上单位使用或者管理的" = true ∧ e = false := by
  simp [check_ca9dd422bfcd_36, and_assoc, apply_ite Option.isSome]
example : check_ca9dd422bfcd_36 true (fun _ => true) false 0 = some "共用各方依法对自己使用或者管理部分的消防安全负责" := rfl
example : check_ca9dd422bfcd_36 true (fun _ => false) false 0 = none := rfl
example : check_ca9dd422bfcd_36 true (fun _ => true) true 0 = none := rfl
example : check_ca9dd422bfcd_36 false (fun _ => true) false 1 = none := rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十二条（节选）　设区的市、县（市、区）人民政府需要设置、调整强制隔离戒毒场所的，应当经省禁毒委员会审核后，报省人民政府批准。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6858842852fa_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "设区的市、县（市、区）人民政府需要设置、调整强制隔离戒毒场所的，应当经省禁毒委员会审核后" && !excepted && (stage == 3) then some "报省人民政府批准" else none
theorem rule_6858842852fa_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6858842852fa_42 s c e stage).isSome = true ↔
    s = true ∧ c "设区的市、县（市、区）人民政府需要设置、调整强制隔离戒毒场所的，应当经省禁毒委员会审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6858842852fa_42, and_assoc, apply_ite Option.isSome]
example : check_6858842852fa_42 true (fun _ => true) false 3 = some "报省人民政府批准" := rfl
example : check_6858842852fa_42 true (fun _ => false) false 3 = none := rfl
example : check_6858842852fa_42 true (fun _ => true) true 3 = none := rfl
example : check_6858842852fa_42 true (fun _ => true) false 0 = none := rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第十六条（节选）　县级以上人民政府财政部门应当在实施监督检查的三日前，向被监督主体送达监督检查通知书；
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cd437c1825a7_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府财政部门应当在实施监督检查的三日前" && !excepted && (stage == 1) then some "向被监督主体送达监督检查通知书" else none
theorem rule_cd437c1825a7_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cd437c1825a7_16 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府财政部门应当在实施监督检查的三日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_cd437c1825a7_16, and_assoc, apply_ite Option.isSome]
example : check_cd437c1825a7_16 true (fun _ => true) false 1 = some "向被监督主体送达监督检查通知书" := rfl
example : check_cd437c1825a7_16 true (fun _ => false) false 1 = none := rfl
example : check_cd437c1825a7_16 true (fun _ => true) true 1 = none := rfl
example : check_cd437c1825a7_16 true (fun _ => true) false 0 = none := rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十四条（节选）　利用清理河（渠）道的泥沙生产建材产品的，经资源综合利用行政主管部门认定，省国土资源和财政部门批准，免交矿产资源补偿费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6f95209abc2d_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用清理河（渠）道的泥沙生产建材产品的" && !excepted && true then some "经资源综合利用行政主管部门认定，省国土资源和财政部门批准，免交矿产资源补偿费" else none
theorem rule_6f95209abc2d_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6f95209abc2d_34 s c e stage).isSome = true ↔
    s = true ∧ c "利用清理河（渠）道的泥沙生产建材产品的" = true ∧ e = false := by
  simp [check_6f95209abc2d_34, and_assoc, apply_ite Option.isSome]
example : check_6f95209abc2d_34 true (fun _ => true) false 0 = some "经资源综合利用行政主管部门认定，省国土资源和财政部门批准，免交矿产资源补偿费" := rfl
example : check_6f95209abc2d_34 true (fun _ => false) false 0 = none := rfl
example : check_6f95209abc2d_34 true (fun _ => true) true 0 = none := rfl
example : check_6f95209abc2d_34 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
