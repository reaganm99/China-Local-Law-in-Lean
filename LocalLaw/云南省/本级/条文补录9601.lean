import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第四条（节选）　全面实施乡村振兴战略，应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，坚持农业农村优先发展，坚持农民主体地位、保障农民民主权利和其他合法权益，坚持人与自然和谐共生，坚持改革创新、因地制宜、规划先行、循序渐进的原则。
核对同一事项的多项行动记录
-/
def check_c42008274b45_4 : Rule :=
  ⟨"全面实施乡村振兴战略，应当", ["坚持中国共产党的领导", "贯彻创新、协调、绿色、开放、共享的新发展理念", "坚持农业农村优先发展", "坚持农民主体地位、保障农民民主权利和其他合法权益", "坚持人与自然和谐共生", "坚持改革创新、因地制宜、规划先行、循序渐进的原则"]⟩
theorem rule_c42008274b45_4 (e : Evidence) :
    (review check_c42008274b45_4 e = .supported ↔
      check_c42008274b45_4.actions ≠ [] ∧ e.scope check_c42008274b45_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c42008274b45_4.actions, e.action s = .yes) ∧
    (review check_c42008274b45_4 e = .gap ↔
      check_c42008274b45_4.actions ≠ [] ∧ e.scope check_c42008274b45_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c42008274b45_4.actions, e.action s = .no) :=
  outcomes check_c42008274b45_4 e
example : tests check_c42008274b45_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第三条（节选）　培育和发展人才市场应当遵守法律、法规，执行国家有关政策，遵循公开、平等、竞争、择优的原则。
核对同一事项的多项行动记录
-/
def check_0f5246af47fb_3 : Rule :=
  ⟨"培育和发展人才市场应当", ["遵守法律、法规", "执行国家有关政策", "遵循公开、平等、竞争、择优的原则"]⟩
theorem rule_0f5246af47fb_3 (e : Evidence) :
    (review check_0f5246af47fb_3 e = .supported ↔
      check_0f5246af47fb_3.actions ≠ [] ∧ e.scope check_0f5246af47fb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0f5246af47fb_3.actions, e.action s = .yes) ∧
    (review check_0f5246af47fb_3 e = .gap ↔
      check_0f5246af47fb_3.actions ≠ [] ∧ e.scope check_0f5246af47fb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0f5246af47fb_3.actions, e.action s = .no) :=
  outcomes check_0f5246af47fb_3 e
example : tests check_0f5246af47fb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第十九条（节选）　人才评价应当坚持以业绩为核心，建立以品德、知识、能力等要素构成的各类人才评价标准。
核对同一事项的多项行动记录
-/
def check_f96a3e24ac96_19 : Rule :=
  ⟨"人才评价应当", ["坚持以业绩为核心", "建立以品德、知识、能力等要素构成的各类人才评价标准"]⟩
theorem rule_f96a3e24ac96_19 (e : Evidence) :
    (review check_f96a3e24ac96_19 e = .supported ↔
      check_f96a3e24ac96_19.actions ≠ [] ∧ e.scope check_f96a3e24ac96_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f96a3e24ac96_19.actions, e.action s = .yes) ∧
    (review check_f96a3e24ac96_19 e = .gap ↔
      check_f96a3e24ac96_19.actions ≠ [] ∧ e.scope check_f96a3e24ac96_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f96a3e24ac96_19.actions, e.action s = .no) :=
  outcomes check_f96a3e24ac96_19 e
example : tests check_f96a3e24ac96_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门对关联性强、办事需求量大、市场主体获得感强的跨部门、跨层级政务服务事项，应当优化业务流程、推行并联审批、打通业务系统、强化数据共享，实施集成化办理。
核对同一事项的多项行动记录
-/
def check_dbcf27b4b922_22 : Rule :=
  ⟨"县级以上人民政府及其有关部门对关联性强、办事需求量大、市场主体获得感强的跨部门、跨层级政务服务事项，应当", ["优化业务流程、推行并联审批、打通业务系统、强化数据共享", "实施集成化办理"]⟩
theorem rule_dbcf27b4b922_22 (e : Evidence) :
    (review check_dbcf27b4b922_22 e = .supported ↔
      check_dbcf27b4b922_22.actions ≠ [] ∧ e.scope check_dbcf27b4b922_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dbcf27b4b922_22.actions, e.action s = .yes) ∧
    (review check_dbcf27b4b922_22 e = .gap ↔
      check_dbcf27b4b922_22.actions ≠ [] ∧ e.scope check_dbcf27b4b922_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dbcf27b4b922_22.actions, e.action s = .no) :=
  outcomes check_dbcf27b4b922_22 e
example : tests check_dbcf27b4b922_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十条（节选）　县级以上人民政府应当加强在农村公路上行驶的超限车辆的治理，组织有关部门做好相关工作。
核对同一事项的多项行动记录
-/
def check_d68e3d3cfcfe_40 : Rule :=
  ⟨"县级以上人民政府应当", ["加强在农村公路上行驶的超限车辆的治理", "组织有关部门做好相关工作"]⟩
theorem rule_d68e3d3cfcfe_40 (e : Evidence) :
    (review check_d68e3d3cfcfe_40 e = .supported ↔
      check_d68e3d3cfcfe_40.actions ≠ [] ∧ e.scope check_d68e3d3cfcfe_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d68e3d3cfcfe_40.actions, e.action s = .yes) ∧
    (review check_d68e3d3cfcfe_40 e = .gap ↔
      check_d68e3d3cfcfe_40.actions ≠ [] ∧ e.scope check_d68e3d3cfcfe_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d68e3d3cfcfe_40.actions, e.action s = .no) :=
  outcomes check_d68e3d3cfcfe_40 e
example : tests check_d68e3d3cfcfe_40 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第三条（节选）　生态文明建设应当坚持党的领导，贯彻落实创新、协调、绿色、开放、共享的发展理念，尊重自然、顺应自然、保护自然，坚持生态惠民、生态利民、生态为民，坚持节约优先、保护优先、自然恢复为主的方针，遵循科学规划、区域统筹、分类指导、整体推进、社会参与、共建共享的原则。
核对同一事项的多项行动记录
-/
def check_289c28b8adbc_3 : Rule :=
  ⟨"生态文明建设应当", ["坚持党的领导", "贯彻落实创新、协调、绿色、开放、共享的发展理念", "尊重自然、顺应自然、保护自然", "坚持生态惠民、生态利民、生态为民", "坚持节约优先、保护优先、自然恢复为主的方针", "遵循科学规划、区域统筹、分类指导、整体推进、社会参与、共建共享的原则"]⟩
theorem rule_289c28b8adbc_3 (e : Evidence) :
    (review check_289c28b8adbc_3 e = .supported ↔
      check_289c28b8adbc_3.actions ≠ [] ∧ e.scope check_289c28b8adbc_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_289c28b8adbc_3.actions, e.action s = .yes) ∧
    (review check_289c28b8adbc_3 e = .gap ↔
      check_289c28b8adbc_3.actions ≠ [] ∧ e.scope check_289c28b8adbc_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_289c28b8adbc_3.actions, e.action s = .no) :=
  outcomes check_289c28b8adbc_3 e
example : tests check_289c28b8adbc_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第三条（节选）　人大街道工委应当坚持中国共产党的领导，坚持以人民为中心，践行全过程人民民主，依法开展工作。
核对同一事项的多项行动记录
-/
def check_e59ace26e153_3 : Rule :=
  ⟨"人大街道工委应当", ["坚持中国共产党的领导", "坚持以人民为中心", "践行全过程人民民主", "依法开展工作"]⟩
theorem rule_e59ace26e153_3 (e : Evidence) :
    (review check_e59ace26e153_3 e = .supported ↔
      check_e59ace26e153_3.actions ≠ [] ∧ e.scope check_e59ace26e153_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e59ace26e153_3.actions, e.action s = .yes) ∧
    (review check_e59ace26e153_3 e = .gap ↔
      check_e59ace26e153_3.actions ≠ [] ∧ e.scope check_e59ace26e153_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e59ace26e153_3.actions, e.action s = .no) :=
  outcomes check_e59ace26e153_3 e
example : tests check_e59ace26e153_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十八条（节选）　农村集体经济组织依法收回集体土地使用权的，应当制定收回集体土地使用权方案，报经原批准用地的人民政府批准后实施。
核对同一事项的多项行动记录
-/
def check_05f6355fd45e_58 : Rule :=
  ⟨"农村集体经济组织依法收回集体土地使用权的，应当", ["制定收回集体土地使用权方案", "报经原批准用地的人民政府批准后实施"]⟩
theorem rule_05f6355fd45e_58 (e : Evidence) :
    (review check_05f6355fd45e_58 e = .supported ↔
      check_05f6355fd45e_58.actions ≠ [] ∧ e.scope check_05f6355fd45e_58.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_05f6355fd45e_58.actions, e.action s = .yes) ∧
    (review check_05f6355fd45e_58 e = .gap ↔
      check_05f6355fd45e_58.actions ≠ [] ∧ e.scope check_05f6355fd45e_58.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_05f6355fd45e_58.actions, e.action s = .no) :=
  outcomes check_05f6355fd45e_58 e
example : tests check_05f6355fd45e_58 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十一条（节选）　各级人民政府及其有关部门、学校、基层群众性自治组织和新闻媒体应当加强土壤污染防治宣传教育和科学普及，增强全社会土壤污染防治意识，引导公众依法参与土壤环境保护，营造保护生态环境的良好社会氛围，推动形成绿色发展方式和生活方式。
核对同一事项的多项行动记录
-/
def check_ab2f3d2a2ddd_11 : Rule :=
  ⟨"各级人民政府及其有关部门、学校、基层群众性自治组织和新闻媒体应当", ["加强土壤污染防治宣传教育和科学普及", "增强全社会土壤污染防治意识", "引导公众依法参与土壤环境保护", "营造保护生态环境的良好社会氛围", "推动形成绿色发展方式和生活方式"]⟩
theorem rule_ab2f3d2a2ddd_11 (e : Evidence) :
    (review check_ab2f3d2a2ddd_11 e = .supported ↔
      check_ab2f3d2a2ddd_11.actions ≠ [] ∧ e.scope check_ab2f3d2a2ddd_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ab2f3d2a2ddd_11.actions, e.action s = .yes) ∧
    (review check_ab2f3d2a2ddd_11 e = .gap ↔
      check_ab2f3d2a2ddd_11.actions ≠ [] ∧ e.scope check_ab2f3d2a2ddd_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ab2f3d2a2ddd_11.actions, e.action s = .no) :=
  outcomes check_ab2f3d2a2ddd_11 e
example : tests check_ab2f3d2a2ddd_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第四条（节选）　宗教工作应当坚持中国共产党的领导，全面贯彻党的宗教工作基本方针，坚持我国宗教的中国化方向，积极引导宗教与社会主义社会相适应。
核对同一事项的多项行动记录
-/
def check_e4e4c62831a2_4 : Rule :=
  ⟨"宗教工作应当", ["坚持中国共产党的领导", "全面贯彻党的宗教工作基本方针", "坚持我国宗教的中国化方向", "积极引导宗教与社会主义社会相适应"]⟩
theorem rule_e4e4c62831a2_4 (e : Evidence) :
    (review check_e4e4c62831a2_4 e = .supported ↔
      check_e4e4c62831a2_4.actions ≠ [] ∧ e.scope check_e4e4c62831a2_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4e4c62831a2_4.actions, e.action s = .yes) ∧
    (review check_e4e4c62831a2_4 e = .gap ↔
      check_e4e4c62831a2_4.actions ≠ [] ∧ e.scope check_e4e4c62831a2_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4e4c62831a2_4.actions, e.action s = .no) :=
  outcomes check_e4e4c62831a2_4 e
example : tests check_e4e4c62831a2_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十二条（节选）　玉溪市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当加强入河排污口监督管理，开展入河排污口排查、整治，建立健全责任明晰、设置合理、管理规范的长效监督管理机制。
核对同一事项的多项行动记录
-/
def check_825220ef7a38_32 : Rule :=
  ⟨"玉溪市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当", ["加强入河排污口监督管理", "开展入河排污口排查、整治", "建立健全责任明晰、设置合理、管理规范的长效监督管理机制"]⟩
theorem rule_825220ef7a38_32 (e : Evidence) :
    (review check_825220ef7a38_32 e = .supported ↔
      check_825220ef7a38_32.actions ≠ [] ∧ e.scope check_825220ef7a38_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_825220ef7a38_32.actions, e.action s = .yes) ∧
    (review check_825220ef7a38_32 e = .gap ↔
      check_825220ef7a38_32.actions ≠ [] ∧ e.scope check_825220ef7a38_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_825220ef7a38_32.actions, e.action s = .no) :=
  outcomes check_825220ef7a38_32 e
example : tests check_825220ef7a38_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三十一条（节选）　玉溪市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当加强入河排污口监督管理，开展入河排污口排查、整治，严格规范入河排污口设置审批，建立健全责任明晰、设置合理、管理规范的长效监督管理机制。
核对同一事项的多项行动记录
-/
def check_ca9129c41251_31 : Rule :=
  ⟨"玉溪市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当", ["加强入河排污口监督管理", "开展入河排污口排查、整治", "严格规范入河排污口设置审批", "建立健全责任明晰、设置合理、管理规范的长效监督管理机制"]⟩
theorem rule_ca9129c41251_31 (e : Evidence) :
    (review check_ca9129c41251_31 e = .supported ↔
      check_ca9129c41251_31.actions ≠ [] ∧ e.scope check_ca9129c41251_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca9129c41251_31.actions, e.action s = .yes) ∧
    (review check_ca9129c41251_31 e = .gap ↔
      check_ca9129c41251_31.actions ≠ [] ∧ e.scope check_ca9129c41251_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca9129c41251_31.actions, e.action s = .no) :=
  outcomes check_ca9129c41251_31 e
example : tests check_ca9129c41251_31 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十四条（节选）　玉溪市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当加强入河排污口监督管理，开展入河排污口排查、整治，严格规范入河排污口设置审批，建立健全责任明晰、设置合理、管理规范的长效监督管理机制。
核对同一事项的多项行动记录
-/
def check_3987c82b6028_34 : Rule :=
  ⟨"玉溪市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当", ["加强入河排污口监督管理", "开展入河排污口排查、整治", "严格规范入河排污口设置审批", "建立健全责任明晰、设置合理、管理规范的长效监督管理机制"]⟩
theorem rule_3987c82b6028_34 (e : Evidence) :
    (review check_3987c82b6028_34 e = .supported ↔
      check_3987c82b6028_34.actions ≠ [] ∧ e.scope check_3987c82b6028_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3987c82b6028_34.actions, e.action s = .yes) ∧
    (review check_3987c82b6028_34 e = .gap ↔
      check_3987c82b6028_34.actions ≠ [] ∧ e.scope check_3987c82b6028_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3987c82b6028_34.actions, e.action s = .no) :=
  outcomes check_3987c82b6028_34 e
example : tests check_3987c82b6028_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十一条（节选）　丽江市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当加强入河排污口监督管理，开展入河排污口排查、整治，严格规范入河排污口设置审批，建立健全责任明晰、设置合理、管理规范的长效监督管理机制。
核对同一事项的多项行动记录
-/
def check_aa0082819e1f_31 : Rule :=
  ⟨"丽江市人民政府组织实施排污口排查溯源工作，生态环境主管部门应当", ["加强入河排污口监督管理", "开展入河排污口排查、整治", "严格规范入河排污口设置审批", "建立健全责任明晰、设置合理、管理规范的长效监督管理机制"]⟩
theorem rule_aa0082819e1f_31 (e : Evidence) :
    (review check_aa0082819e1f_31 e = .supported ↔
      check_aa0082819e1f_31.actions ≠ [] ∧ e.scope check_aa0082819e1f_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aa0082819e1f_31.actions, e.action s = .yes) ∧
    (review check_aa0082819e1f_31 e = .gap ↔
      check_aa0082819e1f_31.actions ≠ [] ∧ e.scope check_aa0082819e1f_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aa0082819e1f_31.actions, e.action s = .no) :=
  outcomes check_aa0082819e1f_31 e
example : tests check_aa0082819e1f_31 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三条（节选）　铁路安全管理应当坚持安全第一、预防为主、综合治理的方针，建立健全企业负责、行业监管、路地协同、社会参与的工作机制。
核对同一事项的多项行动记录
-/
def check_89d26a5e34bd_3 : Rule :=
  ⟨"铁路安全管理应当", ["坚持安全第一、预防为主、综合治理的方针", "建立健全企业负责、行业监管、路地协同、社会参与的工作机制"]⟩
theorem rule_89d26a5e34bd_3 (e : Evidence) :
    (review check_89d26a5e34bd_3 e = .supported ↔
      check_89d26a5e34bd_3.actions ≠ [] ∧ e.scope check_89d26a5e34bd_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89d26a5e34bd_3.actions, e.action s = .yes) ∧
    (review check_89d26a5e34bd_3 e = .gap ↔
      check_89d26a5e34bd_3.actions ≠ [] ∧ e.scope check_89d26a5e34bd_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89d26a5e34bd_3.actions, e.action s = .no) :=
  outcomes check_89d26a5e34bd_3 e
example : tests check_89d26a5e34bd_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
