import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十六条（节选）　公共厕所、停车场所、集贸市场、公交港湾、出租车临时停靠点等不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_acc75c4018f7_16 : Rule := ⟨.unilateral, "公共厕所、停车场所、集贸市场、公交港湾、出租车临时停靠点等", "擅自", "停止使用或者改作他用"⟩
theorem rule_acc75c4018f7_16 (e : Evidence) :
    review check_acc75c4018f7_16 e = .conflict ↔ conflictFacts check_acc75c4018f7_16 e :=
  conflict_iff check_acc75c4018f7_16 e
example : tests check_acc75c4018f7_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十二条（节选）　禁止在城市道路及其他公共场所的树木、护栏、路牌、电线杆等设施上吊挂、晾晒物品；
直接禁止行为
-/
def check_acc75c4018f7_42 : Rule := ⟨.direct, "", "", "在城市道路及其他公共场所的树木、护栏、路牌、电线杆等设施上吊挂、晾晒物品"⟩
theorem rule_acc75c4018f7_42 (e : Evidence) :
    review check_acc75c4018f7_42 e = .conflict ↔ conflictFacts check_acc75c4018f7_42 e :=
  conflict_iff check_acc75c4018f7_42 e
example : tests check_acc75c4018f7_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十八条（节选）　未经相关部门批准，禁止携带珍贵的河湟文化文献典籍和文化介质及其实物载体出境。
须事先取得批准
-/
def check_1d37096abfea_28 : Rule := ⟨.prior .approval, "未经相关部门批准，", "未经相关部门批准", "携带珍贵的河湟文化文献典籍和文化介质及其实物载体出境"⟩
theorem rule_1d37096abfea_28 (e : Evidence) :
    review check_1d37096abfea_28 e = .conflict ↔ conflictFacts check_1d37096abfea_28 e :=
  conflict_iff check_1d37096abfea_28 e
example : tests check_1d37096abfea_28 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十条（节选）　禁止歪曲、贬损红色文化、优秀文化代表人物及事迹；
直接禁止行为
-/
def check_1d37096abfea_40 : Rule := ⟨.direct, "", "", "歪曲、贬损红色文化、优秀文化代表人物及事迹"⟩
theorem rule_1d37096abfea_40 (e : Evidence) :
    review check_1d37096abfea_40 e = .conflict ↔ conflictFacts check_1d37096abfea_40 e :=
  conflict_iff check_1d37096abfea_40 e
example : tests check_1d37096abfea_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十一条（节选）　禁止河湟文化的宣传、展览展示低俗化。
直接禁止行为
-/
def check_1d37096abfea_51 : Rule := ⟨.direct, "", "", "河湟文化的宣传、展览展示低俗化"⟩
theorem rule_1d37096abfea_51 (e : Evidence) :
    review check_1d37096abfea_51 e = .conflict ↔ conflictFacts check_1d37096abfea_51 e :=
  conflict_iff check_1d37096abfea_51 e
example : tests check_1d37096abfea_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第十四条（节选）　患有传染性疾病及其他有碍公共卫生疾病的，治愈前不得从事直接为顾客服务的工作。
直接禁止行为
-/
def check_872408d1a3ee_14 : Rule := ⟨.direct, "患有传染性疾病及其他有碍公共卫生疾病的，治愈前", "", "从事直接为顾客服务的工作"⟩
theorem rule_872408d1a3ee_14 (e : Evidence) :
    review check_872408d1a3ee_14 e = .conflict ↔ conflictFacts check_872408d1a3ee_14 e :=
  conflict_iff check_872408d1a3ee_14 e
example : tests check_872408d1a3ee_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三十三条（节选）　爱国卫生工作未达标的村镇（社区）、单位、学校不得推荐为健康村镇（社区）、单位、学校。
直接禁止行为
-/
def check_872408d1a3ee_33 : Rule := ⟨.direct, "爱国卫生工作未达标的村镇（社区）、单位、学校", "", "推荐为健康村镇（社区）、单位、学校"⟩
theorem rule_872408d1a3ee_33 (e : Evidence) :
    review check_872408d1a3ee_33 e = .conflict ↔ conflictFacts check_872408d1a3ee_33 e :=
  conflict_iff check_872408d1a3ee_33 e
example : tests check_872408d1a3ee_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十六条（节选）　不得允许、强迫未达到法定结婚年龄的人结婚和为未成年人订立婚约。
直接禁止行为
-/
def check_80f7b6d93112_16 : Rule := ⟨.direct, "", "", "允许、强迫未达到法定结婚年龄的人结婚和为未成年人订立婚约"⟩
theorem rule_80f7b6d93112_16 (e : Evidence) :
    review check_80f7b6d93112_16 e = .conflict ↔ conflictFacts check_80f7b6d93112_16 e :=
  conflict_iff check_80f7b6d93112_16 e
example : tests check_80f7b6d93112_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十四条（节选）　环卫设施、停车场所、商场、公交港湾、出租车临时停靠点等不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_bb8826a2bb84_14 : Rule := ⟨.unilateral, "环卫设施、停车场所、商场、公交港湾、出租车临时停靠点等", "擅自", "停止使用或者改作他用"⟩
theorem rule_bb8826a2bb84_14 (e : Evidence) :
    review check_bb8826a2bb84_14 e = .conflict ↔ conflictFacts check_bb8826a2bb84_14 e :=
  conflict_iff check_bb8826a2bb84_14 e
example : tests check_bb8826a2bb84_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十一条（节选）　禁止城市规划区湿地范围内从事房地产、休闲度假等不符合生态环境保护的建设项目和开发活动。
直接禁止行为
-/
def check_bb8826a2bb84_31 : Rule := ⟨.direct, "", "", "城市规划区湿地范围内从事房地产、休闲度假等不符合生态环境保护的建设项目和开发活动"⟩
theorem rule_bb8826a2bb84_31 (e : Evidence) :
    review check_bb8826a2bb84_31 e = .conflict ↔ conflictFacts check_bb8826a2bb84_31 e :=
  conflict_iff check_bb8826a2bb84_31 e
example : tests check_bb8826a2bb84_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第十三条（节选）　农作物种质资源原生境和非原生境保存场所，任何单位和个人不得擅自挪作他用。
擅自行为限制
-/
def check_edde271e7cee_13 : Rule := ⟨.unilateral, "农作物种质资源原生境和非原生境保存场所，任何单位和个人", "擅自", "挪作他用"⟩
theorem rule_edde271e7cee_13 (e : Evidence) :
    review check_edde271e7cee_13 e = .conflict ↔ conflictFacts check_edde271e7cee_13 e :=
  conflict_iff check_edde271e7cee_13 e
example : tests check_edde271e7cee_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
