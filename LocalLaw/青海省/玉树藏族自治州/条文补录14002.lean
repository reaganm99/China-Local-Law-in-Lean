import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三条（节选）　国际生态旅游目的地建设应当贯彻新发展理念，坚持生态保护优先、科学合理利用、突出地域特色、全民共建共享、绿色低碳发展的原则，推进自然、生态、文化协调发展，实现生态效益、经济效益和社会效益相统一。
同一义务下的连续要求记录
-/
def check_767f05af29a5_3 : Rule :=
  ⟨"国际生态旅游目的地建设", ["贯彻新发展理念", "坚持生态保护优先、科学合理利用、突出地域特色、全民共建共享、绿色低碳发展的原则", "推进自然、生态、文化协调发展", "实现生态效益、经济效益和社会效益相统一"]⟩
theorem rule_767f05af29a5_3 (e : Evidence) :
    complete check_767f05af29a5_3 e = true ↔ e.sameCase = true ∧ e.context check_767f05af29a5_3.subject = .yes ∧
      (∃ a ∈ check_767f05af29a5_3.actions, documented check_767f05af29a5_3 e a = true) ∧
      ∀ a ∈ check_767f05af29a5_3.actions, e.applicable a = .no ∨ documented check_767f05af29a5_3 e a = true :=
  complete_iff check_767f05af29a5_3 e
set_option maxRecDepth 4096 in
example : tests check_767f05af29a5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十四条（节选）　州、县（市）人民政府应当制定促进国际生态旅游目的地建设的产业投资、环境保护、就业服务、区域合作、用地保障以及旅游人才引进、扶持、奖励等政策措施，并将国际生态旅游目的地建设工作纳入年度目标责任绩效考评体系。
同一义务下的连续要求记录
-/
def check_767f05af29a5_34 : Rule :=
  ⟨"州、县（市）人民政府", ["制定促进国际生态旅游目的地建设的产业投资、环境保护、就业服务、区域合作、用地保障以及旅游人才引进、扶持、奖励等政策措施", "并将国际生态旅游目的地建设工作纳入年度目标责任绩效考评体系"]⟩
theorem rule_767f05af29a5_34 (e : Evidence) :
    complete check_767f05af29a5_34 e = true ↔ e.sameCase = true ∧ e.context check_767f05af29a5_34.subject = .yes ∧
      (∃ a ∈ check_767f05af29a5_34.actions, documented check_767f05af29a5_34 e a = true) ∧
      ∀ a ∈ check_767f05af29a5_34.actions, e.applicable a = .no ∨ documented check_767f05af29a5_34 e a = true :=
  complete_iff check_767f05af29a5_34 e
set_option maxRecDepth 4096 in
example : tests check_767f05af29a5_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七条（节选）　自治州、县（市）人民政府应当加强智慧城镇建设，建立完善智慧城镇管理平台，推进城镇管理网格化、数字化、精细化、智慧化。
同一义务下的连续要求记录
-/
def check_925c3ed63582_7 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强智慧城镇建设", "建立完善智慧城镇管理平台", "推进城镇管理网格化、数字化、精细化、智慧化"]⟩
theorem rule_925c3ed63582_7 (e : Evidence) :
    complete check_925c3ed63582_7 e = true ↔ e.sameCase = true ∧ e.context check_925c3ed63582_7.subject = .yes ∧
      (∃ a ∈ check_925c3ed63582_7.actions, documented check_925c3ed63582_7 e a = true) ∧
      ∀ a ∈ check_925c3ed63582_7.actions, e.applicable a = .no ∨ documented check_925c3ed63582_7 e a = true :=
  complete_iff check_925c3ed63582_7 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第八条（节选）　自治州、县（市）人民政府应当建立社会力量和社会资本参与城镇管理的运行服务机制，推动城镇公共服务社会化、市场化。
同一义务下的连续要求记录
-/
def check_925c3ed63582_8 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立社会力量和社会资本参与城镇管理的运行服务机制", "推动城镇公共服务社会化、市场化"]⟩
theorem rule_925c3ed63582_8 (e : Evidence) :
    complete check_925c3ed63582_8 e = true ↔ e.sameCase = true ∧ e.context check_925c3ed63582_8.subject = .yes ∧
      (∃ a ∈ check_925c3ed63582_8.actions, documented check_925c3ed63582_8 e a = true) ∧
      ∀ a ∈ check_925c3ed63582_8.actions, e.applicable a = .no ∨ documented check_925c3ed63582_8 e a = true :=
  complete_iff check_925c3ed63582_8 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十一条（节选）　自治州、县（市）人民政府应当依照相关规定，明确划分并公布本级城镇管理主管部门与相关行政部门的城镇管理职责和执法权限。
同一义务下的连续要求记录
-/
def check_925c3ed63582_11 : Rule :=
  ⟨"自治州、县（市）人民政府", ["依照相关规定", "明确划分并公布本级城镇管理主管部门与相关行政部门的城镇管理职责和执法权限"]⟩
theorem rule_925c3ed63582_11 (e : Evidence) :
    complete check_925c3ed63582_11 e = true ↔ e.sameCase = true ∧ e.context check_925c3ed63582_11.subject = .yes ∧
      (∃ a ∈ check_925c3ed63582_11.actions, documented check_925c3ed63582_11 e a = true) ∧
      ∀ a ∈ check_925c3ed63582_11.actions, e.applicable a = .no ∨ documented check_925c3ed63582_11 e a = true :=
  complete_iff check_925c3ed63582_11 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十条（节选）　电子商务、快递、外卖等行业应当减少包装物的使用，优先采用可重复使用、易回收利用的包装物，并积极回收利用。
同一义务下的连续要求记录
-/
def check_6fea64d53765_20 : Rule :=
  ⟨"电子商务、快递、外卖等行业", ["减少包装物的使用", "优先采用可重复使用、易回收利用的包装物", "并积极回收利用"]⟩
theorem rule_6fea64d53765_20 (e : Evidence) :
    complete check_6fea64d53765_20 e = true ↔ e.sameCase = true ∧ e.context check_6fea64d53765_20.subject = .yes ∧
      (∃ a ∈ check_6fea64d53765_20.actions, documented check_6fea64d53765_20 e a = true) ∧
      ∀ a ∈ check_6fea64d53765_20.actions, e.applicable a = .no ∨ documented check_6fea64d53765_20 e a = true :=
  complete_iff check_6fea64d53765_20 e
set_option maxRecDepth 4096 in
example : tests check_6fea64d53765_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三条（节选）　水资源保护应当坚持山水林田湖草沙一体化保护，尊重水生态系统的自然规律，保持水生态系统的原真性和完整性，遵循全面规划、统一管理、生态优先、系统保护、节约利用、统筹兼顾的原则，妥善处理水资源保护与经济社会发展、原住居民生产生活的关系。
同一义务下的连续要求记录
-/
def check_5548bee23828_3 : Rule :=
  ⟨"水资源保护", ["坚持山水林田湖草沙一体化保护", "尊重水生态系统的自然规律", "保持水生态系统的原真性和完整性", "遵循全面规划、统一管理、生态优先、系统保护、节约利用、统筹兼顾的原则", "妥善处理水资源保护与经济社会发展、原住居民生产生活的关系"]⟩
theorem rule_5548bee23828_3 (e : Evidence) :
    complete check_5548bee23828_3 e = true ↔ e.sameCase = true ∧ e.context check_5548bee23828_3.subject = .yes ∧
      (∃ a ∈ check_5548bee23828_3.actions, documented check_5548bee23828_3 e a = true) ∧
      ∀ a ∈ check_5548bee23828_3.actions, e.applicable a = .no ∨ documented check_5548bee23828_3 e a = true :=
  complete_iff check_5548bee23828_3 e
set_option maxRecDepth 4096 in
example : tests check_5548bee23828_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第九条（节选）　新闻媒体应当采取多种形式开展水资源保护公益宣传，并依法对违法行为进行舆论监督。
同一义务下的连续要求记录
-/
def check_5548bee23828_9 : Rule :=
  ⟨"新闻媒体", ["采取多种形式开展水资源保护公益宣传", "并依法对违法行为进行舆论监督"]⟩
theorem rule_5548bee23828_9 (e : Evidence) :
    complete check_5548bee23828_9 e = true ↔ e.sameCase = true ∧ e.context check_5548bee23828_9.subject = .yes ∧
      (∃ a ∈ check_5548bee23828_9.actions, documented check_5548bee23828_9 e a = true) ∧
      ∀ a ∈ check_5548bee23828_9.actions, e.applicable a = .no ∨ documented check_5548bee23828_9 e a = true :=
  complete_iff check_5548bee23828_9 e
set_option maxRecDepth 4096 in
example : tests check_5548bee23828_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十二条（节选）　取用水户应当建立健全节约用水管理制度，按规定向州、县（市）人民政府水行政主管部门报送用水、节水报表。
同一义务下的连续要求记录
-/
def check_5548bee23828_32 : Rule :=
  ⟨"取用水户", ["建立健全节约用水管理制度", "按规定向州、县（市）人民政府水行政主管部门报送用水、节水报表"]⟩
theorem rule_5548bee23828_32 (e : Evidence) :
    complete check_5548bee23828_32 e = true ↔ e.sameCase = true ∧ e.context check_5548bee23828_32.subject = .yes ∧
      (∃ a ∈ check_5548bee23828_32.actions, documented check_5548bee23828_32 e a = true) ∧
      ∀ a ∈ check_5548bee23828_32.actions, e.applicable a = .no ∨ documented check_5548bee23828_32 e a = true :=
  complete_iff check_5548bee23828_32 e
set_option maxRecDepth 4096 in
example : tests check_5548bee23828_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
