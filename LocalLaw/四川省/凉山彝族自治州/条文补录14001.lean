import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第四条（节选）　自治州、县（市）人民政府应当加强对本辖区内优化营商环境工作的组织领导，建立健全体制机制，完善政策措施，统筹推进、督促落实优化营商环境各项工作。
同一义务下的连续要求记录
-/
def check_d25c599932f0_4 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对本辖区内优化营商环境工作的组织领导", "建立健全体制机制", "完善政策措施", "统筹推进、督促落实优化营商环境各项工作"]⟩
theorem rule_d25c599932f0_4 (e : Evidence) :
    complete check_d25c599932f0_4 e = true ↔ e.sameCase = true ∧ e.context check_d25c599932f0_4.subject = .yes ∧
      (∃ a ∈ check_d25c599932f0_4.actions, documented check_d25c599932f0_4 e a = true) ∧
      ∀ a ∈ check_d25c599932f0_4.actions, e.applicable a = .no ∨ documented check_d25c599932f0_4 e a = true :=
  complete_iff check_d25c599932f0_4 e
set_option maxRecDepth 4096 in
example : tests check_d25c599932f0_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十条（节选）　自治州、县（市）人民政府应当建立重大项目联系制度和协调处理机制，为企业提供全流程服务保障。
同一义务下的连续要求记录
-/
def check_d25c599932f0_10 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立重大项目联系制度和协调处理机制", "为企业提供全流程服务保障"]⟩
theorem rule_d25c599932f0_10 (e : Evidence) :
    complete check_d25c599932f0_10 e = true ↔ e.sameCase = true ∧ e.context check_d25c599932f0_10.subject = .yes ∧
      (∃ a ∈ check_d25c599932f0_10.actions, documented check_d25c599932f0_10 e a = true) ∧
      ∀ a ∈ check_d25c599932f0_10.actions, e.applicable a = .no ∨ documented check_d25c599932f0_10 e a = true :=
  complete_iff check_d25c599932f0_10 e
set_option maxRecDepth 4096 in
example : tests check_d25c599932f0_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十六条（节选）　自治州、县（市）人民政府及其有关部门应当构建亲清新型政商关系，建立健全政企沟通机制，落实政企面对面座谈、定期走访和企业诉求限期办结反馈制度，依法帮助市场主体解决其生产经营中遇到的困难和问题。
同一义务下的连续要求记录
-/
def check_d25c599932f0_16 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["构建亲清新型政商关系", "建立健全政企沟通机制", "落实政企面对面座谈、定期走访和企业诉求限期办结反馈制度", "依法帮助市场主体解决其生产经营中遇到的困难和问题"]⟩
theorem rule_d25c599932f0_16 (e : Evidence) :
    complete check_d25c599932f0_16 e = true ↔ e.sameCase = true ∧ e.context check_d25c599932f0_16.subject = .yes ∧
      (∃ a ∈ check_d25c599932f0_16.actions, documented check_d25c599932f0_16 e a = true) ∧
      ∀ a ∈ check_d25c599932f0_16.actions, e.applicable a = .no ∨ documented check_d25c599932f0_16 e a = true :=
  complete_iff check_d25c599932f0_16 e
set_option maxRecDepth 4096 in
example : tests check_d25c599932f0_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十三条（节选）　自治州、县（市）人民政府及其有关部门应当支持科技企业孵化器、创业孵化基地、微创园等各类创新创业载体建设，依法落实场所用地、基础设施建设、公共管理服务等方面优惠政策。
同一义务下的连续要求记录
-/
def check_d25c599932f0_23 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["支持科技企业孵化器、创业孵化基地、微创园等各类创新创业载体建设", "依法落实场所用地、基础设施建设、公共管理服务等方面优惠政策"]⟩
theorem rule_d25c599932f0_23 (e : Evidence) :
    complete check_d25c599932f0_23 e = true ↔ e.sameCase = true ∧ e.context check_d25c599932f0_23.subject = .yes ∧
      (∃ a ∈ check_d25c599932f0_23.actions, documented check_d25c599932f0_23 e a = true) ∧
      ∀ a ∈ check_d25c599932f0_23.actions, e.applicable a = .no ∨ documented check_d25c599932f0_23 e a = true :=
  complete_iff check_d25c599932f0_23 e
set_option maxRecDepth 4096 in
example : tests check_d25c599932f0_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十四条（节选）　自治州、县（市）人民政府及其有关部门应当加大创新成果知识产权保护力度，完善知识产权保护体系，支持市场主体结合当地产业优势开展专利、商标、著作权、地理标志等培育和运用。
同一义务下的连续要求记录
-/
def check_d25c599932f0_24 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["加大创新成果知识产权保护力度", "完善知识产权保护体系", "支持市场主体结合当地产业优势开展专利、商标、著作权、地理标志等培育和运用"]⟩
theorem rule_d25c599932f0_24 (e : Evidence) :
    complete check_d25c599932f0_24 e = true ↔ e.sameCase = true ∧ e.context check_d25c599932f0_24.subject = .yes ∧
      (∃ a ∈ check_d25c599932f0_24.actions, documented check_d25c599932f0_24 e a = true) ∧
      ∀ a ∈ check_d25c599932f0_24.actions, e.applicable a = .no ∨ documented check_d25c599932f0_24 e a = true :=
  complete_iff check_d25c599932f0_24 e
set_option maxRecDepth 4096 in
example : tests check_d25c599932f0_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十八条（节选）　城市的市政设施应当统一规划，并符合城市容貌标准。
同一义务下的连续要求记录
-/
def check_5fbb5c80a713_18 : Rule :=
  ⟨"城市的市政设施", ["统一规划", "并符合城市容貌标准"]⟩
theorem rule_5fbb5c80a713_18 (e : Evidence) :
    complete check_5fbb5c80a713_18 e = true ↔ e.sameCase = true ∧ e.context check_5fbb5c80a713_18.subject = .yes ∧
      (∃ a ∈ check_5fbb5c80a713_18.actions, documented check_5fbb5c80a713_18 e a = true) ∧
      ∀ a ∈ check_5fbb5c80a713_18.actions, e.applicable a = .no ∨ documented check_5fbb5c80a713_18 e a = true :=
  complete_iff check_5fbb5c80a713_18 e
set_option maxRecDepth 4096 in
example : tests check_5fbb5c80a713_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十九条（节选）　自治州人民政府应当每年对县（市）人民政府城市市容和环境卫生工作情况进行考核，并将考核结果向社会公布。
同一义务下的连续要求记录
-/
def check_5fbb5c80a713_49 : Rule :=
  ⟨"自治州人民政府", ["每年对县（市）人民政府城市市容和环境卫生工作情况进行考核", "并将考核结果向社会公布"]⟩
theorem rule_5fbb5c80a713_49 (e : Evidence) :
    complete check_5fbb5c80a713_49 e = true ↔ e.sameCase = true ∧ e.context check_5fbb5c80a713_49.subject = .yes ∧
      (∃ a ∈ check_5fbb5c80a713_49.actions, documented check_5fbb5c80a713_49 e a = true) ∧
      ∀ a ∈ check_5fbb5c80a713_49.actions, e.applicable a = .no ∨ documented check_5fbb5c80a713_49 e a = true :=
  complete_iff check_5fbb5c80a713_49 e
set_option maxRecDepth 4096 in
example : tests check_5fbb5c80a713_49 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四条（节选）　自治州人民政府、安宁河流域县（市）人民政府（以下简称安宁河流域县级以上地方人民政府）应当加强对安宁河流域保护工作的领导，建立安宁河流域生态保护和高质量发展统筹协调机制，将安宁河流域保护工作纳入国民经济和社会发展规划，健全和落实河湖长制、林长制、田长制、生态环境保护责任制、最严格水资源管理制度、耕地保护制度和考核评价制度，制定和完善安宁河流域保护目标，履行安宁河流域保护主体责任。
同一义务下的连续要求记录
-/
def check_25d18bb74d44_4 : Rule :=
  ⟨"自治州人民政府、安宁河流域县（市）人民政府（以下简称安宁河流域县级以上地方人民政府）", ["加强对安宁河流域保护工作的领导", "建立安宁河流域生态保护和高质量发展统筹协调机制", "将安宁河流域保护工作纳入国民经济和社会发展规划", "健全和落实河湖长制、林长制、田长制、生态环境保护责任制、最严格水资源管理制度、耕地保护制度和考核评价制度", "制定和完善安宁河流域保护目标", "履行安宁河流域保护主体责任"]⟩
theorem rule_25d18bb74d44_4 (e : Evidence) :
    complete check_25d18bb74d44_4 e = true ↔ e.sameCase = true ∧ e.context check_25d18bb74d44_4.subject = .yes ∧
      (∃ a ∈ check_25d18bb74d44_4.actions, documented check_25d18bb74d44_4 e a = true) ∧
      ∀ a ∈ check_25d18bb74d44_4.actions, e.applicable a = .no ∨ documented check_25d18bb74d44_4 e a = true :=
  complete_iff check_25d18bb74d44_4 e
set_option maxRecDepth 4096 in
example : tests check_25d18bb74d44_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十三条（节选）　自治州人民政府生态环境主管部门应当加强安宁河流域入河湖排污口的监督管理，明确排污口相应排污单位，明确入河湖排污口责任主体。
同一义务下的连续要求记录
-/
def check_25d18bb74d44_33 : Rule :=
  ⟨"自治州人民政府生态环境主管部门", ["加强安宁河流域入河湖排污口的监督管理", "明确排污口相应排污单位", "明确入河湖排污口责任主体"]⟩
theorem rule_25d18bb74d44_33 (e : Evidence) :
    complete check_25d18bb74d44_33 e = true ↔ e.sameCase = true ∧ e.context check_25d18bb74d44_33.subject = .yes ∧
      (∃ a ∈ check_25d18bb74d44_33.actions, documented check_25d18bb74d44_33 e a = true) ∧
      ∀ a ∈ check_25d18bb74d44_33.actions, e.applicable a = .no ∨ documented check_25d18bb74d44_33 e a = true :=
  complete_iff check_25d18bb74d44_33 e
set_option maxRecDepth 4096 in
example : tests check_25d18bb74d44_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第七条（节选）　公民应当践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
同一义务下的连续要求记录
-/
def check_73fb3fb68f61_7 : Rule :=
  ⟨"公民", ["践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德", "以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德", "以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德", "以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"]⟩
theorem rule_73fb3fb68f61_7 (e : Evidence) :
    complete check_73fb3fb68f61_7 e = true ↔ e.sameCase = true ∧ e.context check_73fb3fb68f61_7.subject = .yes ∧
      (∃ a ∈ check_73fb3fb68f61_7.actions, documented check_73fb3fb68f61_7 e a = true) ∧
      ∀ a ∈ check_73fb3fb68f61_7.actions, e.applicable a = .no ∨ documented check_73fb3fb68f61_7 e a = true :=
  complete_iff check_73fb3fb68f61_7 e
set_option maxRecDepth 4096 in
example : tests check_73fb3fb68f61_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十五条（节选）　自治州、县（市）人民政府应当建立文明行为表扬、奖励、扶助制度，对在文明行为促进工作和群众性精神文明创建中作出突出贡献的单位、集体、个人，按照相关规定给予表扬、奖励。
同一义务下的连续要求记录
-/
def check_73fb3fb68f61_25 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立文明行为表扬、奖励、扶助制度", "对在文明行为促进工作和群众性精神文明创建中作出突出贡献的单位、集体、个人", "按照相关规定给予表扬、奖励"]⟩
theorem rule_73fb3fb68f61_25 (e : Evidence) :
    complete check_73fb3fb68f61_25 e = true ↔ e.sameCase = true ∧ e.context check_73fb3fb68f61_25.subject = .yes ∧
      (∃ a ∈ check_73fb3fb68f61_25.actions, documented check_73fb3fb68f61_25 e a = true) ∧
      ∀ a ∈ check_73fb3fb68f61_25.actions, e.applicable a = .no ∨ documented check_73fb3fb68f61_25 e a = true :=
  complete_iff check_73fb3fb68f61_25 e
set_option maxRecDepth 4096 in
example : tests check_73fb3fb68f61_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第三条（节选）　自治州、县（市）人民政府应当加强对电动自行车管理工作的领导，加强数字、智能技术在电动自行车管理中的应用，提高电动自行车管理的信息化、智慧化水平。
同一义务下的连续要求记录
-/
def check_023a6a3a325c_3 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对电动自行车管理工作的领导", "加强数字、智能技术在电动自行车管理中的应用", "提高电动自行车管理的信息化、智慧化水平"]⟩
theorem rule_023a6a3a325c_3 (e : Evidence) :
    complete check_023a6a3a325c_3 e = true ↔ e.sameCase = true ∧ e.context check_023a6a3a325c_3.subject = .yes ∧
      (∃ a ∈ check_023a6a3a325c_3.actions, documented check_023a6a3a325c_3 e a = true) ∧
      ∀ a ∈ check_023a6a3a325c_3.actions, e.applicable a = .no ∨ documented check_023a6a3a325c_3 e a = true :=
  complete_iff check_023a6a3a325c_3 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第五条（节选）　自治州、县（市）人民政府及其相关部门应当宣传普及电动自行车相关法律法规知识，组织开展电动自行车安全教育，增强公众的安全意识和文明素养。
同一义务下的连续要求记录
-/
def check_023a6a3a325c_5 : Rule :=
  ⟨"自治州、县（市）人民政府及其相关部门", ["宣传普及电动自行车相关法律法规知识", "组织开展电动自行车安全教育", "增强公众的安全意识和文明素养"]⟩
theorem rule_023a6a3a325c_5 (e : Evidence) :
    complete check_023a6a3a325c_5 e = true ↔ e.sameCase = true ∧ e.context check_023a6a3a325c_5.subject = .yes ∧
      (∃ a ∈ check_023a6a3a325c_5.actions, documented check_023a6a3a325c_5 e a = true) ∧
      ∀ a ∈ check_023a6a3a325c_5.actions, e.applicable a = .no ∨ documented check_023a6a3a325c_5 e a = true :=
  complete_iff check_023a6a3a325c_5 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十条（节选）　电动自行车生产者、销售者应当对其生产、销售的电动自行车提供废旧蓄电池回收服务，并按照国家固体废物管理的相关规定处置废旧蓄电池。
同一义务下的连续要求记录
-/
def check_023a6a3a325c_10 : Rule :=
  ⟨"电动自行车生产者、销售者", ["对其生产、销售的电动自行车提供废旧蓄电池回收服务", "并按照国家固体废物管理的相关规定处置废旧蓄电池"]⟩
theorem rule_023a6a3a325c_10 (e : Evidence) :
    complete check_023a6a3a325c_10 e = true ↔ e.sameCase = true ∧ e.context check_023a6a3a325c_10.subject = .yes ∧
      (∃ a ∈ check_023a6a3a325c_10.actions, documented check_023a6a3a325c_10 e a = true) ∧
      ∀ a ∈ check_023a6a3a325c_10.actions, e.applicable a = .no ∨ documented check_023a6a3a325c_10 e a = true :=
  complete_iff check_023a6a3a325c_10 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十五条（节选）　已经登记的电动自行车应当在指定部位悬挂号牌，保持号牌清晰、完整。
同一义务下的连续要求记录
-/
def check_023a6a3a325c_15 : Rule :=
  ⟨"已经登记的电动自行车", ["在指定部位悬挂号牌", "保持号牌清晰、完整"]⟩
theorem rule_023a6a3a325c_15 (e : Evidence) :
    complete check_023a6a3a325c_15 e = true ↔ e.sameCase = true ∧ e.context check_023a6a3a325c_15.subject = .yes ∧
      (∃ a ∈ check_023a6a3a325c_15.actions, documented check_023a6a3a325c_15 e a = true) ∧
      ∀ a ∈ check_023a6a3a325c_15.actions, e.applicable a = .no ∨ documented check_023a6a3a325c_15 e a = true :=
  complete_iff check_023a6a3a325c_15 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
