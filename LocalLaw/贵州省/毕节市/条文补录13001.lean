import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第十五条（节选）　乡镇人民政府应当根据乡村实际情况，鼓励和支持因地制宜绿化美化水旁、路旁、村旁、宅旁及其他可以植树种花的区域。
同句分段核对义务与可选行为
-/
def check_a2992bc77491_15 : Rule :=
  ⟨⟨"乡镇人民政府", .duty, "根据乡村实际情况"⟩, ⟨"鼓励和支持因地制宜绿化美化水旁、路旁、村旁、宅旁及其他", .option, "植树种花的区域"⟩⟩
theorem rule_a2992bc77491_15 (a b : Evidence) :
    review check_a2992bc77491_15 a b =
      (interpret check_a2992bc77491_15.first.mode .yes, interpret check_a2992bc77491_15.second.mode .yes) ↔
      (a.applies check_a2992bc77491_15.first = .yes ∧ a.occurrence check_a2992bc77491_15.first = .yes) ∧
      (b.applies check_a2992bc77491_15.second = .yes ∧ b.occurrence check_a2992bc77491_15.second = .yes) :=
  review_iff check_a2992bc77491_15 a b
example : tests check_a2992bc77491_15 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十六条（节选）　供热单位与热用户对室温是否达到标准存在争议的或者对导致室温未达到标准的原因存在争议的，可以向供热行政主管部门投诉，供热行政主管部门应当在接到投诉24小时内组织相关人员分析查找导致室温未达标的原因，同时责成责任方整改。
同句分段核对可选行为与义务
-/
def check_16409ff17925_16 : Rule :=
  ⟨⟨"供热单位与热用户对室温是否达到标准存在争议的或者对导致室温未达到标准的原因存在争议的，", .option, "向供热行政主管部门投诉"⟩, ⟨"供热行政主管部门", .duty, "在接到投诉24小时内组织相关人员分析查找导致室温未达标的原因，同时责成责任方整改"⟩⟩
theorem rule_16409ff17925_16 (a b : Evidence) :
    review check_16409ff17925_16 a b =
      (interpret check_16409ff17925_16.first.mode .yes, interpret check_16409ff17925_16.second.mode .yes) ↔
      (a.applies check_16409ff17925_16.first = .yes ∧ a.occurrence check_16409ff17925_16.first = .yes) ∧
      (b.applies check_16409ff17925_16.second = .yes ∧ b.occurrence check_16409ff17925_16.second = .yes) :=
  review_iff check_16409ff17925_16 a b
example : tests check_16409ff17925_16 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
