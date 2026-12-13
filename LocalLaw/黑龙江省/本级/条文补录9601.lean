import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第三条（节选）　全面实施乡村振兴战略，应当坚持中国共产党的领导，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进。
核对同一事项的多项行动记录
-/
def check_2774f6746c99_3 : Rule :=
  ⟨"全面实施乡村振兴战略，应当", ["坚持中国共产党的领导", "坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持因地制宜、规划先行、循序渐进"]⟩
theorem rule_2774f6746c99_3 (e : Evidence) :
    (review check_2774f6746c99_3 e = .supported ↔
      check_2774f6746c99_3.actions ≠ [] ∧ e.scope check_2774f6746c99_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2774f6746c99_3.actions, e.action s = .yes) ∧
    (review check_2774f6746c99_3 e = .gap ↔
      check_2774f6746c99_3.actions ≠ [] ∧ e.scope check_2774f6746c99_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2774f6746c99_3.actions, e.action s = .no) :=
  outcomes check_2774f6746c99_3 e
example : tests check_2774f6746c99_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动本行政区域高质量发展，保障以中国式现代化全面推进中华民族伟大复兴。
核对同一事项的多项行动记录
-/
def check_56ec4f7d4708_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动本行政区域高质量发展", "保障以中国式现代化全面推进中华民族伟大复兴"]⟩
theorem rule_56ec4f7d4708_4 (e : Evidence) :
    (review check_56ec4f7d4708_4 e = .supported ↔
      check_56ec4f7d4708_4.actions ≠ [] ∧ e.scope check_56ec4f7d4708_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_56ec4f7d4708_4.actions, e.action s = .yes) ∧
    (review check_56ec4f7d4708_4 e = .gap ↔
      check_56ec4f7d4708_4.actions ≠ [] ∧ e.scope check_56ec4f7d4708_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_56ec4f7d4708_4.actions, e.action s = .no) :=
  outcomes check_56ec4f7d4708_4 e
example : tests check_56ec4f7d4708_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第十条（节选）　城镇应当发挥社区居民委员会等组织的作用，组织多种形式的社区体育活动。
核对同一事项的多项行动记录
-/
def check_bb38994544c2_10 : Rule :=
  ⟨"城镇应当", ["发挥社区居民委员会等组织的作用", "组织多种形式的社区体育活动"]⟩
theorem rule_bb38994544c2_10 (e : Evidence) :
    (review check_bb38994544c2_10 e = .supported ↔
      check_bb38994544c2_10.actions ≠ [] ∧ e.scope check_bb38994544c2_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bb38994544c2_10.actions, e.action s = .yes) ∧
    (review check_bb38994544c2_10 e = .gap ↔
      check_bb38994544c2_10.actions ≠ [] ∧ e.scope check_bb38994544c2_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bb38994544c2_10.actions, e.action s = .no) :=
  outcomes check_bb38994544c2_10 e
example : tests check_bb38994544c2_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第七条（节选）　农田水利建设应当坚持规划先行、政府主导、资源整合、民办公助、社会参与的原则，建立农田水利建设发展的长效机制。
核对同一事项的多项行动记录
-/
def check_342de8a767b8_7 : Rule :=
  ⟨"农田水利建设应当", ["坚持规划先行、政府主导、资源整合、民办公助、社会参与的原则", "建立农田水利建设发展的长效机制"]⟩
theorem rule_342de8a767b8_7 (e : Evidence) :
    (review check_342de8a767b8_7 e = .supported ↔
      check_342de8a767b8_7.actions ≠ [] ∧ e.scope check_342de8a767b8_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_342de8a767b8_7.actions, e.action s = .yes) ∧
    (review check_342de8a767b8_7 e = .gap ↔
      check_342de8a767b8_7.actions ≠ [] ∧ e.scope check_342de8a767b8_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_342de8a767b8_7.actions, e.action s = .no) :=
  outcomes check_342de8a767b8_7 e
example : tests check_342de8a767b8_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第三条（节选）　人大常委会讨论决定重大事项应当坚持党的领导，坚持围绕中心、服务大局，坚持从本地实际出发、实事求是，坚持民主集中制，坚持依法行使职权。
核对同一事项的多项行动记录
-/
def check_bfd7338bf585_3 : Rule :=
  ⟨"人大常委会讨论决定重大事项应当", ["坚持党的领导", "坚持围绕中心、服务大局", "坚持从本地实际出发、实事求是", "坚持民主集中制", "坚持依法行使职权"]⟩
theorem rule_bfd7338bf585_3 (e : Evidence) :
    (review check_bfd7338bf585_3 e = .supported ↔
      check_bfd7338bf585_3.actions ≠ [] ∧ e.scope check_bfd7338bf585_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bfd7338bf585_3.actions, e.action s = .yes) ∧
    (review check_bfd7338bf585_3 e = .gap ↔
      check_bfd7338bf585_3.actions ≠ [] ∧ e.scope check_bfd7338bf585_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bfd7338bf585_3.actions, e.action s = .no) :=
  outcomes check_bfd7338bf585_3 e
example : tests check_bfd7338bf585_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十四条（节选）　新区管委会应当加快建设科技、金融、贸易、国际人才交流等综合服务平台，提升对外综合服务能力。
核对同一事项的多项行动记录
-/
def check_f25e31399f35_24 : Rule :=
  ⟨"新区管委会应当", ["加快建设科技、金融、贸易、国际人才交流等综合服务平台", "提升对外综合服务能力"]⟩
theorem rule_f25e31399f35_24 (e : Evidence) :
    (review check_f25e31399f35_24 e = .supported ↔
      check_f25e31399f35_24.actions ≠ [] ∧ e.scope check_f25e31399f35_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f25e31399f35_24.actions, e.action s = .yes) ∧
    (review check_f25e31399f35_24 e = .gap ↔
      check_f25e31399f35_24.actions ≠ [] ∧ e.scope check_f25e31399f35_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f25e31399f35_24.actions, e.action s = .no) :=
  outcomes check_f25e31399f35_24 e
example : tests check_f25e31399f35_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第三条（节选）　哲学社会科学普及应当坚持以习近平新时代中国特色社会主义思想为指导，坚持社会主义核心价值体系，巩固马克思主义在意识形态领域的指导地位，巩固全党全国各族人民团结奋斗的共同思想基础。
核对同一事项的多项行动记录
-/
def check_0f36afe8b8b3_3 : Rule :=
  ⟨"哲学社会科学普及应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "坚持社会主义核心价值体系", "巩固马克思主义在意识形态领域的指导地位", "巩固全党全国各族人民团结奋斗的共同思想基础"]⟩
theorem rule_0f36afe8b8b3_3 (e : Evidence) :
    (review check_0f36afe8b8b3_3 e = .supported ↔
      check_0f36afe8b8b3_3.actions ≠ [] ∧ e.scope check_0f36afe8b8b3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0f36afe8b8b3_3.actions, e.action s = .yes) ∧
    (review check_0f36afe8b8b3_3 e = .gap ↔
      check_0f36afe8b8b3_3.actions ≠ [] ∧ e.scope check_0f36afe8b8b3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0f36afe8b8b3_3.actions, e.action s = .no) :=
  outcomes check_0f36afe8b8b3_3 e
example : tests check_0f36afe8b8b3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第四条（节选）　哲学社会科学普及应当坚持中国共产党的全面领导，坚持政府主导、社会支持、公众参与、资源共享、服务大众和法治保障的原则。
核对同一事项的多项行动记录
-/
def check_0f36afe8b8b3_4 : Rule :=
  ⟨"哲学社会科学普及应当", ["坚持中国共产党的全面领导", "坚持政府主导、社会支持、公众参与、资源共享、服务大众和法治保障的原则"]⟩
theorem rule_0f36afe8b8b3_4 (e : Evidence) :
    (review check_0f36afe8b8b3_4 e = .supported ↔
      check_0f36afe8b8b3_4.actions ≠ [] ∧ e.scope check_0f36afe8b8b3_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0f36afe8b8b3_4.actions, e.action s = .yes) ∧
    (review check_0f36afe8b8b3_4 e = .gap ↔
      check_0f36afe8b8b3_4.actions ≠ [] ∧ e.scope check_0f36afe8b8b3_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0f36afe8b8b3_4.actions, e.action s = .no) :=
  outcomes check_0f36afe8b8b3_4 e
example : tests check_0f36afe8b8b3_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三条（节选）　宗教工作必须坚持中国共产党的领导，坚持党的宗教工作基本方针，坚持我国宗教中国化方向。
核对同一事项的多项行动记录
-/
def check_38e54e2cbd06_3 : Rule :=
  ⟨"宗教工作必须", ["坚持中国共产党的领导", "坚持党的宗教工作基本方针", "坚持我国宗教中国化方向"]⟩
theorem rule_38e54e2cbd06_3 (e : Evidence) :
    (review check_38e54e2cbd06_3 e = .supported ↔
      check_38e54e2cbd06_3.actions ≠ [] ∧ e.scope check_38e54e2cbd06_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_38e54e2cbd06_3.actions, e.action s = .yes) ∧
    (review check_38e54e2cbd06_3 e = .gap ↔
      check_38e54e2cbd06_3.actions ≠ [] ∧ e.scope check_38e54e2cbd06_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_38e54e2cbd06_3.actions, e.action s = .no) :=
  outcomes check_38e54e2cbd06_3 e
example : tests check_38e54e2cbd06_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第八条（节选）　社会信用工作应当发挥行业协会、商会以及其他社会组织的作用，鼓励、引导社会各方参与社会信用的宣传教育、示范带动和管理服务。
核对同一事项的多项行动记录
-/
def check_2d20dc786b57_8 : Rule :=
  ⟨"社会信用工作应当", ["发挥行业协会、商会以及其他社会组织的作用", "鼓励、引导社会各方参与社会信用的宣传教育、示范带动和管理服务"]⟩
theorem rule_2d20dc786b57_8 (e : Evidence) :
    (review check_2d20dc786b57_8 e = .supported ↔
      check_2d20dc786b57_8.actions ≠ [] ∧ e.scope check_2d20dc786b57_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2d20dc786b57_8.actions, e.action s = .yes) ∧
    (review check_2d20dc786b57_8 e = .gap ↔
      check_2d20dc786b57_8.actions ≠ [] ∧ e.scope check_2d20dc786b57_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2d20dc786b57_8.actions, e.action s = .no) :=
  outcomes check_2d20dc786b57_8 e
example : tests check_2d20dc786b57_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第十条（节选）　组织编制工业园区、经济技术开发区、高新技术产业开发区、生态园区等园区规划，农业灌溉、电力、石油石化、钢铁、煤炭、造纸、化工等高耗水行业专项规划以及城市新区类规划，规划编制单位应当同时进行水资源论证，保证规划的布局和规模与当地水资源条件相适应。
核对同一事项的多项行动记录
-/
def check_98188cfec13d_10 : Rule :=
  ⟨"组织编制工业园区、经济技术开发区、高新技术产业开发区、生态园区等园区规划，农业灌溉、电力、石油石化、钢铁、煤炭、造纸、化工等高耗水行业专项规划以及城市新区类规划，规划编制单位应当", ["同时进行水资源论证", "保证规划的布局和规模与当地水资源条件相适应"]⟩
theorem rule_98188cfec13d_10 (e : Evidence) :
    (review check_98188cfec13d_10 e = .supported ↔
      check_98188cfec13d_10.actions ≠ [] ∧ e.scope check_98188cfec13d_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_98188cfec13d_10.actions, e.action s = .yes) ∧
    (review check_98188cfec13d_10 e = .gap ↔
      check_98188cfec13d_10.actions ≠ [] ∧ e.scope check_98188cfec13d_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_98188cfec13d_10.actions, e.action s = .no) :=
  outcomes check_98188cfec13d_10 e
example : tests check_98188cfec13d_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十八条（节选）　省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当加快陆路通道、河海航道、能源管道等基础设施建设，统筹沿边铁路、沿边公路、边境机场等基础设施规划布局，加强边境地区现代交通综合体系建设，推进边境城镇内、城镇间交通路网优化升级，完善内联外畅的现代化运输网络，提升沿边城市、县城、小城镇产业承载能力和人口聚集能力。
核对同一事项的多项行动记录
-/
def check_745591c921d2_28 : Rule :=
  ⟨"省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当", ["加快陆路通道、河海航道、能源管道等基础设施建设", "统筹沿边铁路、沿边公路、边境机场等基础设施规划布局", "加强边境地区现代交通综合体系建设", "推进边境城镇内、城镇间交通路网优化升级", "完善内联外畅的现代化运输网络", "提升沿边城市、县城、小城镇产业承载能力和人口聚集能力"]⟩
theorem rule_745591c921d2_28 (e : Evidence) :
    (review check_745591c921d2_28 e = .supported ↔
      check_745591c921d2_28.actions ≠ [] ∧ e.scope check_745591c921d2_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_745591c921d2_28.actions, e.action s = .yes) ∧
    (review check_745591c921d2_28 e = .gap ↔
      check_745591c921d2_28.actions ≠ [] ∧ e.scope check_745591c921d2_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_745591c921d2_28.actions, e.action s = .no) :=
  outcomes check_745591c921d2_28 e
example : tests check_745591c921d2_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十四条（节选）　行政机关与司法机关之间应当加强协调配合，建立健全案件移送制度，加强证据材料移交、接收衔接，完善案件处理信息通报机制。
核对同一事项的多项行动记录
-/
def check_66727f392d76_64 : Rule :=
  ⟨"行政机关与司法机关之间应当", ["加强协调配合", "建立健全案件移送制度", "加强证据材料移交、接收衔接", "完善案件处理信息通报机制"]⟩
theorem rule_66727f392d76_64 (e : Evidence) :
    (review check_66727f392d76_64 e = .supported ↔
      check_66727f392d76_64.actions ≠ [] ∧ e.scope check_66727f392d76_64.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_66727f392d76_64.actions, e.action s = .yes) ∧
    (review check_66727f392d76_64 e = .gap ↔
      check_66727f392d76_64.actions ≠ [] ∧ e.scope check_66727f392d76_64.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_66727f392d76_64.actions, e.action s = .no) :=
  outcomes check_66727f392d76_64 e
example : tests check_66727f392d76_64 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
