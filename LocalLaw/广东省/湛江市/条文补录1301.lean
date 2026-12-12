import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第十条（节选）　政务服务事项不得增设无法律、法规、规章依据的办理条件和环节。
直接禁止行为
-/
def check_5f37970b3d5d_10 : Rule := ⟨.direct, "政务服务事项", "", "增设无法律、法规、规章依据的办理条件和环节"⟩
theorem rule_5f37970b3d5d_10 (e : Evidence) :
    review check_5f37970b3d5d_10 e = .conflict ↔ conflictFacts check_5f37970b3d5d_10 e :=
  conflict_iff check_5f37970b3d5d_10 e
example : tests check_5f37970b3d5d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第十三条（节选）　公园内不得建设与公园功能无关的建(构)筑物。
直接禁止行为
-/
def check_ef5102b19337_13 : Rule := ⟨.direct, "公园内", "", "建设与公园功能无关的建(构)筑物"⟩
theorem rule_ef5102b19337_13 (e : Evidence) :
    review check_ef5102b19337_13 e = .conflict ↔ conflictFacts check_ef5102b19337_13 e :=
  conflict_iff check_ef5102b19337_13 e
example : tests check_ef5102b19337_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十三条（节选）　公园内不得设置影响公园景观的牌匾、横幅等广告。
直接禁止行为
-/
def check_ef5102b19337_23 : Rule := ⟨.direct, "公园内", "", "设置影响公园景观的牌匾、横幅等广告"⟩
theorem rule_ef5102b19337_23 (e : Evidence) :
    review check_ef5102b19337_23 e = .conflict ↔ conflictFacts check_ef5102b19337_23 e :=
  conflict_iff check_ef5102b19337_23 e
example : tests check_ef5102b19337_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十七条（节选）　公园内禁止使用高音广播喇叭。
直接禁止行为
-/
def check_ef5102b19337_27 : Rule := ⟨.direct, "公园内", "", "使用高音广播喇叭"⟩
theorem rule_ef5102b19337_27 (e : Evidence) :
    review check_ef5102b19337_27 e = .conflict ↔ conflictFacts check_ef5102b19337_27 e :=
  conflict_iff check_ef5102b19337_27 e
example : tests check_ef5102b19337_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十二条（节选）　禁止在历史建筑上刻划、涂污和有其他影响安全和景观的行为。
直接禁止行为
-/
def check_80df0ed8ef3c_22 : Rule := ⟨.direct, "", "", "在历史建筑上刻划、涂污和有其他影响安全和景观的行为"⟩
theorem rule_80df0ed8ef3c_22 (e : Evidence) :
    review check_80df0ed8ef3c_22 e = .conflict ↔ conflictFacts check_80df0ed8ef3c_22 e :=
  conflict_iff check_80df0ed8ef3c_22 e
example : tests check_80df0ed8ef3c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十七条（节选）　主要街道的临街建（构）筑物的阳台和窗外，不得堆放、吊挂有碍市容的物品。
直接禁止行为
-/
def check_da9342de2aa1_17 : Rule := ⟨.direct, "主要街道的临街建（构）筑物的阳台和窗外，", "", "堆放、吊挂有碍市容的物品"⟩
theorem rule_da9342de2aa1_17 (e : Evidence) :
    review check_da9342de2aa1_17 e = .conflict ↔ conflictFacts check_da9342de2aa1_17 e :=
  conflict_iff check_da9342de2aa1_17 e
example : tests check_da9342de2aa1_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十八条（节选）　维修或者清疏管道、沟渠等所产生的余泥、污物不得直接向城市道路排放。
直接禁止行为
-/
def check_da9342de2aa1_18 : Rule := ⟨.direct, "维修或者清疏管道、沟渠等所产生的余泥、污物", "", "直接向城市道路排放"⟩
theorem rule_da9342de2aa1_18 (e : Evidence) :
    review check_da9342de2aa1_18 e = .conflict ↔ conflictFacts check_da9342de2aa1_18 e :=
  conflict_iff check_da9342de2aa1_18 e
example : tests check_da9342de2aa1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二十五条（节选）　禁止在候车亭、候车站牌、电线杆、路灯杆、栏杆、配电箱、门窗、阅报栏、指示标牌、消防等设施和树木、建筑物外墙、公共区域的地面上涂写、刻画、张贴。
直接禁止行为
-/
def check_da9342de2aa1_25 : Rule := ⟨.direct, "", "", "在候车亭、候车站牌、电线杆、路灯杆、栏杆、配电箱、门窗、阅报栏、指示标牌、消防等设施和树木、建筑物外墙、公共区域的地面上涂写、刻画、张贴"⟩
theorem rule_da9342de2aa1_25 (e : Evidence) :
    review check_da9342de2aa1_25 e = .conflict ↔ conflictFacts check_da9342de2aa1_25 e :=
  conflict_iff check_da9342de2aa1_25 e
example : tests check_da9342de2aa1_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二十六条（节选）　禁止在城市道路和其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣服、吊挂物品等。
直接禁止行为
-/
def check_da9342de2aa1_26 : Rule := ⟨.direct, "", "", "在城市道路和其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣服、吊挂物品等"⟩
theorem rule_da9342de2aa1_26 (e : Evidence) :
    review check_da9342de2aa1_26 e = .conflict ↔ conflictFacts check_da9342de2aa1_26 e :=
  conflict_iff check_da9342de2aa1_26 e
example : tests check_da9342de2aa1_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二十九条（节选）　临街商业、饮食业等行业的经营者不得超出门、窗、外墙进行店外经营、作业或者展示商品。
直接禁止行为
-/
def check_da9342de2aa1_29 : Rule := ⟨.direct, "临街商业、饮食业等行业的经营者", "", "超出门、窗、外墙进行店外经营、作业或者展示商品"⟩
theorem rule_da9342de2aa1_29 (e : Evidence) :
    review check_da9342de2aa1_29 e = .conflict ↔ conflictFacts check_da9342de2aa1_29 e :=
  conflict_iff check_da9342de2aa1_29 e
example : tests check_da9342de2aa1_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第三十七条（节选）　禁止随意倾倒、抛撒、堆放或者焚烧生活垃圾。
直接禁止行为
-/
def check_da9342de2aa1_37 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放或者焚烧生活垃圾"⟩
theorem rule_da9342de2aa1_37 (e : Evidence) :
    review check_da9342de2aa1_37 e = .conflict ↔ conflictFacts check_da9342de2aa1_37 e :=
  conflict_iff check_da9342de2aa1_37 e
example : tests check_da9342de2aa1_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第二十条（节选）　湖光岩景区内禁止开采地下水。
直接禁止行为
-/
def check_d16a7ba4c34c_20 : Rule := ⟨.direct, "湖光岩景区内", "", "开采地下水"⟩
theorem rule_d16a7ba4c34c_20 (e : Evidence) :
    review check_d16a7ba4c34c_20 e = .conflict ↔ conflictFacts check_d16a7ba4c34c_20 e :=
  conflict_iff check_d16a7ba4c34c_20 e
example : tests check_d16a7ba4c34c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第二十二条（节选）　没有划定停车泊位的，车辆停放不得影响道路通行和市容环境。
直接禁止行为
-/
def check_78d00f07eaef_22 : Rule := ⟨.direct, "没有划定停车泊位的，车辆停放", "", "影响道路通行和市容环境"⟩
theorem rule_78d00f07eaef_22 (e : Evidence) :
    review check_78d00f07eaef_22 e = .conflict ↔ conflictFacts check_78d00f07eaef_22 e :=
  conflict_iff check_78d00f07eaef_22 e
example : tests check_78d00f07eaef_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第二十五条（节选）　禁止在建筑物楼梯间、楼道、疏散通道、安全出口、消防车通道等区域停放电动自行车或者为电动自行车充电。
直接禁止行为
-/
def check_78d00f07eaef_25 : Rule := ⟨.direct, "", "", "在建筑物楼梯间、楼道、疏散通道、安全出口、消防车通道等区域停放电动自行车或者为电动自行车充电"⟩
theorem rule_78d00f07eaef_25 (e : Evidence) :
    review check_78d00f07eaef_25 e = .conflict ↔ conflictFacts check_78d00f07eaef_25 e :=
  conflict_iff check_78d00f07eaef_25 e
example : tests check_78d00f07eaef_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
