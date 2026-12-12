import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十三条（节选）　政府投资建设管理的公园和依托历史建筑建设的公园，禁止设置改变公园和历史建筑等公共资源属性、与公园功能无关的场所。
直接禁止行为
-/
def check_e469d20e0ef2_13 : Rule := ⟨.direct, "政府投资建设管理的公园和依托历史建筑建设的公园，", "", "设置改变公园和历史建筑等公共资源属性、与公园功能无关的场所"⟩
theorem rule_e469d20e0ef2_13 (e : Evidence) :
    review check_e469d20e0ef2_13 e = .conflict ↔ conflictFacts check_e469d20e0ef2_13 e :=
  conflict_iff check_e469d20e0ef2_13 e
example : tests check_e469d20e0ef2_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十六条（节选）　主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，不得堆放、吊挂有碍市容或者危及安全的物品。
直接禁止行为
-/
def check_36b59f62c8a6_16 : Rule := ⟨.direct, "主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，", "", "堆放、吊挂有碍市容或者危及安全的物品"⟩
theorem rule_36b59f62c8a6_16 (e : Evidence) :
    review check_36b59f62c8a6_16 e = .conflict ↔ conflictFacts check_36b59f62c8a6_16 e :=
  conflict_iff check_36b59f62c8a6_16 e
example : tests check_36b59f62c8a6_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二十一条（节选）　禁止在快车道、人行道、交通隔离设施、行道树、绿篱、桥涵护栏上堆放、晾晒、悬挂有碍市容的物品。
直接禁止行为
-/
def check_36b59f62c8a6_21 : Rule := ⟨.direct, "", "", "在快车道、人行道、交通隔离设施、行道树、绿篱、桥涵护栏上堆放、晾晒、悬挂有碍市容的物品"⟩
theorem rule_36b59f62c8a6_21 (e : Evidence) :
    review check_36b59f62c8a6_21 e = .conflict ↔ conflictFacts check_36b59f62c8a6_21 e :=
  conflict_iff check_36b59f62c8a6_21 e
example : tests check_36b59f62c8a6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二十三条（节选）　禁止违法占用广场、人行道等公共区域停放机动车辆。
直接禁止行为
-/
def check_36b59f62c8a6_23 : Rule := ⟨.direct, "", "", "违法占用广场、人行道等公共区域停放机动车辆"⟩
theorem rule_36b59f62c8a6_23 (e : Evidence) :
    review check_36b59f62c8a6_23 e = .conflict ↔ conflictFacts check_36b59f62c8a6_23 e :=
  conflict_iff check_36b59f62c8a6_23 e
example : tests check_36b59f62c8a6_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十二条（节选）　禁止擅自关闭、闲置、拆除环境卫生设施。
擅自行为限制
-/
def check_36b59f62c8a6_32 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置、拆除环境卫生设施"⟩
theorem rule_36b59f62c8a6_32 (e : Evidence) :
    review check_36b59f62c8a6_32 e = .conflict ↔ conflictFacts check_36b59f62c8a6_32 e :=
  conflict_iff check_36b59f62c8a6_32 e
example : tests check_36b59f62c8a6_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十八条（节选）　不得擅自拆除、更换取水计量设施。
擅自行为限制
-/
def check_15da487a9699_18 : Rule := ⟨.unilateral, "", "擅自", "拆除、更换取水计量设施"⟩
theorem rule_15da487a9699_18 (e : Evidence) :
    review check_15da487a9699_18 e = .conflict ↔ conflictFacts check_15da487a9699_18 e :=
  conflict_iff check_15da487a9699_18 e
example : tests check_15da487a9699_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第二十一条（节选）　禁止交易深层地下水取水权。
直接禁止行为
-/
def check_15da487a9699_21 : Rule := ⟨.direct, "", "", "交易深层地下水取水权"⟩
theorem rule_15da487a9699_21 (e : Evidence) :
    review check_15da487a9699_21 e = .conflict ↔ conflictFacts check_15da487a9699_21 e :=
  conflict_iff check_15da487a9699_21 e
example : tests check_15da487a9699_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十七条（节选）　禁止违法占用、取水、填埋、堵截、遮掩水体水面。
直接禁止行为
-/
def check_9205a9b4e796_17 : Rule := ⟨.direct, "", "", "违法占用、取水、填埋、堵截、遮掩水体水面"⟩
theorem rule_9205a9b4e796_17 (e : Evidence) :
    review check_9205a9b4e796_17 e = .conflict ↔ conflictFacts check_9205a9b4e796_17 e :=
  conflict_iff check_9205a9b4e796_17 e
example : tests check_9205a9b4e796_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十三条（节选）　依法保护淮阳龙湖保护区的文化景观、历史遗迹（址）、特色建筑等历史文化资源和不可移动文物，禁止擅自迁移、拆除、改变。
擅自行为限制
-/
def check_9205a9b4e796_23 : Rule := ⟨.unilateral, "依法保护淮阳龙湖保护区的文化景观、历史遗迹（址）、特色建筑等历史文化资源和不可移动文物，", "擅自", "迁移、拆除、改变"⟩
theorem rule_9205a9b4e796_23 (e : Evidence) :
    review check_9205a9b4e796_23 e = .conflict ↔ conflictFacts check_9205a9b4e796_23 e :=
  conflict_iff check_9205a9b4e796_23 e
example : tests check_9205a9b4e796_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十四条（节选）　禁止超出淮阳龙湖生态资源的再生能力或者给野生动、植物物种造成永久性损害的行为。
直接禁止行为
-/
def check_9205a9b4e796_24 : Rule := ⟨.direct, "", "", "超出淮阳龙湖生态资源的再生能力或者给野生动、植物物种造成永久性损害的行为"⟩
theorem rule_9205a9b4e796_24 (e : Evidence) :
    review check_9205a9b4e796_24 e = .conflict ↔ conflictFacts check_9205a9b4e796_24 e :=
  conflict_iff check_9205a9b4e796_24 e
example : tests check_9205a9b4e796_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十五条（节选）　禁止开展任何与湿地生态系统保护和管理无关的其他活动。
直接禁止行为
-/
def check_9205a9b4e796_25 : Rule := ⟨.direct, "", "", "开展任何与湿地生态系统保护和管理无关的其他活动"⟩
theorem rule_9205a9b4e796_25 (e : Evidence) :
    review check_9205a9b4e796_25 e = .conflict ↔ conflictFacts check_9205a9b4e796_25 e :=
  conflict_iff check_9205a9b4e796_25 e
example : tests check_9205a9b4e796_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十六条（节选）　在港口和航道航行、停泊或者作业的船舶，不得违反法律、法规的规定排放污染物。
直接禁止行为
-/
def check_d8893af754f2_46 : Rule := ⟨.direct, "在港口和航道航行、停泊或者作业的船舶，", "", "违反法律、法规的规定排放污染物"⟩
theorem rule_d8893af754f2_46 (e : Evidence) :
    review check_d8893af754f2_46 e = .conflict ↔ conflictFacts check_d8893af754f2_46 e :=
  conflict_iff check_d8893af754f2_46 e
example : tests check_d8893af754f2_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十六条（节选）　禁止非法侵占贾鲁河水域、岸线。
直接禁止行为
-/
def check_d6b620e80e3c_36 : Rule := ⟨.direct, "", "", "非法侵占贾鲁河水域、岸线"⟩
theorem rule_d6b620e80e3c_36 (e : Evidence) :
    review check_d6b620e80e3c_36 e = .conflict ↔ conflictFacts check_d6b620e80e3c_36 e :=
  conflict_iff check_d6b620e80e3c_36 e
example : tests check_d6b620e80e3c_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
