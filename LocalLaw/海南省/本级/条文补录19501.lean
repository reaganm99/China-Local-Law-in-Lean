import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十二条（节选）　乡镇人民代表大会主席、副主席被罢免代表职务的，其主席、副主席的职务相应撤销。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3763467d367c_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "乡镇人民代表大会主席、副主席被罢免代表职务的" && !excepted && true then some "其主席、副主席的职务相应撤销" else none
theorem rule_3763467d367c_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3763467d367c_32 s c e stage).isSome = true ↔
    s = true ∧ c "乡镇人民代表大会主席、副主席被罢免代表职务的" = true ∧ e = false := by
  simp [check_3763467d367c_32, and_assoc, apply_ite Option.isSome]
example : check_3763467d367c_32 true (fun _ => true) false 0 = some "其主席、副主席的职务相应撤销" := rfl
example : check_3763467d367c_32 true (fun _ => false) false 0 = none := rfl
example : check_3763467d367c_32 true (fun _ => true) true 0 = none := rfl
example : check_3763467d367c_32 false (fun _ => true) false 1 = none := rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十四条（节选）　在受质询机关答复前，提出质询案的代表团或者代表书面要求撤回质询案的，经主席团同意，该质询案即行终止；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f3291d371061_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提出质询案的代表团或者代表书面要求撤回质询案的" && !excepted && true then some "经主席团同意，该质询案即行终止" else none
theorem rule_f3291d371061_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f3291d371061_14 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提出质询案的代表团或者代表书面要求撤回质询案的" = true ∧ e = false := by
  simp [check_f3291d371061_14, and_assoc, apply_ite Option.isSome]
example : check_f3291d371061_14 true (fun _ => true) false 0 = some "经主席团同意，该质询案即行终止" := rfl
example : check_f3291d371061_14 true (fun _ => false) false 0 = none := rfl
example : check_f3291d371061_14 true (fun _ => true) true 0 = none := rfl
example : check_f3291d371061_14 false (fun _ => true) false 1 = none := rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十四条（节选）　国民经济和社会发展计划、预算经省人民代表大会批准后在执行过程中必须作部分调整的，省人民政府一般应不迟于当年第三季度末将调整方案提请常务委员会审查和批准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0b5ffb63b6d9_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国民经济和社会发展计划、预算经省人民代表大会批准后在执行过程中必须作部分调整的" && !excepted && true then some "省人民政府一般应不迟于当年第三季度末将调整方案提请常务委员会审查和批准" else none
theorem rule_0b5ffb63b6d9_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0b5ffb63b6d9_34 s c e stage).isSome = true ↔
    s = true ∧ c "国民经济和社会发展计划、预算经省人民代表大会批准后在执行过程中必须作部分调整的" = true ∧ e = false := by
  simp [check_0b5ffb63b6d9_34, and_assoc, apply_ite Option.isSome]
example : check_0b5ffb63b6d9_34 true (fun _ => true) false 0 = some "省人民政府一般应不迟于当年第三季度末将调整方案提请常务委员会审查和批准" := rfl
example : check_0b5ffb63b6d9_34 true (fun _ => false) false 0 = none := rfl
example : check_0b5ffb63b6d9_34 true (fun _ => true) true 0 = none := rfl
example : check_0b5ffb63b6d9_34 false (fun _ => true) false 1 = none := rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十一条（节选）　省人民代表大会选举和通过的国家工作人员在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0b5ffb63b6d9_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会选举和通过的国家工作人员在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_0b5ffb63b6d9_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0b5ffb63b6d9_41 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会选举和通过的国家工作人员在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_0b5ffb63b6d9_41, and_assoc, apply_ite Option.isSome]
example : check_0b5ffb63b6d9_41 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_0b5ffb63b6d9_41 true (fun _ => false) false 3 = none := rfl
example : check_0b5ffb63b6d9_41 true (fun _ => true) true 3 = none := rfl
example : check_0b5ffb63b6d9_41 true (fun _ => true) false 0 = none := rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十八条（节选）　列入会议议程的议案在交付大会全体会议表决前有重大不同意见的，经五分之一以上的代表提议，主席团可以决定，由大会全体会议就该项议案是否交付本次会议表决的问题进行表决。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0b5ffb63b6d9_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入会议议程的议案在交付大会全体会议表决前有重大不同意见的" && !excepted && true then some "经五分之一以上的代表提议，主席团可以决定，由大会全体会议就该项议案是否交付本次会议表决的问题进行表决" else none
theorem rule_0b5ffb63b6d9_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0b5ffb63b6d9_58 s c e stage).isSome = true ↔
    s = true ∧ c "列入会议议程的议案在交付大会全体会议表决前有重大不同意见的" = true ∧ e = false := by
  simp [check_0b5ffb63b6d9_58, and_assoc, apply_ite Option.isSome]
example : check_0b5ffb63b6d9_58 true (fun _ => true) false 0 = some "经五分之一以上的代表提议，主席团可以决定，由大会全体会议就该项议案是否交付本次会议表决的问题进行表决" := rfl
example : check_0b5ffb63b6d9_58 true (fun _ => false) false 0 = none := rfl
example : check_0b5ffb63b6d9_58 true (fun _ => true) true 0 = none := rfl
example : check_0b5ffb63b6d9_58 false (fun _ => true) false 1 = none := rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十二条（节选）　选民登记采取一次登记选民资格长期有效的办法，每次选举前只对上次选举以后新满十八周岁的，被剥夺政治权利期满后恢复政治权利的选民予以登记；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c99e12c1a6d_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "选民登记采取一次登记选民资格长期有效的办法，每次选举前只对上次选举以后新满十八周岁的" && !excepted && true then some "被剥夺政治权利期满后恢复政治权利的选民予以登记" else none
theorem rule_0c99e12c1a6d_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c99e12c1a6d_22 s c e stage).isSome = true ↔
    s = true ∧ c "选民登记采取一次登记选民资格长期有效的办法，每次选举前只对上次选举以后新满十八周岁的" = true ∧ e = false := by
  simp [check_0c99e12c1a6d_22, and_assoc, apply_ite Option.isSome]
example : check_0c99e12c1a6d_22 true (fun _ => true) false 0 = some "被剥夺政治权利期满后恢复政治权利的选民予以登记" := rfl
example : check_0c99e12c1a6d_22 true (fun _ => false) false 0 = none := rfl
example : check_0c99e12c1a6d_22 true (fun _ => true) true 0 = none := rfl
example : check_0c99e12c1a6d_22 false (fun _ => true) false 1 = none := rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十九条（节选）　选举期间病发的，不行使选举权利。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c99e12c1a6d_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "选举期间病发的" && !excepted && true then some "不行使选举权利" else none
theorem rule_0c99e12c1a6d_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c99e12c1a6d_29 s c e stage).isSome = true ↔
    s = true ∧ c "选举期间病发的" = true ∧ e = false := by
  simp [check_0c99e12c1a6d_29, and_assoc, apply_ite Option.isSome]
example : check_0c99e12c1a6d_29 true (fun _ => true) false 0 = some "不行使选举权利" := rfl
example : check_0c99e12c1a6d_29 true (fun _ => false) false 0 = none := rfl
example : check_0c99e12c1a6d_29 true (fun _ => true) true 0 = none := rfl
example : check_0c99e12c1a6d_29 false (fun _ => true) false 1 = none := rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十六条（节选）　代表在任期内调离或者迁出本行政区域的，其代表资格自行终止，缺额另行补选。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c99e12c1a6d_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表在任期内调离或者迁出本行政区域的" && !excepted && true then some "其代表资格自行终止，缺额另行补选" else none
theorem rule_0c99e12c1a6d_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c99e12c1a6d_56 s c e stage).isSome = true ↔
    s = true ∧ c "代表在任期内调离或者迁出本行政区域的" = true ∧ e = false := by
  simp [check_0c99e12c1a6d_56, and_assoc, apply_ite Option.isSome]
example : check_0c99e12c1a6d_56 true (fun _ => true) false 0 = some "其代表资格自行终止，缺额另行补选" := rfl
example : check_0c99e12c1a6d_56 true (fun _ => false) false 0 = none := rfl
example : check_0c99e12c1a6d_56 true (fun _ => true) true 0 = none := rfl
example : check_0c99e12c1a6d_56 false (fun _ => true) false 1 = none := rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十四条（节选）　制定机关拒不改正的，应当提出处理意见，经人大常委会主任会议决定，建议其对相关责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_df5c3177541b_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关拒不改正的" && !excepted && true then some "应当提出处理意见，经人大常委会主任会议决定，建议其对相关责任人员依法给予处分" else none
theorem rule_df5c3177541b_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_df5c3177541b_14 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关拒不改正的" = true ∧ e = false := by
  simp [check_df5c3177541b_14, and_assoc, apply_ite Option.isSome]
example : check_df5c3177541b_14 true (fun _ => true) false 0 = some "应当提出处理意见，经人大常委会主任会议决定，建议其对相关责任人员依法给予处分" := rfl
example : check_df5c3177541b_14 true (fun _ => false) false 0 = none := rfl
example : check_df5c3177541b_14 true (fun _ => true) true 0 = none := rfl
example : check_df5c3177541b_14 false (fun _ => true) false 1 = none := rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第八条（节选）　对乡（镇）农场闲置、撂荒的土地，原属村集体经济组织农民集体所有，且原村集体经济组织耕种至申请土地确权时无争议的，确定该村农民集体所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21ef2179a007_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对乡（镇）农场闲置、撂荒的土地，原属村集体经济组织农民集体所有，且原村集体经济组织耕种至申请土地确权时无争议的" && !excepted && true then some "确定该村农民集体所有" else none
theorem rule_21ef2179a007_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21ef2179a007_8 s c e stage).isSome = true ↔
    s = true ∧ c "对乡（镇）农场闲置、撂荒的土地，原属村集体经济组织农民集体所有，且原村集体经济组织耕种至申请土地确权时无争议的" = true ∧ e = false := by
  simp [check_21ef2179a007_8, and_assoc, apply_ite Option.isSome]
example : check_21ef2179a007_8 true (fun _ => true) false 0 = some "确定该村农民集体所有" := rfl
example : check_21ef2179a007_8 true (fun _ => false) false 0 = none := rfl
example : check_21ef2179a007_8 true (fun _ => true) true 0 = none := rfl
example : check_21ef2179a007_8 false (fun _ => true) false 1 = none := rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十七条（节选）　农民集体兴办的农、林、牧、茶、渔、盐场等企事业单位使用本集体经济组织的土地从事农业生产的，依法确定该单位的集体土地使用权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21ef2179a007_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农民集体兴办的农、林、牧、茶、渔、盐场等企事业单位使用本集体经济组织的土地从事农业生产的" && !excepted && true then some "依法确定该单位的集体土地使用权" else none
theorem rule_21ef2179a007_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21ef2179a007_17 s c e stage).isSome = true ↔
    s = true ∧ c "农民集体兴办的农、林、牧、茶、渔、盐场等企事业单位使用本集体经济组织的土地从事农业生产的" = true ∧ e = false := by
  simp [check_21ef2179a007_17, and_assoc, apply_ite Option.isSome]
example : check_21ef2179a007_17 true (fun _ => true) false 0 = some "依法确定该单位的集体土地使用权" := rfl
example : check_21ef2179a007_17 true (fun _ => false) false 0 = none := rfl
example : check_21ef2179a007_17 true (fun _ => true) true 0 = none := rfl
example : check_21ef2179a007_17 false (fun _ => true) false 1 = none := rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十八条（节选）　《村镇条例》实施之前，乡镇、村企事业单位连续使用农民集体所有的土地用于非农业建设至申请土地确权时或者土地权属争议发生时的，集体土地建设用地使用权确定给乡镇、村企事业单位。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_21ef2179a007_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "《村镇条例》实施之前，乡镇、村企事业单位连续使用农民集体所有的土地用于非农业建设至申请土地确权时或者土地权属争议发生时的" && !excepted && true then some "集体土地建设用地使用权确定给乡镇、村企事业单位" else none
theorem rule_21ef2179a007_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_21ef2179a007_18 s c e stage).isSome = true ↔
    s = true ∧ c "《村镇条例》实施之前，乡镇、村企事业单位连续使用农民集体所有的土地用于非农业建设至申请土地确权时或者土地权属争议发生时的" = true ∧ e = false := by
  simp [check_21ef2179a007_18, and_assoc, apply_ite Option.isSome]
example : check_21ef2179a007_18 true (fun _ => true) false 0 = some "集体土地建设用地使用权确定给乡镇、村企事业单位" := rfl
example : check_21ef2179a007_18 true (fun _ => false) false 0 = none := rfl
example : check_21ef2179a007_18 true (fun _ => true) true 0 = none := rfl
example : check_21ef2179a007_18 false (fun _ => true) false 1 = none := rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十八条（节选）　2009年1月1日前用人单位依法破产、撤销、解散、关闭以及其他原因终止，在清算财产时已为其退休人员缴纳了基本医疗保险基金补偿金的，其退休人员按照本条例规定足额享受基本医疗保险待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_42f4603e0bfc_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "2009年1月1日前用人单位依法破产、撤销、解散、关闭以及其他原因终止，在清算财产时已为其退休人员缴纳了基本医疗保险基金补偿金的" && !excepted && true then some "其退休人员按照本条例规定足额享受基本医疗保险待遇" else none
theorem rule_42f4603e0bfc_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_42f4603e0bfc_28 s c e stage).isSome = true ↔
    s = true ∧ c "2009年1月1日前用人单位依法破产、撤销、解散、关闭以及其他原因终止，在清算财产时已为其退休人员缴纳了基本医疗保险基金补偿金的" = true ∧ e = false := by
  simp [check_42f4603e0bfc_28, and_assoc, apply_ite Option.isSome]
example : check_42f4603e0bfc_28 true (fun _ => true) false 0 = some "其退休人员按照本条例规定足额享受基本医疗保险待遇" := rfl
example : check_42f4603e0bfc_28 true (fun _ => false) false 0 = none := rfl
example : check_42f4603e0bfc_28 true (fun _ => true) true 0 = none := rfl
example : check_42f4603e0bfc_28 false (fun _ => true) false 1 = none := rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十五条（节选）　以其他形式承包取得的土地承包经营权依法进行流转产生增值的，增值部分不低于50%归发包方全体集体经济组织成员所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_12f4262db827_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "以其他形式承包取得的土地承包经营权依法进行流转产生增值的" && !excepted && true then some "增值部分不低于50%归发包方全体集体经济组织成员所有" else none
theorem rule_12f4262db827_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_12f4262db827_25 s c e stage).isSome = true ↔
    s = true ∧ c "以其他形式承包取得的土地承包经营权依法进行流转产生增值的" = true ∧ e = false := by
  simp [check_12f4262db827_25, and_assoc, apply_ite Option.isSome]
example : check_12f4262db827_25 true (fun _ => true) false 0 = some "增值部分不低于50%归发包方全体集体经济组织成员所有" := rfl
example : check_12f4262db827_25 true (fun _ => false) false 0 = none := rfl
example : check_12f4262db827_25 true (fun _ => true) true 0 = none := rfl
example : check_12f4262db827_25 false (fun _ => true) false 1 = none := rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第七条（节选）　登记失业人员、残疾人、退役士兵以及毕业后两年以内的普通高校毕业生从事个体经营的，自其在市场监督管理部门首次注册登记之日起三年内免收管理类、登记类和证照类等行政事业性收费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b63f335a2243_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "登记失业人员、残疾人、退役士兵以及毕业后两年以内的普通高校毕业生从事个体经营的" && !excepted && true then some "自其在市场监督管理部门首次注册登记之日起三年内免收管理类、登记类和证照类等行政事业性收费" else none
theorem rule_b63f335a2243_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b63f335a2243_7 s c e stage).isSome = true ↔
    s = true ∧ c "登记失业人员、残疾人、退役士兵以及毕业后两年以内的普通高校毕业生从事个体经营的" = true ∧ e = false := by
  simp [check_b63f335a2243_7, and_assoc, apply_ite Option.isSome]
example : check_b63f335a2243_7 true (fun _ => true) false 0 = some "自其在市场监督管理部门首次注册登记之日起三年内免收管理类、登记类和证照类等行政事业性收费" := rfl
example : check_b63f335a2243_7 true (fun _ => false) false 0 = none := rfl
example : check_b63f335a2243_7 true (fun _ => true) true 0 = none := rfl
example : check_b63f335a2243_7 false (fun _ => true) false 1 = none := rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第二十二条（节选）　采购人在一个预算年度内，采用公开招标以外方式重复采购相同品目货物或者服务两次以上、资金总额超过公开招标数额标准的，视为化整为零规避公开招标采购。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fcd4a79e07d1_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采购人在一个预算年度内，采用公开招标以外方式重复采购相同品目货物或者服务两次以上、资金总额超过公开招标数额标准的" && !excepted && true then some "视为化整为零规避公开招标采购" else none
theorem rule_fcd4a79e07d1_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fcd4a79e07d1_22 s c e stage).isSome = true ↔
    s = true ∧ c "采购人在一个预算年度内，采用公开招标以外方式重复采购相同品目货物或者服务两次以上、资金总额超过公开招标数额标准的" = true ∧ e = false := by
  simp [check_fcd4a79e07d1_22, and_assoc, apply_ite Option.isSome]
example : check_fcd4a79e07d1_22 true (fun _ => true) false 0 = some "视为化整为零规避公开招标采购" := rfl
example : check_fcd4a79e07d1_22 true (fun _ => false) false 0 = none := rfl
example : check_fcd4a79e07d1_22 true (fun _ => true) true 0 = none := rfl
example : check_fcd4a79e07d1_22 false (fun _ => true) false 1 = none := rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第五十条（节选）　交通事故死亡人员身份无法确认的，其死亡赔偿金交由省道路交通事故社会救助基金管理机构代为保存，待损害赔偿权利人确认后及时交付。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e83476478a4d_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交通事故死亡人员身份无法确认的" && !excepted && true then some "其死亡赔偿金交由省道路交通事故社会救助基金管理机构代为保存，待损害赔偿权利人确认后及时交付" else none
theorem rule_e83476478a4d_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e83476478a4d_50 s c e stage).isSome = true ↔
    s = true ∧ c "交通事故死亡人员身份无法确认的" = true ∧ e = false := by
  simp [check_e83476478a4d_50, and_assoc, apply_ite Option.isSome]
example : check_e83476478a4d_50 true (fun _ => true) false 0 = some "其死亡赔偿金交由省道路交通事故社会救助基金管理机构代为保存，待损害赔偿权利人确认后及时交付" := rfl
example : check_e83476478a4d_50 true (fun _ => false) false 0 = none := rfl
example : check_e83476478a4d_50 true (fun _ => true) true 0 = none := rfl
example : check_e83476478a4d_50 false (fun _ => true) false 1 = none := rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十一条（节选）　凡在申请书中明确要求解决具体问题的，主管机关接受申请后，应将申请书副本送有关单位，由有关单位与申请集会、游行、示威负责人协商解决问题，由此主管机关可将申请举行的时间推迟5日。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b0ec215c7918_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "凡在申请书中明确要求解决具体问题的，主管机关接受申请后" && !excepted && (stage == 3) then some "应将申请书副本送有关单位，由有关单位与申请集会、游行、示威负责人协商解决问题，由此主管机关可将申请举行的时间推迟5日" else none
theorem rule_b0ec215c7918_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b0ec215c7918_11 s c e stage).isSome = true ↔
    s = true ∧ c "凡在申请书中明确要求解决具体问题的，主管机关接受申请后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b0ec215c7918_11, and_assoc, apply_ite Option.isSome]
example : check_b0ec215c7918_11 true (fun _ => true) false 3 = some "应将申请书副本送有关单位，由有关单位与申请集会、游行、示威负责人协商解决问题，由此主管机关可将申请举行的时间推迟5日" := rfl
example : check_b0ec215c7918_11 true (fun _ => false) false 3 = none := rfl
example : check_b0ec215c7918_11 true (fun _ => true) true 3 = none := rfl
example : check_b0ec215c7918_11 true (fun _ => true) false 0 = none := rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十九条（节选）　兵役登记站应当从应征公民中择优选定预征对象，报经县级以上征兵办公室批准后，发给预征对象通知书。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01ae8465a5f7_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "兵役登记站应当从应征公民中择优选定预征对象，报经县级以上征兵办公室批准后" && !excepted && (stage == 3) then some "发给预征对象通知书" else none
theorem rule_01ae8465a5f7_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01ae8465a5f7_19 s c e stage).isSome = true ↔
    s = true ∧ c "兵役登记站应当从应征公民中择优选定预征对象，报经县级以上征兵办公室批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_01ae8465a5f7_19, and_assoc, apply_ite Option.isSome]
example : check_01ae8465a5f7_19 true (fun _ => true) false 3 = some "发给预征对象通知书" := rfl
example : check_01ae8465a5f7_19 true (fun _ => false) false 3 = none := rfl
example : check_01ae8465a5f7_19 true (fun _ => true) true 3 = none := rfl
example : check_01ae8465a5f7_19 true (fun _ => true) false 0 = none := rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二十五条（节选）　不能以商品房价格计算的，按照违法建筑工程造价确定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6d3e15d1f6f2_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不能以商品房价格计算的" && !excepted && true then some "按照违法建筑工程造价确定" else none
theorem rule_6d3e15d1f6f2_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6d3e15d1f6f2_25 s c e stage).isSome = true ↔
    s = true ∧ c "不能以商品房价格计算的" = true ∧ e = false := by
  simp [check_6d3e15d1f6f2_25, and_assoc, apply_ite Option.isSome]
example : check_6d3e15d1f6f2_25 true (fun _ => true) false 0 = some "按照违法建筑工程造价确定" := rfl
example : check_6d3e15d1f6f2_25 true (fun _ => false) false 0 = none := rfl
example : check_6d3e15d1f6f2_25 true (fun _ => true) true 0 = none := rfl
example : check_6d3e15d1f6f2_25 false (fun _ => true) false 1 = none := rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第五十四条（节选）　环境保护主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_92329498e39f_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "环境保护主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_92329498e39f_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_92329498e39f_54 s c e stage).isSome = true ↔
    s = true ∧ c "环境保护主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的" = true ∧ e = false := by
  simp [check_92329498e39f_54, and_assoc, apply_ite Option.isSome]
example : check_92329498e39f_54 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_92329498e39f_54 true (fun _ => false) false 0 = none := rfl
example : check_92329498e39f_54 true (fun _ => true) true 0 = none := rfl
example : check_92329498e39f_54 false (fun _ => true) false 1 = none := rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第四十九条（节选）　公安边防机关及其工作人员滥用职权、玩忽职守、徇私舞弊的,由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ac0902661c9_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安边防机关及其工作人员滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_6ac0902661c9_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ac0902661c9_49 s c e stage).isSome = true ↔
    s = true ∧ c "公安边防机关及其工作人员滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_6ac0902661c9_49, and_assoc, apply_ite Option.isSome]
example : check_6ac0902661c9_49 true (fun _ => true) false 0 = some "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_6ac0902661c9_49 true (fun _ => false) false 0 = none := rfl
example : check_6ac0902661c9_49 true (fun _ => true) true 0 = none := rfl
example : check_6ac0902661c9_49 false (fun _ => true) false 1 = none := rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十一条（节选）　未经考核合格的，出具的检测结果无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_80853f44d315_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "未经考核合格的" && !excepted && true then some "出具的检测结果无效" else none
theorem rule_80853f44d315_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_80853f44d315_11 s c e stage).isSome = true ↔
    s = true ∧ c "未经考核合格的" = true ∧ e = false := by
  simp [check_80853f44d315_11, and_assoc, apply_ite Option.isSome]
example : check_80853f44d315_11 true (fun _ => true) false 0 = some "出具的检测结果无效" := rfl
example : check_80853f44d315_11 true (fun _ => false) false 0 = none := rfl
example : check_80853f44d315_11 true (fun _ => true) true 0 = none := rfl
example : check_80853f44d315_11 false (fun _ => true) false 1 = none := rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第四十九条（节选）　用户在邮件、快件中夹带禁止寄递或者限制寄递的物品，尚不构成犯罪的，依法给予治安管理处罚，造成人身伤害或者财产损失的，依法承担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_54f7ec134c97_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用户在邮件、快件中夹带禁止寄递或者限制寄递的物品，尚不构成犯罪的，依法给予治安管理处罚，造成人身伤害或者财产损失的" && !excepted && true then some "依法承担赔偿责任" else none
theorem rule_54f7ec134c97_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_54f7ec134c97_49 s c e stage).isSome = true ↔
    s = true ∧ c "用户在邮件、快件中夹带禁止寄递或者限制寄递的物品，尚不构成犯罪的，依法给予治安管理处罚，造成人身伤害或者财产损失的" = true ∧ e = false := by
  simp [check_54f7ec134c97_49, and_assoc, apply_ite Option.isSome]
example : check_54f7ec134c97_49 true (fun _ => true) false 0 = some "依法承担赔偿责任" := rfl
example : check_54f7ec134c97_49 true (fun _ => false) false 0 = none := rfl
example : check_54f7ec134c97_49 true (fun _ => true) true 0 = none := rfl
example : check_54f7ec134c97_49 false (fun _ => true) false 1 = none := rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十二条（节选）　因集体协商达不成一致或者未能签订集体合同而终止协商的，协商代表资格即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c4ae13643224_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因集体协商达不成一致或者未能签订集体合同而终止协商的" && !excepted && true then some "协商代表资格即行终止" else none
theorem rule_c4ae13643224_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c4ae13643224_12 s c e stage).isSome = true ↔
    s = true ∧ c "因集体协商达不成一致或者未能签订集体合同而终止协商的" = true ∧ e = false := by
  simp [check_c4ae13643224_12, and_assoc, apply_ite Option.isSome]
example : check_c4ae13643224_12 true (fun _ => true) false 0 = some "协商代表资格即行终止" := rfl
example : check_c4ae13643224_12 true (fun _ => false) false 0 = none := rfl
example : check_c4ae13643224_12 true (fun _ => true) true 0 = none := rfl
example : check_c4ae13643224_12 false (fun _ => true) false 1 = none := rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十一条（节选）　集体合同期满，新集体合同尚未订立的，原集体合同关于劳动报酬、劳动条件等方面的约定，仍继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c4ae13643224_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "集体合同期满，新集体合同尚未订立的" && !excepted && true then some "原集体合同关于劳动报酬、劳动条件等方面的约定，仍继续有效" else none
theorem rule_c4ae13643224_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c4ae13643224_31 s c e stage).isSome = true ↔
    s = true ∧ c "集体合同期满，新集体合同尚未订立的" = true ∧ e = false := by
  simp [check_c4ae13643224_31, and_assoc, apply_ite Option.isSome]
example : check_c4ae13643224_31 true (fun _ => true) false 0 = some "原集体合同关于劳动报酬、劳动条件等方面的约定，仍继续有效" := rfl
example : check_c4ae13643224_31 true (fun _ => false) false 0 = none := rfl
example : check_c4ae13643224_31 true (fun _ => true) true 0 = none := rfl
example : check_c4ae13643224_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
