import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十四条（节选）　国家机关、企业事业单位、社会组织等应当加强职工健康管理，组织职工参加健身活动。
同一义务下的连续要求记录
-/
def check_a50b22545b23_24 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织等", ["加强职工健康管理", "组织职工参加健身活动"]⟩
theorem rule_a50b22545b23_24 (e : Evidence) :
    complete check_a50b22545b23_24 e = true ↔ e.sameCase = true ∧ e.context check_a50b22545b23_24.subject = .yes ∧
      (∃ a ∈ check_a50b22545b23_24.actions, documented check_a50b22545b23_24 e a = true) ∧
      ∀ a ∈ check_a50b22545b23_24.actions, e.applicable a = .no ∨ documented check_a50b22545b23_24 e a = true :=
  complete_iff check_a50b22545b23_24 e
set_option maxRecDepth 4096 in
example : tests check_a50b22545b23_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十一条（节选）　报刊、广播、电视、互联网等新闻媒体应当开展公益性环境保护宣传教育，对环境违法行为进行舆论监督。
同一义务下的连续要求记录
-/
def check_b58c4cce1097_11 : Rule :=
  ⟨"报刊、广播、电视、互联网等新闻媒体", ["开展公益性环境保护宣传教育", "对环境违法行为进行舆论监督"]⟩
theorem rule_b58c4cce1097_11 (e : Evidence) :
    complete check_b58c4cce1097_11 e = true ↔ e.sameCase = true ∧ e.context check_b58c4cce1097_11.subject = .yes ∧
      (∃ a ∈ check_b58c4cce1097_11.actions, documented check_b58c4cce1097_11 e a = true) ∧
      ∀ a ∈ check_b58c4cce1097_11.actions, e.applicable a = .no ∨ documented check_b58c4cce1097_11 e a = true :=
  complete_iff check_b58c4cce1097_11 e
set_option maxRecDepth 4096 in
example : tests check_b58c4cce1097_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十七条（节选）　各类开发和建设活动应当符合环境保护规划和生态功能区划的要求，严格遵守生态保护红线的规定。
同一义务下的连续要求记录
-/
def check_b58c4cce1097_17 : Rule :=
  ⟨"各类开发和建设活动", ["符合环境保护规划和生态功能区划的要求", "严格遵守生态保护红线的规定"]⟩
theorem rule_b58c4cce1097_17 (e : Evidence) :
    complete check_b58c4cce1097_17 e = true ↔ e.sameCase = true ∧ e.context check_b58c4cce1097_17.subject = .yes ∧
      (∃ a ∈ check_b58c4cce1097_17.actions, documented check_b58c4cce1097_17 e a = true) ∧
      ∀ a ∈ check_b58c4cce1097_17.actions, e.applicable a = .no ∨ documented check_b58c4cce1097_17 e a = true :=
  complete_iff check_b58c4cce1097_17 e
set_option maxRecDepth 4096 in
example : tests check_b58c4cce1097_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十一条（节选）　探矿权人应当按国家和自治区有关规定，向自治区地质资料管理机构汇交地质勘查报告和其他地质资料。
同一义务下的连续要求记录
-/
def check_262cd64c1084_21 : Rule :=
  ⟨"探矿权人", ["按国家和自治区有关规定", "向自治区地质资料管理机构汇交地质勘查报告和其他地质资料"]⟩
theorem rule_262cd64c1084_21 (e : Evidence) :
    complete check_262cd64c1084_21 e = true ↔ e.sameCase = true ∧ e.context check_262cd64c1084_21.subject = .yes ∧
      (∃ a ∈ check_262cd64c1084_21.actions, documented check_262cd64c1084_21 e a = true) ∧
      ∀ a ∈ check_262cd64c1084_21.actions, e.applicable a = .no ∨ documented check_262cd64c1084_21 e a = true :=
  complete_iff check_262cd64c1084_21 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十六条（节选）　自治区人民政府发展和改革部门应当制定并公布社会信用信息查询服务规范，通过平台网站、移动终端、服务窗口等途径向社会提供无偿便捷的查询服务。
同一义务下的连续要求记录
-/
def check_e1a22fb29741_26 : Rule :=
  ⟨"自治区人民政府发展和改革部门", ["制定并公布社会信用信息查询服务规范", "通过平台网站、移动终端、服务窗口等途径向社会提供无偿便捷的查询服务"]⟩
theorem rule_e1a22fb29741_26 (e : Evidence) :
    complete check_e1a22fb29741_26 e = true ↔ e.sameCase = true ∧ e.context check_e1a22fb29741_26.subject = .yes ∧
      (∃ a ∈ check_e1a22fb29741_26.actions, documented check_e1a22fb29741_26 e a = true) ∧
      ∀ a ∈ check_e1a22fb29741_26.actions, e.applicable a = .no ∨ documented check_e1a22fb29741_26 e a = true :=
  complete_iff check_e1a22fb29741_26 e
set_option maxRecDepth 4096 in
example : tests check_e1a22fb29741_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四条（节选）　社会科学普及应当坚持中国共产党的领导，坚持政府推动、社会支持、全民参与、资源共享、服务大众的原则。
同一义务下的连续要求记录
-/
def check_2908167ed3f8_4 : Rule :=
  ⟨"社会科学普及", ["坚持中国共产党的领导", "坚持政府推动、社会支持、全民参与、资源共享、服务大众的原则"]⟩
theorem rule_2908167ed3f8_4 (e : Evidence) :
    complete check_2908167ed3f8_4 e = true ↔ e.sameCase = true ∧ e.context check_2908167ed3f8_4.subject = .yes ∧
      (∃ a ∈ check_2908167ed3f8_4.actions, documented check_2908167ed3f8_4 e a = true) ∧
      ∀ a ∈ check_2908167ed3f8_4.actions, e.applicable a = .no ∨ documented check_2908167ed3f8_4 e a = true :=
  complete_iff check_2908167ed3f8_4 e
set_option maxRecDepth 4096 in
example : tests check_2908167ed3f8_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、残疾人联合会等团体应当按照社会科学普及规划和工作计划，结合各自优势和工作对象的特点，组织开展社会科学普及活动。
同一义务下的连续要求记录
-/
def check_2908167ed3f8_16 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、残疾人联合会等团体", ["按照社会科学普及规划和工作计划", "结合各自优势和工作对象的特点", "组织开展社会科学普及活动"]⟩
theorem rule_2908167ed3f8_16 (e : Evidence) :
    complete check_2908167ed3f8_16 e = true ↔ e.sameCase = true ∧ e.context check_2908167ed3f8_16.subject = .yes ∧
      (∃ a ∈ check_2908167ed3f8_16.actions, documented check_2908167ed3f8_16 e a = true) ∧
      ∀ a ∈ check_2908167ed3f8_16.actions, e.applicable a = .no ∨ documented check_2908167ed3f8_16 e a = true :=
  complete_iff check_2908167ed3f8_16 e
set_option maxRecDepth 4096 in
example : tests check_2908167ed3f8_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十条（节选）　科协应当加强基层组织建设，开展群众性科学技术实践活动，普及科学技术。
同一义务下的连续要求记录
-/
def check_ea2f880d44ee_10 : Rule :=
  ⟨"科协", ["加强基层组织建设", "开展群众性科学技术实践活动", "普及科学技术"]⟩
theorem rule_ea2f880d44ee_10 (e : Evidence) :
    complete check_ea2f880d44ee_10 e = true ↔ e.sameCase = true ∧ e.context check_ea2f880d44ee_10.subject = .yes ∧
      (∃ a ∈ check_ea2f880d44ee_10.actions, documented check_ea2f880d44ee_10 e a = true) ∧
      ∀ a ∈ check_ea2f880d44ee_10.actions, e.applicable a = .no ∨ documented check_ea2f880d44ee_10 e a = true :=
  complete_iff check_ea2f880d44ee_10 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十五条（节选）　科协应当协助政府制定并组织实施全民科学素质行动规划，为加强科学技术普及工作、持续提高公民科学素质提供建议，会同有关部门共同推进全民科学素质建设。
同一义务下的连续要求记录
-/
def check_ea2f880d44ee_15 : Rule :=
  ⟨"科协", ["协助政府制定并组织实施全民科学素质行动规划", "为加强科学技术普及工作、持续提高公民科学素质提供建议", "会同有关部门共同推进全民科学素质建设"]⟩
theorem rule_ea2f880d44ee_15 (e : Evidence) :
    complete check_ea2f880d44ee_15 e = true ↔ e.sameCase = true ∧ e.context check_ea2f880d44ee_15.subject = .yes ∧
      (∃ a ∈ check_ea2f880d44ee_15.actions, documented check_ea2f880d44ee_15 e a = true) ∧
      ∀ a ∈ check_ea2f880d44ee_15.actions, e.applicable a = .no ∨ documented check_ea2f880d44ee_15 e a = true :=
  complete_iff check_ea2f880d44ee_15 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十七条（节选）　科协应当加强农业农村科学技术普及工作，组织科学技术工作者开展科技下基层活动，持续发挥科普大篷车、科技之冬、科学大讲堂等科技志愿服务作用。
同一义务下的连续要求记录
-/
def check_ea2f880d44ee_17 : Rule :=
  ⟨"科协", ["加强农业农村科学技术普及工作", "组织科学技术工作者开展科技下基层活动", "持续发挥科普大篷车、科技之冬、科学大讲堂等科技志愿服务作用"]⟩
theorem rule_ea2f880d44ee_17 (e : Evidence) :
    complete check_ea2f880d44ee_17 e = true ↔ e.sameCase = true ∧ e.context check_ea2f880d44ee_17.subject = .yes ∧
      (∃ a ∈ check_ea2f880d44ee_17.actions, documented check_ea2f880d44ee_17 e a = true) ∧
      ∀ a ∈ check_ea2f880d44ee_17.actions, e.applicable a = .no ∨ documented check_ea2f880d44ee_17 e a = true :=
  complete_iff check_ea2f880d44ee_17 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十九条（节选）　科协应当健全完善新疆特色高端科技创新智库建设体制机制，提升科技创新决策咨询质量，建立科技咨询师和技术经纪人队伍，对国民经济与社会发展规划、科学技术事业、重大建设项目开展科学论证和技术咨询，提出意见和建议。
同一义务下的连续要求记录
-/
def check_ea2f880d44ee_19 : Rule :=
  ⟨"科协", ["健全完善新疆特色高端科技创新智库建设体制机制", "提升科技创新决策咨询质量", "建立科技咨询师和技术经纪人队伍", "对国民经济与社会发展规划、科学技术事业、重大建设项目开展科学论证和技术咨询", "提出意见和建议"]⟩
theorem rule_ea2f880d44ee_19 (e : Evidence) :
    complete check_ea2f880d44ee_19 e = true ↔ e.sameCase = true ∧ e.context check_ea2f880d44ee_19.subject = .yes ∧
      (∃ a ∈ check_ea2f880d44ee_19.actions, documented check_ea2f880d44ee_19 e a = true) ∧
      ∀ a ∈ check_ea2f880d44ee_19.actions, e.applicable a = .no ∨ documented check_ea2f880d44ee_19 e a = true :=
  complete_iff check_ea2f880d44ee_19 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十七条（节选）　科协应当依法建立经费收支、财产管理和资助捐赠等财务制度，接受有关部门的审计、检查和监督。
同一义务下的连续要求记录
-/
def check_ea2f880d44ee_27 : Rule :=
  ⟨"科协", ["依法建立经费收支、财产管理和资助捐赠等财务制度", "接受有关部门的审计、检查和监督"]⟩
theorem rule_ea2f880d44ee_27 (e : Evidence) :
    complete check_ea2f880d44ee_27 e = true ↔ e.sameCase = true ∧ e.context check_ea2f880d44ee_27.subject = .yes ∧
      (∃ a ∈ check_ea2f880d44ee_27.actions, documented check_ea2f880d44ee_27 e a = true) ∧
      ∀ a ∈ check_ea2f880d44ee_27.actions, e.applicable a = .no ∨ documented check_ea2f880d44ee_27 e a = true :=
  complete_iff check_ea2f880d44ee_27 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十二条（节选）　企业应当结合技术改造、新产品开发，推广应用新技术、新工艺，组织职工开展职业技能培训、技术竞赛等活动，普及科技知识，提高生产技能。
同一义务下的连续要求记录
-/
def check_48693efb5448_22 : Rule :=
  ⟨"企业", ["结合技术改造、新产品开发", "推广应用新技术、新工艺", "组织职工开展职业技能培训、技术竞赛等活动", "普及科技知识", "提高生产技能"]⟩
theorem rule_48693efb5448_22 (e : Evidence) :
    complete check_48693efb5448_22 e = true ↔ e.sameCase = true ∧ e.context check_48693efb5448_22.subject = .yes ∧
      (∃ a ∈ check_48693efb5448_22.actions, documented check_48693efb5448_22 e a = true) ∧
      ∀ a ∈ check_48693efb5448_22.actions, e.applicable a = .no ∨ documented check_48693efb5448_22 e a = true :=
  complete_iff check_48693efb5448_22 e
set_option maxRecDepth 4096 in
example : tests check_48693efb5448_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十条（节选）　自治区人民政府应当建立健全粮食主产区利益补偿机制，完善对粮食主产区和常规产粮大县、产油大县、制种大县的财政转移支付制度。
同一义务下的连续要求记录
-/
def check_66cf3fe83bc4_20 : Rule :=
  ⟨"自治区人民政府", ["建立健全粮食主产区利益补偿机制", "完善对粮食主产区和常规产粮大县、产油大县、制种大县的财政转移支付制度"]⟩
theorem rule_66cf3fe83bc4_20 (e : Evidence) :
    complete check_66cf3fe83bc4_20 e = true ↔ e.sameCase = true ∧ e.context check_66cf3fe83bc4_20.subject = .yes ∧
      (∃ a ∈ check_66cf3fe83bc4_20.actions, documented check_66cf3fe83bc4_20 e a = true) ∧
      ∀ a ∈ check_66cf3fe83bc4_20.actions, e.applicable a = .no ∨ documented check_66cf3fe83bc4_20 e a = true :=
  complete_iff check_66cf3fe83bc4_20 e
set_option maxRecDepth 4096 in
example : tests check_66cf3fe83bc4_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第八条（节选）　国家机关、企业事业单位、社会组织和个人应当遵守法律、法规，积极参与网络文明建设和志愿服务活动。
同一义务下的连续要求记录
-/
def check_d5b18d4c8fee_8 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织和个人", ["遵守法律、法规", "积极参与网络文明建设和志愿服务活动"]⟩
theorem rule_d5b18d4c8fee_8 (e : Evidence) :
    complete check_d5b18d4c8fee_8 e = true ↔ e.sameCase = true ∧ e.context check_d5b18d4c8fee_8.subject = .yes ∧
      (∃ a ∈ check_d5b18d4c8fee_8.actions, documented check_d5b18d4c8fee_8 e a = true) ∧
      ∀ a ∈ check_d5b18d4c8fee_8.actions, e.applicable a = .no ∨ documented check_d5b18d4c8fee_8 e a = true :=
  complete_iff check_d5b18d4c8fee_8 e
set_option maxRecDepth 4096 in
example : tests check_d5b18d4c8fee_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十三条（节选）　互联网用户公众账号生产运营者应当履行信息内容生产和公众账号运营管理主体责任，依法依规从事信息内容生产和公众账号运营活动，对公众账号留言、跟帖、评论等互动环节进行管理，维护网络传播良好秩序。
同一义务下的连续要求记录
-/
def check_d5b18d4c8fee_23 : Rule :=
  ⟨"互联网用户公众账号生产运营者", ["履行信息内容生产和公众账号运营管理主体责任", "依法依规从事信息内容生产和公众账号运营活动", "对公众账号留言、跟帖、评论等互动环节进行管理", "维护网络传播良好秩序"]⟩
theorem rule_d5b18d4c8fee_23 (e : Evidence) :
    complete check_d5b18d4c8fee_23 e = true ↔ e.sameCase = true ∧ e.context check_d5b18d4c8fee_23.subject = .yes ∧
      (∃ a ∈ check_d5b18d4c8fee_23.actions, documented check_d5b18d4c8fee_23 e a = true) ∧
      ∀ a ∈ check_d5b18d4c8fee_23.actions, e.applicable a = .no ∨ documented check_d5b18d4c8fee_23 e a = true :=
  complete_iff check_d5b18d4c8fee_23 e
set_option maxRecDepth 4096 in
example : tests check_d5b18d4c8fee_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第八条（节选）　新闻媒体应当积极开展老年人权益保障公益宣传，为老年人服务。
同一义务下的连续要求记录
-/
def check_5483536fd485_8 : Rule :=
  ⟨"新闻媒体", ["积极开展老年人权益保障公益宣传", "为老年人服务"]⟩
theorem rule_5483536fd485_8 (e : Evidence) :
    complete check_5483536fd485_8 e = true ↔ e.sameCase = true ∧ e.context check_5483536fd485_8.subject = .yes ∧
      (∃ a ∈ check_5483536fd485_8.actions, documented check_5483536fd485_8 e a = true) ∧
      ∀ a ∈ check_5483536fd485_8.actions, e.applicable a = .no ∨ documented check_5483536fd485_8 e a = true :=
  complete_iff check_5483536fd485_8 e
set_option maxRecDepth 4096 in
example : tests check_5483536fd485_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十二条（节选）　赡养人应当履行对老年人的经济供养义务，保证老年人的正常生活需求。
同一义务下的连续要求记录
-/
def check_5483536fd485_12 : Rule :=
  ⟨"赡养人", ["履行对老年人的经济供养义务", "保证老年人的正常生活需求"]⟩
theorem rule_5483536fd485_12 (e : Evidence) :
    complete check_5483536fd485_12 e = true ↔ e.sameCase = true ∧ e.context check_5483536fd485_12.subject = .yes ∧
      (∃ a ∈ check_5483536fd485_12.actions, documented check_5483536fd485_12 e a = true) ∧
      ∀ a ∈ check_5483536fd485_12.actions, e.applicable a = .no ∨ documented check_5483536fd485_12 e a = true :=
  complete_iff check_5483536fd485_12 e
set_option maxRecDepth 4096 in
example : tests check_5483536fd485_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第四条（节选）　行政执法监督应当遵循合法公正、程序正当、监督为民、有错必纠的原则，保障法律、法规、规章正确实施。
同一义务下的连续要求记录
-/
def check_a1852eeacfb2_4 : Rule :=
  ⟨"行政执法监督", ["遵循合法公正、程序正当、监督为民、有错必纠的原则", "保障法律、法规、规章正确实施"]⟩
theorem rule_a1852eeacfb2_4 (e : Evidence) :
    complete check_a1852eeacfb2_4 e = true ↔ e.sameCase = true ∧ e.context check_a1852eeacfb2_4.subject = .yes ∧
      (∃ a ∈ check_a1852eeacfb2_4.actions, documented check_a1852eeacfb2_4 e a = true) ∧
      ∀ a ∈ check_a1852eeacfb2_4.actions, e.applicable a = .no ∨ documented check_a1852eeacfb2_4 e a = true :=
  complete_iff check_a1852eeacfb2_4 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三条（节选）　边境管理工作应当始终坚持党的领导，遵循合力固边、严守国界、依法管理、服务开放、便民利民的原则。
同一义务下的连续要求记录
-/
def check_a83d2f297a4a_3 : Rule :=
  ⟨"边境管理工作", ["始终坚持党的领导", "遵循合力固边、严守国界、依法管理、服务开放、便民利民的原则"]⟩
theorem rule_a83d2f297a4a_3 (e : Evidence) :
    complete check_a83d2f297a4a_3 e = true ↔ e.sameCase = true ∧ e.context check_a83d2f297a4a_3.subject = .yes ∧
      (∃ a ∈ check_a83d2f297a4a_3.actions, documented check_a83d2f297a4a_3 e a = true) ∧
      ∀ a ∈ check_a83d2f297a4a_3.actions, e.applicable a = .no ∨ documented check_a83d2f297a4a_3 e a = true :=
  complete_iff check_a83d2f297a4a_3 e
set_option maxRecDepth 4096 in
example : tests check_a83d2f297a4a_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十二条（节选）　出入境人员以及交通运输工具应当依照《中华人民共和国出境入境管理法》等有关法律法规，接受出入境边防检查。
同一义务下的连续要求记录
-/
def check_a83d2f297a4a_12 : Rule :=
  ⟨"出入境人员以及交通运输工具", ["依照《中华人民共和国出境入境管理法》等有关法律法规", "接受出入境边防检查"]⟩
theorem rule_a83d2f297a4a_12 (e : Evidence) :
    complete check_a83d2f297a4a_12 e = true ↔ e.sameCase = true ∧ e.context check_a83d2f297a4a_12.subject = .yes ∧
      (∃ a ∈ check_a83d2f297a4a_12.actions, documented check_a83d2f297a4a_12 e a = true) ∧
      ∀ a ∈ check_a83d2f297a4a_12.actions, e.applicable a = .no ∨ documented check_a83d2f297a4a_12 e a = true :=
  complete_iff check_a83d2f297a4a_12 e
set_option maxRecDepth 4096 in
example : tests check_a83d2f297a4a_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十三条（节选）　用户应当仔细阅读快递运单，正确填写收寄人的姓名、地址、电话及所寄物品的品名和数量，同时在相应位置签字确认。
同一义务下的连续要求记录
-/
def check_2a37d639f7de_33 : Rule :=
  ⟨"用户", ["仔细阅读快递运单", "正确填写收寄人的姓名、地址、电话及所寄物品的品名和数量", "同时在相应位置签字确认"]⟩
theorem rule_2a37d639f7de_33 (e : Evidence) :
    complete check_2a37d639f7de_33 e = true ↔ e.sameCase = true ∧ e.context check_2a37d639f7de_33.subject = .yes ∧
      (∃ a ∈ check_2a37d639f7de_33.actions, documented check_2a37d639f7de_33 e a = true) ∧
      ∀ a ∈ check_2a37d639f7de_33.actions, e.applicable a = .no ∨ documented check_2a37d639f7de_33 e a = true :=
  complete_iff check_2a37d639f7de_33 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十六条（节选）　自治区邮政管理机构应当建立健全监督检查制度，加强邮政普遍服务和邮政市场的监督检查，按照国家有关规定协助财政、审计部门对邮政企业使用邮政普遍服务、特殊服务补贴资金的情况实施监督。
同一义务下的连续要求记录
-/
def check_2a37d639f7de_46 : Rule :=
  ⟨"自治区邮政管理机构", ["建立健全监督检查制度", "加强邮政普遍服务和邮政市场的监督检查", "按照国家有关规定协助财政、审计部门对邮政企业使用邮政普遍服务、特殊服务补贴资金的情况实施监督"]⟩
theorem rule_2a37d639f7de_46 (e : Evidence) :
    complete check_2a37d639f7de_46 e = true ↔ e.sameCase = true ∧ e.context check_2a37d639f7de_46.subject = .yes ∧
      (∃ a ∈ check_2a37d639f7de_46.actions, documented check_2a37d639f7de_46 e a = true) ∧
      ∀ a ∈ check_2a37d639f7de_46.actions, e.applicable a = .no ∨ documented check_2a37d639f7de_46 e a = true :=
  complete_iff check_2a37d639f7de_46 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第八条（节选）　广播、电视、报刊、互联网等媒体应当开展铁路安全法律、法规和铁路安全知识的公益宣传，依法对危害铁路安全的行为进行舆论监督。
同一义务下的连续要求记录
-/
def check_4dbc59060259_8 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", ["开展铁路安全法律、法规和铁路安全知识的公益宣传", "依法对危害铁路安全的行为进行舆论监督"]⟩
theorem rule_4dbc59060259_8 (e : Evidence) :
    complete check_4dbc59060259_8 e = true ↔ e.sameCase = true ∧ e.context check_4dbc59060259_8.subject = .yes ∧
      (∃ a ∈ check_4dbc59060259_8.actions, documented check_4dbc59060259_8 e a = true) ∧
      ∀ a ∈ check_4dbc59060259_8.actions, e.applicable a = .no ∨ documented check_4dbc59060259_8 e a = true :=
  complete_iff check_4dbc59060259_8 e
set_option maxRecDepth 4096 in
example : tests check_4dbc59060259_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第六条（节选）　企业应当尊重工会的合法权益，支持工会开展工作。
同一义务下的连续要求记录
-/
def check_f13fb516ab1d_6 : Rule :=
  ⟨"企业", ["尊重工会的合法权益", "支持工会开展工作"]⟩
theorem rule_f13fb516ab1d_6 (e : Evidence) :
    complete check_f13fb516ab1d_6 e = true ↔ e.sameCase = true ∧ e.context check_f13fb516ab1d_6.subject = .yes ∧
      (∃ a ∈ check_f13fb516ab1d_6.actions, documented check_f13fb516ab1d_6 e a = true) ∧
      ∀ a ∈ check_f13fb516ab1d_6.actions, e.applicable a = .no ∨ documented check_f13fb516ab1d_6 e a = true :=
  complete_iff check_f13fb516ab1d_6 e
set_option maxRecDepth 4096 in
example : tests check_f13fb516ab1d_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第九条（节选）　自治区人民政府应当将专门教育发展和专门学校建设纳入经济社会发展规划，建立健全专门学校的经费、人员、教育场所和设施等方面的保障制度。
同一义务下的连续要求记录
-/
def check_6ebf0ceac28a_9 : Rule :=
  ⟨"自治区人民政府", ["将专门教育发展和专门学校建设纳入经济社会发展规划", "建立健全专门学校的经费、人员、教育场所和设施等方面的保障制度"]⟩
theorem rule_6ebf0ceac28a_9 (e : Evidence) :
    complete check_6ebf0ceac28a_9 e = true ↔ e.sameCase = true ∧ e.context check_6ebf0ceac28a_9.subject = .yes ∧
      (∃ a ∈ check_6ebf0ceac28a_9.actions, documented check_6ebf0ceac28a_9 e a = true) ∧
      ∀ a ∈ check_6ebf0ceac28a_9.actions, e.applicable a = .no ∨ documented check_6ebf0ceac28a_9 e a = true :=
  complete_iff check_6ebf0ceac28a_9 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十三条（节选）　高速公路建设应当按照基本建设程序，执行国家和自治区有关工程勘察、设计、施工和监理的相关规范以及技术标准，确保项目建设合法合规、质量可控。
同一义务下的连续要求记录
-/
def check_da3c012ad40b_13 : Rule :=
  ⟨"高速公路建设", ["按照基本建设程序", "执行国家和自治区有关工程勘察、设计、施工和监理的相关规范以及技术标准", "确保项目建设合法合规、质量可控"]⟩
theorem rule_da3c012ad40b_13 (e : Evidence) :
    complete check_da3c012ad40b_13 e = true ↔ e.sameCase = true ∧ e.context check_da3c012ad40b_13.subject = .yes ∧
      (∃ a ∈ check_da3c012ad40b_13.actions, documented check_da3c012ad40b_13 e a = true) ∧
      ∀ a ∈ check_da3c012ad40b_13.actions, e.applicable a = .no ∨ documented check_da3c012ad40b_13 e a = true :=
  complete_iff check_da3c012ad40b_13 e
set_option maxRecDepth 4096 in
example : tests check_da3c012ad40b_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十四条（节选）　国土空间规划应当统筹高速公路发展需求，保障高速公路建设空间。
同一义务下的连续要求记录
-/
def check_da3c012ad40b_14 : Rule :=
  ⟨"国土空间规划", ["统筹高速公路发展需求", "保障高速公路建设空间"]⟩
theorem rule_da3c012ad40b_14 (e : Evidence) :
    complete check_da3c012ad40b_14 e = true ↔ e.sameCase = true ∧ e.context check_da3c012ad40b_14.subject = .yes ∧
      (∃ a ∈ check_da3c012ad40b_14.actions, documented check_da3c012ad40b_14 e a = true) ∧
      ∀ a ∈ check_da3c012ad40b_14.actions, e.applicable a = .no ∨ documented check_da3c012ad40b_14 e a = true :=
  complete_iff check_da3c012ad40b_14 e
set_option maxRecDepth 4096 in
example : tests check_da3c012ad40b_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十七条（节选）　开发区管委会应当完善基础设施和公共设施建设，优化综合投资环境，提高行政管理部门的工作效率和服务水平，为各类市场主体提供公平竞争环境和良好服务。
同一义务下的连续要求记录
-/
def check_a07bc7351f03_17 : Rule :=
  ⟨"开发区管委会", ["完善基础设施和公共设施建设", "优化综合投资环境", "提高行政管理部门的工作效率和服务水平", "为各类市场主体提供公平竞争环境和良好服务"]⟩
theorem rule_a07bc7351f03_17 (e : Evidence) :
    complete check_a07bc7351f03_17 e = true ↔ e.sameCase = true ∧ e.context check_a07bc7351f03_17.subject = .yes ∧
      (∃ a ∈ check_a07bc7351f03_17.actions, documented check_a07bc7351f03_17 e a = true) ∧
      ∀ a ∈ check_a07bc7351f03_17.actions, e.applicable a = .no ∨ documented check_a07bc7351f03_17 e a = true :=
  complete_iff check_a07bc7351f03_17 e
set_option maxRecDepth 4096 in
example : tests check_a07bc7351f03_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十五条（节选）　开发区内的企事业单位和机关团体应当依法建立了会组织，开展工会活动，维护职L工合法权益。
同一义务下的连续要求记录
-/
def check_a07bc7351f03_25 : Rule :=
  ⟨"开发区内的企事业单位和机关团体", ["依法建立了会组织", "开展工会活动", "维护职L工合法权益"]⟩
theorem rule_a07bc7351f03_25 (e : Evidence) :
    complete check_a07bc7351f03_25 e = true ↔ e.sameCase = true ∧ e.context check_a07bc7351f03_25.subject = .yes ∧
      (∃ a ∈ check_a07bc7351f03_25.actions, documented check_a07bc7351f03_25 e a = true) ∧
      ∀ a ∈ check_a07bc7351f03_25.actions, e.applicable a = .no ∨ documented check_a07bc7351f03_25 e a = true :=
  complete_iff check_a07bc7351f03_25 e
set_option maxRecDepth 4096 in
example : tests check_a07bc7351f03_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第六条（节选）　管委会应当按照精简、统一、效能的原则，设置必要的职能部门，并接受上级有关部门的业务指导和监督。
同一义务下的连续要求记录
-/
def check_5e04ada246c0_6 : Rule :=
  ⟨"管委会", ["按照精简、统一、效能的原则", "设置必要的职能部门", "并接受上级有关部门的业务指导和监督"]⟩
theorem rule_5e04ada246c0_6 (e : Evidence) :
    complete check_5e04ada246c0_6 e = true ↔ e.sameCase = true ∧ e.context check_5e04ada246c0_6.subject = .yes ∧
      (∃ a ∈ check_5e04ada246c0_6.actions, documented check_5e04ada246c0_6 e a = true) ∧
      ∀ a ∈ check_5e04ada246c0_6.actions, e.applicable a = .no ∨ documented check_5e04ada246c0_6 e a = true :=
  complete_iff check_5e04ada246c0_6 e
set_option maxRecDepth 4096 in
example : tests check_5e04ada246c0_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十四条（节选）　管委会应当建立投诉处理机制，及时解决公民、法人和其他组织反映的问题。
同一义务下的连续要求记录
-/
def check_5e04ada246c0_14 : Rule :=
  ⟨"管委会", ["建立投诉处理机制", "及时解决公民、法人和其他组织反映的问题"]⟩
theorem rule_5e04ada246c0_14 (e : Evidence) :
    complete check_5e04ada246c0_14 e = true ↔ e.sameCase = true ∧ e.context check_5e04ada246c0_14.subject = .yes ∧
      (∃ a ∈ check_5e04ada246c0_14.actions, documented check_5e04ada246c0_14 e a = true) ∧
      ∀ a ∈ check_5e04ada246c0_14.actions, e.applicable a = .no ∨ documented check_5e04ada246c0_14 e a = true :=
  complete_iff check_5e04ada246c0_14 e
set_option maxRecDepth 4096 in
example : tests check_5e04ada246c0_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
