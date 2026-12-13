import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十五条（节选）　运输煤炭、垃圾、渣土、砂石、土方、矿粉、灰浆等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，
正向行为及其限定核对
-/
def check_cd7a6bbd4b11_35 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、矿粉、灰浆等散装、流体物料的车辆，", .duty, none, "采取", "密闭或者其他措施防止物料遗撒造成扬尘污染"⟩
theorem rule_cd7a6bbd4b11_35 (e : Evidence) :
    review check_cd7a6bbd4b11_35 e = .fulfilled ∨ review check_cd7a6bbd4b11_35 e = .exercised ∨
      review check_cd7a6bbd4b11_35 e = .prohibited ↔ occurred check_cd7a6bbd4b11_35 e :=
  event_iff check_cd7a6bbd4b11_35 e
example : tests check_cd7a6bbd4b11_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十四条（节选）　对见义勇为和紧急现场救护中表现突出的人员，相关部门应当给予表彰奖励。
正向行为及其限定核对
-/
def check_94ed7415319b_24 : Rule :=
  ⟨"对见义勇为和紧急现场救护中表现突出的人员，相关部门", .duty, none, "给予", "表彰奖励"⟩
theorem rule_94ed7415319b_24 (e : Evidence) :
    review check_94ed7415319b_24 e = .fulfilled ∨ review check_94ed7415319b_24 e = .exercised ∨
      review check_94ed7415319b_24 e = .prohibited ↔ occurred check_94ed7415319b_24 e :=
  event_iff check_94ed7415319b_24 e
example : tests check_94ed7415319b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第八条（节选）　殡仪馆应当保持国有属性，
正向行为及其限定核对
-/
def check_dad7e0fe9aa0_8 : Rule :=
  ⟨"殡仪馆", .duty, none, "保持", "国有属性"⟩
theorem rule_dad7e0fe9aa0_8 (e : Evidence) :
    review check_dad7e0fe9aa0_8 e = .fulfilled ∨ review check_dad7e0fe9aa0_8 e = .exercised ∨
      review check_dad7e0fe9aa0_8 e = .prohibited ↔ occurred check_dad7e0fe9aa0_8 e :=
  event_iff check_dad7e0fe9aa0_8 e
example : tests check_dad7e0fe9aa0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十七条（节选）　公民、法人和其他组织应当服从当地人民政府作出的决定、命令、指挥和安排，
正向行为及其限定核对
-/
def check_5f91d40d7d95_27 : Rule :=
  ⟨"公民、法人和其他组织", .duty, none, "服从", "当地人民政府作出的决定、命令、指挥和安排"⟩
theorem rule_5f91d40d7d95_27 (e : Evidence) :
    review check_5f91d40d7d95_27 e = .fulfilled ∨ review check_5f91d40d7d95_27 e = .exercised ∨
      review check_5f91d40d7d95_27 e = .prohibited ↔ occurred check_5f91d40d7d95_27 e :=
  event_iff check_5f91d40d7d95_27 e
example : tests check_5f91d40d7d95_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第十四条（节选）　计划用水户应当建立健全节约用水管理制度:（一）建立用水记录，
正向行为及其限定核对
-/
def check_53638b5fc022_14 : Rule :=
  ⟨"计划用水户", .duty, none, "建立健全", "节约用水管理制度:（一）建立用水记录"⟩
theorem rule_53638b5fc022_14 (e : Evidence) :
    review check_53638b5fc022_14 e = .fulfilled ∨ review check_53638b5fc022_14 e = .exercised ∨
      review check_53638b5fc022_14 e = .prohibited ↔ occurred check_53638b5fc022_14 e :=
  event_iff check_53638b5fc022_14 e
example : tests check_53638b5fc022_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十条（节选）　以水为主要原料生产纯净水、矿泉水和饮料的企业，应当采用节约用水工艺和技术，
正向行为及其限定核对
-/
def check_53638b5fc022_20 : Rule :=
  ⟨"以水为主要原料生产纯净水、矿泉水和饮料的企业，", .duty, none, "采用", "节约用水工艺和技术"⟩
theorem rule_53638b5fc022_20 (e : Evidence) :
    review check_53638b5fc022_20 e = .fulfilled ∨ review check_53638b5fc022_20 e = .exercised ∨
      review check_53638b5fc022_20 e = .prohibited ↔ occurred check_53638b5fc022_20 e :=
  event_iff check_53638b5fc022_20 e
example : tests check_53638b5fc022_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十二条（节选）　从事洗车、洗浴、游泳、水上娱乐和大型景观用水等特殊用水行业应当采用低耗水、循环用水等节水技术、设备或者设施。
正向行为及其限定核对
-/
def check_53638b5fc022_22 : Rule :=
  ⟨"从事洗车、洗浴、游泳、水上娱乐和大型景观用水等特殊用水行业", .duty, none, "采用", "低耗水、循环用水等节水技术、设备或者设施"⟩
theorem rule_53638b5fc022_22 (e : Evidence) :
    review check_53638b5fc022_22 e = .fulfilled ∨ review check_53638b5fc022_22 e = .exercised ∨
      review check_53638b5fc022_22 e = .prohibited ↔ occurred check_53638b5fc022_22 e :=
  event_iff check_53638b5fc022_22 e
example : tests check_53638b5fc022_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
