import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十五条（节选）　任何组织和个人在元谋人遗址发现文物或者疑似文物，应当保护好现场，并立即报告文物行政部门，不得隐匿不报或者拒不上交。
同句分段核对义务与禁止
-/
def check_faceed255dce_15 : Rule :=
  ⟨⟨"任何组织和个人在元谋人遗址发现文物或者疑似文物，", .duty, "保护好现场，并立即报告文物行政部门"⟩, ⟨"", .ban, "隐匿不报或者拒不上交"⟩⟩
theorem rule_faceed255dce_15 (a b : Evidence) :
    review check_faceed255dce_15 a b =
      (interpret check_faceed255dce_15.first.mode .yes, interpret check_faceed255dce_15.second.mode .yes) ↔
      (a.applies check_faceed255dce_15.first = .yes ∧ a.occurrence check_faceed255dce_15.first = .yes) ∧
      (b.applies check_faceed255dce_15.second = .yes ∧ b.occurrence check_faceed255dce_15.second = .yes) :=
  review_iff check_faceed255dce_15 a b
example : tests check_faceed255dce_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十八条（节选）　建设的设施应当与环境相协调，应当避免建设电缆、铁塔、风力发电设施等人工建筑，防止对天际线的破坏。
同句分段核对义务与义务
-/
def check_bbf0491bf909_18 : Rule :=
  ⟨⟨"建设的设施", .duty, "与环境相协调"⟩, ⟨"", .duty, "避免建设电缆、铁塔、风力发电设施等人工建筑，防止对天际线的破坏"⟩⟩
theorem rule_bbf0491bf909_18 (a b : Evidence) :
    review check_bbf0491bf909_18 a b =
      (interpret check_bbf0491bf909_18.first.mode .yes, interpret check_bbf0491bf909_18.second.mode .yes) ↔
      (a.applies check_bbf0491bf909_18.first = .yes ∧ a.occurrence check_bbf0491bf909_18.first = .yes) ∧
      (b.applies check_bbf0491bf909_18.second = .yes ∧ b.occurrence check_bbf0491bf909_18.second = .yes) :=
  review_iff check_bbf0491bf909_18 a b
example : tests check_bbf0491bf909_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十二条（节选）　城乡公共区域功能照明、夜景灯饰设置应当保证安全和正常使用，不得影响村（居）民正常生活和市容市貌。
同句分段核对义务与禁止
-/
def check_64ed5c446ae3_32 : Rule :=
  ⟨⟨"城乡公共区域功能照明、夜景灯饰设置", .duty, "保证安全和正常使用"⟩, ⟨"", .ban, "影响村（居）民正常生活和市容市貌"⟩⟩
theorem rule_64ed5c446ae3_32 (a b : Evidence) :
    review check_64ed5c446ae3_32 a b =
      (interpret check_64ed5c446ae3_32.first.mode .yes, interpret check_64ed5c446ae3_32.second.mode .yes) ↔
      (a.applies check_64ed5c446ae3_32.first = .yes ∧ a.occurrence check_64ed5c446ae3_32.first = .yes) ∧
      (b.applies check_64ed5c446ae3_32.second = .yes ∧ b.occurrence check_64ed5c446ae3_32.second = .yes) :=
  review_iff check_64ed5c446ae3_32 a b
example : tests check_64ed5c446ae3_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十七条（节选）　有关部门和乡（镇）人民政府发现违法建设项目，应当书面通知相关单位和个人停止提供施工用水、用电、商品混凝土、建设施工等服务，相关单位和个人应当立即停止。
同句分段核对义务与义务
-/
def check_64ed5c446ae3_47 : Rule :=
  ⟨⟨"有关部门和乡（镇）人民政府发现违法建设项目，", .duty, "书面通知相关单位和个人停止提供施工用水、用电、商品混凝土、建设施工等服务"⟩, ⟨"相关单位和个人", .duty, "立即停止"⟩⟩
theorem rule_64ed5c446ae3_47 (a b : Evidence) :
    review check_64ed5c446ae3_47 a b =
      (interpret check_64ed5c446ae3_47.first.mode .yes, interpret check_64ed5c446ae3_47.second.mode .yes) ↔
      (a.applies check_64ed5c446ae3_47.first = .yes ∧ a.occurrence check_64ed5c446ae3_47.first = .yes) ∧
      (b.applies check_64ed5c446ae3_47.second = .yes ∧ b.occurrence check_64ed5c446ae3_47.second = .yes) :=
  review_iff check_64ed5c446ae3_47 a b
example : tests check_64ed5c446ae3_47 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十三条（节选）　住宅小区业主委员会、物业服务企业应当配合有关机关的监督管理，发现小区内的违法行为时应当及时制止并向有关部门报告。
同句分段核对义务与义务
-/
def check_64ed5c446ae3_53 : Rule :=
  ⟨⟨"住宅小区业主委员会、物业服务企业", .duty, "配合有关机关的监督管理"⟩, ⟨"发现小区内的违法行为时", .duty, "及时制止并向有关部门报告"⟩⟩
theorem rule_64ed5c446ae3_53 (a b : Evidence) :
    review check_64ed5c446ae3_53 a b =
      (interpret check_64ed5c446ae3_53.first.mode .yes, interpret check_64ed5c446ae3_53.second.mode .yes) ↔
      (a.applies check_64ed5c446ae3_53.first = .yes ∧ a.occurrence check_64ed5c446ae3_53.first = .yes) ∧
      (b.applies check_64ed5c446ae3_53.second = .yes ∧ b.occurrence check_64ed5c446ae3_53.second = .yes) :=
  review_iff check_64ed5c446ae3_53 a b
example : tests check_64ed5c446ae3_53 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
