import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十三条（节选）　行政执法人员在进行产品质量监督时，应有两人以上参加，并出示行政执法证件和佩戴执法徽章，使用国家或本省统一的执法文书、罚没收据，严格按规定的程序执法。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8eac5d407c67_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "行政执法人员在进行产品质量监督时" && !excepted && (stage == 2) then some "应有两人以上参加，并出示行政执法证件和佩戴执法徽章，使用国家或本省统一的执法文书、罚没收据，严格按规定的程序执法" else none
theorem rule_8eac5d407c67_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8eac5d407c67_23 s c e stage).isSome = true ↔
    s = true ∧ c "行政执法人员在进行产品质量监督时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8eac5d407c67_23, and_assoc, apply_ite Option.isSome]
example : check_8eac5d407c67_23 true (fun _ => true) false 2 = some "应有两人以上参加，并出示行政执法证件和佩戴执法徽章，使用国家或本省统一的执法文书、罚没收据，严格按规定的程序执法" := rfl
example : check_8eac5d407c67_23 true (fun _ => false) false 2 = none := rfl
example : check_8eac5d407c67_23 true (fun _ => true) true 2 = none := rfl
example : check_8eac5d407c67_23 true (fun _ => true) false 0 = none := rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十条（节选）　列入常务委员会会议的质询案，在未作出答复前，提质询案人要求撤回的，对该质询案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b244498400a5_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入常务委员会会议的质询案，在未作出答复前，提质询案人要求撤回的" && !excepted && true then some "对该质询案的审议即行终止" else none
theorem rule_b244498400a5_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b244498400a5_40 s c e stage).isSome = true ↔
    s = true ∧ c "列入常务委员会会议的质询案，在未作出答复前，提质询案人要求撤回的" = true ∧ e = false := by
  simp [check_b244498400a5_40, and_assoc, apply_ite Option.isSome]
example : check_b244498400a5_40 true (fun _ => true) false 0 = some "对该质询案的审议即行终止" := rfl
example : check_b244498400a5_40 true (fun _ => false) false 0 = none := rfl
example : check_b244498400a5_40 true (fun _ => true) true 0 = none := rfl
example : check_b244498400a5_40 false (fun _ => true) false 1 = none := rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十一条（节选）　质询案在主席团作出处理决定前，提案人要求撤回的，会议对该案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_716516e12e56_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案在主席团作出处理决定前，提案人要求撤回的" && !excepted && true then some "会议对该案的审议即行终止" else none
theorem rule_716516e12e56_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_716516e12e56_51 s c e stage).isSome = true ↔
    s = true ∧ c "质询案在主席团作出处理决定前，提案人要求撤回的" = true ∧ e = false := by
  simp [check_716516e12e56_51, and_assoc, apply_ite Option.isSome]
example : check_716516e12e56_51 true (fun _ => true) false 0 = some "会议对该案的审议即行终止" := rfl
example : check_716516e12e56_51 true (fun _ => false) false 0 = none := rfl
example : check_716516e12e56_51 true (fun _ => true) true 0 = none := rfl
example : check_716516e12e56_51 false (fun _ => true) false 1 = none := rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十一条（节选）　交付表决的议案，有书面修正案的，先表决修正案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_716516e12e56_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交付表决的议案，有书面修正案的" && !excepted && true then some "先表决修正案" else none
theorem rule_716516e12e56_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_716516e12e56_61 s c e stage).isSome = true ↔
    s = true ∧ c "交付表决的议案，有书面修正案的" = true ∧ e = false := by
  simp [check_716516e12e56_61, and_assoc, apply_ite Option.isSome]
example : check_716516e12e56_61 true (fun _ => true) false 0 = some "先表决修正案" := rfl
example : check_716516e12e56_61 true (fun _ => false) false 0 = none := rfl
example : check_716516e12e56_61 true (fun _ => true) true 0 = none := rfl
example : check_716516e12e56_61 false (fun _ => true) false 1 = none := rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十九条（节选）　利用本省财政性资金设立的高等院校、科学技术研究开发机构实施科技成果转化所获收益，全部留归单位，在对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬后，主要用于科学技术研究开发与成果转化、奖励其他参与科技成果转化的人员、人才引进与培养和知识产权保护等相关工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2f3252d08cc9_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "利用本省财政性资金设立的高等院校、科学技术研究开发机构实施科技成果转化所获收益，全部留归单位，在对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研究开发与成果转化、奖励其他参与科技成果转化的人员、人才引进与培养和知识产权保护等相关工作" else none
theorem rule_2f3252d08cc9_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2f3252d08cc9_39 s c e stage).isSome = true ↔
    s = true ∧ c "利用本省财政性资金设立的高等院校、科学技术研究开发机构实施科技成果转化所获收益，全部留归单位，在对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2f3252d08cc9_39, and_assoc, apply_ite Option.isSome]
example : check_2f3252d08cc9_39 true (fun _ => true) false 3 = some "主要用于科学技术研究开发与成果转化、奖励其他参与科技成果转化的人员、人才引进与培养和知识产权保护等相关工作" := rfl
example : check_2f3252d08cc9_39 true (fun _ => false) false 3 = none := rfl
example : check_2f3252d08cc9_39 true (fun _ => true) true 3 = none := rfl
example : check_2f3252d08cc9_39 true (fun _ => true) false 0 = none := rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十七条（节选）　举报机构的工作人员滥用职权、徇私舞弊的，依法从重处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_faca61ffbb45_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "举报机构的工作人员滥用职权、徇私舞弊的" && !excepted && true then some "依法从重处罚" else none
theorem rule_faca61ffbb45_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_faca61ffbb45_17 s c e stage).isSome = true ↔
    s = true ∧ c "举报机构的工作人员滥用职权、徇私舞弊的" = true ∧ e = false := by
  simp [check_faca61ffbb45_17, and_assoc, apply_ite Option.isSome]
example : check_faca61ffbb45_17 true (fun _ => true) false 0 = some "依法从重处罚" := rfl
example : check_faca61ffbb45_17 true (fun _ => false) false 0 = none := rfl
example : check_faca61ffbb45_17 true (fun _ => true) true 0 = none := rfl
example : check_faca61ffbb45_17 false (fun _ => true) false 1 = none := rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十九条（节选）　美容、美发等服务行业经营者在经营服务中使用化妆品或者将化妆品提供给消费者使用的，按照化妆品经营行为进行管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_da649505dfcc_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "美容、美发等服务行业经营者在经营服务中使用化妆品或者将化妆品提供给消费者使用的" && !excepted && true then some "按照化妆品经营行为进行管理" else none
theorem rule_da649505dfcc_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_da649505dfcc_29 s c e stage).isSome = true ↔
    s = true ∧ c "美容、美发等服务行业经营者在经营服务中使用化妆品或者将化妆品提供给消费者使用的" = true ∧ e = false := by
  simp [check_da649505dfcc_29, and_assoc, apply_ite Option.isSome]
example : check_da649505dfcc_29 true (fun _ => true) false 0 = some "按照化妆品经营行为进行管理" := rfl
example : check_da649505dfcc_29 true (fun _ => false) false 0 = none := rfl
example : check_da649505dfcc_29 true (fun _ => true) true 0 = none := rfl
example : check_da649505dfcc_29 false (fun _ => true) false 1 = none := rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第六十二条（节选）　化妆品经营者未违反国家法律法规和本条例的有关规定，履行了本条例规定的进货查验等义务，能够如实说明进货来源，并有证据证明其不知道所销售的化妆品不符合本条例规定的，由县级以上人民政府化妆品监督管理部门没收化妆品和违法所得，可以免予其他行政处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_da649505dfcc_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "化妆品经营者未违反国家法律法规和本条例的有关规定，履行了本条例规定的进货查验等义务，能够如实说明进货来源，并有证据证明其不知道所销售的化妆品不符合本条例规定的" && !excepted && true then some "由县级以上人民政府化妆品监督管理部门没收化妆品和违法所得，可以免予其他行政处罚" else none
theorem rule_da649505dfcc_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_da649505dfcc_62 s c e stage).isSome = true ↔
    s = true ∧ c "化妆品经营者未违反国家法律法规和本条例的有关规定，履行了本条例规定的进货查验等义务，能够如实说明进货来源，并有证据证明其不知道所销售的化妆品不符合本条例规定的" = true ∧ e = false := by
  simp [check_da649505dfcc_62, and_assoc, apply_ite Option.isSome]
example : check_da649505dfcc_62 true (fun _ => true) false 0 = some "由县级以上人民政府化妆品监督管理部门没收化妆品和违法所得，可以免予其他行政处罚" := rfl
example : check_da649505dfcc_62 true (fun _ => false) false 0 = none := rfl
example : check_da649505dfcc_62 true (fun _ => true) true 0 = none := rfl
example : check_da649505dfcc_62 false (fun _ => true) false 1 = none := rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第十六条（节选）　使用后的一次性医疗用品及一次性医疗器械按照国家有关规定收集、登记后，交医疗废物集中处置单位处理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2ea226a6781a_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "使用后的一次性医疗用品及一次性医疗器械按照国家有关规定收集、登记后" && !excepted && (stage == 3) then some "交医疗废物集中处置单位处理" else none
theorem rule_2ea226a6781a_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2ea226a6781a_16 s c e stage).isSome = true ↔
    s = true ∧ c "使用后的一次性医疗用品及一次性医疗器械按照国家有关规定收集、登记后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2ea226a6781a_16, and_assoc, apply_ite Option.isSome]
example : check_2ea226a6781a_16 true (fun _ => true) false 3 = some "交医疗废物集中处置单位处理" := rfl
example : check_2ea226a6781a_16 true (fun _ => false) false 3 = none := rfl
example : check_2ea226a6781a_16 true (fun _ => true) true 3 = none := rfl
example : check_2ea226a6781a_16 true (fun _ => true) false 0 = none := rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十条（节选）　人民代表大会专门委员会、常务委员会工作机构、乡镇人民代表大会办公室每年应当围绕本行政区域内中心工作，以及代表反映比较集中、涉及人民群众切身利益的重大问题，在征求各有关方面意见的基础上，提出拟重点督办的代表建议、批评和意见，经本级人民代表大会常务委员会主任会议或者乡镇人民代表大会主席团研究确定后，交承办单位重点办理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_80a74871a5b7_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民代表大会专门委员会、常务委员会工作机构、乡镇人民代表大会办公室每年应当围绕本行政区域内中心工作，以及代表反映比较集中、涉及人民群众切身利益的重大问题，在征求各有关方面意见的基础上，提出拟重点督办的代表建议、批评和意见，经本级人民代表大会常务委员会主任会议或者乡镇人民代表大会主席团研究确定后" && !excepted && (stage == 3) then some "交承办单位重点办理" else none
theorem rule_80a74871a5b7_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_80a74871a5b7_30 s c e stage).isSome = true ↔
    s = true ∧ c "人民代表大会专门委员会、常务委员会工作机构、乡镇人民代表大会办公室每年应当围绕本行政区域内中心工作，以及代表反映比较集中、涉及人民群众切身利益的重大问题，在征求各有关方面意见的基础上，提出拟重点督办的代表建议、批评和意见，经本级人民代表大会常务委员会主任会议或者乡镇人民代表大会主席团研究确定后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_80a74871a5b7_30, and_assoc, apply_ite Option.isSome]
example : check_80a74871a5b7_30 true (fun _ => true) false 3 = some "交承办单位重点办理" := rfl
example : check_80a74871a5b7_30 true (fun _ => false) false 3 = none := rfl
example : check_80a74871a5b7_30 true (fun _ => true) true 3 = none := rfl
example : check_80a74871a5b7_30 true (fun _ => true) false 0 = none := rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第九条（节选）　提请本级人大常委会审议重大事项的，提请机关和人员应当同时提供该重大事项的基本情况，必要性、可行性说明，有关法律、法规和政策依据，需要解决的主要问题和解决方案等，必要时还应当提供社会稳定、环境、经济等方面的风险评估报告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5feec32a7dcd_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "提请本级人大常委会审议重大事项的" && !excepted && true then some "提请机关和人员应当同时提供该重大事项的基本情况，必要性、可行性说明，有关法律、法规和政策依据，需要解决的主要问题和解决方案等，必要时还应当提供社会稳定、环境、经济等方面的风险评估报告" else none
theorem rule_5feec32a7dcd_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5feec32a7dcd_9 s c e stage).isSome = true ↔
    s = true ∧ c "提请本级人大常委会审议重大事项的" = true ∧ e = false := by
  simp [check_5feec32a7dcd_9, and_assoc, apply_ite Option.isSome]
example : check_5feec32a7dcd_9 true (fun _ => true) false 0 = some "提请机关和人员应当同时提供该重大事项的基本情况，必要性、可行性说明，有关法律、法规和政策依据，需要解决的主要问题和解决方案等，必要时还应当提供社会稳定、环境、经济等方面的风险评估报告" := rfl
example : check_5feec32a7dcd_9 true (fun _ => false) false 0 = none := rfl
example : check_5feec32a7dcd_9 true (fun _ => true) true 0 = none := rfl
example : check_5feec32a7dcd_9 false (fun _ => true) false 1 = none := rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第八条（节选）　不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会换届选举时，设立选举委员会，主持本级人民代表大会代表的选举。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de57a38d7235_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会换届选举时" && !excepted && (stage == 2) then some "设立选举委员会，主持本级人民代表大会代表的选举" else none
theorem rule_de57a38d7235_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de57a38d7235_8 s c e stage).isSome = true ↔
    s = true ∧ c "不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会换届选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_de57a38d7235_8, and_assoc, apply_ite Option.isSome]
example : check_de57a38d7235_8 true (fun _ => true) false 2 = some "设立选举委员会，主持本级人民代表大会代表的选举" := rfl
example : check_de57a38d7235_8 true (fun _ => false) false 2 = none := rfl
example : check_de57a38d7235_8 true (fun _ => true) true 2 = none := rfl
example : check_de57a38d7235_8 true (fun _ => true) false 0 = none := rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十四条（节选）　对是否患病有争议的，以县以上医院出具的证明为准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de57a38d7235_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对是否患病有争议的" && !excepted && true then some "以县以上医院出具的证明为准" else none
theorem rule_de57a38d7235_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de57a38d7235_24 s c e stage).isSome = true ↔
    s = true ∧ c "对是否患病有争议的" = true ∧ e = false := by
  simp [check_de57a38d7235_24, and_assoc, apply_ite Option.isSome]
example : check_de57a38d7235_24 true (fun _ => true) false 0 = some "以县以上医院出具的证明为准" := rfl
example : check_de57a38d7235_24 true (fun _ => false) false 0 = none := rfl
example : check_de57a38d7235_24 true (fun _ => true) true 0 = none := rfl
example : check_de57a38d7235_24 false (fun _ => true) false 1 = none := rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十二条（节选）　登记机关、许可部门对不符合规定条件的登记、许可申请予以办理，对符合规定条件的登记、许可申请不予办理或者超过期限不予办理的，对负有责任的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9722add26f57_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "登记机关、许可部门对不符合规定条件的登记、许可申请予以办理，对符合规定条件的登记、许可申请不予办理或者超过期限不予办理的" && !excepted && true then some "对负有责任的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_9722add26f57_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9722add26f57_62 s c e stage).isSome = true ↔
    s = true ∧ c "登记机关、许可部门对不符合规定条件的登记、许可申请予以办理，对符合规定条件的登记、许可申请不予办理或者超过期限不予办理的" = true ∧ e = false := by
  simp [check_9722add26f57_62, and_assoc, apply_ite Option.isSome]
example : check_9722add26f57_62 true (fun _ => true) false 0 = some "对负有责任的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_9722add26f57_62 true (fun _ => false) false 0 = none := rfl
example : check_9722add26f57_62 true (fun _ => true) true 0 = none := rfl
example : check_9722add26f57_62 false (fun _ => true) false 1 = none := rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十三条（节选）　登记机关、许可部门的上级部门强令其下级行政部门对不符合规定条件的登记、许可申请予以办理，或者对符合规定条件的登记、许可申请不予办理的，或者对行政部门的违法登记、许可行为进行包庇的，对负有责任的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9722add26f57_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "登记机关、许可部门的上级部门强令其下级行政部门对不符合规定条件的登记、许可申请予以办理，或者对符合规定条件的登记、许可申请不予办理的，或者对行政部门的违法登记、许可行为进行包庇的" && !excepted && true then some "对负有责任的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_9722add26f57_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9722add26f57_63 s c e stage).isSome = true ↔
    s = true ∧ c "登记机关、许可部门的上级部门强令其下级行政部门对不符合规定条件的登记、许可申请予以办理，或者对符合规定条件的登记、许可申请不予办理的，或者对行政部门的违法登记、许可行为进行包庇的" = true ∧ e = false := by
  simp [check_9722add26f57_63, and_assoc, apply_ite Option.isSome]
example : check_9722add26f57_63 true (fun _ => true) false 0 = some "对负有责任的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_9722add26f57_63 true (fun _ => false) false 0 = none := rfl
example : check_9722add26f57_63 true (fun _ => true) true 0 = none := rfl
example : check_9722add26f57_63 false (fun _ => true) false 1 = none := rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零二条（节选）　新制定的设区的市的地方性法规与省的地方性法规不一致，省人民代表大会常务委员会认为符合该设区的市实际情况予以批准的，在该设区的市行政区域内适用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a9ef6a47ad76_102 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新制定的设区的市的地方性法规与省的地方性法规不一致，省人民代表大会常务委员会认为符合该设区的市实际情况予以批准的" && !excepted && true then some "在该设区的市行政区域内适用" else none
theorem rule_a9ef6a47ad76_102 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a9ef6a47ad76_102 s c e stage).isSome = true ↔
    s = true ∧ c "新制定的设区的市的地方性法规与省的地方性法规不一致，省人民代表大会常务委员会认为符合该设区的市实际情况予以批准的" = true ∧ e = false := by
  simp [check_a9ef6a47ad76_102, and_assoc, apply_ite Option.isSome]
example : check_a9ef6a47ad76_102 true (fun _ => true) false 0 = some "在该设区的市行政区域内适用" := rfl
example : check_a9ef6a47ad76_102 true (fun _ => false) false 0 = none := rfl
example : check_a9ef6a47ad76_102 true (fun _ => true) true 0 = none := rfl
example : check_a9ef6a47ad76_102 false (fun _ => true) false 1 = none := rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十五条（节选）　城市绿化工程依法应当实行招标的，招标文件中应当按照规定明确投标人需具备与城市绿化工程相匹配的履约能力要求，资格审查委员会、评标委员会应当包含园林绿化专家。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1048d414593e_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城市绿化工程依法应当实行招标的" && !excepted && true then some "招标文件中应当按照规定明确投标人需具备与城市绿化工程相匹配的履约能力要求，资格审查委员会、评标委员会应当包含园林绿化专家" else none
theorem rule_1048d414593e_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1048d414593e_15 s c e stage).isSome = true ↔
    s = true ∧ c "城市绿化工程依法应当实行招标的" = true ∧ e = false := by
  simp [check_1048d414593e_15, and_assoc, apply_ite Option.isSome]
example : check_1048d414593e_15 true (fun _ => true) false 0 = some "招标文件中应当按照规定明确投标人需具备与城市绿化工程相匹配的履约能力要求，资格审查委员会、评标委员会应当包含园林绿化专家" := rfl
example : check_1048d414593e_15 true (fun _ => false) false 0 = none := rfl
example : check_1048d414593e_15 true (fun _ => true) true 0 = none := rfl
example : check_1048d414593e_15 false (fun _ => true) false 1 = none := rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十七条（节选）　转租的租赁合同的租期，超过原租赁合同剩余租期的，超过部分的约定对出租人不具有法律约束力。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_82befb60cb79_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "转租的租赁合同的租期，超过原租赁合同剩余租期的" && !excepted && true then some "超过部分的约定对出租人不具有法律约束力" else none
theorem rule_82befb60cb79_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_82befb60cb79_27 s c e stage).isSome = true ↔
    s = true ∧ c "转租的租赁合同的租期，超过原租赁合同剩余租期的" = true ∧ e = false := by
  simp [check_82befb60cb79_27, and_assoc, apply_ite Option.isSome]
example : check_82befb60cb79_27 true (fun _ => true) false 0 = some "超过部分的约定对出租人不具有法律约束力" := rfl
example : check_82befb60cb79_27 true (fun _ => false) false 0 = none := rfl
example : check_82befb60cb79_27 true (fun _ => true) true 0 = none := rfl
example : check_82befb60cb79_27 false (fun _ => true) false 1 = none := rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十六条（节选）　职工、失业人员在本省行政区域内跨地级以上市就业并参加失业保险的，失业保险关系随同转移，缴费时间和领取期限按照规定累计计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9a248f14b8e5_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工、失业人员在本省行政区域内跨地级以上市就业并参加失业保险的" && !excepted && true then some "失业保险关系随同转移，缴费时间和领取期限按照规定累计计算" else none
theorem rule_9a248f14b8e5_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9a248f14b8e5_26 s c e stage).isSome = true ↔
    s = true ∧ c "职工、失业人员在本省行政区域内跨地级以上市就业并参加失业保险的" = true ∧ e = false := by
  simp [check_9a248f14b8e5_26, and_assoc, apply_ite Option.isSome]
example : check_9a248f14b8e5_26 true (fun _ => true) false 0 = some "失业保险关系随同转移，缴费时间和领取期限按照规定累计计算" := rfl
example : check_9a248f14b8e5_26 true (fun _ => false) false 0 = none := rfl
example : check_9a248f14b8e5_26 true (fun _ => true) true 0 = none := rfl
example : check_9a248f14b8e5_26 false (fun _ => true) false 1 = none := rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十条（节选）　紧急撤离时，服从现场统一指挥；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_030df7071791_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "紧急撤离时" && !excepted && (stage == 2) then some "服从现场统一指挥" else none
theorem rule_030df7071791_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_030df7071791_20 s c e stage).isSome = true ↔
    s = true ∧ c "紧急撤离时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_030df7071791_20, and_assoc, apply_ite Option.isSome]
example : check_030df7071791_20 true (fun _ => true) false 2 = some "服从现场统一指挥" := rfl
example : check_030df7071791_20 true (fun _ => false) false 2 = none := rfl
example : check_030df7071791_20 true (fun _ => true) true 2 = none := rfl
example : check_030df7071791_20 true (fun _ => true) false 0 = none := rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十三条（节选）　妇女的人身和人格权益受到侵害或者面临侵害现实危险，向人民法院申请人身安全保护令或者人格权侵害禁令的，人民法院依法予以支持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_085a7ebd5578_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "妇女的人身和人格权益受到侵害或者面临侵害现实危险，向人民法院申请人身安全保护令或者人格权侵害禁令的" && !excepted && true then some "人民法院依法予以支持" else none
theorem rule_085a7ebd5578_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_085a7ebd5578_53 s c e stage).isSome = true ↔
    s = true ∧ c "妇女的人身和人格权益受到侵害或者面临侵害现实危险，向人民法院申请人身安全保护令或者人格权侵害禁令的" = true ∧ e = false := by
  simp [check_085a7ebd5578_53, and_assoc, apply_ite Option.isSome]
example : check_085a7ebd5578_53 true (fun _ => true) false 0 = some "人民法院依法予以支持" := rfl
example : check_085a7ebd5578_53 true (fun _ => false) false 0 = none := rfl
example : check_085a7ebd5578_53 true (fun _ => true) true 0 = none := rfl
example : check_085a7ebd5578_53 false (fun _ => true) false 1 = none := rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十四条（节选）　企业、事业单位、社会组织自上级工会批准筹建工会组织的次月起，由市、县（区）总工会或者产业工会按照《工会法》有关工会经费数额的规定对其收取建会筹备金，待工会建立后，按照工会经费管理的规定返还给该工会。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9aa041a76dfb_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "企业、事业单位、社会组织自上级工会批准筹建工会组织的次月起，由市、县（区）总工会或者产业工会按照《工会法》有关工会经费数额的规定对其收取建会筹备金，待工会建立后" && !excepted && (stage == 3) then some "按照工会经费管理的规定返还给该工会" else none
theorem rule_9aa041a76dfb_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9aa041a76dfb_34 s c e stage).isSome = true ↔
    s = true ∧ c "企业、事业单位、社会组织自上级工会批准筹建工会组织的次月起，由市、县（区）总工会或者产业工会按照《工会法》有关工会经费数额的规定对其收取建会筹备金，待工会建立后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_9aa041a76dfb_34, and_assoc, apply_ite Option.isSome]
example : check_9aa041a76dfb_34 true (fun _ => true) false 3 = some "按照工会经费管理的规定返还给该工会" := rfl
example : check_9aa041a76dfb_34 true (fun _ => false) false 3 = none := rfl
example : check_9aa041a76dfb_34 true (fun _ => true) true 3 = none := rfl
example : check_9aa041a76dfb_34 true (fun _ => true) false 0 = none := rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十三条（节选）　家庭生活和零星散养、圈养畜禽饮用等月取水二百立方米以下，以及农业灌溉、水产养殖年取地表水十万立方米以下的，不需要申请领取取水许可证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f60d1610963a_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "家庭生活和零星散养、圈养畜禽饮用等月取水二百立方米以下，以及农业灌溉、水产养殖年取地表水十万立方米以下的" && !excepted && true then some "不需要申请领取取水许可证" else none
theorem rule_f60d1610963a_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f60d1610963a_23 s c e stage).isSome = true ↔
    s = true ∧ c "家庭生活和零星散养、圈养畜禽饮用等月取水二百立方米以下，以及农业灌溉、水产养殖年取地表水十万立方米以下的" = true ∧ e = false := by
  simp [check_f60d1610963a_23, and_assoc, apply_ite Option.isSome]
example : check_f60d1610963a_23 true (fun _ => true) false 0 = some "不需要申请领取取水许可证" := rfl
example : check_f60d1610963a_23 true (fun _ => false) false 0 = none := rfl
example : check_f60d1610963a_23 true (fun _ => true) true 0 = none := rfl
example : check_f60d1610963a_23 false (fun _ => true) false 1 = none := rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第八条（节选）　未约定的或者约定不明确的，以用人单位所在地县级人民政府公布的上年度职工月平均工资作为正常工作时间工资；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9550d03b971_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "未约定的或者约定不明确的" && !excepted && true then some "以用人单位所在地县级人民政府公布的上年度职工月平均工资作为正常工作时间工资" else none
theorem rule_f9550d03b971_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9550d03b971_8 s c e stage).isSome = true ↔
    s = true ∧ c "未约定的或者约定不明确的" = true ∧ e = false := by
  simp [check_f9550d03b971_8, and_assoc, apply_ite Option.isSome]
example : check_f9550d03b971_8 true (fun _ => true) false 0 = some "以用人单位所在地县级人民政府公布的上年度职工月平均工资作为正常工作时间工资" := rfl
example : check_f9550d03b971_8 true (fun _ => false) false 0 = none := rfl
example : check_f9550d03b971_8 true (fun _ => true) true 0 = none := rfl
example : check_f9550d03b971_8 false (fun _ => true) false 1 = none := rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十五条（节选）　对于拒不整改的，可责令中止竣工验收。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd2496bc8ea2_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对于拒不整改的" && !excepted && true then some "可责令中止竣工验收" else none
theorem rule_fd2496bc8ea2_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd2496bc8ea2_25 s c e stage).isSome = true ↔
    s = true ∧ c "对于拒不整改的" = true ∧ e = false := by
  simp [check_fd2496bc8ea2_25, and_assoc, apply_ite Option.isSome]
example : check_fd2496bc8ea2_25 true (fun _ => true) false 0 = some "可责令中止竣工验收" := rfl
example : check_fd2496bc8ea2_25 true (fun _ => false) false 0 = none := rfl
example : check_fd2496bc8ea2_25 true (fun _ => true) true 0 = none := rfl
example : check_fd2496bc8ea2_25 false (fun _ => true) false 1 = none := rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第九条（节选）　房地产开发经营企业从事经济、科技、工业等开发区的开发及住宅小区的建设，应当按照城乡总体规划所确定的开发区或小区的功能、规模和各项经济技术指标等，组织编制或委托有相应资质的规划设计单位编制详细规划，经依法审批后，方能进行开发建设。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b412aa7e86aa_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "房地产开发经营企业从事经济、科技、工业等开发区的开发及住宅小区的建设，应当按照城乡总体规划所确定的开发区或小区的功能、规模和各项经济技术指标等，组织编制或委托有相应资质的规划设计单位编制详细规划，经依法审批后" && !excepted && (stage == 3) then some "方能进行开发建设" else none
theorem rule_b412aa7e86aa_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b412aa7e86aa_9 s c e stage).isSome = true ↔
    s = true ∧ c "房地产开发经营企业从事经济、科技、工业等开发区的开发及住宅小区的建设，应当按照城乡总体规划所确定的开发区或小区的功能、规模和各项经济技术指标等，组织编制或委托有相应资质的规划设计单位编制详细规划，经依法审批后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b412aa7e86aa_9, and_assoc, apply_ite Option.isSome]
example : check_b412aa7e86aa_9 true (fun _ => true) false 3 = some "方能进行开发建设" := rfl
example : check_b412aa7e86aa_9 true (fun _ => false) false 3 = none := rfl
example : check_b412aa7e86aa_9 true (fun _ => true) true 3 = none := rfl
example : check_b412aa7e86aa_9 true (fun _ => true) false 0 = none := rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第六十二条（节选）　任何单位和个人违反本条例第三十三条，侵犯未成年人隐私，由公安机关责令改正，构成违反治安管理行为的，依法给予行政处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a2efe1393b67_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人违反本条例第三十三条，侵犯未成年人隐私，由公安机关责令改正，构成违反治安管理行为的" && !excepted && true then some "依法给予行政处罚" else none
theorem rule_a2efe1393b67_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a2efe1393b67_62 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人违反本条例第三十三条，侵犯未成年人隐私，由公安机关责令改正，构成违反治安管理行为的" = true ∧ e = false := by
  simp [check_a2efe1393b67_62, and_assoc, apply_ite Option.isSome]
example : check_a2efe1393b67_62 true (fun _ => true) false 0 = some "依法给予行政处罚" := rfl
example : check_a2efe1393b67_62 true (fun _ => false) false 0 = none := rfl
example : check_a2efe1393b67_62 true (fun _ => true) true 0 = none := rfl
example : check_a2efe1393b67_62 false (fun _ => true) false 1 = none := rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第九条（节选）　当事人未取得前款规定的证书的，1981年至1983年开展稳定山权林权、划定自留山、确定林业生产责任制工作时期县级以上人民政府颁发的山权林权所有证、自留山证，以及之后依法变更的林木林地权属证书，是林权争议的处理依据。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_49b213a3db02_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人未取得前款规定的证书的" && !excepted && true then some "1981年至1983年开展稳定山权林权、划定自留山、确定林业生产责任制工作时期县级以上人民政府颁发的山权林权所有证、自留山证，以及之后依法变更的林木林地权属证书，是林权争议的处理依据" else none
theorem rule_49b213a3db02_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_49b213a3db02_9 s c e stage).isSome = true ↔
    s = true ∧ c "当事人未取得前款规定的证书的" = true ∧ e = false := by
  simp [check_49b213a3db02_9, and_assoc, apply_ite Option.isSome]
example : check_49b213a3db02_9 true (fun _ => true) false 0 = some "1981年至1983年开展稳定山权林权、划定自留山、确定林业生产责任制工作时期县级以上人民政府颁发的山权林权所有证、自留山证，以及之后依法变更的林木林地权属证书，是林权争议的处理依据" := rfl
example : check_49b213a3db02_9 true (fun _ => false) false 0 = none := rfl
example : check_49b213a3db02_9 true (fun _ => true) true 0 = none := rfl
example : check_49b213a3db02_9 false (fun _ => true) false 1 = none := rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十二条（节选）　《高级农业生产合作社示范章程》实施之后的，仍归原集体组织所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_49b213a3db02_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "《高级农业生产合作社示范章程》实施之后的" && !excepted && true then some "仍归原集体组织所有" else none
theorem rule_49b213a3db02_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_49b213a3db02_12 s c e stage).isSome = true ↔
    s = true ∧ c "《高级农业生产合作社示范章程》实施之后的" = true ∧ e = false := by
  simp [check_49b213a3db02_12, and_assoc, apply_ite Option.isSome]
example : check_49b213a3db02_12 true (fun _ => true) false 0 = some "仍归原集体组织所有" := rfl
example : check_49b213a3db02_12 true (fun _ => false) false 0 = none := rfl
example : check_49b213a3db02_12 true (fun _ => true) true 0 = none := rfl
example : check_49b213a3db02_12 false (fun _ => true) false 1 = none := rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第十一条（节选）　使用本条例第十条所列商品提供经营性服务，或者将其作为促销赠品、有奖销售活动的奖品的，视为销售假冒伪劣商品。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cc1bc7fc310f_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "使用本条例第十条所列商品提供经营性服务，或者将其作为促销赠品、有奖销售活动的奖品的" && !excepted && true then some "视为销售假冒伪劣商品" else none
theorem rule_cc1bc7fc310f_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cc1bc7fc310f_11 s c e stage).isSome = true ↔
    s = true ∧ c "使用本条例第十条所列商品提供经营性服务，或者将其作为促销赠品、有奖销售活动的奖品的" = true ∧ e = false := by
  simp [check_cc1bc7fc310f_11, and_assoc, apply_ite Option.isSome]
example : check_cc1bc7fc310f_11 true (fun _ => true) false 0 = some "视为销售假冒伪劣商品" := rfl
example : check_cc1bc7fc310f_11 true (fun _ => false) false 0 = none := rfl
example : check_cc1bc7fc310f_11 true (fun _ => true) true 0 = none := rfl
example : check_cc1bc7fc310f_11 false (fun _ => true) false 1 = none := rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第五十九条（节选）　业主转让物业时，其交存的住宅专项维修资金余额不予退还，一并转让给新业主。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ed8512bba398_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "业主转让物业时" && !excepted && (stage == 2) then some "其交存的住宅专项维修资金余额不予退还，一并转让给新业主" else none
theorem rule_ed8512bba398_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ed8512bba398_59 s c e stage).isSome = true ↔
    s = true ∧ c "业主转让物业时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ed8512bba398_59, and_assoc, apply_ite Option.isSome]
example : check_ed8512bba398_59 true (fun _ => true) false 2 = some "其交存的住宅专项维修资金余额不予退还，一并转让给新业主" := rfl
example : check_ed8512bba398_59 true (fun _ => false) false 2 = none := rfl
example : check_ed8512bba398_59 true (fun _ => true) true 2 = none := rfl
example : check_ed8512bba398_59 true (fun _ => true) false 0 = none := rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十二条（节选）　采集市场信用信息，涉及自然人个人信息的，应当经信用主体同意，并告知信用主体采集内容、采集方式、信息用途以及信用主体所享有的权利和应当承担的义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f33edbcd2fa9_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采集市场信用信息，涉及自然人个人信息的" && !excepted && true then some "应当经信用主体同意，并告知信用主体采集内容、采集方式、信息用途以及信用主体所享有的权利和应当承担的义务" else none
theorem rule_f33edbcd2fa9_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f33edbcd2fa9_22 s c e stage).isSome = true ↔
    s = true ∧ c "采集市场信用信息，涉及自然人个人信息的" = true ∧ e = false := by
  simp [check_f33edbcd2fa9_22, and_assoc, apply_ite Option.isSome]
example : check_f33edbcd2fa9_22 true (fun _ => true) false 0 = some "应当经信用主体同意，并告知信用主体采集内容、采集方式、信息用途以及信用主体所享有的权利和应当承担的义务" := rfl
example : check_f33edbcd2fa9_22 true (fun _ => false) false 0 = none := rfl
example : check_f33edbcd2fa9_22 true (fun _ => true) true 0 = none := rfl
example : check_f33edbcd2fa9_22 false (fun _ => true) false 1 = none := rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十二条（节选）　因见义勇为造成他人财产损失，依法应当承担赔偿责任的，由见义勇为专项经费给予适当的经济补助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7bee37c14c0c_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因见义勇为造成他人财产损失，依法应当承担赔偿责任的" && !excepted && true then some "由见义勇为专项经费给予适当的经济补助" else none
theorem rule_7bee37c14c0c_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7bee37c14c0c_32 s c e stage).isSome = true ↔
    s = true ∧ c "因见义勇为造成他人财产损失，依法应当承担赔偿责任的" = true ∧ e = false := by
  simp [check_7bee37c14c0c_32, and_assoc, apply_ite Option.isSome]
example : check_7bee37c14c0c_32 true (fun _ => true) false 0 = some "由见义勇为专项经费给予适当的经济补助" := rfl
example : check_7bee37c14c0c_32 true (fun _ => false) false 0 = none := rfl
example : check_7bee37c14c0c_32 true (fun _ => true) true 0 = none := rfl
example : check_7bee37c14c0c_32 false (fun _ => true) false 1 = none := rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第五十一条（节选）　公安机关和上一级公安机关交通管理部门应当对公安机关交通管理部门及其交通警察的执法活动进行指导和监督，发现执法有过错的，依法予以纠正；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9798e26ad56c_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关和上一级公安机关交通管理部门应当对公安机关交通管理部门及其交通警察的执法活动进行指导和监督，发现执法有过错的" && !excepted && true then some "依法予以纠正" else none
theorem rule_9798e26ad56c_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9798e26ad56c_51 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关和上一级公安机关交通管理部门应当对公安机关交通管理部门及其交通警察的执法活动进行指导和监督，发现执法有过错的" = true ∧ e = false := by
  simp [check_9798e26ad56c_51, and_assoc, apply_ite Option.isSome]
example : check_9798e26ad56c_51 true (fun _ => true) false 0 = some "依法予以纠正" := rfl
example : check_9798e26ad56c_51 true (fun _ => false) false 0 = none := rfl
example : check_9798e26ad56c_51 true (fun _ => true) true 0 = none := rfl
example : check_9798e26ad56c_51 false (fun _ => true) false 1 = none := rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六十五条（节选）　在道路上醉酒驾驶机动车的，依法追究刑事责任，给予行政处罚和行政处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9798e26ad56c_65 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在道路上醉酒驾驶机动车的" && !excepted && true then some "依法追究刑事责任，给予行政处罚和行政处理" else none
theorem rule_9798e26ad56c_65 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9798e26ad56c_65 s c e stage).isSome = true ↔
    s = true ∧ c "在道路上醉酒驾驶机动车的" = true ∧ e = false := by
  simp [check_9798e26ad56c_65, and_assoc, apply_ite Option.isSome]
example : check_9798e26ad56c_65 true (fun _ => true) false 0 = some "依法追究刑事责任，给予行政处罚和行政处理" := rfl
example : check_9798e26ad56c_65 true (fun _ => false) false 0 = none := rfl
example : check_9798e26ad56c_65 true (fun _ => true) true 0 = none := rfl
example : check_9798e26ad56c_65 false (fun _ => true) false 1 = none := rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十一条（节选）　开发区内企业在开办初期，内销产品纳税有困难的，经税务机关批准，可酌情给予减免。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9c7d64412b9d_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发区内企业在开办初期，内销产品纳税有困难的" && !excepted && true then some "经税务机关批准，可酌情给予减免" else none
theorem rule_9c7d64412b9d_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9c7d64412b9d_21 s c e stage).isSome = true ↔
    s = true ∧ c "开发区内企业在开办初期，内销产品纳税有困难的" = true ∧ e = false := by
  simp [check_9c7d64412b9d_21, and_assoc, apply_ite Option.isSome]
example : check_9c7d64412b9d_21 true (fun _ => true) false 0 = some "经税务机关批准，可酌情给予减免" := rfl
example : check_9c7d64412b9d_21 true (fun _ => false) false 0 = none := rfl
example : check_9c7d64412b9d_21 true (fun _ => true) true 0 = none := rfl
example : check_9c7d64412b9d_21 false (fun _ => true) false 1 = none := rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十二条（节选）　开发区内生产型外商投资企业从事生产、经营所得和其他所得，减按１５％的税率征收企业所得税，其中经营期十年以上的，经企业申请，开发区税务机关批准，从开始获利年度起，第一年和第二年免征所得税，第三年至第五年减半征收所得税。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9c7d64412b9d_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "开发区内生产型外商投资企业从事生产、经营所得和其他所得，减按１５％的税率征收企业所得税，其中经营期十年以上的" && !excepted && true then some "经企业申请，开发区税务机关批准，从开始获利年度起，第一年和第二年免征所得税，第三年至第五年减半征收所得税" else none
theorem rule_9c7d64412b9d_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9c7d64412b9d_22 s c e stage).isSome = true ↔
    s = true ∧ c "开发区内生产型外商投资企业从事生产、经营所得和其他所得，减按１５％的税率征收企业所得税，其中经营期十年以上的" = true ∧ e = false := by
  simp [check_9c7d64412b9d_22, and_assoc, apply_ite Option.isSome]
example : check_9c7d64412b9d_22 true (fun _ => true) false 0 = some "经企业申请，开发区税务机关批准，从开始获利年度起，第一年和第二年免征所得税，第三年至第五年减半征收所得税" := rfl
example : check_9c7d64412b9d_22 true (fun _ => false) false 0 = none := rfl
example : check_9c7d64412b9d_22 true (fun _ => true) true 0 = none := rfl
example : check_9c7d64412b9d_22 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
