import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第四十五条（节选）　盗用供水的，按照取水管道口径常用流量和查证的实际非法取水天数，计算盗水量。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4e2181b9fd90_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "盗用供水的" && !excepted && true then some "按照取水管道口径常用流量和查证的实际非法取水天数，计算盗水量" else none
theorem rule_4e2181b9fd90_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4e2181b9fd90_45 s c e stage).isSome = true ↔
    s = true ∧ c "盗用供水的" = true ∧ e = false := by
  simp [check_4e2181b9fd90_45, and_assoc, apply_ite Option.isSome]
example : check_4e2181b9fd90_45 true (fun _ => true) false 0 = some "按照取水管道口径常用流量和查证的实际非法取水天数，计算盗水量" := rfl
example : check_4e2181b9fd90_45 true (fun _ => false) false 0 = none := rfl
example : check_4e2181b9fd90_45 true (fun _ => true) true 0 = none := rfl
example : check_4e2181b9fd90_45 false (fun _ => true) false 1 = none := rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十四条（节选）　集体土地所有权人、集体土地使用权人、土地承包经营权人、国有土地使用权人应当对承包人、承租人或者其他实际使用人使用土地开展建设的行为进行监督，发现违法行为的，应当及时向有权查处机关报告，协助制止违法行为。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_394abda6a156_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体土地所有权人、集体土地使用权人、土地承包经营权人、国有土地使用权人应当对承包人、承租人或者其他实际使用人使用土地开展建设的行为进行监督，发现违法行为的" && !excepted && true then some "应当及时向有权查处机关报告，协助制止违法行为" else none
theorem rule_394abda6a156_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_394abda6a156_64 s c e stage).isSome = true ↔
    s = true ∧ c "集体土地所有权人、集体土地使用权人、土地承包经营权人、国有土地使用权人应当对承包人、承租人或者其他实际使用人使用土地开展建设的行为进行监督，发现违法行为的" = true ∧ e = false := by
  simp [check_394abda6a156_64, and_assoc, apply_ite Option.isSome]
example : check_394abda6a156_64 true (fun _ => true) false 0 = some "应当及时向有权查处机关报告，协助制止违法行为" := rfl
example : check_394abda6a156_64 true (fun _ => false) false 0 = none := rfl
example : check_394abda6a156_64 true (fun _ => true) true 0 = none := rfl
example : check_394abda6a156_64 false (fun _ => true) false 1 = none := rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十条（节选）　历史形成并沿用至今的地名，经民政部门或者专业主管部门予以认定并向社会公布的，视为标准地名。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0bddd17f4d7f_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "历史形成并沿用至今的地名，经民政部门或者专业主管部门予以认定并向社会公布的" && !excepted && true then some "视为标准地名" else none
theorem rule_0bddd17f4d7f_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0bddd17f4d7f_10 s c e stage).isSome = true ↔
    s = true ∧ c "历史形成并沿用至今的地名，经民政部门或者专业主管部门予以认定并向社会公布的" = true ∧ e = false := by
  simp [check_0bddd17f4d7f_10, and_assoc, apply_ite Option.isSome]
example : check_0bddd17f4d7f_10 true (fun _ => true) false 0 = some "视为标准地名" := rfl
example : check_0bddd17f4d7f_10 true (fun _ => false) false 0 = none := rfl
example : check_0bddd17f4d7f_10 true (fun _ => true) true 0 = none := rfl
example : check_0bddd17f4d7f_10 false (fun _ => true) false 1 = none := rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十四条（节选）　城市管理综合执法机关行使行政处罚权时，当事人拒绝配合调查取证、拒绝履行行政决定，严重影响行政管理秩序的，城市管理综合执法机关可以将有关情况告知相关行政机关，相关行政机关应当依法采取措施督促当事人履行义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cc21165aaf13_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "城市管理综合执法机关行使行政处罚权时，当事人拒绝配合调查取证、拒绝履行行政决定，严重影响行政管理秩序的" && !excepted && true then some "城市管理综合执法机关可以将有关情况告知相关行政机关，相关行政机关应当依法采取措施督促当事人履行义务" else none
theorem rule_cc21165aaf13_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cc21165aaf13_34 s c e stage).isSome = true ↔
    s = true ∧ c "城市管理综合执法机关行使行政处罚权时，当事人拒绝配合调查取证、拒绝履行行政决定，严重影响行政管理秩序的" = true ∧ e = false := by
  simp [check_cc21165aaf13_34, and_assoc, apply_ite Option.isSome]
example : check_cc21165aaf13_34 true (fun _ => true) false 0 = some "城市管理综合执法机关可以将有关情况告知相关行政机关，相关行政机关应当依法采取措施督促当事人履行义务" := rfl
example : check_cc21165aaf13_34 true (fun _ => false) false 0 = none := rfl
example : check_cc21165aaf13_34 true (fun _ => true) true 0 = none := rfl
example : check_cc21165aaf13_34 false (fun _ => true) false 1 = none := rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第四十一条（节选）　预购商品房预告登记后，当事人在法律规定的期限内未申请转移登记的，预告登记失效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_05334fdfe300_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "预购商品房预告登记后，当事人在法律规定的期限内未申请转移登记的" && !excepted && true then some "预告登记失效" else none
theorem rule_05334fdfe300_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_05334fdfe300_41 s c e stage).isSome = true ↔
    s = true ∧ c "预购商品房预告登记后，当事人在法律规定的期限内未申请转移登记的" = true ∧ e = false := by
  simp [check_05334fdfe300_41, and_assoc, apply_ite Option.isSome]
example : check_05334fdfe300_41 true (fun _ => true) false 0 = some "预告登记失效" := rfl
example : check_05334fdfe300_41 true (fun _ => false) false 0 = none := rfl
example : check_05334fdfe300_41 true (fun _ => true) true 0 = none := rfl
example : check_05334fdfe300_41 false (fun _ => true) false 1 = none := rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三十六条（节选）　建立劳动关系的，快递企业应当依法与从业人员订立书面劳动合同，不得以签订承包合同、承揽合同等形式规避用人单位依法应当履行的义务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_66dcc5a3f5d9_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建立劳动关系的" && !excepted && true then some "快递企业应当依法与从业人员订立书面劳动合同，不得以签订承包合同、承揽合同等形式规避用人单位依法应当履行的义务" else none
theorem rule_66dcc5a3f5d9_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_66dcc5a3f5d9_36 s c e stage).isSome = true ↔
    s = true ∧ c "建立劳动关系的" = true ∧ e = false := by
  simp [check_66dcc5a3f5d9_36, and_assoc, apply_ite Option.isSome]
example : check_66dcc5a3f5d9_36 true (fun _ => true) false 0 = some "快递企业应当依法与从业人员订立书面劳动合同，不得以签订承包合同、承揽合同等形式规避用人单位依法应当履行的义务" := rfl
example : check_66dcc5a3f5d9_36 true (fun _ => false) false 0 = none := rfl
example : check_66dcc5a3f5d9_36 true (fun _ => true) true 0 = none := rfl
example : check_66dcc5a3f5d9_36 false (fun _ => true) false 1 = none := rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十二条（节选）　学校和其他教育机构在不影响正常教学秩序的前提下，开展勤工俭学和社会服务，兴办校办产业的，享受有关优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_82e2f0530a7e_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "学校和其他教育机构在不影响正常教学秩序的前提下，开展勤工俭学和社会服务，兴办校办产业的" && !excepted && true then some "享受有关优惠政策" else none
theorem rule_82e2f0530a7e_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_82e2f0530a7e_12 s c e stage).isSome = true ↔
    s = true ∧ c "学校和其他教育机构在不影响正常教学秩序的前提下，开展勤工俭学和社会服务，兴办校办产业的" = true ∧ e = false := by
  simp [check_82e2f0530a7e_12, and_assoc, apply_ite Option.isSome]
example : check_82e2f0530a7e_12 true (fun _ => true) false 0 = some "享受有关优惠政策" := rfl
example : check_82e2f0530a7e_12 true (fun _ => false) false 0 = none := rfl
example : check_82e2f0530a7e_12 true (fun _ => true) true 0 = none := rfl
example : check_82e2f0530a7e_12 false (fun _ => true) false 1 = none := rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十二条（节选）　交通行政管理部门在办理机动车营运许可或者对营运机动车进行定期审验时，对不符合规定的污染物排放标准的机动车，不予办理营运许可，或者不予通过定期审验并收回营运证。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a1515c96c81a_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "交通行政管理部门在办理机动车营运许可或者对营运机动车进行定期审验时" && !excepted && (stage == 2) then some "对不符合规定的污染物排放标准的机动车，不予办理营运许可，或者不予通过定期审验并收回营运证" else none
theorem rule_a1515c96c81a_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a1515c96c81a_12 s c e stage).isSome = true ↔
    s = true ∧ c "交通行政管理部门在办理机动车营运许可或者对营运机动车进行定期审验时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a1515c96c81a_12, and_assoc, apply_ite Option.isSome]
example : check_a1515c96c81a_12 true (fun _ => true) false 2 = some "对不符合规定的污染物排放标准的机动车，不予办理营运许可，或者不予通过定期审验并收回营运证" := rfl
example : check_a1515c96c81a_12 true (fun _ => false) false 2 = none := rfl
example : check_a1515c96c81a_12 true (fun _ => true) true 2 = none := rfl
example : check_a1515c96c81a_12 true (fun _ => true) false 0 = none := rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第十八条（节选）　残疾人缴纳社会医疗保险或者新型农村合作医疗费用确有困难的，当地民政部门按照规定给予补助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_44d37c6babfb_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "残疾人缴纳社会医疗保险或者新型农村合作医疗费用确有困难的" && !excepted && true then some "当地民政部门按照规定给予补助" else none
theorem rule_44d37c6babfb_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_44d37c6babfb_18 s c e stage).isSome = true ↔
    s = true ∧ c "残疾人缴纳社会医疗保险或者新型农村合作医疗费用确有困难的" = true ∧ e = false := by
  simp [check_44d37c6babfb_18, and_assoc, apply_ite Option.isSome]
example : check_44d37c6babfb_18 true (fun _ => true) false 0 = some "当地民政部门按照规定给予补助" := rfl
example : check_44d37c6babfb_18 true (fun _ => false) false 0 = none := rfl
example : check_44d37c6babfb_18 true (fun _ => true) true 0 = none := rfl
example : check_44d37c6babfb_18 false (fun _ => true) false 1 = none := rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十五条（节选）　查处机关查处在建违法建设负有责任的领导人员和直接责任人员违反本条例第九条第二款、第十一条规定，在责任地段内，不履行日常巡查职责，未能及时发现在建违法建设，或者发现后不制止，或者对在建违法建设应当登记、受理、依法处理而不登记、受理、依法处理的，由有权机关依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a4f4e0273283_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "查处机关查处在建违法建设负有责任的领导人员和直接责任人员违反本条例第九条第二款、第十一条规定，在责任地段内，不履行日常巡查职责，未能及时发现在建违法建设，或者发现后不制止，或者对在建违法建设应当登记、受理、依法处理而不登记、受理、依法处理的" && !excepted && true then some "由有权机关依法给予处理" else none
theorem rule_a4f4e0273283_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a4f4e0273283_15 s c e stage).isSome = true ↔
    s = true ∧ c "查处机关查处在建违法建设负有责任的领导人员和直接责任人员违反本条例第九条第二款、第十一条规定，在责任地段内，不履行日常巡查职责，未能及时发现在建违法建设，或者发现后不制止，或者对在建违法建设应当登记、受理、依法处理而不登记、受理、依法处理的" = true ∧ e = false := by
  simp [check_a4f4e0273283_15, and_assoc, apply_ite Option.isSome]
example : check_a4f4e0273283_15 true (fun _ => true) false 0 = some "由有权机关依法给予处理" := rfl
example : check_a4f4e0273283_15 true (fun _ => false) false 0 = none := rfl
example : check_a4f4e0273283_15 true (fun _ => true) true 0 = none := rfl
example : check_a4f4e0273283_15 false (fun _ => true) false 1 = none := rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第二十八条（节选）　邮政车辆或工作人员在运输或投递邮件途中违反交通规则时，交通民警应就地处理后放行。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_34af9452b85c_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "邮政车辆或工作人员在运输或投递邮件途中违反交通规则时" && !excepted && (stage == 2) then some "交通民警应就地处理后放行" else none
theorem rule_34af9452b85c_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_34af9452b85c_28 s c e stage).isSome = true ↔
    s = true ∧ c "邮政车辆或工作人员在运输或投递邮件途中违反交通规则时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_34af9452b85c_28, and_assoc, apply_ite Option.isSome]
example : check_34af9452b85c_28 true (fun _ => true) false 2 = some "交通民警应就地处理后放行" := rfl
example : check_34af9452b85c_28 true (fun _ => false) false 2 = none := rfl
example : check_34af9452b85c_28 true (fun _ => true) true 2 = none := rfl
example : check_34af9452b85c_28 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
