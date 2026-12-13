import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十三条（节选）　因自然灾害、城乡建设等原因造成一般不可移动文物本体灭失或者损毁且不具备保护价值的，经文物审查委员会确认后，由登记的区县文物行政部门或者开发区管理委员会向社会公示，并在征得市文物行政部门同意后，予以撤销和公布。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01dfc3440344_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "因自然灾害、城乡建设等原因造成一般不可移动文物本体灭失或者损毁且不具备保护价值的，经文物审查委员会确认后，由登记的区县文物行政部门或者开发区管理委员会向社会公示，并在征得市文物行政部门同意后" && !excepted && (stage == 3) then some "予以撤销和公布" else none
theorem rule_01dfc3440344_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01dfc3440344_33 s c e stage).isSome = true ↔
    s = true ∧ c "因自然灾害、城乡建设等原因造成一般不可移动文物本体灭失或者损毁且不具备保护价值的，经文物审查委员会确认后，由登记的区县文物行政部门或者开发区管理委员会向社会公示，并在征得市文物行政部门同意后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_01dfc3440344_33, and_assoc, apply_ite Option.isSome]
example : check_01dfc3440344_33 true (fun _ => true) false 3 = some "予以撤销和公布" := rfl
example : check_01dfc3440344_33 true (fun _ => false) false 3 = none := rfl
example : check_01dfc3440344_33 true (fun _ => true) true 3 = none := rfl
example : check_01dfc3440344_33 true (fun _ => true) false 0 = none := rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十七条（节选）　职工调动工作，原工作单位不按规定为职工办理住房公积金变更和账户转移手续的，职工可直接向管理中心申请办理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aa3fb0c3dd9d_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工调动工作，原工作单位不按规定为职工办理住房公积金变更和账户转移手续的" && !excepted && true then some "职工可直接向管理中心申请办理" else none
theorem rule_aa3fb0c3dd9d_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aa3fb0c3dd9d_17 s c e stage).isSome = true ↔
    s = true ∧ c "职工调动工作，原工作单位不按规定为职工办理住房公积金变更和账户转移手续的" = true ∧ e = false := by
  simp [check_aa3fb0c3dd9d_17, and_assoc, apply_ite Option.isSome]
example : check_aa3fb0c3dd9d_17 true (fun _ => true) false 0 = some "职工可直接向管理中心申请办理" := rfl
example : check_aa3fb0c3dd9d_17 true (fun _ => false) false 0 = none := rfl
example : check_aa3fb0c3dd9d_17 true (fun _ => true) true 0 = none := rfl
example : check_aa3fb0c3dd9d_17 false (fun _ => true) false 1 = none := rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十九条（节选）　交付表决未获通过的法规案，提案人认为必须制定地方性法规的，可以依照本条例规定的程序重新提出，由市人民代表大会主席团、常务委员会主任会议决定是否列入会议议程；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3c64ec771c33_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交付表决未获通过的法规案，提案人认为必须制定地方性法规的" && !excepted && true then some "可以依照本条例规定的程序重新提出，由市人民代表大会主席团、常务委员会主任会议决定是否列入会议议程" else none
theorem rule_3c64ec771c33_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3c64ec771c33_59 s c e stage).isSome = true ↔
    s = true ∧ c "交付表决未获通过的法规案，提案人认为必须制定地方性法规的" = true ∧ e = false := by
  simp [check_3c64ec771c33_59, and_assoc, apply_ite Option.isSome]
example : check_3c64ec771c33_59 true (fun _ => true) false 0 = some "可以依照本条例规定的程序重新提出，由市人民代表大会主席团、常务委员会主任会议决定是否列入会议议程" := rfl
example : check_3c64ec771c33_59 true (fun _ => false) false 0 = none := rfl
example : check_3c64ec771c33_59 true (fun _ => true) true 0 = none := rfl
example : check_3c64ec771c33_59 false (fun _ => true) false 1 = none := rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第五条（节选）　企业工会具备法人条件的，依法取得社会团体法人资格，企业工会主席为其法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c883f548e4a_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业工会具备法人条件的" && !excepted && true then some "依法取得社会团体法人资格，企业工会主席为其法定代表人" else none
theorem rule_8c883f548e4a_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c883f548e4a_5 s c e stage).isSome = true ↔
    s = true ∧ c "企业工会具备法人条件的" = true ∧ e = false := by
  simp [check_8c883f548e4a_5, and_assoc, apply_ite Option.isSome]
example : check_8c883f548e4a_5 true (fun _ => true) false 0 = some "依法取得社会团体法人资格，企业工会主席为其法定代表人" := rfl
example : check_8c883f548e4a_5 true (fun _ => false) false 0 = none := rfl
example : check_8c883f548e4a_5 true (fun _ => true) true 0 = none := rfl
example : check_8c883f548e4a_5 false (fun _ => true) false 1 = none := rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十条（节选）　非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8c883f548e4a_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的" && !excepted && true then some "劳动合同期限自动延长至任期期满" else none
theorem rule_8c883f548e4a_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8c883f548e4a_30 s c e stage).isSome = true ↔
    s = true ∧ c "非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的" = true ∧ e = false := by
  simp [check_8c883f548e4a_30, and_assoc, apply_ite Option.isSome]
example : check_8c883f548e4a_30 true (fun _ => true) false 0 = some "劳动合同期限自动延长至任期期满" := rfl
example : check_8c883f548e4a_30 true (fun _ => false) false 0 = none := rfl
example : check_8c883f548e4a_30 true (fun _ => true) true 0 = none := rfl
example : check_8c883f548e4a_30 false (fun _ => true) false 1 = none := rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第二十条（节选）　没有约定或者约定不明确的，按照业主专有部分面积占建筑物专有部分总面积的比例确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_077758eb21d3_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有约定或者约定不明确的" && !excepted && true then some "按照业主专有部分面积占建筑物专有部分总面积的比例确定" else none
theorem rule_077758eb21d3_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_077758eb21d3_20 s c e stage).isSome = true ↔
    s = true ∧ c "没有约定或者约定不明确的" = true ∧ e = false := by
  simp [check_077758eb21d3_20, and_assoc, apply_ite Option.isSome]
example : check_077758eb21d3_20 true (fun _ => true) false 0 = some "按照业主专有部分面积占建筑物专有部分总面积的比例确定" := rfl
example : check_077758eb21d3_20 true (fun _ => false) false 0 = none := rfl
example : check_077758eb21d3_20 true (fun _ => true) true 0 = none := rfl
example : check_077758eb21d3_20 false (fun _ => true) false 1 = none := rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十四条（节选）　在改革创新工作中，因法律、法规的修改和国家政策的调整等不可抗力原因，导致改革创新未达到预期效果的，有关人员不承担责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d14d03d1de7_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在改革创新工作中，因法律、法规的修改和国家政策的调整等不可抗力原因，导致改革创新未达到预期效果的" && !excepted && true then some "有关人员不承担责任" else none
theorem rule_9d14d03d1de7_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d14d03d1de7_24 s c e stage).isSome = true ↔
    s = true ∧ c "在改革创新工作中，因法律、法规的修改和国家政策的调整等不可抗力原因，导致改革创新未达到预期效果的" = true ∧ e = false := by
  simp [check_9d14d03d1de7_24, and_assoc, apply_ite Option.isSome]
example : check_9d14d03d1de7_24 true (fun _ => true) false 0 = some "有关人员不承担责任" := rfl
example : check_9d14d03d1de7_24 true (fun _ => false) false 0 = none := rfl
example : check_9d14d03d1de7_24 true (fun _ => true) true 0 = none := rfl
example : check_9d14d03d1de7_24 false (fun _ => true) false 1 = none := rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第六十三条（节选）　违反本条例第四十四条规定，擅自将公共停车场改作他用或者停止使用的，由公安机关交通管理部门责令限期恢复，逾期不恢复的，按每日每平方米五元处以罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e298ba20766e_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第四十四条规定，擅自将公共停车场改作他用或者停止使用的，由公安机关交通管理部门责令限期恢复，逾期不恢复的" && !excepted && true then some "按每日每平方米五元处以罚款" else none
theorem rule_e298ba20766e_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e298ba20766e_63 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第四十四条规定，擅自将公共停车场改作他用或者停止使用的，由公安机关交通管理部门责令限期恢复，逾期不恢复的" = true ∧ e = false := by
  simp [check_e298ba20766e_63, and_assoc, apply_ite Option.isSome]
example : check_e298ba20766e_63 true (fun _ => true) false 0 = some "按每日每平方米五元处以罚款" := rfl
example : check_e298ba20766e_63 true (fun _ => false) false 0 = none := rfl
example : check_e298ba20766e_63 true (fun _ => true) true 0 = none := rfl
example : check_e298ba20766e_63 false (fun _ => true) false 1 = none := rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十五条（节选）　在用机动车未经定期排放检验或者定期排放检验不合格的，公安机关交通管理部门不予核发机动车安全技术检验合格标志。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ae33cec9d551_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在用机动车未经定期排放检验或者定期排放检验不合格的" && !excepted && true then some "公安机关交通管理部门不予核发机动车安全技术检验合格标志" else none
theorem rule_ae33cec9d551_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ae33cec9d551_25 s c e stage).isSome = true ↔
    s = true ∧ c "在用机动车未经定期排放检验或者定期排放检验不合格的" = true ∧ e = false := by
  simp [check_ae33cec9d551_25, and_assoc, apply_ite Option.isSome]
example : check_ae33cec9d551_25 true (fun _ => true) false 0 = some "公安机关交通管理部门不予核发机动车安全技术检验合格标志" := rfl
example : check_ae33cec9d551_25 true (fun _ => false) false 0 = none := rfl
example : check_ae33cec9d551_25 true (fun _ => true) true 0 = none := rfl
example : check_ae33cec9d551_25 false (fun _ => true) false 1 = none := rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第七十条（节选）　生态环境主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_13c7196527c7_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "生态环境主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_13c7196527c7_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_13c7196527c7_70 s c e stage).isSome = true ↔
    s = true ∧ c "生态环境主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责行为的" = true ∧ e = false := by
  simp [check_13c7196527c7_70, and_assoc, apply_ite Option.isSome]
example : check_13c7196527c7_70 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_13c7196527c7_70 true (fun _ => false) false 0 = none := rfl
example : check_13c7196527c7_70 true (fun _ => true) true 0 = none := rfl
example : check_13c7196527c7_70 false (fun _ => true) false 1 = none := rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第九条（节选）　价格认证中心接受价格鉴证委托后，应指定三名以上价格鉴证人员承办。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c82fa09f88f7_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "价格认证中心接受价格鉴证委托后" && !excepted && (stage == 3) then some "应指定三名以上价格鉴证人员承办" else none
theorem rule_c82fa09f88f7_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c82fa09f88f7_9 s c e stage).isSome = true ↔
    s = true ∧ c "价格认证中心接受价格鉴证委托后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_c82fa09f88f7_9, and_assoc, apply_ite Option.isSome]
example : check_c82fa09f88f7_9 true (fun _ => true) false 3 = some "应指定三名以上价格鉴证人员承办" := rfl
example : check_c82fa09f88f7_9 true (fun _ => false) false 3 = none := rfl
example : check_c82fa09f88f7_9 true (fun _ => true) true 3 = none := rfl
example : check_c82fa09f88f7_9 true (fun _ => true) false 0 = none := rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十七条（节选）　涉案物品按照国家规定须变卖或者拍卖的，应将价格鉴证结论书确定的价格作为确定变卖价或者拍卖价的参照价。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c82fa09f88f7_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "涉案物品按照国家规定须变卖或者拍卖的" && !excepted && true then some "应将价格鉴证结论书确定的价格作为确定变卖价或者拍卖价的参照价" else none
theorem rule_c82fa09f88f7_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c82fa09f88f7_17 s c e stage).isSome = true ↔
    s = true ∧ c "涉案物品按照国家规定须变卖或者拍卖的" = true ∧ e = false := by
  simp [check_c82fa09f88f7_17, and_assoc, apply_ite Option.isSome]
example : check_c82fa09f88f7_17 true (fun _ => true) false 0 = some "应将价格鉴证结论书确定的价格作为确定变卖价或者拍卖价的参照价" := rfl
example : check_c82fa09f88f7_17 true (fun _ => false) false 0 = none := rfl
example : check_c82fa09f88f7_17 true (fun _ => true) true 0 = none := rfl
example : check_c82fa09f88f7_17 false (fun _ => true) false 1 = none := rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第三十二条（节选）　市人大常委会任命的人员违反本条例规定，造成严重后果的，市人大常委会可撤销其职务。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e4794d8d1fb3_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人大常委会任命的人员违反本条例规定，造成严重后果的" && !excepted && true then some "市人大常委会可撤销其职务" else none
theorem rule_e4794d8d1fb3_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e4794d8d1fb3_32 s c e stage).isSome = true ↔
    s = true ∧ c "市人大常委会任命的人员违反本条例规定，造成严重后果的" = true ∧ e = false := by
  simp [check_e4794d8d1fb3_32, and_assoc, apply_ite Option.isSome]
example : check_e4794d8d1fb3_32 true (fun _ => true) false 0 = some "市人大常委会可撤销其职务" := rfl
example : check_e4794d8d1fb3_32 true (fun _ => false) false 0 = none := rfl
example : check_e4794d8d1fb3_32 true (fun _ => true) true 0 = none := rfl
example : check_e4794d8d1fb3_32 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
