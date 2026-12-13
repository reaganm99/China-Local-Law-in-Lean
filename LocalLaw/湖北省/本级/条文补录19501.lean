import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十五条（节选）　自有资金形成的科技资源面向社会提供服务的，管委会按照规定给予奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_db4bbb9103b7_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自有资金形成的科技资源面向社会提供服务的" && !excepted && true then some "管委会按照规定给予奖励" else none
theorem rule_db4bbb9103b7_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_db4bbb9103b7_25 s c e stage).isSome = true ↔
    s = true ∧ c "自有资金形成的科技资源面向社会提供服务的" = true ∧ e = false := by
  simp [check_db4bbb9103b7_25, and_assoc, apply_ite Option.isSome]
example : check_db4bbb9103b7_25 true (fun _ => true) false 0 = some "管委会按照规定给予奖励" := rfl
example : check_db4bbb9103b7_25 true (fun _ => false) false 0 = none := rfl
example : check_db4bbb9103b7_25 true (fun _ => true) true 0 = none := rfl
example : check_db4bbb9103b7_25 false (fun _ => true) false 1 = none := rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十条（节选）　对报请批准的地方性法规、自治条例和单行条例，根据本条例第五十六条的规定，经常务委员会会议审议后，认为存在抵触或者违背情形的，经主任会议同意，不交付本次常务委员会会议表决，可以由有关专门委员会、常务委员会工作机构提出修改意见，由报请批准机关作相应修改后，再次报请常务委员会审议批准。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_52bf21deac90_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对报请批准的地方性法规、自治条例和单行条例，根据本条例第五十六条的规定，经常务委员会会议审议后，认为存在抵触或者违背情形的，经主任会议同意，不交付本次常务委员会会议表决，可以由有关专门委员会、常务委员会工作机构提出修改意见，由报请批准机关作相应修改后" && !excepted && (stage == 3) then some "再次报请常务委员会审议批准" else none
theorem rule_52bf21deac90_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_52bf21deac90_60 s c e stage).isSome = true ↔
    s = true ∧ c "对报请批准的地方性法规、自治条例和单行条例，根据本条例第五十六条的规定，经常务委员会会议审议后，认为存在抵触或者违背情形的，经主任会议同意，不交付本次常务委员会会议表决，可以由有关专门委员会、常务委员会工作机构提出修改意见，由报请批准机关作相应修改后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_52bf21deac90_60, and_assoc, apply_ite Option.isSome]
example : check_52bf21deac90_60 true (fun _ => true) false 3 = some "再次报请常务委员会审议批准" := rfl
example : check_52bf21deac90_60 true (fun _ => false) false 3 = none := rfl
example : check_52bf21deac90_60 true (fun _ => true) true 3 = none := rfl
example : check_52bf21deac90_60 true (fun _ => true) false 0 = none := rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第九条（节选）　常委会有关办事机构一般应当在常委会举行会议的十日前，将会议日期、建议会议讨论的主要事项通知常委会组成人员和列席会议的人员。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_38997af1f283_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常委会有关办事机构一般应当在常委会举行会议的十日前" && !excepted && (stage == 1) then some "将会议日期、建议会议讨论的主要事项通知常委会组成人员和列席会议的人员" else none
theorem rule_38997af1f283_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_38997af1f283_9 s c e stage).isSome = true ↔
    s = true ∧ c "常委会有关办事机构一般应当在常委会举行会议的十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_38997af1f283_9, and_assoc, apply_ite Option.isSome]
example : check_38997af1f283_9 true (fun _ => true) false 1 = some "将会议日期、建议会议讨论的主要事项通知常委会组成人员和列席会议的人员" := rfl
example : check_38997af1f283_9 true (fun _ => false) false 1 = none := rfl
example : check_38997af1f283_9 true (fun _ => true) true 1 = none := rfl
example : check_38997af1f283_9 true (fun _ => true) false 0 = none := rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十二条（节选）　国有独资企业、国有独资公司、国有资本控股公司的重大事项，根据法律、法规和本级人民政府规定应当报经本级人民政府批准的，履行出资人职责的机构在作出决定或者向其委派参加国有资本控股公司股东会会议、股东大会会议的股东代表作出指示前，应当依照法定程序报请本级人民政府批准。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1607f82761db_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国有独资企业、国有独资公司、国有资本控股公司的重大事项，根据法律、法规和本级人民政府规定应当报经本级人民政府批准的，履行出资人职责的机构在作出决定或者向其委派参加国有资本控股公司股东会会议、股东大会会议的股东代表作出指示前" && !excepted && (stage == 1) then some "应当依照法定程序报请本级人民政府批准" else none
theorem rule_1607f82761db_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1607f82761db_32 s c e stage).isSome = true ↔
    s = true ∧ c "国有独资企业、国有独资公司、国有资本控股公司的重大事项，根据法律、法规和本级人民政府规定应当报经本级人民政府批准的，履行出资人职责的机构在作出决定或者向其委派参加国有资本控股公司股东会会议、股东大会会议的股东代表作出指示前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_1607f82761db_32, and_assoc, apply_ite Option.isSome]
example : check_1607f82761db_32 true (fun _ => true) false 1 = some "应当依照法定程序报请本级人民政府批准" := rfl
example : check_1607f82761db_32 true (fun _ => false) false 1 = none := rfl
example : check_1607f82761db_32 true (fun _ => true) true 1 = none := rfl
example : check_1607f82761db_32 true (fun _ => true) false 0 = none := rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十二条（节选）　企业违反本条例有关规定的，企业工会提出意见后，企业不予纠正的，上级工会可以就涉及职工切身利益的重要事项向企业提出书面监督意见，情节严重的，予以通报，并由县级以上人民政府及其有关部门责令改正，依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a5e0560f81e7_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业违反本条例有关规定的，企业工会提出意见后，企业不予纠正的，上级工会可以就涉及职工切身利益的重要事项向企业提出书面监督意见，情节严重的" && !excepted && true then some "予以通报，并由县级以上人民政府及其有关部门责令改正，依法处理" else none
theorem rule_a5e0560f81e7_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a5e0560f81e7_42 s c e stage).isSome = true ↔
    s = true ∧ c "企业违反本条例有关规定的，企业工会提出意见后，企业不予纠正的，上级工会可以就涉及职工切身利益的重要事项向企业提出书面监督意见，情节严重的" = true ∧ e = false := by
  simp [check_a5e0560f81e7_42, and_assoc, apply_ite Option.isSome]
example : check_a5e0560f81e7_42 true (fun _ => true) false 0 = some "予以通报，并由县级以上人民政府及其有关部门责令改正，依法处理" := rfl
example : check_a5e0560f81e7_42 true (fun _ => false) false 0 = none := rfl
example : check_a5e0560f81e7_42 true (fun _ => true) true 0 = none := rfl
example : check_a5e0560f81e7_42 false (fun _ => true) false 1 = none := rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第十八条（节选）　农民和农业生产经营组织从事农业机械生产作业的，享受国家规定的燃油补贴和农用电价。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8b7b746f2e6a_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农民和农业生产经营组织从事农业机械生产作业的" && !excepted && true then some "享受国家规定的燃油补贴和农用电价" else none
theorem rule_8b7b746f2e6a_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8b7b746f2e6a_18 s c e stage).isSome = true ↔
    s = true ∧ c "农民和农业生产经营组织从事农业机械生产作业的" = true ∧ e = false := by
  simp [check_8b7b746f2e6a_18, and_assoc, apply_ite Option.isSome]
example : check_8b7b746f2e6a_18 true (fun _ => true) false 0 = some "享受国家规定的燃油补贴和农用电价" := rfl
example : check_8b7b746f2e6a_18 true (fun _ => false) false 0 = none := rfl
example : check_8b7b746f2e6a_18 true (fun _ => true) true 0 = none := rfl
example : check_8b7b746f2e6a_18 false (fun _ => true) false 1 = none := rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十五条（节选）　违反本条例规定，损坏、污染村道或者影响村道安全畅通的，或者损毁、擅自移动、涂改村道标志、擅自设置其他标志的，责令停止违法行为，限期改正。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d1ff492bedb4_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，损坏、污染村道或者影响村道安全畅通的，或者损毁、擅自移动、涂改村道标志、擅自设置其他标志的" && !excepted && true then some "责令停止违法行为，限期改正" else none
theorem rule_d1ff492bedb4_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d1ff492bedb4_35 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，损坏、污染村道或者影响村道安全畅通的，或者损毁、擅自移动、涂改村道标志、擅自设置其他标志的" = true ∧ e = false := by
  simp [check_d1ff492bedb4_35, and_assoc, apply_ite Option.isSome]
example : check_d1ff492bedb4_35 true (fun _ => true) false 0 = some "责令停止违法行为，限期改正" := rfl
example : check_d1ff492bedb4_35 true (fun _ => false) false 0 = none := rfl
example : check_d1ff492bedb4_35 true (fun _ => true) true 0 = none := rfl
example : check_d1ff492bedb4_35 false (fun _ => true) false 1 = none := rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十五条（节选）　以招标、拍卖方式承包的，承包价格通过公开竞标、竞价确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5f82e110aae9_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "以招标、拍卖方式承包的" && !excepted && true then some "承包价格通过公开竞标、竞价确定" else none
theorem rule_5f82e110aae9_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5f82e110aae9_15 s c e stage).isSome = true ↔
    s = true ∧ c "以招标、拍卖方式承包的" = true ∧ e = false := by
  simp [check_5f82e110aae9_15, and_assoc, apply_ite Option.isSome]
example : check_5f82e110aae9_15 true (fun _ => true) false 0 = some "承包价格通过公开竞标、竞价确定" := rfl
example : check_5f82e110aae9_15 true (fun _ => false) false 0 = none := rfl
example : check_5f82e110aae9_15 true (fun _ => true) true 0 = none := rfl
example : check_5f82e110aae9_15 false (fun _ => true) false 1 = none := rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十四条（节选）　协商不成的，按照土地承包仲裁委员会的仲裁裁决或者人民法院的判决及有关协议处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5f82e110aae9_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "协商不成的" && !excepted && true then some "按照土地承包仲裁委员会的仲裁裁决或者人民法院的判决及有关协议处理" else none
theorem rule_5f82e110aae9_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5f82e110aae9_24 s c e stage).isSome = true ↔
    s = true ∧ c "协商不成的" = true ∧ e = false := by
  simp [check_5f82e110aae9_24, and_assoc, apply_ite Option.isSome]
example : check_5f82e110aae9_24 true (fun _ => true) false 0 = some "按照土地承包仲裁委员会的仲裁裁决或者人民法院的判决及有关协议处理" := rfl
example : check_5f82e110aae9_24 true (fun _ => false) false 0 = none := rfl
example : check_5f82e110aae9_24 true (fun _ => true) true 0 = none := rfl
example : check_5f82e110aae9_24 false (fun _ => true) false 1 = none := rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十二条（节选）　华侨在境外设立的企业、其他经济组织在本省投资的，适用市场准入负面清单管理模式。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e4b29cf23f13_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "华侨在境外设立的企业、其他经济组织在本省投资的" && !excepted && true then some "适用市场准入负面清单管理模式" else none
theorem rule_e4b29cf23f13_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e4b29cf23f13_22 s c e stage).isSome = true ↔
    s = true ∧ c "华侨在境外设立的企业、其他经济组织在本省投资的" = true ∧ e = false := by
  simp [check_e4b29cf23f13_22, and_assoc, apply_ite Option.isSome]
example : check_e4b29cf23f13_22 true (fun _ => true) false 0 = some "适用市场准入负面清单管理模式" := rfl
example : check_e4b29cf23f13_22 true (fun _ => false) false 0 = none := rfl
example : check_e4b29cf23f13_22 true (fun _ => true) true 0 = none := rfl
example : check_e4b29cf23f13_22 false (fun _ => true) false 1 = none := rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十条（节选）　每次选举前，对上次选民登记以后新满十八周岁的、被剥夺政治权利期满后恢复政治权利的选民，予以登记。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1baae04b3e56_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "每次选举前" && !excepted && (stage == 1) then some "对上次选民登记以后新满十八周岁的、被剥夺政治权利期满后恢复政治权利的选民，予以登记" else none
theorem rule_1baae04b3e56_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1baae04b3e56_20 s c e stage).isSome = true ↔
    s = true ∧ c "每次选举前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_1baae04b3e56_20, and_assoc, apply_ite Option.isSome]
example : check_1baae04b3e56_20 true (fun _ => true) false 1 = some "对上次选民登记以后新满十八周岁的、被剥夺政治权利期满后恢复政治权利的选民，予以登记" := rfl
example : check_1baae04b3e56_20 true (fun _ => false) false 1 = none := rfl
example : check_1baae04b3e56_20 true (fun _ => true) true 1 = none := rfl
example : check_1baae04b3e56_20 true (fun _ => true) false 0 = none := rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第九条（节选）　补选结果，由县级以上人民代表大会主席团或常务委员会、乡级人民代表大会主席团在选举完成时，予以宣布。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c3099b1ff433_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "补选结果，由县级以上人民代表大会主席团或常务委员会、乡级人民代表大会主席团在选举完成时" && !excepted && (stage == 2) then some "予以宣布" else none
theorem rule_c3099b1ff433_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c3099b1ff433_9 s c e stage).isSome = true ↔
    s = true ∧ c "补选结果，由县级以上人民代表大会主席团或常务委员会、乡级人民代表大会主席团在选举完成时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_c3099b1ff433_9, and_assoc, apply_ite Option.isSome]
example : check_c3099b1ff433_9 true (fun _ => true) false 2 = some "予以宣布" := rfl
example : check_c3099b1ff433_9 true (fun _ => false) false 2 = none := rfl
example : check_c3099b1ff433_9 true (fun _ => true) true 2 = none := rfl
example : check_c3099b1ff433_9 true (fun _ => true) false 0 = none := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第九条（节选）　在本级人民代表大会闭会期间，根据省长、市长、州长、县长、区长的提名，决定副省长、副市长、副州长、副县长、副区长的个别任免。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6d0701d9bc1f_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在本级人民代表大会闭会期间" && !excepted && (stage == 2) then some "根据省长、市长、州长、县长、区长的提名，决定副省长、副市长、副州长、副县长、副区长的个别任免" else none
theorem rule_6d0701d9bc1f_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6d0701d9bc1f_9 s c e stage).isSome = true ↔
    s = true ∧ c "在本级人民代表大会闭会期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_6d0701d9bc1f_9, and_assoc, apply_ite Option.isSome]
example : check_6d0701d9bc1f_9 true (fun _ => true) false 2 = some "根据省长、市长、州长、县长、区长的提名，决定副省长、副市长、副州长、副县长、副区长的个别任免" := rfl
example : check_6d0701d9bc1f_9 true (fun _ => false) false 2 = none := rfl
example : check_6d0701d9bc1f_9 true (fun _ => true) true 2 = none := rfl
example : check_6d0701d9bc1f_9 true (fun _ => true) false 0 = none := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十三条（节选）　人大常委会任命的国家机关工作人员，在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6d0701d9bc1f_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人大常委会任命的国家机关工作人员，在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_6d0701d9bc1f_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6d0701d9bc1f_43 s c e stage).isSome = true ↔
    s = true ∧ c "人大常委会任命的国家机关工作人员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6d0701d9bc1f_43, and_assoc, apply_ite Option.isSome]
example : check_6d0701d9bc1f_43 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_6d0701d9bc1f_43 true (fun _ => false) false 3 = none := rfl
example : check_6d0701d9bc1f_43 true (fun _ => true) true 3 = none := rfl
example : check_6d0701d9bc1f_43 true (fun _ => true) false 0 = none := rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十二条（节选）　县以上土地行政主管部门发现土地违法单位或个人逃避法律制裁，可能隐匿、转移违法所得或者出现可能妨碍土地行政处罚实施的情况时，有权责令违法嫌疑人在调查期间不得变卖、转移与案件有关的财物。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4631bcea6ac5_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县以上土地行政主管部门发现土地违法单位或个人逃避法律制裁，可能隐匿、转移违法所得或者出现可能妨碍土地行政处罚实施的情况时" && !excepted && (stage == 2) then some "有权责令违法嫌疑人在调查期间不得变卖、转移与案件有关的财物" else none
theorem rule_4631bcea6ac5_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4631bcea6ac5_42 s c e stage).isSome = true ↔
    s = true ∧ c "县以上土地行政主管部门发现土地违法单位或个人逃避法律制裁，可能隐匿、转移违法所得或者出现可能妨碍土地行政处罚实施的情况时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4631bcea6ac5_42, and_assoc, apply_ite Option.isSome]
example : check_4631bcea6ac5_42 true (fun _ => true) false 2 = some "有权责令违法嫌疑人在调查期间不得变卖、转移与案件有关的财物" := rfl
example : check_4631bcea6ac5_42 true (fun _ => false) false 2 = none := rfl
example : check_4631bcea6ac5_42 true (fun _ => true) true 2 = none := rfl
example : check_4631bcea6ac5_42 true (fun _ => true) false 0 = none := rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第五十八条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，城乡规划主管部门依法实施行政处罚的，其违法收入按照该建设工程的销售平均单价或者市场评估单价与违法建设面积的乘积确定；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8182a9dcd187_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，城乡规划主管部门依法实施行政处罚的" && !excepted && true then some "其违法收入按照该建设工程的销售平均单价或者市场评估单价与违法建设面积的乘积确定" else none
theorem rule_8182a9dcd187_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8182a9dcd187_58 s c e stage).isSome = true ↔
    s = true ∧ c "未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，城乡规划主管部门依法实施行政处罚的" = true ∧ e = false := by
  simp [check_8182a9dcd187_58, and_assoc, apply_ite Option.isSome]
example : check_8182a9dcd187_58 true (fun _ => true) false 0 = some "其违法收入按照该建设工程的销售平均单价或者市场评估单价与违法建设面积的乘积确定" := rfl
example : check_8182a9dcd187_58 true (fun _ => false) false 0 = none := rfl
example : check_8182a9dcd187_58 true (fun _ => true) true 0 = none := rfl
example : check_8182a9dcd187_58 false (fun _ => true) false 1 = none := rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十六条（节选）　逾期未改正的，责令停产停业整顿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aada10e7d458_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期未改正的" && !excepted && true then some "责令停产停业整顿" else none
theorem rule_aada10e7d458_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aada10e7d458_66 s c e stage).isSome = true ↔
    s = true ∧ c "逾期未改正的" = true ∧ e = false := by
  simp [check_aada10e7d458_66, and_assoc, apply_ite Option.isSome]
example : check_aada10e7d458_66 true (fun _ => true) false 0 = some "责令停产停业整顿" := rfl
example : check_aada10e7d458_66 true (fun _ => false) false 0 = none := rfl
example : check_aada10e7d458_66 true (fun _ => true) true 0 = none := rfl
example : check_aada10e7d458_66 false (fun _ => true) false 1 = none := rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十九条（节选）　拒不改正的，责令停产停业整顿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aada10e7d458_69 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "拒不改正的" && !excepted && true then some "责令停产停业整顿" else none
theorem rule_aada10e7d458_69 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aada10e7d458_69 s c e stage).isSome = true ↔
    s = true ∧ c "拒不改正的" = true ∧ e = false := by
  simp [check_aada10e7d458_69, and_assoc, apply_ite Option.isSome]
example : check_aada10e7d458_69 true (fun _ => true) false 0 = some "责令停产停业整顿" := rfl
example : check_aada10e7d458_69 true (fun _ => false) false 0 = none := rfl
example : check_aada10e7d458_69 true (fun _ => true) true 0 = none := rfl
example : check_aada10e7d458_69 false (fun _ => true) false 1 = none := rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三十五条（节选）　没有标价的，按同类产品的市场价格计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eb8144c73feb_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有标价的" && !excepted && true then some "按同类产品的市场价格计算" else none
theorem rule_eb8144c73feb_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eb8144c73feb_35 s c e stage).isSome = true ↔
    s = true ∧ c "没有标价的" = true ∧ e = false := by
  simp [check_eb8144c73feb_35, and_assoc, apply_ite Option.isSome]
example : check_eb8144c73feb_35 true (fun _ => true) false 0 = some "按同类产品的市场价格计算" := rfl
example : check_eb8144c73feb_35 true (fun _ => false) false 0 = none := rfl
example : check_eb8144c73feb_35 true (fun _ => true) true 0 = none := rfl
example : check_eb8144c73feb_35 false (fun _ => true) false 1 = none := rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第二十一条（节选）　国家和省设立的研究开发机构、高等院校转化科技成果所获得的收入，在对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬后，主要用于科学技术研发与成果转化等相关工作，优先保障本单位技术转移机构的运行和发展。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3c92c55ac398_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国家和省设立的研究开发机构、高等院校转化科技成果所获得的收入，在对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬后" && !excepted && (stage == 3) then some "主要用于科学技术研发与成果转化等相关工作，优先保障本单位技术转移机构的运行和发展" else none
theorem rule_3c92c55ac398_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3c92c55ac398_21 s c e stage).isSome = true ↔
    s = true ∧ c "国家和省设立的研究开发机构、高等院校转化科技成果所获得的收入，在对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_3c92c55ac398_21, and_assoc, apply_ite Option.isSome]
example : check_3c92c55ac398_21 true (fun _ => true) false 3 = some "主要用于科学技术研发与成果转化等相关工作，优先保障本单位技术转移机构的运行和发展" := rfl
example : check_3c92c55ac398_21 true (fun _ => false) false 3 = none := rfl
example : check_3c92c55ac398_21 true (fun _ => true) true 3 = none := rfl
example : check_3c92c55ac398_21 true (fun _ => true) false 0 = none := rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十条（节选）　因社会公共利益需要，必须拆迁台湾同胞拥有产权的生产经营建筑物和其他房产时，拆迁单位必须取得有权机关颁发的拆迁许可证，并与产权人签订安置补偿协议，安置方案应当有利于台湾同胞投资企业的生产经营和便利台湾同胞的工作、生活。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fad502b8d07c_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "因社会公共利益需要，必须拆迁台湾同胞拥有产权的生产经营建筑物和其他房产时" && !excepted && (stage == 2) then some "拆迁单位必须取得有权机关颁发的拆迁许可证，并与产权人签订安置补偿协议，安置方案应当有利于台湾同胞投资企业的生产经营和便利台湾同胞的工作、生活" else none
theorem rule_fad502b8d07c_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fad502b8d07c_10 s c e stage).isSome = true ↔
    s = true ∧ c "因社会公共利益需要，必须拆迁台湾同胞拥有产权的生产经营建筑物和其他房产时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fad502b8d07c_10, and_assoc, apply_ite Option.isSome]
example : check_fad502b8d07c_10 true (fun _ => true) false 2 = some "拆迁单位必须取得有权机关颁发的拆迁许可证，并与产权人签订安置补偿协议，安置方案应当有利于台湾同胞投资企业的生产经营和便利台湾同胞的工作、生活" := rfl
example : check_fad502b8d07c_10 true (fun _ => false) false 2 = none := rfl
example : check_fad502b8d07c_10 true (fun _ => true) true 2 = none := rfl
example : check_fad502b8d07c_10 true (fun _ => true) false 0 = none := rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十六条（节选）　台湾同胞在本省居留期间，可以持台湾地区或者其他国家、地区有效机动车驾驶证以及按规定应当提供的证明文件，到公安机关申请换领机动车驾驶证或者临时驾驶证。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fad502b8d07c_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "台湾同胞在本省居留期间" && !excepted && (stage == 2) then some "可以持台湾地区或者其他国家、地区有效机动车驾驶证以及按规定应当提供的证明文件，到公安机关申请换领机动车驾驶证或者临时驾驶证" else none
theorem rule_fad502b8d07c_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fad502b8d07c_16 s c e stage).isSome = true ↔
    s = true ∧ c "台湾同胞在本省居留期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_fad502b8d07c_16, and_assoc, apply_ite Option.isSome]
example : check_fad502b8d07c_16 true (fun _ => true) false 2 = some "可以持台湾地区或者其他国家、地区有效机动车驾驶证以及按规定应当提供的证明文件，到公安机关申请换领机动车驾驶证或者临时驾驶证" := rfl
example : check_fad502b8d07c_16 true (fun _ => false) false 2 = none := rfl
example : check_fad502b8d07c_16 true (fun _ => true) true 2 = none := rfl
example : check_fad502b8d07c_16 true (fun _ => true) false 0 = none := rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第二十三条（节选）　广告违法行为的当事人阻碍执法检查，拒绝、拖延提供有关资料、情况，或者故意提供虚假资料、情况的，市场监督管理部门责令限期改正，逾期不改的，可依法停止其广告业务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_926344260f0c_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "广告违法行为的当事人阻碍执法检查，拒绝、拖延提供有关资料、情况，或者故意提供虚假资料、情况的，市场监督管理部门责令限期改正，逾期不改的" && !excepted && true then some "可依法停止其广告业务" else none
theorem rule_926344260f0c_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_926344260f0c_23 s c e stage).isSome = true ↔
    s = true ∧ c "广告违法行为的当事人阻碍执法检查，拒绝、拖延提供有关资料、情况，或者故意提供虚假资料、情况的，市场监督管理部门责令限期改正，逾期不改的" = true ∧ e = false := by
  simp [check_926344260f0c_23, and_assoc, apply_ite Option.isSome]
example : check_926344260f0c_23 true (fun _ => true) false 0 = some "可依法停止其广告业务" := rfl
example : check_926344260f0c_23 true (fun _ => false) false 0 = none := rfl
example : check_926344260f0c_23 true (fun _ => true) true 0 = none := rfl
example : check_926344260f0c_23 false (fun _ => true) false 1 = none := rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十三条（节选）　国家或者有关单位派出公费留学生要求回省工作，属于归侨、侨眷的，在同等条件下优先安排。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_51376753f2ce_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家或者有关单位派出公费留学生要求回省工作，属于归侨、侨眷的" && !excepted && true then some "在同等条件下优先安排" else none
theorem rule_51376753f2ce_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_51376753f2ce_23 s c e stage).isSome = true ↔
    s = true ∧ c "国家或者有关单位派出公费留学生要求回省工作，属于归侨、侨眷的" = true ∧ e = false := by
  simp [check_51376753f2ce_23, and_assoc, apply_ite Option.isSome]
example : check_51376753f2ce_23 true (fun _ => true) false 0 = some "在同等条件下优先安排" := rfl
example : check_51376753f2ce_23 true (fun _ => false) false 0 = none := rfl
example : check_51376753f2ce_23 true (fun _ => true) true 0 = none := rfl
example : check_51376753f2ce_23 false (fun _ => true) false 1 = none := rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三十二条（节选）　对出具有关虚假证明或者非法进行胎儿性别鉴定的，由县以上卫生健康主管部门根据情节给予处分，情节严重的，依法取消执业资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_55aa4e3a1c75_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对出具有关虚假证明或者非法进行胎儿性别鉴定的，由县以上卫生健康主管部门根据情节给予处分，情节严重的" && !excepted && true then some "依法取消执业资格" else none
theorem rule_55aa4e3a1c75_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_55aa4e3a1c75_32 s c e stage).isSome = true ↔
    s = true ∧ c "对出具有关虚假证明或者非法进行胎儿性别鉴定的，由县以上卫生健康主管部门根据情节给予处分，情节严重的" = true ∧ e = false := by
  simp [check_55aa4e3a1c75_32, and_assoc, apply_ite Option.isSome]
example : check_55aa4e3a1c75_32 true (fun _ => true) false 0 = some "依法取消执业资格" := rfl
example : check_55aa4e3a1c75_32 true (fun _ => false) false 0 = none := rfl
example : check_55aa4e3a1c75_32 true (fun _ => true) true 0 = none := rfl
example : check_55aa4e3a1c75_32 false (fun _ => true) false 1 = none := rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第三十条（节选）　民族自治地方属于革命老根据地、贫困山区、库区的，同时享受国家对革命老根据地、贫困山区、库区的各项优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8a9cbb76102_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民族自治地方属于革命老根据地、贫困山区、库区的" && !excepted && true then some "同时享受国家对革命老根据地、贫困山区、库区的各项优惠政策" else none
theorem rule_b8a9cbb76102_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8a9cbb76102_30 s c e stage).isSome = true ↔
    s = true ∧ c "民族自治地方属于革命老根据地、贫困山区、库区的" = true ∧ e = false := by
  simp [check_b8a9cbb76102_30, and_assoc, apply_ite Option.isSome]
example : check_b8a9cbb76102_30 true (fun _ => true) false 0 = some "同时享受国家对革命老根据地、贫困山区、库区的各项优惠政策" := rfl
example : check_b8a9cbb76102_30 true (fun _ => false) false 0 = none := rfl
example : check_b8a9cbb76102_30 true (fun _ => true) true 0 = none := rfl
example : check_b8a9cbb76102_30 false (fun _ => true) false 1 = none := rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十七条（节选）　烟草专卖行政主管部门和烟草公司工作人员利用职务上的便利，倒卖烟草专卖品，伪造、倒卖本办法规定的烟草专卖管理证件，走私烟草专卖品、制售假冒伪劣烟草专卖品或者为走私烟草专卖品、制售假冒伪劣烟草专卖品行为提供方便的，依法从重处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2ebef7767791_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "烟草专卖行政主管部门和烟草公司工作人员利用职务上的便利，倒卖烟草专卖品，伪造、倒卖本办法规定的烟草专卖管理证件，走私烟草专卖品、制售假冒伪劣烟草专卖品或者为走私烟草专卖品、制售假冒伪劣烟草专卖品行为提供方便的" && !excepted && true then some "依法从重处理" else none
theorem rule_2ebef7767791_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2ebef7767791_37 s c e stage).isSome = true ↔
    s = true ∧ c "烟草专卖行政主管部门和烟草公司工作人员利用职务上的便利，倒卖烟草专卖品，伪造、倒卖本办法规定的烟草专卖管理证件，走私烟草专卖品、制售假冒伪劣烟草专卖品或者为走私烟草专卖品、制售假冒伪劣烟草专卖品行为提供方便的" = true ∧ e = false := by
  simp [check_2ebef7767791_37, and_assoc, apply_ite Option.isSome]
example : check_2ebef7767791_37 true (fun _ => true) false 0 = some "依法从重处理" := rfl
example : check_2ebef7767791_37 true (fun _ => false) false 0 = none := rfl
example : check_2ebef7767791_37 true (fun _ => true) true 0 = none := rfl
example : check_2ebef7767791_37 false (fun _ => true) false 1 = none := rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十一条（节选）　选举居民委员会，采取全体有选举权的居民选举方式的，有选民的过半数参加投票，选举有效；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a588f2b4c5d3_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "选举居民委员会，采取全体有选举权的居民选举方式的" && !excepted && true then some "有选民的过半数参加投票，选举有效" else none
theorem rule_a588f2b4c5d3_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a588f2b4c5d3_31 s c e stage).isSome = true ↔
    s = true ∧ c "选举居民委员会，采取全体有选举权的居民选举方式的" = true ∧ e = false := by
  simp [check_a588f2b4c5d3_31, and_assoc, apply_ite Option.isSome]
example : check_a588f2b4c5d3_31 true (fun _ => true) false 0 = some "有选民的过半数参加投票，选举有效" := rfl
example : check_a588f2b4c5d3_31 true (fun _ => false) false 0 = none := rfl
example : check_a588f2b4c5d3_31 true (fun _ => true) true 0 = none := rfl
example : check_a588f2b4c5d3_31 false (fun _ => true) false 1 = none := rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第五十条（节选）　广播、电视、报刊以及网络服务提供者违反本条例规定，发现求助人有虚构事实等违法行为未履行报告义务、造成严重影响的，由其主管部门给予警告，责令限期改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_43035e93b678_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "广播、电视、报刊以及网络服务提供者违反本条例规定，发现求助人有虚构事实等违法行为未履行报告义务、造成严重影响的" && !excepted && true then some "由其主管部门给予警告，责令限期改正" else none
theorem rule_43035e93b678_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_43035e93b678_50 s c e stage).isSome = true ↔
    s = true ∧ c "广播、电视、报刊以及网络服务提供者违反本条例规定，发现求助人有虚构事实等违法行为未履行报告义务、造成严重影响的" = true ∧ e = false := by
  simp [check_43035e93b678_50, and_assoc, apply_ite Option.isSome]
example : check_43035e93b678_50 true (fun _ => true) false 0 = some "由其主管部门给予警告，责令限期改正" := rfl
example : check_43035e93b678_50 true (fun _ => false) false 0 = none := rfl
example : check_43035e93b678_50 true (fun _ => true) true 0 = none := rfl
example : check_43035e93b678_50 false (fun _ => true) false 1 = none := rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第四十一条（节选）　逾期不改正的，依法确定第三方代为除治，所需费用由违法行为人承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1b3e925060c1_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期不改正的" && !excepted && true then some "依法确定第三方代为除治，所需费用由违法行为人承担" else none
theorem rule_1b3e925060c1_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1b3e925060c1_41 s c e stage).isSome = true ↔
    s = true ∧ c "逾期不改正的" = true ∧ e = false := by
  simp [check_1b3e925060c1_41, and_assoc, apply_ite Option.isSome]
example : check_1b3e925060c1_41 true (fun _ => true) false 0 = some "依法确定第三方代为除治，所需费用由违法行为人承担" := rfl
example : check_1b3e925060c1_41 true (fun _ => false) false 0 = none := rfl
example : check_1b3e925060c1_41 true (fun _ => true) true 0 = none := rfl
example : check_1b3e925060c1_41 false (fun _ => true) false 1 = none := rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十三条（节选）　申请人因遭遇自然灾害等因素造成临时性经济困难的，其经济困难标准由法律援助机构参照前款规定，根据实际情况认定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_09bf010a5a0e_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "申请人因遭遇自然灾害等因素造成临时性经济困难的" && !excepted && true then some "其经济困难标准由法律援助机构参照前款规定，根据实际情况认定" else none
theorem rule_09bf010a5a0e_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_09bf010a5a0e_13 s c e stage).isSome = true ↔
    s = true ∧ c "申请人因遭遇自然灾害等因素造成临时性经济困难的" = true ∧ e = false := by
  simp [check_09bf010a5a0e_13, and_assoc, apply_ite Option.isSome]
example : check_09bf010a5a0e_13 true (fun _ => true) false 0 = some "其经济困难标准由法律援助机构参照前款规定，根据实际情况认定" := rfl
example : check_09bf010a5a0e_13 true (fun _ => false) false 0 = none := rfl
example : check_09bf010a5a0e_13 true (fun _ => true) true 0 = none := rfl
example : check_09bf010a5a0e_13 false (fun _ => true) false 1 = none := rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十四条（节选）　人民法院、人民检察院、公安、信访等国家机关以及法律服务机构在工作过程中，发现当事人符合法律援助条件的，应当告知其可以向法律援助机构申请法律援助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_09bf010a5a0e_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "人民法院、人民检察院、公安、信访等国家机关以及法律服务机构在工作过程中，发现当事人符合法律援助条件的" && !excepted && true then some "应当告知其可以向法律援助机构申请法律援助" else none
theorem rule_09bf010a5a0e_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_09bf010a5a0e_14 s c e stage).isSome = true ↔
    s = true ∧ c "人民法院、人民检察院、公安、信访等国家机关以及法律服务机构在工作过程中，发现当事人符合法律援助条件的" = true ∧ e = false := by
  simp [check_09bf010a5a0e_14, and_assoc, apply_ite Option.isSome]
example : check_09bf010a5a0e_14 true (fun _ => true) false 0 = some "应当告知其可以向法律援助机构申请法律援助" := rfl
example : check_09bf010a5a0e_14 true (fun _ => false) false 0 = none := rfl
example : check_09bf010a5a0e_14 true (fun _ => true) true 0 = none := rfl
example : check_09bf010a5a0e_14 false (fun _ => true) false 1 = none := rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十九条（节选）　逾期不改的，可对相关责任人提出处分的建议，并指定专业机构代为开展杀灭工作，其发生的费用由相关单位和个人承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b9720f8ac2b_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "逾期不改的" && !excepted && true then some "可对相关责任人提出处分的建议，并指定专业机构代为开展杀灭工作，其发生的费用由相关单位和个人承担" else none
theorem rule_9b9720f8ac2b_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b9720f8ac2b_29 s c e stage).isSome = true ↔
    s = true ∧ c "逾期不改的" = true ∧ e = false := by
  simp [check_9b9720f8ac2b_29, and_assoc, apply_ite Option.isSome]
example : check_9b9720f8ac2b_29 true (fun _ => true) false 0 = some "可对相关责任人提出处分的建议，并指定专业机构代为开展杀灭工作，其发生的费用由相关单位和个人承担" := rfl
example : check_9b9720f8ac2b_29 true (fun _ => false) false 0 = none := rfl
example : check_9b9720f8ac2b_29 true (fun _ => true) true 0 = none := rfl
example : check_9b9720f8ac2b_29 false (fun _ => true) false 1 = none := rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十四条（节选）　行政执法机关及其行政执法人员在执法活动中，对违法行为轻微，依法可以不予行政处罚的，给予告诫，责令改正；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5c25e84629db_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政执法机关及其行政执法人员在执法活动中，对违法行为轻微，依法可以不予行政处罚的" && !excepted && true then some "给予告诫，责令改正" else none
theorem rule_5c25e84629db_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5c25e84629db_24 s c e stage).isSome = true ↔
    s = true ∧ c "行政执法机关及其行政执法人员在执法活动中，对违法行为轻微，依法可以不予行政处罚的" = true ∧ e = false := by
  simp [check_5c25e84629db_24, and_assoc, apply_ite Option.isSome]
example : check_5c25e84629db_24 true (fun _ => true) false 0 = some "给予告诫，责令改正" := rfl
example : check_5c25e84629db_24 true (fun _ => false) false 0 = none := rfl
example : check_5c25e84629db_24 true (fun _ => true) true 0 = none := rfl
example : check_5c25e84629db_24 false (fun _ => true) false 1 = none := rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十二条（节选）　窃电后转售电价高于销售目录电价的，按照转售的价格计算；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a86c08691218_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "窃电后转售电价高于销售目录电价的" && !excepted && true then some "按照转售的价格计算" else none
theorem rule_a86c08691218_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a86c08691218_22 s c e stage).isSome = true ↔
    s = true ∧ c "窃电后转售电价高于销售目录电价的" = true ∧ e = false := by
  simp [check_a86c08691218_22, and_assoc, apply_ite Option.isSome]
example : check_a86c08691218_22 true (fun _ => true) false 0 = some "按照转售的价格计算" := rfl
example : check_a86c08691218_22 true (fun _ => false) false 0 = none := rfl
example : check_a86c08691218_22 true (fun _ => true) true 0 = none := rfl
example : check_a86c08691218_22 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
