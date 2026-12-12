import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十六条（节选）　民营经济组织发生合同纠纷和其他财产权益纠纷，双方达成仲裁协议向抚顺仲裁委员会申请仲裁的，对于交纳仲裁案件受理费确有困难的民营经济组织，可以申请缓交或减交案件受理费。
可选申请及提议
-/
def check_80aaaaa7d9dc_36 : Rule := ⟨"民营经济组织发生合同纠纷和其他财产权益纠纷，双方达成仲裁协议向抚顺仲裁委员会申请仲裁的，对于交纳仲裁案件受理费确有困难的民营经济组织，", none, none, .request, "申请", "缓交或减交案件受理费"⟩
theorem rule_80aaaaa7d9dc_36 (e : Evidence) (c : Claim) :
    review check_80aaaaa7d9dc_36 e c = .supported ↔ supported check_80aaaaa7d9dc_36 e c :=
  supported_iff check_80aaaaa7d9dc_36 e c
example : tests check_80aaaaa7d9dc_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第十三条（节选）　对涉及公民、法人和其他组织切身利益、重大公共利益调整的地方性法规案，常务委员会可以开展立法协商，
可选组织及规划
-/
def check_b5313527971d_13 : Rule := ⟨"对涉及公民、法人和其他组织切身利益、重大公共利益调整的地方性法规案，常务委员会", none, none, .organization, "开展", "立法协商"⟩
theorem rule_b5313527971d_13 (e : Evidence) (c : Claim) :
    review check_b5313527971d_13 e c = .supported ↔ supported check_b5313527971d_13 e c :=
  supported_iff check_b5313527971d_13 e c
example : tests check_b5313527971d_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b5313527971d_21 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b5313527971d_21 (e : Evidence) (c : Claim) :
    review check_b5313527971d_21 e c = .supported ↔ supported check_b5313527971d_21 e c :=
  supported_iff check_b5313527971d_21 e c
example : tests check_b5313527971d_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第二十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b5313527971d_23 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b5313527971d_23 (e : Evidence) (c : Claim) :
    review check_b5313527971d_23 e c = .supported ↔ supported check_b5313527971d_23 e c :=
  supported_iff check_b5313527971d_23 e c
example : tests check_b5313527971d_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十一条（节选）　无清运能力的可以委托环境卫生专业单位有偿清运。
可选委托、授权及邀请
-/
def check_06e405dce61d_21 : Rule := ⟨"无清运能力的", none, none, .entrust, "委托", "环境卫生专业单位有偿清运"⟩
theorem rule_06e405dce61d_21 (e : Evidence) (c : Claim) :
    review check_06e405dce61d_21 e c = .supported ↔ supported check_06e405dce61d_21 e c :=
  supported_iff check_06e405dce61d_21 e c
example : tests check_06e405dce61d_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十七条（节选）　无冰雪除运能力的可以委托有偿除运。
可选委托、授权及邀请
-/
def check_06e405dce61d_27 : Rule := ⟨"无冰雪除运能力的", none, none, .entrust, "委托", "有偿除运"⟩
theorem rule_06e405dce61d_27 (e : Evidence) (c : Claim) :
    review check_06e405dce61d_27 e c = .supported ↔ supported check_06e405dce61d_27 e c :=
  supported_iff check_06e405dce61d_27 e c
example : tests check_06e405dce61d_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第十五条（节选）　市志愿服务联合会为志愿者注册机构，注册工作可以委托各级志愿服务组织负责。
可选委托、授权及邀请
-/
def check_50f6d1ab0b4c_15 : Rule := ⟨"市志愿服务联合会为志愿者注册机构，注册工作", none, none, .entrust, "委托", "各级志愿服务组织负责"⟩
theorem rule_50f6d1ab0b4c_15 (e : Evidence) (c : Claim) :
    review check_50f6d1ab0b4c_15 e c = .supported ↔ supported check_50f6d1ab0b4c_15 e c :=
  supported_iff check_50f6d1ab0b4c_15 e c
example : tests check_50f6d1ab0b4c_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十二条（节选）　举行重大活动或者遇有突发公共事件，可以设置临时停车场所；
可选组织及规划
-/
def check_6ed75a1ca7b4_12 : Rule := ⟨"举行重大活动或者遇有突发公共事件，", none, none, .organization, "设置", "临时停车场所"⟩
theorem rule_6ed75a1ca7b4_12 (e : Evidence) (c : Claim) :
    review check_6ed75a1ca7b4_12 e c = .supported ↔ supported check_6ed75a1ca7b4_12 e c :=
  supported_iff check_6ed75a1ca7b4_12 e c
example : tests check_6ed75a1ca7b4_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二十条（节选）　各县（区）人民政府根据车辆停泊需求可以组织协调利用待建土地、空闲厂区、桥梁空间、边角空地等闲置场地以及城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地设置停车场、停车（临时）泊位。
可选组织及规划
-/
def check_6ed75a1ca7b4_20 : Rule := ⟨"各县（区）人民政府根据车辆停泊需求", none, none, .organization, "组织", "协调利用待建土地、空闲厂区、桥梁空间、边角空地等闲置场地以及城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地设置停车场、停车（临时）泊位"⟩
theorem rule_6ed75a1ca7b4_20 (e : Evidence) (c : Claim) :
    review check_6ed75a1ca7b4_20 e c = .supported ↔ supported check_6ed75a1ca7b4_20 e c :=
  supported_iff check_6ed75a1ca7b4_20 e c
example : tests check_6ed75a1ca7b4_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六十六条（节选）　物业保修期届满后，发生危及房屋安全以及人身、财产安全的紧急情形，需要立即对物业共用部位、共用设施设备进行应急维修的，业主委员会或者居（村）民委员会、相关业主可以依法申请使用住宅专项维修资金。
可选申请及提议
-/
def check_59f22f234ef8_66 : Rule := ⟨"物业保修期届满后，发生危及房屋安全以及人身、财产安全的紧急情形，需要立即对物业共用部位、共用设施设备进行应急维修的，业主委员会或者居（村）民委员会、相关业主", none, some "依法", .request, "申请", "使用住宅专项维修资金"⟩
theorem rule_59f22f234ef8_66 (e : Evidence) (c : Claim) :
    review check_59f22f234ef8_66 e c = .supported ↔ supported check_59f22f234ef8_66 e c :=
  supported_iff check_59f22f234ef8_66 e c
example : tests check_59f22f234ef8_66 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第五条（节选）　在用人单位内，可以设立劳动争议调解委员会。
可选组织及规划
-/
def check_429bfc4bafa0_5 : Rule := ⟨"在用人单位内，", none, none, .organization, "设立", "劳动争议调解委员会"⟩
theorem rule_429bfc4bafa0_5 (e : Evidence) (c : Claim) :
    review check_429bfc4bafa0_5 e c = .supported ↔ supported check_429bfc4bafa0_5 e c :=
  supported_iff check_429bfc4bafa0_5 e c
example : tests check_429bfc4bafa0_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
