import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第二条（节选）　乡、镇人民政府是乡、镇人民代表大会的执行机关，是国家的基层行政机关，受上级人民政府领导，对乡、镇人民代表大会和上级人民政府负责并报告工作，乡、镇人民代表大会闭会期间，受乡、镇人民代表大会主席团监督。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3612aca98493_2 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "乡、镇人民政府是乡、镇人民代表大会的执行机关，是国家的基层行政机关，受上级人民政府领导，对乡、镇人民代表大会和上级人民政府负责并报告工作，乡、镇人民代表大会闭会期间" && !excepted && (stage == 2) then some "受乡、镇人民代表大会主席团监督" else none
theorem rule_3612aca98493_2 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3612aca98493_2 s c e stage).isSome = true ↔
    s = true ∧ c "乡、镇人民政府是乡、镇人民代表大会的执行机关，是国家的基层行政机关，受上级人民政府领导，对乡、镇人民代表大会和上级人民政府负责并报告工作，乡、镇人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_3612aca98493_2, and_assoc, apply_ite Option.isSome]
example : check_3612aca98493_2 true (fun _ => true) false 2 = some "受乡、镇人民代表大会主席团监督" := rfl
example : check_3612aca98493_2 true (fun _ => false) false 2 = none := rfl
example : check_3612aca98493_2 true (fun _ => true) true 2 = none := rfl
example : check_3612aca98493_2 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十四条（节选）　夫妻一方为本自治区户籍，另一方为其他省（自治区、直辖市）户籍的，双方户籍所在地关于再生育子女的规定不一致的，按照有利于当事人的原则适用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d5e54530b5b8_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "夫妻一方为本自治区户籍，另一方为其他省（自治区、直辖市）户籍的，双方户籍所在地关于再生育子女的规定不一致的" && !excepted && true then some "按照有利于当事人的原则适用" else none
theorem rule_d5e54530b5b8_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d5e54530b5b8_24 s c e stage).isSome = true ↔
    s = true ∧ c "夫妻一方为本自治区户籍，另一方为其他省（自治区、直辖市）户籍的，双方户籍所在地关于再生育子女的规定不一致的" = true ∧ e = false := by
  simp [check_d5e54530b5b8_24, and_assoc, apply_ite Option.isSome]
example : check_d5e54530b5b8_24 true (fun _ => true) false 0 = some "按照有利于当事人的原则适用" := rfl
example : check_d5e54530b5b8_24 true (fun _ => false) false 0 = none := rfl
example : check_d5e54530b5b8_24 true (fun _ => true) true 0 = none := rfl
example : check_d5e54530b5b8_24 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十八条（节选）　自治区人民政府应当在下一次自治区人民代表大会会议召开前，向自治区人大常委会报告代表建议、批评和意见的办理情况，经自治区人大常委会会议审议后，印发下一次自治区人民代表大会会议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8ced354526ef_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民政府应当在下一次自治区人民代表大会会议召开前，向自治区人大常委会报告代表建议、批评和意见的办理情况，经自治区人大常委会会议审议后" && !excepted && (stage == 3) then some "印发下一次自治区人民代表大会会议" else none
theorem rule_8ced354526ef_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8ced354526ef_38 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民政府应当在下一次自治区人民代表大会会议召开前，向自治区人大常委会报告代表建议、批评和意见的办理情况，经自治区人大常委会会议审议后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_8ced354526ef_38, and_assoc, apply_ite Option.isSome]
example : check_8ced354526ef_38 true (fun _ => true) false 3 = some "印发下一次自治区人民代表大会会议" := rfl
example : check_8ced354526ef_38 true (fun _ => false) false 3 = none := rfl
example : check_8ced354526ef_38 true (fun _ => true) true 3 = none := rfl
example : check_8ced354526ef_38 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十七条（节选）　常务委员会会议审议自治区人民政府组成人员、自治区监察委员会副主任、自治区高级人民法院副院长、自治区人民检察院副检察长的任命议案时，根据主任会议安排，被提名人在常务委员会会议上与组成人员见面，作简短的书面或口头供职发言。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_68a99bfa92ab_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会会议审议自治区人民政府组成人员、自治区监察委员会副主任、自治区高级人民法院副院长、自治区人民检察院副检察长的任命议案时" && !excepted && (stage == 2) then some "根据主任会议安排，被提名人在常务委员会会议上与组成人员见面，作简短的书面或口头供职发言" else none
theorem rule_68a99bfa92ab_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_68a99bfa92ab_27 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会会议审议自治区人民政府组成人员、自治区监察委员会副主任、自治区高级人民法院副院长、自治区人民检察院副检察长的任命议案时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_68a99bfa92ab_27, and_assoc, apply_ite Option.isSome]
example : check_68a99bfa92ab_27 true (fun _ => true) false 2 = some "根据主任会议安排，被提名人在常务委员会会议上与组成人员见面，作简短的书面或口头供职发言" := rfl
example : check_68a99bfa92ab_27 true (fun _ => false) false 2 = none := rfl
example : check_68a99bfa92ab_27 true (fun _ => true) true 2 = none := rfl
example : check_68a99bfa92ab_27 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十五条（节选）　自治区人民代表大会选举的国家工作人员在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86c365e18969_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会选举的国家工作人员在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_86c365e18969_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86c365e18969_45 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会选举的国家工作人员在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_86c365e18969_45, and_assoc, apply_ite Option.isSome]
example : check_86c365e18969_45 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_86c365e18969_45 true (fun _ => false) false 3 = none := rfl
example : check_86c365e18969_45 true (fun _ => true) true 3 = none := rfl
example : check_86c365e18969_45 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十七条（节选）　罢免案由主席团交会议审议后，提请大会全体会议表决；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_86c365e18969_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "罢免案由主席团交会议审议后" && !excepted && (stage == 3) then some "提请大会全体会议表决" else none
theorem rule_86c365e18969_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_86c365e18969_47 s c e stage).isSome = true ↔
    s = true ∧ c "罢免案由主席团交会议审议后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_86c365e18969_47, and_assoc, apply_ite Option.isSome]
example : check_86c365e18969_47 true (fun _ => true) false 3 = some "提请大会全体会议表决" := rfl
example : check_86c365e18969_47 true (fun _ => false) false 3 = none := rfl
example : check_86c365e18969_47 true (fun _ => true) true 3 = none := rfl
example : check_86c365e18969_47 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十八条（节选）　调解协议书签订后，人民调解委员会应当告知当事人可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ccf5c4647fde_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "调解协议书签订后" && !excepted && (stage == 3) then some "人民调解委员会应当告知当事人可以自调解协议生效之日起三十日内共同向人民法院申请司法确认" else none
theorem rule_ccf5c4647fde_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ccf5c4647fde_28 s c e stage).isSome = true ↔
    s = true ∧ c "调解协议书签订后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ccf5c4647fde_28, and_assoc, apply_ite Option.isSome]
example : check_ccf5c4647fde_28 true (fun _ => true) false 3 = some "人民调解委员会应当告知当事人可以自调解协议生效之日起三十日内共同向人民法院申请司法确认" := rfl
example : check_ccf5c4647fde_28 true (fun _ => false) false 3 = none := rfl
example : check_ccf5c4647fde_28 true (fun _ => true) true 3 = none := rfl
example : check_ccf5c4647fde_28 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第九条（节选）　县级以上公安机关在用人额度内提出辅警招聘计划，经同级机构编制、财政、人力资源社会保障等部门审核，报同级人民政府批准后，会同人力资源社会保障部门组织实施。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d35b3c504bec_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上公安机关在用人额度内提出辅警招聘计划，经同级机构编制、财政、人力资源社会保障等部门审核，报同级人民政府批准后" && !excepted && (stage == 3) then some "会同人力资源社会保障部门组织实施" else none
theorem rule_d35b3c504bec_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d35b3c504bec_9 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上公安机关在用人额度内提出辅警招聘计划，经同级机构编制、财政、人力资源社会保障等部门审核，报同级人民政府批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d35b3c504bec_9, and_assoc, apply_ite Option.isSome]
example : check_d35b3c504bec_9 true (fun _ => true) false 3 = some "会同人力资源社会保障部门组织实施" := rfl
example : check_d35b3c504bec_9 true (fun _ => false) false 3 = none := rfl
example : check_d35b3c504bec_9 true (fun _ => true) true 3 = none := rfl
example : check_d35b3c504bec_9 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十二条（节选）　参加辅警招聘的人员，按照考试、体能测试、体检、考察、公示等程序被决定聘用后，公安机关应与其签订劳动合同。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d35b3c504bec_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "参加辅警招聘的人员，按照考试、体能测试、体检、考察、公示等程序被决定聘用后" && !excepted && (stage == 3) then some "公安机关应与其签订劳动合同" else none
theorem rule_d35b3c504bec_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d35b3c504bec_12 s c e stage).isSome = true ↔
    s = true ∧ c "参加辅警招聘的人员，按照考试、体能测试、体检、考察、公示等程序被决定聘用后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d35b3c504bec_12, and_assoc, apply_ite Option.isSome]
example : check_d35b3c504bec_12 true (fun _ => true) false 3 = some "公安机关应与其签订劳动合同" := rfl
example : check_d35b3c504bec_12 true (fun _ => false) false 3 = none := rfl
example : check_d35b3c504bec_12 true (fun _ => true) true 3 = none := rfl
example : check_d35b3c504bec_12 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十条（节选）　辅警因工受伤、致残、死亡的，依法享受相关待遇；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d35b3c504bec_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "辅警因工受伤、致残、死亡的" && !excepted && true then some "依法享受相关待遇" else none
theorem rule_d35b3c504bec_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d35b3c504bec_20 s c e stage).isSome = true ↔
    s = true ∧ c "辅警因工受伤、致残、死亡的" = true ∧ e = false := by
  simp [check_d35b3c504bec_20, and_assoc, apply_ite Option.isSome]
example : check_d35b3c504bec_20 true (fun _ => true) false 0 = some "依法享受相关待遇" := rfl
example : check_d35b3c504bec_20 true (fun _ => false) false 0 = none := rfl
example : check_d35b3c504bec_20 true (fun _ => true) true 0 = none := rfl
example : check_d35b3c504bec_20 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十条（节选）　养老机构可以依法设立内部医疗机构（诊所、卫生室、医疗室）,符合基本医疗保险协议机构准入条件的，纳入基本医疗保险协议机构管理范围。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_89febef5e369_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "养老机构可以依法设立内部医疗机构（诊所、卫生室、医疗室）,符合基本医疗保险协议机构准入条件的" && !excepted && true then some "纳入基本医疗保险协议机构管理范围" else none
theorem rule_89febef5e369_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_89febef5e369_30 s c e stage).isSome = true ↔
    s = true ∧ c "养老机构可以依法设立内部医疗机构（诊所、卫生室、医疗室）,符合基本医疗保险协议机构准入条件的" = true ∧ e = false := by
  simp [check_89febef5e369_30, and_assoc, apply_ite Option.isSome]
example : check_89febef5e369_30 true (fun _ => true) false 0 = some "纳入基本医疗保险协议机构管理范围" := rfl
example : check_89febef5e369_30 true (fun _ => false) false 0 = none := rfl
example : check_89febef5e369_30 true (fun _ => true) true 0 = none := rfl
example : check_89febef5e369_30 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十三条（节选）　散养动物的单位和个人发现病死或者死因不明动物及其产品的，应当及时向当地动物卫生监督机构报告，由当地动物卫生监督机构监督处理；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4a2c796ccf81_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "散养动物的单位和个人发现病死或者死因不明动物及其产品的" && !excepted && true then some "应当及时向当地动物卫生监督机构报告，由当地动物卫生监督机构监督处理" else none
theorem rule_4a2c796ccf81_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4a2c796ccf81_13 s c e stage).isSome = true ↔
    s = true ∧ c "散养动物的单位和个人发现病死或者死因不明动物及其产品的" = true ∧ e = false := by
  simp [check_4a2c796ccf81_13, and_assoc, apply_ite Option.isSome]
example : check_4a2c796ccf81_13 true (fun _ => true) false 0 = some "应当及时向当地动物卫生监督机构报告，由当地动物卫生监督机构监督处理" := rfl
example : check_4a2c796ccf81_13 true (fun _ => false) false 0 = none := rfl
example : check_4a2c796ccf81_13 true (fun _ => true) true 0 = none := rfl
example : check_4a2c796ccf81_13 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十四条（节选）　对选民登记后迁出原选区的，列入新迁入的选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_da67b11b6fa3_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民登记后迁出原选区的" && !excepted && true then some "列入新迁入的选区的选民名单" else none
theorem rule_da67b11b6fa3_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_da67b11b6fa3_24 s c e stage).isSome = true ↔
    s = true ∧ c "对选民登记后迁出原选区的" = true ∧ e = false := by
  simp [check_da67b11b6fa3_24, and_assoc, apply_ite Option.isSome]
example : check_da67b11b6fa3_24 true (fun _ => true) false 0 = some "列入新迁入的选区的选民名单" := rfl
example : check_da67b11b6fa3_24 true (fun _ => false) false 0 = none := rfl
example : check_da67b11b6fa3_24 true (fun _ => true) true 0 = none := rfl
example : check_da67b11b6fa3_24 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十二条（节选）　兼职主席、副主席或者委员自任职之日起，任职期限长于原劳动合同的剩余期限的，其劳动合同期限自动延长至任期期满。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_14a8966173ab_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "兼职主席、副主席或者委员自任职之日起，任职期限长于原劳动合同的剩余期限的" && !excepted && true then some "其劳动合同期限自动延长至任期期满" else none
theorem rule_14a8966173ab_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_14a8966173ab_12 s c e stage).isSome = true ↔
    s = true ∧ c "兼职主席、副主席或者委员自任职之日起，任职期限长于原劳动合同的剩余期限的" = true ∧ e = false := by
  simp [check_14a8966173ab_12, and_assoc, apply_ite Option.isSome]
example : check_14a8966173ab_12 true (fun _ => true) false 0 = some "其劳动合同期限自动延长至任期期满" := rfl
example : check_14a8966173ab_12 true (fun _ => false) false 0 = none := rfl
example : check_14a8966173ab_12 true (fun _ => true) true 0 = none := rfl
example : check_14a8966173ab_12 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十六条（节选）　基层工会组织具备民法典规定的法人条件的，依法取得社会团体法人资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_14a8966173ab_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备民法典规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格" else none
theorem rule_14a8966173ab_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_14a8966173ab_16 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备民法典规定的法人条件的" = true ∧ e = false := by
  simp [check_14a8966173ab_16, and_assoc, apply_ite Option.isSome]
example : check_14a8966173ab_16 true (fun _ => true) false 0 = some "依法取得社会团体法人资格" := rfl
example : check_14a8966173ab_16 true (fun _ => false) false 0 = none := rfl
example : check_14a8966173ab_16 true (fun _ => true) true 0 = none := rfl
example : check_14a8966173ab_16 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第三条（节选）　归侨、侨眷身份需要确认的，由申请人持所在单位、乡镇人民政府、街道办事处或者户籍所在地公安机关根据其人事档案、本人提供的有效证件出具的亲属关系证明，由县级以上人民政府侨务工作部门确认。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a65552261a7d_3 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "归侨、侨眷身份需要确认的" && !excepted && true then some "由申请人持所在单位、乡镇人民政府、街道办事处或者户籍所在地公安机关根据其人事档案、本人提供的有效证件出具的亲属关系证明，由县级以上人民政府侨务工作部门确认" else none
theorem rule_a65552261a7d_3 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a65552261a7d_3 s c e stage).isSome = true ↔
    s = true ∧ c "归侨、侨眷身份需要确认的" = true ∧ e = false := by
  simp [check_a65552261a7d_3, and_assoc, apply_ite Option.isSome]
example : check_a65552261a7d_3 true (fun _ => true) false 0 = some "由申请人持所在单位、乡镇人民政府、街道办事处或者户籍所在地公安机关根据其人事档案、本人提供的有效证件出具的亲属关系证明，由县级以上人民政府侨务工作部门确认" := rfl
example : check_a65552261a7d_3 true (fun _ => false) false 0 = none := rfl
example : check_a65552261a7d_3 true (fun _ => true) true 0 = none := rfl
example : check_a65552261a7d_3 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，可在接到处罚通知之日起15日内，向作出处罚决定的机关的上一级行政机关申请复议；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f50ca03f939c_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人对行政处罚决定不服的" && !excepted && true then some "可在接到处罚通知之日起15日内，向作出处罚决定的机关的上一级行政机关申请复议" else none
theorem rule_f50ca03f939c_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f50ca03f939c_32 s c e stage).isSome = true ↔
    s = true ∧ c "当事人对行政处罚决定不服的" = true ∧ e = false := by
  simp [check_f50ca03f939c_32, and_assoc, apply_ite Option.isSome]
example : check_f50ca03f939c_32 true (fun _ => true) false 0 = some "可在接到处罚通知之日起15日内，向作出处罚决定的机关的上一级行政机关申请复议" := rfl
example : check_f50ca03f939c_32 true (fun _ => false) false 0 = none := rfl
example : check_f50ca03f939c_32 true (fun _ => true) true 0 = none := rfl
example : check_f50ca03f939c_32 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十八条（节选）　违反本办法第十八条规定的，由消防救援机构责令限期改正，逾期不改正的，责令停止使用，可以并处一千元以上五千元以下罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c603a37ff111_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本办法第十八条规定的，由消防救援机构责令限期改正，逾期不改正的" && !excepted && true then some "责令停止使用，可以并处一千元以上五千元以下罚款" else none
theorem rule_c603a37ff111_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c603a37ff111_38 s c e stage).isSome = true ↔
    s = true ∧ c "违反本办法第十八条规定的，由消防救援机构责令限期改正，逾期不改正的" = true ∧ e = false := by
  simp [check_c603a37ff111_38, and_assoc, apply_ite Option.isSome]
example : check_c603a37ff111_38 true (fun _ => true) false 0 = some "责令停止使用，可以并处一千元以上五千元以下罚款" := rfl
example : check_c603a37ff111_38 true (fun _ => false) false 0 = none := rfl
example : check_c603a37ff111_38 true (fun _ => true) true 0 = none := rfl
example : check_c603a37ff111_38 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十九条（节选）　开发节能新技术、进口节能研发用品、购置节能专用设备的，享受国家规定的税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cc38368cd389_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发节能新技术、进口节能研发用品、购置节能专用设备的" && !excepted && true then some "享受国家规定的税收优惠" else none
theorem rule_cc38368cd389_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cc38368cd389_39 s c e stage).isSome = true ↔
    s = true ∧ c "开发节能新技术、进口节能研发用品、购置节能专用设备的" = true ∧ e = false := by
  simp [check_cc38368cd389_39, and_assoc, apply_ite Option.isSome]
example : check_cc38368cd389_39 true (fun _ => true) false 0 = some "享受国家规定的税收优惠" := rfl
example : check_cc38368cd389_39 true (fun _ => false) false 0 = none := rfl
example : check_cc38368cd389_39 true (fun _ => true) true 0 = none := rfl
example : check_cc38368cd389_39 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十二条（节选）　被审计单位的财政收支、财务收支违反国家规定，审计机关认为对直接负责的主管人员和其他直接责任人员依法应当给予处分的，应当向被审计单位提出处理建议，或者移送监察机关和有关主管机关、单位处理，有关机关、单位应当将处理结果书面告知审计机关。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4fb2fbdb2a09_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被审计单位的财政收支、财务收支违反国家规定，审计机关认为对直接负责的主管人员和其他直接责任人员依法应当给予处分的" && !excepted && true then some "应当向被审计单位提出处理建议，或者移送监察机关和有关主管机关、单位处理，有关机关、单位应当将处理结果书面告知审计机关" else none
theorem rule_4fb2fbdb2a09_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4fb2fbdb2a09_42 s c e stage).isSome = true ↔
    s = true ∧ c "被审计单位的财政收支、财务收支违反国家规定，审计机关认为对直接负责的主管人员和其他直接责任人员依法应当给予处分的" = true ∧ e = false := by
  simp [check_4fb2fbdb2a09_42, and_assoc, apply_ite Option.isSome]
example : check_4fb2fbdb2a09_42 true (fun _ => true) false 0 = some "应当向被审计单位提出处理建议，或者移送监察机关和有关主管机关、单位处理，有关机关、单位应当将处理结果书面告知审计机关" := rfl
example : check_4fb2fbdb2a09_42 true (fun _ => false) false 0 = none := rfl
example : check_4fb2fbdb2a09_42 true (fun _ => true) true 0 = none := rfl
example : check_4fb2fbdb2a09_42 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十一条（节选）　建设工程造价咨询企业在自治区行政区域内从事建设工程造价咨询业务的，登录自治区建筑市场监管信息系统上传相关信息，接受建设行政主管部门的监督管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_dc8ed44634e3_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设工程造价咨询企业在自治区行政区域内从事建设工程造价咨询业务的" && !excepted && true then some "登录自治区建筑市场监管信息系统上传相关信息，接受建设行政主管部门的监督管理" else none
theorem rule_dc8ed44634e3_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_dc8ed44634e3_31 s c e stage).isSome = true ↔
    s = true ∧ c "建设工程造价咨询企业在自治区行政区域内从事建设工程造价咨询业务的" = true ∧ e = false := by
  simp [check_dc8ed44634e3_31, and_assoc, apply_ite Option.isSome]
example : check_dc8ed44634e3_31 true (fun _ => true) false 0 = some "登录自治区建筑市场监管信息系统上传相关信息，接受建设行政主管部门的监督管理" := rfl
example : check_dc8ed44634e3_31 true (fun _ => false) false 0 = none := rfl
example : check_dc8ed44634e3_31 true (fun _ => true) true 0 = none := rfl
example : check_dc8ed44634e3_31 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十二条（节选）　数据处理者委托他人处理数据的，受托方对委托处理的原始数据、过程数据、结果数据等，不享有数据资源持有、加工使用和产品经营权益。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a517d136b85e_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "数据处理者委托他人处理数据的" && !excepted && true then some "受托方对委托处理的原始数据、过程数据、结果数据等，不享有数据资源持有、加工使用和产品经营权益" else none
theorem rule_a517d136b85e_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a517d136b85e_22 s c e stage).isSome = true ↔
    s = true ∧ c "数据处理者委托他人处理数据的" = true ∧ e = false := by
  simp [check_a517d136b85e_22, and_assoc, apply_ite Option.isSome]
example : check_a517d136b85e_22 true (fun _ => true) false 0 = some "受托方对委托处理的原始数据、过程数据、结果数据等，不享有数据资源持有、加工使用和产品经营权益" := rfl
example : check_a517d136b85e_22 true (fun _ => false) false 0 = none := rfl
example : check_a517d136b85e_22 true (fun _ => true) true 0 = none := rfl
example : check_a517d136b85e_22 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十二条（节选）　村民的出生日期以居民身份证为准，未办理居民身份证的，以户口簿登记的信息为准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_03e8974e4416_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民的出生日期以居民身份证为准，未办理居民身份证的" && !excepted && true then some "以户口簿登记的信息为准" else none
theorem rule_03e8974e4416_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_03e8974e4416_12 s c e stage).isSome = true ↔
    s = true ∧ c "村民的出生日期以居民身份证为准，未办理居民身份证的" = true ∧ e = false := by
  simp [check_03e8974e4416_12, and_assoc, apply_ite Option.isSome]
example : check_03e8974e4416_12 true (fun _ => true) false 0 = some "以户口簿登记的信息为准" := rfl
example : check_03e8974e4416_12 true (fun _ => false) false 0 = none := rfl
example : check_03e8974e4416_12 true (fun _ => true) true 0 = none := rfl
example : check_03e8974e4416_12 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十四条（节选）　采取无候选人选举方式的，在选举日按照本村应选职位直接进行投票选举。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_03e8974e4416_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采取无候选人选举方式的" && !excepted && true then some "在选举日按照本村应选职位直接进行投票选举" else none
theorem rule_03e8974e4416_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_03e8974e4416_24 s c e stage).isSome = true ↔
    s = true ∧ c "采取无候选人选举方式的" = true ∧ e = false := by
  simp [check_03e8974e4416_24, and_assoc, apply_ite Option.isSome]
example : check_03e8974e4416_24 true (fun _ => true) false 0 = some "在选举日按照本村应选职位直接进行投票选举" := rfl
example : check_03e8974e4416_24 true (fun _ => false) false 0 = none := rfl
example : check_03e8974e4416_24 true (fun _ => true) true 0 = none := rfl
example : check_03e8974e4416_24 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十九条（节选）　农药或者其他农业投入品使用者为个人的，处一千元以上一万元以下罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_acb9fa39af93_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农药或者其他农业投入品使用者为个人的" && !excepted && true then some "处一千元以上一万元以下罚款" else none
theorem rule_acb9fa39af93_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_acb9fa39af93_49 s c e stage).isSome = true ↔
    s = true ∧ c "农药或者其他农业投入品使用者为个人的" = true ∧ e = false := by
  simp [check_acb9fa39af93_49, and_assoc, apply_ite Option.isSome]
example : check_acb9fa39af93_49 true (fun _ => true) false 0 = some "处一千元以上一万元以下罚款" := rfl
example : check_acb9fa39af93_49 true (fun _ => false) false 0 = none := rfl
example : check_acb9fa39af93_49 true (fun _ => true) true 0 = none := rfl
example : check_acb9fa39af93_49 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十五条（节选）　用水责任人不明的，或者在县级以上人民政府规定的禁稻地区种稻的，水工程管理机构不予供水。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c7120a31bcb_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用水责任人不明的，或者在县级以上人民政府规定的禁稻地区种稻的" && !excepted && true then some "水工程管理机构不予供水" else none
theorem rule_1c7120a31bcb_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c7120a31bcb_35 s c e stage).isSome = true ↔
    s = true ∧ c "用水责任人不明的，或者在县级以上人民政府规定的禁稻地区种稻的" = true ∧ e = false := by
  simp [check_1c7120a31bcb_35, and_assoc, apply_ite Option.isSome]
example : check_1c7120a31bcb_35 true (fun _ => true) false 0 = some "水工程管理机构不予供水" := rfl
example : check_1c7120a31bcb_35 true (fun _ => false) false 0 = none := rfl
example : check_1c7120a31bcb_35 true (fun _ => true) true 0 = none := rfl
example : check_1c7120a31bcb_35 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十二条（节选）　逾期不改正的，收回《清真食品准营证》。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_90ce0cc03161_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期不改正的" && !excepted && true then some "收回《清真食品准营证》" else none
theorem rule_90ce0cc03161_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_90ce0cc03161_32 s c e stage).isSome = true ↔
    s = true ∧ c "逾期不改正的" = true ∧ e = false := by
  simp [check_90ce0cc03161_32, and_assoc, apply_ite Option.isSome]
example : check_90ce0cc03161_32 true (fun _ => true) false 0 = some "收回《清真食品准营证》" := rfl
example : check_90ce0cc03161_32 true (fun _ => false) false 0 = none := rfl
example : check_90ce0cc03161_32 true (fun _ => true) true 0 = none := rfl
example : check_90ce0cc03161_32 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十条（节选）　转让知识产权的，依法享受相关税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_34823ee79c50_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "转让知识产权的" && !excepted && true then some "依法享受相关税收优惠" else none
theorem rule_34823ee79c50_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_34823ee79c50_50 s c e stage).isSome = true ↔
    s = true ∧ c "转让知识产权的" = true ∧ e = false := by
  simp [check_34823ee79c50_50, and_assoc, apply_ite Option.isSome]
example : check_34823ee79c50_50 true (fun _ => true) false 0 = some "依法享受相关税收优惠" := rfl
example : check_34823ee79c50_50 true (fun _ => false) false 0 = none := rfl
example : check_34823ee79c50_50 true (fun _ => true) true 0 = none := rfl
example : check_34823ee79c50_50 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十一条（节选）　被确认为最低生活保障对象、特困人员、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象的，确认结果共享、互认，其他社会救助管理部门可以不再重复审核。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_719fa6e5c2d3_71 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "被确认为最低生活保障对象、特困人员、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象的" && !excepted && true then some "确认结果共享、互认，其他社会救助管理部门可以不再重复审核" else none
theorem rule_719fa6e5c2d3_71 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_719fa6e5c2d3_71 s c e stage).isSome = true ↔
    s = true ∧ c "被确认为最低生活保障对象、特困人员、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象的" = true ∧ e = false := by
  simp [check_719fa6e5c2d3_71, and_assoc, apply_ite Option.isSome]
example : check_719fa6e5c2d3_71 true (fun _ => true) false 0 = some "确认结果共享、互认，其他社会救助管理部门可以不再重复审核" := rfl
example : check_719fa6e5c2d3_71 true (fun _ => false) false 0 = none := rfl
example : check_719fa6e5c2d3_71 true (fun _ => true) true 0 = none := rfl
example : check_719fa6e5c2d3_71 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十四条（节选）　社区康复人员应当自收到责令社区康复决定书之日起十五日内到社区康复执行地乡（镇）人民政府、街道办事处报到，无正当理由逾期不报到的，视为拒绝接受社区康复。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_031f7a523a6c_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "社区康复人员应当自收到责令社区康复决定书之日起十五日内到社区康复执行地乡（镇）人民政府、街道办事处报到，无正当理由逾期不报到的" && !excepted && true then some "视为拒绝接受社区康复" else none
theorem rule_031f7a523a6c_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_031f7a523a6c_34 s c e stage).isSome = true ↔
    s = true ∧ c "社区康复人员应当自收到责令社区康复决定书之日起十五日内到社区康复执行地乡（镇）人民政府、街道办事处报到，无正当理由逾期不报到的" = true ∧ e = false := by
  simp [check_031f7a523a6c_34, and_assoc, apply_ite Option.isSome]
example : check_031f7a523a6c_34 true (fun _ => true) false 0 = some "视为拒绝接受社区康复" := rfl
example : check_031f7a523a6c_34 true (fun _ => false) false 0 = none := rfl
example : check_031f7a523a6c_34 true (fun _ => true) true 0 = none := rfl
example : check_031f7a523a6c_34 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十三条（节选）　企业和社会组织以投资、提供生产项目、技术服务等方式参与戒毒康复场所运行的，享受国家和自治区规定的扶持政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_031f7a523a6c_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业和社会组织以投资、提供生产项目、技术服务等方式参与戒毒康复场所运行的" && !excepted && true then some "享受国家和自治区规定的扶持政策" else none
theorem rule_031f7a523a6c_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_031f7a523a6c_43 s c e stage).isSome = true ↔
    s = true ∧ c "企业和社会组织以投资、提供生产项目、技术服务等方式参与戒毒康复场所运行的" = true ∧ e = false := by
  simp [check_031f7a523a6c_43, and_assoc, apply_ite Option.isSome]
example : check_031f7a523a6c_43 true (fun _ => true) false 0 = some "享受国家和自治区规定的扶持政策" := rfl
example : check_031f7a523a6c_43 true (fun _ => false) false 0 = none := rfl
example : check_031f7a523a6c_43 true (fun _ => true) true 0 = none := rfl
example : check_031f7a523a6c_43 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十四条（节选）　建设、运营绿色建筑，采用墙体保温技术的，增加的建筑面积不计入容积率核算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_91cf92da8b5d_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设、运营绿色建筑，采用墙体保温技术的" && !excepted && true then some "增加的建筑面积不计入容积率核算" else none
theorem rule_91cf92da8b5d_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_91cf92da8b5d_34 s c e stage).isSome = true ↔
    s = true ∧ c "建设、运营绿色建筑，采用墙体保温技术的" = true ∧ e = false := by
  simp [check_91cf92da8b5d_34, and_assoc, apply_ite Option.isSome]
example : check_91cf92da8b5d_34 true (fun _ => true) false 0 = some "增加的建筑面积不计入容积率核算" := rfl
example : check_91cf92da8b5d_34 true (fun _ => false) false 0 = none := rfl
example : check_91cf92da8b5d_34 true (fun _ => true) true 0 = none := rfl
example : check_91cf92da8b5d_34 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十三条（节选）　享受最低生活保障、特困供养待遇、重点优抚对象和计划生育特殊家庭的老年人死亡的，免除基本丧葬服务费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3a8c87355fcf_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "享受最低生活保障、特困供养待遇、重点优抚对象和计划生育特殊家庭的老年人死亡的" && !excepted && true then some "免除基本丧葬服务费" else none
theorem rule_3a8c87355fcf_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3a8c87355fcf_23 s c e stage).isSome = true ↔
    s = true ∧ c "享受最低生活保障、特困供养待遇、重点优抚对象和计划生育特殊家庭的老年人死亡的" = true ∧ e = false := by
  simp [check_3a8c87355fcf_23, and_assoc, apply_ite Option.isSome]
example : check_3a8c87355fcf_23 true (fun _ => true) false 0 = some "免除基本丧葬服务费" := rfl
example : check_3a8c87355fcf_23 true (fun _ => false) false 0 = none := rfl
example : check_3a8c87355fcf_23 true (fun _ => true) true 0 = none := rfl
example : check_3a8c87355fcf_23 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十条（节选）　公民、法人或者其他组织认为行政行为侵犯其合法权益的，可以自知道或者应当知道该行政行为之日起六十日内提出行政复议申请；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_df8f935d28cb_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公民、法人或者其他组织认为行政行为侵犯其合法权益的" && !excepted && true then some "可以自知道或者应当知道该行政行为之日起六十日内提出行政复议申请" else none
theorem rule_df8f935d28cb_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_df8f935d28cb_10 s c e stage).isSome = true ↔
    s = true ∧ c "公民、法人或者其他组织认为行政行为侵犯其合法权益的" = true ∧ e = false := by
  simp [check_df8f935d28cb_10, and_assoc, apply_ite Option.isSome]
example : check_df8f935d28cb_10 true (fun _ => true) false 0 = some "可以自知道或者应当知道该行政行为之日起六十日内提出行政复议申请" := rfl
example : check_df8f935d28cb_10 true (fun _ => false) false 0 = none := rfl
example : check_df8f935d28cb_10 true (fun _ => true) true 0 = none := rfl
example : check_df8f935d28cb_10 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十二条（节选）　对县级以上人民政府设立的行使行政职权的非常设机构作出的行政行为不服的，以设立该非常设机构的人民政府为被申请人，向上一级人民政府申请行政复议；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_df8f935d28cb_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对县级以上人民政府设立的行使行政职权的非常设机构作出的行政行为不服的" && !excepted && true then some "以设立该非常设机构的人民政府为被申请人，向上一级人民政府申请行政复议" else none
theorem rule_df8f935d28cb_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_df8f935d28cb_22 s c e stage).isSome = true ↔
    s = true ∧ c "对县级以上人民政府设立的行使行政职权的非常设机构作出的行政行为不服的" = true ∧ e = false := by
  simp [check_df8f935d28cb_22, and_assoc, apply_ite Option.isSome]
example : check_df8f935d28cb_22 true (fun _ => true) false 0 = some "以设立该非常设机构的人民政府为被申请人，向上一级人民政府申请行政复议" := rfl
example : check_df8f935d28cb_22 true (fun _ => false) false 0 = none := rfl
example : check_df8f935d28cb_22 true (fun _ => true) true 0 = none := rfl
example : check_df8f935d28cb_22 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十四条（节选）　对不符合标准的，不予批准并提出书面整改意见，由使用单位进行整改后重新报批。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9eda0f7342eb_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对不符合标准的" && !excepted && true then some "不予批准并提出书面整改意见，由使用单位进行整改后重新报批" else none
theorem rule_9eda0f7342eb_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9eda0f7342eb_14 s c e stage).isSome = true ↔
    s = true ∧ c "对不符合标准的" = true ∧ e = false := by
  simp [check_9eda0f7342eb_14, and_assoc, apply_ite Option.isSome]
example : check_9eda0f7342eb_14 true (fun _ => true) false 0 = some "不予批准并提出书面整改意见，由使用单位进行整改后重新报批" := rfl
example : check_9eda0f7342eb_14 true (fun _ => false) false 0 = none := rfl
example : check_9eda0f7342eb_14 true (fun _ => true) true 0 = none := rfl
example : check_9eda0f7342eb_14 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十条（节选）　宁夏商检机构对已报验的进口商品，应当在索赔期限内检验完毕，检验合格的，出具检验情况通知单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f48e19602511_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "宁夏商检机构对已报验的进口商品，应当在索赔期限内检验完毕，检验合格的" && !excepted && true then some "出具检验情况通知单" else none
theorem rule_f48e19602511_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f48e19602511_10 s c e stage).isSome = true ↔
    s = true ∧ c "宁夏商检机构对已报验的进口商品，应当在索赔期限内检验完毕，检验合格的" = true ∧ e = false := by
  simp [check_f48e19602511_10, and_assoc, apply_ite Option.isSome]
example : check_f48e19602511_10 true (fun _ => true) false 0 = some "出具检验情况通知单" := rfl
example : check_f48e19602511_10 true (fun _ => false) false 0 = none := rfl
example : check_f48e19602511_10 true (fun _ => true) true 0 = none := rfl
example : check_f48e19602511_10 false (fun _ => true) false 1 = none := rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十一条（节选）　大型进口成套设备及其材料到货后，宁夏商检机构派检验人员驻现场检验或者监督检查；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f48e19602511_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "大型进口成套设备及其材料到货后" && !excepted && (stage == 3) then some "宁夏商检机构派检验人员驻现场检验或者监督检查" else none
theorem rule_f48e19602511_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f48e19602511_11 s c e stage).isSome = true ↔
    s = true ∧ c "大型进口成套设备及其材料到货后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f48e19602511_11, and_assoc, apply_ite Option.isSome]
example : check_f48e19602511_11 true (fun _ => true) false 3 = some "宁夏商检机构派检验人员驻现场检验或者监督检查" := rfl
example : check_f48e19602511_11 true (fun _ => false) false 3 = none := rfl
example : check_f48e19602511_11 true (fun _ => true) true 3 = none := rfl
example : check_f48e19602511_11 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十五条（节选）　邮政企业所属的提供邮政普遍服务的分支机构及其服务网点办理工商登记手续时，工商行政管理部门免收工商登记费。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4014c059d9c5_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "邮政企业所属的提供邮政普遍服务的分支机构及其服务网点办理工商登记手续时" && !excepted && (stage == 2) then some "工商行政管理部门免收工商登记费" else none
theorem rule_4014c059d9c5_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4014c059d9c5_35 s c e stage).isSome = true ↔
    s = true ∧ c "邮政企业所属的提供邮政普遍服务的分支机构及其服务网点办理工商登记手续时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4014c059d9c5_35, and_assoc, apply_ite Option.isSome]
example : check_4014c059d9c5_35 true (fun _ => true) false 2 = some "工商行政管理部门免收工商登记费" := rfl
example : check_4014c059d9c5_35 true (fun _ => false) false 2 = none := rfl
example : check_4014c059d9c5_35 true (fun _ => true) true 2 = none := rfl
example : check_4014c059d9c5_35 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十四条（节选）　在除害兽时，经自治区林业行政主管部门批准，可以指定使用某种禁止使用的工具和方法。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0df778fd1941_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在除害兽时" && !excepted && (stage == 2) then some "经自治区林业行政主管部门批准，可以指定使用某种禁止使用的工具和方法" else none
theorem rule_0df778fd1941_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0df778fd1941_14 s c e stage).isSome = true ↔
    s = true ∧ c "在除害兽时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_0df778fd1941_14, and_assoc, apply_ite Option.isSome]
example : check_0df778fd1941_14 true (fun _ => true) false 2 = some "经自治区林业行政主管部门批准，可以指定使用某种禁止使用的工具和方法" := rfl
example : check_0df778fd1941_14 true (fun _ => false) false 2 = none := rfl
example : check_0df778fd1941_14 true (fun _ => true) true 2 = none := rfl
example : check_0df778fd1941_14 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十二条（节选）　对在相对集中连片的沙化土地上营造的用材林达到一定规模的，实行限额采伐和木材生产计划单列，经县级以上人民政府林业草原管理部门批准后，自主经营、自主采伐、备案管理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e821804081ee_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对在相对集中连片的沙化土地上营造的用材林达到一定规模的，实行限额采伐和木材生产计划单列，经县级以上人民政府林业草原管理部门批准后" && !excepted && (stage == 3) then some "自主经营、自主采伐、备案管理" else none
theorem rule_e821804081ee_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e821804081ee_32 s c e stage).isSome = true ↔
    s = true ∧ c "对在相对集中连片的沙化土地上营造的用材林达到一定规模的，实行限额采伐和木材生产计划单列，经县级以上人民政府林业草原管理部门批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e821804081ee_32, and_assoc, apply_ite Option.isSome]
example : check_e821804081ee_32 true (fun _ => true) false 3 = some "自主经营、自主采伐、备案管理" := rfl
example : check_e821804081ee_32 true (fun _ => false) false 3 = none := rfl
example : check_e821804081ee_32 true (fun _ => true) true 3 = none := rfl
example : check_e821804081ee_32 true (fun _ => true) false 0 = none := rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十八条（节选）　公安人员和车站、机场、宾馆、娱乐场所等公共场所的管理人员发现未成年人夜不归宿的，应当规劝，由公安人员护送其返回住所或者采取其他保护措施，并在二十四小时内通知其父母或者其他监护人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_73080d1649fa_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安人员和车站、机场、宾馆、娱乐场所等公共场所的管理人员发现未成年人夜不归宿的" && !excepted && true then some "应当规劝，由公安人员护送其返回住所或者采取其他保护措施，并在二十四小时内通知其父母或者其他监护人" else none
theorem rule_73080d1649fa_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_73080d1649fa_18 s c e stage).isSome = true ↔
    s = true ∧ c "公安人员和车站、机场、宾馆、娱乐场所等公共场所的管理人员发现未成年人夜不归宿的" = true ∧ e = false := by
  simp [check_73080d1649fa_18, and_assoc, apply_ite Option.isSome]
example : check_73080d1649fa_18 true (fun _ => true) false 0 = some "应当规劝，由公安人员护送其返回住所或者采取其他保护措施，并在二十四小时内通知其父母或者其他监护人" := rfl
example : check_73080d1649fa_18 true (fun _ => false) false 0 = none := rfl
example : check_73080d1649fa_18 true (fun _ => true) true 0 = none := rfl
example : check_73080d1649fa_18 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
