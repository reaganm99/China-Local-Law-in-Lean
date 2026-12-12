import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第七条（节选）　立法调研可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_008ac7551bd8_7 : Rule := ⟨"立法调研", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_008ac7551bd8_7 (e : Evidence) (c : Claim) :
    review check_008ac7551bd8_7 e c = .supported ↔ supported check_008ac7551bd8_7 e c :=
  supported_iff check_008ac7551bd8_7 e c
example : tests check_008ac7551bd8_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第六条（节选）　以上需要备案的重大事项，必要时市人大常委会可以进行审议。
可选办理方式
-/
def check_65b9e3a65d68_6 : Rule := ⟨"以上需要备案的重大事项，必要时市人大常委会", none, none, .method, "进行", "审议"⟩
theorem rule_65b9e3a65d68_6 (e : Evidence) (c : Claim) :
    review check_65b9e3a65d68_6 e c = .supported ↔ supported check_65b9e3a65d68_6 e c :=
  supported_iff check_65b9e3a65d68_6 e c
example : tests check_65b9e3a65d68_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十八条（节选）　在满足交通出行、行人安全、消防安全、绿化等前提下，可以利用道路、广场、公园、绿地等的地下空间建设停车场。
可选办理方式
-/
def check_ed070bb04c60_18 : Rule := ⟨"在满足交通出行、行人安全、消防安全、绿化等前提下，", none, none, .method, "利用", "道路、广场、公园、绿地等的地下空间建设停车场"⟩
theorem rule_ed070bb04c60_18 (e : Evidence) (c : Claim) :
    review check_ed070bb04c60_18 e c = .supported ↔ supported check_ed070bb04c60_18 e c :=
  supported_iff check_ed070bb04c60_18 e c
example : tests check_ed070bb04c60_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第二十条（节选）　银川市人民政府可以按照本条例规定制定实施细则。
可选组织及规划
-/
def check_dee6175aa738_20 : Rule := ⟨"银川市人民政府", none, some "按照本条例规定", .organization, "制定", "实施细则"⟩
theorem rule_dee6175aa738_20 (e : Evidence) (c : Claim) :
    review check_dee6175aa738_20 e c = .supported ↔ supported check_dee6175aa738_20 e c :=
  supported_iff check_dee6175aa738_20 e c
example : tests check_dee6175aa738_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第十一条（节选）　市人力资源和社会保障主管部门必要时可以组织县（区、市）人力资源和社会保障主管部门的监察员，
可选组织及规划
-/
def check_c4e0bfa237bb_11 : Rule := ⟨"市人力资源和社会保障主管部门必要时", none, none, .organization, "组织", "县（区、市）人力资源和社会保障主管部门的监察员"⟩
theorem rule_c4e0bfa237bb_11 (e : Evidence) (c : Claim) :
    review check_c4e0bfa237bb_11 e c = .supported ↔ supported check_c4e0bfa237bb_11 e c :=
  supported_iff check_c4e0bfa237bb_11 e c
example : tests check_c4e0bfa237bb_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第九条（节选）　市政设施可以实行有偿使用。
可选办理方式
-/
def check_bf4c1a855f11_9 : Rule := ⟨"市政设施", none, none, .method, "实行", "有偿使用"⟩
theorem rule_bf4c1a855f11_9 (e : Evidence) (c : Claim) :
    review check_bf4c1a855f11_9 e c = .supported ↔ supported check_bf4c1a855f11_9 e c :=
  supported_iff check_bf4c1a855f11_9 e c
example : tests check_bf4c1a855f11_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十九条（节选）　同一个物业管理区域内的业主，可以成立业主大会，
可选组织及规划
-/
def check_c722dd296872_19 : Rule := ⟨"同一个物业管理区域内的业主，", none, none, .organization, "成立", "业主大会"⟩
theorem rule_c722dd296872_19 (e : Evidence) (c : Claim) :
    review check_c722dd296872_19 e c = .supported ↔ supported check_c722dd296872_19 e c :=
  supported_iff check_c722dd296872_19 e c
example : tests check_c722dd296872_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十八条（节选）　老旧住宅区改造整治中，经有利害关系的业主同意，并经法定程序批准可以建设物业服务用房和一定比例的物业服务经营性用房。
可选组织及规划
-/
def check_c722dd296872_68 : Rule := ⟨"老旧住宅区改造整治中，经有利害关系的业主同意，并经法定程序批准", some "经有利害关系的业主同意", none, .organization, "建设", "物业服务用房和一定比例的物业服务经营性用房"⟩
theorem rule_c722dd296872_68 (e : Evidence) (c : Claim) :
    review check_c722dd296872_68 e c = .supported ↔ supported check_c722dd296872_68 e c :=
  supported_iff check_c722dd296872_68 e c
example : tests check_c722dd296872_68 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第三十七条（节选）　市人民政府可以根据本条例的规定制定实施细则。
可选组织及规划
-/
def check_5d1210f9f77a_37 : Rule := ⟨"市人民政府", none, some "根据本条例的规定", .organization, "制定", "实施细则"⟩
theorem rule_5d1210f9f77a_37 (e : Evidence) (c : Claim) :
    review check_5d1210f9f77a_37 e c = .supported ↔ supported check_5d1210f9f77a_37 e c :=
  supported_iff check_5d1210f9f77a_37 e c
example : tests check_5d1210f9f77a_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第七条（节选）　荣誉市民应邀可以列席本市人民代表大会会议和其他会议。
可选议事与提交程序
-/
def check_a1a482f196f5_7 : Rule := ⟨"荣誉市民应邀", none, none, .convene, "列席", "本市人民代表大会会议和其他会议"⟩
theorem rule_a1a482f196f5_7 (e : Evidence) (c : Claim) :
    review check_a1a482f196f5_7 e c = .supported ↔ supported check_a1a482f196f5_7 e c :=
  supported_iff check_a1a482f196f5_7 e c
example : tests check_a1a482f196f5_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十条（节选）　服务者和被服务者可以订立志愿服务协议。
可选办理方式
-/
def check_c05034812ede_20 : Rule := ⟨"服务者和被服务者", none, none, .method, "订立", "志愿服务协议"⟩
theorem rule_c05034812ede_20 (e : Evidence) (c : Claim) :
    review check_c05034812ede_20 e c = .supported ↔ supported check_c05034812ede_20 e c :=
  supported_iff check_c05034812ede_20 e c
example : tests check_c05034812ede_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
