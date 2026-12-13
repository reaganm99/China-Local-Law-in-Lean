import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十九条（节选）　当事人均有责任的,按责任大小承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_46af0c27b3cf_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人均有责任的" && !excepted && true then some "按责任大小承担" else none
theorem rule_46af0c27b3cf_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_46af0c27b3cf_19 s c e stage).isSome = true ↔
    s = true ∧ c "当事人均有责任的" = true ∧ e = false := by
  simp [check_46af0c27b3cf_19, and_assoc, apply_ite Option.isSome]
example : check_46af0c27b3cf_19 true (fun _ => true) false 0 = some "按责任大小承担" := rfl
example : check_46af0c27b3cf_19 true (fun _ => false) false 0 = none := rfl
example : check_46af0c27b3cf_19 true (fun _ => true) true 0 = none := rfl
example : check_46af0c27b3cf_19 false (fun _ => true) false 1 = none := rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十四条（节选）　个体工商户和私营企业派员出国(境)进行经贸、科技方面的考察或洽谈等活动的,可以按照有关规定办理出国手续,也可以邀请国(境)外人员来本市进行经贸、科技活动。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f5bed2c6b44f_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "个体工商户和私营企业派员出国(境)进行经贸、科技方面的考察或洽谈等活动的" && !excepted && true then some "可以按照有关规定办理出国手续,也可以邀请国(境)外人员来本市进行经贸、科技活动" else none
theorem rule_f5bed2c6b44f_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f5bed2c6b44f_14 s c e stage).isSome = true ↔
    s = true ∧ c "个体工商户和私营企业派员出国(境)进行经贸、科技方面的考察或洽谈等活动的" = true ∧ e = false := by
  simp [check_f5bed2c6b44f_14, and_assoc, apply_ite Option.isSome]
example : check_f5bed2c6b44f_14 true (fun _ => true) false 0 = some "可以按照有关规定办理出国手续,也可以邀请国(境)外人员来本市进行经贸、科技活动" := rfl
example : check_f5bed2c6b44f_14 true (fun _ => false) false 0 = none := rfl
example : check_f5bed2c6b44f_14 true (fun _ => true) true 0 = none := rfl
example : check_f5bed2c6b44f_14 false (fun _ => true) false 1 = none := rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十七条（节选）　侮辱、殴打个体工商户和私营企业的业主或负责人员以及干扰、破坏个体工商户和私营企业正常生产经营秩序的,由公安机关依照《中华人民共和国治安管理处罚法》给予处罚;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f5bed2c6b44f_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "侮辱、殴打个体工商户和私营企业的业主或负责人员以及干扰、破坏个体工商户和私营企业正常生产经营秩序的" && !excepted && true then some "由公安机关依照《中华人民共和国治安管理处罚法》给予处罚" else none
theorem rule_f5bed2c6b44f_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f5bed2c6b44f_27 s c e stage).isSome = true ↔
    s = true ∧ c "侮辱、殴打个体工商户和私营企业的业主或负责人员以及干扰、破坏个体工商户和私营企业正常生产经营秩序的" = true ∧ e = false := by
  simp [check_f5bed2c6b44f_27, and_assoc, apply_ite Option.isSome]
example : check_f5bed2c6b44f_27 true (fun _ => true) false 0 = some "由公安机关依照《中华人民共和国治安管理处罚法》给予处罚" := rfl
example : check_f5bed2c6b44f_27 true (fun _ => false) false 0 = none := rfl
example : check_f5bed2c6b44f_27 true (fun _ => true) true 0 = none := rfl
example : check_f5bed2c6b44f_27 false (fun _ => true) false 1 = none := rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第四十一条（节选）　公路路政管理人员玩忽职守、徇私舞弊、滥用职权的,由有关部门给予行政处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f40cfcc2e551_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公路路政管理人员玩忽职守、徇私舞弊、滥用职权的" && !excepted && true then some "由有关部门给予行政处分" else none
theorem rule_f40cfcc2e551_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f40cfcc2e551_41 s c e stage).isSome = true ↔
    s = true ∧ c "公路路政管理人员玩忽职守、徇私舞弊、滥用职权的" = true ∧ e = false := by
  simp [check_f40cfcc2e551_41, and_assoc, apply_ite Option.isSome]
example : check_f40cfcc2e551_41 true (fun _ => true) false 0 = some "由有关部门给予行政处分" := rfl
example : check_f40cfcc2e551_41 true (fun _ => false) false 0 = none := rfl
example : check_f40cfcc2e551_41 true (fun _ => true) true 0 = none := rfl
example : check_f40cfcc2e551_41 false (fun _ => true) false 1 = none := rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十九条（节选）　违反本条例规定,截留、挪用、平调、私分和以其他方式侵占农村集体资产的,由市、区(市)农业行政管理部门和乡级人民政府责令其返还或赔偿,并可由有关部门对直接责任人给予行政处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1673aa77b109_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定,截留、挪用、平调、私分和以其他方式侵占农村集体资产的" && !excepted && true then some "由市、区(市)农业行政管理部门和乡级人民政府责令其返还或赔偿,并可由有关部门对直接责任人给予行政处分" else none
theorem rule_1673aa77b109_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1673aa77b109_19 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定,截留、挪用、平调、私分和以其他方式侵占农村集体资产的" = true ∧ e = false := by
  simp [check_1673aa77b109_19, and_assoc, apply_ite Option.isSome]
example : check_1673aa77b109_19 true (fun _ => true) false 0 = some "由市、区(市)农业行政管理部门和乡级人民政府责令其返还或赔偿,并可由有关部门对直接责任人给予行政处分" := rfl
example : check_1673aa77b109_19 true (fun _ => false) false 0 = none := rfl
example : check_1673aa77b109_19 true (fun _ => true) true 0 = none := rfl
example : check_1673aa77b109_19 false (fun _ => true) false 1 = none := rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第二十条（节选）　拒不改正的,依法追究责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1673aa77b109_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "拒不改正的" && !excepted && true then some "依法追究责任" else none
theorem rule_1673aa77b109_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1673aa77b109_20 s c e stage).isSome = true ↔
    s = true ∧ c "拒不改正的" = true ∧ e = false := by
  simp [check_1673aa77b109_20, and_assoc, apply_ite Option.isSome]
example : check_1673aa77b109_20 true (fun _ => true) false 0 = some "依法追究责任" := rfl
example : check_1673aa77b109_20 true (fun _ => false) false 0 = none := rfl
example : check_1673aa77b109_20 true (fun _ => true) true 0 = none := rfl
example : check_1673aa77b109_20 false (fun _ => true) false 1 = none := rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十条（节选）　已被吊销营业执照或者无营业执照，有劳动用工行为的，人力资源和社会保障行政部门对该用人单位或者出资人实施劳动保障监察，并及时通报相关职责部门依法查处。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd76a97fb452_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已被吊销营业执照或者无营业执照，有劳动用工行为的" && !excepted && true then some "人力资源和社会保障行政部门对该用人单位或者出资人实施劳动保障监察，并及时通报相关职责部门依法查处" else none
theorem rule_fd76a97fb452_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd76a97fb452_40 s c e stage).isSome = true ↔
    s = true ∧ c "已被吊销营业执照或者无营业执照，有劳动用工行为的" = true ∧ e = false := by
  simp [check_fd76a97fb452_40, and_assoc, apply_ite Option.isSome]
example : check_fd76a97fb452_40 true (fun _ => true) false 0 = some "人力资源和社会保障行政部门对该用人单位或者出资人实施劳动保障监察，并及时通报相关职责部门依法查处" := rfl
example : check_fd76a97fb452_40 true (fun _ => false) false 0 = none := rfl
example : check_fd76a97fb452_40 true (fun _ => true) true 0 = none := rfl
example : check_fd76a97fb452_40 false (fun _ => true) false 1 = none := rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十二条（节选）　实行就地房屋补偿的被征收人、公有住宅房屋承租人因经济困难或者其他原因不能支付本条例第二十一条规定房款的，另行选择货币补偿或者异地房屋补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a5073362bb07_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "实行就地房屋补偿的被征收人、公有住宅房屋承租人因经济困难或者其他原因不能支付本条例第二十一条规定房款的" && !excepted && true then some "另行选择货币补偿或者异地房屋补偿" else none
theorem rule_a5073362bb07_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a5073362bb07_22 s c e stage).isSome = true ↔
    s = true ∧ c "实行就地房屋补偿的被征收人、公有住宅房屋承租人因经济困难或者其他原因不能支付本条例第二十一条规定房款的" = true ∧ e = false := by
  simp [check_a5073362bb07_22, and_assoc, apply_ite Option.isSome]
example : check_a5073362bb07_22 true (fun _ => true) false 0 = some "另行选择货币补偿或者异地房屋补偿" := rfl
example : check_a5073362bb07_22 true (fun _ => false) false 0 = none := rfl
example : check_a5073362bb07_22 true (fun _ => true) true 0 = none := rfl
example : check_a5073362bb07_22 false (fun _ => true) false 1 = none := rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十四条（节选）　供水企业工作人员因抄表、检测、设施维护需要进入用户住所时,应当向用户出示有效工作证件,并说明目的、所需时间等情况,用户应当予以配合。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b925ffb6665_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "供水企业工作人员因抄表、检测、设施维护需要进入用户住所时" && !excepted && (stage == 2) then some "应当向用户出示有效工作证件,并说明目的、所需时间等情况,用户应当予以配合" else none
theorem rule_4b925ffb6665_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b925ffb6665_34 s c e stage).isSome = true ↔
    s = true ∧ c "供水企业工作人员因抄表、检测、设施维护需要进入用户住所时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4b925ffb6665_34, and_assoc, apply_ite Option.isSome]
example : check_4b925ffb6665_34 true (fun _ => true) false 2 = some "应当向用户出示有效工作证件,并说明目的、所需时间等情况,用户应当予以配合" := rfl
example : check_4b925ffb6665_34 true (fun _ => false) false 2 = none := rfl
example : check_4b925ffb6665_34 true (fun _ => true) true 2 = none := rfl
example : check_4b925ffb6665_34 true (fun _ => true) false 0 = none := rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十六条（节选）　利用站牌、候车亭、营运车辆等发布广告信息的,应当符合广告管理法律、法规规定,并不得覆盖站牌标识和车辆营运标识,不得妨碍乘客观察进站车辆视线和车辆行驶安全视线。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aad1d9883f2f_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用站牌、候车亭、营运车辆等发布广告信息的" && !excepted && true then some "应当符合广告管理法律、法规规定,并不得覆盖站牌标识和车辆营运标识,不得妨碍乘客观察进站车辆视线和车辆行驶安全视线" else none
theorem rule_aad1d9883f2f_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aad1d9883f2f_36 s c e stage).isSome = true ↔
    s = true ∧ c "利用站牌、候车亭、营运车辆等发布广告信息的" = true ∧ e = false := by
  simp [check_aad1d9883f2f_36, and_assoc, apply_ite Option.isSome]
example : check_aad1d9883f2f_36 true (fun _ => true) false 0 = some "应当符合广告管理法律、法规规定,并不得覆盖站牌标识和车辆营运标识,不得妨碍乘客观察进站车辆视线和车辆行驶安全视线" := rfl
example : check_aad1d9883f2f_36 true (fun _ => false) false 0 = none := rfl
example : check_aad1d9883f2f_36 true (fun _ => true) true 0 = none := rfl
example : check_aad1d9883f2f_36 false (fun _ => true) false 1 = none := rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十六条（节选）　房管机关和房产出租单位的工作人员，执行本暂行办法有弄虚作假、徇私舞弊、敲诈勒索、违法乱纪行为的，要依法从严处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b8f453a6c21_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房管机关和房产出租单位的工作人员，执行本暂行办法有弄虚作假、徇私舞弊、敲诈勒索、违法乱纪行为的" && !excepted && true then some "要依法从严处理" else none
theorem rule_4b8f453a6c21_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b8f453a6c21_36 s c e stage).isSome = true ↔
    s = true ∧ c "房管机关和房产出租单位的工作人员，执行本暂行办法有弄虚作假、徇私舞弊、敲诈勒索、违法乱纪行为的" = true ∧ e = false := by
  simp [check_4b8f453a6c21_36, and_assoc, apply_ite Option.isSome]
example : check_4b8f453a6c21_36 true (fun _ => true) false 0 = some "要依法从严处理" := rfl
example : check_4b8f453a6c21_36 true (fun _ => false) false 0 = none := rfl
example : check_4b8f453a6c21_36 true (fun _ => true) true 0 = none := rfl
example : check_4b8f453a6c21_36 false (fun _ => true) false 1 = none := rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十七条（节选）　其他具有保护价值的街区、镇、村、建筑物、构筑物等人文风貌，经过规定程序列入城市风貌保护名录后，参照历史城区、历史文化街区、历史建筑进行保护，具体保护措施按照专项规划、控制性详细规划的规定执行。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f8e0212388ad_47 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "其他具有保护价值的街区、镇、村、建筑物、构筑物等人文风貌，经过规定程序列入城市风貌保护名录后" && !excepted && (stage == 3) then some "参照历史城区、历史文化街区、历史建筑进行保护，具体保护措施按照专项规划、控制性详细规划的规定执行" else none
theorem rule_f8e0212388ad_47 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f8e0212388ad_47 s c e stage).isSome = true ↔
    s = true ∧ c "其他具有保护价值的街区、镇、村、建筑物、构筑物等人文风貌，经过规定程序列入城市风貌保护名录后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f8e0212388ad_47, and_assoc, apply_ite Option.isSome]
example : check_f8e0212388ad_47 true (fun _ => true) false 3 = some "参照历史城区、历史文化街区、历史建筑进行保护，具体保护措施按照专项规划、控制性详细规划的规定执行" := rfl
example : check_f8e0212388ad_47 true (fun _ => false) false 3 = none := rfl
example : check_f8e0212388ad_47 true (fun _ => true) true 3 = none := rfl
example : check_f8e0212388ad_47 true (fun _ => true) false 0 = none := rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五十一条（节选）　审计机关核查发现社会中介机构出具的相关审计报告存在违反法律法规或者执业准则等情况的，移送有关主管部门依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f4da8b1917eb_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "审计机关核查发现社会中介机构出具的相关审计报告存在违反法律法规或者执业准则等情况的" && !excepted && true then some "移送有关主管部门依法处理" else none
theorem rule_f4da8b1917eb_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f4da8b1917eb_51 s c e stage).isSome = true ↔
    s = true ∧ c "审计机关核查发现社会中介机构出具的相关审计报告存在违反法律法规或者执业准则等情况的" = true ∧ e = false := by
  simp [check_f4da8b1917eb_51, and_assoc, apply_ite Option.isSome]
example : check_f4da8b1917eb_51 true (fun _ => true) false 0 = some "移送有关主管部门依法处理" := rfl
example : check_f4da8b1917eb_51 true (fun _ => false) false 0 = none := rfl
example : check_f4da8b1917eb_51 true (fun _ => true) true 0 = none := rfl
example : check_f4da8b1917eb_51 false (fun _ => true) false 1 = none := rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十九条（节选）　志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生争议的,可以协商解决,也可以依法向人民法院提起诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7c01f934b1eb_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生争议的" && !excepted && true then some "可以协商解决,也可以依法向人民法院提起诉讼" else none
theorem rule_7c01f934b1eb_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7c01f934b1eb_29 s c e stage).isSome = true ↔
    s = true ∧ c "志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生争议的" = true ∧ e = false := by
  simp [check_7c01f934b1eb_29, and_assoc, apply_ite Option.isSome]
example : check_7c01f934b1eb_29 true (fun _ => true) false 0 = some "可以协商解决,也可以依法向人民法院提起诉讼" := rfl
example : check_7c01f934b1eb_29 true (fun _ => false) false 0 = none := rfl
example : check_7c01f934b1eb_29 true (fun _ => true) true 0 = none := rfl
example : check_7c01f934b1eb_29 false (fun _ => true) false 1 = none := rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第三十一条（节选）　对侵占、私分、挪用志愿服务财产和经费的,依照相关法律、法规的规定追究相关人员的责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7c01f934b1eb_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对侵占、私分、挪用志愿服务财产和经费的" && !excepted && true then some "依照相关法律、法规的规定追究相关人员的责任" else none
theorem rule_7c01f934b1eb_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7c01f934b1eb_31 s c e stage).isSome = true ↔
    s = true ∧ c "对侵占、私分、挪用志愿服务财产和经费的" = true ∧ e = false := by
  simp [check_7c01f934b1eb_31, and_assoc, apply_ite Option.isSome]
example : check_7c01f934b1eb_31 true (fun _ => true) false 0 = some "依照相关法律、法规的规定追究相关人员的责任" := rfl
example : check_7c01f934b1eb_31 true (fun _ => false) false 0 = none := rfl
example : check_7c01f934b1eb_31 true (fun _ => true) true 0 = none := rfl
example : check_7c01f934b1eb_31 false (fun _ => true) false 1 = none := rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第七条（节选）　单位根据需要在本单位非禁止吸烟场所划定吸烟区的，吸烟区应当远离人员密集区域和行人必经的主要通道，并应当设置明显的指引标识以及吸烟有害健康的警示。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21266bedeb7d_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "单位根据需要在本单位非禁止吸烟场所划定吸烟区的" && !excepted && true then some "吸烟区应当远离人员密集区域和行人必经的主要通道，并应当设置明显的指引标识以及吸烟有害健康的警示" else none
theorem rule_21266bedeb7d_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21266bedeb7d_7 s c e stage).isSome = true ↔
    s = true ∧ c "单位根据需要在本单位非禁止吸烟场所划定吸烟区的" = true ∧ e = false := by
  simp [check_21266bedeb7d_7, and_assoc, apply_ite Option.isSome]
example : check_21266bedeb7d_7 true (fun _ => true) false 0 = some "吸烟区应当远离人员密集区域和行人必经的主要通道，并应当设置明显的指引标识以及吸烟有害健康的警示" := rfl
example : check_21266bedeb7d_7 true (fun _ => false) false 0 = none := rfl
example : check_21266bedeb7d_7 true (fun _ => true) true 0 = none := rfl
example : check_21266bedeb7d_7 false (fun _ => true) false 1 = none := rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十四条（节选）　非国有企业、事业单位和其他组织转为国有单位的,其档案归国家所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_51c366a4ef51_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非国有企业、事业单位和其他组织转为国有单位的" && !excepted && true then some "其档案归国家所有" else none
theorem rule_51c366a4ef51_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_51c366a4ef51_24 s c e stage).isSome = true ↔
    s = true ∧ c "非国有企业、事业单位和其他组织转为国有单位的" = true ∧ e = false := by
  simp [check_51c366a4ef51_24, and_assoc, apply_ite Option.isSome]
example : check_51c366a4ef51_24 true (fun _ => true) false 0 = some "其档案归国家所有" := rfl
example : check_51c366a4ef51_24 true (fun _ => false) false 0 = none := rfl
example : check_51c366a4ef51_24 true (fun _ => true) true 0 = none := rfl
example : check_51c366a4ef51_24 false (fun _ => true) false 1 = none := rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十六条（节选）　产权变动的单位,在资产清理结束前,应当保管好原单位的全部档案资料及其目录,不得分散、丢失,并在资产清理结束时按规定做好档案移交工作。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_51c366a4ef51_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "产权变动的单位,在资产清理结束前" && !excepted && (stage == 1) then some "应当保管好原单位的全部档案资料及其目录,不得分散、丢失,并在资产清理结束时按规定做好档案移交工作" else none
theorem rule_51c366a4ef51_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_51c366a4ef51_26 s c e stage).isSome = true ↔
    s = true ∧ c "产权变动的单位,在资产清理结束前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_51c366a4ef51_26, and_assoc, apply_ite Option.isSome]
example : check_51c366a4ef51_26 true (fun _ => true) false 1 = some "应当保管好原单位的全部档案资料及其目录,不得分散、丢失,并在资产清理结束时按规定做好档案移交工作" := rfl
example : check_51c366a4ef51_26 true (fun _ => false) false 1 = none := rfl
example : check_51c366a4ef51_26 true (fun _ => true) true 1 = none := rfl
example : check_51c366a4ef51_26 true (fun _ => true) false 0 = none := rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十八条（节选）　利用档案时,任何人不得圈划、涂改、描摹、伪造、丢失及损毁,不得擅自复制。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_51c366a4ef51_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "利用档案时" && !excepted && (stage == 2) then some "任何人不得圈划、涂改、描摹、伪造、丢失及损毁,不得擅自复制" else none
theorem rule_51c366a4ef51_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_51c366a4ef51_38 s c e stage).isSome = true ↔
    s = true ∧ c "利用档案时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_51c366a4ef51_38, and_assoc, apply_ite Option.isSome]
example : check_51c366a4ef51_38 true (fun _ => true) false 2 = some "任何人不得圈划、涂改、描摹、伪造、丢失及损毁,不得擅自复制" := rfl
example : check_51c366a4ef51_38 true (fun _ => false) false 2 = none := rfl
example : check_51c366a4ef51_38 true (fun _ => true) true 2 = none := rfl
example : check_51c366a4ef51_38 true (fun _ => true) false 0 = none := rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第四十五条（节选）　对违反本条例以及拒绝、阻碍档案行政管理人员依法执行职务,依照《中华人民共和国治安管理处罚法》的规定应予以治安处罚的,由公安机关依法处罚;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_51c366a4ef51_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对违反本条例以及拒绝、阻碍档案行政管理人员依法执行职务,依照《中华人民共和国治安管理处罚法》的规定应予以治安处罚的" && !excepted && true then some "由公安机关依法处罚" else none
theorem rule_51c366a4ef51_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_51c366a4ef51_45 s c e stage).isSome = true ↔
    s = true ∧ c "对违反本条例以及拒绝、阻碍档案行政管理人员依法执行职务,依照《中华人民共和国治安管理处罚法》的规定应予以治安处罚的" = true ∧ e = false := by
  simp [check_51c366a4ef51_45, and_assoc, apply_ite Option.isSome]
example : check_51c366a4ef51_45 true (fun _ => true) false 0 = some "由公安机关依法处罚" := rfl
example : check_51c366a4ef51_45 true (fun _ => false) false 0 = none := rfl
example : check_51c366a4ef51_45 true (fun _ => true) true 0 = none := rfl
example : check_51c366a4ef51_45 false (fun _ => true) false 1 = none := rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十一条（节选）　民用建筑项目使用列入国家可再生能源产业发展指导目录中的技术和产品的，依法享受税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f571ba7bf12b_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民用建筑项目使用列入国家可再生能源产业发展指导目录中的技术和产品的" && !excepted && true then some "依法享受税收优惠" else none
theorem rule_f571ba7bf12b_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f571ba7bf12b_31 s c e stage).isSome = true ↔
    s = true ∧ c "民用建筑项目使用列入国家可再生能源产业发展指导目录中的技术和产品的" = true ∧ e = false := by
  simp [check_f571ba7bf12b_31, and_assoc, apply_ite Option.isSome]
example : check_f571ba7bf12b_31 true (fun _ => true) false 0 = some "依法享受税收优惠" := rfl
example : check_f571ba7bf12b_31 true (fun _ => false) false 0 = none := rfl
example : check_f571ba7bf12b_31 true (fun _ => true) true 0 = none := rfl
example : check_f571ba7bf12b_31 false (fun _ => true) false 1 = none := rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十二条（节选）　违反本条例第十三条第一款规定,非法转让、出借养殖证的,由渔业行政主管部门责令改正,并没收违法所得;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0072a0012f50_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第十三条第一款规定,非法转让、出借养殖证的" && !excepted && true then some "由渔业行政主管部门责令改正,并没收违法所得" else none
theorem rule_0072a0012f50_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0072a0012f50_42 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第十三条第一款规定,非法转让、出借养殖证的" = true ∧ e = false := by
  simp [check_0072a0012f50_42, and_assoc, apply_ite Option.isSome]
example : check_0072a0012f50_42 true (fun _ => true) false 0 = some "由渔业行政主管部门责令改正,并没收违法所得" := rfl
example : check_0072a0012f50_42 true (fun _ => false) false 0 = none := rfl
example : check_0072a0012f50_42 true (fun _ => true) true 0 = none := rfl
example : check_0072a0012f50_42 false (fun _ => true) false 1 = none := rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十五条（节选）　对拒绝、妨碍渔业行政执法人员依法执行职务,依照《中华人民共和国治安管理处罚法》应当予以处罚的,由公安机关依法处罚;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0072a0012f50_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对拒绝、妨碍渔业行政执法人员依法执行职务,依照《中华人民共和国治安管理处罚法》应当予以处罚的" && !excepted && true then some "由公安机关依法处罚" else none
theorem rule_0072a0012f50_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0072a0012f50_45 s c e stage).isSome = true ↔
    s = true ∧ c "对拒绝、妨碍渔业行政执法人员依法执行职务,依照《中华人民共和国治安管理处罚法》应当予以处罚的" = true ∧ e = false := by
  simp [check_0072a0012f50_45, and_assoc, apply_ite Option.isSome]
example : check_0072a0012f50_45 true (fun _ => true) false 0 = some "由公安机关依法处罚" := rfl
example : check_0072a0012f50_45 true (fun _ => false) false 0 = none := rfl
example : check_0072a0012f50_45 true (fun _ => true) true 0 = none := rfl
example : check_0072a0012f50_45 false (fun _ => true) false 1 = none := rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第七十条（节选）　对探索性强、研究风险高的科技项目，原始科研记录等证明科学技术人员已经履行勤勉尽责义务仍不能完成的，不影响其继续申请利用财政性资金设立的科技项目。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ab0717cf7995_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对探索性强、研究风险高的科技项目，原始科研记录等证明科学技术人员已经履行勤勉尽责义务仍不能完成的" && !excepted && true then some "不影响其继续申请利用财政性资金设立的科技项目" else none
theorem rule_ab0717cf7995_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ab0717cf7995_70 s c e stage).isSome = true ↔
    s = true ∧ c "对探索性强、研究风险高的科技项目，原始科研记录等证明科学技术人员已经履行勤勉尽责义务仍不能完成的" = true ∧ e = false := by
  simp [check_ab0717cf7995_70, and_assoc, apply_ite Option.isSome]
example : check_ab0717cf7995_70 true (fun _ => true) false 0 = some "不影响其继续申请利用财政性资金设立的科技项目" := rfl
example : check_ab0717cf7995_70 true (fun _ => false) false 0 = none := rfl
example : check_ab0717cf7995_70 true (fun _ => true) true 0 = none := rfl
example : check_ab0717cf7995_70 false (fun _ => true) false 1 = none := rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第七条（节选）　公民见义勇为应当给予表彰和奖励的，有关单位、街道办事处或乡镇人民政府应当搜集、整理其见义勇为事迹，经区(市)社会治安综合治理工作机构审查核实后，报本级人民政府批准，由区(市)人民政府或有关部门给予表彰和奖励；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e96743a807c9_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公民见义勇为应当给予表彰和奖励的，有关单位、街道办事处或乡镇人民政府应当搜集、整理其见义勇为事迹，经区(市)社会治安综合治理工作机构审查核实后" && !excepted && (stage == 3) then some "报本级人民政府批准，由区(市)人民政府或有关部门给予表彰和奖励" else none
theorem rule_e96743a807c9_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e96743a807c9_7 s c e stage).isSome = true ↔
    s = true ∧ c "公民见义勇为应当给予表彰和奖励的，有关单位、街道办事处或乡镇人民政府应当搜集、整理其见义勇为事迹，经区(市)社会治安综合治理工作机构审查核实后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e96743a807c9_7, and_assoc, apply_ite Option.isSome]
example : check_e96743a807c9_7 true (fun _ => true) false 3 = some "报本级人民政府批准，由区(市)人民政府或有关部门给予表彰和奖励" := rfl
example : check_e96743a807c9_7 true (fun _ => false) false 3 = none := rfl
example : check_e96743a807c9_7 true (fun _ => true) true 3 = none := rfl
example : check_e96743a807c9_7 true (fun _ => true) false 0 = none := rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十六条（节选）　对经劝阻无效、强行进站或者滞留现场扰乱秩序的，报告公安机关依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b80a31a8a63a_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对经劝阻无效、强行进站或者滞留现场扰乱秩序的" && !excepted && true then some "报告公安机关依法处理" else none
theorem rule_b80a31a8a63a_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b80a31a8a63a_26 s c e stage).isSome = true ↔
    s = true ∧ c "对经劝阻无效、强行进站或者滞留现场扰乱秩序的" = true ∧ e = false := by
  simp [check_b80a31a8a63a_26, and_assoc, apply_ite Option.isSome]
example : check_b80a31a8a63a_26 true (fun _ => true) false 0 = some "报告公安机关依法处理" := rfl
example : check_b80a31a8a63a_26 true (fun _ => false) false 0 = none := rfl
example : check_b80a31a8a63a_26 true (fun _ => true) true 0 = none := rfl
example : check_b80a31a8a63a_26 false (fun _ => true) false 1 = none := rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第七条（节选）　每届市人民代表大会第一次会议召开时，各代表团推举二至三名市人民代表大会代表作为本届预算审查监督联络员，在代表大会会议期间，协助本代表团开展预算审查工作；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b6efe121ab1a_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "每届市人民代表大会第一次会议召开时，各代表团推举二至三名市人民代表大会代表作为本届预算审查监督联络员，在代表大会会议期间" && !excepted && (stage == 2) then some "协助本代表团开展预算审查工作" else none
theorem rule_b6efe121ab1a_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b6efe121ab1a_7 s c e stage).isSome = true ↔
    s = true ∧ c "每届市人民代表大会第一次会议召开时，各代表团推举二至三名市人民代表大会代表作为本届预算审查监督联络员，在代表大会会议期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b6efe121ab1a_7, and_assoc, apply_ite Option.isSome]
example : check_b6efe121ab1a_7 true (fun _ => true) false 2 = some "协助本代表团开展预算审查工作" := rfl
example : check_b6efe121ab1a_7 true (fun _ => false) false 2 = none := rfl
example : check_b6efe121ab1a_7 true (fun _ => true) true 2 = none := rfl
example : check_b6efe121ab1a_7 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
