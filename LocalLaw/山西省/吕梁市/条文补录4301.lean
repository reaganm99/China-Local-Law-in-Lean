import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当根据本区域煤炭消费总量控制目标，采取下列措施防治燃煤污染：（一）制定燃煤削减和清洁能源改造计划并组织实施；（二）发展集中供热，推进清洁能源替代燃煤工作；（三）根据大气污染质量改善需要，结合当地居民生活需要实际，合理划定禁煤区；（四）加强禁煤区以外区域的民用散煤管理，建立完善民用清洁燃煤采购、储存、供应机制，保障清洁燃煤供应。
逐项履行核对
-/
def check_b0b99f4349c8_12 : Rule := ⟨.duty, "市、县（市、区）人民政府应当根据本区域煤炭消费总量控制目标，采取下列措施防治燃煤污染：", ["制定燃煤削减和清洁能源改造计划并组织实施", "发展集中供热，推进清洁能源替代燃煤工作", "根据大气污染质量改善需要，结合当地居民生活需要实际，合理划定禁煤区", "加强禁煤区以外区域的民用散煤管理，建立完善民用清洁燃煤采购、储存、供应机制，保障清洁燃煤供应"]⟩
theorem rule_b0b99f4349c8_12 (e : Evidence) (k : Nat) (s : String) (h : check_b0b99f4349c8_12.items[k]? = some s) :
    (review check_b0b99f4349c8_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b0b99f4349c8_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b0b99f4349c8_12 e k s h, applicable check_b0b99f4349c8_12 e k s h⟩
example : probes check_b0b99f4349c8_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第十三条（节选）　任何单位和个人不得对电动自行车实施下列行为：（一）拼装;（二）改装或者更换不符合国家标准的动力装置;（三）拆除或者改动限速装置;（四）加装座位、车篷、遮阳伞、高分贝喇叭、音响等影响安全驾驶的装置。
逐项禁令核对
-/
def check_a5576143d476_13 : Rule := ⟨.prohibition, "任何单位和个人不得对电动自行车实施下列行为：", ["拼装", "改装或者更换不符合国家标准的动力装置", "拆除或者改动限速装置", "加装座位、车篷、遮阳伞、高分贝喇叭、音响等影响安全驾驶的装置"]⟩
theorem rule_a5576143d476_13 (e : Evidence) (k : Nat) (s : String) (h : check_a5576143d476_13.items[k]? = some s) :
    (review check_a5576143d476_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a5576143d476_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a5576143d476_13 e k s h, applicable check_a5576143d476_13 e k s h⟩
example : probes check_a5576143d476_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第二十六条（节选）　交通运输部门对互联网租赁电动自行车行业，履行下列监管职责：（一）制定行业发展政策、规范和标准；（二）规划设置投放区域；（三）建立行业监管和服务平台，对企业的经营活动实行动态管理；（四）建立行业企业服务质量信用考核机制。
逐项分工核对
-/
def check_a5576143d476_26 : Rule := ⟨.responsibility, "交通运输部门对互联网租赁电动自行车行业，履行下列监管职责：", ["制定行业发展政策、规范和标准", "规划设置投放区域", "建立行业监管和服务平台，对企业的经营活动实行动态管理", "建立行业企业服务质量信用考核机制"]⟩
theorem rule_a5576143d476_26 (e : Evidence) (k : Nat) (s : String) (h : check_a5576143d476_26.items[k]? = some s) :
    (review check_a5576143d476_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a5576143d476_26 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_a5576143d476_26 e k s h, applicable check_a5576143d476_26 e k s h⟩
example : probes check_a5576143d476_26 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
