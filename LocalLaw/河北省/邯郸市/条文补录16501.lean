import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十四条（节选）　生态环境主管部门可以在不影响正常通行的情况下，通过黑烟抓拍、遥感监测等技术手段对在道路上行驶的机动车大气污染物排放状况进行监督抽测，公安机关交通管理部门应当予以配合。
并列分句核对可选行为与义务
-/
def check_fe6e45bc579f_14 : Rule :=
  ⟨⟨"生态环境主管部门", .option, "在不影响正常通行的情况下，通过黑烟抓拍、遥感监测等技术手段对在道路上行驶的机动车大气污染物排放状况进行监督抽测"⟩, ⟨"公安机关交通管理部门", .duty, "予以配合"⟩⟩
theorem rule_fe6e45bc579f_14 (a b : Evidence) :
    review check_fe6e45bc579f_14 a b =
      (interpret check_fe6e45bc579f_14.first.mode .yes, interpret check_fe6e45bc579f_14.second.mode .yes) ↔
      (a.applies check_fe6e45bc579f_14.first = .yes ∧ a.occurrence check_fe6e45bc579f_14.first = .yes) ∧
      (b.applies check_fe6e45bc579f_14.second = .yes ∧ b.occurrence check_fe6e45bc579f_14.second = .yes) :=
  review_iff check_fe6e45bc579f_14 a b
example : tests check_fe6e45bc579f_14 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
