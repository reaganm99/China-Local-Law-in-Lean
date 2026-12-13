import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第二十三条（节选）　人事争议仲裁委员会在处理人事争议时，有权向有关单位查阅与案件有关的档案、资料和其他证明材料，并有权向知情人调查。
同句分段核对权利与权利
-/
def check_5182caef76ce_23 : Rule :=
  ⟨⟨"人事争议仲裁委员会在处理人事争议时，", .right, "向有关单位查阅与案件有关的档案、资料和其他证明材料"⟩, ⟨"并", .right, "向知情人调查"⟩⟩
theorem rule_5182caef76ce_23 (a b : Evidence) :
    review check_5182caef76ce_23 a b =
      (interpret check_5182caef76ce_23.first.mode .yes, interpret check_5182caef76ce_23.second.mode .yes) ↔
      (a.applies check_5182caef76ce_23.first = .yes ∧ a.occurrence check_5182caef76ce_23.first = .yes) ∧
      (b.applies check_5182caef76ce_23.second = .yes ∧ b.occurrence check_5182caef76ce_23.second = .yes) :=
  review_iff check_5182caef76ce_23 a b
example : tests check_5182caef76ce_23 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第二十三条（节选）　确需利用堤顶、坝顶兼作道路的，不得危及水利工程的安全和正常运行，应当符合安全通行要求，并按照有关规定报请批准。
同句分段核对禁止与义务
-/
def check_9d12f80c5e90_23 : Rule :=
  ⟨⟨"确需利用堤顶、坝顶兼作道路的，", .ban, "危及水利工程的安全和正常运行"⟩, ⟨"", .duty, "符合安全通行要求，并按照有关规定报请批准"⟩⟩
theorem rule_9d12f80c5e90_23 (a b : Evidence) :
    review check_9d12f80c5e90_23 a b =
      (interpret check_9d12f80c5e90_23.first.mode .yes, interpret check_9d12f80c5e90_23.second.mode .yes) ↔
      (a.applies check_9d12f80c5e90_23.first = .yes ∧ a.occurrence check_9d12f80c5e90_23.first = .yes) ∧
      (b.applies check_9d12f80c5e90_23.second = .yes ∧ b.occurrence check_9d12f80c5e90_23.second = .yes) :=
  review_iff check_9d12f80c5e90_23 a b
example : tests check_9d12f80c5e90_23 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十条（节选）　捐献人登记后可以变更登记内容或者撤销登记，登记机构应当及时予以变更或者撤销。
同句分段核对可选行为与义务
-/
def check_4c08378a8bc7_20 : Rule :=
  ⟨⟨"捐献人登记后", .option, "变更登记内容或者撤销登记"⟩, ⟨"登记机构", .duty, "及时予以变更或者撤销"⟩⟩
theorem rule_4c08378a8bc7_20 (a b : Evidence) :
    review check_4c08378a8bc7_20 a b =
      (interpret check_4c08378a8bc7_20.first.mode .yes, interpret check_4c08378a8bc7_20.second.mode .yes) ↔
      (a.applies check_4c08378a8bc7_20.first = .yes ∧ a.occurrence check_4c08378a8bc7_20.first = .yes) ∧
      (b.applies check_4c08378a8bc7_20.second = .yes ∧ b.occurrence check_4c08378a8bc7_20.second = .yes) :=
  review_iff check_4c08378a8bc7_20 a b
example : tests check_4c08378a8bc7_20 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
