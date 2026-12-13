import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三条（节选）　实验区应当坚持创新、协调、绿色、开放、共享的发展理念，构建新兴产业区、高端服务区、宜居生活区和国际旅游岛，建设两岸同胞共同家园，加快形成体制先进、政策开放、文化包容、经济多元、生态优美的现代化、国际化综合实验区。
核对同一事项的多项行动记录
-/
def check_f566009be44a_3 : Rule :=
  ⟨"实验区应当", ["坚持创新、协调、绿色、开放、共享的发展理念", "构建新兴产业区、高端服务区、宜居生活区和国际旅游岛", "建设两岸同胞共同家园", "加快形成体制先进、政策开放、文化包容、经济多元、生态优美的现代化、国际化综合实验区"]⟩
theorem rule_f566009be44a_3 (e : Evidence) :
    (review check_f566009be44a_3 e = .supported ↔
      check_f566009be44a_3.actions ≠ [] ∧ e.scope check_f566009be44a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f566009be44a_3.actions, e.action s = .yes) ∧
    (review check_f566009be44a_3 e = .gap ↔
      check_f566009be44a_3.actions ≠ [] ∧ e.scope check_f566009be44a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f566009be44a_3.actions, e.action s = .no) :=
  outcomes check_f566009be44a_3 e
example : tests check_f566009be44a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第四条（节选）　体育经营活动管理应当坚持扶持、引导、培育和繁荣体育市场的方针，实行行政管理与经营活动相分离。
核对同一事项的多项行动记录
-/
def check_a3a2749317dd_4 : Rule :=
  ⟨"体育经营活动管理应当", ["坚持扶持、引导、培育和繁荣体育市场的方针", "实行行政管理与经营活动相分离"]⟩
theorem rule_a3a2749317dd_4 (e : Evidence) :
    (review check_a3a2749317dd_4 e = .supported ↔
      check_a3a2749317dd_4.actions ≠ [] ∧ e.scope check_a3a2749317dd_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a3a2749317dd_4.actions, e.action s = .yes) ∧
    (review check_a3a2749317dd_4 e = .gap ↔
      check_a3a2749317dd_4.actions ≠ [] ∧ e.scope check_a3a2749317dd_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a3a2749317dd_4.actions, e.action s = .no) :=
  outcomes check_a3a2749317dd_4 e
example : tests check_a3a2749317dd_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十六条（节选）　各级体育总会应当发挥在全民健身中的桥梁纽带作用，加强与其他全民健身组织的联系，指导和服务全民健身组织开展全民健身活动等。
核对同一事项的多项行动记录
-/
def check_5c63d7728e3c_16 : Rule :=
  ⟨"各级体育总会应当", ["发挥在全民健身中的桥梁纽带作用", "加强与其他全民健身组织的联系", "指导和服务全民健身组织开展全民健身活动等"]⟩
theorem rule_5c63d7728e3c_16 (e : Evidence) :
    (review check_5c63d7728e3c_16 e = .supported ↔
      check_5c63d7728e3c_16.actions ≠ [] ∧ e.scope check_5c63d7728e3c_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5c63d7728e3c_16.actions, e.action s = .yes) ∧
    (review check_5c63d7728e3c_16 e = .gap ↔
      check_5c63d7728e3c_16.actions ≠ [] ∧ e.scope check_5c63d7728e3c_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5c63d7728e3c_16.actions, e.action s = .no) :=
  outcomes check_5c63d7728e3c_16 e
example : tests check_5c63d7728e3c_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第四条（节选）　规范性文件备案审查工作应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠。
核对同一事项的多项行动记录
-/
def check_74d45ed4ac3e_4 : Rule :=
  ⟨"规范性文件备案审查工作应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "坚持有件必备、有备必审、有错必纠"]⟩
theorem rule_74d45ed4ac3e_4 (e : Evidence) :
    (review check_74d45ed4ac3e_4 e = .supported ↔
      check_74d45ed4ac3e_4.actions ≠ [] ∧ e.scope check_74d45ed4ac3e_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_74d45ed4ac3e_4.actions, e.action s = .yes) ∧
    (review check_74d45ed4ac3e_4 e = .gap ↔
      check_74d45ed4ac3e_4.actions ≠ [] ∧ e.scope check_74d45ed4ac3e_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_74d45ed4ac3e_4.actions, e.action s = .no) :=
  outcomes check_74d45ed4ac3e_4 e
example : tests check_74d45ed4ac3e_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三条（节选）　固体废物污染环境防治应当坚持减量化、资源化、无害化原则和污染担责原则，加强固体废物源头治理、系统治理和综合治理，鼓励循环利用，促进绿色低碳发展。
核对同一事项的多项行动记录
-/
def check_6ab292aad60d_3 : Rule :=
  ⟨"固体废物污染环境防治应当", ["坚持减量化、资源化、无害化原则和污染担责原则", "加强固体废物源头治理、系统治理和综合治理", "鼓励循环利用", "促进绿色低碳发展"]⟩
theorem rule_6ab292aad60d_3 (e : Evidence) :
    (review check_6ab292aad60d_3 e = .supported ↔
      check_6ab292aad60d_3.actions ≠ [] ∧ e.scope check_6ab292aad60d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6ab292aad60d_3.actions, e.action s = .yes) ∧
    (review check_6ab292aad60d_3 e = .gap ↔
      check_6ab292aad60d_3.actions ≠ [] ∧ e.scope check_6ab292aad60d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6ab292aad60d_3.actions, e.action s = .no) :=
  outcomes check_6ab292aad60d_3 e
example : tests check_6ab292aad60d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第八条（节选）　地方各级人民政府及有关部门、学校、基层群众性自治组织和新闻媒体应当加强土壤污染防治宣传教育和科学普及，增强公众土壤污染防治意识，引导公众依法参与土壤环境保护，推动形成绿色生产生活方式。
核对同一事项的多项行动记录
-/
def check_6460a94dc013_8 : Rule :=
  ⟨"地方各级人民政府及有关部门、学校、基层群众性自治组织和新闻媒体应当", ["加强土壤污染防治宣传教育和科学普及", "增强公众土壤污染防治意识", "引导公众依法参与土壤环境保护", "推动形成绿色生产生活方式"]⟩
theorem rule_6460a94dc013_8 (e : Evidence) :
    (review check_6460a94dc013_8 e = .supported ↔
      check_6460a94dc013_8.actions ≠ [] ∧ e.scope check_6460a94dc013_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6460a94dc013_8.actions, e.action s = .yes) ∧
    (review check_6460a94dc013_8 e = .gap ↔
      check_6460a94dc013_8.actions ≠ [] ∧ e.scope check_6460a94dc013_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6460a94dc013_8.actions, e.action s = .no) :=
  outcomes check_6460a94dc013_8 e
example : tests check_6460a94dc013_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第八条（节选）　妇女应当践行社会主义核心价值观，传承弘扬中华优秀传统文化，尊重社会公德、职业道德和家庭美德，注重家庭家教家风建设，促进和谐家庭、和谐社会建设。
核对同一事项的多项行动记录
-/
def check_6b6067f62677_8 : Rule :=
  ⟨"妇女应当", ["践行社会主义核心价值观", "传承弘扬中华优秀传统文化", "尊重社会公德、职业道德和家庭美德", "注重家庭家教家风建设", "促进和谐家庭、和谐社会建设"]⟩
theorem rule_6b6067f62677_8 (e : Evidence) :
    (review check_6b6067f62677_8 e = .supported ↔
      check_6b6067f62677_8.actions ≠ [] ∧ e.scope check_6b6067f62677_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6b6067f62677_8.actions, e.action s = .yes) ∧
    (review check_6b6067f62677_8 e = .gap ↔
      check_6b6067f62677_8.actions ≠ [] ∧ e.scope check_6b6067f62677_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6b6067f62677_8.actions, e.action s = .no) :=
  outcomes check_6b6067f62677_8 e
example : tests check_6b6067f62677_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二条（节选）　保护未成年人应当坚持最有利于未成年人的原则，依法保障未成年人平等享有生存权、发展权、受保护权、参与权等权利。
核对同一事项的多项行动记录
-/
def check_db4030f7699c_2 : Rule :=
  ⟨"保护未成年人应当", ["坚持最有利于未成年人的原则", "依法保障未成年人平等享有生存权、发展权、受保护权、参与权等权利"]⟩
theorem rule_db4030f7699c_2 (e : Evidence) :
    (review check_db4030f7699c_2 e = .supported ↔
      check_db4030f7699c_2.actions ≠ [] ∧ e.scope check_db4030f7699c_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_db4030f7699c_2.actions, e.action s = .yes) ∧
    (review check_db4030f7699c_2 e = .gap ↔
      check_db4030f7699c_2.actions ≠ [] ∧ e.scope check_db4030f7699c_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_db4030f7699c_2.actions, e.action s = .no) :=
  outcomes check_db4030f7699c_2 e
example : tests check_db4030f7699c_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十五条（节选）　剧本娱乐经营场所使用的剧本脚本应当设置适龄提示，标明适龄范围。
核对同一事项的多项行动记录
-/
def check_db4030f7699c_35 : Rule :=
  ⟨"剧本娱乐经营场所使用的剧本脚本应当", ["设置适龄提示", "标明适龄范围"]⟩
theorem rule_db4030f7699c_35 (e : Evidence) :
    (review check_db4030f7699c_35 e = .supported ↔
      check_db4030f7699c_35.actions ≠ [] ∧ e.scope check_db4030f7699c_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_db4030f7699c_35.actions, e.action s = .yes) ∧
    (review check_db4030f7699c_35 e = .gap ↔
      check_db4030f7699c_35.actions ≠ [] ∧ e.scope check_db4030f7699c_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_db4030f7699c_35.actions, e.action s = .no) :=
  outcomes check_db4030f7699c_35 e
example : tests check_db4030f7699c_35 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十条（节选）　村集体应当依法管理土地、林木以及无形资产、递延资产，确保集体资产的保值增值。
核对同一事项的多项行动记录
-/
def check_a4e5b9f52cc8_20 : Rule :=
  ⟨"村集体应当", ["依法管理土地、林木以及无形资产、递延资产", "确保集体资产的保值增值"]⟩
theorem rule_a4e5b9f52cc8_20 (e : Evidence) :
    (review check_a4e5b9f52cc8_20 e = .supported ↔
      check_a4e5b9f52cc8_20.actions ≠ [] ∧ e.scope check_a4e5b9f52cc8_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a4e5b9f52cc8_20.actions, e.action s = .yes) ∧
    (review check_a4e5b9f52cc8_20 e = .gap ↔
      check_a4e5b9f52cc8_20.actions ≠ [] ∧ e.scope check_a4e5b9f52cc8_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a4e5b9f52cc8_20.actions, e.action s = .no) :=
  outcomes check_a4e5b9f52cc8_20 e
example : tests check_a4e5b9f52cc8_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十五条（节选）　财会人员离职，应当办理交接手续，编制交接清单。
核对同一事项的多项行动记录
-/
def check_a4e5b9f52cc8_25 : Rule :=
  ⟨"财会人员离职，应当", ["办理交接手续", "编制交接清单"]⟩
theorem rule_a4e5b9f52cc8_25 (e : Evidence) :
    (review check_a4e5b9f52cc8_25 e = .supported ↔
      check_a4e5b9f52cc8_25.actions ≠ [] ∧ e.scope check_a4e5b9f52cc8_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a4e5b9f52cc8_25.actions, e.action s = .yes) ∧
    (review check_a4e5b9f52cc8_25 e = .gap ↔
      check_a4e5b9f52cc8_25.actions ≠ [] ∧ e.scope check_a4e5b9f52cc8_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a4e5b9f52cc8_25.actions, e.action s = .no) :=
  outcomes check_a4e5b9f52cc8_25 e
example : tests check_a4e5b9f52cc8_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三条（节选）　保护和利用气候资源，应当遵循自然生态规律，坚持统筹规划、保护优先、合理利用、趋利避害的原则，防止和减轻人类活动对气候以及自然生态的不利影响。
核对同一事项的多项行动记录
-/
def check_2f2ccac6d2cf_3 : Rule :=
  ⟨"保护和利用气候资源，应当", ["遵循自然生态规律", "坚持统筹规划、保护优先、合理利用、趋利避害的原则", "防止和减轻人类活动对气候以及自然生态的不利影响"]⟩
theorem rule_2f2ccac6d2cf_3 (e : Evidence) :
    (review check_2f2ccac6d2cf_3 e = .supported ↔
      check_2f2ccac6d2cf_3.actions ≠ [] ∧ e.scope check_2f2ccac6d2cf_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2f2ccac6d2cf_3.actions, e.action s = .yes) ∧
    (review check_2f2ccac6d2cf_3 e = .gap ↔
      check_2f2ccac6d2cf_3.actions ≠ [] ∧ e.scope check_2f2ccac6d2cf_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2f2ccac6d2cf_3.actions, e.action s = .no) :=
  outcomes check_2f2ccac6d2cf_3 e
example : tests check_2f2ccac6d2cf_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第三条（节选）　法治宣传教育应当坚持践行社会主义核心价值观，坚持普及教育与重点教育、法治宣传与法治实践、法治教育与道德教育相结合的原则，增强法治宣传教育的计划性、针对性和实效性。
核对同一事项的多项行动记录
-/
def check_a256317e1ab8_3 : Rule :=
  ⟨"法治宣传教育应当", ["坚持践行社会主义核心价值观", "坚持普及教育与重点教育、法治宣传与法治实践、法治教育与道德教育相结合的原则", "增强法治宣传教育的计划性、针对性和实效性"]⟩
theorem rule_a256317e1ab8_3 (e : Evidence) :
    (review check_a256317e1ab8_3 e = .supported ↔
      check_a256317e1ab8_3.actions ≠ [] ∧ e.scope check_a256317e1ab8_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a256317e1ab8_3.actions, e.action s = .yes) ∧
    (review check_a256317e1ab8_3 e = .gap ↔
      check_a256317e1ab8_3.actions ≠ [] ∧ e.scope check_a256317e1ab8_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a256317e1ab8_3.actions, e.action s = .no) :=
  outcomes check_a256317e1ab8_3 e
example : tests check_a256317e1ab8_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四十八条（节选）　县级以上地方人民政府有关部门和各类新闻媒体应当积极倡导简约适度、文明健康、绿色低碳的生活方式和消费模式，推行绿色出行。
核对同一事项的多项行动记录
-/
def check_a6d04900bfbf_48 : Rule :=
  ⟨"县级以上地方人民政府有关部门和各类新闻媒体应当", ["积极倡导简约适度、文明健康、绿色低碳的生活方式和消费模式", "推行绿色出行"]⟩
theorem rule_a6d04900bfbf_48 (e : Evidence) :
    (review check_a6d04900bfbf_48 e = .supported ↔
      check_a6d04900bfbf_48.actions ≠ [] ∧ e.scope check_a6d04900bfbf_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a6d04900bfbf_48.actions, e.action s = .yes) ∧
    (review check_a6d04900bfbf_48 e = .gap ↔
      check_a6d04900bfbf_48.actions ≠ [] ∧ e.scope check_a6d04900bfbf_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a6d04900bfbf_48.actions, e.action s = .no) :=
  outcomes check_a6d04900bfbf_48 e
example : tests check_a6d04900bfbf_48 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第三条（节选）　生态环境保护应当坚持中国共产党的领导，贯彻习近平生态文明思想，遵循人与自然和谐共生、山水林田湖草沙是生命共同体的理念，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
核对同一事项的多项行动记录
-/
def check_476cf185ee3b_3 : Rule :=
  ⟨"生态环境保护应当", ["坚持中国共产党的领导", "贯彻习近平生态文明思想", "遵循人与自然和谐共生、山水林田湖草沙是生命共同体的理念", "坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"]⟩
theorem rule_476cf185ee3b_3 (e : Evidence) :
    (review check_476cf185ee3b_3 e = .supported ↔
      check_476cf185ee3b_3.actions ≠ [] ∧ e.scope check_476cf185ee3b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_476cf185ee3b_3.actions, e.action s = .yes) ∧
    (review check_476cf185ee3b_3 e = .gap ↔
      check_476cf185ee3b_3.actions ≠ [] ∧ e.scope check_476cf185ee3b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_476cf185ee3b_3.actions, e.action s = .no) :=
  outcomes check_476cf185ee3b_3 e
example : tests check_476cf185ee3b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十一条（节选）　种子生产经营者应当建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，保证可追溯。
核对同一事项的多项行动记录
-/
def check_8bdf4ba8a836_21 : Rule :=
  ⟨"种子生产经营者应当", ["建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案", "保证可追溯"]⟩
theorem rule_8bdf4ba8a836_21 (e : Evidence) :
    (review check_8bdf4ba8a836_21 e = .supported ↔
      check_8bdf4ba8a836_21.actions ≠ [] ∧ e.scope check_8bdf4ba8a836_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8bdf4ba8a836_21.actions, e.action s = .yes) ∧
    (review check_8bdf4ba8a836_21 e = .gap ↔
      check_8bdf4ba8a836_21.actions ≠ [] ∧ e.scope check_8bdf4ba8a836_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8bdf4ba8a836_21.actions, e.action s = .no) :=
  outcomes check_8bdf4ba8a836_21 e
example : tests check_8bdf4ba8a836_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十二条（节选）　县级以上地方人民政府及其有关部门应当建立科学技术人才信息库，促进科学技术人员正常流动。
核对同一事项的多项行动记录
-/
def check_4463078aba46_32 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门应当", ["建立科学技术人才信息库", "促进科学技术人员正常流动"]⟩
theorem rule_4463078aba46_32 (e : Evidence) :
    (review check_4463078aba46_32 e = .supported ↔
      check_4463078aba46_32.actions ≠ [] ∧ e.scope check_4463078aba46_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4463078aba46_32.actions, e.action s = .yes) ∧
    (review check_4463078aba46_32 e = .gap ↔
      check_4463078aba46_32.actions ≠ [] ∧ e.scope check_4463078aba46_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4463078aba46_32.actions, e.action s = .no) :=
  outcomes check_4463078aba46_32 e
example : tests check_4463078aba46_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第二条（节选）　促进高质量充分就业工作应当坚持中国共产党的领导，实施就业优先战略，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，健全就业公共服务体系，促进就业质的有效提升和量的合理增长。
核对同一事项的多项行动记录
-/
def check_b5b6bf305be7_2 : Rule :=
  ⟨"促进高质量充分就业工作应当", ["坚持中国共产党的领导", "实施就业优先战略", "坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针", "健全就业公共服务体系", "促进就业质的有效提升和量的合理增长"]⟩
theorem rule_b5b6bf305be7_2 (e : Evidence) :
    (review check_b5b6bf305be7_2 e = .supported ↔
      check_b5b6bf305be7_2.actions ≠ [] ∧ e.scope check_b5b6bf305be7_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b5b6bf305be7_2.actions, e.action s = .yes) ∧
    (review check_b5b6bf305be7_2 e = .gap ↔
      check_b5b6bf305be7_2.actions ≠ [] ∧ e.scope check_b5b6bf305be7_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b5b6bf305be7_2.actions, e.action s = .no) :=
  outcomes check_b5b6bf305be7_2 e
example : tests check_b5b6bf305be7_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
