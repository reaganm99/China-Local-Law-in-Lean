import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第六十一条（节选）　符合国家和省确定的改革方向的创新活动，出现失误或者造成负面影响和损失时，相关单位和个人尽职尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，免除其相关责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_717d784f77f3_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "符合国家和省确定的改革方向的创新活动，出现失误或者造成负面影响和损失时，相关单位和个人尽职尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的" && !excepted && true then some "免除其相关责任" else none
theorem rule_717d784f77f3_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_717d784f77f3_61 s c e stage).isSome = true ↔
    s = true ∧ c "符合国家和省确定的改革方向的创新活动，出现失误或者造成负面影响和损失时，相关单位和个人尽职尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的" = true ∧ e = false := by
  simp [check_717d784f77f3_61, and_assoc, apply_ite Option.isSome]
example : check_717d784f77f3_61 true (fun _ => true) false 0 = some "免除其相关责任" := rfl
example : check_717d784f77f3_61 true (fun _ => false) false 0 = none := rfl
example : check_717d784f77f3_61 true (fun _ => true) true 0 = none := rfl
example : check_717d784f77f3_61 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第五条（节选）　代表对各方面工作的建议、批评和意见，在省人民代表大会会议期间，向大会提出；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e9a340d2d2fb_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "代表对各方面工作的建议、批评和意见，在省人民代表大会会议期间" && !excepted && (stage == 2) then some "向大会提出" else none
theorem rule_e9a340d2d2fb_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e9a340d2d2fb_5 s c e stage).isSome = true ↔
    s = true ∧ c "代表对各方面工作的建议、批评和意见，在省人民代表大会会议期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e9a340d2d2fb_5, and_assoc, apply_ite Option.isSome]
example : check_e9a340d2d2fb_5 true (fun _ => true) false 2 = some "向大会提出" := rfl
example : check_e9a340d2d2fb_5 true (fun _ => false) false 2 = none := rfl
example : check_e9a340d2d2fb_5 true (fun _ => true) true 2 = none := rfl
example : check_e9a340d2d2fb_5 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十五条（节选）　自治条例和单行条例依法对法律、行政法规、地方性法规作变通规定的，在本自治地方适用自治条例和单行条例的规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_98337048664b_65 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自治条例和单行条例依法对法律、行政法规、地方性法规作变通规定的" && !excepted && true then some "在本自治地方适用自治条例和单行条例的规定" else none
theorem rule_98337048664b_65 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_98337048664b_65 s c e stage).isSome = true ↔
    s = true ∧ c "自治条例和单行条例依法对法律、行政法规、地方性法规作变通规定的" = true ∧ e = false := by
  simp [check_98337048664b_65, and_assoc, apply_ite Option.isSome]
example : check_98337048664b_65 true (fun _ => true) false 0 = some "在本自治地方适用自治条例和单行条例的规定" := rfl
example : check_98337048664b_65 true (fun _ => false) false 0 = none := rfl
example : check_98337048664b_65 true (fun _ => true) true 0 = none := rfl
example : check_98337048664b_65 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十一条（节选）　常务委员会举行会议时，省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人列席会议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fce6857bffaa_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议时" && !excepted && (stage == 2) then some "省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人列席会议" else none
theorem rule_fce6857bffaa_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fce6857bffaa_11 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fce6857bffaa_11, and_assoc, apply_ite Option.isSome]
example : check_fce6857bffaa_11 true (fun _ => true) false 2 = some "省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人列席会议" := rfl
example : check_fce6857bffaa_11 true (fun _ => false) false 2 = none := rfl
example : check_fce6857bffaa_11 true (fun _ => true) true 2 = none := rfl
example : check_fce6857bffaa_11 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十一条（节选）　工资专项集体合同期满或者约定的合同终止条件出现时，工资专项集体合同即行终止。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_872e9c994410_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "工资专项集体合同期满或者约定的合同终止条件出现时" && !excepted && (stage == 2) then some "工资专项集体合同即行终止" else none
theorem rule_872e9c994410_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_872e9c994410_41 s c e stage).isSome = true ↔
    s = true ∧ c "工资专项集体合同期满或者约定的合同终止条件出现时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_872e9c994410_41, and_assoc, apply_ite Option.isSome]
example : check_872e9c994410_41 true (fun _ => true) false 2 = some "工资专项集体合同即行终止" := rfl
example : check_872e9c994410_41 true (fun _ => false) false 2 = none := rfl
example : check_872e9c994410_41 true (fun _ => true) true 2 = none := rfl
example : check_872e9c994410_41 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第二十八条（节选）　对于影响公平竞争、侵害众多消费者合法权益等损害社会公共利益的行为，法律规定的有关机关和组织依法向人民法院提起公益诉讼的，监督检查部门依法给予支持。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_88c94f584724_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对于影响公平竞争、侵害众多消费者合法权益等损害社会公共利益的行为，法律规定的有关机关和组织依法向人民法院提起公益诉讼的" && !excepted && true then some "监督检查部门依法给予支持" else none
theorem rule_88c94f584724_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_88c94f584724_28 s c e stage).isSome = true ↔
    s = true ∧ c "对于影响公平竞争、侵害众多消费者合法权益等损害社会公共利益的行为，法律规定的有关机关和组织依法向人民法院提起公益诉讼的" = true ∧ e = false := by
  simp [check_88c94f584724_28, and_assoc, apply_ite Option.isSome]
example : check_88c94f584724_28 true (fun _ => true) false 0 = some "监督检查部门依法给予支持" := rfl
example : check_88c94f584724_28 true (fun _ => false) false 0 = none := rfl
example : check_88c94f584724_28 true (fun _ => true) true 0 = none := rfl
example : check_88c94f584724_28 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十九条（节选）　公安机关安排人民警察带领辅警开展前款工作的，应当符合法律、法规和规章关于人民警察人数的规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5a79a9060513_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关安排人民警察带领辅警开展前款工作的" && !excepted && true then some "应当符合法律、法规和规章关于人民警察人数的规定" else none
theorem rule_5a79a9060513_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5a79a9060513_19 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关安排人民警察带领辅警开展前款工作的" = true ∧ e = false := by
  simp [check_5a79a9060513_19, and_assoc, apply_ite Option.isSome]
example : check_5a79a9060513_19 true (fun _ => true) false 0 = some "应当符合法律、法规和规章关于人民警察人数的规定" := rfl
example : check_5a79a9060513_19 true (fun _ => false) false 0 = none := rfl
example : check_5a79a9060513_19 true (fun _ => true) true 0 = none := rfl
example : check_5a79a9060513_19 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十五条（节选）　盲人自用导盲犬的，不受有关遛犬时间、地点、出入场所及交通工具的规定的限制，并免收养犬管理费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_484b83c44705_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "盲人自用导盲犬的" && !excepted && true then some "不受有关遛犬时间、地点、出入场所及交通工具的规定的限制，并免收养犬管理费" else none
theorem rule_484b83c44705_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_484b83c44705_35 s c e stage).isSome = true ↔
    s = true ∧ c "盲人自用导盲犬的" = true ∧ e = false := by
  simp [check_484b83c44705_35, and_assoc, apply_ite Option.isSome]
example : check_484b83c44705_35 true (fun _ => true) false 0 = some "不受有关遛犬时间、地点、出入场所及交通工具的规定的限制，并免收养犬管理费" := rfl
example : check_484b83c44705_35 true (fun _ => false) false 0 = none := rfl
example : check_484b83c44705_35 true (fun _ => true) true 0 = none := rfl
example : check_484b83c44705_35 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二十九条（节选）　当事人一方由于不可抗力的原因不能履行合同的，应当及时向对方通报需要延期履行、部分履行或者不能履行合同的理由，在取得有关证明后，允许延期履行、部分履行或者不履行，并可以根据情况部分或者全部免予承担违约责任。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_77494c24e603_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "当事人一方由于不可抗力的原因不能履行合同的，应当及时向对方通报需要延期履行、部分履行或者不能履行合同的理由，在取得有关证明后" && !excepted && (stage == 3) then some "允许延期履行、部分履行或者不履行，并可以根据情况部分或者全部免予承担违约责任" else none
theorem rule_77494c24e603_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_77494c24e603_29 s c e stage).isSome = true ↔
    s = true ∧ c "当事人一方由于不可抗力的原因不能履行合同的，应当及时向对方通报需要延期履行、部分履行或者不能履行合同的理由，在取得有关证明后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_77494c24e603_29, and_assoc, apply_ite Option.isSome]
example : check_77494c24e603_29 true (fun _ => true) false 3 = some "允许延期履行、部分履行或者不履行，并可以根据情况部分或者全部免予承担违约责任" := rfl
example : check_77494c24e603_29 true (fun _ => false) false 3 = none := rfl
example : check_77494c24e603_29 true (fun _ => true) true 3 = none := rfl
example : check_77494c24e603_29 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十五条（节选）　归侨、侨眷全家出境定居，要求保留公房承租权的，自批准离境之日起1年内，房屋产权单位应予保留，双方订立协议，按规定交纳房租。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_81124c499603_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "归侨、侨眷全家出境定居，要求保留公房承租权的" && !excepted && true then some "自批准离境之日起1年内，房屋产权单位应予保留，双方订立协议，按规定交纳房租" else none
theorem rule_81124c499603_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_81124c499603_15 s c e stage).isSome = true ↔
    s = true ∧ c "归侨、侨眷全家出境定居，要求保留公房承租权的" = true ∧ e = false := by
  simp [check_81124c499603_15, and_assoc, apply_ite Option.isSome]
example : check_81124c499603_15 true (fun _ => true) false 0 = some "自批准离境之日起1年内，房屋产权单位应予保留，双方订立协议，按规定交纳房租" := rfl
example : check_81124c499603_15 true (fun _ => false) false 0 = none := rfl
example : check_81124c499603_15 true (fun _ => true) true 0 = none := rfl
example : check_81124c499603_15 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十六条（节选）　公安机关实施处罚时，必须出具行政处罚决定书，实施罚款必须使用财政部门统一印制的票据，罚款全额上交同级财政。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6d71afaefa2a_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公安机关实施处罚时" && !excepted && (stage == 2) then some "必须出具行政处罚决定书，实施罚款必须使用财政部门统一印制的票据，罚款全额上交同级财政" else none
theorem rule_6d71afaefa2a_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6d71afaefa2a_16 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关实施处罚时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_6d71afaefa2a_16, and_assoc, apply_ite Option.isSome]
example : check_6d71afaefa2a_16 true (fun _ => true) false 2 = some "必须出具行政处罚决定书，实施罚款必须使用财政部门统一印制的票据，罚款全额上交同级财政" := rfl
example : check_6d71afaefa2a_16 true (fun _ => false) false 2 = none := rfl
example : check_6d71afaefa2a_16 true (fun _ => true) true 2 = none := rfl
example : check_6d71afaefa2a_16 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十二条（节选）　无法除害处理的，责令停止调运、改变用途、控制使用或者就地销毁。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a57b32c2d1d4_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无法除害处理的" && !excepted && true then some "责令停止调运、改变用途、控制使用或者就地销毁" else none
theorem rule_a57b32c2d1d4_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a57b32c2d1d4_22 s c e stage).isSome = true ↔
    s = true ∧ c "无法除害处理的" = true ∧ e = false := by
  simp [check_a57b32c2d1d4_22, and_assoc, apply_ite Option.isSome]
example : check_a57b32c2d1d4_22 true (fun _ => true) false 0 = some "责令停止调运、改变用途、控制使用或者就地销毁" := rfl
example : check_a57b32c2d1d4_22 true (fun _ => false) false 0 = none := rfl
example : check_a57b32c2d1d4_22 true (fun _ => true) true 0 = none := rfl
example : check_a57b32c2d1d4_22 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十七条（节选）　施工结束后，建设单位应当及时回收或者销毁用毕的松木材料，不得随意弃置。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a57b32c2d1d4_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "施工结束后" && !excepted && (stage == 3) then some "建设单位应当及时回收或者销毁用毕的松木材料，不得随意弃置" else none
theorem rule_a57b32c2d1d4_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a57b32c2d1d4_27 s c e stage).isSome = true ↔
    s = true ∧ c "施工结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a57b32c2d1d4_27, and_assoc, apply_ite Option.isSome]
example : check_a57b32c2d1d4_27 true (fun _ => true) false 3 = some "建设单位应当及时回收或者销毁用毕的松木材料，不得随意弃置" := rfl
example : check_a57b32c2d1d4_27 true (fun _ => false) false 3 = none := rfl
example : check_a57b32c2d1d4_27 true (fun _ => true) true 3 = none := rfl
example : check_a57b32c2d1d4_27 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第四十四条（节选）　违反本条例规定，涉嫌犯罪的，依法移送有关机关处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9e757a629462_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，涉嫌犯罪的" && !excepted && true then some "依法移送有关机关处理" else none
theorem rule_9e757a629462_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9e757a629462_44 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，涉嫌犯罪的" = true ∧ e = false := by
  simp [check_9e757a629462_44, and_assoc, apply_ite Option.isSome]
example : check_9e757a629462_44 true (fun _ => true) false 0 = some "依法移送有关机关处理" := rfl
example : check_9e757a629462_44 true (fun _ => false) false 0 = none := rfl
example : check_9e757a629462_44 true (fun _ => true) true 0 = none := rfl
example : check_9e757a629462_44 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第十四条（节选）　对流通领域涉案物品，属于国家定价的，按国家定价计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a171c15d6162_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对流通领域涉案物品，属于国家定价的" && !excepted && true then some "按国家定价计算" else none
theorem rule_a171c15d6162_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a171c15d6162_14 s c e stage).isSome = true ↔
    s = true ∧ c "对流通领域涉案物品，属于国家定价的" = true ∧ e = false := by
  simp [check_a171c15d6162_14, and_assoc, apply_ite Option.isSome]
example : check_a171c15d6162_14 true (fun _ => true) false 0 = some "按国家定价计算" := rfl
example : check_a171c15d6162_14 true (fun _ => false) false 0 = none := rfl
example : check_a171c15d6162_14 true (fun _ => true) true 0 = none := rfl
example : check_a171c15d6162_14 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十条（节选）　报废、灭失的渔船，依照规定办理注销手续后，原渔船所有人近期内新造、购置渔船有困难的，经申请批准原核定的渔船主机功率指标可保留二年。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b4d8eff6f11_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "报废、灭失的渔船，依照规定办理注销手续后，原渔船所有人近期内新造、购置渔船有困难的" && !excepted && true then some "经申请批准原核定的渔船主机功率指标可保留二年" else none
theorem rule_4b4d8eff6f11_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b4d8eff6f11_20 s c e stage).isSome = true ↔
    s = true ∧ c "报废、灭失的渔船，依照规定办理注销手续后，原渔船所有人近期内新造、购置渔船有困难的" = true ∧ e = false := by
  simp [check_4b4d8eff6f11_20, and_assoc, apply_ite Option.isSome]
example : check_4b4d8eff6f11_20 true (fun _ => true) false 0 = some "经申请批准原核定的渔船主机功率指标可保留二年" := rfl
example : check_4b4d8eff6f11_20 true (fun _ => false) false 0 = none := rfl
example : check_4b4d8eff6f11_20 true (fun _ => true) true 0 = none := rfl
example : check_4b4d8eff6f11_20 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十五条（节选）　渔船在冬季作业时，应采取防冻防滑安全措施。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b4d8eff6f11_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "渔船在冬季作业时" && !excepted && (stage == 2) then some "应采取防冻防滑安全措施" else none
theorem rule_4b4d8eff6f11_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b4d8eff6f11_35 s c e stage).isSome = true ↔
    s = true ∧ c "渔船在冬季作业时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4b4d8eff6f11_35, and_assoc, apply_ite Option.isSome]
example : check_4b4d8eff6f11_35 true (fun _ => true) false 2 = some "应采取防冻防滑安全措施" := rfl
example : check_4b4d8eff6f11_35 true (fun _ => false) false 2 = none := rfl
example : check_4b4d8eff6f11_35 true (fun _ => true) true 2 = none := rfl
example : check_4b4d8eff6f11_35 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十条（节选）　渔政、渔港监督机构发现渔船的实际状况同证书所载不相符合时，应责成其重新检验和改正。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b4d8eff6f11_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "渔政、渔港监督机构发现渔船的实际状况同证书所载不相符合时" && !excepted && (stage == 2) then some "应责成其重新检验和改正" else none
theorem rule_4b4d8eff6f11_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b4d8eff6f11_40 s c e stage).isSome = true ↔
    s = true ∧ c "渔政、渔港监督机构发现渔船的实际状况同证书所载不相符合时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4b4d8eff6f11_40, and_assoc, apply_ite Option.isSome]
example : check_4b4d8eff6f11_40 true (fun _ => true) false 2 = some "应责成其重新检验和改正" := rfl
example : check_4b4d8eff6f11_40 true (fun _ => false) false 2 = none := rfl
example : check_4b4d8eff6f11_40 true (fun _ => true) true 2 = none := rfl
example : check_4b4d8eff6f11_40 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十四条（节选）　对整顿后再次违反规定的，责令关闭营业场所，并由有关主管部门撤销批准文件，吊销经营许可证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d7c453eee350_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对整顿后再次违反规定的" && !excepted && true then some "责令关闭营业场所，并由有关主管部门撤销批准文件，吊销经营许可证" else none
theorem rule_d7c453eee350_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d7c453eee350_44 s c e stage).isSome = true ↔
    s = true ∧ c "对整顿后再次违反规定的" = true ∧ e = false := by
  simp [check_d7c453eee350_44, and_assoc, apply_ite Option.isSome]
example : check_d7c453eee350_44 true (fun _ => true) false 0 = some "责令关闭营业场所，并由有关主管部门撤销批准文件，吊销经营许可证" := rfl
example : check_d7c453eee350_44 true (fun _ => false) false 0 = none := rfl
example : check_d7c453eee350_44 true (fun _ => true) true 0 = none := rfl
example : check_d7c453eee350_44 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第十七条（节选）　电梯所有权人委托电梯专业运营单位管理的，电梯运行维护费用的收取由电梯所有权人与电梯专业运营单位在委托合同中约定，用于电梯运行维护保养、检验、检测、保险和零部件损耗更换等日常管理以及电梯更新、改造费用支出。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5f1bc90fe6c_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "电梯所有权人委托电梯专业运营单位管理的" && !excepted && true then some "电梯运行维护费用的收取由电梯所有权人与电梯专业运营单位在委托合同中约定，用于电梯运行维护保养、检验、检测、保险和零部件损耗更换等日常管理以及电梯更新、改造费用支出" else none
theorem rule_e5f1bc90fe6c_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5f1bc90fe6c_17 s c e stage).isSome = true ↔
    s = true ∧ c "电梯所有权人委托电梯专业运营单位管理的" = true ∧ e = false := by
  simp [check_e5f1bc90fe6c_17, and_assoc, apply_ite Option.isSome]
example : check_e5f1bc90fe6c_17 true (fun _ => true) false 0 = some "电梯运行维护费用的收取由电梯所有权人与电梯专业运营单位在委托合同中约定，用于电梯运行维护保养、检验、检测、保险和零部件损耗更换等日常管理以及电梯更新、改造费用支出" := rfl
example : check_e5f1bc90fe6c_17 true (fun _ => false) false 0 = none := rfl
example : check_e5f1bc90fe6c_17 true (fun _ => true) true 0 = none := rfl
example : check_e5f1bc90fe6c_17 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第十四条（节选）　采集市场信用信息，涉及个人信息的，应当经信用主体同意，并告知信用主体采集内容、采集方式、信息用途以及信用主体所享有的权利和应当承担的义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3605e77d032a_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采集市场信用信息，涉及个人信息的" && !excepted && true then some "应当经信用主体同意，并告知信用主体采集内容、采集方式、信息用途以及信用主体所享有的权利和应当承担的义务" else none
theorem rule_3605e77d032a_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3605e77d032a_14 s c e stage).isSome = true ↔
    s = true ∧ c "采集市场信用信息，涉及个人信息的" = true ∧ e = false := by
  simp [check_3605e77d032a_14, and_assoc, apply_ite Option.isSome]
example : check_3605e77d032a_14 true (fun _ => true) false 0 = some "应当经信用主体同意，并告知信用主体采集内容、采集方式、信息用途以及信用主体所享有的权利和应当承担的义务" := rfl
example : check_3605e77d032a_14 true (fun _ => false) false 0 = none := rfl
example : check_3605e77d032a_14 true (fun _ => true) true 0 = none := rfl
example : check_3605e77d032a_14 false (fun _ => true) false 1 = none := rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十九条（节选）　县级以上的地方各级人民代表大会或者常务委员会在补选上一级人民代表大会代表时，代表候选人获得全体代表或者常务委员会组成人员过半数的赞成票，始得当选。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9fd599223f74_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上的地方各级人民代表大会或者常务委员会在补选上一级人民代表大会代表时" && !excepted && (stage == 2) then some "代表候选人获得全体代表或者常务委员会组成人员过半数的赞成票，始得当选" else none
theorem rule_9fd599223f74_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9fd599223f74_19 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上的地方各级人民代表大会或者常务委员会在补选上一级人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9fd599223f74_19, and_assoc, apply_ite Option.isSome]
example : check_9fd599223f74_19 true (fun _ => true) false 2 = some "代表候选人获得全体代表或者常务委员会组成人员过半数的赞成票，始得当选" := rfl
example : check_9fd599223f74_19 true (fun _ => false) false 2 = none := rfl
example : check_9fd599223f74_19 true (fun _ => true) true 2 = none := rfl
example : check_9fd599223f74_19 true (fun _ => true) false 0 = none := rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第五十条（节选）　出售已达到报废标准的机动车的，没收违法所得，处销售金额的等额罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f9cae2df8ec3_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "出售已达到报废标准的机动车的" && !excepted && true then some "没收违法所得，处销售金额的等额罚款" else none
theorem rule_f9cae2df8ec3_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f9cae2df8ec3_50 s c e stage).isSome = true ↔
    s = true ∧ c "出售已达到报废标准的机动车的" = true ∧ e = false := by
  simp [check_f9cae2df8ec3_50, and_assoc, apply_ite Option.isSome]
example : check_f9cae2df8ec3_50 true (fun _ => true) false 0 = some "没收违法所得，处销售金额的等额罚款" := rfl
example : check_f9cae2df8ec3_50 true (fun _ => false) false 0 = none := rfl
example : check_f9cae2df8ec3_50 true (fun _ => true) true 0 = none := rfl
example : check_f9cae2df8ec3_50 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
