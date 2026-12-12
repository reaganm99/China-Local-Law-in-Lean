import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第六条（节选）　工业一级区块范围界线内规划工业用地不得调整为非工业用途。
直接禁止行为
-/
def check_9fe79acee7f5_6 : Rule := ⟨.direct, "工业一级区块范围界线内规划工业用地", "", "调整为非工业用途"⟩
theorem rule_9fe79acee7f5_6 (e : Evidence) :
    review check_9fe79acee7f5_6 e = .conflict ↔ conflictFacts check_9fe79acee7f5_6 e :=
  conflict_iff check_9fe79acee7f5_6 e
example : tests check_9fe79acee7f5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十一条（节选）　以出让方式提供国有土地使用权的住宅、商业、办公类建设项目，不得降低规划条件确定的绿地率。
直接禁止行为
-/
def check_ef31bf28e3d3_11 : Rule := ⟨.direct, "以出让方式提供国有土地使用权的住宅、商业、办公类建设项目，", "", "降低规划条件确定的绿地率"⟩
theorem rule_ef31bf28e3d3_11 (e : Evidence) :
    review check_ef31bf28e3d3_11 e = .conflict ↔ conflictFacts check_ef31bf28e3d3_11 e :=
  conflict_iff check_ef31bf28e3d3_11 e
example : tests check_ef31bf28e3d3_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十五条（节选）　家政服务机构、家政服务人员、家政服务消费者不得隐瞒相关人员患有传染性疾病或者其他可能危及他人人身和财产安全的重要事实或者提供虚假情况。
直接禁止行为
-/
def check_a77f55251856_15 : Rule := ⟨.direct, "家政服务机构、家政服务人员、家政服务消费者", "", "隐瞒相关人员患有传染性疾病或者其他可能危及他人人身和财产安全的重要事实或者提供虚假情况"⟩
theorem rule_a77f55251856_15 (e : Evidence) :
    review check_a77f55251856_15 e = .conflict ↔ conflictFacts check_a77f55251856_15 e :=
  conflict_iff check_a77f55251856_15 e
example : tests check_a77f55251856_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十五条（节选）　主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，不得堆放、吊挂有碍市容或者危及安全的物品。
直接禁止行为
-/
def check_82ed56df4de1_15 : Rule := ⟨.direct, "主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，", "", "堆放、吊挂有碍市容或者危及安全的物品"⟩
theorem rule_82ed56df4de1_15 (e : Evidence) :
    review check_82ed56df4de1_15 e = .conflict ↔ conflictFacts check_82ed56df4de1_15 e :=
  conflict_iff check_82ed56df4de1_15 e
example : tests check_82ed56df4de1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第二十三条（节选）　禁止机动车辆司乘人员向车外抛撒物品。
直接禁止行为
-/
def check_82ed56df4de1_23 : Rule := ⟨.direct, "", "", "机动车辆司乘人员向车外抛撒物品"⟩
theorem rule_82ed56df4de1_23 (e : Evidence) :
    review check_82ed56df4de1_23 e = .conflict ↔ conflictFacts check_82ed56df4de1_23 e :=
  conflict_iff check_82ed56df4de1_23 e
example : tests check_82ed56df4de1_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十九条（节选）　禁止将餐厨垃圾交由未依法取得餐厨垃圾收运、处置许可的单位或者个人处理。
直接禁止行为
-/
def check_82ed56df4de1_39 : Rule := ⟨.direct, "", "", "将餐厨垃圾交由未依法取得餐厨垃圾收运、处置许可的单位或者个人处理"⟩
theorem rule_82ed56df4de1_39 (e : Evidence) :
    review check_82ed56df4de1_39 e = .conflict ↔ conflictFacts check_82ed56df4de1_39 e :=
  conflict_iff check_82ed56df4de1_39 e
example : tests check_82ed56df4de1_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十二条（节选）　新建、改建、扩建城镇照明设施不得采用低效照明产品。
直接禁止行为
-/
def check_dc034aa30139_32 : Rule := ⟨.direct, "新建、改建、扩建城镇照明设施", "", "采用低效照明产品"⟩
theorem rule_dc034aa30139_32 (e : Evidence) :
    review check_dc034aa30139_32 e = .conflict ↔ conflictFacts check_dc034aa30139_32 e :=
  conflict_iff check_dc034aa30139_32 e
example : tests check_dc034aa30139_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第七条（节选）　编制和修改县（市）教育设施布局专项规划，不得擅自改变市教育设施布局专项规划确定的相关强制性内容、约束性指标。
擅自行为限制
-/
def check_3a601538e98a_7 : Rule := ⟨.unilateral, "编制和修改县（市）教育设施布局专项规划，", "擅自", "改变市教育设施布局专项规划确定的相关强制性内容、约束性指标"⟩
theorem rule_3a601538e98a_7 (e : Evidence) :
    review check_3a601538e98a_7 e = .conflict ↔ conflictFacts check_3a601538e98a_7 e :=
  conflict_iff check_3a601538e98a_7 e
example : tests check_3a601538e98a_7 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第九条（节选）　楠溪江保护范围内禁止新建、改建、扩建耗水量大或者破坏、污染生态环境的工业项目。
直接禁止行为
-/
def check_081b90d7483a_9 : Rule := ⟨.direct, "楠溪江保护范围内", "", "新建、改建、扩建耗水量大或者破坏、污染生态环境的工业项目"⟩
theorem rule_081b90d7483a_9 (e : Evidence) :
    review check_081b90d7483a_9 e = .conflict ↔ conflictFacts check_081b90d7483a_9 e :=
  conflict_iff check_081b90d7483a_9 e
example : tests check_081b90d7483a_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第三十三条（节选）　业主委员会任期届满前六十日内，不得就选聘、解聘物业服务人组织召开业主大会会议。
直接禁止行为
-/
def check_a02c5e47175c_33 : Rule := ⟨.direct, "业主委员会任期届满前六十日内，", "", "就选聘、解聘物业服务人组织召开业主大会会议"⟩
theorem rule_a02c5e47175c_33 (e : Evidence) :
    review check_a02c5e47175c_33 e = .conflict ↔ conflictFacts check_a02c5e47175c_33 e :=
  conflict_iff check_a02c5e47175c_33 e
example : tests check_a02c5e47175c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五十一条（节选）　业主、非业主使用人、物业服务人不得占用、堵塞、封闭疏散通道、安全出口、消防车通道；
直接禁止行为
-/
def check_a02c5e47175c_51 : Rule := ⟨.direct, "业主、非业主使用人、物业服务人", "", "占用、堵塞、封闭疏散通道、安全出口、消防车通道"⟩
theorem rule_a02c5e47175c_51 (e : Evidence) :
    review check_a02c5e47175c_51 e = .conflict ↔ conflictFacts check_a02c5e47175c_51 e :=
  conflict_iff check_a02c5e47175c_51 e
example : tests check_a02c5e47175c_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
