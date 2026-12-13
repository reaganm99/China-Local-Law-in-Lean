import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第七条（节选）　举办民办学校应当具有与办学类别、办学规模和学校教学要求相适应的办学出资，建校启动资金应当符合有关规定。
同句分段核对义务与义务
-/
def check_03b79c1e8901_7 : Rule :=
  ⟨⟨"举办民办学校", .duty, "具有与办学类别、办学规模和学校教学要求相适应的办学出资"⟩, ⟨"建校启动资金", .duty, "符合有关规定"⟩⟩
theorem rule_03b79c1e8901_7 (a b : Evidence) :
    review check_03b79c1e8901_7 a b =
      (interpret check_03b79c1e8901_7.first.mode .yes, interpret check_03b79c1e8901_7.second.mode .yes) ↔
      (a.applies check_03b79c1e8901_7.first = .yes ∧ a.occurrence check_03b79c1e8901_7.first = .yes) ∧
      (b.applies check_03b79c1e8901_7.second = .yes ∧ b.occurrence check_03b79c1e8901_7.second = .yes) :=
  review_iff check_03b79c1e8901_7 a b
example : tests check_03b79c1e8901_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第二十七条（节选）　清理完毕后，企业的剩余财产可以依法出卖或转让，外商分得的外汇资金可以按规定汇出境外。
同句分段核对可选行为与可选行为
-/
def check_de5e858c9b1f_27 : Rule :=
  ⟨⟨"清理完毕后，企业的剩余财产", .option, "依法出卖或转让"⟩, ⟨"外商分得的外汇资金", .option, "按规定汇出境外"⟩⟩
theorem rule_de5e858c9b1f_27 (a b : Evidence) :
    review check_de5e858c9b1f_27 a b =
      (interpret check_de5e858c9b1f_27.first.mode .yes, interpret check_de5e858c9b1f_27.second.mode .yes) ↔
      (a.applies check_de5e858c9b1f_27.first = .yes ∧ a.occurrence check_de5e858c9b1f_27.first = .yes) ∧
      (b.applies check_de5e858c9b1f_27.second = .yes ∧ b.occurrence check_de5e858c9b1f_27.second = .yes) :=
  review_iff check_de5e858c9b1f_27 a b
example : tests check_de5e858c9b1f_27 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十五条（节选）　食用农产品应当在符合卫生、环保条件的固定场所加工，加工所用设备及产品包装材料必须符合食品卫生安全标准。
同句分段核对义务与义务
-/
def check_f6bc89bb9f93_15 : Rule :=
  ⟨⟨"食用农产品", .duty, "在符合卫生、环保条件的固定场所加工"⟩, ⟨"加工所用设备及产品包装材料", .duty, "符合食品卫生安全标准"⟩⟩
theorem rule_f6bc89bb9f93_15 (a b : Evidence) :
    review check_f6bc89bb9f93_15 a b =
      (interpret check_f6bc89bb9f93_15.first.mode .yes, interpret check_f6bc89bb9f93_15.second.mode .yes) ↔
      (a.applies check_f6bc89bb9f93_15.first = .yes ∧ a.occurrence check_f6bc89bb9f93_15.first = .yes) ∧
      (b.applies check_f6bc89bb9f93_15.second = .yes ∧ b.occurrence check_f6bc89bb9f93_15.second = .yes) :=
  review_iff check_f6bc89bb9f93_15 a b
example : tests check_f6bc89bb9f93_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
