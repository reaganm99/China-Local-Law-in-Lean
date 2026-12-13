import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，发挥长三角生态绿色一体化发展示范区（以下简称示范区）的先手棋和突破口作用
立法目的中相邻的多项目标
-/
def check_49cd1e9671ef_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "发挥长三角生态绿色一体化发展示范区（以下简称示范区）的先手棋和突破口作用"], none, none⟩
theorem rule_49cd1e9671ef_1 (e : Review) :
    linked check_49cd1e9671ef_1 e = true ↔ e.sameVersion = true ∧ check_49cd1e9671ef_1.goals ≠ [] ∧
      (∀ g ∈ check_49cd1e9671ef_1.goals, e.supported g = true) ∧
      (∀ s, check_49cd1e9671ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_49cd1e9671ef_1.background = some s → e.identified s = true) :=
  linked_iff check_49cd1e9671ef_1 e
set_option maxRecDepth 4096 in
example : tests check_49cd1e9671ef_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第一条（节选）　为了预防、控制和扑灭动物疫病，促进养殖业发展，保护人体健康，维护公共卫生安全
立法目的中相邻的多项目标
-/
def check_1328765c49c7_1 : Rule :=
  ⟨["预防、控制和扑灭动物疫病", "促进养殖业发展", "保护人体健康", "维护公共卫生安全"], none, none⟩
theorem rule_1328765c49c7_1 (e : Review) :
    linked check_1328765c49c7_1 e = true ↔ e.sameVersion = true ∧ check_1328765c49c7_1.goals ≠ [] ∧
      (∀ g ∈ check_1328765c49c7_1.goals, e.supported g = true) ∧
      (∀ s, check_1328765c49c7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1328765c49c7_1.background = some s → e.identified s = true) :=
  linked_iff check_1328765c49c7_1 e
set_option maxRecDepth 4096 in
example : tests check_1328765c49c7_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第一条（节选）　为了保障社会主义市场经济健康发展，鼓励和保护公平竞争
立法目的中相邻的多项目标
-/
def check_25d9b6c42f86_1 : Rule :=
  ⟨["保障社会主义市场经济健康发展", "鼓励和保护公平竞争"], none, none⟩
theorem rule_25d9b6c42f86_1 (e : Review) :
    linked check_25d9b6c42f86_1 e = true ↔ e.sameVersion = true ∧ check_25d9b6c42f86_1.goals ≠ [] ∧
      (∀ g ∈ check_25d9b6c42f86_1.goals, e.supported g = true) ∧
      (∀ s, check_25d9b6c42f86_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25d9b6c42f86_1.background = some s → e.identified s = true) :=
  linked_iff check_25d9b6c42f86_1 e
set_option maxRecDepth 4096 in
example : tests check_25d9b6c42f86_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第一条（节选）　为了有效防治林业有害生物，保护森林资源，促进林业可持续发展，维护生态安全，建设人与自然和谐共生的美丽江苏
立法目的中相邻的多项目标
-/
def check_e69e766c658f_1 : Rule :=
  ⟨["有效防治林业有害生物", "保护森林资源", "促进林业可持续发展", "维护生态安全", "建设人与自然和谐共生的美丽江苏"], none, none⟩
theorem rule_e69e766c658f_1 (e : Review) :
    linked check_e69e766c658f_1 e = true ↔ e.sameVersion = true ∧ check_e69e766c658f_1.goals ≠ [] ∧
      (∀ g ∈ check_e69e766c658f_1.goals, e.supported g = true) ∧
      (∀ s, check_e69e766c658f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e69e766c658f_1.background = some s → e.identified s = true) :=
  linked_iff check_e69e766c658f_1 e
set_option maxRecDepth 4096 in
example : tests check_e69e766c658f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第一条（节选）　为了加强核事故预防和应急管理，控制和减少核事故危害，保障人民生命财产安全和环境安全
立法目的中相邻的多项目标
-/
def check_933d4736365f_1 : Rule :=
  ⟨["加强核事故预防和应急管理", "控制和减少核事故危害", "保障人民生命财产安全和环境安全"], none, none⟩
theorem rule_933d4736365f_1 (e : Review) :
    linked check_933d4736365f_1 e = true ↔ e.sameVersion = true ∧ check_933d4736365f_1.goals ≠ [] ∧
      (∀ g ∈ check_933d4736365f_1.goals, e.supported g = true) ∧
      (∀ s, check_933d4736365f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_933d4736365f_1.background = some s → e.identified s = true) :=
  linked_iff check_933d4736365f_1 e
set_option maxRecDepth 4096 in
example : tests check_933d4736365f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第一条（节选）　为了有效保护和合理开发利用气候资源，推进生态文明建设，促进经济社会可持续发展
立法目的中相邻的多项目标
-/
def check_e79c9ce463b2_1 : Rule :=
  ⟨["有效保护和合理开发利用气候资源", "推进生态文明建设", "促进经济社会可持续发展"], none, none⟩
theorem rule_e79c9ce463b2_1 (e : Review) :
    linked check_e79c9ce463b2_1 e = true ↔ e.sameVersion = true ∧ check_e79c9ce463b2_1.goals ≠ [] ∧
      (∀ g ∈ check_e79c9ce463b2_1.goals, e.supported g = true) ∧
      (∀ s, check_e79c9ce463b2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e79c9ce463b2_1.background = some s → e.identified s = true) :=
  linked_iff check_e79c9ce463b2_1 e
set_option maxRecDepth 4096 in
example : tests check_e79c9ce463b2_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第一条（节选）　为保证医疗临床用血的需要和安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_1d40a7474914_1 : Rule :=
  ⟨["保证医疗临床用血的需要和安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_1d40a7474914_1 (e : Review) :
    linked check_1d40a7474914_1 e = true ↔ e.sameVersion = true ∧ check_1d40a7474914_1.goals ≠ [] ∧
      (∀ g ∈ check_1d40a7474914_1.goals, e.supported g = true) ∧
      (∀ s, check_1d40a7474914_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1d40a7474914_1.background = some s → e.identified s = true) :=
  linked_iff check_1d40a7474914_1 e
set_option maxRecDepth 4096 in
example : tests check_1d40a7474914_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第一条（节选）　为了保证生活饮用水卫生安全，保障公众身体健康
立法目的中相邻的多项目标
-/
def check_9ee561c83228_1 : Rule :=
  ⟨["保证生活饮用水卫生安全", "保障公众身体健康"], none, none⟩
theorem rule_9ee561c83228_1 (e : Review) :
    linked check_9ee561c83228_1 e = true ↔ e.sameVersion = true ∧ check_9ee561c83228_1.goals ≠ [] ∧
      (∀ g ∈ check_9ee561c83228_1.goals, e.supported g = true) ∧
      (∀ s, check_9ee561c83228_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ee561c83228_1.background = some s → e.identified s = true) :=
  linked_iff check_9ee561c83228_1 e
set_option maxRecDepth 4096 in
example : tests check_9ee561c83228_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_e3534dd3b7ce_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_e3534dd3b7ce_1 (e : Review) :
    linked check_e3534dd3b7ce_1 e = true ↔ e.sameVersion = true ∧ check_e3534dd3b7ce_1.goals ≠ [] ∧
      (∀ g ∈ check_e3534dd3b7ce_1.goals, e.supported g = true) ∧
      (∀ s, check_e3534dd3b7ce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e3534dd3b7ce_1.background = some s → e.identified s = true) :=
  linked_iff check_e3534dd3b7ce_1 e
set_option maxRecDepth 4096 in
example : tests check_e3534dd3b7ce_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第一条（节选）　为了预防、控制艾滋病的发生和传播，保障公众健康，促进社会发展
立法目的中相邻的多项目标
-/
def check_bad29c58b597_1 : Rule :=
  ⟨["预防、控制艾滋病的发生和传播", "保障公众健康", "促进社会发展"], none, none⟩
theorem rule_bad29c58b597_1 (e : Review) :
    linked check_bad29c58b597_1 e = true ↔ e.sameVersion = true ∧ check_bad29c58b597_1.goals ≠ [] ∧
      (∀ g ∈ check_bad29c58b597_1.goals, e.supported g = true) ∧
      (∀ s, check_bad29c58b597_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bad29c58b597_1.background = some s → e.identified s = true) :=
  linked_iff check_bad29c58b597_1 e
set_option maxRecDepth 4096 in
example : tests check_bad29c58b597_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第一条（节选）　为了加强辐射污染的防治，保障环境安全与人体健康
立法目的中相邻的多项目标
-/
def check_b2882868ba6d_1 : Rule :=
  ⟨["加强辐射污染的防治", "保障环境安全与人体健康"], none, none⟩
theorem rule_b2882868ba6d_1 (e : Review) :
    linked check_b2882868ba6d_1 e = true ↔ e.sameVersion = true ∧ check_b2882868ba6d_1.goals ≠ [] ∧
      (∀ g ∈ check_b2882868ba6d_1.goals, e.supported g = true) ∧
      (∀ s, check_b2882868ba6d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b2882868ba6d_1.background = some s → e.identified s = true) :=
  linked_iff check_b2882868ba6d_1 e
set_option maxRecDepth 4096 in
example : tests check_b2882868ba6d_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
