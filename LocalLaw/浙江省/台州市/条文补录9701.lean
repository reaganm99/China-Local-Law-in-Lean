import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_53d701852949_47 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_53d701852949_47 (e : Evidence) :
    (review check_53d701852949_47 e = present check_53d701852949_47.mode ↔ eligible check_53d701852949_47 e ∧
      e.confirms check_53d701852949_47.conduct = .yes ∧ e.refutes check_53d701852949_47.conduct = .no) ∧
    (review check_53d701852949_47 e = absent check_53d701852949_47.mode ↔ eligible check_53d701852949_47 e ∧
      e.confirms check_53d701852949_47.conduct = .no ∧ e.refutes check_53d701852949_47.conduct = .yes) ∧
    (review check_53d701852949_47 e = .conflict ↔ eligible check_53d701852949_47 e ∧
      e.confirms check_53d701852949_47.conduct = .yes ∧ e.refutes check_53d701852949_47.conduct = .yes) :=
  outcomes check_53d701852949_47 e
example : tests check_53d701852949_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十条（节选）　城市更新实施主体应当根据城市更新项目实施方案，承担协议腾迁、租赁、购买、置换等归集权益工作和土地前期准备工作，依法办理立项、土地、规划、建设等行政许可或者备案手续。
应为事项正反记录核对
-/
def check_4464008d9449_20 : Rule :=
  ⟨"城市更新实施主体", .duty, "根据城市更新项目实施方案，承担协议腾迁、租赁、购买、置换等归集权益工作和土地前期准备工作，依法办理立项、土地、规划、建设等行政许可或者备案手续"⟩
theorem rule_4464008d9449_20 (e : Evidence) :
    (review check_4464008d9449_20 e = present check_4464008d9449_20.mode ↔ eligible check_4464008d9449_20 e ∧
      e.confirms check_4464008d9449_20.conduct = .yes ∧ e.refutes check_4464008d9449_20.conduct = .no) ∧
    (review check_4464008d9449_20 e = absent check_4464008d9449_20.mode ↔ eligible check_4464008d9449_20 e ∧
      e.confirms check_4464008d9449_20.conduct = .no ∧ e.refutes check_4464008d9449_20.conduct = .yes) ∧
    (review check_4464008d9449_20 e = .conflict ↔ eligible check_4464008d9449_20 e ∧
      e.confirms check_4464008d9449_20.conduct = .yes ∧ e.refutes check_4464008d9449_20.conduct = .yes) :=
  outcomes check_4464008d9449_20 e
example : tests check_4464008d9449_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十四条（节选）　实施老旧产业园区更新的，应当完善配套服务设施，合理增加产业及配套建设容量，探索发展新产业、新业态，推动传统产业转型升级。
应为事项正反记录核对
-/
def check_4464008d9449_24 : Rule :=
  ⟨"实施老旧产业园区更新的，", .duty, "完善配套服务设施，合理增加产业及配套建设容量，探索发展新产业、新业态，推动传统产业转型升级"⟩
theorem rule_4464008d9449_24 (e : Evidence) :
    (review check_4464008d9449_24 e = present check_4464008d9449_24.mode ↔ eligible check_4464008d9449_24 e ∧
      e.confirms check_4464008d9449_24.conduct = .yes ∧ e.refutes check_4464008d9449_24.conduct = .no) ∧
    (review check_4464008d9449_24 e = absent check_4464008d9449_24.mode ↔ eligible check_4464008d9449_24 e ∧
      e.confirms check_4464008d9449_24.conduct = .no ∧ e.refutes check_4464008d9449_24.conduct = .yes) ∧
    (review check_4464008d9449_24 e = .conflict ↔ eligible check_4464008d9449_24 e ∧
      e.confirms check_4464008d9449_24.conduct = .yes ∧ e.refutes check_4464008d9449_24.conduct = .yes) :=
  outcomes check_4464008d9449_24 e
example : tests check_4464008d9449_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
