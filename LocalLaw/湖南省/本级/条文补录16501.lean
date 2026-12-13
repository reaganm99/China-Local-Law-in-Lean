import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第九条（节选）　婚前医学检查必须按照国务院卫生健康行政部门规定的项目执行，任何单位和个人不得擅自增加或者减少检查项目。
并列分句核对义务与禁止
-/
def check_d836c11ece02_9 : Rule :=
  ⟨⟨"婚前医学检查", .duty, "按照国务院卫生健康行政部门规定的项目执行"⟩, ⟨"任何单位和个人", .ban, "擅自增加或者减少检查项目"⟩⟩
theorem rule_d836c11ece02_9 (a b : Evidence) :
    review check_d836c11ece02_9 a b =
      (interpret check_d836c11ece02_9.first.mode .yes, interpret check_d836c11ece02_9.second.mode .yes) ↔
      (a.applies check_d836c11ece02_9.first = .yes ∧ a.occurrence check_d836c11ece02_9.first = .yes) ∧
      (b.applies check_d836c11ece02_9.second = .yes ∧ b.occurrence check_d836c11ece02_9.second = .yes) :=
  review_iff check_d836c11ece02_9 a b
example : tests check_d836c11ece02_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十四条（节选）　报废机动车回收企业对报废的大型客、货车及其他营运车辆进行解体的，应当在报废解体前二日报告公安机关交通管理部门，公安机关交通管理部门应当进行现场监督。
并列分句核对义务与义务
-/
def check_bd2f37a387fe_14 : Rule :=
  ⟨⟨"报废机动车回收企业对报废的大型客、货车及其他营运车辆进行解体的，", .duty, "在报废解体前二日报告公安机关交通管理部门"⟩, ⟨"公安机关交通管理部门", .duty, "进行现场监督"⟩⟩
theorem rule_bd2f37a387fe_14 (a b : Evidence) :
    review check_bd2f37a387fe_14 a b =
      (interpret check_bd2f37a387fe_14.first.mode .yes, interpret check_bd2f37a387fe_14.second.mode .yes) ↔
      (a.applies check_bd2f37a387fe_14.first = .yes ∧ a.occurrence check_bd2f37a387fe_14.first = .yes) ∧
      (b.applies check_bd2f37a387fe_14.second = .yes ∧ b.occurrence check_bd2f37a387fe_14.second = .yes) :=
  review_iff check_bd2f37a387fe_14 a b
example : tests check_bd2f37a387fe_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十七条（节选）　未经法定程序并签订委托合同，物业服务企业不得利用业主共用部位、共用设施设备进行经营，不得侵占或者擅自使用、处分业主共有财产和依法归业主所有的收益。
并列分句核对禁止与禁止
-/
def check_f6cb45b649f8_37 : Rule :=
  ⟨⟨"未经法定程序并签订委托合同，物业服务企业", .ban, "利用业主共用部位、共用设施设备进行经营"⟩, ⟨"", .ban, "侵占或者擅自使用、处分业主共有财产和依法归业主所有的收益"⟩⟩
theorem rule_f6cb45b649f8_37 (a b : Evidence) :
    review check_f6cb45b649f8_37 a b =
      (interpret check_f6cb45b649f8_37.first.mode .yes, interpret check_f6cb45b649f8_37.second.mode .yes) ↔
      (a.applies check_f6cb45b649f8_37.first = .yes ∧ a.occurrence check_f6cb45b649f8_37.first = .yes) ∧
      (b.applies check_f6cb45b649f8_37.second = .yes ∧ b.occurrence check_f6cb45b649f8_37.second = .yes) :=
  review_iff check_f6cb45b649f8_37 a b
example : tests check_f6cb45b649f8_37 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
