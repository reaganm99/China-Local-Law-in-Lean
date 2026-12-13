import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六条（节选）　地方立法应当深入开展调查研究，广泛听取意见，保障人民通过多种途径参与立法活动。
核对同一事项的多项行动记录
-/
def check_52bf21deac90_6 : Rule :=
  ⟨"地方立法应当", ["深入开展调查研究", "广泛听取意见", "保障人民通过多种途径参与立法活动"]⟩
theorem rule_52bf21deac90_6 (e : Evidence) :
    (review check_52bf21deac90_6 e = .supported ↔
      check_52bf21deac90_6.actions ≠ [] ∧ e.scope check_52bf21deac90_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_52bf21deac90_6.actions, e.action s = .yes) ∧
    (review check_52bf21deac90_6 e = .gap ↔
      check_52bf21deac90_6.actions ≠ [] ∧ e.scope check_52bf21deac90_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_52bf21deac90_6.actions, e.action s = .no) :=
  outcomes check_52bf21deac90_6 e
example : tests check_52bf21deac90_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三条（节选）　常委会会议审议议案、决定问题时，应当坚持党的领导、人民当家作主、依法治国有机统一，坚持实事求是，坚持依法办事，坚持民主集中制原则，坚持集体行使职权。
核对同一事项的多项行动记录
-/
def check_38997af1f283_3 : Rule :=
  ⟨"常委会会议审议议案、决定问题时，应当", ["坚持党的领导、人民当家作主、依法治国有机统一", "坚持实事求是", "坚持依法办事", "坚持民主集中制原则", "坚持集体行使职权"]⟩
theorem rule_38997af1f283_3 (e : Evidence) :
    (review check_38997af1f283_3 e = .supported ↔
      check_38997af1f283_3.actions ≠ [] ∧ e.scope check_38997af1f283_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_38997af1f283_3.actions, e.action s = .yes) ∧
    (review check_38997af1f283_3 e = .gap ↔
      check_38997af1f283_3.actions ≠ [] ∧ e.scope check_38997af1f283_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_38997af1f283_3.actions, e.action s = .no) :=
  outcomes check_38997af1f283_3 e
example : tests check_38997af1f283_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三条（节选）　优化营商环境应当坚持党委领导、政府主责、统筹协调、各方参与，共同营造稳定公平透明可预期的发展环境。
核对同一事项的多项行动记录
-/
def check_fccf89162cd6_3 : Rule :=
  ⟨"优化营商环境应当", ["坚持党委领导、政府主责、统筹协调、各方参与", "共同营造稳定公平透明可预期的发展环境"]⟩
theorem rule_fccf89162cd6_3 (e : Evidence) :
    (review check_fccf89162cd6_3 e = .supported ↔
      check_fccf89162cd6_3.actions ≠ [] ∧ e.scope check_fccf89162cd6_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fccf89162cd6_3.actions, e.action s = .yes) ∧
    (review check_fccf89162cd6_3 e = .gap ↔
      check_fccf89162cd6_3.actions ≠ [] ∧ e.scope check_fccf89162cd6_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fccf89162cd6_3.actions, e.action s = .no) :=
  outcomes check_fccf89162cd6_3 e
example : tests check_fccf89162cd6_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第十二条（节选）　县级以上人民政府及有关部门应当健全完善容缺受理服务机制，依法编制并公布可容缺受理的政务服务事项清单，明确事项名称、主要申请材料和可容缺受理的材料。
核对同一事项的多项行动记录
-/
def check_fccf89162cd6_12 : Rule :=
  ⟨"县级以上人民政府及有关部门应当", ["健全完善容缺受理服务机制", "依法编制并公布可容缺受理的政务服务事项清单", "明确事项名称、主要申请材料和可容缺受理的材料"]⟩
theorem rule_fccf89162cd6_12 (e : Evidence) :
    (review check_fccf89162cd6_12 e = .supported ↔
      check_fccf89162cd6_12.actions ≠ [] ∧ e.scope check_fccf89162cd6_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fccf89162cd6_12.actions, e.action s = .yes) ∧
    (review check_fccf89162cd6_12 e = .gap ↔
      check_fccf89162cd6_12.actions ≠ [] ∧ e.scope check_fccf89162cd6_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fccf89162cd6_12.actions, e.action s = .no) :=
  outcomes check_fccf89162cd6_12 e
example : tests check_fccf89162cd6_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十二条（节选）　公共图书馆应当发挥场地资源齐备、受众广泛等优势，开展版权、专利、商标、地理标志等知识产权信息公共服务，强化社会公众知识产权意识，推动知识产权文化传播。
核对同一事项的多项行动记录
-/
def check_50741d75a530_32 : Rule :=
  ⟨"公共图书馆应当", ["发挥场地资源齐备、受众广泛等优势", "开展版权、专利、商标、地理标志等知识产权信息公共服务", "强化社会公众知识产权意识", "推动知识产权文化传播"]⟩
theorem rule_50741d75a530_32 (e : Evidence) :
    (review check_50741d75a530_32 e = .supported ↔
      check_50741d75a530_32.actions ≠ [] ∧ e.scope check_50741d75a530_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50741d75a530_32.actions, e.action s = .yes) ∧
    (review check_50741d75a530_32 e = .gap ↔
      check_50741d75a530_32.actions ≠ [] ∧ e.scope check_50741d75a530_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50741d75a530_32.actions, e.action s = .no) :=
  outcomes check_50741d75a530_32 e
example : tests check_50741d75a530_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十一条（节选）　二级以上农村公路及中型以上桥梁、隧道建设项目和其他符合招标条件的农村公路建设项目，应当明确项目法人，并依法进行招标。
核对同一事项的多项行动记录
-/
def check_d1ff492bedb4_11 : Rule :=
  ⟨"二级以上农村公路及中型以上桥梁、隧道建设项目和其他符合招标条件的农村公路建设项目，应当", ["明确项目法人", "并依法进行招标"]⟩
theorem rule_d1ff492bedb4_11 (e : Evidence) :
    (review check_d1ff492bedb4_11 e = .supported ↔
      check_d1ff492bedb4_11.actions ≠ [] ∧ e.scope check_d1ff492bedb4_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d1ff492bedb4_11.actions, e.action s = .yes) ∧
    (review check_d1ff492bedb4_11 e = .gap ↔
      check_d1ff492bedb4_11.actions ≠ [] ∧ e.scope check_d1ff492bedb4_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d1ff492bedb4_11.actions, e.action s = .no) :=
  outcomes check_d1ff492bedb4_11 e
example : tests check_d1ff492bedb4_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第四条（节选）　开展备案审查工作应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
核对同一事项的多项行动记录
-/
def check_062169a98956_4 : Rule :=
  ⟨"开展备案审查工作应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "坚持有件必备、有备必审、有错必纠", "保证党中央决策部署贯彻落实", "保障宪法和法律实施", "保护公民、法人和其他组织的合法权益", "维护国家法制统一"]⟩
theorem rule_062169a98956_4 (e : Evidence) :
    (review check_062169a98956_4 e = .supported ↔
      check_062169a98956_4.actions ≠ [] ∧ e.scope check_062169a98956_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_062169a98956_4.actions, e.action s = .yes) ∧
    (review check_062169a98956_4 e = .gap ↔
      check_062169a98956_4.actions ≠ [] ∧ e.scope check_062169a98956_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_062169a98956_4.actions, e.action s = .no) :=
  outcomes check_062169a98956_4 e
example : tests check_062169a98956_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十条（节选）　格式条款提供者拟定格式条款，应当遵循公平原则，合理确定当事人之间的权利和义务。
核对同一事项的多项行动记录
-/
def check_9334f90994ee_10 : Rule :=
  ⟨"格式条款提供者拟定格式条款，应当", ["遵循公平原则", "合理确定当事人之间的权利和义务"]⟩
theorem rule_9334f90994ee_10 (e : Evidence) :
    (review check_9334f90994ee_10 e = .supported ↔
      check_9334f90994ee_10.actions ≠ [] ∧ e.scope check_9334f90994ee_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9334f90994ee_10.actions, e.action s = .yes) ∧
    (review check_9334f90994ee_10 e = .gap ↔
      check_9334f90994ee_10.actions ≠ [] ∧ e.scope check_9334f90994ee_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9334f90994ee_10.actions, e.action s = .no) :=
  outcomes check_9334f90994ee_10 e
example : tests check_9334f90994ee_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五条（节选）　全体公民都应当增强道路交通安全意识，自觉遵守道路交通安全法律、法规。
核对同一事项的多项行动记录
-/
def check_c95c89e21102_5 : Rule :=
  ⟨"全体公民都应当", ["增强道路交通安全意识", "自觉遵守道路交通安全法律、法规"]⟩
theorem rule_c95c89e21102_5 (e : Evidence) :
    (review check_c95c89e21102_5 e = .supported ↔
      check_c95c89e21102_5.actions ≠ [] ∧ e.scope check_c95c89e21102_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c95c89e21102_5.actions, e.action s = .yes) ∧
    (review check_c95c89e21102_5 e = .gap ↔
      check_c95c89e21102_5.actions ≠ [] ∧ e.scope check_c95c89e21102_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c95c89e21102_5.actions, e.action s = .no) :=
  outcomes check_c95c89e21102_5 e
example : tests check_c95c89e21102_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三条（节选）　家庭教育工作应当坚持中国共产党的领导，实行政府推进、学校指导、家庭实施、社会协同的工作机制。
核对同一事项的多项行动记录
-/
def check_ab603a8d45d2_3 : Rule :=
  ⟨"家庭教育工作应当", ["坚持中国共产党的领导", "实行政府推进、学校指导、家庭实施、社会协同的工作机制"]⟩
theorem rule_ab603a8d45d2_3 (e : Evidence) :
    (review check_ab603a8d45d2_3 e = .supported ↔
      check_ab603a8d45d2_3.actions ≠ [] ∧ e.scope check_ab603a8d45d2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ab603a8d45d2_3.actions, e.action s = .yes) ∧
    (review check_ab603a8d45d2_3 e = .gap ↔
      check_ab603a8d45d2_3.actions ≠ [] ∧ e.scope check_ab603a8d45d2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ab603a8d45d2_3.actions, e.action s = .no) :=
  outcomes check_ab603a8d45d2_3 e
example : tests check_ab603a8d45d2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十二条（节选）　新闻媒体应当宣传与工会劳动法律监督相关的法律法规及其实施情况，营造维护职工合法权益、构建和谐劳动关系的良好社会氛围。
核对同一事项的多项行动记录
-/
def check_72726385ed4a_32 : Rule :=
  ⟨"新闻媒体应当", ["宣传与工会劳动法律监督相关的法律法规及其实施情况", "营造维护职工合法权益、构建和谐劳动关系的良好社会氛围"]⟩
theorem rule_72726385ed4a_32 (e : Evidence) :
    (review check_72726385ed4a_32 e = .supported ↔
      check_72726385ed4a_32.actions ≠ [] ∧ e.scope check_72726385ed4a_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_72726385ed4a_32.actions, e.action s = .yes) ∧
    (review check_72726385ed4a_32 e = .gap ↔
      check_72726385ed4a_32.actions ≠ [] ∧ e.scope check_72726385ed4a_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_72726385ed4a_32.actions, e.action s = .no) :=
  outcomes check_72726385ed4a_32 e
example : tests check_72726385ed4a_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第十条（节选）　航道、港口规划应当注重饮用水水源地保护，统筹水上交通安全、防洪、生态环境保护等需求。
核对同一事项的多项行动记录
-/
def check_9e49b8e8a7f1_10 : Rule :=
  ⟨"航道、港口规划应当", ["注重饮用水水源地保护", "统筹水上交通安全、防洪、生态环境保护等需求"]⟩
theorem rule_9e49b8e8a7f1_10 (e : Evidence) :
    (review check_9e49b8e8a7f1_10 e = .supported ↔
      check_9e49b8e8a7f1_10.actions ≠ [] ∧ e.scope check_9e49b8e8a7f1_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9e49b8e8a7f1_10.actions, e.action s = .yes) ∧
    (review check_9e49b8e8a7f1_10 e = .gap ↔
      check_9e49b8e8a7f1_10.actions ≠ [] ∧ e.scope check_9e49b8e8a7f1_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9e49b8e8a7f1_10.actions, e.action s = .no) :=
  outcomes check_9e49b8e8a7f1_10 e
example : tests check_9e49b8e8a7f1_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第三条（节选）　清江流域水生态环境保护应当坚持党的领导，遵循保护优先、预防为主、综合治理、严格监管、公众参与、损害担责的原则。
核对同一事项的多项行动记录
-/
def check_c29499afb362_3 : Rule :=
  ⟨"清江流域水生态环境保护应当", ["坚持党的领导", "遵循保护优先、预防为主、综合治理、严格监管、公众参与、损害担责的原则"]⟩
theorem rule_c29499afb362_3 (e : Evidence) :
    (review check_c29499afb362_3 e = .supported ↔
      check_c29499afb362_3.actions ≠ [] ∧ e.scope check_c29499afb362_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c29499afb362_3.actions, e.action s = .yes) ∧
    (review check_c29499afb362_3 e = .gap ↔
      check_c29499afb362_3.actions ≠ [] ∧ e.scope check_c29499afb362_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c29499afb362_3.actions, e.action s = .no) :=
  outcomes check_c29499afb362_3 e
example : tests check_c29499afb362_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
