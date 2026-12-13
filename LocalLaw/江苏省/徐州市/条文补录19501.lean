import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第十条（节选）　在风景区内从事本条例第九条禁止范围以外的建设活动以及设置围墙、护栏、铁塔、工棚、店招、指示牌等设施，应当经风景区管理机构审核后，依法报相关部门批准。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1cd05361d3a9_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在风景区内从事本条例第九条禁止范围以外的建设活动以及设置围墙、护栏、铁塔、工棚、店招、指示牌等设施，应当经风景区管理机构审核后" && !excepted && (stage == 3) then some "依法报相关部门批准" else none
theorem rule_1cd05361d3a9_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1cd05361d3a9_10 s c e stage).isSome = true ↔
    s = true ∧ c "在风景区内从事本条例第九条禁止范围以外的建设活动以及设置围墙、护栏、铁塔、工棚、店招、指示牌等设施，应当经风景区管理机构审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_1cd05361d3a9_10, and_assoc, apply_ite Option.isSome]
example : check_1cd05361d3a9_10 true (fun _ => true) false 3 = some "依法报相关部门批准" := rfl
example : check_1cd05361d3a9_10 true (fun _ => false) false 3 = none := rfl
example : check_1cd05361d3a9_10 true (fun _ => true) true 3 = none := rfl
example : check_1cd05361d3a9_10 true (fun _ => true) false 0 = none := rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十五条（节选）　市人大常委会全体会议听取报告时，一般由执法检查组组长报告。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a9f430f5395c_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人大常委会全体会议听取报告时" && !excepted && (stage == 2) then some "一般由执法检查组组长报告" else none
theorem rule_a9f430f5395c_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a9f430f5395c_15 s c e stage).isSome = true ↔
    s = true ∧ c "市人大常委会全体会议听取报告时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_a9f430f5395c_15, and_assoc, apply_ite Option.isSome]
example : check_a9f430f5395c_15 true (fun _ => true) false 2 = some "一般由执法检查组组长报告" := rfl
example : check_a9f430f5395c_15 true (fun _ => false) false 2 = none := rfl
example : check_a9f430f5395c_15 true (fun _ => true) true 2 = none := rfl
example : check_a9f430f5395c_15 true (fun _ => true) false 0 = none := rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第十五条（节选）　建设单位在办理房屋所有权首次登记时，应当将住宅物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_80715d826da0_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设单位在办理房屋所有权首次登记时" && !excepted && (stage == 2) then some "应当将住宅物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载" else none
theorem rule_80715d826da0_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_80715d826da0_15 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位在办理房屋所有权首次登记时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_80715d826da0_15, and_assoc, apply_ite Option.isSome]
example : check_80715d826da0_15 true (fun _ => true) false 2 = some "应当将住宅物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载" := rfl
example : check_80715d826da0_15 true (fun _ => false) false 2 = none := rfl
example : check_80715d826da0_15 true (fun _ => true) true 2 = none := rfl
example : check_80715d826da0_15 true (fun _ => true) false 0 = none := rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第六十条（节选）　对不尽责履职、保护不力，造成已列入保护名录的保护对象的历史文化价值受到严重破坏的，有权机关依法对相关责任人和责任单位作出处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ce53811ab09c_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对不尽责履职、保护不力，造成已列入保护名录的保护对象的历史文化价值受到严重破坏的" && !excepted && true then some "有权机关依法对相关责任人和责任单位作出处理" else none
theorem rule_ce53811ab09c_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ce53811ab09c_60 s c e stage).isSome = true ↔
    s = true ∧ c "对不尽责履职、保护不力，造成已列入保护名录的保护对象的历史文化价值受到严重破坏的" = true ∧ e = false := by
  simp [check_ce53811ab09c_60, and_assoc, apply_ite Option.isSome]
example : check_ce53811ab09c_60 true (fun _ => true) false 0 = some "有权机关依法对相关责任人和责任单位作出处理" := rfl
example : check_ce53811ab09c_60 true (fun _ => false) false 0 = none := rfl
example : check_ce53811ab09c_60 true (fun _ => true) true 0 = none := rfl
example : check_ce53811ab09c_60 false (fun _ => true) false 1 = none := rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第四十条（节选）　成片房屋超过设计使用年限或者经鉴定为危险房屋的，优先纳入旧城区改造范围或者提前收储，有计划地组织实施危旧房屋改造。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_63d14417e4a3_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "成片房屋超过设计使用年限或者经鉴定为危险房屋的" && !excepted && true then some "优先纳入旧城区改造范围或者提前收储，有计划地组织实施危旧房屋改造" else none
theorem rule_63d14417e4a3_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_63d14417e4a3_40 s c e stage).isSome = true ↔
    s = true ∧ c "成片房屋超过设计使用年限或者经鉴定为危险房屋的" = true ∧ e = false := by
  simp [check_63d14417e4a3_40, and_assoc, apply_ite Option.isSome]
example : check_63d14417e4a3_40 true (fun _ => true) false 0 = some "优先纳入旧城区改造范围或者提前收储，有计划地组织实施危旧房屋改造" := rfl
example : check_63d14417e4a3_40 true (fun _ => false) false 0 = none := rfl
example : check_63d14417e4a3_40 true (fun _ => true) true 0 = none := rfl
example : check_63d14417e4a3_40 false (fun _ => true) false 1 = none := rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第二十二条（节选）　献血者的配偶、父母、子女、兄弟姐妹及配偶的父母需要用血的，其累计免费用血按献血者献血量等量提供。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5990905d99be_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "献血者的配偶、父母、子女、兄弟姐妹及配偶的父母需要用血的" && !excepted && true then some "其累计免费用血按献血者献血量等量提供" else none
theorem rule_5990905d99be_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5990905d99be_22 s c e stage).isSome = true ↔
    s = true ∧ c "献血者的配偶、父母、子女、兄弟姐妹及配偶的父母需要用血的" = true ∧ e = false := by
  simp [check_5990905d99be_22, and_assoc, apply_ite Option.isSome]
example : check_5990905d99be_22 true (fun _ => true) false 0 = some "其累计免费用血按献血者献血量等量提供" := rfl
example : check_5990905d99be_22 true (fun _ => false) false 0 = none := rfl
example : check_5990905d99be_22 true (fun _ => true) true 0 = none := rfl
example : check_5990905d99be_22 false (fun _ => true) false 1 = none := rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第十四条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，其档案按照国家规定的归属与流向及时进行清理、移交。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e55ba3290d47_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" && !excepted && (stage == 2) then some "其档案按照国家规定的归属与流向及时进行清理、移交" else none
theorem rule_e55ba3290d47_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e55ba3290d47_14 s c e stage).isSome = true ↔
    s = true ∧ c "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_e55ba3290d47_14, and_assoc, apply_ite Option.isSome]
example : check_e55ba3290d47_14 true (fun _ => true) false 2 = some "其档案按照国家规定的归属与流向及时进行清理、移交" := rfl
example : check_e55ba3290d47_14 true (fun _ => false) false 2 = none := rfl
example : check_e55ba3290d47_14 true (fun _ => true) true 2 = none := rfl
example : check_e55ba3290d47_14 true (fun _ => true) false 0 = none := rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十五条（节选）　消防救援人员因战因公牺牲、致残或者病故的，对其家属在住房、医疗、教育、就业等方面提供照顾和帮助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_87418de26d2b_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "消防救援人员因战因公牺牲、致残或者病故的" && !excepted && true then some "对其家属在住房、医疗、教育、就业等方面提供照顾和帮助" else none
theorem rule_87418de26d2b_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_87418de26d2b_35 s c e stage).isSome = true ↔
    s = true ∧ c "消防救援人员因战因公牺牲、致残或者病故的" = true ∧ e = false := by
  simp [check_87418de26d2b_35, and_assoc, apply_ite Option.isSome]
example : check_87418de26d2b_35 true (fun _ => true) false 0 = some "对其家属在住房、医疗、教育、就业等方面提供照顾和帮助" := rfl
example : check_87418de26d2b_35 true (fun _ => false) false 0 = none := rfl
example : check_87418de26d2b_35 true (fun _ => true) true 0 = none := rfl
example : check_87418de26d2b_35 false (fun _ => true) false 1 = none := rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十二条（节选）　未按照要求建立和执行行政执法责任制等相关制度的，由政府法制工作机构通知限期改正，逾期不改正的，予以通报，并建议有权机关追究有关责任人的行政责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e3947e19bafc_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "未按照要求建立和执行行政执法责任制等相关制度的，由政府法制工作机构通知限期改正，逾期不改正的" && !excepted && true then some "予以通报，并建议有权机关追究有关责任人的行政责任" else none
theorem rule_e3947e19bafc_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e3947e19bafc_22 s c e stage).isSome = true ↔
    s = true ∧ c "未按照要求建立和执行行政执法责任制等相关制度的，由政府法制工作机构通知限期改正，逾期不改正的" = true ∧ e = false := by
  simp [check_e3947e19bafc_22, and_assoc, apply_ite Option.isSome]
example : check_e3947e19bafc_22 true (fun _ => true) false 0 = some "予以通报，并建议有权机关追究有关责任人的行政责任" := rfl
example : check_e3947e19bafc_22 true (fun _ => false) false 0 = none := rfl
example : check_e3947e19bafc_22 true (fun _ => true) true 0 = none := rfl
example : check_e3947e19bafc_22 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
