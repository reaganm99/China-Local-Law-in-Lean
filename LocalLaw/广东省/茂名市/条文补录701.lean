import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第九条（节选）　任何单位和个人不得侵占和破坏化州柚天然种质资源。
普遍禁止
-/
def check_b07f33457eb2_9 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和破坏化州柚天然种质资源", true⟩
theorem rule_b07f33457eb2_9 (xs : List Entry) :
    review check_b07f33457eb2_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b07f33457eb2_9 x :=
  witness _ _
example : tests check_b07f33457eb2_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十五条（节选）　任何单位和个人不得占用绿道停放车辆、堆放物品、非法设卡或设置障碍拦截行人和车辆。
普遍禁止
-/
def check_7b314c82ae9d_25 : Rule := ⟨.publicActors, "任何单位和个人", "占用绿道停放车辆、堆放物品、非法设卡或设置障碍拦截行人和车辆", true⟩
theorem rule_7b314c82ae9d_25 (xs : List Entry) :
    review check_7b314c82ae9d_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b314c82ae9d_25 x :=
  witness _ _
example : tests check_7b314c82ae9d_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十一条（节选）　任何单位和个人不得占用、损坏和擅自拆除、迁移、改建、停用环境卫生设施或者改变环境卫生设施用途。
普遍禁止
-/
def check_7b314c82ae9d_41 : Rule := ⟨.publicActors, "任何单位和个人", "占用、损坏和擅自拆除、迁移、改建、停用环境卫生设施或者改变环境卫生设施用途", true⟩
theorem rule_7b314c82ae9d_41 (xs : List Entry) :
    review check_7b314c82ae9d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b314c82ae9d_41 x :=
  witness _ _
example : tests check_7b314c82ae9d_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十七条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_7b314c82ae9d_47 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_7b314c82ae9d_47 (xs : List Entry) :
    review check_7b314c82ae9d_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b314c82ae9d_47 x :=
  witness _ _
example : tests check_7b314c82ae9d_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第五条（节选）　村（居）民委员会应当配合做好文明行为促进工作，推动将文明行为规范纳入村规民约、居民公约。
村居委员会职责
-/
def check_210403cce665_5 : Rule := ⟨.committees, "村（居）民委员会", "配合做好文明行为促进工作，推动将文明行为规范纳入村规民约、居民公约", false⟩
theorem rule_210403cce665_5 (xs : List Entry) :
    review check_210403cce665_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_210403cce665_5 x :=
  witness _ _
example : tests check_210403cce665_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第九条（节选）　各级人民政府以及自然资源、住房和城乡建设、农业农村等主管部门应当运用多种方式入村宣传村庄规划建设政策法规，加强村庄规划建设管理的教育引导。
各级职责
-/
def check_666a5303770d_9 : Rule := ⟨.localLevels, "各级人民政府以及自然资源、住房和城乡建设、农业农村等主管部门", "运用多种方式入村宣传村庄规划建设政策法规，加强村庄规划建设管理的教育引导", false⟩
theorem rule_666a5303770d_9 (xs : List Entry) :
    review check_666a5303770d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_666a5303770d_9 x :=
  witness _ _
example : tests check_666a5303770d_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第二十一条（节选）　任何单位和个人不得擅自移动、侵占和破坏生态公园的界桩、界碑和标识。
普遍禁止
-/
def check_1bec510dfbeb_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、侵占和破坏生态公园的界桩、界碑和标识", true⟩
theorem rule_1bec510dfbeb_21 (xs : List Entry) :
    review check_1bec510dfbeb_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1bec510dfbeb_21 x :=
  witness _ _
example : tests check_1bec510dfbeb_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第二十九条（节选）　任何单位和个人不得拆除、损毁生态公园的矿业遗迹。
普遍禁止
-/
def check_1bec510dfbeb_29 : Rule := ⟨.publicActors, "任何单位和个人", "拆除、损毁生态公园的矿业遗迹", true⟩
theorem rule_1bec510dfbeb_29 (xs : List Entry) :
    review check_1bec510dfbeb_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1bec510dfbeb_29 x :=
  witness _ _
example : tests check_1bec510dfbeb_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十八条（节选）　任何单位和个人不得毁坏或者擅自采伐水库保护区内的林木。
普遍禁止
-/
def check_a7ad57ee3bcb_18 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏或者擅自采伐水库保护区内的林木", true⟩
theorem rule_a7ad57ee3bcb_18 (xs : List Entry) :
    review check_a7ad57ee3bcb_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7ad57ee3bcb_18 x :=
  witness _ _
example : tests check_a7ad57ee3bcb_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
