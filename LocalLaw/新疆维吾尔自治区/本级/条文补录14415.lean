import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十八条（节选）　投资主管部门、商务主管部门应当会同有关部门按照监督程序对负面清单执行情况进行监督检查；发现在负面清单之外对外商投资实施或者变相实施准入特别管理措施的，应当要求实施部门依法取消或者终止。
同句分段核对义务与义务
-/
def check_c8ed213a6287_18 : Rule :=
  ⟨⟨"投资主管部门、商务主管部门", .duty, "会同有关部门按照监督程序对负面清单执行情况进行监督检查"⟩, ⟨"发现在负面清单之外对外商投资实施或者变相实施准入特别管理措施的，", .duty, "要求实施部门依法取消或者终止"⟩⟩
theorem rule_c8ed213a6287_18 (a b : Evidence) :
    review check_c8ed213a6287_18 a b =
      (interpret check_c8ed213a6287_18.first.mode .yes, interpret check_c8ed213a6287_18.second.mode .yes) ↔
      (a.applies check_c8ed213a6287_18.first = .yes ∧ a.occurrence check_c8ed213a6287_18.first = .yes) ∧
      (b.applies check_c8ed213a6287_18.second = .yes ∧ b.occurrence check_c8ed213a6287_18.second = .yes) :=
  review_iff check_c8ed213a6287_18 a b
example : tests check_c8ed213a6287_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十条（节选）　造成不利影响的，卡山自然保护区管理机构应当向有关人民政府提出治理建议，有关人民政府应当及时予以处理。
同句分段核对义务与义务
-/
def check_0741402ce39f_20 : Rule :=
  ⟨⟨"造成不利影响的，卡山自然保护区管理机构", .duty, "向有关人民政府提出治理建议"⟩, ⟨"有关人民政府", .duty, "及时予以处理"⟩⟩
theorem rule_0741402ce39f_20 (a b : Evidence) :
    review check_0741402ce39f_20 a b =
      (interpret check_0741402ce39f_20.first.mode .yes, interpret check_0741402ce39f_20.second.mode .yes) ↔
      (a.applies check_0741402ce39f_20.first = .yes ∧ a.occurrence check_0741402ce39f_20.first = .yes) ∧
      (b.applies check_0741402ce39f_20.second = .yes ∧ b.occurrence check_0741402ce39f_20.second = .yes) :=
  review_iff check_0741402ce39f_20 a b
example : tests check_0741402ce39f_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
