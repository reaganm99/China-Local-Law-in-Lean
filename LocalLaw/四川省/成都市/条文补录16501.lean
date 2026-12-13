import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二十条（节选）　城市轨道交通建设单位需要派员进入城市轨道交通沿线建筑物内进行调查、监测、鉴定的，应当事先向业主、实际使用人发出通知并征得同意，业主、实际使用人应当予以配合。
并列分句核对义务与义务
-/
def check_41d7b33bcc53_20 : Rule :=
  ⟨⟨"城市轨道交通建设单位需要派员进入城市轨道交通沿线建筑物内进行调查、监测、鉴定的，", .duty, "事先向业主、实际使用人发出通知并征得同意"⟩, ⟨"业主、实际使用人", .duty, "予以配合"⟩⟩
theorem rule_41d7b33bcc53_20 (a b : Evidence) :
    review check_41d7b33bcc53_20 a b =
      (interpret check_41d7b33bcc53_20.first.mode .yes, interpret check_41d7b33bcc53_20.second.mode .yes) ↔
      (a.applies check_41d7b33bcc53_20.first = .yes ∧ a.occurrence check_41d7b33bcc53_20.first = .yes) ∧
      (b.applies check_41d7b33bcc53_20.second = .yes ∧ b.occurrence check_41d7b33bcc53_20.second = .yes) :=
  review_iff check_41d7b33bcc53_20 a b
example : tests check_41d7b33bcc53_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十四条（节选）　市或者区（市）县人民政府应当按照相关法律法规确定的标准，依法划定河道两侧管理范围和堤防安全保护区，履行分级管理职责，并设置相应的保护标识，划定的河道管理范围和堤防安全保护区，应当由本级人民政府统一备案。
并列分句核对义务与义务
-/
def check_54ccddac04ca_14 : Rule :=
  ⟨⟨"市或者区（市）县人民政府", .duty, "按照相关法律法规确定的标准，依法划定河道两侧管理范围和堤防安全保护区，履行分级管理职责，并设置相应的保护标识，划定的河道管理范围和堤防安全保护区"⟩, ⟨"", .duty, "由本级人民政府统一备案"⟩⟩
theorem rule_54ccddac04ca_14 (a b : Evidence) :
    review check_54ccddac04ca_14 a b =
      (interpret check_54ccddac04ca_14.first.mode .yes, interpret check_54ccddac04ca_14.second.mode .yes) ↔
      (a.applies check_54ccddac04ca_14.first = .yes ∧ a.occurrence check_54ccddac04ca_14.first = .yes) ∧
      (b.applies check_54ccddac04ca_14.second = .yes ∧ b.occurrence check_54ccddac04ca_14.second = .yes) :=
  review_iff check_54ccddac04ca_14 a b
example : tests check_54ccddac04ca_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
