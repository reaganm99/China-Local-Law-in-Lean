import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二十七条（节选）　案件复杂确需延长期限的，经管理专利工作的部门负责人批准，最多可以延长一个月。
可选决策程序
-/
def check_a8fc664d59d5_27 : Rule := ⟨"案件复杂确需延长期限的，经管理专利工作的部门负责人批准，最多", some "经管理专利工作的部门负责人批准", none, .decision, "延长", "一个月"⟩
theorem rule_a8fc664d59d5_27 (e : Evidence) (c : Claim) :
    review check_a8fc664d59d5_27 e c = .supported ↔ supported check_a8fc664d59d5_27 e c :=
  supported_iff check_a8fc664d59d5_27 e c
example : tests check_a8fc664d59d5_27 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二十八条（节选）　管理专利工作的部门可以根据案情需要或者当事人的申请，委托专业机构进行专利技术鉴定。
可选委托、授权及邀请
-/
def check_a8fc664d59d5_28 : Rule := ⟨"管理专利工作的部门", none, some "根据案情需要或者当事人的申请", .entrust, "委托", "专业机构进行专利技术鉴定"⟩
theorem rule_a8fc664d59d5_28 (e : Evidence) (c : Claim) :
    review check_a8fc664d59d5_28 e c = .supported ↔ supported check_a8fc664d59d5_28 e c :=
  supported_iff check_a8fc664d59d5_28 e c
example : tests check_a8fc664d59d5_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二十九条（节选）　对于涉外或者行为发生地涉及两个以上行政区域的专利侵权纠纷、假冒专利案件，县级以上人民政府管理专利工作的部门可以报请上级人民政府管理专利工作的部门处理。
可选申请及提议
-/
def check_a8fc664d59d5_29 : Rule := ⟨"对于涉外或者行为发生地涉及两个以上行政区域的专利侵权纠纷、假冒专利案件，县级以上人民政府管理专利工作的部门", none, none, .request, "报请", "上级人民政府管理专利工作的部门处理"⟩
theorem rule_a8fc664d59d5_29 (e : Evidence) (c : Claim) :
    review check_a8fc664d59d5_29 e c = .supported ↔ supported check_a8fc664d59d5_29 e c :=
  supported_iff check_a8fc664d59d5_29 e c
example : tests check_a8fc664d59d5_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十四条（节选）　乡镇人民代表大会举行会议时，根据工作需要可以设立预算审查委员会、议案审查委员会，
可选组织及规划
-/
def check_1c91a4cc3275_14 : Rule := ⟨"乡镇人民代表大会举行会议时，根据工作需要", some "根据工作需要", none, .organization, "设立", "预算审查委员会、议案审查委员会"⟩
theorem rule_1c91a4cc3275_14 (e : Evidence) (c : Claim) :
    review check_1c91a4cc3275_14 e c = .supported ↔ supported check_1c91a4cc3275_14 e c :=
  supported_iff check_1c91a4cc3275_14 e c
example : tests check_1c91a4cc3275_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十四条（节选）　乡镇人民代表大会主席可以列席所属的县级人民代表大会常务委员会会议；
可选议事与提交程序
-/
def check_1c91a4cc3275_44 : Rule := ⟨"乡镇人民代表大会主席", none, none, .convene, "列席", "所属的县级人民代表大会常务委员会会议"⟩
theorem rule_1c91a4cc3275_44 (e : Evidence) (c : Claim) :
    review check_1c91a4cc3275_44 e c = .supported ↔ supported check_1c91a4cc3275_44 e c :=
  supported_iff check_1c91a4cc3275_44 e c
example : tests check_1c91a4cc3275_44 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第六条（节选）　有特殊需要的时候，可以临时召集会议。
可选议事与提交程序
-/
def check_98e040e8498d_6 : Rule := ⟨"有特殊需要的时候，", none, some "临时", .convene, "召集", "会议"⟩
theorem rule_98e040e8498d_6 (e : Evidence) (c : Claim) :
    review check_98e040e8498d_6 e c = .supported ↔ supported check_98e040e8498d_6 e c :=
  supported_iff check_98e040e8498d_6 e c
example : tests check_98e040e8498d_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十三条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_98e040e8498d_13 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_98e040e8498d_13 (e : Evidence) (c : Claim) :
    review check_98e040e8498d_13 e c = .supported ↔ supported check_98e040e8498d_13 e c :=
  supported_iff check_98e040e8498d_13 e c
example : tests check_98e040e8498d_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十六条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_98e040e8498d_16 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_98e040e8498d_16 (e : Evidence) (c : Claim) :
    review check_98e040e8498d_16 e c = .supported ↔ supported check_98e040e8498d_16 e c :=
  supported_iff check_98e040e8498d_16 e c
example : tests check_98e040e8498d_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_98e040e8498d_24 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_98e040e8498d_24 (e : Evidence) (c : Claim) :
    review check_98e040e8498d_24 e c = .supported ↔ supported check_98e040e8498d_24 e c :=
  supported_iff check_98e040e8498d_24 e c
example : tests check_98e040e8498d_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十七条（节选）　主任会议可以根据工作报告中的建议、常务委员会组成人员的审议意见，提出有关地方性法规问题或者重大问题的决定的议案，
可选申请及提议
-/
def check_98e040e8498d_37 : Rule := ⟨"主任会议", none, some "根据工作报告中的建议、常务委员会组成人员的审议意见", .request, "提出", "有关地方性法规问题或者重大问题的决定的议案"⟩
theorem rule_98e040e8498d_37 (e : Evidence) (c : Claim) :
    review check_98e040e8498d_37 e c = .supported ↔ supported check_98e040e8498d_37 e c :=
  supported_iff check_98e040e8498d_37 e c
example : tests check_98e040e8498d_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十三条（节选）　专门委员会审议的时候，可以邀请提案人列席会议、发表意见。
可选委托、授权及邀请
-/
def check_12b985e4e692_23 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议、发表意见"⟩
theorem rule_12b985e4e692_23 (e : Evidence) (c : Claim) :
    review check_12b985e4e692_23 e c = .supported ↔ supported check_12b985e4e692_23 e c :=
  supported_iff check_12b985e4e692_23 e c
example : tests check_12b985e4e692_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十九条（节选）　省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_12b985e4e692_29 : Rule := ⟨"省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_12b985e4e692_29 (e : Evidence) (c : Claim) :
    review check_12b985e4e692_29 e c = .supported ↔ supported check_12b985e4e692_29 e c :=
  supported_iff check_12b985e4e692_29 e c
example : tests check_12b985e4e692_29 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十三条（节选）　县级以上人民政府选聘的从事科技成果转化服务活动的科技特派员，可以取得技术服务报酬、创办企业或者从企业获得股权、期权和分红。
可选办理方式
-/
def check_b231509666f4_23 : Rule := ⟨"县级以上人民政府选聘的从事科技成果转化服务活动的科技特派员，", none, none, .method, "取得", "技术服务报酬、创办企业或者从企业获得股权、期权和分红"⟩
theorem rule_b231509666f4_23 (e : Evidence) (c : Claim) :
    review check_b231509666f4_23 e c = .supported ↔ supported check_b231509666f4_23 e c :=
  supported_iff check_b231509666f4_23 e c
example : tests check_b231509666f4_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第十七条（节选）　公共图书馆分馆或者基层服务点可以利用其他现有建筑或者与其他文化设施合建。
可选办理方式
-/
def check_096982c4a34c_17 : Rule := ⟨"公共图书馆分馆或者基层服务点", none, none, .method, "利用", "其他现有建筑或者与其他文化设施合建"⟩
theorem rule_096982c4a34c_17 (e : Evidence) (c : Claim) :
    review check_096982c4a34c_17 e c = .supported ↔ supported check_096982c4a34c_17 e c :=
  supported_iff check_096982c4a34c_17 e c
example : tests check_096982c4a34c_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十八条（节选）　有条件的地区可以单独设立少年儿童图书馆。
可选组织及规划
-/
def check_096982c4a34c_28 : Rule := ⟨"有条件的地区", none, some "单独", .organization, "设立", "少年儿童图书馆"⟩
theorem rule_096982c4a34c_28 (e : Evidence) (c : Claim) :
    review check_096982c4a34c_28 e c = .supported ↔ supported check_096982c4a34c_28 e c :=
  supported_iff check_096982c4a34c_28 e c
example : tests check_096982c4a34c_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十五条（节选）　技术等级为三级、四级的农村公路可以直接进行施工图设计。
可选办理方式
-/
def check_85b302223cfa_15 : Rule := ⟨"技术等级为三级、四级的农村公路", none, some "直接", .method, "进行", "施工图设计"⟩
theorem rule_85b302223cfa_15 (e : Evidence) (c : Claim) :
    review check_85b302223cfa_15 e c = .supported ↔ supported check_85b302223cfa_15 e c :=
  supported_iff check_85b302223cfa_15 e c
example : tests check_85b302223cfa_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第八十条（节选）　县级以上人民政府可以依据本条例的规定，制定相关管理办法。
可选组织及规划
-/
def check_85b302223cfa_80 : Rule := ⟨"县级以上人民政府", none, some "依据本条例的规定", .organization, "制定", "相关管理办法"⟩
theorem rule_85b302223cfa_80 (e : Evidence) (c : Claim) :
    review check_85b302223cfa_80 e c = .supported ↔ supported check_85b302223cfa_80 e c :=
  supported_iff check_85b302223cfa_80 e c
example : tests check_85b302223cfa_80 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十七条（节选）　支持兰白自创区培育发展高新技术企业，对符合培育条件的企业可以按照规定给予奖励、补助。
可选办理方式
-/
def check_32685eeb93e6_17 : Rule := ⟨"支持兰白自创区培育发展高新技术企业，对符合培育条件的企业", none, some "按照规定", .method, "给予", "奖励、补助"⟩
theorem rule_32685eeb93e6_17 (e : Evidence) (c : Claim) :
    review check_32685eeb93e6_17 e c = .supported ↔ supported check_32685eeb93e6_17 e c :=
  supported_iff check_32685eeb93e6_17 e c
example : tests check_32685eeb93e6_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三十三条（节选）　超过基本水量部分，可以实行阶梯水价。
可选办理方式
-/
def check_8a8a1fd97796_33 : Rule := ⟨"超过基本水量部分，", none, none, .method, "实行", "阶梯水价"⟩
theorem rule_8a8a1fd97796_33 (e : Evidence) (c : Claim) :
    review check_8a8a1fd97796_33 e c = .supported ↔ supported check_8a8a1fd97796_33 e c :=
  supported_iff check_8a8a1fd97796_33 e c
example : tests check_8a8a1fd97796_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第八条（节选）　县级以上人民政府有关部门在开展噪声污染防治监督管理时，对噪声污染可以自行组织监测，
可选组织及规划
-/
def check_cf53ef22d39b_8 : Rule := ⟨"县级以上人民政府有关部门在开展噪声污染防治监督管理时，对噪声污染", none, some "自行", .organization, "组织", "监测"⟩
theorem rule_cf53ef22d39b_8 (e : Evidence) (c : Claim) :
    review check_cf53ef22d39b_8 e c = .supported ↔ supported check_cf53ef22d39b_8 e c :=
  supported_iff check_cf53ef22d39b_8 e c
example : tests check_cf53ef22d39b_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第九条（节选）　省人民代表大会及其常务委员会可以根据改革发展需要，决定就特定事项在规定期限和范围内暂时调整或者暂时停止适用本级地方性法规的部分规定。
可选决策程序
-/
def check_32091514bb1a_9 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展需要", .decision, "决定", "就特定事项在规定期限和范围内暂时调整或者暂时停止适用本级地方性法规的部分规定"⟩
theorem rule_32091514bb1a_9 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_9 e c = .supported ↔ supported check_32091514bb1a_9 e c :=
  supported_iff check_32091514bb1a_9 e c
example : tests check_32091514bb1a_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十三条（节选）　设区的市、自治州、嘉峪关市可以建立区域协同立法工作机制。
可选组织及规划
-/
def check_32091514bb1a_13 : Rule := ⟨"设区的市、自治州、嘉峪关市", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_32091514bb1a_13 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_13 e c = .supported ↔ supported check_32091514bb1a_13 e c :=
  supported_iff check_32091514bb1a_13 e c
example : tests check_32091514bb1a_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十三条（节选）　省人民代表大会在法规案审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表意见进一步审议，
可选委托、授权及邀请
-/
def check_32091514bb1a_43 : Rule := ⟨"省人民代表大会在法规案审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表意见进一步审议"⟩
theorem rule_32091514bb1a_43 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_43 e c = .supported ↔ supported check_32091514bb1a_43 e c :=
  supported_iff check_32091514bb1a_43 e c
example : tests check_32091514bb1a_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十一条（节选）　对分歧意见较大的法规条款，可以组织分歧各方进行辩论。
可选组织及规划
-/
def check_32091514bb1a_51 : Rule := ⟨"对分歧意见较大的法规条款，", none, none, .organization, "组织", "分歧各方进行辩论"⟩
theorem rule_32091514bb1a_51 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_51 e c = .supported ↔ supported check_32091514bb1a_51 e c :=
  supported_iff check_32091514bb1a_51 e c
example : tests check_32091514bb1a_51 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十五条（节选）　法规草案表决稿交付省人民代表大会或者常务委员会会议表决前，代表大会主席团或者常务委员会主任会议根据会议审议情况，可以决定将个别意见分歧较大的重要条款提请省人民代表大会或者常务委员会会议单独表决。
可选决策程序
-/
def check_32091514bb1a_55 : Rule := ⟨"法规草案表决稿交付省人民代表大会或者常务委员会会议表决前，代表大会主席团或者常务委员会主任会议根据会议审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请省人民代表大会或者常务委员会会议单独表决"⟩
theorem rule_32091514bb1a_55 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_55 e c = .supported ↔ supported check_32091514bb1a_55 e c :=
  supported_iff check_32091514bb1a_55 e c
example : tests check_32091514bb1a_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十六条（节选）　对多部法规案中涉及同类事项的个别条款进行修改，一并提出法规案的，经省人民代表大会主席团或者常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_32091514bb1a_56 : Rule := ⟨"对多部法规案中涉及同类事项的个别条款进行修改，一并提出法规案的，经省人民代表大会主席团或者常务委员会主任会议决定，", none, none, .method, "合并", "表决"⟩
theorem rule_32091514bb1a_56 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_56 e c = .supported ↔ supported check_32091514bb1a_56 e c :=
  supported_iff check_32091514bb1a_56 e c
example : tests check_32091514bb1a_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十八条（节选）　对地方性法规只作局部内容修改或者对个别条款文字表述进行修改，且法规变动条款数量不多的，可以采用审议修正案并表决通过修改决定的形式进行修正。
可选办理方式
-/
def check_32091514bb1a_68 : Rule := ⟨"对地方性法规只作局部内容修改或者对个别条款文字表述进行修改，且法规变动条款数量不多的，", none, none, .method, "采用", "审议修正案并表决通过修改决定的形式进行修正"⟩
theorem rule_32091514bb1a_68 (e : Evidence) (c : Claim) :
    review check_32091514bb1a_68 e c = .supported ↔ supported check_32091514bb1a_68 e c :=
  supported_iff check_32091514bb1a_68 e c
example : tests check_32091514bb1a_68 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十六条（节选）　经批准设立的宗教院校，可以按照有关规定申请法人登记。
可选申请及提议
-/
def check_4bc68c1b298e_16 : Rule := ⟨"经批准设立的宗教院校，", none, some "按照有关规定", .request, "申请", "法人登记"⟩
theorem rule_4bc68c1b298e_16 (e : Evidence) (c : Claim) :
    review check_4bc68c1b298e_16 e c = .supported ↔ supported check_4bc68c1b298e_16 e c :=
  supported_iff check_4bc68c1b298e_16 e c
example : tests check_4bc68c1b298e_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第二十七条（节选）　运动员可以参加单项体育协会的注册，
可选议事与提交程序
-/
def check_a6347e270ec6_27 : Rule := ⟨"运动员", none, none, .convene, "参加", "单项体育协会的注册"⟩
theorem rule_a6347e270ec6_27 (e : Evidence) (c : Claim) :
    review check_a6347e270ec6_27 e c = .supported ↔ supported check_a6347e270ec6_27 e c :=
  supported_iff check_a6347e270ec6_27 e c
example : tests check_a6347e270ec6_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十二条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_e774851a4655_12 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_e774851a4655_12 (e : Evidence) (c : Claim) :
    review check_e774851a4655_12 e c = .supported ↔ supported check_e774851a4655_12 e c :=
  supported_iff check_e774851a4655_12 e c
example : tests check_e774851a4655_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十九条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议、决定情况的报告提请常务委员会审议。
可选决策程序
-/
def check_e774851a4655_19 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议、决定情况的报告提请常务委员会审议"⟩
theorem rule_e774851a4655_19 (e : Evidence) (c : Claim) :
    review check_e774851a4655_19 e c = .supported ↔ supported check_e774851a4655_19 e c :=
  supported_iff check_e774851a4655_19 e c
example : tests check_e774851a4655_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第三十六条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，
可选组织及规划
-/
def check_e774851a4655_36 : Rule := ⟨"常务委员会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_e774851a4655_36 (e : Evidence) (c : Claim) :
    review check_e774851a4655_36 e c = .supported ↔ supported check_e774851a4655_36 e c :=
  supported_iff check_e774851a4655_36 e c
example : tests check_e774851a4655_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十条（节选）　主任会议可以决定将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_e774851a4655_50 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_e774851a4655_50 (e : Evidence) (c : Claim) :
    review check_e774851a4655_50 e c = .supported ↔ supported check_e774851a4655_50 e c :=
  supported_iff check_e774851a4655_50 e c
example : tests check_e774851a4655_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十二条（节选）　常务委员会开展专题询问前，主任会议或者有关专门委员会、常务委员会有关工作机构可以组织开展专题调查研究，
可选组织及规划
-/
def check_e774851a4655_62 : Rule := ⟨"常务委员会开展专题询问前，主任会议或者有关专门委员会、常务委员会有关工作机构", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_e774851a4655_62 (e : Evidence) (c : Claim) :
    review check_e774851a4655_62 e c = .supported ↔ supported check_e774851a4655_62 e c :=
  supported_iff check_e774851a4655_62 e c
example : tests check_e774851a4655_62 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十三条（节选）　必要时，主任会议可以决定开展满意度测评。
可选决策程序
-/
def check_e774851a4655_63 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "开展满意度测评"⟩
theorem rule_e774851a4655_63 (e : Evidence) (c : Claim) :
    review check_e774851a4655_63 e c = .supported ↔ supported check_e774851a4655_63 e c :=
  supported_iff check_e774851a4655_63 e c
example : tests check_e774851a4655_63 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十四条（节选）　必要时，主任会议可以决定将研究处理情况报告提请常务委员会审议。
可选决策程序
-/
def check_e774851a4655_64 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "将研究处理情况报告提请常务委员会审议"⟩
theorem rule_e774851a4655_64 (e : Evidence) (c : Claim) :
    review check_e774851a4655_64 e c = .supported ↔ supported check_e774851a4655_64 e c :=
  supported_iff check_e774851a4655_64 e c
example : tests check_e774851a4655_64 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第十八条（节选）　对从事居民委员会工作连续十年以上，因年老体弱等原因离职后无固定收入的居民委员会成员，可以给予适当补助，
可选办理方式
-/
def check_2a0cb65e55dd_18 : Rule := ⟨"对从事居民委员会工作连续十年以上，因年老体弱等原因离职后无固定收入的居民委员会成员，", none, none, .method, "给予", "适当补助"⟩
theorem rule_2a0cb65e55dd_18 (e : Evidence) (c : Claim) :
    review check_2a0cb65e55dd_18 e c = .supported ↔ supported check_2a0cb65e55dd_18 e c :=
  supported_iff check_2a0cb65e55dd_18 e c
example : tests check_2a0cb65e55dd_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第七条（节选）　社区和行政村可以建立工会组织。
可选组织及规划
-/
def check_78619d819541_7 : Rule := ⟨"社区和行政村", none, none, .organization, "建立", "工会组织"⟩
theorem rule_78619d819541_7 (e : Evidence) (c : Claim) :
    review check_78619d819541_7 e c = .supported ↔ supported check_78619d819541_7 e c :=
  supported_iff check_78619d819541_7 e c
example : tests check_78619d819541_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第十一条（节选）　各级工会可以建立女职工委员会，
可选组织及规划
-/
def check_78619d819541_11 : Rule := ⟨"各级工会", none, none, .organization, "建立", "女职工委员会"⟩
theorem rule_78619d819541_11 (e : Evidence) (c : Claim) :
    review check_78619d819541_11 e c = .supported ↔ supported check_78619d819541_11 e c :=
  supported_iff check_78619d819541_11 e c
example : tests check_78619d819541_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十四条（节选）　在汛期，乡（镇）人民政府可以根据防汛抗洪工作需要，设立临时防汛指挥机构，
可选组织及规划
-/
def check_1f2c3ed51a00_24 : Rule := ⟨"在汛期，乡（镇）人民政府", none, some "根据防汛抗洪工作需要", .organization, "设立", "临时防汛指挥机构"⟩
theorem rule_1f2c3ed51a00_24 (e : Evidence) (c : Claim) :
    review check_1f2c3ed51a00_24 e c = .supported ↔ supported check_1f2c3ed51a00_24 e c :=
  supported_iff check_1f2c3ed51a00_24 e c
example : tests check_1f2c3ed51a00_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第十三条（节选）　主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将影响集会、游行、示威顺利进行或者严重影响交通和社会秩序的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点和路线，
可选决策程序
-/
def check_2076942d25df_13 : Rule := ⟨"主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将影响集会、游行、示威顺利进行或者严重影响交通和社会秩序的，在决定许可时或者决定许可后，", none, none, .decision, "变更", "举行集会、游行、示威的时间、地点和路线"⟩
theorem rule_2076942d25df_13 (e : Evidence) (c : Claim) :
    review check_2076942d25df_13 e c = .supported ↔ supported check_2076942d25df_13 e c :=
  supported_iff check_2076942d25df_13 e c
example : tests check_2076942d25df_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三十五条（节选）　高等院校毕业生、农民工、退役军人、城镇困难人员等自主创业的，可以申请创业担保贷款，
可选申请及提议
-/
def check_dfe0c77d9a1e_35 : Rule := ⟨"高等院校毕业生、农民工、退役军人、城镇困难人员等自主创业的，", none, none, .request, "申请", "创业担保贷款"⟩
theorem rule_dfe0c77d9a1e_35 (e : Evidence) (c : Claim) :
    review check_dfe0c77d9a1e_35 e c = .supported ↔ supported check_dfe0c77d9a1e_35 e c :=
  supported_iff check_dfe0c77d9a1e_35 e c
example : tests check_dfe0c77d9a1e_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十九条（节选）　施工单位不按照保修书约定保修的，建设单位或者工程所有者可以委托其他具有相应资质的施工单位保修，
可选委托、授权及邀请
-/
def check_40eb5e28222a_39 : Rule := ⟨"施工单位不按照保修书约定保修的，建设单位或者工程所有者", none, none, .entrust, "委托", "其他具有相应资质的施工单位保修"⟩
theorem rule_40eb5e28222a_39 (e : Evidence) (c : Claim) :
    review check_40eb5e28222a_39 e c = .supported ↔ supported check_40eb5e28222a_39 e c :=
  supported_iff check_40eb5e28222a_39 e c
example : tests check_40eb5e28222a_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二十二条（节选）　无条件开放的公共数据，自然人、法人和非法人组织可以通过开放平台以数据下载或者接口调用等方式直接获取。
可选办理方式
-/
def check_178da1c14f8d_22 : Rule := ⟨"无条件开放的公共数据，自然人、法人和非法人组织", none, none, .method, "通过", "开放平台以数据下载或者接口调用等方式直接获取"⟩
theorem rule_178da1c14f8d_22 (e : Evidence) (c : Claim) :
    review check_178da1c14f8d_22 e c = .supported ↔ supported check_178da1c14f8d_22 e c :=
  supported_iff check_178da1c14f8d_22 e c
example : tests check_178da1c14f8d_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十条（节选）　根据旅游发展规划，县级以上人民政府可以编制重点旅游资源开发利用的专项规划，
可选组织及规划
-/
def check_00a1e21648f1_10 : Rule := ⟨"根据旅游发展规划，县级以上人民政府", none, none, .organization, "编制", "重点旅游资源开发利用的专项规划"⟩
theorem rule_00a1e21648f1_10 (e : Evidence) (c : Claim) :
    review check_00a1e21648f1_10 e c = .supported ↔ supported check_00a1e21648f1_10 e c :=
  supported_iff check_00a1e21648f1_10 e c
example : tests check_00a1e21648f1_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第二十七条（节选）　旅游车船公司、旅行社、旅游饭店等旅游企业用于旅游客运的车辆，在旅游淡季可以按照有关规定办理临时停运营手续。
可选组织及规划
-/
def check_00a1e21648f1_27 : Rule := ⟨"旅游车船公司、旅行社、旅游饭店等旅游企业用于旅游客运的车辆，在旅游淡季", none, some "按照有关规定", .organization, "办理", "临时停运营手续"⟩
theorem rule_00a1e21648f1_27 (e : Evidence) (c : Claim) :
    review check_00a1e21648f1_27 e c = .supported ↔ supported check_00a1e21648f1_27 e c :=
  supported_iff check_00a1e21648f1_27 e c
example : tests check_00a1e21648f1_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十三条（节选）　有特殊要求的电子档案，经同级档案主管部门同意，可以延期移交。
可选决策程序
-/
def check_bc9a48e43f00_43 : Rule := ⟨"有特殊要求的电子档案，经同级档案主管部门同意，", some "经同级档案主管部门同意", none, .decision, "延期", "移交"⟩
theorem rule_bc9a48e43f00_43 (e : Evidence) (c : Claim) :
    review check_bc9a48e43f00_43 e c = .supported ↔ supported check_bc9a48e43f00_43 e c :=
  supported_iff check_bc9a48e43f00_43 e c
example : tests check_bc9a48e43f00_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十九条（节选）　气象台站在确保公益性气象无偿服务的前提下，可以依法开展气象有偿服务。
可选组织及规划
-/
def check_5b1655f14cd9_19 : Rule := ⟨"气象台站在确保公益性气象无偿服务的前提下，", none, some "依法", .organization, "开展", "气象有偿服务"⟩
theorem rule_5b1655f14cd9_19 (e : Evidence) (c : Claim) :
    review check_5b1655f14cd9_19 e c = .supported ↔ supported check_5b1655f14cd9_19 e c :=
  supported_iff check_5b1655f14cd9_19 e c
example : tests check_5b1655f14cd9_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第六条（节选）　在确保水利工程设施安全、生态安全、水质安全、主要功能不改变、服从防汛抗旱指挥调度和水资源调度的前提下，单位和个人可以依法开展供水、旅游、科普、文化教育等综合利用活动。
可选组织及规划
-/
def check_a3309b8c371f_6 : Rule := ⟨"在确保水利工程设施安全、生态安全、水质安全、主要功能不改变、服从防汛抗旱指挥调度和水资源调度的前提下，单位和个人", none, some "依法", .organization, "开展", "供水、旅游、科普、文化教育等综合利用活动"⟩
theorem rule_a3309b8c371f_6 (e : Evidence) (c : Claim) :
    review check_a3309b8c371f_6 e c = .supported ↔ supported check_a3309b8c371f_6 e c :=
  supported_iff check_a3309b8c371f_6 e c
example : tests check_a3309b8c371f_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第二十四条（节选）　法律援助机构可以委托异地法律援助机构代为调查取证、送达法律文书，
可选委托、授权及邀请
-/
def check_a6b504e9dcdb_24 : Rule := ⟨"法律援助机构", none, none, .entrust, "委托", "异地法律援助机构代为调查取证、送达法律文书"⟩
theorem rule_a6b504e9dcdb_24 (e : Evidence) (c : Claim) :
    review check_a6b504e9dcdb_24 e c = .supported ↔ supported check_a6b504e9dcdb_24 e c :=
  supported_iff check_a6b504e9dcdb_24 e c
example : tests check_a6b504e9dcdb_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十九条（节选）　工程建设项目涉及多项测绘服务的，可以实行一次委托、联合测绘、成果共享，
可选办理方式
-/
def check_7426b1d4b6c0_19 : Rule := ⟨"工程建设项目涉及多项测绘服务的，", none, none, .method, "实行", "一次委托、联合测绘、成果共享"⟩
theorem rule_7426b1d4b6c0_19 (e : Evidence) (c : Claim) :
    review check_7426b1d4b6c0_19 e c = .supported ↔ supported check_7426b1d4b6c0_19 e c :=
  supported_iff check_7426b1d4b6c0_19 e c
example : tests check_7426b1d4b6c0_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十六条（节选）　消费者受上述承诺引导而购买商品或者接受服务的，消费者可以要求经营者将该承诺作为约定的内容。
可选申请及提议
-/
def check_f0d85173c229_16 : Rule := ⟨"消费者受上述承诺引导而购买商品或者接受服务的，消费者", none, none, .request, "要求", "经营者将该承诺作为约定的内容"⟩
theorem rule_f0d85173c229_16 (e : Evidence) (c : Claim) :
    review check_f0d85173c229_16 e c = .supported ↔ supported check_f0d85173c229_16 e c :=
  supported_iff check_f0d85173c229_16 e c
example : tests check_f0d85173c229_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第九条（节选）　宣誓仪式可以邀请人民代表大会代表、人民代表大会常务委员会组成人员和有关单位的人员、社会公众参加。
可选委托、授权及邀请
-/
def check_0ef96a9ef18e_9 : Rule := ⟨"宣誓仪式", none, none, .entrust, "邀请", "人民代表大会代表、人民代表大会常务委员会组成人员和有关单位的人员、社会公众参加"⟩
theorem rule_0ef96a9ef18e_9 (e : Evidence) (c : Claim) :
    review check_0ef96a9ef18e_9 e c = .supported ↔ supported check_0ef96a9ef18e_9 e c :=
  supported_iff check_0ef96a9ef18e_9 e c
example : tests check_0ef96a9ef18e_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十条（节选）　职业学校经人力资源和社会保障行政部门批准可以建立职业技能鉴定机构。
可选组织及规划
-/
def check_19d7ba6ff740_20 : Rule := ⟨"职业学校经人力资源和社会保障行政部门批准", none, none, .organization, "建立", "职业技能鉴定机构"⟩
theorem rule_19d7ba6ff740_20 (e : Evidence) (c : Claim) :
    review check_19d7ba6ff740_20 e c = .supported ↔ supported check_19d7ba6ff740_20 e c :=
  supported_iff check_19d7ba6ff740_20 e c
example : tests check_19d7ba6ff740_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十六条（节选）　职工代表大会可以根据需要设立若干专门委员会（小组），
可选组织及规划
-/
def check_90463e8bf2b2_26 : Rule := ⟨"职工代表大会", none, some "根据需要", .organization, "设立", "若干专门委员会（小组）"⟩
theorem rule_90463e8bf2b2_26 (e : Evidence) (c : Claim) :
    review check_90463e8bf2b2_26 e c = .supported ↔ supported check_90463e8bf2b2_26 e c :=
  supported_iff check_90463e8bf2b2_26 e c
example : tests check_90463e8bf2b2_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十四条（节选）　县级以上人大常委会认为必要时，可以要求本级人民政府安排审计部门开展专项审计或者审计调查，
可选申请及提议
-/
def check_82d8b8c1f167_54 : Rule := ⟨"县级以上人大常委会认为必要时，", none, none, .request, "要求", "本级人民政府安排审计部门开展专项审计或者审计调查"⟩
theorem rule_82d8b8c1f167_54 (e : Evidence) (c : Claim) :
    review check_82d8b8c1f167_54 e c = .supported ↔ supported check_82d8b8c1f167_54 e c :=
  supported_iff check_82d8b8c1f167_54 e c
example : tests check_82d8b8c1f167_54 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十八条（节选）　县级以上人大常委会听取和审议审计查出突出问题整改情况的报告后，经人大常委会主任会议决定，可以进行满意度测评，
可选办理方式
-/
def check_82d8b8c1f167_58 : Rule := ⟨"县级以上人大常委会听取和审议审计查出突出问题整改情况的报告后，经人大常委会主任会议决定，", some "经人大常委会主任会议决定", none, .method, "进行", "满意度测评"⟩
theorem rule_82d8b8c1f167_58 (e : Evidence) (c : Claim) :
    review check_82d8b8c1f167_58 e c = .supported ↔ supported check_82d8b8c1f167_58 e c :=
  supported_iff check_82d8b8c1f167_58 e c
example : tests check_82d8b8c1f167_58 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
