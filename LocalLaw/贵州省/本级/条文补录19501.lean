import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十六条（节选）　乡、民族乡、镇人民代表大会主席团选举产生后，负责召集和主持本年度内各次人民代表大会会议和下一年度人民代表大会第一次会议预备会议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4e7888ee4e7a_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "乡、民族乡、镇人民代表大会主席团选举产生后" && !excepted && (stage == 3) then some "负责召集和主持本年度内各次人民代表大会会议和下一年度人民代表大会第一次会议预备会议" else none
theorem rule_4e7888ee4e7a_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4e7888ee4e7a_16 s c e stage).isSome = true ↔
    s = true ∧ c "乡、民族乡、镇人民代表大会主席团选举产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4e7888ee4e7a_16, and_assoc, apply_ite Option.isSome]
example : check_4e7888ee4e7a_16 true (fun _ => true) false 3 = some "负责召集和主持本年度内各次人民代表大会会议和下一年度人民代表大会第一次会议预备会议" := rfl
example : check_4e7888ee4e7a_16 true (fun _ => false) false 3 = none := rfl
example : check_4e7888ee4e7a_16 true (fun _ => true) true 3 = none := rfl
example : check_4e7888ee4e7a_16 true (fun _ => true) false 0 = none := rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十七条（节选）　列入会议议程的议案,在交付表决前,提案人要求撤回的,经主席团同意,会议对该议案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_50fde4d989b9_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入会议议程的议案,在交付表决前,提案人要求撤回的" && !excepted && true then some "经主席团同意,会议对该议案的审议即行终止" else none
theorem rule_50fde4d989b9_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_50fde4d989b9_27 s c e stage).isSome = true ↔
    s = true ∧ c "列入会议议程的议案,在交付表决前,提案人要求撤回的" = true ∧ e = false := by
  simp [check_50fde4d989b9_27, and_assoc, apply_ite Option.isSome]
example : check_50fde4d989b9_27 true (fun _ => true) false 0 = some "经主席团同意,会议对该议案的审议即行终止" := rfl
example : check_50fde4d989b9_27 true (fun _ => false) false 0 = none := rfl
example : check_50fde4d989b9_27 true (fun _ => true) true 0 = none := rfl
example : check_50fde4d989b9_27 false (fun _ => true) false 1 = none := rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第六条（节选）　法律、法规规定应当先经省人大常委会审议的重大事项，省人民政府在报国务院审批前，应当依法先提请省人大常委会或者省人民代表大会审议。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a4ac14d3c07d_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "法律、法规规定应当先经省人大常委会审议的重大事项，省人民政府在报国务院审批前" && !excepted && (stage == 1) then some "应当依法先提请省人大常委会或者省人民代表大会审议" else none
theorem rule_a4ac14d3c07d_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a4ac14d3c07d_6 s c e stage).isSome = true ↔
    s = true ∧ c "法律、法规规定应当先经省人大常委会审议的重大事项，省人民政府在报国务院审批前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_a4ac14d3c07d_6, and_assoc, apply_ite Option.isSome]
example : check_a4ac14d3c07d_6 true (fun _ => true) false 1 = some "应当依法先提请省人大常委会或者省人民代表大会审议" := rfl
example : check_a4ac14d3c07d_6 true (fun _ => false) false 1 = none := rfl
example : check_a4ac14d3c07d_6 true (fun _ => true) true 1 = none := rfl
example : check_a4ac14d3c07d_6 true (fun _ => true) false 0 = none := rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十条（节选）　质询案未作出答复前提案人要求撤回的，经主任会议同意，对该案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8e9648ee3ad4_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "质询案未作出答复前提案人要求撤回的" && !excepted && true then some "经主任会议同意，对该案的审议即行终止" else none
theorem rule_8e9648ee3ad4_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8e9648ee3ad4_40 s c e stage).isSome = true ↔
    s = true ∧ c "质询案未作出答复前提案人要求撤回的" = true ∧ e = false := by
  simp [check_8e9648ee3ad4_40, and_assoc, apply_ite Option.isSome]
example : check_8e9648ee3ad4_40 true (fun _ => true) false 0 = some "经主任会议同意，对该案的审议即行终止" := rfl
example : check_8e9648ee3ad4_40 true (fun _ => false) false 0 = none := rfl
example : check_8e9648ee3ad4_40 true (fun _ => true) true 0 = none := rfl
example : check_8e9648ee3ad4_40 false (fun _ => true) false 1 = none := rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十九条（节选）　职务科技成果转化过程中，依法确定交易价格的，单位负责人和直接责任人在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cbe903034ad2_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职务科技成果转化过程中，依法确定交易价格的" && !excepted && true then some "单位负责人和直接责任人在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" else none
theorem rule_cbe903034ad2_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cbe903034ad2_29 s c e stage).isSome = true ↔
    s = true ∧ c "职务科技成果转化过程中，依法确定交易价格的" = true ∧ e = false := by
  simp [check_cbe903034ad2_29, and_assoc, apply_ite Option.isSome]
example : check_cbe903034ad2_29 true (fun _ => true) false 0 = some "单位负责人和直接责任人在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果转化后续价值变化产生的决策责任" := rfl
example : check_cbe903034ad2_29 true (fun _ => false) false 0 = none := rfl
example : check_cbe903034ad2_29 true (fun _ => true) true 0 = none := rfl
example : check_cbe903034ad2_29 false (fun _ => true) false 1 = none := rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第九条（节选）　农业机械科研单位、技术推广机构、有关院校及科技人员，以技术转让、技术服务和技术承包形式提供农业机械技术的，其合法收入受法律保护。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ab3ae86e2ad9_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农业机械科研单位、技术推广机构、有关院校及科技人员，以技术转让、技术服务和技术承包形式提供农业机械技术的" && !excepted && true then some "其合法收入受法律保护" else none
theorem rule_ab3ae86e2ad9_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ab3ae86e2ad9_9 s c e stage).isSome = true ↔
    s = true ∧ c "农业机械科研单位、技术推广机构、有关院校及科技人员，以技术转让、技术服务和技术承包形式提供农业机械技术的" = true ∧ e = false := by
  simp [check_ab3ae86e2ad9_9, and_assoc, apply_ite Option.isSome]
example : check_ab3ae86e2ad9_9 true (fun _ => true) false 0 = some "其合法收入受法律保护" := rfl
example : check_ab3ae86e2ad9_9 true (fun _ => false) false 0 = none := rfl
example : check_ab3ae86e2ad9_9 true (fun _ => true) true 0 = none := rfl
example : check_ab3ae86e2ad9_9 false (fun _ => true) false 1 = none := rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十五条（节选）　加害人是公职人员的，公安机关还应当同时将书面告诫书抄送其所属单位，由其所在单位给予批评教育。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3bca8d2c5830_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "加害人是公职人员的" && !excepted && true then some "公安机关还应当同时将书面告诫书抄送其所属单位，由其所在单位给予批评教育" else none
theorem rule_3bca8d2c5830_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3bca8d2c5830_25 s c e stage).isSome = true ↔
    s = true ∧ c "加害人是公职人员的" = true ∧ e = false := by
  simp [check_3bca8d2c5830_25, and_assoc, apply_ite Option.isSome]
example : check_3bca8d2c5830_25 true (fun _ => true) false 0 = some "公安机关还应当同时将书面告诫书抄送其所属单位，由其所在单位给予批评教育" := rfl
example : check_3bca8d2c5830_25 true (fun _ => false) false 0 = none := rfl
example : check_3bca8d2c5830_25 true (fun _ => true) true 0 = none := rfl
example : check_3bca8d2c5830_25 false (fun _ => true) false 1 = none := rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第十四条（节选）　用户认为被窃电的，可以向当地电力行政管理部门或者公安机关投诉，由接到投诉的电力行政管理部门或者公安机关调查确认并依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2774958a63df_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用户认为被窃电的" && !excepted && true then some "可以向当地电力行政管理部门或者公安机关投诉，由接到投诉的电力行政管理部门或者公安机关调查确认并依法处理" else none
theorem rule_2774958a63df_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2774958a63df_14 s c e stage).isSome = true ↔
    s = true ∧ c "用户认为被窃电的" = true ∧ e = false := by
  simp [check_2774958a63df_14, and_assoc, apply_ite Option.isSome]
example : check_2774958a63df_14 true (fun _ => true) false 0 = some "可以向当地电力行政管理部门或者公安机关投诉，由接到投诉的电力行政管理部门或者公安机关调查确认并依法处理" := rfl
example : check_2774958a63df_14 true (fun _ => false) false 0 = none := rfl
example : check_2774958a63df_14 true (fun _ => true) true 0 = none := rfl
example : check_2774958a63df_14 false (fun _ => true) false 1 = none := rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十二条（节选）　各级人大常委会任命的国家机关工作人员，在其任职机构撤销时，其职务自然免除；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9cd7689d1c35_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "各级人大常委会任命的国家机关工作人员，在其任职机构撤销时" && !excepted && (stage == 2) then some "其职务自然免除" else none
theorem rule_9cd7689d1c35_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9cd7689d1c35_22 s c e stage).isSome = true ↔
    s = true ∧ c "各级人大常委会任命的国家机关工作人员，在其任职机构撤销时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9cd7689d1c35_22, and_assoc, apply_ite Option.isSome]
example : check_9cd7689d1c35_22 true (fun _ => true) false 2 = some "其职务自然免除" := rfl
example : check_9cd7689d1c35_22 true (fun _ => false) false 2 = none := rfl
example : check_9cd7689d1c35_22 true (fun _ => true) true 2 = none := rfl
example : check_9cd7689d1c35_22 true (fun _ => true) false 0 = none := rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十六条（节选）　国家机关同一职务要进行任命和免职两项表决时，先进行免职项的表决，再进行任命项的表决。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9cd7689d1c35_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国家机关同一职务要进行任命和免职两项表决时" && !excepted && (stage == 2) then some "先进行免职项的表决，再进行任命项的表决" else none
theorem rule_9cd7689d1c35_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9cd7689d1c35_26 s c e stage).isSome = true ↔
    s = true ∧ c "国家机关同一职务要进行任命和免职两项表决时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9cd7689d1c35_26, and_assoc, apply_ite Option.isSome]
example : check_9cd7689d1c35_26 true (fun _ => true) false 2 = some "先进行免职项的表决，再进行任命项的表决" := rfl
example : check_9cd7689d1c35_26 true (fun _ => false) false 2 = none := rfl
example : check_9cd7689d1c35_26 true (fun _ => true) true 2 = none := rfl
example : check_9cd7689d1c35_26 true (fun _ => true) false 0 = none := rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第三十四条（节选）　征收集体土地需要迁移、改建水利、交通运输、电力、通讯、测量标志等基础设施的，按照等效替代的原则进行迁移、改建或者支付迁移费、改建费、补偿费等。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8fb18be3bb51_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "征收集体土地需要迁移、改建水利、交通运输、电力、通讯、测量标志等基础设施的" && !excepted && true then some "按照等效替代的原则进行迁移、改建或者支付迁移费、改建费、补偿费等" else none
theorem rule_8fb18be3bb51_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8fb18be3bb51_34 s c e stage).isSome = true ↔
    s = true ∧ c "征收集体土地需要迁移、改建水利、交通运输、电力、通讯、测量标志等基础设施的" = true ∧ e = false := by
  simp [check_8fb18be3bb51_34, and_assoc, apply_ite Option.isSome]
example : check_8fb18be3bb51_34 true (fun _ => true) false 0 = some "按照等效替代的原则进行迁移、改建或者支付迁移费、改建费、补偿费等" := rfl
example : check_8fb18be3bb51_34 true (fun _ => false) false 0 = none := rfl
example : check_8fb18be3bb51_34 true (fun _ => true) true 0 = none := rfl
example : check_8fb18be3bb51_34 false (fun _ => true) false 1 = none := rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三十四条（节选）　居民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b702b7d787b_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "居民委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_4b702b7d787b_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b702b7d787b_34 s c e stage).isSome = true ↔
    s = true ∧ c "居民委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_4b702b7d787b_34, and_assoc, apply_ite Option.isSome]
example : check_4b702b7d787b_34 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_4b702b7d787b_34 true (fun _ => false) false 0 = none := rfl
example : check_4b702b7d787b_34 true (fun _ => true) true 0 = none := rfl
example : check_4b702b7d787b_34 false (fun _ => true) false 1 = none := rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十一条（节选）　代表不在原选区或者原选举单位所辖区域内工作、居住的，任期内每年至少到原选区或者原选举单位听取一次意见。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e614d2d8eabb_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表不在原选区或者原选举单位所辖区域内工作、居住的" && !excepted && true then some "任期内每年至少到原选区或者原选举单位听取一次意见" else none
theorem rule_e614d2d8eabb_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e614d2d8eabb_31 s c e stage).isSome = true ↔
    s = true ∧ c "代表不在原选区或者原选举单位所辖区域内工作、居住的" = true ∧ e = false := by
  simp [check_e614d2d8eabb_31, and_assoc, apply_ite Option.isSome]
example : check_e614d2d8eabb_31 true (fun _ => true) false 0 = some "任期内每年至少到原选区或者原选举单位听取一次意见" := rfl
example : check_e614d2d8eabb_31 true (fun _ => false) false 0 = none := rfl
example : check_e614d2d8eabb_31 true (fun _ => true) true 0 = none := rfl
example : check_e614d2d8eabb_31 false (fun _ => true) false 1 = none := rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十九条（节选）　出境定居的离休、退休、退职归侨、侨眷职工，要求保留原公有住房的，允许其直系亲属继续租用；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a0ab15c35129_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "出境定居的离休、退休、退职归侨、侨眷职工，要求保留原公有住房的" && !excepted && true then some "允许其直系亲属继续租用" else none
theorem rule_a0ab15c35129_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a0ab15c35129_19 s c e stage).isSome = true ↔
    s = true ∧ c "出境定居的离休、退休、退职归侨、侨眷职工，要求保留原公有住房的" = true ∧ e = false := by
  simp [check_a0ab15c35129_19, and_assoc, apply_ite Option.isSome]
example : check_a0ab15c35129_19 true (fun _ => true) false 0 = some "允许其直系亲属继续租用" := rfl
example : check_a0ab15c35129_19 true (fun _ => false) false 0 = none := rfl
example : check_a0ab15c35129_19 true (fun _ => true) true 0 = none := rfl
example : check_a0ab15c35129_19 false (fun _ => true) false 1 = none := rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十八条（节选）　基层工会组织具备民法典规定的法人条件的，依法取得社会团体法人资格，工会主席是其法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_43176c0f8570_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备民法典规定的法人条件的" && !excepted && true then some "依法取得社会团体法人资格，工会主席是其法定代表人" else none
theorem rule_43176c0f8570_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_43176c0f8570_18 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备民法典规定的法人条件的" = true ∧ e = false := by
  simp [check_43176c0f8570_18, and_assoc, apply_ite Option.isSome]
example : check_43176c0f8570_18 true (fun _ => true) false 0 = some "依法取得社会团体法人资格，工会主席是其法定代表人" := rfl
example : check_43176c0f8570_18 true (fun _ => false) false 0 = none := rfl
example : check_43176c0f8570_18 true (fun _ => true) true 0 = none := rfl
example : check_43176c0f8570_18 false (fun _ => true) false 1 = none := rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十一条（节选）　工伤职工劳动能力复查鉴定结论发生变化的，自复查鉴定结论作出的次月起，按照复查鉴定结论享受有关待遇，不再重复享受一次性待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7494040a8b7c_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "工伤职工劳动能力复查鉴定结论发生变化的" && !excepted && true then some "自复查鉴定结论作出的次月起，按照复查鉴定结论享受有关待遇，不再重复享受一次性待遇" else none
theorem rule_7494040a8b7c_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7494040a8b7c_21 s c e stage).isSome = true ↔
    s = true ∧ c "工伤职工劳动能力复查鉴定结论发生变化的" = true ∧ e = false := by
  simp [check_7494040a8b7c_21, and_assoc, apply_ite Option.isSome]
example : check_7494040a8b7c_21 true (fun _ => true) false 0 = some "自复查鉴定结论作出的次月起，按照复查鉴定结论享受有关待遇，不再重复享受一次性待遇" := rfl
example : check_7494040a8b7c_21 true (fun _ => false) false 0 = none := rfl
example : check_7494040a8b7c_21 true (fun _ => true) true 0 = none := rfl
example : check_7494040a8b7c_21 false (fun _ => true) false 1 = none := rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十三条（节选）　两个以上的承包人联合承包工程的，联合体各方资质类别相同但资质等级不同的，按照资质等级低的承包人的资质证书许可范围承揽工程；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_314e16b7b217_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "两个以上的承包人联合承包工程的，联合体各方资质类别相同但资质等级不同的" && !excepted && true then some "按照资质等级低的承包人的资质证书许可范围承揽工程" else none
theorem rule_314e16b7b217_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_314e16b7b217_23 s c e stage).isSome = true ↔
    s = true ∧ c "两个以上的承包人联合承包工程的，联合体各方资质类别相同但资质等级不同的" = true ∧ e = false := by
  simp [check_314e16b7b217_23, and_assoc, apply_ite Option.isSome]
example : check_314e16b7b217_23 true (fun _ => true) false 0 = some "按照资质等级低的承包人的资质证书许可范围承揽工程" := rfl
example : check_314e16b7b217_23 true (fun _ => false) false 0 = none := rfl
example : check_314e16b7b217_23 true (fun _ => true) true 0 = none := rfl
example : check_314e16b7b217_23 false (fun _ => true) false 1 = none := rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六十三条（节选）　违反本条例第十六条第五项规定的，责令限期改正，对其新建项目不予办理项目审批、核准或者备案手续，不予办理施工许可手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_314e16b7b217_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第十六条第五项规定的" && !excepted && true then some "责令限期改正，对其新建项目不予办理项目审批、核准或者备案手续，不予办理施工许可手续" else none
theorem rule_314e16b7b217_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_314e16b7b217_63 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第十六条第五项规定的" = true ∧ e = false := by
  simp [check_314e16b7b217_63, and_assoc, apply_ite Option.isSome]
example : check_314e16b7b217_63 true (fun _ => true) false 0 = some "责令限期改正，对其新建项目不予办理项目审批、核准或者备案手续，不予办理施工许可手续" := rfl
example : check_314e16b7b217_63 true (fun _ => false) false 0 = none := rfl
example : check_314e16b7b217_63 true (fun _ => true) true 0 = none := rfl
example : check_314e16b7b217_63 false (fun _ => true) false 1 = none := rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六十五条（节选）　违反本条例第二十六条第一款规定的，中标无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_314e16b7b217_65 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第二十六条第一款规定的" && !excepted && true then some "中标无效" else none
theorem rule_314e16b7b217_65 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_314e16b7b217_65 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第二十六条第一款规定的" = true ∧ e = false := by
  simp [check_314e16b7b217_65, and_assoc, apply_ite Option.isSome]
example : check_314e16b7b217_65 true (fun _ => true) false 0 = some "中标无效" := rfl
example : check_314e16b7b217_65 true (fun _ => false) false 0 = none := rfl
example : check_314e16b7b217_65 true (fun _ => true) true 0 = none := rfl
example : check_314e16b7b217_65 false (fun _ => true) false 1 = none := rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十八条（节选）　国家机关及其工作人员违反本条例第三十一条、第三十二条规定，对按照规定应当予以免缴的行政事业性收费不予免缴的，责令退还所收费用，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a3fa4418af9_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家机关及其工作人员违反本条例第三十一条、第三十二条规定，对按照规定应当予以免缴的行政事业性收费不予免缴的" && !excepted && true then some "责令退还所收费用，对直接负责的主管人员和其他直接责任人员依法给予行政处分" else none
theorem rule_0a3fa4418af9_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a3fa4418af9_38 s c e stage).isSome = true ↔
    s = true ∧ c "国家机关及其工作人员违反本条例第三十一条、第三十二条规定，对按照规定应当予以免缴的行政事业性收费不予免缴的" = true ∧ e = false := by
  simp [check_0a3fa4418af9_38, and_assoc, apply_ite Option.isSome]
example : check_0a3fa4418af9_38 true (fun _ => true) false 0 = some "责令退还所收费用，对直接负责的主管人员和其他直接责任人员依法给予行政处分" := rfl
example : check_0a3fa4418af9_38 true (fun _ => false) false 0 = none := rfl
example : check_0a3fa4418af9_38 true (fun _ => true) true 0 = none := rfl
example : check_0a3fa4418af9_38 false (fun _ => true) false 1 = none := rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三十一条（节选）　依法应当进行招标的项目投标人少于3个的，招标人在分析招标失败原因并采取措施后，应当重新招标。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f3c80488bb5b_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "依法应当进行招标的项目投标人少于3个的，招标人在分析招标失败原因并采取措施后" && !excepted && (stage == 3) then some "应当重新招标" else none
theorem rule_f3c80488bb5b_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f3c80488bb5b_31 s c e stage).isSome = true ↔
    s = true ∧ c "依法应当进行招标的项目投标人少于3个的，招标人在分析招标失败原因并采取措施后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f3c80488bb5b_31, and_assoc, apply_ite Option.isSome]
example : check_f3c80488bb5b_31 true (fun _ => true) false 3 = some "应当重新招标" := rfl
example : check_f3c80488bb5b_31 true (fun _ => false) false 3 = none := rfl
example : check_f3c80488bb5b_31 true (fun _ => true) true 3 = none := rfl
example : check_f3c80488bb5b_31 true (fun _ => true) false 0 = none := rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第四十条（节选）　行政机关按照法律、法规的规定开展政府数据共享、开放，并履行了监督管理职责和合理注意义务的，依法不承担或者免予承担因共享开放的数据质量等问题产生的相应责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_edf5d9e01731_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政机关按照法律、法规的规定开展政府数据共享、开放，并履行了监督管理职责和合理注意义务的" && !excepted && true then some "依法不承担或者免予承担因共享开放的数据质量等问题产生的相应责任" else none
theorem rule_edf5d9e01731_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_edf5d9e01731_40 s c e stage).isSome = true ↔
    s = true ∧ c "行政机关按照法律、法规的规定开展政府数据共享、开放，并履行了监督管理职责和合理注意义务的" = true ∧ e = false := by
  simp [check_edf5d9e01731_40, and_assoc, apply_ite Option.isSome]
example : check_edf5d9e01731_40 true (fun _ => true) false 0 = some "依法不承担或者免予承担因共享开放的数据质量等问题产生的相应责任" := rfl
example : check_edf5d9e01731_40 true (fun _ => false) false 0 = none := rfl
example : check_edf5d9e01731_40 true (fun _ => true) true 0 = none := rfl
example : check_edf5d9e01731_40 false (fun _ => true) false 1 = none := rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三十四条（节选）　村民委员会成员丧失行为能力或者被判处刑罚的，其职务自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_62ffca8ef43f_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "村民委员会成员丧失行为能力或者被判处刑罚的" && !excepted && true then some "其职务自行终止" else none
theorem rule_62ffca8ef43f_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_62ffca8ef43f_34 s c e stage).isSome = true ↔
    s = true ∧ c "村民委员会成员丧失行为能力或者被判处刑罚的" = true ∧ e = false := by
  simp [check_62ffca8ef43f_34, and_assoc, apply_ite Option.isSome]
example : check_62ffca8ef43f_34 true (fun _ => true) false 0 = some "其职务自行终止" := rfl
example : check_62ffca8ef43f_34 true (fun _ => false) false 0 = none := rfl
example : check_62ffca8ef43f_34 true (fun _ => true) true 0 = none := rfl
example : check_62ffca8ef43f_34 false (fun _ => true) false 1 = none := rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第七条（节选）　森林、林木、林地流转后，依托森林、林木、林地生存的珍贵、濒危的陆生、水生野生动物和具有重要生态、科学、社会价值的陆生野生动物，原生地天然生长的珍贵的或者具有重要经济、科学研究、文化价值的野生植物以及古树、名木、大树的保护义务同时转移。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_99079c04de67_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "森林、林木、林地流转后" && !excepted && (stage == 3) then some "依托森林、林木、林地生存的珍贵、濒危的陆生、水生野生动物和具有重要生态、科学、社会价值的陆生野生动物，原生地天然生长的珍贵的或者具有重要经济、科学研究、文化价值的野生植物以及古树、名木、大树的保护义务同时转移" else none
theorem rule_99079c04de67_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_99079c04de67_7 s c e stage).isSome = true ↔
    s = true ∧ c "森林、林木、林地流转后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_99079c04de67_7, and_assoc, apply_ite Option.isSome]
example : check_99079c04de67_7 true (fun _ => true) false 3 = some "依托森林、林木、林地生存的珍贵、濒危的陆生、水生野生动物和具有重要生态、科学、社会价值的陆生野生动物，原生地天然生长的珍贵的或者具有重要经济、科学研究、文化价值的野生植物以及古树、名木、大树的保护义务同时转移" := rfl
example : check_99079c04de67_7 true (fun _ => false) false 3 = none := rfl
example : check_99079c04de67_7 true (fun _ => true) true 3 = none := rfl
example : check_99079c04de67_7 true (fun _ => true) false 0 = none := rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十三条（节选）　企业以符合国家政策规定的资源作为主要原材料，生产国家非限制和非禁止并符合国家和行业相关标准的建筑节能与绿色建筑产品取得的收入，在计算应纳税所得额时，依法享受税收优惠。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0149c14be79d_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "企业以符合国家政策规定的资源作为主要原材料，生产国家非限制和非禁止并符合国家和行业相关标准的建筑节能与绿色建筑产品取得的收入，在计算应纳税所得额时" && !excepted && (stage == 2) then some "依法享受税收优惠" else none
theorem rule_0149c14be79d_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0149c14be79d_43 s c e stage).isSome = true ↔
    s = true ∧ c "企业以符合国家政策规定的资源作为主要原材料，生产国家非限制和非禁止并符合国家和行业相关标准的建筑节能与绿色建筑产品取得的收入，在计算应纳税所得额时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_0149c14be79d_43, and_assoc, apply_ite Option.isSome]
example : check_0149c14be79d_43 true (fun _ => true) false 2 = some "依法享受税收优惠" := rfl
example : check_0149c14be79d_43 true (fun _ => false) false 2 = none := rfl
example : check_0149c14be79d_43 true (fun _ => true) true 2 = none := rfl
example : check_0149c14be79d_43 true (fun _ => true) false 0 = none := rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十六条（节选）　对采用地源热泵系统供热制冷并在取水井和回灌井安装检定合格计量装置的，经县级以上人民政府水行政主管部门核实，按取水量和回水量的差额征收水资源费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0149c14be79d_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对采用地源热泵系统供热制冷并在取水井和回灌井安装检定合格计量装置的" && !excepted && true then some "经县级以上人民政府水行政主管部门核实，按取水量和回水量的差额征收水资源费" else none
theorem rule_0149c14be79d_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0149c14be79d_46 s c e stage).isSome = true ↔
    s = true ∧ c "对采用地源热泵系统供热制冷并在取水井和回灌井安装检定合格计量装置的" = true ∧ e = false := by
  simp [check_0149c14be79d_46, and_assoc, apply_ite Option.isSome]
example : check_0149c14be79d_46 true (fun _ => true) false 0 = some "经县级以上人民政府水行政主管部门核实，按取水量和回水量的差额征收水资源费" := rfl
example : check_0149c14be79d_46 true (fun _ => false) false 0 = none := rfl
example : check_0149c14be79d_46 true (fun _ => true) true 0 = none := rfl
example : check_0149c14be79d_46 false (fun _ => true) false 1 = none := rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第二十九条（节选）　县级以上人民政府司法行政部门及其工作人员不履行法治宣传教育工作职责的，由同级人民政府、上级行政主管部门或者监察机关责令限期改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b26eb0e5cc7_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上人民政府司法行政部门及其工作人员不履行法治宣传教育工作职责的" && !excepted && true then some "由同级人民政府、上级行政主管部门或者监察机关责令限期改正" else none
theorem rule_5b26eb0e5cc7_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b26eb0e5cc7_29 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人民政府司法行政部门及其工作人员不履行法治宣传教育工作职责的" = true ∧ e = false := by
  simp [check_5b26eb0e5cc7_29, and_assoc, apply_ite Option.isSome]
example : check_5b26eb0e5cc7_29 true (fun _ => true) false 0 = some "由同级人民政府、上级行政主管部门或者监察机关责令限期改正" := rfl
example : check_5b26eb0e5cc7_29 true (fun _ => false) false 0 = none := rfl
example : check_5b26eb0e5cc7_29 true (fun _ => true) true 0 = none := rfl
example : check_5b26eb0e5cc7_29 false (fun _ => true) false 1 = none := rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第四十条（节选）　对老年人负有赡养、扶养义务而拒绝赡养、扶养,侮辱、虐待、遗弃老年人,干涉老年人婚姻自由，尚不构成犯罪的,由行为人所在单位、居民委员会、村民委员会或者相关组织给予批评教育;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cf0eaed83d48_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对老年人负有赡养、扶养义务而拒绝赡养、扶养,侮辱、虐待、遗弃老年人,干涉老年人婚姻自由，尚不构成犯罪的" && !excepted && true then some "由行为人所在单位、居民委员会、村民委员会或者相关组织给予批评教育" else none
theorem rule_cf0eaed83d48_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cf0eaed83d48_40 s c e stage).isSome = true ↔
    s = true ∧ c "对老年人负有赡养、扶养义务而拒绝赡养、扶养,侮辱、虐待、遗弃老年人,干涉老年人婚姻自由，尚不构成犯罪的" = true ∧ e = false := by
  simp [check_cf0eaed83d48_40, and_assoc, apply_ite Option.isSome]
example : check_cf0eaed83d48_40 true (fun _ => true) false 0 = some "由行为人所在单位、居民委员会、村民委员会或者相关组织给予批评教育" := rfl
example : check_cf0eaed83d48_40 true (fun _ => false) false 0 = none := rfl
example : check_cf0eaed83d48_40 true (fun _ => true) true 0 = none := rfl
example : check_cf0eaed83d48_40 false (fun _ => true) false 1 = none := rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十六条（节选）　见义勇为牺牲人员的配偶、子女、父母失去生活来源的，属于城市社会福利机构供养范围的，优先安排到福利机构供养；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd11b7e61055_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "见义勇为牺牲人员的配偶、子女、父母失去生活来源的，属于城市社会福利机构供养范围的" && !excepted && true then some "优先安排到福利机构供养" else none
theorem rule_fd11b7e61055_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd11b7e61055_26 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为牺牲人员的配偶、子女、父母失去生活来源的，属于城市社会福利机构供养范围的" = true ∧ e = false := by
  simp [check_fd11b7e61055_26, and_assoc, apply_ite Option.isSome]
example : check_fd11b7e61055_26 true (fun _ => true) false 0 = some "优先安排到福利机构供养" := rfl
example : check_fd11b7e61055_26 true (fun _ => false) false 0 = none := rfl
example : check_fd11b7e61055_26 true (fun _ => true) true 0 = none := rfl
example : check_fd11b7e61055_26 false (fun _ => true) false 1 = none := rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十条（节选）　应当进行地震安全性评价和地震动参数复核的建设工程，建设单位在项目设计前，应当委托有关单位进行地震安全性评价或者地震动参数复核工作，所需费用纳入工程建设预算。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b1002372d816_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "应当进行地震安全性评价和地震动参数复核的建设工程，建设单位在项目设计前" && !excepted && (stage == 1) then some "应当委托有关单位进行地震安全性评价或者地震动参数复核工作，所需费用纳入工程建设预算" else none
theorem rule_b1002372d816_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b1002372d816_20 s c e stage).isSome = true ↔
    s = true ∧ c "应当进行地震安全性评价和地震动参数复核的建设工程，建设单位在项目设计前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_b1002372d816_20, and_assoc, apply_ite Option.isSome]
example : check_b1002372d816_20 true (fun _ => true) false 1 = some "应当委托有关单位进行地震安全性评价或者地震动参数复核工作，所需费用纳入工程建设预算" := rfl
example : check_b1002372d816_20 true (fun _ => false) false 1 = none := rfl
example : check_b1002372d816_20 true (fun _ => true) true 1 = none := rfl
example : check_b1002372d816_20 true (fun _ => true) false 0 = none := rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十九条（节选）　建设单位或者个人在完善基本建设程序后，申请办理开工手续，经风景名胜区管理机构现场验线施工。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5398ec2875e1_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设单位或者个人在完善基本建设程序后" && !excepted && (stage == 3) then some "申请办理开工手续，经风景名胜区管理机构现场验线施工" else none
theorem rule_5398ec2875e1_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5398ec2875e1_29 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位或者个人在完善基本建设程序后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5398ec2875e1_29, and_assoc, apply_ite Option.isSome]
example : check_5398ec2875e1_29 true (fun _ => true) false 3 = some "申请办理开工手续，经风景名胜区管理机构现场验线施工" := rfl
example : check_5398ec2875e1_29 true (fun _ => false) false 3 = none := rfl
example : check_5398ec2875e1_29 true (fun _ => true) true 3 = none := rfl
example : check_5398ec2875e1_29 true (fun _ => true) false 0 = none := rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第四十一条（节选）　特许经营者在特许经营期内更新、改造和新建的人文景观以及其他设施，在特许经营期满或者终止后，无偿归国家所有。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5398ec2875e1_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "特许经营者在特许经营期内更新、改造和新建的人文景观以及其他设施，在特许经营期满或者终止后" && !excepted && (stage == 3) then some "无偿归国家所有" else none
theorem rule_5398ec2875e1_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5398ec2875e1_41 s c e stage).isSome = true ↔
    s = true ∧ c "特许经营者在特许经营期内更新、改造和新建的人文景观以及其他设施，在特许经营期满或者终止后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5398ec2875e1_41, and_assoc, apply_ite Option.isSome]
example : check_5398ec2875e1_41 true (fun _ => true) false 3 = some "无偿归国家所有" := rfl
example : check_5398ec2875e1_41 true (fun _ => false) false 3 = none := rfl
example : check_5398ec2875e1_41 true (fun _ => true) true 3 = none := rfl
example : check_5398ec2875e1_41 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
