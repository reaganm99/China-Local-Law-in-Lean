import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第二十七条（节选）　在人事争议处理期间，当事人双方不得有激化矛盾的行为，工作人员应当遵守单位的规章制度，单位应当暂缓执行处理决定。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5182caef76ce_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在人事争议处理期间" && !excepted && (stage == 2) then some "当事人双方不得有激化矛盾的行为，工作人员应当遵守单位的规章制度，单位应当暂缓执行处理决定" else none
theorem rule_5182caef76ce_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5182caef76ce_27 s c e stage).isSome = true ↔
    s = true ∧ c "在人事争议处理期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_5182caef76ce_27, and_assoc, apply_ite Option.isSome]
example : check_5182caef76ce_27 true (fun _ => true) false 2 = some "当事人双方不得有激化矛盾的行为，工作人员应当遵守单位的规章制度，单位应当暂缓执行处理决定" := rfl
example : check_5182caef76ce_27 true (fun _ => false) false 2 = none := rfl
example : check_5182caef76ce_27 true (fun _ => true) true 2 = none := rfl
example : check_5182caef76ce_27 true (fun _ => true) false 0 = none := rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十六条（节选）　法制委员会审查认为省人民政府的规章同宪法、法律、行政法规和省级地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向主任会议提出书面审查意见和予以撤销的议案、建议，由主任会议决定是否提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a8dc95d80edd_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法制委员会审查认为省人民政府的规章同宪法、法律、行政法规和省级地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" && !excepted && true then some "应当向主任会议提出书面审查意见和予以撤销的议案、建议，由主任会议决定是否提请常务委员会会议审议决定" else none
theorem rule_a8dc95d80edd_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a8dc95d80edd_46 s c e stage).isSome = true ↔
    s = true ∧ c "法制委员会审查认为省人民政府的规章同宪法、法律、行政法规和省级地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_a8dc95d80edd_46, and_assoc, apply_ite Option.isSome]
example : check_a8dc95d80edd_46 true (fun _ => true) false 0 = some "应当向主任会议提出书面审查意见和予以撤销的议案、建议，由主任会议决定是否提请常务委员会会议审议决定" := rfl
example : check_a8dc95d80edd_46 true (fun _ => false) false 0 = none := rfl
example : check_a8dc95d80edd_46 true (fun _ => true) true 0 = none := rfl
example : check_a8dc95d80edd_46 false (fun _ => true) false 1 = none := rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十条（节选）　列入省人大常委会会议议程的任免案，在交付表决前，提名人要求撤回的，经主任会议同意，对该任免案的审议即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_810702b3ed5d_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入省人大常委会会议议程的任免案，在交付表决前，提名人要求撤回的" && !excepted && true then some "经主任会议同意，对该任免案的审议即行终止" else none
theorem rule_810702b3ed5d_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_810702b3ed5d_20 s c e stage).isSome = true ↔
    s = true ∧ c "列入省人大常委会会议议程的任免案，在交付表决前，提名人要求撤回的" = true ∧ e = false := by
  simp [check_810702b3ed5d_20, and_assoc, apply_ite Option.isSome]
example : check_810702b3ed5d_20 true (fun _ => true) false 0 = some "经主任会议同意，对该任免案的审议即行终止" := rfl
example : check_810702b3ed5d_20 true (fun _ => false) false 0 = none := rfl
example : check_810702b3ed5d_20 true (fun _ => true) true 0 = none := rfl
example : check_810702b3ed5d_20 false (fun _ => true) false 1 = none := rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十四条（节选）　省人民代表大会进行选举，采用无记名投票方式，表决人选采用无记名投票方式或者无记名按电子表决器方式，得票数超过全体代表的半数的，始得当选或者通过。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5c39907991c8_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "省人民代表大会进行选举，采用无记名投票方式，表决人选采用无记名投票方式或者无记名按电子表决器方式，得票数超过全体代表的半数的" && !excepted && true then some "始得当选或者通过" else none
theorem rule_5c39907991c8_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5c39907991c8_44 s c e stage).isSome = true ↔
    s = true ∧ c "省人民代表大会进行选举，采用无记名投票方式，表决人选采用无记名投票方式或者无记名按电子表决器方式，得票数超过全体代表的半数的" = true ∧ e = false := by
  simp [check_5c39907991c8_44, and_assoc, apply_ite Option.isSome]
example : check_5c39907991c8_44 true (fun _ => true) false 0 = some "始得当选或者通过" := rfl
example : check_5c39907991c8_44 true (fun _ => false) false 0 = none := rfl
example : check_5c39907991c8_44 true (fun _ => true) true 0 = none := rfl
example : check_5c39907991c8_44 false (fun _ => true) false 1 = none := rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十八条（节选）　支持中小企业自主建立或者与境内外高等院校、科研机构、大型企业合作建立技术研发机构、公共技术服务平台等，符合条件的，享受相关扶持政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_26a4d8af53d9_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "支持中小企业自主建立或者与境内外高等院校、科研机构、大型企业合作建立技术研发机构、公共技术服务平台等，符合条件的" && !excepted && true then some "享受相关扶持政策" else none
theorem rule_26a4d8af53d9_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_26a4d8af53d9_28 s c e stage).isSome = true ↔
    s = true ∧ c "支持中小企业自主建立或者与境内外高等院校、科研机构、大型企业合作建立技术研发机构、公共技术服务平台等，符合条件的" = true ∧ e = false := by
  simp [check_26a4d8af53d9_28, and_assoc, apply_ite Option.isSome]
example : check_26a4d8af53d9_28 true (fun _ => true) false 0 = some "享受相关扶持政策" := rfl
example : check_26a4d8af53d9_28 true (fun _ => false) false 0 = none := rfl
example : check_26a4d8af53d9_28 true (fun _ => true) true 0 = none := rfl
example : check_26a4d8af53d9_28 false (fun _ => true) false 1 = none := rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十二条（节选）　闽台农业合作开发具有自主知识产权的农业高新技术和产品，进行成果转化的，经认定后可享受本省的优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ef0f175013c2_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "闽台农业合作开发具有自主知识产权的农业高新技术和产品，进行成果转化的" && !excepted && true then some "经认定后可享受本省的优惠政策" else none
theorem rule_ef0f175013c2_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ef0f175013c2_22 s c e stage).isSome = true ↔
    s = true ∧ c "闽台农业合作开发具有自主知识产权的农业高新技术和产品，进行成果转化的" = true ∧ e = false := by
  simp [check_ef0f175013c2_22, and_assoc, apply_ite Option.isSome]
example : check_ef0f175013c2_22 true (fun _ => true) false 0 = some "经认定后可享受本省的优惠政策" := rfl
example : check_ef0f175013c2_22 true (fun _ => false) false 0 = none := rfl
example : check_ef0f175013c2_22 true (fun _ => true) true 0 = none := rfl
example : check_ef0f175013c2_22 false (fun _ => true) false 1 = none := rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十四条（节选）　台湾同胞从事闽台农业合作的，在农业保险、救济救助方面，与本省居民、企业享受同等待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ef0f175013c2_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "台湾同胞从事闽台农业合作的" && !excepted && true then some "在农业保险、救济救助方面，与本省居民、企业享受同等待遇" else none
theorem rule_ef0f175013c2_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ef0f175013c2_24 s c e stage).isSome = true ↔
    s = true ∧ c "台湾同胞从事闽台农业合作的" = true ∧ e = false := by
  simp [check_ef0f175013c2_24, and_assoc, apply_ite Option.isSome]
example : check_ef0f175013c2_24 true (fun _ => true) false 0 = some "在农业保险、救济救助方面，与本省居民、企业享受同等待遇" := rfl
example : check_ef0f175013c2_24 true (fun _ => false) false 0 = none := rfl
example : check_ef0f175013c2_24 true (fun _ => true) true 0 = none := rfl
example : check_ef0f175013c2_24 false (fun _ => true) false 1 = none := rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三十一条（节选）　台湾同胞从事闽台农业合作的，可凭其合法、有效的主体资格证明或者身份证明及相关文件材料办理工商登记；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ef0f175013c2_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "台湾同胞从事闽台农业合作的" && !excepted && true then some "可凭其合法、有效的主体资格证明或者身份证明及相关文件材料办理工商登记" else none
theorem rule_ef0f175013c2_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ef0f175013c2_31 s c e stage).isSome = true ↔
    s = true ∧ c "台湾同胞从事闽台农业合作的" = true ∧ e = false := by
  simp [check_ef0f175013c2_31, and_assoc, apply_ite Option.isSome]
example : check_ef0f175013c2_31 true (fun _ => true) false 0 = some "可凭其合法、有效的主体资格证明或者身份证明及相关文件材料办理工商登记" := rfl
example : check_ef0f175013c2_31 true (fun _ => false) false 0 = none := rfl
example : check_ef0f175013c2_31 true (fun _ => true) true 0 = none := rfl
example : check_ef0f175013c2_31 false (fun _ => true) false 1 = none := rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第八条（节选）　华侨投资者及其聘用的境外人员和具有中级以上职称的技术、管理人员，其携带的子女需要在本省接受九年制义务教育的，享受当地学生同样的待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_00e72ec6a4c3_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "华侨投资者及其聘用的境外人员和具有中级以上职称的技术、管理人员，其携带的子女需要在本省接受九年制义务教育的" && !excepted && true then some "享受当地学生同样的待遇" else none
theorem rule_00e72ec6a4c3_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_00e72ec6a4c3_8 s c e stage).isSome = true ↔
    s = true ∧ c "华侨投资者及其聘用的境外人员和具有中级以上职称的技术、管理人员，其携带的子女需要在本省接受九年制义务教育的" = true ∧ e = false := by
  simp [check_00e72ec6a4c3_8, and_assoc, apply_ite Option.isSome]
example : check_00e72ec6a4c3_8 true (fun _ => true) false 0 = some "享受当地学生同样的待遇" := rfl
example : check_00e72ec6a4c3_8 true (fun _ => false) false 0 = none := rfl
example : check_00e72ec6a4c3_8 true (fun _ => true) true 0 = none := rfl
example : check_00e72ec6a4c3_8 false (fun _ => true) false 1 = none := rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十五条（节选）　违反本条例规定，拖欠农民出售农副产品价款的，或者以打白条形式向农民收购农副产品的，债务人应如数偿还，并依法支付违约金。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e82387f850e_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，拖欠农民出售农副产品价款的，或者以打白条形式向农民收购农副产品的" && !excepted && true then some "债务人应如数偿还，并依法支付违约金" else none
theorem rule_0e82387f850e_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e82387f850e_25 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，拖欠农民出售农副产品价款的，或者以打白条形式向农民收购农副产品的" = true ∧ e = false := by
  simp [check_0e82387f850e_25, and_assoc, apply_ite Option.isSome]
example : check_0e82387f850e_25 true (fun _ => true) false 0 = some "债务人应如数偿还，并依法支付违约金" := rfl
example : check_0e82387f850e_25 true (fun _ => false) false 0 = none := rfl
example : check_0e82387f850e_25 true (fun _ => true) true 0 = none := rfl
example : check_0e82387f850e_25 false (fun _ => true) false 1 = none := rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十三条（节选）　受赠人接受现金捐赠相当于人民币五十万元以下的，向所在地县级人民政府负责侨务工作的机构申报确认；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6549541c9c36_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "受赠人接受现金捐赠相当于人民币五十万元以下的" && !excepted && true then some "向所在地县级人民政府负责侨务工作的机构申报确认" else none
theorem rule_6549541c9c36_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6549541c9c36_13 s c e stage).isSome = true ↔
    s = true ∧ c "受赠人接受现金捐赠相当于人民币五十万元以下的" = true ∧ e = false := by
  simp [check_6549541c9c36_13, and_assoc, apply_ite Option.isSome]
example : check_6549541c9c36_13 true (fun _ => true) false 0 = some "向所在地县级人民政府负责侨务工作的机构申报确认" := rfl
example : check_6549541c9c36_13 true (fun _ => false) false 0 = none := rfl
example : check_6549541c9c36_13 true (fun _ => true) true 0 = none := rfl
example : check_6549541c9c36_13 false (fun _ => true) false 1 = none := rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十六条（节选）　对选民登记后迁出原选区的，列入新迁入选区的选民名单；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_27c48bbf3fdd_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对选民登记后迁出原选区的" && !excepted && true then some "列入新迁入选区的选民名单" else none
theorem rule_27c48bbf3fdd_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_27c48bbf3fdd_26 s c e stage).isSome = true ↔
    s = true ∧ c "对选民登记后迁出原选区的" = true ∧ e = false := by
  simp [check_27c48bbf3fdd_26, and_assoc, apply_ite Option.isSome]
example : check_27c48bbf3fdd_26 true (fun _ => true) false 0 = some "列入新迁入选区的选民名单" := rfl
example : check_27c48bbf3fdd_26 true (fun _ => false) false 0 = none := rfl
example : check_27c48bbf3fdd_26 true (fun _ => true) true 0 = none := rfl
example : check_27c48bbf3fdd_26 false (fun _ => true) false 1 = none := rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十七条（节选）　在选举日以前返回的，予以补办选民登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_27c48bbf3fdd_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在选举日以前返回的" && !excepted && true then some "予以补办选民登记" else none
theorem rule_27c48bbf3fdd_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_27c48bbf3fdd_27 s c e stage).isSome = true ↔
    s = true ∧ c "在选举日以前返回的" = true ∧ e = false := by
  simp [check_27c48bbf3fdd_27, and_assoc, apply_ite Option.isSome]
example : check_27c48bbf3fdd_27 true (fun _ => true) false 0 = some "予以补办选民登记" := rfl
example : check_27c48bbf3fdd_27 true (fun _ => false) false 0 = none := rfl
example : check_27c48bbf3fdd_27 true (fun _ => true) true 0 = none := rfl
example : check_27c48bbf3fdd_27 false (fun _ => true) false 1 = none := rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十三条（节选）　在选举县、乡两级人民代表大会代表时，选区全体选民的过半数参加投票，选举有效。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_27c48bbf3fdd_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在选举县、乡两级人民代表大会代表时" && !excepted && (stage == 2) then some "选区全体选民的过半数参加投票，选举有效" else none
theorem rule_27c48bbf3fdd_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_27c48bbf3fdd_43 s c e stage).isSome = true ↔
    s = true ∧ c "在选举县、乡两级人民代表大会代表时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_27c48bbf3fdd_43, and_assoc, apply_ite Option.isSome]
example : check_27c48bbf3fdd_43 true (fun _ => true) false 2 = some "选区全体选民的过半数参加投票，选举有效" := rfl
example : check_27c48bbf3fdd_43 true (fun _ => false) false 2 = none := rfl
example : check_27c48bbf3fdd_43 true (fun _ => true) true 2 = none := rfl
example : check_27c48bbf3fdd_43 true (fun _ => true) false 0 = none := rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十五条（节选）　代表在任期内调离或者迁出本行政区域的，其代表资格自行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_27c48bbf3fdd_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "代表在任期内调离或者迁出本行政区域的" && !excepted && true then some "其代表资格自行终止" else none
theorem rule_27c48bbf3fdd_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_27c48bbf3fdd_55 s c e stage).isSome = true ↔
    s = true ∧ c "代表在任期内调离或者迁出本行政区域的" = true ∧ e = false := by
  simp [check_27c48bbf3fdd_55, and_assoc, apply_ite Option.isSome]
example : check_27c48bbf3fdd_55 true (fun _ => true) false 0 = some "其代表资格自行终止" := rfl
example : check_27c48bbf3fdd_55 true (fun _ => false) false 0 = none := rfl
example : check_27c48bbf3fdd_55 true (fun _ => true) true 0 = none := rfl
example : check_27c48bbf3fdd_55 false (fun _ => true) false 1 = none := rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第十二条（节选）　报送备案的规范性文件符合本条例第九条、第十条和第十一条规定的，人大常委会指定的工作机构予以备案登记，并向社会公布备案的规范性文件目录。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_74d45ed4ac3e_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "报送备案的规范性文件符合本条例第九条、第十条和第十一条规定的" && !excepted && true then some "人大常委会指定的工作机构予以备案登记，并向社会公布备案的规范性文件目录" else none
theorem rule_74d45ed4ac3e_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_74d45ed4ac3e_12 s c e stage).isSome = true ↔
    s = true ∧ c "报送备案的规范性文件符合本条例第九条、第十条和第十一条规定的" = true ∧ e = false := by
  simp [check_74d45ed4ac3e_12, and_assoc, apply_ite Option.isSome]
example : check_74d45ed4ac3e_12 true (fun _ => true) false 0 = some "人大常委会指定的工作机构予以备案登记，并向社会公布备案的规范性文件目录" := rfl
example : check_74d45ed4ac3e_12 true (fun _ => false) false 0 = none := rfl
example : check_74d45ed4ac3e_12 true (fun _ => true) true 0 = none := rfl
example : check_74d45ed4ac3e_12 false (fun _ => true) false 1 = none := rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十二条（节选）　1982年国务院《村镇建房用地管理条例》发布时起至1987年《中华人民共和国土地管理法》施行时止，乡（镇）、村办企事业单位违反规定使用的集体土地，经按照有关规定清查处理同意继续使用的，其土地可确定为该乡（镇）或村农民集体所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e799d3fb3980_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "1982年国务院《村镇建房用地管理条例》发布时起至1987年《中华人民共和国土地管理法》施行时止，乡（镇）、村办企事业单位违反规定使用的集体土地，经按照有关规定清查处理同意继续使用的" && !excepted && true then some "其土地可确定为该乡（镇）或村农民集体所有" else none
theorem rule_e799d3fb3980_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e799d3fb3980_12 s c e stage).isSome = true ↔
    s = true ∧ c "1982年国务院《村镇建房用地管理条例》发布时起至1987年《中华人民共和国土地管理法》施行时止，乡（镇）、村办企事业单位违反规定使用的集体土地，经按照有关规定清查处理同意继续使用的" = true ∧ e = false := by
  simp [check_e799d3fb3980_12, and_assoc, apply_ite Option.isSome]
example : check_e799d3fb3980_12 true (fun _ => true) false 0 = some "其土地可确定为该乡（镇）或村农民集体所有" := rfl
example : check_e799d3fb3980_12 true (fun _ => false) false 0 = none := rfl
example : check_e799d3fb3980_12 true (fun _ => true) true 0 = none := rfl
example : check_e799d3fb3980_12 false (fun _ => true) false 1 = none := rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十五条（节选）　四至界线有争议的，按载明的界标物与实地核实后确定四至范围；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e799d3fb3980_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "四至界线有争议的" && !excepted && true then some "按载明的界标物与实地核实后确定四至范围" else none
theorem rule_e799d3fb3980_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e799d3fb3980_15 s c e stage).isSome = true ↔
    s = true ∧ c "四至界线有争议的" = true ∧ e = false := by
  simp [check_e799d3fb3980_15, and_assoc, apply_ite Option.isSome]
example : check_e799d3fb3980_15 true (fun _ => true) false 0 = some "按载明的界标物与实地核实后确定四至范围" := rfl
example : check_e799d3fb3980_15 true (fun _ => false) false 0 = none := rfl
example : check_e799d3fb3980_15 true (fun _ => true) true 0 = none := rfl
example : check_e799d3fb3980_15 false (fun _ => true) false 1 = none := rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第五条（节选）　初始登记后设定他项权利的，或者已经登记的他项权利发生变更的，应当在设定或者变更后，持有关证明文件向登记部门申请他项权利登记。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2e6325da2d62_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "初始登记后设定他项权利的，或者已经登记的他项权利发生变更的，应当在设定或者变更后" && !excepted && (stage == 3) then some "持有关证明文件向登记部门申请他项权利登记" else none
theorem rule_2e6325da2d62_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2e6325da2d62_5 s c e stage).isSome = true ↔
    s = true ∧ c "初始登记后设定他项权利的，或者已经登记的他项权利发生变更的，应当在设定或者变更后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_2e6325da2d62_5, and_assoc, apply_ite Option.isSome]
example : check_2e6325da2d62_5 true (fun _ => true) false 3 = some "持有关证明文件向登记部门申请他项权利登记" := rfl
example : check_2e6325da2d62_5 true (fun _ => false) false 3 = none := rfl
example : check_2e6325da2d62_5 true (fun _ => true) true 3 = none := rfl
example : check_2e6325da2d62_5 true (fun _ => true) false 0 = none := rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十五条（节选）　当事人自接到行政处罚（理）决定后，在法定期限内既不履行，又不申请行政复议，也不提起行政诉讼的，作出处罚（理）决定的土地管理部门，应当依法申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_358088361cfc_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "当事人自接到行政处罚（理）决定后，在法定期限内既不履行，又不申请行政复议，也不提起行政诉讼的" && !excepted && true then some "作出处罚（理）决定的土地管理部门，应当依法申请人民法院强制执行" else none
theorem rule_358088361cfc_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_358088361cfc_25 s c e stage).isSome = true ↔
    s = true ∧ c "当事人自接到行政处罚（理）决定后，在法定期限内既不履行，又不申请行政复议，也不提起行政诉讼的" = true ∧ e = false := by
  simp [check_358088361cfc_25, and_assoc, apply_ite Option.isSome]
example : check_358088361cfc_25 true (fun _ => true) false 0 = some "作出处罚（理）决定的土地管理部门，应当依法申请人民法院强制执行" := rfl
example : check_358088361cfc_25 true (fun _ => false) false 0 = none := rfl
example : check_358088361cfc_25 true (fun _ => true) true 0 = none := rfl
example : check_358088361cfc_25 false (fun _ => true) false 1 = none := rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十三条（节选）　在完成征地前期工作后，设区的市、县（市、区）人民政府提出土地征收申请，依法报有批准权的人民政府批准。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a6764ba02342_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在完成征地前期工作后" && !excepted && (stage == 3) then some "设区的市、县（市、区）人民政府提出土地征收申请，依法报有批准权的人民政府批准" else none
theorem rule_a6764ba02342_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a6764ba02342_23 s c e stage).isSome = true ↔
    s = true ∧ c "在完成征地前期工作后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_a6764ba02342_23, and_assoc, apply_ite Option.isSome]
example : check_a6764ba02342_23 true (fun _ => true) false 3 = some "设区的市、县（市、区）人民政府提出土地征收申请，依法报有批准权的人民政府批准" := rfl
example : check_a6764ba02342_23 true (fun _ => false) false 3 = none := rfl
example : check_a6764ba02342_23 true (fun _ => true) true 3 = none := rfl
example : check_a6764ba02342_23 true (fun _ => true) false 0 = none := rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十条（节选）　单位和居住区、居住小区现有园林绿化用地低于前条规定要求，尚有空地可以绿化的，应当限期绿化，不得闲置，不得他用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_437065f75dd8_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "单位和居住区、居住小区现有园林绿化用地低于前条规定要求，尚有空地可以绿化的" && !excepted && true then some "应当限期绿化，不得闲置，不得他用" else none
theorem rule_437065f75dd8_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_437065f75dd8_10 s c e stage).isSome = true ↔
    s = true ∧ c "单位和居住区、居住小区现有园林绿化用地低于前条规定要求，尚有空地可以绿化的" = true ∧ e = false := by
  simp [check_437065f75dd8_10, and_assoc, apply_ite Option.isSome]
example : check_437065f75dd8_10 true (fun _ => true) false 0 = some "应当限期绿化，不得闲置，不得他用" := rfl
example : check_437065f75dd8_10 true (fun _ => false) false 0 = none := rfl
example : check_437065f75dd8_10 true (fun _ => true) true 0 = none := rfl
example : check_437065f75dd8_10 false (fun _ => true) false 1 = none := rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四条（节选）　依法参加企业职工基本养老保险并缴纳基本养老保险费的职工和城镇个体劳动者，达到法定退休年龄的，经认定，享受本条例规定的基本养老保险待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba140424a521_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依法参加企业职工基本养老保险并缴纳基本养老保险费的职工和城镇个体劳动者，达到法定退休年龄的" && !excepted && true then some "经认定，享受本条例规定的基本养老保险待遇" else none
theorem rule_ba140424a521_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba140424a521_4 s c e stage).isSome = true ↔
    s = true ∧ c "依法参加企业职工基本养老保险并缴纳基本养老保险费的职工和城镇个体劳动者，达到法定退休年龄的" = true ∧ e = false := by
  simp [check_ba140424a521_4, and_assoc, apply_ite Option.isSome]
example : check_ba140424a521_4 true (fun _ => true) false 0 = some "经认定，享受本条例规定的基本养老保险待遇" := rfl
example : check_ba140424a521_4 true (fun _ => false) false 0 = none := rfl
example : check_ba140424a521_4 true (fun _ => true) true 0 = none := rfl
example : check_ba140424a521_4 false (fun _ => true) false 1 = none := rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十八条（节选）　企业因破产、解散等原因终止，在清算财产时，应依法向地方税务机关支付应缴纳的基本养老保险费。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba140424a521_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "企业因破产、解散等原因终止，在清算财产时" && !excepted && (stage == 2) then some "应依法向地方税务机关支付应缴纳的基本养老保险费" else none
theorem rule_ba140424a521_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba140424a521_18 s c e stage).isSome = true ↔
    s = true ∧ c "企业因破产、解散等原因终止，在清算财产时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ba140424a521_18, and_assoc, apply_ite Option.isSome]
example : check_ba140424a521_18 true (fun _ => true) false 2 = some "应依法向地方税务机关支付应缴纳的基本养老保险费" := rfl
example : check_ba140424a521_18 true (fun _ => false) false 2 = none := rfl
example : check_ba140424a521_18 true (fun _ => true) true 2 = none := rfl
example : check_ba140424a521_18 true (fun _ => true) false 0 = none := rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十七条（节选）　职工和城镇个体劳动者中断缴纳基本养老保险费的，其个人账户仍予以保留，不间断计息；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba140424a521_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工和城镇个体劳动者中断缴纳基本养老保险费的" && !excepted && true then some "其个人账户仍予以保留，不间断计息" else none
theorem rule_ba140424a521_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba140424a521_27 s c e stage).isSome = true ↔
    s = true ∧ c "职工和城镇个体劳动者中断缴纳基本养老保险费的" = true ∧ e = false := by
  simp [check_ba140424a521_27, and_assoc, apply_ite Option.isSome]
example : check_ba140424a521_27 true (fun _ => true) false 0 = some "其个人账户仍予以保留，不间断计息" := rfl
example : check_ba140424a521_27 true (fun _ => false) false 0 = none := rfl
example : check_ba140424a521_27 true (fun _ => true) true 0 = none := rfl
example : check_ba140424a521_27 false (fun _ => true) false 1 = none := rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十四条（节选）　本条例实施前缴费年限满十年的退休人员和本条例实施后缴费年限满十五年的退休人员，其基本养老金低于当地职工最低工资标准百分之六十的，按百分之六十发给。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba140424a521_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例实施前缴费年限满十年的退休人员和本条例实施后缴费年限满十五年的退休人员，其基本养老金低于当地职工最低工资标准百分之六十的" && !excepted && true then some "按百分之六十发给" else none
theorem rule_ba140424a521_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba140424a521_34 s c e stage).isSome = true ↔
    s = true ∧ c "本条例实施前缴费年限满十年的退休人员和本条例实施后缴费年限满十五年的退休人员，其基本养老金低于当地职工最低工资标准百分之六十的" = true ∧ e = false := by
  simp [check_ba140424a521_34, and_assoc, apply_ite Option.isSome]
example : check_ba140424a521_34 true (fun _ => true) false 0 = some "按百分之六十发给" := rfl
example : check_ba140424a521_34 true (fun _ => false) false 0 = none := rfl
example : check_ba140424a521_34 true (fun _ => true) true 0 = none := rfl
example : check_ba140424a521_34 false (fun _ => true) false 1 = none := rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十五条（节选）　离退休人员死亡后，其丧葬补助费标准按上一年度全省职工月平均工资的两倍发给。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba140424a521_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "离退休人员死亡后" && !excepted && (stage == 3) then some "其丧葬补助费标准按上一年度全省职工月平均工资的两倍发给" else none
theorem rule_ba140424a521_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba140424a521_35 s c e stage).isSome = true ↔
    s = true ∧ c "离退休人员死亡后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ba140424a521_35, and_assoc, apply_ite Option.isSome]
example : check_ba140424a521_35 true (fun _ => true) false 3 = some "其丧葬补助费标准按上一年度全省职工月平均工资的两倍发给" := rfl
example : check_ba140424a521_35 true (fun _ => false) false 3 = none := rfl
example : check_ba140424a521_35 true (fun _ => true) true 3 = none := rfl
example : check_ba140424a521_35 true (fun _ => true) false 0 = none := rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十六条（节选）　企业补充养老保险费在本企业职工工资总额百分之五以内的，准予列入企业成本。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ba140424a521_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "企业补充养老保险费在本企业职工工资总额百分之五以内的" && !excepted && true then some "准予列入企业成本" else none
theorem rule_ba140424a521_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ba140424a521_46 s c e stage).isSome = true ↔
    s = true ∧ c "企业补充养老保险费在本企业职工工资总额百分之五以内的" = true ∧ e = false := by
  simp [check_ba140424a521_46, and_assoc, apply_ite Option.isSome]
example : check_ba140424a521_46 true (fun _ => true) false 0 = some "准予列入企业成本" := rfl
example : check_ba140424a521_46 true (fun _ => false) false 0 = none := rfl
example : check_ba140424a521_46 true (fun _ => true) true 0 = none := rfl
example : check_ba140424a521_46 false (fun _ => true) false 1 = none := rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十五条（节选）　擅自减少基本农田保护面积，调整基本农田保护范围，更改基本农田保护区的图形、数据的，其行为无效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bd5961d96c6d_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "擅自减少基本农田保护面积，调整基本农田保护范围，更改基本农田保护区的图形、数据的" && !excepted && true then some "其行为无效" else none
theorem rule_bd5961d96c6d_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bd5961d96c6d_25 s c e stage).isSome = true ↔
    s = true ∧ c "擅自减少基本农田保护面积，调整基本农田保护范围，更改基本农田保护区的图形、数据的" = true ∧ e = false := by
  simp [check_bd5961d96c6d_25, and_assoc, apply_ite Option.isSome]
example : check_bd5961d96c6d_25 true (fun _ => true) false 0 = some "其行为无效" := rfl
example : check_bd5961d96c6d_25 true (fun _ => false) false 0 = none := rfl
example : check_bd5961d96c6d_25 true (fun _ => true) true 0 = none := rfl
example : check_bd5961d96c6d_25 false (fun _ => true) false 1 = none := rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第五条（节选）　外商投资企业工会组织具备《中华人民共和国民法通则》规定的法人条件的，报设区的市总工会或者省总工会依法办理法人资格登记后，取得社会团体法人资格，其法定代表人是工会主席。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_397580c0f0a6_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "外商投资企业工会组织具备《中华人民共和国民法通则》规定的法人条件的，报设区的市总工会或者省总工会依法办理法人资格登记后" && !excepted && (stage == 3) then some "取得社会团体法人资格，其法定代表人是工会主席" else none
theorem rule_397580c0f0a6_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_397580c0f0a6_5 s c e stage).isSome = true ↔
    s = true ∧ c "外商投资企业工会组织具备《中华人民共和国民法通则》规定的法人条件的，报设区的市总工会或者省总工会依法办理法人资格登记后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_397580c0f0a6_5, and_assoc, apply_ite Option.isSome]
example : check_397580c0f0a6_5 true (fun _ => true) false 3 = some "取得社会团体法人资格，其法定代表人是工会主席" := rfl
example : check_397580c0f0a6_5 true (fun _ => false) false 3 = none := rfl
example : check_397580c0f0a6_5 true (fun _ => true) true 3 = none := rfl
example : check_397580c0f0a6_5 true (fun _ => true) false 0 = none := rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十一条（节选）　失业人员领取失业保险金期间，其门诊医疗补助金按不低于本人领取失业保险金百分之六的标准，随失业保险金按月发放；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0bf2f3cfdc27_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "失业人员领取失业保险金期间" && !excepted && (stage == 2) then some "其门诊医疗补助金按不低于本人领取失业保险金百分之六的标准，随失业保险金按月发放" else none
theorem rule_0bf2f3cfdc27_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0bf2f3cfdc27_21 s c e stage).isSome = true ↔
    s = true ∧ c "失业人员领取失业保险金期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_0bf2f3cfdc27_21, and_assoc, apply_ite Option.isSome]
example : check_0bf2f3cfdc27_21 true (fun _ => true) false 2 = some "其门诊医疗补助金按不低于本人领取失业保险金百分之六的标准，随失业保险金按月发放" := rfl
example : check_0bf2f3cfdc27_21 true (fun _ => false) false 2 = none := rfl
example : check_0bf2f3cfdc27_21 true (fun _ => true) true 2 = none := rfl
example : check_0bf2f3cfdc27_21 true (fun _ => true) false 0 = none := rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第二十五条（节选）　用人单位违反本条例规定，侵害女职工合法权益的，女职工可以依法投诉、举报、申诉，依法向劳动人事争议调解仲裁机构申请调解仲裁，对仲裁裁决不服的，依法向人民法院提起诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6c1afcf18f76_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位违反本条例规定，侵害女职工合法权益的，女职工可以依法投诉、举报、申诉，依法向劳动人事争议调解仲裁机构申请调解仲裁，对仲裁裁决不服的" && !excepted && true then some "依法向人民法院提起诉讼" else none
theorem rule_6c1afcf18f76_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6c1afcf18f76_25 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位违反本条例规定，侵害女职工合法权益的，女职工可以依法投诉、举报、申诉，依法向劳动人事争议调解仲裁机构申请调解仲裁，对仲裁裁决不服的" = true ∧ e = false := by
  simp [check_6c1afcf18f76_25, and_assoc, apply_ite Option.isSome]
example : check_6c1afcf18f76_25 true (fun _ => true) false 0 = some "依法向人民法院提起诉讼" := rfl
example : check_6c1afcf18f76_25 true (fun _ => false) false 0 = none := rfl
example : check_6c1afcf18f76_25 true (fun _ => true) true 0 = none := rfl
example : check_6c1afcf18f76_25 false (fun _ => true) false 1 = none := rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十四条（节选）　县级以上地方人民政府提供免费婚检服务，鼓励男女双方在结婚登记前，共同进行婚前医学检查或者相关健康体检。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6b6067f62677_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上地方人民政府提供免费婚检服务，鼓励男女双方在结婚登记前" && !excepted && (stage == 1) then some "共同进行婚前医学检查或者相关健康体检" else none
theorem rule_6b6067f62677_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6b6067f62677_24 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上地方人民政府提供免费婚检服务，鼓励男女双方在结婚登记前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_6b6067f62677_24, and_assoc, apply_ite Option.isSome]
example : check_6b6067f62677_24 true (fun _ => true) false 1 = some "共同进行婚前医学检查或者相关健康体检" := rfl
example : check_6b6067f62677_24 true (fun _ => false) false 1 = none := rfl
example : check_6b6067f62677_24 true (fun _ => true) true 1 = none := rfl
example : check_6b6067f62677_24 true (fun _ => true) false 0 = none := rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第三十条（节选）　国家和省确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，应当委托相应资质的城乡规划编制单位出具选址可行性论证报告后，由城乡规划主管部门组织论证，确定是否核发项目选址意见书。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8bb9819fece5_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "国家和省确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，应当委托相应资质的城乡规划编制单位出具选址可行性论证报告后" && !excepted && (stage == 3) then some "由城乡规划主管部门组织论证，确定是否核发项目选址意见书" else none
theorem rule_8bb9819fece5_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8bb9819fece5_30 s c e stage).isSome = true ↔
    s = true ∧ c "国家和省确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，应当委托相应资质的城乡规划编制单位出具选址可行性论证报告后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_8bb9819fece5_30, and_assoc, apply_ite Option.isSome]
example : check_8bb9819fece5_30 true (fun _ => true) false 3 = some "由城乡规划主管部门组织论证，确定是否核发项目选址意见书" := rfl
example : check_8bb9819fece5_30 true (fun _ => false) false 3 = none := rfl
example : check_8bb9819fece5_30 true (fun _ => true) true 3 = none := rfl
example : check_8bb9819fece5_30 true (fun _ => true) false 0 = none := rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十四条（节选）　基层工会组织具备《中华人民共和国民法典》规定的法人条件的，依法办理法人资格登记后，取得社会团体法人资格。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e6a3cf3b0c02_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备《中华人民共和国民法典》规定的法人条件的，依法办理法人资格登记后" && !excepted && (stage == 3) then some "取得社会团体法人资格" else none
theorem rule_e6a3cf3b0c02_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e6a3cf3b0c02_14 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备《中华人民共和国民法典》规定的法人条件的，依法办理法人资格登记后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_e6a3cf3b0c02_14, and_assoc, apply_ite Option.isSome]
example : check_e6a3cf3b0c02_14 true (fun _ => true) false 3 = some "取得社会团体法人资格" := rfl
example : check_e6a3cf3b0c02_14 true (fun _ => false) false 3 = none := rfl
example : check_e6a3cf3b0c02_14 true (fun _ => true) true 3 = none := rfl
example : check_e6a3cf3b0c02_14 true (fun _ => true) false 0 = none := rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第十一条（节选）　主管机关应当在申请举行集会、游行、示威日期的二日前，作出许可或不许可的书面决定，逾期不作决定的，视为许可；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1f0192212018_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "主管机关应当在申请举行集会、游行、示威日期的二日前，作出许可或不许可的书面决定，逾期不作决定的" && !excepted && true then some "视为许可" else none
theorem rule_1f0192212018_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1f0192212018_11 s c e stage).isSome = true ↔
    s = true ∧ c "主管机关应当在申请举行集会、游行、示威日期的二日前，作出许可或不许可的书面决定，逾期不作决定的" = true ∧ e = false := by
  simp [check_1f0192212018_11, and_assoc, apply_ite Option.isSome]
example : check_1f0192212018_11 true (fun _ => true) false 0 = some "视为许可" := rfl
example : check_1f0192212018_11 true (fun _ => false) false 0 = none := rfl
example : check_1f0192212018_11 true (fun _ => true) true 0 = none := rfl
example : check_1f0192212018_11 false (fun _ => true) false 1 = none := rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十八条（节选）　选举居民委员会，采取全体有选举权的居民选举方式的，有选民的过半数参加投票，选举有效；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0e1c11fbaba7_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "选举居民委员会，采取全体有选举权的居民选举方式的" && !excepted && true then some "有选民的过半数参加投票，选举有效" else none
theorem rule_0e1c11fbaba7_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0e1c11fbaba7_28 s c e stage).isSome = true ↔
    s = true ∧ c "选举居民委员会，采取全体有选举权的居民选举方式的" = true ∧ e = false := by
  simp [check_0e1c11fbaba7_28, and_assoc, apply_ite Option.isSome]
example : check_0e1c11fbaba7_28 true (fun _ => true) false 0 = some "有选民的过半数参加投票，选举有效" := rfl
example : check_0e1c11fbaba7_28 true (fun _ => false) false 0 = none := rfl
example : check_0e1c11fbaba7_28 true (fun _ => true) true 0 = none := rfl
example : check_0e1c11fbaba7_28 false (fun _ => true) false 1 = none := rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十四条（节选）　台湾学生修业期满，按教学计划完成所修课程、成绩合格的，准予毕业，发给毕业证书。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_51b8f05c8d4d_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "台湾学生修业期满，按教学计划完成所修课程、成绩合格的" && !excepted && true then some "准予毕业，发给毕业证书" else none
theorem rule_51b8f05c8d4d_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_51b8f05c8d4d_14 s c e stage).isSome = true ↔
    s = true ∧ c "台湾学生修业期满，按教学计划完成所修课程、成绩合格的" = true ∧ e = false := by
  simp [check_51b8f05c8d4d_14, and_assoc, apply_ite Option.isSome]
example : check_51b8f05c8d4d_14 true (fun _ => true) false 0 = some "准予毕业，发给毕业证书" := rfl
example : check_51b8f05c8d4d_14 true (fun _ => false) false 0 = none := rfl
example : check_51b8f05c8d4d_14 true (fun _ => true) true 0 = none := rfl
example : check_51b8f05c8d4d_14 false (fun _ => true) false 1 = none := rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十五条（节选）　退役大学生士兵复学、升学和转专业的，享受国家和本省规定的免试、加分和减免学费等相关优惠政策。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e28281b09d7b_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "退役大学生士兵复学、升学和转专业的" && !excepted && true then some "享受国家和本省规定的免试、加分和减免学费等相关优惠政策" else none
theorem rule_e28281b09d7b_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e28281b09d7b_45 s c e stage).isSome = true ↔
    s = true ∧ c "退役大学生士兵复学、升学和转专业的" = true ∧ e = false := by
  simp [check_e28281b09d7b_45, and_assoc, apply_ite Option.isSome]
example : check_e28281b09d7b_45 true (fun _ => true) false 0 = some "享受国家和本省规定的免试、加分和减免学费等相关优惠政策" := rfl
example : check_e28281b09d7b_45 true (fun _ => false) false 0 = none := rfl
example : check_e28281b09d7b_45 true (fun _ => true) true 0 = none := rfl
example : check_e28281b09d7b_45 false (fun _ => true) false 1 = none := rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十二条（节选）　台湾同胞将在我省投资经营所得的利润捐赠兴办公益事业的，在报经税务部门批准后，可退还捐赠部分已缴纳的所得税款。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7cdcbcab7822_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "台湾同胞将在我省投资经营所得的利润捐赠兴办公益事业的，在报经税务部门批准后" && !excepted && (stage == 3) then some "可退还捐赠部分已缴纳的所得税款" else none
theorem rule_7cdcbcab7822_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7cdcbcab7822_12 s c e stage).isSome = true ↔
    s = true ∧ c "台湾同胞将在我省投资经营所得的利润捐赠兴办公益事业的，在报经税务部门批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_7cdcbcab7822_12, and_assoc, apply_ite Option.isSome]
example : check_7cdcbcab7822_12 true (fun _ => true) false 3 = some "可退还捐赠部分已缴纳的所得税款" := rfl
example : check_7cdcbcab7822_12 true (fun _ => false) false 3 = none := rfl
example : check_7cdcbcab7822_12 true (fun _ => true) true 3 = none := rfl
example : check_7cdcbcab7822_12 true (fun _ => true) false 0 = none := rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十二条（节选）　采用不确定候选人方式选举的，登记参加选举的村民过半数参加投票，选举有效；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ef70b5ebcc81_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采用不确定候选人方式选举的" && !excepted && true then some "登记参加选举的村民过半数参加投票，选举有效" else none
theorem rule_ef70b5ebcc81_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ef70b5ebcc81_22 s c e stage).isSome = true ↔
    s = true ∧ c "采用不确定候选人方式选举的" = true ∧ e = false := by
  simp [check_ef70b5ebcc81_22, and_assoc, apply_ite Option.isSome]
example : check_ef70b5ebcc81_22 true (fun _ => true) false 0 = some "登记参加选举的村民过半数参加投票，选举有效" := rfl
example : check_ef70b5ebcc81_22 true (fun _ => false) false 0 = none := rfl
example : check_ef70b5ebcc81_22 true (fun _ => true) true 0 = none := rfl
example : check_ef70b5ebcc81_22 false (fun _ => true) false 1 = none := rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十六条（节选）　无法除害处理的，责令停止调运、改变用途、控制使用或者就地销毁。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cdf282c000bd_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无法除害处理的" && !excepted && true then some "责令停止调运、改变用途、控制使用或者就地销毁" else none
theorem rule_cdf282c000bd_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cdf282c000bd_26 s c e stage).isSome = true ↔
    s = true ∧ c "无法除害处理的" = true ∧ e = false := by
  simp [check_cdf282c000bd_26, and_assoc, apply_ite Option.isSome]
example : check_cdf282c000bd_26 true (fun _ => true) false 0 = some "责令停止调运、改变用途、控制使用或者就地销毁" := rfl
example : check_cdf282c000bd_26 true (fun _ => false) false 0 = none := rfl
example : check_cdf282c000bd_26 true (fun _ => true) true 0 = none := rfl
example : check_cdf282c000bd_26 false (fun _ => true) false 1 = none := rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十八条（节选）　施工结束后，建设单位应当及时回收或者销毁用毕的松木材料，不得随意弃置。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cdf282c000bd_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "施工结束后" && !excepted && (stage == 3) then some "建设单位应当及时回收或者销毁用毕的松木材料，不得随意弃置" else none
theorem rule_cdf282c000bd_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cdf282c000bd_28 s c e stage).isSome = true ↔
    s = true ∧ c "施工结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_cdf282c000bd_28, and_assoc, apply_ite Option.isSome]
example : check_cdf282c000bd_28 true (fun _ => true) false 3 = some "建设单位应当及时回收或者销毁用毕的松木材料，不得随意弃置" := rfl
example : check_cdf282c000bd_28 true (fun _ => false) false 3 = none := rfl
example : check_cdf282c000bd_28 true (fun _ => true) true 3 = none := rfl
example : check_cdf282c000bd_28 true (fun _ => true) false 0 = none := rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十七条（节选）　四至载明的地物标不明确的，按四至载明的最近的地物标确定四至；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d05489d519a_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "四至载明的地物标不明确的" && !excepted && true then some "按四至载明的最近的地物标确定四至" else none
theorem rule_4d05489d519a_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d05489d519a_17 s c e stage).isSome = true ↔
    s = true ∧ c "四至载明的地物标不明确的" = true ∧ e = false := by
  simp [check_4d05489d519a_17, and_assoc, apply_ite Option.isSome]
example : check_4d05489d519a_17 true (fun _ => true) false 0 = some "按四至载明的最近的地物标确定四至" := rfl
example : check_4d05489d519a_17 true (fun _ => false) false 0 = none := rfl
example : check_4d05489d519a_17 true (fun _ => true) true 0 = none := rfl
example : check_4d05489d519a_17 false (fun _ => true) false 1 = none := rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十八条（节选）　盗伐毛竹的，没收盗伐的毛竹或者变卖所得，并处盗伐毛竹价值三倍的罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_16e65e9f344c_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "盗伐毛竹的" && !excepted && true then some "没收盗伐的毛竹或者变卖所得，并处盗伐毛竹价值三倍的罚款" else none
theorem rule_16e65e9f344c_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_16e65e9f344c_38 s c e stage).isSome = true ↔
    s = true ∧ c "盗伐毛竹的" = true ∧ e = false := by
  simp [check_16e65e9f344c_38, and_assoc, apply_ite Option.isSome]
example : check_16e65e9f344c_38 true (fun _ => true) false 0 = some "没收盗伐的毛竹或者变卖所得，并处盗伐毛竹价值三倍的罚款" := rfl
example : check_16e65e9f344c_38 true (fun _ => false) false 0 = none := rfl
example : check_16e65e9f344c_38 true (fun _ => true) true 0 = none := rfl
example : check_16e65e9f344c_38 false (fun _ => true) false 1 = none := rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十五条（节选）　违反本条例规定，不受理林农投诉、不按照规定转送投诉的，或者在法定期限内不予办理的，对直接负责的主管人员和其他直接责任人员给予行政处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_16e65e9f344c_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定，不受理林农投诉、不按照规定转送投诉的，或者在法定期限内不予办理的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员给予行政处分" else none
theorem rule_16e65e9f344c_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_16e65e9f344c_45 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定，不受理林农投诉、不按照规定转送投诉的，或者在法定期限内不予办理的" = true ∧ e = false := by
  simp [check_16e65e9f344c_45, and_assoc, apply_ite Option.isSome]
example : check_16e65e9f344c_45 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员给予行政处分" := rfl
example : check_16e65e9f344c_45 true (fun _ => false) false 0 = none := rfl
example : check_16e65e9f344c_45 true (fun _ => true) true 0 = none := rfl
example : check_16e65e9f344c_45 false (fun _ => true) false 1 = none := rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第十二条（节选）　按照水资源优化配置和防灾减灾要求，县级以上地方人民政府认为需要调整水库等水利工程原有功能的，或者水利工程所有者认为需要调整原有功能的，应当组织技术论证，在征求有关部门和利害关系人意见后，提出调整方案，并按照规定报请批准。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9d12f80c5e90_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "按照水资源优化配置和防灾减灾要求，县级以上地方人民政府认为需要调整水库等水利工程原有功能的，或者水利工程所有者认为需要调整原有功能的，应当组织技术论证，在征求有关部门和利害关系人意见后" && !excepted && (stage == 3) then some "提出调整方案，并按照规定报请批准" else none
theorem rule_9d12f80c5e90_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9d12f80c5e90_12 s c e stage).isSome = true ↔
    s = true ∧ c "按照水资源优化配置和防灾减灾要求，县级以上地方人民政府认为需要调整水库等水利工程原有功能的，或者水利工程所有者认为需要调整原有功能的，应当组织技术论证，在征求有关部门和利害关系人意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_9d12f80c5e90_12, and_assoc, apply_ite Option.isSome]
example : check_9d12f80c5e90_12 true (fun _ => true) false 3 = some "提出调整方案，并按照规定报请批准" := rfl
example : check_9d12f80c5e90_12 true (fun _ => false) false 3 = none := rfl
example : check_9d12f80c5e90_12 true (fun _ => true) true 3 = none := rfl
example : check_9d12f80c5e90_12 true (fun _ => true) false 0 = none := rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第四十条（节选）　县级以上地方人民政府水行政主管部门或者其他依照本条例规定行使水土保持相关职责的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b2492101078_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县级以上地方人民政府水行政主管部门或者其他依照本条例规定行使水土保持相关职责的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_2b2492101078_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b2492101078_40 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上地方人民政府水行政主管部门或者其他依照本条例规定行使水土保持相关职责的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的" = true ∧ e = false := by
  simp [check_2b2492101078_40, and_assoc, apply_ite Option.isSome]
example : check_2b2492101078_40 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_2b2492101078_40 true (fun _ => false) false 0 = none := rfl
example : check_2b2492101078_40 true (fun _ => true) true 0 = none := rfl
example : check_2b2492101078_40 false (fun _ => true) false 1 = none := rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第四十一条（节选）　因违法超限受到行政处罚的，当事人在法定期限内不申请行政复议或者提起行政诉讼，又不履行行政处罚决定的，交通运输综合执法机构依法申请人民法院强制执行。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a068e8f87dec_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因违法超限受到行政处罚的，当事人在法定期限内不申请行政复议或者提起行政诉讼，又不履行行政处罚决定的" && !excepted && true then some "交通运输综合执法机构依法申请人民法院强制执行" else none
theorem rule_a068e8f87dec_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a068e8f87dec_41 s c e stage).isSome = true ↔
    s = true ∧ c "因违法超限受到行政处罚的，当事人在法定期限内不申请行政复议或者提起行政诉讼，又不履行行政处罚决定的" = true ∧ e = false := by
  simp [check_a068e8f87dec_41, and_assoc, apply_ite Option.isSome]
example : check_a068e8f87dec_41 true (fun _ => true) false 0 = some "交通运输综合执法机构依法申请人民法院强制执行" := rfl
example : check_a068e8f87dec_41 true (fun _ => false) false 0 = none := rfl
example : check_a068e8f87dec_41 true (fun _ => true) true 0 = none := rfl
example : check_a068e8f87dec_41 false (fun _ => true) false 1 = none := rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第八十五条（节选）　业主违反本条例规定，无正当理由拒不交纳物业服务费，且拒不履行经人民法院司法确认的调解协议，或者拒不履行人民法院生效判决的，作为失信行为记入个人征信系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_52156570acf2_85 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "业主违反本条例规定，无正当理由拒不交纳物业服务费，且拒不履行经人民法院司法确认的调解协议，或者拒不履行人民法院生效判决的" && !excepted && true then some "作为失信行为记入个人征信系统" else none
theorem rule_52156570acf2_85 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_52156570acf2_85 s c e stage).isSome = true ↔
    s = true ∧ c "业主违反本条例规定，无正当理由拒不交纳物业服务费，且拒不履行经人民法院司法确认的调解协议，或者拒不履行人民法院生效判决的" = true ∧ e = false := by
  simp [check_52156570acf2_85, and_assoc, apply_ite Option.isSome]
example : check_52156570acf2_85 true (fun _ => true) false 0 = some "作为失信行为记入个人征信系统" := rfl
example : check_52156570acf2_85 true (fun _ => false) false 0 = none := rfl
example : check_52156570acf2_85 true (fun _ => true) true 0 = none := rfl
example : check_52156570acf2_85 false (fun _ => true) false 1 = none := rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十四条（节选）　不符合条件的，发出书面整改通知。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c4cdc9040c4a_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不符合条件的" && !excepted && true then some "发出书面整改通知" else none
theorem rule_c4cdc9040c4a_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c4cdc9040c4a_14 s c e stage).isSome = true ↔
    s = true ∧ c "不符合条件的" = true ∧ e = false := by
  simp [check_c4cdc9040c4a_14, and_assoc, apply_ite Option.isSome]
example : check_c4cdc9040c4a_14 true (fun _ => true) false 0 = some "发出书面整改通知" := rfl
example : check_c4cdc9040c4a_14 true (fun _ => false) false 0 = none := rfl
example : check_c4cdc9040c4a_14 true (fun _ => true) true 0 = none := rfl
example : check_c4cdc9040c4a_14 false (fun _ => true) false 1 = none := rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十八条（节选）　献血者累计献血量未达到八百毫升的，按本人献血量的三倍享受免费用血；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_87af5dab2e76_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "献血者累计献血量未达到八百毫升的" && !excepted && true then some "按本人献血量的三倍享受免费用血" else none
theorem rule_87af5dab2e76_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_87af5dab2e76_18 s c e stage).isSome = true ↔
    s = true ∧ c "献血者累计献血量未达到八百毫升的" = true ∧ e = false := by
  simp [check_87af5dab2e76_18, and_assoc, apply_ite Option.isSome]
example : check_87af5dab2e76_18 true (fun _ => true) false 0 = some "按本人献血量的三倍享受免费用血" := rfl
example : check_87af5dab2e76_18 true (fun _ => false) false 0 = none := rfl
example : check_87af5dab2e76_18 true (fun _ => true) true 0 = none := rfl
example : check_87af5dab2e76_18 false (fun _ => true) false 1 = none := rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第六十条（节选）　经法制审核后，行政执法机关的主要负责人对重大执法决定负责；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_10af3cef6da8_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "经法制审核后" && !excepted && (stage == 3) then some "行政执法机关的主要负责人对重大执法决定负责" else none
theorem rule_10af3cef6da8_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_10af3cef6da8_60 s c e stage).isSome = true ↔
    s = true ∧ c "经法制审核后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_10af3cef6da8_60, and_assoc, apply_ite Option.isSome]
example : check_10af3cef6da8_60 true (fun _ => true) false 3 = some "行政执法机关的主要负责人对重大执法决定负责" := rfl
example : check_10af3cef6da8_60 true (fun _ => false) false 3 = none := rfl
example : check_10af3cef6da8_60 true (fun _ => true) true 3 = none := rfl
example : check_10af3cef6da8_60 true (fun _ => true) false 0 = none := rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第十四条（节选）　移送案件结案后，移送机关和接受移送机关应分别做好案件材料的归档工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8651ef4bffe6_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "移送案件结案后" && !excepted && (stage == 3) then some "移送机关和接受移送机关应分别做好案件材料的归档工作" else none
theorem rule_8651ef4bffe6_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8651ef4bffe6_14 s c e stage).isSome = true ↔
    s = true ∧ c "移送案件结案后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_8651ef4bffe6_14, and_assoc, apply_ite Option.isSome]
example : check_8651ef4bffe6_14 true (fun _ => true) false 3 = some "移送机关和接受移送机关应分别做好案件材料的归档工作" := rfl
example : check_8651ef4bffe6_14 true (fun _ => false) false 3 = none := rfl
example : check_8651ef4bffe6_14 true (fun _ => true) true 3 = none := rfl
example : check_8651ef4bffe6_14 true (fun _ => true) false 0 = none := rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第十二条（节选）　进出口苗种、亲体的，经省人民政府渔业行政主管部门核准后，依法办理进出口手续。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5620425e5eb3_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "进出口苗种、亲体的，经省人民政府渔业行政主管部门核准后" && !excepted && (stage == 3) then some "依法办理进出口手续" else none
theorem rule_5620425e5eb3_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5620425e5eb3_12 s c e stage).isSome = true ↔
    s = true ∧ c "进出口苗种、亲体的，经省人民政府渔业行政主管部门核准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5620425e5eb3_12, and_assoc, apply_ite Option.isSome]
example : check_5620425e5eb3_12 true (fun _ => true) false 3 = some "依法办理进出口手续" := rfl
example : check_5620425e5eb3_12 true (fun _ => false) false 3 = none := rfl
example : check_5620425e5eb3_12 true (fun _ => true) true 3 = none := rfl
example : check_5620425e5eb3_12 true (fun _ => true) false 0 = none := rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十九条（节选）　违反本条例第十一条、第十二条规定，未按要求建设专用地震监测台网或者未设置强震动监测设施的，由县级以上地方人民政府负责管理地震工作的部门或者机构责令限期改正，采取相应的补救措施;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_184ed64d7549_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第十一条、第十二条规定，未按要求建设专用地震监测台网或者未设置强震动监测设施的" && !excepted && true then some "由县级以上地方人民政府负责管理地震工作的部门或者机构责令限期改正，采取相应的补救措施" else none
theorem rule_184ed64d7549_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_184ed64d7549_49 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第十一条、第十二条规定，未按要求建设专用地震监测台网或者未设置强震动监测设施的" = true ∧ e = false := by
  simp [check_184ed64d7549_49, and_assoc, apply_ite Option.isSome]
example : check_184ed64d7549_49 true (fun _ => true) false 0 = some "由县级以上地方人民政府负责管理地震工作的部门或者机构责令限期改正，采取相应的补救措施" := rfl
example : check_184ed64d7549_49 true (fun _ => false) false 0 = none := rfl
example : check_184ed64d7549_49 true (fun _ => true) true 0 = none := rfl
example : check_184ed64d7549_49 false (fun _ => true) false 1 = none := rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十六条（节选）　县级以上人大常委会审查决算草案和决算报告时，县级以上人大财经委负责提出关于决算草案的审查结果报告。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d4eef2272051_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "县级以上人大常委会审查决算草案和决算报告时" && !excepted && (stage == 2) then some "县级以上人大财经委负责提出关于决算草案的审查结果报告" else none
theorem rule_d4eef2272051_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d4eef2272051_36 s c e stage).isSome = true ↔
    s = true ∧ c "县级以上人大常委会审查决算草案和决算报告时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_d4eef2272051_36, and_assoc, apply_ite Option.isSome]
example : check_d4eef2272051_36 true (fun _ => true) false 2 = some "县级以上人大财经委负责提出关于决算草案的审查结果报告" := rfl
example : check_d4eef2272051_36 true (fun _ => false) false 2 = none := rfl
example : check_d4eef2272051_36 true (fun _ => true) true 2 = none := rfl
example : check_d4eef2272051_36 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
