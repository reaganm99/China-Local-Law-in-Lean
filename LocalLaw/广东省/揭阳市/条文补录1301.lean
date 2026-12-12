import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十五条（节选）　对揭阳古城内的河、溪、池等水体，任何单位和个人不得擅自改变其堤坡、宽窄、深浅和走向等自然状态。
擅自行为限制
-/
def check_be9b879c95b4_35 : Rule := ⟨.unilateral, "对揭阳古城内的河、溪、池等水体，任何单位和个人", "擅自", "改变其堤坡、宽窄、深浅和走向等自然状态"⟩
theorem rule_be9b879c95b4_35 (e : Evidence) :
    review check_be9b879c95b4_35 e = .conflict ↔ conflictFacts check_be9b879c95b4_35 e :=
  conflict_iff check_be9b879c95b4_35 e
example : tests check_be9b879c95b4_35 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第二十四条（节选）　国家机关、社会团体和其他公益、公用企业事业单位办公场所的专用停车场对在工作时间前来办理事务的人员的车辆，不得收取停车费用。
直接禁止行为
-/
def check_218ae6f58736_24 : Rule := ⟨.direct, "国家机关、社会团体和其他公益、公用企业事业单位办公场所的专用停车场对在工作时间前来办理事务的人员的车辆，", "", "收取停车费用"⟩
theorem rule_218ae6f58736_24 (e : Evidence) :
    review check_218ae6f58736_24 e = .conflict ↔ conflictFacts check_218ae6f58736_24 e :=
  conflict_iff check_218ae6f58736_24 e
example : tests check_218ae6f58736_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第三十五条（节选）　禁止机动车在临停快走区域超时停放。
直接禁止行为
-/
def check_218ae6f58736_35 : Rule := ⟨.direct, "", "", "机动车在临停快走区域超时停放"⟩
theorem rule_218ae6f58736_35 (e : Evidence) :
    review check_218ae6f58736_35 e = .conflict ↔ conflictFacts check_218ae6f58736_35 e :=
  conflict_iff check_218ae6f58736_35 e
example : tests check_218ae6f58736_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_7c8889f3aa24_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_7c8889f3aa24_4 (e : Evidence) :
    review check_7c8889f3aa24_4 e = .conflict ↔ conflictFacts check_7c8889f3aa24_4 e :=
  conflict_iff check_7c8889f3aa24_4 e
example : tests check_7c8889f3aa24_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十九条（节选）　不得占用城市道路和广场等公共场所从事经营性车辆清洗、维修活动。
直接禁止行为
-/
def check_08d869833df1_29 : Rule := ⟨.direct, "", "", "占用城市道路和广场等公共场所从事经营性车辆清洗、维修活动"⟩
theorem rule_08d869833df1_29 (e : Evidence) :
    review check_08d869833df1_29 e = .conflict ↔ conflictFacts check_08d869833df1_29 e :=
  conflict_iff check_08d869833df1_29 e
example : tests check_08d869833df1_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十五条（节选）　超市、商场、集贸市场等商品零售场所不得无偿或者变相无偿向消费者提供塑料购物袋。
直接禁止行为
-/
def check_f77949ce1559_15 : Rule := ⟨.direct, "超市、商场、集贸市场等商品零售场所", "", "无偿或者变相无偿向消费者提供塑料购物袋"⟩
theorem rule_f77949ce1559_15 (e : Evidence) :
    review check_f77949ce1559_15 e = .conflict ↔ conflictFacts check_f77949ce1559_15 e :=
  conflict_iff check_f77949ce1559_15 e
example : tests check_f77949ce1559_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十条（节选）　禁止任何单位和个人随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_f77949ce1559_20 : Rule := ⟨.direct, "", "", "任何单位和个人随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_f77949ce1559_20 (e : Evidence) :
    review check_f77949ce1559_20 e = .conflict ↔ conflictFacts check_f77949ce1559_20 e :=
  conflict_iff check_f77949ce1559_20 e
example : tests check_f77949ce1559_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第二十一条（节选）　禁止以歪曲、亵渎、丑化、否定等不当方式利用红色资源。
直接禁止行为
-/
def check_07b05795941d_21 : Rule := ⟨.direct, "", "", "以歪曲、亵渎、丑化、否定等不当方式利用红色资源"⟩
theorem rule_07b05795941d_21 (e : Evidence) :
    review check_07b05795941d_21 e = .conflict ↔ conflictFacts check_07b05795941d_21 e :=
  conflict_iff check_07b05795941d_21 e
example : tests check_07b05795941d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第十六条（节选）　禁止新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目。
直接禁止行为
-/
def check_ff3fc6fe5f77_16 : Rule := ⟨.direct, "", "", "新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目"⟩
theorem rule_ff3fc6fe5f77_16 (e : Evidence) :
    review check_ff3fc6fe5f77_16 e = .conflict ↔ conflictFacts check_ff3fc6fe5f77_16 e :=
  conflict_iff check_ff3fc6fe5f77_16 e
example : tests check_ff3fc6fe5f77_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
