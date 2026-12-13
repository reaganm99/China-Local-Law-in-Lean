import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十二条（节选）　对于集中供热工程，县级以上人民政府应当给予资金支持，也可以采取优惠政策，按照“谁受益、谁投资”的原则，多渠道筹资建设。
相邻行为分别核对义务与可选行为
-/
def check_196f303b1151_12 : Rule :=
  ⟨⟨"对于集中供热工程，县级以上人民政府", .duty, "给予资金支持"⟩, ⟨"也", .option, "采取优惠政策，按照“谁受益、谁投资”的原则，多渠道筹资建设"⟩⟩
theorem rule_196f303b1151_12 (a b : Evidence) :
    review check_196f303b1151_12 a b =
      (interpret check_196f303b1151_12.first.mode .yes, interpret check_196f303b1151_12.second.mode .yes) ↔
      (a.applies check_196f303b1151_12.first = .yes ∧ a.occurrence check_196f303b1151_12.first = .yes) ∧
      (b.applies check_196f303b1151_12.second = .yes ∧ b.occurrence check_196f303b1151_12.second = .yes) :=
  review_iff check_196f303b1151_12 a b
example : tests check_196f303b1151_12 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十七条（节选）　市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，按照规定程序报经批准后公布施行，但是不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_e40e3e9871ba_37 : Rule :=
  ⟨⟨"市人民代表大会闭会期间，市人民代表大会常务委员会", .option, "对市人民代表大会制定的法规进行部分补充和修改，按照规定程序报经批准后公布施行"⟩, ⟨"但是", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_e40e3e9871ba_37 (a b : Evidence) :
    review check_e40e3e9871ba_37 a b =
      (interpret check_e40e3e9871ba_37.first.mode .yes, interpret check_e40e3e9871ba_37.second.mode .yes) ↔
      (a.applies check_e40e3e9871ba_37.first = .yes ∧ a.occurrence check_e40e3e9871ba_37.first = .yes) ∧
      (b.applies check_e40e3e9871ba_37.second = .yes ∧ b.occurrence check_e40e3e9871ba_37.second = .yes) :=
  review_iff check_e40e3e9871ba_37 a b
example : tests check_e40e3e9871ba_37 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十五条（节选）　轨道交通运行过程中发生故障且无法及时恢复正常运输的，轨道交通运营单位可以暂停线路运行，但应当组织乘客疏散和换乘，同时及时向社会公布相关信息，并报市交通运输主管部门协调。
相邻行为分别核对可选行为与义务
-/
def check_2472ad7ec116_35 : Rule :=
  ⟨⟨"轨道交通运行过程中发生故障且无法及时恢复正常运输的，轨道交通运营单位", .option, "暂停线路运行"⟩, ⟨"但", .duty, "组织乘客疏散和换乘，同时及时向社会公布相关信息，并报市交通运输主管部门协调"⟩⟩
theorem rule_2472ad7ec116_35 (a b : Evidence) :
    review check_2472ad7ec116_35 a b =
      (interpret check_2472ad7ec116_35.first.mode .yes, interpret check_2472ad7ec116_35.second.mode .yes) ↔
      (a.applies check_2472ad7ec116_35.first = .yes ∧ a.occurrence check_2472ad7ec116_35.first = .yes) ∧
      (b.applies check_2472ad7ec116_35.second = .yes ∧ b.occurrence check_2472ad7ec116_35.second = .yes) :=
  review_iff check_2472ad7ec116_35 a b
example : tests check_2472ad7ec116_35 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
