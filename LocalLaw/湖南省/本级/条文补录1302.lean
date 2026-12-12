import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第五条（节选）　其社会治安综合治理责任人不得评先授奖和晋职晋级。
直接禁止行为
-/
def check_786122e6c2d3_5 : Rule := ⟨.direct, "其社会治安综合治理责任人", "", "评先授奖和晋职晋级"⟩
theorem rule_786122e6c2d3_5 (e : Evidence) :
    review check_786122e6c2d3_5 e = .conflict ↔ conflictFacts check_786122e6c2d3_5 e :=
  conflict_iff check_786122e6c2d3_5 e
example : tests check_786122e6c2d3_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第三条（节选）　科协的章程不得与宪法、法律和法规相抵触。
直接禁止行为
-/
def check_fd3023166bb4_3 : Rule := ⟨.direct, "科协的章程", "", "与宪法、法律和法规相抵触"⟩
theorem rule_fd3023166bb4_3 (e : Evidence) :
    review check_fd3023166bb4_3 e = .conflict ↔ conflictFacts check_fd3023166bb4_3 e :=
  conflict_iff check_fd3023166bb4_3 e
example : tests check_fd3023166bb4_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第二十一条（节选）　科协的财产、经费和人民政府拨给科协使用的不动产受法律保护，任何组织和个人不得侵占、挪用或者任意调拨。
直接禁止行为
-/
def check_fd3023166bb4_21 : Rule := ⟨.direct, "科协的财产、经费和人民政府拨给科协使用的不动产受法律保护，任何组织和个人", "", "侵占、挪用或者任意调拨"⟩
theorem rule_fd3023166bb4_21 (e : Evidence) :
    review check_fd3023166bb4_21 e = .conflict ↔ conflictFacts check_fd3023166bb4_21 e :=
  conflict_iff check_fd3023166bb4_21 e
example : tests check_fd3023166bb4_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十五条（节选）　不得损毁梯田和水利设施。
直接禁止行为
-/
def check_702541819ee8_15 : Rule := ⟨.direct, "", "", "损毁梯田和水利设施"⟩
theorem rule_702541819ee8_15 (e : Evidence) :
    review check_702541819ee8_15 e = .conflict ↔ conflictFacts check_702541819ee8_15 e :=
  conflict_iff check_702541819ee8_15 e
example : tests check_702541819ee8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十九条（节选）　职工代表依法行使权利，任何组织和个人不得对其进行压制、阻挠和打击报复。
直接禁止行为
-/
def check_ea90f1dccf19_19 : Rule := ⟨.direct, "职工代表依法行使权利，任何组织和个人", "", "对其进行压制、阻挠和打击报复"⟩
theorem rule_ea90f1dccf19_19 (e : Evidence) :
    review check_ea90f1dccf19_19 e = .conflict ↔ conflictFacts check_ea90f1dccf19_19 e :=
  conflict_iff check_ea90f1dccf19_19 e
example : tests check_ea90f1dccf19_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十八条（节选）　禁止收费单位收费后不开具规定的收费票据和扩大收费票据的使用范围。
直接禁止行为
-/
def check_0e36a742b807_18 : Rule := ⟨.direct, "", "", "收费单位收费后不开具规定的收费票据和扩大收费票据的使用范围"⟩
theorem rule_0e36a742b807_18 (e : Evidence) :
    review check_0e36a742b807_18 e = .conflict ↔ conflictFacts check_0e36a742b807_18 e :=
  conflict_iff check_0e36a742b807_18 e
example : tests check_0e36a742b807_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第七条（节选）　受委托的组织不得再委托其他任何组织或者个人实施行政执法。
直接禁止行为
-/
def check_012111d661a3_7 : Rule := ⟨.direct, "受委托的组织", "", "再委托其他任何组织或者个人实施行政执法"⟩
theorem rule_012111d661a3_7 (e : Evidence) :
    review check_012111d661a3_7 e = .conflict ↔ conflictFacts check_012111d661a3_7 e :=
  conflict_iff check_012111d661a3_7 e
example : tests check_012111d661a3_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第十三条（节选）　制定规章不得与法律、行政法规、地方性法规相抵触。
直接禁止行为
-/
def check_012111d661a3_13 : Rule := ⟨.direct, "制定规章", "", "与法律、行政法规、地方性法规相抵触"⟩
theorem rule_012111d661a3_13 (e : Evidence) :
    review check_012111d661a3_13 e = .conflict ↔ conflictFacts check_012111d661a3_13 e :=
  conflict_iff check_012111d661a3_13 e
example : tests check_012111d661a3_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第二十五条（节选）　通信业务经营者、电子信息内容提供者未与通信用户约定，不得向其发送商业性电子信息。
直接禁止行为
-/
def check_7fc5fe70fe96_25 : Rule := ⟨.direct, "通信业务经营者、电子信息内容提供者未与通信用户约定，", "", "向其发送商业性电子信息"⟩
theorem rule_7fc5fe70fe96_25 (e : Evidence) :
    review check_7fc5fe70fe96_25 e = .conflict ↔ conflictFacts check_7fc5fe70fe96_25 e :=
  conflict_iff check_7fc5fe70fe96_25 e
example : tests check_7fc5fe70fe96_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第八条（节选）　延伸到农村的城市公交车辆原则上不得使用设置乘客站立区的客车；
直接禁止行为
-/
def check_64b038802951_8 : Rule := ⟨.direct, "延伸到农村的城市公交车辆原则上", "", "使用设置乘客站立区的客车"⟩
theorem rule_64b038802951_8 (e : Evidence) :
    review check_64b038802951_8 e = .conflict ↔ conflictFacts check_64b038802951_8 e :=
  conflict_iff check_64b038802951_8 e
example : tests check_64b038802951_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第十条（节选）　货运经营者不得将食品与有毒、有害物品一同运输。
直接禁止行为
-/
def check_64b038802951_10 : Rule := ⟨.direct, "货运经营者", "", "将食品与有毒、有害物品一同运输"⟩
theorem rule_64b038802951_10 (e : Evidence) :
    review check_64b038802951_10 e = .conflict ↔ conflictFacts check_64b038802951_10 e :=
  conflict_iff check_64b038802951_10 e
example : tests check_64b038802951_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第十八条（节选）　任何单位和个人未经许可不得设立站点为客运车辆提供停车候客、组织客源等经营活动。
须事先办理手续
-/
def check_64b038802951_18 : Rule := ⟨.prior .procedure, "任何单位和个人未经许可", "未经许可", "设立站点为客运车辆提供停车候客、组织客源等经营活动"⟩
theorem rule_64b038802951_18 (e : Evidence) :
    review check_64b038802951_18 e = .conflict ↔ conflictFacts check_64b038802951_18 e :=
  conflict_iff check_64b038802951_18 e
example : tests check_64b038802951_18 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十条（节选）　禁止采用灭绝性的采集方法采集重点保护的野生植物。
直接禁止行为
-/
def check_34c58cabc6c3_10 : Rule := ⟨.direct, "", "", "采用灭绝性的采集方法采集重点保护的野生植物"⟩
theorem rule_34c58cabc6c3_10 (e : Evidence) :
    review check_34c58cabc6c3_10 e = .conflict ↔ conflictFacts check_34c58cabc6c3_10 e :=
  conflict_iff check_34c58cabc6c3_10 e
example : tests check_34c58cabc6c3_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十七条（节选）　禁止生产、销售、使用不合格的和国家明令淘汰的防雷产品。
直接禁止行为
-/
def check_b42ffe59787e_17 : Rule := ⟨.direct, "", "", "生产、销售、使用不合格的和国家明令淘汰的防雷产品"⟩
theorem rule_b42ffe59787e_17 (e : Evidence) :
    review check_b42ffe59787e_17 e = .conflict ↔ conflictFacts check_b42ffe59787e_17 e :=
  conflict_iff check_b42ffe59787e_17 e
example : tests check_b42ffe59787e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第二十一条（节选）　县级以上人民政府或者财政部门按照管理权限确定非税收入分成比例，其他任何部门、单位和个人不得擅自调整分成比例。
擅自行为限制
-/
def check_a3755dbfc8d0_21 : Rule := ⟨.unilateral, "县级以上人民政府或者财政部门按照管理权限确定非税收入分成比例，其他任何部门、单位和个人", "擅自", "调整分成比例"⟩
theorem rule_a3755dbfc8d0_21 (e : Evidence) :
    review check_a3755dbfc8d0_21 e = .conflict ↔ conflictFacts check_a3755dbfc8d0_21 e :=
  conflict_iff check_a3755dbfc8d0_21 e
example : tests check_a3755dbfc8d0_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第十六条（节选）　在韶山风景名胜区一级保护区内，禁止新建、扩建宾馆、招待所、餐饮娱乐场所、培训中心、疗养院、居民住宅以及其他与风景名胜资源保护无关的建筑物。
直接禁止行为
-/
def check_0810c7e216df_16 : Rule := ⟨.direct, "在韶山风景名胜区一级保护区内，", "", "新建、扩建宾馆、招待所、餐饮娱乐场所、培训中心、疗养院、居民住宅以及其他与风景名胜资源保护无关的建筑物"⟩
theorem rule_0810c7e216df_16 (e : Evidence) :
    review check_0810c7e216df_16 e = .conflict ↔ conflictFacts check_0810c7e216df_16 e :=
  conflict_iff check_0810c7e216df_16 e
example : tests check_0810c7e216df_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第三十一条（节选）　禁止经营者违反法律法规的规定牟取暴利。
直接禁止行为
-/
def check_0810c7e216df_31 : Rule := ⟨.direct, "", "", "经营者违反法律法规的规定牟取暴利"⟩
theorem rule_0810c7e216df_31 (e : Evidence) :
    review check_0810c7e216df_31 e = .conflict ↔ conflictFacts check_0810c7e216df_31 e :=
  conflict_iff check_0810c7e216df_31 e
example : tests check_0810c7e216df_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十六条（节选）　禁止任何单位或者个人破坏自然水系或者超标排放污水、倾倒垃圾和其他污染物。
直接禁止行为
-/
def check_5c502569772d_26 : Rule := ⟨.direct, "", "", "任何单位或者个人破坏自然水系或者超标排放污水、倾倒垃圾和其他污染物"⟩
theorem rule_5c502569772d_26 (e : Evidence) :
    review check_5c502569772d_26 e = .conflict ↔ conflictFacts check_5c502569772d_26 e :=
  conflict_iff check_5c502569772d_26 e
example : tests check_5c502569772d_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第二十三条（节选）　幼儿园、中小学校校门外道路两侧一百米范围内不得划定为食品摊贩经营区域。
直接禁止行为
-/
def check_8f5076f2d086_23 : Rule := ⟨.direct, "幼儿园、中小学校校门外道路两侧一百米范围内", "", "划定为食品摊贩经营区域"⟩
theorem rule_8f5076f2d086_23 (e : Evidence) :
    review check_8f5076f2d086_23 e = .conflict ↔ conflictFacts check_8f5076f2d086_23 e :=
  conflict_iff check_8f5076f2d086_23 e
example : tests check_8f5076f2d086_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
