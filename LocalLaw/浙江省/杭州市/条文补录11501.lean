import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第五条（节选）　室内公共场所、室内工作场所、公共交通工具内禁止吸烟，但本条例第六条第一款规定的场所除外。
禁止分支的明文例外
-/
def check_7fbaf7880c02_5 : Rule :=
  ⟨"室内公共场所、室内工作场所、公共交通工具内禁止吸烟，但本条例第六条第一款规定的场所除外。", "室内公共场所、室内工作场所、公共交通工具内禁止吸烟", "本条例第六条第一款规定的场所", .ban⟩
theorem rule_7fbaf7880c02_5 (e : Evidence) :
    (review check_7fbaf7880c02_5 e = .setAside ↔ e.generalCase check_7fbaf7880c02_5.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_7fbaf7880c02_5.exception = .yes) ∧
    (e.generalCase check_7fbaf7880c02_5.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_7fbaf7880c02_5.exception = .no → review check_7fbaf7880c02_5 e = active check_7fbaf7880c02_5 e) :=
  ⟨exception_iff check_7fbaf7880c02_5 e, ordinary check_7fbaf7880c02_5 e⟩
example : tests check_7fbaf7880c02_5 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十八条（节选）　除涉及国家秘密、商业秘密、个人隐私或者法律、法规另有规定外，市和区、县（市）人民政府及其有关部门应当按照规定推动数据资源向社会开放，开展大数据应用示范。
义务分支的明文例外
-/
def check_f7d7a0ce10e0_48 : Rule :=
  ⟨"除涉及国家秘密、商业秘密、个人隐私或者法律、法规另有规定外，市和区、县（市）人民政府及其有关部门应当按照规定推动数据资源向社会开放，开展大数据应用示范。", "市和区、县（市）人民政府及其有关部门应当按照规定推动数据资源向社会开放，开展大数据应用示范", "涉及国家秘密、商业秘密、个人隐私或者法律、法规另有规定", .duty⟩
theorem rule_f7d7a0ce10e0_48 (e : Evidence) :
    (review check_f7d7a0ce10e0_48 e = .setAside ↔ e.generalCase check_f7d7a0ce10e0_48.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f7d7a0ce10e0_48.exception = .yes) ∧
    (e.generalCase check_f7d7a0ce10e0_48.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f7d7a0ce10e0_48.exception = .no → review check_f7d7a0ce10e0_48 e = active check_f7d7a0ce10e0_48 e) :=
  ⟨exception_iff check_f7d7a0ce10e0_48 e, ordinary check_f7d7a0ce10e0_48 e⟩
example : tests check_f7d7a0ce10e0_48 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十七条（节选）　十二层以下的新建居住建筑、超过十二层的新建居住建筑的逆六层，应当将太阳能、空气能等可再生能源利用热水系统与建筑一体化设计、施工、验收，但高度超过一百米的建筑除外。
义务分支的明文例外
-/
def check_847d4b1e5572_17 : Rule :=
  ⟨"十二层以下的新建居住建筑、超过十二层的新建居住建筑的逆六层，应当将太阳能、空气能等可再生能源利用热水系统与建筑一体化设计、施工、验收，但高度超过一百米的建筑除外。", "十二层以下的新建居住建筑、超过十二层的新建居住建筑的逆六层，应当将太阳能、空气能等可再生能源利用热水系统与建筑一体化设计、施工、验收", "高度超过一百米的建筑", .duty⟩
theorem rule_847d4b1e5572_17 (e : Evidence) :
    (review check_847d4b1e5572_17 e = .setAside ↔ e.generalCase check_847d4b1e5572_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_847d4b1e5572_17.exception = .yes) ∧
    (e.generalCase check_847d4b1e5572_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_847d4b1e5572_17.exception = .no → review check_847d4b1e5572_17 e = active check_847d4b1e5572_17 e) :=
  ⟨exception_iff check_847d4b1e5572_17 e, ordinary check_847d4b1e5572_17 e⟩
example : tests check_847d4b1e5572_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十六条（节选）　除执行公务、搜寻救助的船舶外，与该水上活动无关的船舶不得进入水上活动区域范围。
禁止分支的明文例外
-/
def check_c5fc6d525c75_26 : Rule :=
  ⟨"除执行公务、搜寻救助的船舶外，与该水上活动无关的船舶不得进入水上活动区域范围。", "与该水上活动无关的船舶不得进入水上活动区域范围", "执行公务、搜寻救助的船舶", .ban⟩
theorem rule_c5fc6d525c75_26 (e : Evidence) :
    (review check_c5fc6d525c75_26 e = .setAside ↔ e.generalCase check_c5fc6d525c75_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c5fc6d525c75_26.exception = .yes) ∧
    (e.generalCase check_c5fc6d525c75_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c5fc6d525c75_26.exception = .no → review check_c5fc6d525c75_26 e = active check_c5fc6d525c75_26 e) :=
  ⟨exception_iff check_c5fc6d525c75_26 e, ordinary check_c5fc6d525c75_26 e⟩
example : tests check_c5fc6d525c75_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十六条（节选）　除法律法规规定的情形外，在本市绕城公路合围道路范围内机动车不得鸣喇叭。
禁止分支的明文例外
-/
def check_77762c64847f_36 : Rule :=
  ⟨"除法律法规规定的情形外，在本市绕城公路合围道路范围内机动车不得鸣喇叭。", "在本市绕城公路合围道路范围内机动车不得鸣喇叭", "法律法规规定的情形", .ban⟩
theorem rule_77762c64847f_36 (e : Evidence) :
    (review check_77762c64847f_36 e = .setAside ↔ e.generalCase check_77762c64847f_36.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_77762c64847f_36.exception = .yes) ∧
    (e.generalCase check_77762c64847f_36.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_77762c64847f_36.exception = .no → review check_77762c64847f_36 e = active check_77762c64847f_36 e) :=
  ⟨exception_iff check_77762c64847f_36 e, ordinary check_77762c64847f_36 e⟩
example : tests check_77762c64847f_36 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
