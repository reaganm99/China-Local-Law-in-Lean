import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第二十一条（节选）　对依法登记保存或者查封的资料、物品和设施，有关单位、个人不得擅自启封、转移、隐匿、毁损或者处理。
擅自行为限制
-/
def check_46af0c27b3cf_21 : Rule := ⟨.unilateral, "对依法登记保存或者查封的资料、物品和设施，有关单位、个人", "擅自", "启封、转移、隐匿、毁损或者处理"⟩
theorem rule_46af0c27b3cf_21 (e : Evidence) :
    review check_46af0c27b3cf_21 e = .conflict ↔ conflictFacts check_46af0c27b3cf_21 e :=
  conflict_iff check_46af0c27b3cf_21 e
example : tests check_46af0c27b3cf_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第二十八条（节选）　承租人、借用人不得将租用、借用的校舍场地再行转租、转借。
直接禁止行为
-/
def check_ac34d7313b31_28 : Rule := ⟨.direct, "承租人、借用人", "", "将租用、借用的校舍场地再行转租、转借"⟩
theorem rule_ac34d7313b31_28 (e : Evidence) :
    review check_ac34d7313b31_28 e = .conflict ↔ conflictFacts check_ac34d7313b31_28 e :=
  conflict_iff check_ac34d7313b31_28 e
example : tests check_ac34d7313b31_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第三十一条（节选）　中小学校外墙或者场地外缘二百米范围内不得设置娱乐场所、互联网上网服务营业场所。
直接禁止行为
-/
def check_ac34d7313b31_31 : Rule := ⟨.direct, "中小学校外墙或者场地外缘二百米范围内", "", "设置娱乐场所、互联网上网服务营业场所"⟩
theorem rule_ac34d7313b31_31 (e : Evidence) :
    review check_ac34d7313b31_31 e = .conflict ↔ conflictFacts check_ac34d7313b31_31 e :=
  conflict_iff check_ac34d7313b31_31 e
example : tests check_ac34d7313b31_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十四条（节选）　经营者不得在标价外收取任何未予标明的费用。
直接禁止行为
-/
def check_236e3f1c5b66_14 : Rule := ⟨.direct, "经营者", "", "在标价外收取任何未予标明的费用"⟩
theorem rule_236e3f1c5b66_14 (e : Evidence) :
    review check_236e3f1c5b66_14 e = .conflict ↔ conflictFacts check_236e3f1c5b66_14 e :=
  conflict_iff check_236e3f1c5b66_14 e
example : tests check_236e3f1c5b66_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第四十四条（节选）　道路停车泊位的经营者或者管理者不得将道路停车泊位出租给单位、个人专用或者长期使用。
直接禁止行为
-/
def check_709e18a77cb9_44 : Rule := ⟨.direct, "道路停车泊位的经营者或者管理者", "", "将道路停车泊位出租给单位、个人专用或者长期使用"⟩
theorem rule_709e18a77cb9_44 (e : Evidence) :
    review check_709e18a77cb9_44 e = .conflict ↔ conflictFacts check_709e18a77cb9_44 e :=
  conflict_iff check_709e18a77cb9_44 e
example : tests check_709e18a77cb9_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第六条（节选）　禁止任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆。
直接禁止行为
-/
def check_f40cfcc2e551_6 : Rule := ⟨.direct, "", "", "任何单位和个人在公路上非法设卡、收费、罚款和拦截车辆"⟩
theorem rule_f40cfcc2e551_6 (e : Evidence) :
    review check_f40cfcc2e551_6 e = .conflict ↔ conflictFacts check_f40cfcc2e551_6 e :=
  conflict_iff check_f40cfcc2e551_6 e
example : tests check_f40cfcc2e551_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十二条（节选）　履带车、铁轮车和其他可能损害公路路面的机具,不得在公路上行驶。
直接禁止行为
-/
def check_f40cfcc2e551_12 : Rule := ⟨.direct, "履带车、铁轮车和其他可能损害公路路面的机具,", "", "在公路上行驶"⟩
theorem rule_f40cfcc2e551_12 (e : Evidence) :
    review check_f40cfcc2e551_12 e = .conflict ↔ conflictFacts check_f40cfcc2e551_12 e :=
  conflict_iff check_f40cfcc2e551_12 e
example : tests check_f40cfcc2e551_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十四条（节选）　禁止任何单位和个人在公路建筑控制区范围内修建建筑物和地面构筑物。
直接禁止行为
-/
def check_f40cfcc2e551_24 : Rule := ⟨.direct, "", "", "任何单位和个人在公路建筑控制区范围内修建建筑物和地面构筑物"⟩
theorem rule_f40cfcc2e551_24 (e : Evidence) :
    review check_f40cfcc2e551_24 e = .conflict ↔ conflictFacts check_f40cfcc2e551_24 e :=
  conflict_iff check_f40cfcc2e551_24 e
example : tests check_f40cfcc2e551_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十七条（节选）　超过公路、公路桥梁、公路隧道的限载、限高、限长、限宽标准的运输车辆(以下简称超限运输车辆)不得在有限定标准的公路、公路桥梁、公路隧道上行驶。
直接禁止行为
-/
def check_f40cfcc2e551_27 : Rule := ⟨.direct, "超过公路、公路桥梁、公路隧道的限载、限高、限长、限宽标准的运输车辆(以下简称超限运输车辆)", "", "在有限定标准的公路、公路桥梁、公路隧道上行驶"⟩
theorem rule_f40cfcc2e551_27 (e : Evidence) :
    review check_f40cfcc2e551_27 e = .conflict ↔ conflictFacts check_f40cfcc2e551_27 e :=
  conflict_iff check_f40cfcc2e551_27 e
example : tests check_f40cfcc2e551_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十四条（节选）　禁止自行掩埋或者丢弃犬只尸体。
直接禁止行为
-/
def check_6c7afb5ef876_14 : Rule := ⟨.direct, "", "", "自行掩埋或者丢弃犬只尸体"⟩
theorem rule_6c7afb5ef876_14 (e : Evidence) :
    review check_6c7afb5ef876_14 e = .conflict ↔ conflictFacts check_6c7afb5ef876_14 e :=
  conflict_iff check_6c7afb5ef876_14 e
example : tests check_6c7afb5ef876_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十七条（节选）　禁止利用职权压价发包或低价出租农村集体资产。
直接禁止行为
-/
def check_1673aa77b109_17 : Rule := ⟨.direct, "", "", "利用职权压价发包或低价出租农村集体资产"⟩
theorem rule_1673aa77b109_17 (e : Evidence) :
    review check_1673aa77b109_17 e = .conflict ↔ conflictFacts check_1673aa77b109_17 e :=
  conflict_iff check_1673aa77b109_17 e
example : tests check_1673aa77b109_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十条（节选）　禁止砍伐或者迁移古树名木。
直接禁止行为
-/
def check_1a04b8594d5d_10 : Rule := ⟨.direct, "", "", "砍伐或者迁移古树名木"⟩
theorem rule_1a04b8594d5d_10 (e : Evidence) :
    review check_1a04b8594d5d_10 e = .conflict ↔ conflictFacts check_1a04b8594d5d_10 e :=
  conflict_iff check_1a04b8594d5d_10 e
example : tests check_1a04b8594d5d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十六条（节选）　禁止擅自进行地下空间建设。
擅自行为限制
-/
def check_6ec6308781b3_16 : Rule := ⟨.unilateral, "", "擅自", "进行地下空间建设"⟩
theorem rule_6ec6308781b3_16 (e : Evidence) :
    review check_6ec6308781b3_16 e = .conflict ↔ conflictFacts check_6ec6308781b3_16 e :=
  conflict_iff check_6ec6308781b3_16 e
example : tests check_6ec6308781b3_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十三条（节选）　无法定依据，城乡规划主管部门不得将其规划许可权授权、委托或者以其他方式转交其他组织行使。
直接禁止行为
-/
def check_01de1bcc0d36_23 : Rule := ⟨.direct, "无法定依据，城乡规划主管部门", "", "将其规划许可权授权、委托或者以其他方式转交其他组织行使"⟩
theorem rule_01de1bcc0d36_23 (e : Evidence) :
    review check_01de1bcc0d36_23 e = .conflict ↔ conflictFacts check_01de1bcc0d36_23 e :=
  conflict_iff check_01de1bcc0d36_23 e
example : tests check_01de1bcc0d36_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十条（节选）　禁止擅自拆除、迁移、改建历史建筑。
擅自行为限制
-/
def check_01de1bcc0d36_60 : Rule := ⟨.unilateral, "", "擅自", "拆除、迁移、改建历史建筑"⟩
theorem rule_01de1bcc0d36_60 (e : Evidence) :
    review check_01de1bcc0d36_60 e = .conflict ↔ conflictFacts check_01de1bcc0d36_60 e :=
  conflict_iff check_01de1bcc0d36_60 e
example : tests check_01de1bcc0d36_60 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十六条（节选）　禁止擅自改建、拆除、迁移城市公共供水设施。
擅自行为限制
-/
def check_4b925ffb6665_36 : Rule := ⟨.unilateral, "", "擅自", "改建、拆除、迁移城市公共供水设施"⟩
theorem rule_4b925ffb6665_36 (e : Evidence) :
    review check_4b925ffb6665_36 e = .conflict ↔ conflictFacts check_4b925ffb6665_36 e :=
  conflict_iff check_4b925ffb6665_36 e
example : tests check_4b925ffb6665_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十五条（节选）　任何单位和个人都有保护城市公共汽车客运服务设施的义务,不得毁损、侵占或者影响其使用功能。
直接禁止行为
-/
def check_aad1d9883f2f_35 : Rule := ⟨.direct, "任何单位和个人都有保护城市公共汽车客运服务设施的义务,", "", "毁损、侵占或者影响其使用功能"⟩
theorem rule_aad1d9883f2f_35 (e : Evidence) :
    review check_aad1d9883f2f_35 e = .conflict ↔ conflictFacts check_aad1d9883f2f_35 e :=
  conflict_iff check_aad1d9883f2f_35 e
example : tests check_aad1d9883f2f_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三十九条（节选）　地下管线建设单位和地下管线管理维护单位查阅本单位移交的地下管线工程档案，城建档案管理机构不得收取查询费用。
直接禁止行为
-/
def check_73108cbece54_39 : Rule := ⟨.direct, "地下管线建设单位和地下管线管理维护单位查阅本单位移交的地下管线工程档案，城建档案管理机构", "", "收取查询费用"⟩
theorem rule_73108cbece54_39 (e : Evidence) :
    review check_73108cbece54_39 e = .conflict ↔ conflictFacts check_73108cbece54_39 e :=
  conflict_iff check_73108cbece54_39 e
example : tests check_73108cbece54_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第八条（节选）　城市管理综合行政执法人员依法履行职责的行为受法律保护，任何组织或者个人不得阻碍执法人员依法执行职务。
直接禁止行为
-/
def check_606dcbaa7d03_8 : Rule := ⟨.direct, "城市管理综合行政执法人员依法履行职责的行为受法律保护，任何组织或者个人", "", "阻碍执法人员依法执行职务"⟩
theorem rule_606dcbaa7d03_8 (e : Evidence) :
    review check_606dcbaa7d03_8 e = .conflict ↔ conflictFacts check_606dcbaa7d03_8 e :=
  conflict_iff check_606dcbaa7d03_8 e
example : tests check_606dcbaa7d03_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第十五条（节选）　供水单位、用水单位、房屋管理单位和个人应按产权归属,及时维修和保养各自的供、用水设施、设备和器具,不得跑水、漏水。
直接禁止行为
-/
def check_4d2331ec7b76_15 : Rule := ⟨.direct, "供水单位、用水单位、房屋管理单位和个人应按产权归属,及时维修和保养各自的供、用水设施、设备和器具,", "", "跑水、漏水"⟩
theorem rule_4d2331ec7b76_15 (e : Evidence) :
    review check_4d2331ec7b76_15 e = .conflict ↔ conflictFacts check_4d2331ec7b76_15 e :=
  conflict_iff check_4d2331ec7b76_15 e
example : tests check_4d2331ec7b76_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十八条（节选）　在历史文化街区的核心保护区内，不得新建、扩建建筑物。
直接禁止行为
-/
def check_f8e0212388ad_38 : Rule := ⟨.direct, "在历史文化街区的核心保护区内，", "", "新建、扩建建筑物"⟩
theorem rule_f8e0212388ad_38 (e : Evidence) :
    review check_f8e0212388ad_38 e = .conflict ↔ conflictFacts check_f8e0212388ad_38 e :=
  conflict_iff check_f8e0212388ad_38 e
example : tests check_f8e0212388ad_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十一条（节选）　禁止减少历史城区、历史文化街区内现有的绿地面积。
直接禁止行为
-/
def check_f8e0212388ad_41 : Rule := ⟨.direct, "", "", "减少历史城区、历史文化街区内现有的绿地面积"⟩
theorem rule_f8e0212388ad_41 (e : Evidence) :
    review check_f8e0212388ad_41 e = .conflict ↔ conflictFacts check_f8e0212388ad_41 e :=
  conflict_iff check_f8e0212388ad_41 e
example : tests check_f8e0212388ad_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十三条（节选）　未经批准不得迁移或者拆除历史建筑。
须事先取得批准
-/
def check_f8e0212388ad_43 : Rule := ⟨.prior .approval, "未经批准", "未经批准", "迁移或者拆除历史建筑"⟩
theorem rule_f8e0212388ad_43 (e : Evidence) :
    review check_f8e0212388ad_43 e = .conflict ↔ conflictFacts check_f8e0212388ad_43 e :=
  conflict_iff check_f8e0212388ad_43 e
example : tests check_f8e0212388ad_43 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第八条（节选）　国土空间规划确定的排水设施建设用地，不得擅自改变用途。
擅自行为限制
-/
def check_4b3429cc2146_8 : Rule := ⟨.unilateral, "国土空间规划确定的排水设施建设用地，", "擅自", "改变用途"⟩
theorem rule_4b3429cc2146_8 (e : Evidence) :
    review check_4b3429cc2146_8 e = .conflict ↔ conflictFacts check_4b3429cc2146_8 e :=
  conflict_iff check_4b3429cc2146_8 e
example : tests check_4b3429cc2146_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十九条（节选）　禁止覆盖河道。
直接禁止行为
-/
def check_4b3429cc2146_39 : Rule := ⟨.direct, "", "", "覆盖河道"⟩
theorem rule_4b3429cc2146_39 (e : Evidence) :
    review check_4b3429cc2146_39 e = .conflict ↔ conflictFacts check_4b3429cc2146_39 e :=
  conflict_iff check_4b3429cc2146_39 e
example : tests check_4b3429cc2146_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十一条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_1f8d1c09cb9c_11 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_1f8d1c09cb9c_11 (e : Evidence) :
    review check_1f8d1c09cb9c_11 e = .conflict ↔ conflictFacts check_1f8d1c09cb9c_11 e :=
  conflict_iff check_1f8d1c09cb9c_11 e
example : tests check_1f8d1c09cb9c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十一条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_1f8d1c09cb9c_21 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_1f8d1c09cb9c_21 (e : Evidence) :
    review check_1f8d1c09cb9c_21 e = .conflict ↔ conflictFacts check_1f8d1c09cb9c_21 e :=
  conflict_iff check_1f8d1c09cb9c_21 e
example : tests check_1f8d1c09cb9c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十二条（节选）　禁止在居民区内或者邻近居民区的场所从事经营性喷漆或者其他散发有毒有害气体的作业。
直接禁止行为
-/
def check_1f8d1c09cb9c_22 : Rule := ⟨.direct, "", "", "在居民区内或者邻近居民区的场所从事经营性喷漆或者其他散发有毒有害气体的作业"⟩
theorem rule_1f8d1c09cb9c_22 (e : Evidence) :
    review check_1f8d1c09cb9c_22 e = .conflict ↔ conflictFacts check_1f8d1c09cb9c_22 e :=
  conflict_iff check_1f8d1c09cb9c_22 e
example : tests check_1f8d1c09cb9c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十三条（节选）　禁止在能产生有毒有害气体污染的企业内建设住宅。
直接禁止行为
-/
def check_1f8d1c09cb9c_23 : Rule := ⟨.direct, "", "", "在能产生有毒有害气体污染的企业内建设住宅"⟩
theorem rule_1f8d1c09cb9c_23 (e : Evidence) :
    review check_1f8d1c09cb9c_23 e = .conflict ↔ conflictFacts check_1f8d1c09cb9c_23 e :=
  conflict_iff check_1f8d1c09cb9c_23 e
example : tests check_1f8d1c09cb9c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十五条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机。
直接禁止行为
-/
def check_1f8d1c09cb9c_25 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机"⟩
theorem rule_1f8d1c09cb9c_25 (e : Evidence) :
    review check_1f8d1c09cb9c_25 e = .conflict ↔ conflictFacts check_1f8d1c09cb9c_25 e :=
  conflict_iff check_1f8d1c09cb9c_25 e
example : tests check_1f8d1c09cb9c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第二十八条（节选）　广告、商标、展览橱窗、报纸、期刊、图书、音像制品、电子出版物、网络等形式中不得含有歧视或者侮辱妇女的内容。
直接禁止行为
-/
def check_aecad8dee743_28 : Rule := ⟨.direct, "广告、商标、展览橱窗、报纸、期刊、图书、音像制品、电子出版物、网络等形式中", "", "含有歧视或者侮辱妇女的内容"⟩
theorem rule_aecad8dee743_28 (e : Evidence) :
    review check_aecad8dee743_28 e = .conflict ↔ conflictFacts check_aecad8dee743_28 e :=
  conflict_iff check_aecad8dee743_28 e
example : tests check_aecad8dee743_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第二十九条（节选）　禁止以语言、文字、图片、影像、电子信息、肢体行为等形式对妇女实施性骚扰。
直接禁止行为
-/
def check_aecad8dee743_29 : Rule := ⟨.direct, "", "", "以语言、文字、图片、影像、电子信息、肢体行为等形式对妇女实施性骚扰"⟩
theorem rule_aecad8dee743_29 (e : Evidence) :
    review check_aecad8dee743_29 e = .conflict ↔ conflictFacts check_aecad8dee743_29 e :=
  conflict_iff check_aecad8dee743_29 e
example : tests check_aecad8dee743_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十条（节选）　任何部门和单位不得占用或者变相占用学校教职工编制。
直接禁止行为
-/
def check_95d79d4d917f_10 : Rule := ⟨.direct, "任何部门和单位", "", "占用或者变相占用学校教职工编制"⟩
theorem rule_95d79d4d917f_10 (e : Evidence) :
    review check_95d79d4d917f_10 e = .conflict ↔ conflictFacts check_95d79d4d917f_10 e :=
  conflict_iff check_95d79d4d917f_10 e
example : tests check_95d79d4d917f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文节选
第二十一条（节选）　消防车库门前及城市公共消防供水设施周边,不得停放车辆或设置其他障碍物。
直接禁止行为
-/
def check_bccc837d1042_21 : Rule := ⟨.direct, "消防车库门前及城市公共消防供水设施周边,", "", "停放车辆或设置其他障碍物"⟩
theorem rule_bccc837d1042_21 (e : Evidence) :
    review check_bccc837d1042_21 e = .conflict ↔ conflictFacts check_bccc837d1042_21 e :=
  conflict_iff check_bccc837d1042_21 e
example : tests check_bccc837d1042_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十一条（节选）　先行登记保存期间，任何人不得使用、销毁或者转移先行登记保存的证据。
直接禁止行为
-/
def check_0c68bfe09d54_11 : Rule := ⟨.direct, "先行登记保存期间，任何人", "", "使用、销毁或者转移先行登记保存的证据"⟩
theorem rule_0c68bfe09d54_11 (e : Evidence) :
    review check_0c68bfe09d54_11 e = .conflict ↔ conflictFacts check_0c68bfe09d54_11 e :=
  conflict_iff check_0c68bfe09d54_11 e
example : tests check_0c68bfe09d54_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十九条（节选）　禁止伪造、变造、冒用出租汽车经营许可证、道路运输证、驾驶员从业资格证。
直接禁止行为
-/
def check_ad6801cd932a_29 : Rule := ⟨.direct, "", "", "伪造、变造、冒用出租汽车经营许可证、道路运输证、驾驶员从业资格证"⟩
theorem rule_ad6801cd932a_29 (e : Evidence) :
    review check_ad6801cd932a_29 e = .conflict ↔ conflictFacts check_ad6801cd932a_29 e :=
  conflict_iff check_ad6801cd932a_29 e
example : tests check_ad6801cd932a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第五十条（节选）　鼓励私人小客车合乘规范发展，任何企业和个人不得以私人小客车合乘名义提供网约车服务。
直接禁止行为
-/
def check_ad6801cd932a_50 : Rule := ⟨.direct, "鼓励私人小客车合乘规范发展，任何企业和个人", "", "以私人小客车合乘名义提供网约车服务"⟩
theorem rule_ad6801cd932a_50 (e : Evidence) :
    review check_ad6801cd932a_50 e = .conflict ↔ conflictFacts check_ad6801cd932a_50 e :=
  conflict_iff check_ad6801cd932a_50 e
example : tests check_ad6801cd932a_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十五条（节选）　一级保护区内禁止新建、扩建村（居）民住宅。
直接禁止行为
-/
def check_2825c2053589_15 : Rule := ⟨.direct, "一级保护区内", "", "新建、扩建村（居）民住宅"⟩
theorem rule_2825c2053589_15 (e : Evidence) :
    review check_2825c2053589_15 e = .conflict ↔ conflictFacts check_2825c2053589_15 e :=
  conflict_iff check_2825c2053589_15 e
example : tests check_2825c2053589_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二十三条（节选）　未经依法批准，禁止在风景区内经营性取用地表水或者开采地下水。
须事先取得批准
-/
def check_2825c2053589_23 : Rule := ⟨.prior .approval, "未经依法批准，", "未经依法批准", "在风景区内经营性取用地表水或者开采地下水"⟩
theorem rule_2825c2053589_23 (e : Evidence) :
    review check_2825c2053589_23 e = .conflict ↔ conflictFacts check_2825c2053589_23 e :=
  conflict_iff check_2825c2053589_23 e
example : tests check_2825c2053589_23 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第三十一条（节选）　驾驶人、乘车人不得向车外抛洒物品。
直接禁止行为
-/
def check_eabe4aa2086b_31 : Rule := ⟨.direct, "驾驶人、乘车人", "", "向车外抛洒物品"⟩
theorem rule_eabe4aa2086b_31 (e : Evidence) :
    review check_eabe4aa2086b_31 e = .conflict ↔ conflictFacts check_eabe4aa2086b_31 e :=
  conflict_iff check_eabe4aa2086b_31 e
example : tests check_eabe4aa2086b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十条（节选）　禁止将生活垃圾、工业固体废物、危险废物等混入建筑废弃物。
直接禁止行为
-/
def check_47a0a6bebe7d_10 : Rule := ⟨.direct, "", "", "将生活垃圾、工业固体废物、危险废物等混入建筑废弃物"⟩
theorem rule_47a0a6bebe7d_10 (e : Evidence) :
    review check_47a0a6bebe7d_10 e = .conflict ↔ conflictFacts check_47a0a6bebe7d_10 e :=
  conflict_iff check_47a0a6bebe7d_10 e
example : tests check_47a0a6bebe7d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第十二条（节选）　禁止在临时性利用的无居民海岛建造永久性建筑物或者设施。
直接禁止行为
-/
def check_73d64131dfb5_12 : Rule := ⟨.direct, "", "", "在临时性利用的无居民海岛建造永久性建筑物或者设施"⟩
theorem rule_73d64131dfb5_12 (e : Evidence) :
    review check_73d64131dfb5_12 e = .conflict ↔ conflictFacts check_73d64131dfb5_12 e :=
  conflict_iff check_73d64131dfb5_12 e
example : tests check_73d64131dfb5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第二十三条（节选）　禁止从无疫区外调入动物排泄物和以动物排泄物为主要原料的混合肥料。
直接禁止行为
-/
def check_628777519e11_23 : Rule := ⟨.direct, "", "", "从无疫区外调入动物排泄物和以动物排泄物为主要原料的混合肥料"⟩
theorem rule_628777519e11_23 (e : Evidence) :
    review check_628777519e11_23 e = .conflict ↔ conflictFacts check_628777519e11_23 e :=
  conflict_iff check_628777519e11_23 e
example : tests check_628777519e11_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十九条（节选）　禁止擅自销毁档案。
擅自行为限制
-/
def check_51c366a4ef51_29 : Rule := ⟨.unilateral, "", "擅自", "销毁档案"⟩
theorem rule_51c366a4ef51_29 (e : Evidence) :
    review check_51c366a4ef51_29 e = .conflict ↔ conflictFacts check_51c366a4ef51_29 e :=
  conflict_iff check_51c366a4ef51_29 e
example : tests check_51c366a4ef51_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十五条（节选）　其他组织和个人不得向社会发布气象灾害预警信息。
直接禁止行为
-/
def check_b8060134f688_25 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布气象灾害预警信息"⟩
theorem rule_b8060134f688_25 (e : Evidence) :
    review check_b8060134f688_25 e = .conflict ↔ conflictFacts check_b8060134f688_25 e :=
  conflict_iff check_b8060134f688_25 e
example : tests check_b8060134f688_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十四条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
直接禁止行为
-/
def check_a4849ce809c9_24 : Rule := ⟨.direct, "在堤防和护堤地，", "", "建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动"⟩
theorem rule_a4849ce809c9_24 (e : Evidence) :
    review check_a4849ce809c9_24 e = .conflict ↔ conflictFacts check_a4849ce809c9_24 e :=
  conflict_iff check_a4849ce809c9_24 e
example : tests check_a4849ce809c9_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十七条（节选）　禁止任何组织和个人非法采砂。
直接禁止行为
-/
def check_a4849ce809c9_37 : Rule := ⟨.direct, "", "", "任何组织和个人非法采砂"⟩
theorem rule_a4849ce809c9_37 (e : Evidence) :
    review check_a4849ce809c9_37 e = .conflict ↔ conflictFacts check_a4849ce809c9_37 e :=
  conflict_iff check_a4849ce809c9_37 e
example : tests check_a4849ce809c9_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十九条（节选）　丁字湾、鳌山湾、唐岛湾、灵山湾、古镇口湾、龙湾海岸带范围内，禁止新建或者扩建化学制浆造纸、化工、印染、电镀、电解、酿造、炼油、制革、有色金属冶炼、水泥、岸边冲滩拆船以及其他严重污染海洋环境的工业生产项目。
直接禁止行为
-/
def check_c4af96de9cfd_29 : Rule := ⟨.direct, "丁字湾、鳌山湾、唐岛湾、灵山湾、古镇口湾、龙湾海岸带范围内，", "", "新建或者扩建化学制浆造纸、化工、印染、电镀、电解、酿造、炼油、制革、有色金属冶炼、水泥、岸边冲滩拆船以及其他严重污染海洋环境的工业生产项目"⟩
theorem rule_c4af96de9cfd_29 (e : Evidence) :
    review check_c4af96de9cfd_29 e = .conflict ↔ conflictFacts check_c4af96de9cfd_29 e :=
  conflict_iff check_c4af96de9cfd_29 e
example : tests check_c4af96de9cfd_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十七条（节选）　禁止在禁渔区或者禁渔期内销售非法捕捞的渔获物。
直接禁止行为
-/
def check_0072a0012f50_27 : Rule := ⟨.direct, "", "", "在禁渔区或者禁渔期内销售非法捕捞的渔获物"⟩
theorem rule_0072a0012f50_27 (e : Evidence) :
    review check_0072a0012f50_27 e = .conflict ↔ conflictFacts check_0072a0012f50_27 e :=
  conflict_iff check_0072a0012f50_27 e
example : tests check_0072a0012f50_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第二十五条（节选）　公益性海洋牧场内不得从事海水养殖、渔业资源捕捞和其他经营性利用活动。
直接禁止行为
-/
def check_639bd327ba7c_25 : Rule := ⟨.direct, "公益性海洋牧场内", "", "从事海水养殖、渔业资源捕捞和其他经营性利用活动"⟩
theorem rule_639bd327ba7c_25 (e : Evidence) :
    review check_639bd327ba7c_25 e = .conflict ↔ conflictFacts check_639bd327ba7c_25 e :=
  conflict_iff check_639bd327ba7c_25 e
example : tests check_639bd327ba7c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第二十八条（节选）　禁止海洋牧场经营者向海洋排放固体垃圾、生活污水、含油污水以及其他污染物。
直接禁止行为
-/
def check_639bd327ba7c_28 : Rule := ⟨.direct, "", "", "海洋牧场经营者向海洋排放固体垃圾、生活污水、含油污水以及其他污染物"⟩
theorem rule_639bd327ba7c_28 (e : Evidence) :
    review check_639bd327ba7c_28 e = .conflict ↔ conflictFacts check_639bd327ba7c_28 e :=
  conflict_iff check_639bd327ba7c_28 e
example : tests check_639bd327ba7c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十条（节选）　禁止在胶州湾、唐岛湾、古镇口湾、丁字湾等半封闭海湾和入海河口建设影响潮汐通道和行洪安全以及降低水体交换能力和纳潮量的工程项目。
直接禁止行为
-/
def check_aaa49c3aa5b6_20 : Rule := ⟨.direct, "", "", "在胶州湾、唐岛湾、古镇口湾、丁字湾等半封闭海湾和入海河口建设影响潮汐通道和行洪安全以及降低水体交换能力和纳潮量的工程项目"⟩
theorem rule_aaa49c3aa5b6_20 (e : Evidence) :
    review check_aaa49c3aa5b6_20 e = .conflict ↔ conflictFacts check_aaa49c3aa5b6_20 e :=
  conflict_iff check_aaa49c3aa5b6_20 e
example : tests check_aaa49c3aa5b6_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十五条（节选）　在海上从事旅游、垂钓等活动的单位和个人，不得将产生的废弃物弃置海域。
直接禁止行为
-/
def check_aaa49c3aa5b6_25 : Rule := ⟨.direct, "在海上从事旅游、垂钓等活动的单位和个人，", "", "将产生的废弃物弃置海域"⟩
theorem rule_aaa49c3aa5b6_25 (e : Evidence) :
    review check_aaa49c3aa5b6_25 e = .conflict ↔ conflictFacts check_aaa49c3aa5b6_25 e :=
  conflict_iff check_aaa49c3aa5b6_25 e
example : tests check_aaa49c3aa5b6_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十七条（节选）　禁止在沿海陆域建设不符合国家产业政策的化学制浆造纸、化工、印染、制革、电镀、酿造、炼油、岸边冲滩拆船及其他严重污染海洋环境的生产项目。
直接禁止行为
-/
def check_aaa49c3aa5b6_27 : Rule := ⟨.direct, "", "", "在沿海陆域建设不符合国家产业政策的化学制浆造纸、化工、印染、制革、电镀、酿造、炼油、岸边冲滩拆船及其他严重污染海洋环境的生产项目"⟩
theorem rule_aaa49c3aa5b6_27 (e : Evidence) :
    review check_aaa49c3aa5b6_27 e = .conflict ↔ conflictFacts check_aaa49c3aa5b6_27 e :=
  conflict_iff check_aaa49c3aa5b6_27 e
example : tests check_aaa49c3aa5b6_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六十一条（节选）　物业服务人不得擅自调整物业服务收费标准。
擅自行为限制
-/
def check_8eaa158c8689_61 : Rule := ⟨.unilateral, "物业服务人", "擅自", "调整物业服务收费标准"⟩
theorem rule_8eaa158c8689_61 (e : Evidence) :
    review check_8eaa158c8689_61 e = .conflict ↔ conflictFacts check_8eaa158c8689_61 e :=
  conflict_iff check_8eaa158c8689_61 e
example : tests check_8eaa158c8689_61 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十二条（节选）　捐赠财产不得用于红十字会机构及其在编人员的经费支出。
直接禁止行为
-/
def check_f178e0000861_32 : Rule := ⟨.direct, "捐赠财产", "", "用于红十字会机构及其在编人员的经费支出"⟩
theorem rule_f178e0000861_32 (e : Evidence) :
    review check_f178e0000861_32 e = .conflict ↔ conflictFacts check_f178e0000861_32 e :=
  conflict_iff check_f178e0000861_32 e
example : tests check_f178e0000861_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十三条（节选）　禁止毁坏胶州湾保护范围内的山体、林木、湿地和绿地。
直接禁止行为
-/
def check_d42550b1628a_23 : Rule := ⟨.direct, "", "", "毁坏胶州湾保护范围内的山体、林木、湿地和绿地"⟩
theorem rule_d42550b1628a_23 (e : Evidence) :
    review check_d42550b1628a_23 e = .conflict ↔ conflictFacts check_d42550b1628a_23 e :=
  conflict_iff check_d42550b1628a_23 e
example : tests check_d42550b1628a_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十六条（节选）　经批复的绩效目标不得随意变更；
直接禁止行为
-/
def check_a4cb8e30f921_16 : Rule := ⟨.direct, "经批复的绩效目标", "", "随意变更"⟩
theorem rule_a4cb8e30f921_16 (e : Evidence) :
    review check_a4cb8e30f921_16 e = .conflict ↔ conflictFacts check_a4cb8e30f921_16 e :=
  conflict_iff check_a4cb8e30f921_16 e
example : tests check_a4cb8e30f921_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十五条（节选）　饮用水水源保护区一经划定，不得擅自调整或者取消。
擅自行为限制
-/
def check_018cd44129b4_15 : Rule := ⟨.unilateral, "饮用水水源保护区一经划定，", "擅自", "调整或者取消"⟩
theorem rule_018cd44129b4_15 (e : Evidence) :
    review check_018cd44129b4_15 e = .conflict ↔ conflictFacts check_018cd44129b4_15 e :=
  conflict_iff check_018cd44129b4_15 e
example : tests check_018cd44129b4_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
