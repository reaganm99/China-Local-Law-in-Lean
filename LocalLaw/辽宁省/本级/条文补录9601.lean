import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四条（节选）　自贸试验区应当建立与国际投资贸易规则相适应的开放型经济新体制，营造法治化、国际化、便利化的营商环境，逐步建成高端产业集聚、投资开放、贸易便利、服务完善、监管高效便捷、法治环境规范的自由贸易园区。
核对同一事项的多项行动记录
-/
def check_717d784f77f3_4 : Rule :=
  ⟨"自贸试验区应当", ["建立与国际投资贸易规则相适应的开放型经济新体制", "营造法治化、国际化、便利化的营商环境", "逐步建成高端产业集聚、投资开放、贸易便利、服务完善、监管高效便捷、法治环境规范的自由贸易园区"]⟩
theorem rule_717d784f77f3_4 (e : Evidence) :
    (review check_717d784f77f3_4 e = .supported ↔
      check_717d784f77f3_4.actions ≠ [] ∧ e.scope check_717d784f77f3_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_717d784f77f3_4.actions, e.action s = .yes) ∧
    (review check_717d784f77f3_4 e = .gap ↔
      check_717d784f77f3_4.actions ≠ [] ∧ e.scope check_717d784f77f3_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_717d784f77f3_4.actions, e.action s = .no) :=
  outcomes check_717d784f77f3_4 e
example : tests check_717d784f77f3_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十八条（节选）　自贸试验区应当建立与国际惯例相衔接的商事登记制度，推行科学、高效、便利的管理模式，实行全程电子化登记，依法实行注册资本认缴登记制。
核对同一事项的多项行动记录
-/
def check_717d784f77f3_18 : Rule :=
  ⟨"自贸试验区应当", ["建立与国际惯例相衔接的商事登记制度", "推行科学、高效、便利的管理模式", "实行全程电子化登记", "依法实行注册资本认缴登记制"]⟩
theorem rule_717d784f77f3_18 (e : Evidence) :
    (review check_717d784f77f3_18 e = .supported ↔
      check_717d784f77f3_18.actions ≠ [] ∧ e.scope check_717d784f77f3_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_717d784f77f3_18.actions, e.action s = .yes) ∧
    (review check_717d784f77f3_18 e = .gap ↔
      check_717d784f77f3_18.actions ≠ [] ∧ e.scope check_717d784f77f3_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_717d784f77f3_18.actions, e.action s = .no) :=
  outcomes check_717d784f77f3_18 e
example : tests check_717d784f77f3_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第四条（节选）　推进企业民主管理制度建设，应当坚持中国共产党的领导，促进劳动关系和谐发展。
核对同一事项的多项行动记录
-/
def check_4b53a8c74d37_4 : Rule :=
  ⟨"推进企业民主管理制度建设，应当", ["坚持中国共产党的领导", "促进劳动关系和谐发展"]⟩
theorem rule_4b53a8c74d37_4 (e : Evidence) :
    (review check_4b53a8c74d37_4 e = .supported ↔
      check_4b53a8c74d37_4.actions ≠ [] ∧ e.scope check_4b53a8c74d37_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b53a8c74d37_4.actions, e.action s = .yes) ∧
    (review check_4b53a8c74d37_4 e = .gap ↔
      check_4b53a8c74d37_4.actions ≠ [] ∧ e.scope check_4b53a8c74d37_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b53a8c74d37_4.actions, e.action s = .no) :=
  outcomes check_4b53a8c74d37_4 e
example : tests check_4b53a8c74d37_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第三条（节选）　养老服务工作应当坚持中国共产党的领导，坚持以人民为中心，坚持政府主导、社会参与、市场运作、家庭尽责，坚持与经济社会发展水平相适应。
核对同一事项的多项行动记录
-/
def check_a83ad8cdf931_3 : Rule :=
  ⟨"养老服务工作应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持政府主导、社会参与、市场运作、家庭尽责", "坚持与经济社会发展水平相适应"]⟩
theorem rule_a83ad8cdf931_3 (e : Evidence) :
    (review check_a83ad8cdf931_3 e = .supported ↔
      check_a83ad8cdf931_3.actions ≠ [] ∧ e.scope check_a83ad8cdf931_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a83ad8cdf931_3.actions, e.action s = .yes) ∧
    (review check_a83ad8cdf931_3 e = .gap ↔
      check_a83ad8cdf931_3.actions ≠ [] ∧ e.scope check_a83ad8cdf931_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a83ad8cdf931_3.actions, e.action s = .no) :=
  outcomes check_a83ad8cdf931_3 e
example : tests check_a83ad8cdf931_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十九条（节选）　省、市、县人民政府及其有关部门、提供公共服务的机构和企业应当坚持传统服务方式与智能化服务创新并行，推广应用符合老年人需求特点的智能信息服务，尊重老年人习惯，保留并完善传统服务方式。
核对同一事项的多项行动记录
-/
def check_a83ad8cdf931_69 : Rule :=
  ⟨"省、市、县人民政府及其有关部门、提供公共服务的机构和企业应当", ["坚持传统服务方式与智能化服务创新并行", "推广应用符合老年人需求特点的智能信息服务", "尊重老年人习惯", "保留并完善传统服务方式"]⟩
theorem rule_a83ad8cdf931_69 (e : Evidence) :
    (review check_a83ad8cdf931_69 e = .supported ↔
      check_a83ad8cdf931_69.actions ≠ [] ∧ e.scope check_a83ad8cdf931_69.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a83ad8cdf931_69.actions, e.action s = .yes) ∧
    (review check_a83ad8cdf931_69 e = .gap ↔
      check_a83ad8cdf931_69.actions ≠ [] ∧ e.scope check_a83ad8cdf931_69.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a83ad8cdf931_69.actions, e.action s = .no) :=
  outcomes check_a83ad8cdf931_69 e
example : tests check_a83ad8cdf931_69 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十二条（节选）　确定输水工程供水价格应当实行听证，充分听取有关方面的意见。
核对同一事项的多项行动记录
-/
def check_f03923fd2e64_12 : Rule :=
  ⟨"确定输水工程供水价格应当", ["实行听证", "充分听取有关方面的意见"]⟩
theorem rule_f03923fd2e64_12 (e : Evidence) :
    (review check_f03923fd2e64_12 e = .supported ↔
      check_f03923fd2e64_12.actions ≠ [] ∧ e.scope check_f03923fd2e64_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f03923fd2e64_12.actions, e.action s = .yes) ∧
    (review check_f03923fd2e64_12 e = .gap ↔
      check_f03923fd2e64_12.actions ≠ [] ∧ e.scope check_f03923fd2e64_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f03923fd2e64_12.actions, e.action s = .no) :=
  outcomes check_f03923fd2e64_12 e
example : tests check_f03923fd2e64_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第四条（节选）　宗教工作应当坚持中国共产党的领导，全面贯彻党的宗教工作基本方针，坚持我国宗教中国化方向，积极引导宗教与社会主义社会相适应，提高宗教界自我管理水平和宗教事务治理法治化水平，积极引导宗教界人士和信教群众培育和践行社会主义核心价值观，弘扬中华优秀传统文化。
核对同一事项的多项行动记录
-/
def check_882c7199b59d_4 : Rule :=
  ⟨"宗教工作应当", ["坚持中国共产党的领导", "全面贯彻党的宗教工作基本方针", "坚持我国宗教中国化方向", "积极引导宗教与社会主义社会相适应", "提高宗教界自我管理水平和宗教事务治理法治化水平", "积极引导宗教界人士和信教群众培育和践行社会主义核心价值观", "弘扬中华优秀传统文化"]⟩
theorem rule_882c7199b59d_4 (e : Evidence) :
    (review check_882c7199b59d_4 e = .supported ↔
      check_882c7199b59d_4.actions ≠ [] ∧ e.scope check_882c7199b59d_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_882c7199b59d_4.actions, e.action s = .yes) ∧
    (review check_882c7199b59d_4 e = .gap ↔
      check_882c7199b59d_4.actions ≠ [] ∧ e.scope check_882c7199b59d_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_882c7199b59d_4.actions, e.action s = .no) :=
  outcomes check_882c7199b59d_4 e
example : tests check_882c7199b59d_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十七条（节选）　研究开发机构应当积极进行科学技术体制改革，建立适应社会主义市场经济需要、符合科学技术自身发展规律、科技与经济紧密结合的新体制。
核对同一事项的多项行动记录
-/
def check_6624395082bc_27 : Rule :=
  ⟨"研究开发机构应当", ["积极进行科学技术体制改革", "建立适应社会主义市场经济需要、符合科学技术自身发展规律、科技与经济紧密结合的新体制"]⟩
theorem rule_6624395082bc_27 (e : Evidence) :
    (review check_6624395082bc_27 e = .supported ↔
      check_6624395082bc_27.actions ≠ [] ∧ e.scope check_6624395082bc_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6624395082bc_27.actions, e.action s = .yes) ∧
    (review check_6624395082bc_27 e = .gap ↔
      check_6624395082bc_27.actions ≠ [] ∧ e.scope check_6624395082bc_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6624395082bc_27.actions, e.action s = .no) :=
  outcomes check_6624395082bc_27 e
example : tests check_6624395082bc_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第二十条（节选）　因经营性活动需要提供水文专项咨询服务的，当事人双方应当签订有偿服务合同，明确双方的权利和义务。
核对同一事项的多项行动记录
-/
def check_5448d1d67fce_20 : Rule :=
  ⟨"因经营性活动需要提供水文专项咨询服务的，当事人双方应当", ["签订有偿服务合同", "明确双方的权利和义务"]⟩
theorem rule_5448d1d67fce_20 (e : Evidence) :
    (review check_5448d1d67fce_20 e = .supported ↔
      check_5448d1d67fce_20.actions ≠ [] ∧ e.scope check_5448d1d67fce_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5448d1d67fce_20.actions, e.action s = .yes) ∧
    (review check_5448d1d67fce_20 e = .gap ↔
      check_5448d1d67fce_20.actions ≠ [] ∧ e.scope check_5448d1d67fce_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5448d1d67fce_20.actions, e.action s = .no) :=
  outcomes check_5448d1d67fce_20 e
example : tests check_5448d1d67fce_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三十九条（节选）　饮用水水源汇水区内的矿山企业应当规范尾矿库建设和管理，防止对饮用水水体造成污染。
核对同一事项的多项行动记录
-/
def check_759fe2726129_39 : Rule :=
  ⟨"饮用水水源汇水区内的矿山企业应当", ["规范尾矿库建设和管理", "防止对饮用水水体造成污染"]⟩
theorem rule_759fe2726129_39 (e : Evidence) :
    (review check_759fe2726129_39 e = .supported ↔
      check_759fe2726129_39.actions ≠ [] ∧ e.scope check_759fe2726129_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_759fe2726129_39.actions, e.action s = .yes) ∧
    (review check_759fe2726129_39 e = .gap ↔
      check_759fe2726129_39.actions ≠ [] ∧ e.scope check_759fe2726129_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_759fe2726129_39.actions, e.action s = .no) :=
  outcomes check_759fe2726129_39 e
example : tests check_759fe2726129_39 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十八条（节选）　国家机关、事业单位、国有企业、公办高等院校等所属建筑物，以及公路、铁路、桥梁、机场、车站、地铁、旅游景点、公园、绿地等公共设施，其产权人、管理人和使用人应当支持通信基站、通信机房及配套电信设施的新建、改建、扩建和维护等工作，并提供通行便利。
核对同一事项的多项行动记录
-/
def check_d7c453eee350_28 : Rule :=
  ⟨"国家机关、事业单位、国有企业、公办高等院校等所属建筑物，以及公路、铁路、桥梁、机场、车站、地铁、旅游景点、公园、绿地等公共设施，其产权人、管理人和使用人应当", ["支持通信基站、通信机房及配套电信设施的新建、改建、扩建和维护等工作", "并提供通行便利"]⟩
theorem rule_d7c453eee350_28 (e : Evidence) :
    (review check_d7c453eee350_28 e = .supported ↔
      check_d7c453eee350_28.actions ≠ [] ∧ e.scope check_d7c453eee350_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d7c453eee350_28.actions, e.action s = .yes) ∧
    (review check_d7c453eee350_28 e = .gap ↔
      check_d7c453eee350_28.actions ≠ [] ∧ e.scope check_d7c453eee350_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d7c453eee350_28.actions, e.action s = .no) :=
  outcomes check_d7c453eee350_28 e
example : tests check_d7c453eee350_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
