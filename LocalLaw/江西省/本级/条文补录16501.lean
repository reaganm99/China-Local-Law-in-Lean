import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第四条（节选）　各级人民政府及其兵役机关应当依法做好征兵工作，公安、司法、卫生计生、人力资源和社会保障、民政、财政、农业、教育、交通运输、工商、市场和质量监管、新闻出版广电等有关部门，应当按照各自职责做好征兵工作。
并列分句核对义务与义务
-/
def check_b1f4b07838ae_4 : Rule :=
  ⟨⟨"各级人民政府及其兵役机关", .duty, "依法做好征兵工作，公安、司法、卫生计生、人力资源和社会保障、民政、财政、农业、教育、交通运输、工商、市场和质量监管、新闻出版广电等有关部门"⟩, ⟨"", .duty, "按照各自职责做好征兵工作"⟩⟩
theorem rule_b1f4b07838ae_4 (a b : Evidence) :
    review check_b1f4b07838ae_4 a b =
      (interpret check_b1f4b07838ae_4.first.mode .yes, interpret check_b1f4b07838ae_4.second.mode .yes) ↔
      (a.applies check_b1f4b07838ae_4.first = .yes ∧ a.occurrence check_b1f4b07838ae_4.first = .yes) ∧
      (b.applies check_b1f4b07838ae_4.second = .yes ∧ b.occurrence check_b1f4b07838ae_4.second = .yes) :=
  review_iff check_b1f4b07838ae_4 a b
example : tests check_b1f4b07838ae_4 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第二十一条（节选）　法律援助机构核查申请人的经济困难状况，可以通过在线核查、现场核查、协助核查等方式进行调查核实，公安、民政、人力资源和社会保障、自然资源、住房和城乡建设、卫生健康、教育、医疗保障、市场监督管理、应急管理、政务数据管理、税务等有关单位及社会组织、乡镇人民政府、街道办事处、村（居）民委员会和个人应当予以协助和配合。
并列分句核对可选行为与义务
-/
def check_95320414b178_21 : Rule :=
  ⟨⟨"法律援助机构核查申请人的经济困难状况，", .option, "通过在线核查、现场核查、协助核查等方式进行调查核实"⟩, ⟨"公安、民政、人力资源和社会保障、自然资源、住房和城乡建设、卫生健康、教育、医疗保障、市场监督管理、应急管理、政务数据管理、税务等有关单位及社会组织、乡镇人民政府、街道办事处、村（居）民委员会和个人", .duty, "予以协助和配合"⟩⟩
theorem rule_95320414b178_21 (a b : Evidence) :
    review check_95320414b178_21 a b =
      (interpret check_95320414b178_21.first.mode .yes, interpret check_95320414b178_21.second.mode .yes) ↔
      (a.applies check_95320414b178_21.first = .yes ∧ a.occurrence check_95320414b178_21.first = .yes) ∧
      (b.applies check_95320414b178_21.second = .yes ∧ b.occurrence check_95320414b178_21.second = .yes) :=
  review_iff check_95320414b178_21 a b
example : tests check_95320414b178_21 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
