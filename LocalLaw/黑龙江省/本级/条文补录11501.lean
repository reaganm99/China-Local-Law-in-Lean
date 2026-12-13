import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十九条（节选）　采取普遍停产、停业措施的，应当提前书面通知市场主体或者向社会公告，并根据市场主体的具体生产情况采取相应措施，减少对市场主体生产经营活动的影响，法律、行政法规另有规定的除外。
义务分支的明文例外
-/
def check_d525f3e32ae3_79 : Rule :=
  ⟨"采取普遍停产、停业措施的，应当提前书面通知市场主体或者向社会公告，并根据市场主体的具体生产情况采取相应措施，减少对市场主体生产经营活动的影响，法律、行政法规另有规定的除外。", "采取普遍停产、停业措施的，应当提前书面通知市场主体或者向社会公告，并根据市场主体的具体生产情况采取相应措施，减少对市场主体生产经营活动的影响", "法律、行政法规另有规定的", .duty⟩
theorem rule_d525f3e32ae3_79 (e : Evidence) :
    (review check_d525f3e32ae3_79 e = .setAside ↔ e.generalCase check_d525f3e32ae3_79.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d525f3e32ae3_79.exception = .yes) ∧
    (e.generalCase check_d525f3e32ae3_79.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d525f3e32ae3_79.exception = .no → review check_d525f3e32ae3_79 e = active check_d525f3e32ae3_79 e) :=
  ⟨exception_iff check_d525f3e32ae3_79 e, ordinary check_d525f3e32ae3_79 e⟩
example : tests check_d525f3e32ae3_79 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十七条（节选）　计算窃电设备容量应当以用电计量装置最高电流值允许的容量为限，但采用本条例第十五条第一项、第二项、第八项所列方法窃电的除外。
义务分支的明文例外
-/
def check_ad98c66443ab_17 : Rule :=
  ⟨"计算窃电设备容量应当以用电计量装置最高电流值允许的容量为限，但采用本条例第十五条第一项、第二项、第八项所列方法窃电的除外。", "计算窃电设备容量应当以用电计量装置最高电流值允许的容量为限", "采用本条例第十五条第一项、第二项、第八项所列方法窃电的", .duty⟩
theorem rule_ad98c66443ab_17 (e : Evidence) :
    (review check_ad98c66443ab_17 e = .setAside ↔ e.generalCase check_ad98c66443ab_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ad98c66443ab_17.exception = .yes) ∧
    (e.generalCase check_ad98c66443ab_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ad98c66443ab_17.exception = .no → review check_ad98c66443ab_17 e = active check_ad98c66443ab_17 e) :=
  ⟨exception_iff check_ad98c66443ab_17 e, ordinary check_ad98c66443ab_17 e⟩
example : tests check_ad98c66443ab_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十条（节选）　在城市市区内不得饲养鸡、鸭、鹅、兔、猪、羊、牛等家禽家畜，因教学、科研及其他特殊需要饲养的除外。
禁止分支的明文例外
-/
def check_0de4efdd2590_30 : Rule :=
  ⟨"在城市市区内不得饲养鸡、鸭、鹅、兔、猪、羊、牛等家禽家畜，因教学、科研及其他特殊需要饲养的除外。", "在城市市区内不得饲养鸡、鸭、鹅、兔、猪、羊、牛等家禽家畜", "因教学、科研及其他特殊需要饲养的", .ban⟩
theorem rule_0de4efdd2590_30 (e : Evidence) :
    (review check_0de4efdd2590_30 e = .setAside ↔ e.generalCase check_0de4efdd2590_30.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_0de4efdd2590_30.exception = .yes) ∧
    (e.generalCase check_0de4efdd2590_30.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_0de4efdd2590_30.exception = .no → review check_0de4efdd2590_30 e = active check_0de4efdd2590_30 e) :=
  ⟨exception_iff check_0de4efdd2590_30 e, ordinary check_0de4efdd2590_30 e⟩
example : tests check_0de4efdd2590_30 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十七条（节选）　重点区域内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当安装卫星定位装置，接入所在地城市管理公共平台，并保持正常运行，但途经重点区域的运输车辆除外。
义务分支的明文例外
-/
def check_97badc8bd6e7_57 : Rule :=
  ⟨"重点区域内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当安装卫星定位装置，接入所在地城市管理公共平台，并保持正常运行，但途经重点区域的运输车辆除外。", "重点区域内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当安装卫星定位装置，接入所在地城市管理公共平台，并保持正常运行", "途经重点区域的运输车辆", .duty⟩
theorem rule_97badc8bd6e7_57 (e : Evidence) :
    (review check_97badc8bd6e7_57 e = .setAside ↔ e.generalCase check_97badc8bd6e7_57.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_97badc8bd6e7_57.exception = .yes) ∧
    (e.generalCase check_97badc8bd6e7_57.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_97badc8bd6e7_57.exception = .no → review check_97badc8bd6e7_57 e = active check_97badc8bd6e7_57 e) :=
  ⟨exception_iff check_97badc8bd6e7_57 e, ordinary check_97badc8bd6e7_57 e⟩
example : tests check_97badc8bd6e7_57 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十二条（节选）　任何单位未与工会或者女职工协商，不得延长女职工工作时间，法律、法规另有规定的特殊情况除外。
禁止分支的明文例外
-/
def check_2e9ac0e0265f_22 : Rule :=
  ⟨"任何单位未与工会或者女职工协商，不得延长女职工工作时间，法律、法规另有规定的特殊情况除外。", "任何单位未与工会或者女职工协商，不得延长女职工工作时间", "法律、法规另有规定的特殊情况", .ban⟩
theorem rule_2e9ac0e0265f_22 (e : Evidence) :
    (review check_2e9ac0e0265f_22 e = .setAside ↔ e.generalCase check_2e9ac0e0265f_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_2e9ac0e0265f_22.exception = .yes) ∧
    (e.generalCase check_2e9ac0e0265f_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_2e9ac0e0265f_22.exception = .no → review check_2e9ac0e0265f_22 e = active check_2e9ac0e0265f_22 e) :=
  ⟨exception_iff check_2e9ac0e0265f_22 e, ordinary check_2e9ac0e0265f_22 e⟩
example : tests check_2e9ac0e0265f_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
