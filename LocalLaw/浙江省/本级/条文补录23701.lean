import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，发挥长三角生态绿色一体化发展示范区（以下简称示范区）的先手棋和突破口作用
立法目的中相邻的多项目标
-/
def check_e6b96dfa6709_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "发挥长三角生态绿色一体化发展示范区（以下简称示范区）的先手棋和突破口作用"], none, none⟩
theorem rule_e6b96dfa6709_1 (e : Review) :
    linked check_e6b96dfa6709_1 e = true ↔ e.sameVersion = true ∧ check_e6b96dfa6709_1.goals ≠ [] ∧
      (∀ g ∈ check_e6b96dfa6709_1.goals, e.supported g = true) ∧
      (∀ s, check_e6b96dfa6709_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6b96dfa6709_1.background = some s → e.identified s = true) :=
  linked_iff check_e6b96dfa6709_1 e
set_option maxRecDepth 4096 in
example : tests check_e6b96dfa6709_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第一条（节选）　提高行政效能，优化营商环境，建设人民满意的法治政府和服务型政府，推进治理体系和治理能力现代化
立法目的中相邻的多项目标
-/
def check_75335300d542_1 : Rule :=
  ⟨["提高行政效能", "优化营商环境", "建设人民满意的法治政府和服务型政府", "推进治理体系和治理能力现代化"], none, none⟩
theorem rule_75335300d542_1 (e : Review) :
    linked check_75335300d542_1 e = true ↔ e.sameVersion = true ∧ check_75335300d542_1.goals ≠ [] ∧
      (∀ g ∈ check_75335300d542_1.goals, e.supported g = true) ∧
      (∀ s, check_75335300d542_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_75335300d542_1.background = some s → e.identified s = true) :=
  linked_iff check_75335300d542_1 e
set_option maxRecDepth 4096 in
example : tests check_75335300d542_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第一条（节选）　为了促进军人军属权益保障工作，维护军人军属权益
立法目的中相邻的多项目标
-/
def check_bf0e4d708f81_1 : Rule :=
  ⟨["促进军人军属权益保障工作", "维护军人军属权益"], none, none⟩
theorem rule_bf0e4d708f81_1 (e : Review) :
    linked check_bf0e4d708f81_1 e = true ↔ e.sameVersion = true ∧ check_bf0e4d708f81_1.goals ≠ [] ∧
      (∀ g ∈ check_bf0e4d708f81_1.goals, e.supported g = true) ∧
      (∀ s, check_bf0e4d708f81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf0e4d708f81_1.background = some s → e.identified s = true) :=
  linked_iff check_bf0e4d708f81_1 e
set_option maxRecDepth 4096 in
example : tests check_bf0e4d708f81_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第一条（节选）　加强农业植物保护工作，保障粮食安全和农产品质量安全，保护生态环境，促进农业农村高质量发展
立法目的中相邻的多项目标
-/
def check_25fcea670052_1 : Rule :=
  ⟨["加强农业植物保护工作", "保障粮食安全和农产品质量安全", "保护生态环境", "促进农业农村高质量发展"], none, none⟩
theorem rule_25fcea670052_1 (e : Review) :
    linked check_25fcea670052_1 e = true ↔ e.sameVersion = true ∧ check_25fcea670052_1.goals ≠ [] ∧
      (∀ g ∈ check_25fcea670052_1.goals, e.supported g = true) ∧
      (∀ s, check_25fcea670052_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25fcea670052_1.background = some s → e.identified s = true) :=
  linked_iff check_25fcea670052_1 e
set_option maxRecDepth 4096 in
example : tests check_25fcea670052_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_9948e00ffb02_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_9948e00ffb02_1 (e : Review) :
    linked check_9948e00ffb02_1 e = true ↔ e.sameVersion = true ∧ check_9948e00ffb02_1.goals ≠ [] ∧
      (∀ g ∈ check_9948e00ffb02_1.goals, e.supported g = true) ∧
      (∀ s, check_9948e00ffb02_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9948e00ffb02_1.background = some s → e.identified s = true) :=
  linked_iff check_9948e00ffb02_1 e
set_option maxRecDepth 4096 in
example : tests check_9948e00ffb02_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第一条（节选）　为了有效防治松材线虫病，保护森林资源和生态环境
立法目的中相邻的多项目标
-/
def check_8c7969bfd8c5_1 : Rule :=
  ⟨["有效防治松材线虫病", "保护森林资源和生态环境"], none, none⟩
theorem rule_8c7969bfd8c5_1 (e : Review) :
    linked check_8c7969bfd8c5_1 e = true ↔ e.sameVersion = true ∧ check_8c7969bfd8c5_1.goals ≠ [] ∧
      (∀ g ∈ check_8c7969bfd8c5_1.goals, e.supported g = true) ∧
      (∀ s, check_8c7969bfd8c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c7969bfd8c5_1.background = some s → e.identified s = true) :=
  linked_iff check_8c7969bfd8c5_1 e
set_option maxRecDepth 4096 in
example : tests check_8c7969bfd8c5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_45cded9256a2_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_45cded9256a2_1 (e : Review) :
    linked check_45cded9256a2_1 e = true ↔ e.sameVersion = true ∧ check_45cded9256a2_1.goals ≠ [] ∧
      (∀ g ∈ check_45cded9256a2_1.goals, e.supported g = true) ∧
      (∀ s, check_45cded9256a2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_45cded9256a2_1.background = some s → e.identified s = true) :=
  linked_iff check_45cded9256a2_1 e
set_option maxRecDepth 4096 in
example : tests check_45cded9256a2_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第一条（节选）　为预防、控制艾滋病的发生与流行，保障人体健康
立法目的中相邻的多项目标
-/
def check_c27d52a2c860_1 : Rule :=
  ⟨["预防、控制艾滋病的发生与流行", "保障人体健康"], none, none⟩
theorem rule_c27d52a2c860_1 (e : Review) :
    linked check_c27d52a2c860_1 e = true ↔ e.sameVersion = true ∧ check_c27d52a2c860_1.goals ≠ [] ∧
      (∀ g ∈ check_c27d52a2c860_1.goals, e.supported g = true) ∧
      (∀ s, check_c27d52a2c860_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c27d52a2c860_1.background = some s → e.identified s = true) :=
  linked_iff check_c27d52a2c860_1 e
set_option maxRecDepth 4096 in
example : tests check_c27d52a2c860_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
