import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第三十二条（节选）　施工单位的主要负责人、项目负责人、专职安全生产管理人员，应当按照有关规定经交通运输主管部门对其安全生产知识和管理能力考核合格。
明示办理依据核对
-/
def check_67bb7440d11e_32 : Rule :=
  ⟨"施工单位的主要负责人、项目负责人、专职安全生产管理人员，应当", false, "按照有关规定", "经交通运输主管部门对其安全生产知识和管理能力考核合格", .rules, false⟩
theorem rule_67bb7440d11e_32 (e : Evidence) :
    review check_67bb7440d11e_32 e = .met ↔ observed check_67bb7440d11e_32 e :=
  met_iff check_67bb7440d11e_32 e
example : tests check_67bb7440d11e_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十三条（节选）　拖拉机、联合收割机号牌应当按照规定位置悬挂，
明示办理依据核对
-/
def check_5659c0141131_33 : Rule :=
  ⟨"拖拉机、联合收割机号牌应当", false, "按照规定", "位置悬挂", .rules, false⟩
theorem rule_5659c0141131_33 (e : Evidence) :
    review check_5659c0141131_33 e = .met ↔ observed check_5659c0141131_33 e :=
  met_iff check_5659c0141131_33 e
example : tests check_5659c0141131_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十六条（节选）　博物馆可以按照有关规定根据办馆宗旨、性质和任务，
可选办理依据核对
-/
def check_c585ace03d55_26 : Rule :=
  ⟨"博物馆可以", true, "按照有关规定", "根据办馆宗旨、性质和任务", .rules, false⟩
theorem rule_c585ace03d55_26 (e : Evidence) :
    review check_c585ace03d55_26 e = .met ↔ observed check_c585ace03d55_26 e :=
  met_iff check_c585ace03d55_26 e
example : tests check_c585ace03d55_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十七条（节选）　历史建筑因不可抗力灭失或者损毁，已失去历史文化保护价值，确需退出的，应当依照有关程序执行，
明示办理依据核对
-/
def check_cb72b751a051_17 : Rule :=
  ⟨"历史建筑因不可抗力灭失或者损毁，已失去历史文化保护价值，确需退出的，应当", false, "依照有关程序", "执行", .process, false⟩
theorem rule_cb72b751a051_17 (e : Evidence) :
    review check_cb72b751a051_17 e = .met ↔ observed check_cb72b751a051_17 e :=
  met_iff check_cb72b751a051_17 e
example : tests check_cb72b751a051_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第三十一条（节选）　中小学举办学前教育机构应当按照规定取得办学许可，
明示办理依据核对
-/
def check_fa9cb7ce2361_31 : Rule :=
  ⟨"中小学举办学前教育机构应当", false, "按照规定", "取得办学许可", .rules, false⟩
theorem rule_fa9cb7ce2361_31 (e : Evidence) :
    review check_fa9cb7ce2361_31 e = .met ↔ observed check_fa9cb7ce2361_31 e :=
  met_iff check_fa9cb7ce2361_31 e
example : tests check_fa9cb7ce2361_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第二十五条（节选）　新建建筑或者进行节能改造的既有建筑，供热单位、建筑所有权人、建筑使用权人应当按照规定安装、使用及管理用热计量装置、室内温度调控装置和供热系统调控装置。
明示办理依据核对
-/
def check_208942c30fe6_25 : Rule :=
  ⟨"新建建筑或者进行节能改造的既有建筑，供热单位、建筑所有权人、建筑使用权人应当", false, "按照规定", "安装、使用及管理用热计量装置、室内温度调控装置和供热系统调控装置", .rules, false⟩
theorem rule_208942c30fe6_25 (e : Evidence) :
    review check_208942c30fe6_25 e = .met ↔ observed check_208942c30fe6_25 e :=
  met_iff check_208942c30fe6_25 e
example : tests check_208942c30fe6_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
