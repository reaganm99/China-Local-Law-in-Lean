import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第二十五条（节选）　地名应当按照国家规范汉字书写；地名的罗马字母拼写，以国家规定的“汉语拼音方案”和拼写规则为标准，不得单独使用外文拼写。
同句分段核对义务与禁止
-/
def check_9d4a8e95732d_25 : Rule :=
  ⟨⟨"地名", .duty, "按照国家规范汉字书写"⟩, ⟨"地名的罗马字母拼写，以国家规定的“汉语拼音方案”和拼写规则为标准，", .ban, "单独使用外文拼写"⟩⟩
theorem rule_9d4a8e95732d_25 (a b : Evidence) :
    review check_9d4a8e95732d_25 a b =
      (interpret check_9d4a8e95732d_25.first.mode .yes, interpret check_9d4a8e95732d_25.second.mode .yes) ↔
      (a.applies check_9d4a8e95732d_25.first = .yes ∧ a.occurrence check_9d4a8e95732d_25.first = .yes) ∧
      (b.applies check_9d4a8e95732d_25.second = .yes ∧ b.occurrence check_9d4a8e95732d_25.second = .yes) :=
  review_iff check_9d4a8e95732d_25 a b
example : tests check_9d4a8e95732d_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十四条（节选）　县（市）、区人民政府应当建立与网格员业绩挂钩的绩效奖励和工作补助机制，对兼职网格员可以按照规定发放工作补助。
同句分段核对义务与可选行为
-/
def check_82a0736ffbda_24 : Rule :=
  ⟨⟨"县（市）、区人民政府", .duty, "建立与网格员业绩挂钩的绩效奖励和工作补助机制"⟩, ⟨"对兼职网格员", .option, "按照规定发放工作补助"⟩⟩
theorem rule_82a0736ffbda_24 (a b : Evidence) :
    review check_82a0736ffbda_24 a b =
      (interpret check_82a0736ffbda_24.first.mode .yes, interpret check_82a0736ffbda_24.second.mode .yes) ↔
      (a.applies check_82a0736ffbda_24.first = .yes ∧ a.occurrence check_82a0736ffbda_24.first = .yes) ∧
      (b.applies check_82a0736ffbda_24.second = .yes ∧ b.occurrence check_82a0736ffbda_24.second = .yes) :=
  review_iff check_82a0736ffbda_24 a b
example : tests check_82a0736ffbda_24 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十七条（节选）　垃圾容器应当在规定位置摆放整齐，垃圾不得遗撒在容器外。
同句分段核对义务与禁止
-/
def check_17f102269b67_27 : Rule :=
  ⟨⟨"垃圾容器", .duty, "在规定位置摆放整齐"⟩, ⟨"垃圾", .ban, "遗撒在容器外"⟩⟩
theorem rule_17f102269b67_27 (a b : Evidence) :
    review check_17f102269b67_27 a b =
      (interpret check_17f102269b67_27.first.mode .yes, interpret check_17f102269b67_27.second.mode .yes) ↔
      (a.applies check_17f102269b67_27.first = .yes ∧ a.occurrence check_17f102269b67_27.first = .yes) ∧
      (b.applies check_17f102269b67_27.second = .yes ∧ b.occurrence check_17f102269b67_27.second = .yes) :=
  review_iff check_17f102269b67_27 a b
example : tests check_17f102269b67_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
