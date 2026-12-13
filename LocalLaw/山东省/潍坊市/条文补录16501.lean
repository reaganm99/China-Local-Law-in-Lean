import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十九条（节选）　生态环境主管部门应当会同公安机关交通管理、交通运输等部门建立机动车排气污染检验和维修数据信息管理系统，生态环境、公安机关交通管理、交通运输等部门和机动车排放检验机构、机动车维修单位应当联网运行，实现信息共享。
并列分句核对义务与义务
-/
def check_141d49870ee7_19 : Rule :=
  ⟨⟨"生态环境主管部门", .duty, "会同公安机关交通管理、交通运输等部门建立机动车排气污染检验和维修数据信息管理系统"⟩, ⟨"生态环境、公安机关交通管理、交通运输等部门和机动车排放检验机构、机动车维修单位", .duty, "联网运行，实现信息共享"⟩⟩
theorem rule_141d49870ee7_19 (a b : Evidence) :
    review check_141d49870ee7_19 a b =
      (interpret check_141d49870ee7_19.first.mode .yes, interpret check_141d49870ee7_19.second.mode .yes) ↔
      (a.applies check_141d49870ee7_19.first = .yes ∧ a.occurrence check_141d49870ee7_19.first = .yes) ∧
      (b.applies check_141d49870ee7_19.second = .yes ∧ b.occurrence check_141d49870ee7_19.second = .yes) :=
  review_iff check_141d49870ee7_19 a b
example : tests check_141d49870ee7_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十一条（节选）　国家综合性消防救援队、政府专职消防队应当熟悉辖区内的道路、消防水源、消防安全重点单位分布和重大危险源等基本情况，开展实地、联合演练和防火检查，有关部门和单位应当予以配合。
并列分句核对义务与义务
-/
def check_7e65bc0b89c6_41 : Rule :=
  ⟨⟨"国家综合性消防救援队、政府专职消防队", .duty, "熟悉辖区内的道路、消防水源、消防安全重点单位分布和重大危险源等基本情况，开展实地、联合演练和防火检查"⟩, ⟨"有关部门和单位", .duty, "予以配合"⟩⟩
theorem rule_7e65bc0b89c6_41 (a b : Evidence) :
    review check_7e65bc0b89c6_41 a b =
      (interpret check_7e65bc0b89c6_41.first.mode .yes, interpret check_7e65bc0b89c6_41.second.mode .yes) ↔
      (a.applies check_7e65bc0b89c6_41.first = .yes ∧ a.occurrence check_7e65bc0b89c6_41.first = .yes) ∧
      (b.applies check_7e65bc0b89c6_41.second = .yes ∧ b.occurrence check_7e65bc0b89c6_41.second = .yes) :=
  review_iff check_7e65bc0b89c6_41 a b
example : tests check_7e65bc0b89c6_41 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
