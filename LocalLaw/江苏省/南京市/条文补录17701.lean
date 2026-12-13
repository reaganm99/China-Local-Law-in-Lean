import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十八条（节选）　专门委员会、常务委员会工作机构审议或者审查地方性法规案时，应当召开全体会议进行审议或者审查，根据需要，可以要求有关机关、组织派有关负责人说明情况。
相邻行为分别核对义务与可选行为
-/
def check_6e31a4b6b7a9_48 : Rule :=
  ⟨⟨"专门委员会、常务委员会工作机构审议或者审查地方性法规案时，", .duty, "召开全体会议进行审议或者审查，根据需要"⟩, ⟨"", .option, "要求有关机关、组织派有关负责人说明情况"⟩⟩
theorem rule_6e31a4b6b7a9_48 (a b : Evidence) :
    review check_6e31a4b6b7a9_48 a b =
      (interpret check_6e31a4b6b7a9_48.first.mode .yes, interpret check_6e31a4b6b7a9_48.second.mode .yes) ↔
      (a.applies check_6e31a4b6b7a9_48.first = .yes ∧ a.occurrence check_6e31a4b6b7a9_48.first = .yes) ∧
      (b.applies check_6e31a4b6b7a9_48.second = .yes ∧ b.occurrence check_6e31a4b6b7a9_48.second = .yes) :=
  review_iff check_6e31a4b6b7a9_48 a b
example : tests check_6e31a4b6b7a9_48 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十四条（节选）　旅游经营者应当建立安全责任制，配置必要的安全设施和设备，在可能发生危险的区域，应当设置明显的提示标志或者警示牌。
相邻行为分别核对义务与义务
-/
def check_8467310cf4b0_14 : Rule :=
  ⟨⟨"旅游经营者", .duty, "建立安全责任制，配置必要的安全设施和设备，在可能发生危险的区域"⟩, ⟨"", .duty, "设置明显的提示标志或者警示牌"⟩⟩
theorem rule_8467310cf4b0_14 (a b : Evidence) :
    review check_8467310cf4b0_14 a b =
      (interpret check_8467310cf4b0_14.first.mode .yes, interpret check_8467310cf4b0_14.second.mode .yes) ↔
      (a.applies check_8467310cf4b0_14.first = .yes ∧ a.occurrence check_8467310cf4b0_14.first = .yes) ∧
      (b.applies check_8467310cf4b0_14.second = .yes ∧ b.occurrence check_8467310cf4b0_14.second = .yes) :=
  review_iff check_8467310cf4b0_14 a b
example : tests check_8467310cf4b0_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十八条（节选）　被侵害未成年人在安置期间遭受伤害、威胁、跟踪、骚扰等行为的，未成年人救助保护机构应当向公安机关报告，并可以依法向人民法院申请人身安全保护令。
相邻行为分别核对义务与可选行为
-/
def check_5e2eff7eb2ce_48 : Rule :=
  ⟨⟨"被侵害未成年人在安置期间遭受伤害、威胁、跟踪、骚扰等行为的，未成年人救助保护机构", .duty, "向公安机关报告"⟩, ⟨"并", .option, "依法向人民法院申请人身安全保护令"⟩⟩
theorem rule_5e2eff7eb2ce_48 (a b : Evidence) :
    review check_5e2eff7eb2ce_48 a b =
      (interpret check_5e2eff7eb2ce_48.first.mode .yes, interpret check_5e2eff7eb2ce_48.second.mode .yes) ↔
      (a.applies check_5e2eff7eb2ce_48.first = .yes ∧ a.occurrence check_5e2eff7eb2ce_48.first = .yes) ∧
      (b.applies check_5e2eff7eb2ce_48.second = .yes ∧ b.occurrence check_5e2eff7eb2ce_48.second = .yes) :=
  review_iff check_5e2eff7eb2ce_48 a b
example : tests check_5e2eff7eb2ce_48 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十七条（节选）　中型载货汽车车厢尾部、重型载货汽车车厢两侧或者尾部应当喷涂放大牌号，字样应当端正并保持清晰。
相邻行为分别核对义务与义务
-/
def check_e3b6f3942ad4_17 : Rule :=
  ⟨⟨"中型载货汽车车厢尾部、重型载货汽车车厢两侧或者尾部", .duty, "喷涂放大牌号"⟩, ⟨"字样", .duty, "端正并保持清晰"⟩⟩
theorem rule_e3b6f3942ad4_17 (a b : Evidence) :
    review check_e3b6f3942ad4_17 a b =
      (interpret check_e3b6f3942ad4_17.first.mode .yes, interpret check_e3b6f3942ad4_17.second.mode .yes) ↔
      (a.applies check_e3b6f3942ad4_17.first = .yes ∧ a.occurrence check_e3b6f3942ad4_17.first = .yes) ∧
      (b.applies check_e3b6f3942ad4_17.second = .yes ∧ b.occurrence check_e3b6f3942ad4_17.second = .yes) :=
  review_iff check_e3b6f3942ad4_17 a b
example : tests check_e3b6f3942ad4_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
