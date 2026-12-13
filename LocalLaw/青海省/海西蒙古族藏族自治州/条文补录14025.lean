import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十五条（节选）　鼓励支持村民委员会在村庄内部和周边、道路两旁、房前屋后开展植树绿化活动，保护和美化乡村环境。
指定主体实际经办的核对
-/
def check_03f029b654ac_35 : Rule :=
  ⟨"鼓励支持村民委员会", "鼓励支持村民委员会", "在村庄内部和周边、道路两旁、房前屋后开展植树绿化活动，保护和美化乡村环境", .routine⟩
theorem rule_03f029b654ac_35 (e : Evidence) :
    completed check_03f029b654ac_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_03f029b654ac_35.scope = .yes ∧
    e.identity check_03f029b654ac_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03f029b654ac_35.office check_03f029b654ac_35.task = .yes ∧
    e.recorded check_03f029b654ac_35.office check_03f029b654ac_35.task = .yes ∧ routeCheck check_03f029b654ac_35.route e = .yes :=
  completed_iff check_03f029b654ac_35 e
example : tests check_03f029b654ac_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第七条（节选）　自治州科学技术主管部门负责冷湖天文观测环境保护工作。
指定主体实际经办的核对
-/
def check_96408371ba92_7 : Rule :=
  ⟨"自治州科学技术主管部门", "自治州科学技术主管部门", "负责冷湖天文观测环境保护工作", .routine⟩
theorem rule_96408371ba92_7 (e : Evidence) :
    completed check_96408371ba92_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_96408371ba92_7.scope = .yes ∧
    e.identity check_96408371ba92_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_96408371ba92_7.office check_96408371ba92_7.task = .yes ∧
    e.recorded check_96408371ba92_7.office check_96408371ba92_7.task = .yes ∧ routeCheck check_96408371ba92_7.route e = .yes :=
  completed_iff check_96408371ba92_7 e
example : tests check_96408371ba92_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十一条（节选）　冷湖天文观测环境区域内涉及国家重大战略、重大活动的，由自治州人民政府及冷湖天文观测环境区域所在地县级人民政府依据天文观测环境的相关保护要求做好统筹协调保障工作。
指定主体实际经办的核对
-/
def check_96408371ba92_11 : Rule :=
  ⟨"冷湖天文观测环境区域内涉及国家重大战略、重大活动的，由", "自治州人民政府及冷湖天文观测环境区域所在地县级人民政府", "依据天文观测环境的相关保护要求做好统筹协调保障工作", .routine⟩
theorem rule_96408371ba92_11 (e : Evidence) :
    completed check_96408371ba92_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_96408371ba92_11.scope = .yes ∧
    e.identity check_96408371ba92_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_96408371ba92_11.office check_96408371ba92_11.task = .yes ∧
    e.recorded check_96408371ba92_11.office check_96408371ba92_11.task = .yes ∧ routeCheck check_96408371ba92_11.route e = .yes :=
  completed_iff check_96408371ba92_11 e
example : tests check_96408371ba92_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十七条（节选）　自治州人民政府及冷湖天文观测环境区域所在地县级人民政府对冷湖天文观测环境保护作出突出贡献的单位和个人，按照相关规定予以表彰奖励。
指定主体实际经办的核对
-/
def check_96408371ba92_17 : Rule :=
  ⟨"自治州人民政府及冷湖天文观测环境区域所在地县级人民政府", "自治州人民政府及冷湖天文观测环境区域所在地县级人民政府", "对冷湖天文观测环境保护作出突出贡献的单位和个人，按照相关规定予以表彰奖励", .routine⟩
theorem rule_96408371ba92_17 (e : Evidence) :
    completed check_96408371ba92_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_96408371ba92_17.scope = .yes ∧
    e.identity check_96408371ba92_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_96408371ba92_17.office check_96408371ba92_17.task = .yes ∧
    e.recorded check_96408371ba92_17.office check_96408371ba92_17.task = .yes ∧ routeCheck check_96408371ba92_17.route e = .yes :=
  completed_iff check_96408371ba92_17 e
example : tests check_96408371ba92_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十四条（节选）　城镇管理主管部门负责停车泊位的管理工作。
指定主体实际经办的核对
-/
def check_0a398d4df8c8_24 : Rule :=
  ⟨"城镇管理主管部门", "城镇管理主管部门", "负责停车泊位的管理工作", .routine⟩
theorem rule_0a398d4df8c8_24 (e : Evidence) :
    completed check_0a398d4df8c8_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a398d4df8c8_24.scope = .yes ∧
    e.identity check_0a398d4df8c8_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a398d4df8c8_24.office check_0a398d4df8c8_24.task = .yes ∧
    e.recorded check_0a398d4df8c8_24.office check_0a398d4df8c8_24.task = .yes ∧ routeCheck check_0a398d4df8c8_24.route e = .yes :=
  completed_iff check_0a398d4df8c8_24 e
example : tests check_0a398d4df8c8_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十三条（节选）　对于涉及多部门职责的突出问题，由县级人民政府组织开展联合执法、专项整治。
指定主体实际经办的核对
-/
def check_0a398d4df8c8_53 : Rule :=
  ⟨"对于涉及多部门职责的突出问题，由", "县级人民政府", "组织开展联合执法、专项整治", .routine⟩
theorem rule_0a398d4df8c8_53 (e : Evidence) :
    completed check_0a398d4df8c8_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a398d4df8c8_53.scope = .yes ∧
    e.identity check_0a398d4df8c8_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a398d4df8c8_53.office check_0a398d4df8c8_53.task = .yes ∧
    e.recorded check_0a398d4df8c8_53.office check_0a398d4df8c8_53.task = .yes ∧ routeCheck check_0a398d4df8c8_53.route e = .yes :=
  completed_iff check_0a398d4df8c8_53 e
example : tests check_0a398d4df8c8_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十八条（节选）　本条例实施中的具体问题由州人民政府负责解释。
指定主体实际经办的核对
-/
def check_0a398d4df8c8_68 : Rule :=
  ⟨"本条例实施中的具体问题由", "州人民政府", "负责解释", .routine⟩
theorem rule_0a398d4df8c8_68 (e : Evidence) :
    completed check_0a398d4df8c8_68 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a398d4df8c8_68.scope = .yes ∧
    e.identity check_0a398d4df8c8_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a398d4df8c8_68.office check_0a398d4df8c8_68.task = .yes ∧
    e.recorded check_0a398d4df8c8_68.office check_0a398d4df8c8_68.task = .yes ∧ routeCheck check_0a398d4df8c8_68.route e = .yes :=
  completed_iff check_0a398d4df8c8_68 e
example : tests check_0a398d4df8c8_68 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第五条（节选）　天峻县人民政府依法履行木里矿区生态环境保护主体责任。
指定主体实际经办的核对
-/
def check_7316a843c8e0_5 : Rule :=
  ⟨"天峻县人民政府", "天峻县人民政府", "依法履行木里矿区生态环境保护主体责任", .routine⟩
theorem rule_7316a843c8e0_5 (e : Evidence) :
    completed check_7316a843c8e0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_7316a843c8e0_5.scope = .yes ∧
    e.identity check_7316a843c8e0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7316a843c8e0_5.office check_7316a843c8e0_5.task = .yes ∧
    e.recorded check_7316a843c8e0_5.office check_7316a843c8e0_5.task = .yes ∧ routeCheck check_7316a843c8e0_5.route e = .yes :=
  completed_iff check_7316a843c8e0_5 e
example : tests check_7316a843c8e0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第十三条（节选）　天峻县人民政府按照木里矿区生态治理和植被恢复情况或者阶段性动态需要，科学划分禁牧区域。
指定主体实际经办的核对
-/
def check_7316a843c8e0_13 : Rule :=
  ⟨"天峻县人民政府", "天峻县人民政府", "按照木里矿区生态治理和植被恢复情况或者阶段性动态需要，科学划分禁牧区域", .routine⟩
theorem rule_7316a843c8e0_13 (e : Evidence) :
    completed check_7316a843c8e0_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_7316a843c8e0_13.scope = .yes ∧
    e.identity check_7316a843c8e0_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7316a843c8e0_13.office check_7316a843c8e0_13.task = .yes ∧
    e.recorded check_7316a843c8e0_13.office check_7316a843c8e0_13.task = .yes ∧ routeCheck check_7316a843c8e0_13.route e = .yes :=
  completed_iff check_7316a843c8e0_13 e
example : tests check_7316a843c8e0_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
