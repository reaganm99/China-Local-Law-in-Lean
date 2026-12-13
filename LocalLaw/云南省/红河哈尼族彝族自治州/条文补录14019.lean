import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十一条（节选）　州人民政府应当制定三海保护管理总体规划，总体规划应当与城乡规划、土地利用总体规划等规划相衔接。
同句分段核对义务与义务
-/
def check_edd8197f25fa_11 : Rule :=
  ⟨⟨"州人民政府", .duty, "制定三海保护管理总体规划"⟩, ⟨"总体规划", .duty, "与城乡规划、土地利用总体规划等规划相衔接"⟩⟩
theorem rule_edd8197f25fa_11 (a b : Evidence) :
    review check_edd8197f25fa_11 a b =
      (interpret check_edd8197f25fa_11.first.mode .yes, interpret check_edd8197f25fa_11.second.mode .yes) ↔
      (a.applies check_edd8197f25fa_11.first = .yes ∧ a.occurrence check_edd8197f25fa_11.first = .yes) ∧
      (b.applies check_edd8197f25fa_11.second = .yes ∧ b.occurrence check_edd8197f25fa_11.second = .yes) :=
  review_iff check_edd8197f25fa_11 a b
example : tests check_edd8197f25fa_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第九条（节选）　经依法审定的修建性详细规划、建设工程设计方案的总平面图不得擅自变更、修改；确需修改的，应当按法定程序办理。
同句分段核对禁止与义务
-/
def check_e574ee3bd24c_9 : Rule :=
  ⟨⟨"经依法审定的修建性详细规划、建设工程设计方案的总平面图", .ban, "擅自变更、修改"⟩, ⟨"确需修改的，", .duty, "按法定程序办理"⟩⟩
theorem rule_e574ee3bd24c_9 (a b : Evidence) :
    review check_e574ee3bd24c_9 a b =
      (interpret check_e574ee3bd24c_9.first.mode .yes, interpret check_e574ee3bd24c_9.second.mode .yes) ↔
      (a.applies check_e574ee3bd24c_9.first = .yes ∧ a.occurrence check_e574ee3bd24c_9.first = .yes) ∧
      (b.applies check_e574ee3bd24c_9.second = .yes ∧ b.occurrence check_e574ee3bd24c_9.second = .yes) :=
  review_iff check_e574ee3bd24c_9 a b
example : tests check_e574ee3bd24c_9 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十八条（节选）　已建设地下综合管廊的区域，该区域内新铺设的管线应当入廊；既有管线在改造时，应当有序迁移至地下综合管廊。
同句分段核对义务与义务
-/
def check_e574ee3bd24c_18 : Rule :=
  ⟨⟨"已建设地下综合管廊的区域，该区域内新铺设的管线", .duty, "入廊"⟩, ⟨"既有管线在改造时，", .duty, "有序迁移至地下综合管廊"⟩⟩
theorem rule_e574ee3bd24c_18 (a b : Evidence) :
    review check_e574ee3bd24c_18 a b =
      (interpret check_e574ee3bd24c_18.first.mode .yes, interpret check_e574ee3bd24c_18.second.mode .yes) ↔
      (a.applies check_e574ee3bd24c_18.first = .yes ∧ a.occurrence check_e574ee3bd24c_18.first = .yes) ∧
      (b.applies check_e574ee3bd24c_18.second = .yes ∧ b.occurrence check_e574ee3bd24c_18.second = .yes) :=
  review_iff check_e574ee3bd24c_18 a b
example : tests check_e574ee3bd24c_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十条（节选）　城市新建、改建、扩建的公共建筑、商业街区、居住区、大中型建筑等建设项目，应当配建停车设施，投入使用的停车场不得擅自停止使用或者改作他用。
同句分段核对义务与禁止
-/
def check_e574ee3bd24c_20 : Rule :=
  ⟨⟨"城市新建、改建、扩建的公共建筑、商业街区、居住区、大中型建筑等建设项目，", .duty, "配建停车设施"⟩, ⟨"投入使用的停车场", .ban, "擅自停止使用或者改作他用"⟩⟩
theorem rule_e574ee3bd24c_20 (a b : Evidence) :
    review check_e574ee3bd24c_20 a b =
      (interpret check_e574ee3bd24c_20.first.mode .yes, interpret check_e574ee3bd24c_20.second.mode .yes) ↔
      (a.applies check_e574ee3bd24c_20.first = .yes ∧ a.occurrence check_e574ee3bd24c_20.first = .yes) ∧
      (b.applies check_e574ee3bd24c_20.second = .yes ∧ b.occurrence check_e574ee3bd24c_20.second = .yes) :=
  review_iff check_e574ee3bd24c_20 a b
example : tests check_e574ee3bd24c_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
