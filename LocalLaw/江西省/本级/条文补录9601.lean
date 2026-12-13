import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十一条（节选）　传统村落的保护与利用应当注重传统文化的延续性，保护传统村落内承载历史记忆、农耕文明的各类载体，传承传统习俗和传统技艺。
核对同一事项的多项行动记录
-/
def check_ec49ceb88006_21 : Rule :=
  ⟨"传统村落的保护与利用应当", ["注重传统文化的延续性", "保护传统村落内承载历史记忆、农耕文明的各类载体", "传承传统习俗和传统技艺"]⟩
theorem rule_ec49ceb88006_21 (e : Evidence) :
    (review check_ec49ceb88006_21 e = .supported ↔
      check_ec49ceb88006_21.actions ≠ [] ∧ e.scope check_ec49ceb88006_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ec49ceb88006_21.actions, e.action s = .yes) ∧
    (review check_ec49ceb88006_21 e = .gap ↔
      check_ec49ceb88006_21.actions ≠ [] ∧ e.scope check_ec49ceb88006_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ec49ceb88006_21.actions, e.action s = .no) :=
  outcomes check_ec49ceb88006_21 e
example : tests check_ec49ceb88006_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第二十一条（节选）　县级以上人民政府交通运输主管部门应当健全养护工程质量安全监督管理制度，并加强对养护工程的质量安全监督检查。
核对同一事项的多项行动记录
-/
def check_831da815302e_21 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门应当", ["健全养护工程质量安全监督管理制度", "并加强对养护工程的质量安全监督检查"]⟩
theorem rule_831da815302e_21 (e : Evidence) :
    (review check_831da815302e_21 e = .supported ↔
      check_831da815302e_21.actions ≠ [] ∧ e.scope check_831da815302e_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_831da815302e_21.actions, e.action s = .yes) ∧
    (review check_831da815302e_21 e = .gap ↔
      check_831da815302e_21.actions ≠ [] ∧ e.scope check_831da815302e_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_831da815302e_21.actions, e.action s = .no) :=
  outcomes check_831da815302e_21 e
example : tests check_831da815302e_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十条（节选）　对优先保护类农用地，县级以上人民政府农业等有关部门、环境保护主管部门应当采取有效措施，防止各种污染源对农用地环境造成污染。
核对同一事项的多项行动记录
-/
def check_9daca2d18a89_10 : Rule :=
  ⟨"对优先保护类农用地，县级以上人民政府农业等有关部门、环境保护主管部门应当", ["采取有效措施", "防止各种污染源对农用地环境造成污染"]⟩
theorem rule_9daca2d18a89_10 (e : Evidence) :
    (review check_9daca2d18a89_10 e = .supported ↔
      check_9daca2d18a89_10.actions ≠ [] ∧ e.scope check_9daca2d18a89_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9daca2d18a89_10.actions, e.action s = .yes) ∧
    (review check_9daca2d18a89_10 e = .gap ↔
      check_9daca2d18a89_10.actions ≠ [] ∧ e.scope check_9daca2d18a89_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9daca2d18a89_10.actions, e.action s = .no) :=
  outcomes check_9daca2d18a89_10 e
example : tests check_9daca2d18a89_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十六条（节选）　机场、车站广场、码头、停车场、公园、城市广场、街头游园以及专用道路等露天公共场所，应当保持整洁，防止扬尘污染。
核对同一事项的多项行动记录
-/
def check_22c0a992b1de_26 : Rule :=
  ⟨"机场、车站广场、码头、停车场、公园、城市广场、街头游园以及专用道路等露天公共场所，应当", ["保持整洁", "防止扬尘污染"]⟩
theorem rule_22c0a992b1de_26 (e : Evidence) :
    (review check_22c0a992b1de_26 e = .supported ↔
      check_22c0a992b1de_26.actions ≠ [] ∧ e.scope check_22c0a992b1de_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_22c0a992b1de_26.actions, e.action s = .yes) ∧
    (review check_22c0a992b1de_26 e = .gap ↔
      check_22c0a992b1de_26.actions ≠ [] ∧ e.scope check_22c0a992b1de_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_22c0a992b1de_26.actions, e.action s = .no) :=
  outcomes check_22c0a992b1de_26 e
example : tests check_22c0a992b1de_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十二条（节选）　县级以上人民政府应当采取调派、轮换等办法，组织素质高的教师、医务、科技人员和其他人才到民族乡、民族村工作。
核对同一事项的多项行动记录
-/
def check_6cb481994a2c_22 : Rule :=
  ⟨"县级以上人民政府应当", ["采取调派、轮换等办法", "组织素质高的教师、医务、科技人员和其他人才到民族乡、民族村工作"]⟩
theorem rule_6cb481994a2c_22 (e : Evidence) :
    (review check_6cb481994a2c_22 e = .supported ↔
      check_6cb481994a2c_22.actions ≠ [] ∧ e.scope check_6cb481994a2c_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6cb481994a2c_22.actions, e.action s = .yes) ∧
    (review check_6cb481994a2c_22 e = .gap ↔
      check_6cb481994a2c_22.actions ≠ [] ∧ e.scope check_6cb481994a2c_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6cb481994a2c_22.actions, e.action s = .no) :=
  outcomes check_6cb481994a2c_22 e
example : tests check_6cb481994a2c_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第三十一条（节选）　建设单位在施工中应当采取措施，保护施工现场周围环境和森林资源。
核对同一事项的多项行动记录
-/
def check_afc61c98027f_31 : Rule :=
  ⟨"建设单位在施工中应当", ["采取措施", "保护施工现场周围环境和森林资源"]⟩
theorem rule_afc61c98027f_31 (e : Evidence) :
    (review check_afc61c98027f_31 e = .supported ↔
      check_afc61c98027f_31.actions ≠ [] ∧ e.scope check_afc61c98027f_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_afc61c98027f_31.actions, e.action s = .yes) ∧
    (review check_afc61c98027f_31 e = .gap ↔
      check_afc61c98027f_31.actions ≠ [] ∧ e.scope check_afc61c98027f_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_afc61c98027f_31.actions, e.action s = .no) :=
  outcomes check_afc61c98027f_31 e
example : tests check_afc61c98027f_31 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三条（节选）　武夷山国家公园的保护、建设和管理应当践行绿水青山就是金山银山理念，坚持生态保护第一、国家代表性、全民公益性，注重文化和自然遗产的共同保护，遵循政府主导、社会参与、科学规划、分区管理、生态为民、绿色发展的原则。
核对同一事项的多项行动记录
-/
def check_48e7f3ed55fa_3 : Rule :=
  ⟨"武夷山国家公园的保护、建设和管理应当", ["践行绿水青山就是金山银山理念", "坚持生态保护第一、国家代表性、全民公益性", "注重文化和自然遗产的共同保护", "遵循政府主导、社会参与、科学规划、分区管理、生态为民、绿色发展的原则"]⟩
theorem rule_48e7f3ed55fa_3 (e : Evidence) :
    (review check_48e7f3ed55fa_3 e = .supported ↔
      check_48e7f3ed55fa_3.actions ≠ [] ∧ e.scope check_48e7f3ed55fa_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48e7f3ed55fa_3.actions, e.action s = .yes) ∧
    (review check_48e7f3ed55fa_3 e = .gap ↔
      check_48e7f3ed55fa_3.actions ≠ [] ∧ e.scope check_48e7f3ed55fa_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48e7f3ed55fa_3.actions, e.action s = .no) :=
  outcomes check_48e7f3ed55fa_3 e
example : tests check_48e7f3ed55fa_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第四条（节选）　开发、利用、节约、保护水资源，应当全面规划、统筹兼顾、标本兼治、综合利用、注重效益，发挥水资源的多种功能，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_a0bbe7789089_4 : Rule :=
  ⟨"开发、利用、节约、保护水资源，应当", ["全面规划、统筹兼顾、标本兼治、综合利用、注重效益", "发挥水资源的多种功能", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_a0bbe7789089_4 (e : Evidence) :
    (review check_a0bbe7789089_4 e = .supported ↔
      check_a0bbe7789089_4.actions ≠ [] ∧ e.scope check_a0bbe7789089_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a0bbe7789089_4.actions, e.action s = .yes) ∧
    (review check_a0bbe7789089_4 e = .gap ↔
      check_a0bbe7789089_4.actions ≠ [] ∧ e.scope check_a0bbe7789089_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a0bbe7789089_4.actions, e.action s = .no) :=
  outcomes check_a0bbe7789089_4 e
example : tests check_a0bbe7789089_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十三条（节选）　停放电动自行车较多的单位和居住小区，应当设置电动自行车集中停放、充电场所，并设置符合用电安全要求的充电设施，采取防火分隔措施。
核对同一事项的多项行动记录
-/
def check_af7a4912421b_53 : Rule :=
  ⟨"停放电动自行车较多的单位和居住小区，应当", ["设置电动自行车集中停放、充电场所", "并设置符合用电安全要求的充电设施", "采取防火分隔措施"]⟩
theorem rule_af7a4912421b_53 (e : Evidence) :
    (review check_af7a4912421b_53 e = .supported ↔
      check_af7a4912421b_53.actions ≠ [] ∧ e.scope check_af7a4912421b_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af7a4912421b_53.actions, e.action s = .yes) ∧
    (review check_af7a4912421b_53 e = .gap ↔
      check_af7a4912421b_53.actions ≠ [] ∧ e.scope check_af7a4912421b_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af7a4912421b_53.actions, e.action s = .no) :=
  outcomes check_af7a4912421b_53 e
example : tests check_af7a4912421b_53 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第三条（节选）　船舶污染防治应当坚持依法治理、科学治理、源头治理，加强区域协作，推进绿色航运发展。
核对同一事项的多项行动记录
-/
def check_9105903affcf_3 : Rule :=
  ⟨"船舶污染防治应当", ["坚持依法治理、科学治理、源头治理", "加强区域协作", "推进绿色航运发展"]⟩
theorem rule_9105903affcf_3 (e : Evidence) :
    (review check_9105903affcf_3 e = .supported ↔
      check_9105903affcf_3.actions ≠ [] ∧ e.scope check_9105903affcf_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9105903affcf_3.actions, e.action s = .yes) ∧
    (review check_9105903affcf_3 e = .gap ↔
      check_9105903affcf_3.actions ≠ [] ∧ e.scope check_9105903affcf_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9105903affcf_3.actions, e.action s = .no) :=
  outcomes check_9105903affcf_3 e
example : tests check_9105903affcf_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
