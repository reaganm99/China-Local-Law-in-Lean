import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第七条（节选）　被同时提名为两种或者两种以上职务的候选人，由大会主席团按本人的意见，确定其为某一项职务的候选人。
明确转引的办理依据及事项
-/
def check_9f16616b1ed6_7 : Rule :=
  ⟨"被同时提名为两种或者两种以上职务的候选人，由大会主席团", "本人的意见", "确定其为某一项职务的候选人", .direct⟩
theorem rule_9f16616b1ed6_7 (e : Evidence) :
    documented check_9f16616b1ed6_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_9f16616b1ed6_7.matter = .yes ∧
      e.identified check_9f16616b1ed6_7.basis = .yes ∧ e.fits check_9f16616b1ed6_7.matter check_9f16616b1ed6_7.basis = .yes ∧
      condition check_9f16616b1ed6_7.mode e = true ∧ e.performed check_9f16616b1ed6_7.basis check_9f16616b1ed6_7.action = .yes :=
  documented_iff check_9f16616b1ed6_7 e
example : tests check_9f16616b1ed6_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十六条（节选）　对预防未成年人犯罪工作有显著成绩的组织和个人，按照有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_fc1e13203ac4_26 : Rule :=
  ⟨"对预防未成年人犯罪工作有显著成绩的组织和个人，", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_fc1e13203ac4_26 (e : Evidence) :
    documented check_fc1e13203ac4_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc1e13203ac4_26.matter = .yes ∧
      e.identified check_fc1e13203ac4_26.basis = .yes ∧ e.fits check_fc1e13203ac4_26.matter check_fc1e13203ac4_26.basis = .yes ∧
      condition check_fc1e13203ac4_26.mode e = true ∧ e.performed check_fc1e13203ac4_26.basis check_fc1e13203ac4_26.action = .yes :=
  documented_iff check_fc1e13203ac4_26 e
example : tests check_fc1e13203ac4_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十三条（节选）　对在征兵工作中作出显著成绩的单位和个人，按照有关规定予以表彰、奖励。
明确转引的办理依据及事项
-/
def check_57076d6f3e8a_13 : Rule :=
  ⟨"对在征兵工作中作出显著成绩的单位和个人，", "有关规定", "予以表彰、奖励", .direct⟩
theorem rule_57076d6f3e8a_13 (e : Evidence) :
    documented check_57076d6f3e8a_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_57076d6f3e8a_13.matter = .yes ∧
      e.identified check_57076d6f3e8a_13.basis = .yes ∧ e.fits check_57076d6f3e8a_13.matter check_57076d6f3e8a_13.basis = .yes ∧
      condition check_57076d6f3e8a_13.mode e = true ∧ e.performed check_57076d6f3e8a_13.basis check_57076d6f3e8a_13.action = .yes :=
  documented_iff check_57076d6f3e8a_13 e
example : tests check_57076d6f3e8a_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第四十六条（节选）　渔船的检验、登记，渔船船员的考试、发证，渔船之间交通事故的调查处理，进出渔港签证、渔港水域内渔船的交通安全管理，按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_43af8a84b3e8_46 : Rule :=
  ⟨"渔船的检验、登记，渔船船员的考试、发证，渔船之间交通事故的调查处理，进出渔港签证、渔港水域内渔船的交通安全管理，", "国家有关规定", "执行", .direct⟩
theorem rule_43af8a84b3e8_46 (e : Evidence) :
    documented check_43af8a84b3e8_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_43af8a84b3e8_46.matter = .yes ∧
      e.identified check_43af8a84b3e8_46.basis = .yes ∧ e.fits check_43af8a84b3e8_46.matter check_43af8a84b3e8_46.basis = .yes ∧
      condition check_43af8a84b3e8_46.mode e = true ∧ e.performed check_43af8a84b3e8_46.basis check_43af8a84b3e8_46.action = .yes :=
  documented_iff check_43af8a84b3e8_46 e
example : tests check_43af8a84b3e8_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门或者省人民政府水行政主管部门设置的水工程管理单位，按照规定的权限实施本条例规定的相应的行政处罚。
明确转引的办理依据及事项
-/
def check_8c4a1da34f05_33 : Rule :=
  ⟨"县级以上人民政府水行政主管部门或者省人民政府水行政主管部门设置的水工程管理单位，", "规定的权限", "实施本条例规定的相应的行政处罚", .direct⟩
theorem rule_8c4a1da34f05_33 (e : Evidence) :
    documented check_8c4a1da34f05_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_8c4a1da34f05_33.matter = .yes ∧
      e.identified check_8c4a1da34f05_33.basis = .yes ∧ e.fits check_8c4a1da34f05_33.matter check_8c4a1da34f05_33.basis = .yes ∧
      condition check_8c4a1da34f05_33.mode e = true ∧ e.performed check_8c4a1da34f05_33.basis check_8c4a1da34f05_33.action = .yes :=
  documented_iff check_8c4a1da34f05_33 e
example : tests check_8c4a1da34f05_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
