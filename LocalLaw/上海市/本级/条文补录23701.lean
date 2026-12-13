import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第一条（节选）　坚持人民群众在城市建设和发展中的主体地位，保障其知情权、参与权、表达权、监督权，促进和规范本市人民建议征集工作，鼓励和引导人民群众建言献策，坚持全过程民主，完善共建共治共享的社会治理制度
立法目的中相邻的多项目标
-/
def check_0235666387e4_1 : Rule :=
  ⟨["坚持人民群众在城市建设和发展中的主体地位", "保障其知情权、参与权、表达权、监督权", "促进和规范本市人民建议征集工作", "鼓励和引导人民群众建言献策", "坚持全过程民主", "完善共建共治共享的社会治理制度"], none, none⟩
theorem rule_0235666387e4_1 (e : Review) :
    linked check_0235666387e4_1 e = true ↔ e.sameVersion = true ∧ check_0235666387e4_1.goals ≠ [] ∧
      (∀ g ∈ check_0235666387e4_1.goals, e.supported g = true) ∧
      (∀ s, check_0235666387e4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0235666387e4_1.background = some s → e.identified s = true) :=
  linked_iff check_0235666387e4_1 e
set_option maxRecDepth 4096 in
example : tests check_0235666387e4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第一条（节选）　为了促进会展业发展，规范会展活动，维护会展活动各方主体合法权益
立法目的中相邻的多项目标
-/
def check_56181f5cf451_1 : Rule :=
  ⟨["促进会展业发展", "规范会展活动", "维护会展活动各方主体合法权益"], none, none⟩
theorem rule_56181f5cf451_1 (e : Review) :
    linked check_56181f5cf451_1 e = true ↔ e.sameVersion = true ∧ check_56181f5cf451_1.goals ≠ [] ∧
      (∀ g ∈ check_56181f5cf451_1.goals, e.supported g = true) ∧
      (∀ s, check_56181f5cf451_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56181f5cf451_1.background = some s → e.identified s = true) :=
  linked_iff check_56181f5cf451_1 e
set_option maxRecDepth 4096 in
example : tests check_56181f5cf451_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，发挥长三角生态绿色一体化发展示范区（以下简称示范区）的先手棋和突破口作用
立法目的中相邻的多项目标
-/
def check_5179785fa92b_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "发挥长三角生态绿色一体化发展示范区（以下简称示范区）的先手棋和突破口作用"], none, none⟩
theorem rule_5179785fa92b_1 (e : Review) :
    linked check_5179785fa92b_1 e = true ↔ e.sameVersion = true ∧ check_5179785fa92b_1.goals ≠ [] ∧
      (∀ g ∈ check_5179785fa92b_1.goals, e.supported g = true) ∧
      (∀ s, check_5179785fa92b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5179785fa92b_1.background = some s → e.identified s = true) :=
  linked_iff check_5179785fa92b_1 e
set_option maxRecDepth 4096 in
example : tests check_5179785fa92b_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第一条（节选）　为了提高公共卫生应急能力，预防和减少公共卫生事件发生，控制、减轻和消除其社会危害，保障公众生命安全和身体健康，维护公共安全和社会秩序
立法目的中相邻的多项目标
-/
def check_ebc060a6c84f_1 : Rule :=
  ⟨["提高公共卫生应急能力", "预防和减少公共卫生事件发生", "控制、减轻和消除其社会危害", "保障公众生命安全和身体健康", "维护公共安全和社会秩序"], none, none⟩
theorem rule_ebc060a6c84f_1 (e : Review) :
    linked check_ebc060a6c84f_1 e = true ↔ e.sameVersion = true ∧ check_ebc060a6c84f_1.goals ≠ [] ∧
      (∀ g ∈ check_ebc060a6c84f_1.goals, e.supported g = true) ∧
      (∀ s, check_ebc060a6c84f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ebc060a6c84f_1.background = some s → e.identified s = true) :=
  linked_iff check_ebc060a6c84f_1 e
set_option maxRecDepth 4096 in
example : tests check_ebc060a6c84f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第一条（节选）　弘扬城市精神品格，推动城市更新，提升城市能级
立法目的中相邻的多项目标
-/
def check_6b4826a0ef79_1 : Rule :=
  ⟨["弘扬城市精神品格", "推动城市更新", "提升城市能级"], none, none⟩
theorem rule_6b4826a0ef79_1 (e : Review) :
    linked check_6b4826a0ef79_1 e = true ↔ e.sameVersion = true ∧ check_6b4826a0ef79_1.goals ≠ [] ∧
      (∀ g ∈ check_6b4826a0ef79_1.goals, e.supported g = true) ∧
      (∀ s, check_6b4826a0ef79_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6b4826a0ef79_1.background = some s → e.identified s = true) :=
  linked_iff check_6b4826a0ef79_1 e
set_option maxRecDepth 4096 in
example : tests check_6b4826a0ef79_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_65323869b786_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_65323869b786_1 (e : Review) :
    linked check_65323869b786_1 e = true ↔ e.sameVersion = true ∧ check_65323869b786_1.goals ≠ [] ∧
      (∀ g ∈ check_65323869b786_1.goals, e.supported g = true) ∧
      (∀ s, check_65323869b786_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65323869b786_1.background = some s → e.identified s = true) :=
  linked_iff check_65323869b786_1 e
set_option maxRecDepth 4096 in
example : tests check_65323869b786_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第一条（节选）　为了深化教育改革，加快一流大学和一流学科建设，实现高等教育内涵式发展，全面提高本市高等教育质量，提升高等教育综合实力和国际竞争力
立法目的中相邻的多项目标
-/
def check_5afeaa5b644d_1 : Rule :=
  ⟨["深化教育改革", "加快一流大学和一流学科建设", "实现高等教育内涵式发展", "全面提高本市高等教育质量", "提升高等教育综合实力和国际竞争力"], none, none⟩
theorem rule_5afeaa5b644d_1 (e : Review) :
    linked check_5afeaa5b644d_1 e = true ↔ e.sameVersion = true ∧ check_5afeaa5b644d_1.goals ≠ [] ∧
      (∀ g ∈ check_5afeaa5b644d_1.goals, e.supported g = true) ∧
      (∀ s, check_5afeaa5b644d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5afeaa5b644d_1.background = some s → e.identified s = true) :=
  linked_iff check_5afeaa5b644d_1 e
set_option maxRecDepth 4096 in
example : tests check_5afeaa5b644d_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
