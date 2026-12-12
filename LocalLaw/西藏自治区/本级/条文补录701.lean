import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第二条（节选）　各级人民政府应当重视和加强学习、使用和发展藏语文工作。
各级职责
-/
def check_530fdc978db8_2 : Rule := ⟨.localLevels, "各级人民政府", "重视和加强学习、使用和发展藏语文工作", false⟩
theorem rule_530fdc978db8_2 (xs : List Entry) :
    review check_530fdc978db8_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_530fdc978db8_2 x :=
  witness _ _
example : tests check_530fdc978db8_2 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十二条（节选）　县级以上人民政府应当推动乡镇政务服务信息平台建设，推进乡村政务服务事项一窗式办理，提高服务智能化、信息化、便利化水平。
县级以上职责
-/
def check_6de1e1ec983d_32 : Rule := ⟨.countyUp, "县级以上人民政府", "推动乡镇政务服务信息平台建设，推进乡村政务服务事项一窗式办理，提高服务智能化、信息化、便利化水平", false⟩
theorem rule_6de1e1ec983d_32 (xs : List Entry) :
    review check_6de1e1ec983d_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6de1e1ec983d_32 x :=
  witness _ _
example : tests check_6de1e1ec983d_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好人力资源市场管理的相关工作。
乡镇和街道职责
-/
def check_be873c80843f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好人力资源市场管理的相关工作", false⟩
theorem rule_be873c80843f_5 (xs : List Entry) :
    review check_be873c80843f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be873c80843f_5 x :=
  witness _ _
example : tests check_be873c80843f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十条（节选）　任何组织或者个人不得利用宗教阻扰、妨碍人民调解工作，危害社会公共利益或者侵犯当事人合法权益。
普遍禁止
-/
def check_396b79cd5006_10 : Rule := ⟨.publicActors, "任何组织或者个人", "利用宗教阻扰、妨碍人民调解工作，危害社会公共利益或者侵犯当事人合法权益", true⟩
theorem rule_396b79cd5006_10 (xs : List Entry) :
    review check_396b79cd5006_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_396b79cd5006_10 x :=
  witness _ _
example : tests check_396b79cd5006_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十三条（节选）　各级人民政府应当支持人民调解委员会配备一定数量的专职人民调解员，满足人民调解工作需要。
各级职责
-/
def check_396b79cd5006_23 : Rule := ⟨.localLevels, "各级人民政府", "支持人民调解委员会配备一定数量的专职人民调解员，满足人民调解工作需要", false⟩
theorem rule_396b79cd5006_23 (xs : List Entry) :
    review check_396b79cd5006_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_396b79cd5006_23 x :=
  witness _ _
example : tests check_396b79cd5006_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三十五条（节选）　县级以上人民政府应当推进政务服务事项入驻政务服务中心集中办理，实现政务服务事项在自治区行政区域内跨地（市）、县（区、市）办理。
县级以上职责
-/
def check_dcc6233eef38_35 : Rule := ⟨.countyUp, "县级以上人民政府", "推进政务服务事项入驻政务服务中心集中办理，实现政务服务事项在自治区行政区域内跨地（市）、县（区、市）办理", false⟩
theorem rule_dcc6233eef38_35 (xs : List Entry) :
    review check_dcc6233eef38_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcc6233eef38_35 x :=
  witness _ _
example : tests check_dcc6233eef38_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四条（节选）　县级以上人民政府应当加强对促进中小企业发展工作的领导，将促进中小企业发展纳入国民经济和社会发展规划，根据实际情况建立完善中小企业促进工作协调机制，协调解决中小企业发展中的重大问题。
县级以上职责
-/
def check_f0133d5db50e_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对促进中小企业发展工作的领导，将促进中小企业发展纳入国民经济和社会发展规划，根据实际情况建立完善中小企业促进工作协调机制，协调解决中小企业发展中的重大问题", false⟩
theorem rule_f0133d5db50e_4 (xs : List Entry) :
    review check_f0133d5db50e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_4 x :=
  witness _ _
example : tests check_f0133d5db50e_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第六条（节选）　县级以上人民政府发展改革、市场监督管理以及税务部门应当推进中小企业信用制度建设，建立社会化的信用信息征集与评价体系，建立完善企业信用档案，依托全国信用信息共享平台、国家企业信用信息公示系统、纳税服务平台等，实现中小企业信用信息查询、交流和共享的社会化。
县级以上职责
-/
def check_f0133d5db50e_6 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、市场监督管理以及税务部门", "推进中小企业信用制度建设，建立社会化的信用信息征集与评价体系，建立完善企业信用档案，依托全国信用信息共享平台、国家企业信用信息公示系统、纳税服务平台等，实现中小企业信用信息查询、交流和共享的社会化", false⟩
theorem rule_f0133d5db50e_6 (xs : List Entry) :
    review check_f0133d5db50e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_6 x :=
  witness _ _
example : tests check_f0133d5db50e_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第十一条（节选）　县级以上人民政府发展改革、财政以及税务部门应当按照各自职责，向社会公布并落实国家和自治区促进小型微型企业发展的行政事业性收费减免、财政奖励、税收优惠等政策，依法对符合条件的小型微型企业实行缓征、减征、免征企业所得税、增值税等措施，简化税费办理程序，指导和帮助中小企业享受优惠政策。
县级以上职责
-/
def check_f0133d5db50e_11 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政以及税务部门", "按照各自职责，向社会公布并落实国家和自治区促进小型微型企业发展的行政事业性收费减免、财政奖励、税收优惠等政策，依法对符合条件的小型微型企业实行缓征、减征、免征企业所得税、增值税等措施，简化税费办理程序，指导和帮助中小企业享受优惠政策", false⟩
theorem rule_f0133d5db50e_11 (xs : List Entry) :
    review check_f0133d5db50e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_11 x :=
  witness _ _
example : tests check_f0133d5db50e_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第十七条（节选）　县级以上人民政府有关部门应当培育中小企业上市资源，引导证券、会计、法律等专业服务机构为符合条件的中小企业上市挂牌、发行债券、实施股权融资提供指导和服务。
县级以上职责
-/
def check_f0133d5db50e_17 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "培育中小企业上市资源，引导证券、会计、法律等专业服务机构为符合条件的中小企业上市挂牌、发行债券、实施股权融资提供指导和服务", false⟩
theorem rule_f0133d5db50e_17 (xs : List Entry) :
    review check_f0133d5db50e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_17 x :=
  witness _ _
example : tests check_f0133d5db50e_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第三十一条（节选）　县级以上人民政府商务、市场监督管理等有关部门应当在法律咨询、知识产权保护、技术性贸易措施、产品认证、产业损害预警风险提示等方面为中小企业产品和服务出口提供指导和帮助，推动中小企业对外经济技术合作与交流。
县级以上职责
-/
def check_f0133d5db50e_31 : Rule := ⟨.countyUp, "县级以上人民政府商务、市场监督管理等有关部门", "在法律咨询、知识产权保护、技术性贸易措施、产品认证、产业损害预警风险提示等方面为中小企业产品和服务出口提供指导和帮助，推动中小企业对外经济技术合作与交流", false⟩
theorem rule_f0133d5db50e_31 (xs : List Entry) :
    review check_f0133d5db50e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_31 x :=
  witness _ _
example : tests check_f0133d5db50e_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十三条（节选）　县级以上人民政府有关部门应当在审计监管、绩效考核中查处和纠正机关、事业单位和大型企业拖欠中小企业账款的行为。
县级以上职责
-/
def check_f0133d5db50e_43 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在审计监管、绩效考核中查处和纠正机关、事业单位和大型企业拖欠中小企业账款的行为", false⟩
theorem rule_f0133d5db50e_43 (xs : List Entry) :
    review check_f0133d5db50e_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_43 x :=
  witness _ _
example : tests check_f0133d5db50e_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当建立和公开行政事业性收费目录清单、政府定价的经营服务性收费目录清单，并实行动态调整，规范对中小企业的收费行为。
县级以上职责
-/
def check_f0133d5db50e_45 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立和公开行政事业性收费目录清单、政府定价的经营服务性收费目录清单，并实行动态调整，规范对中小企业的收费行为", false⟩
theorem rule_f0133d5db50e_45 (xs : List Entry) :
    review check_f0133d5db50e_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0133d5db50e_45 x :=
  witness _ _
example : tests check_f0133d5db50e_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第七条（节选）　各级人民政府国土、建设、公安等部门应当在各自职责范围内协助交通主管部门做好公路工作。
各级职责
-/
def check_e82a8b2dd0b1_7 : Rule := ⟨.localLevels, "各级人民政府国土、建设、公安等部门", "在各自职责范围内协助交通主管部门做好公路工作", false⟩
theorem rule_e82a8b2dd0b1_7 (xs : List Entry) :
    review check_e82a8b2dd0b1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e82a8b2dd0b1_7 x :=
  witness _ _
example : tests check_e82a8b2dd0b1_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十八条（节选）　任何单位和个人不得在公路建设用地范围内抢建建筑物、地面构筑物，抢种农作物。
普遍禁止
-/
def check_e82a8b2dd0b1_48 : Rule := ⟨.publicActors, "任何单位和个人", "在公路建设用地范围内抢建建筑物、地面构筑物，抢种农作物", true⟩
theorem rule_e82a8b2dd0b1_48 (xs : List Entry) :
    review check_e82a8b2dd0b1_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e82a8b2dd0b1_48 x :=
  witness _ _
example : tests check_e82a8b2dd0b1_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十五条（节选）　任何单位和个人不得买卖、加工和随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_9996afb87eda_25 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工和随意弃置病死动物和病害动物产品", true⟩
theorem rule_9996afb87eda_25 (xs : List Entry) :
    review check_9996afb87eda_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9996afb87eda_25 x :=
  witness _ _
example : tests check_9996afb87eda_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第四条（节选）　任何单位和个人都应当采取有效措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性。
普遍义务
-/
def check_8ec04bb8721f_4 : Rule := ⟨.publicActors, "任何单位和个人都", "采取有效措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性", false⟩
theorem rule_8ec04bb8721f_4 (xs : List Entry) :
    review check_8ec04bb8721f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ec04bb8721f_4 x :=
  witness _ _
example : tests check_8ec04bb8721f_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第五条（节选）　县级以上人民政府应当加强固体废物污染环境防治工作，推进无废城市建设，及时协调解决固体废物污染环境防治工作中的重大问题，督促有关部门依法履行监督管理职责。
县级以上职责
-/
def check_8ec04bb8721f_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强固体废物污染环境防治工作，推进无废城市建设，及时协调解决固体废物污染环境防治工作中的重大问题，督促有关部门依法履行监督管理职责", false⟩
theorem rule_8ec04bb8721f_5 (xs : List Entry) :
    review check_8ec04bb8721f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ec04bb8721f_5 x :=
  witness _ _
example : tests check_8ec04bb8721f_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第十七条（节选）　各级人民政府及其有关部门应当做好生活垃圾分类收运处理的组织、宣传、引导等日常管理工作。
各级职责
-/
def check_8ec04bb8721f_17 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "做好生活垃圾分类收运处理的组织、宣传、引导等日常管理工作", false⟩
theorem rule_8ec04bb8721f_17 (xs : List Entry) :
    review check_8ec04bb8721f_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ec04bb8721f_17 x :=
  witness _ _
example : tests check_8ec04bb8721f_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十二条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_8ec04bb8721f_22 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_8ec04bb8721f_22 (xs : List Entry) :
    review check_8ec04bb8721f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ec04bb8721f_22 x :=
  witness _ _
example : tests check_8ec04bb8721f_22 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第二十七条（节选）　各级人民政府应当推进绿色矿山建设，加强矿山生态环境保护和矿山废弃地生态修复。
各级职责
-/
def check_a6481f2fc140_27 : Rule := ⟨.localLevels, "各级人民政府", "推进绿色矿山建设，加强矿山生态环境保护和矿山废弃地生态修复", false⟩
theorem rule_a6481f2fc140_27 (xs : List Entry) :
    review check_a6481f2fc140_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6481f2fc140_27 x :=
  witness _ _
example : tests check_a6481f2fc140_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第二十九条（节选）　县级以上人民政府及其发改、文化等相关部门应当发展具有民族特色的生态文化产业，扶持符合生态环境保护要求的民族传统产业。
县级以上职责
-/
def check_a6481f2fc140_29 : Rule := ⟨.countyUp, "县级以上人民政府及其发改、文化等相关部门", "发展具有民族特色的生态文化产业，扶持符合生态环境保护要求的民族传统产业", false⟩
theorem rule_a6481f2fc140_29 (xs : List Entry) :
    review check_a6481f2fc140_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6481f2fc140_29 x :=
  witness _ _
example : tests check_a6481f2fc140_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三十六条（节选）　各级人民政府应当加强城乡人居环境综合整治，推进城乡污水、垃圾治理和厕所革命，保护具有民族传统特色的生态村镇，建设绿色城镇、绿色村庄、绿色边境。
各级职责
-/
def check_a6481f2fc140_36 : Rule := ⟨.localLevels, "各级人民政府", "加强城乡人居环境综合整治，推进城乡污水、垃圾治理和厕所革命，保护具有民族传统特色的生态村镇，建设绿色城镇、绿色村庄、绿色边境", false⟩
theorem rule_a6481f2fc140_36 (xs : List Entry) :
    review check_a6481f2fc140_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6481f2fc140_36 x :=
  witness _ _
example : tests check_a6481f2fc140_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三十九条（节选）　各级人民政府及其相关部门应当组织开展生态文明主题宣传活动，动员全民参与生态文明建设。
各级职责
-/
def check_a6481f2fc140_39 : Rule := ⟨.localLevels, "各级人民政府及其相关部门", "组织开展生态文明主题宣传活动，动员全民参与生态文明建设", false⟩
theorem rule_a6481f2fc140_39 (xs : List Entry) :
    review check_a6481f2fc140_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6481f2fc140_39 x :=
  witness _ _
example : tests check_a6481f2fc140_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当建立群防群治、联防联控机制，创新驻社区单位、社区社会组织、社区居民、社区志愿者等参与社区治理的方式，制定社会力量参与社区治理激励措施，引导社会力量参与社区治理。
乡镇和街道职责
-/
def check_c4abc0ad9c84_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立群防群治、联防联控机制，创新驻社区单位、社区社会组织、社区居民、社区志愿者等参与社区治理的方式，制定社会力量参与社区治理激励措施，引导社会力量参与社区治理", false⟩
theorem rule_c4abc0ad9c84_19 (xs : List Entry) :
    review check_c4abc0ad9c84_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4abc0ad9c84_19 x :=
  witness _ _
example : tests check_c4abc0ad9c84_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第二十一条（节选）　各级人民政府应当加强公共文化服务体系建设，提升社区公共文化服务和文化产品供给能力，开展全民阅读等群众性文化文艺活动。
各级职责
-/
def check_c4abc0ad9c84_21 : Rule := ⟨.localLevels, "各级人民政府", "加强公共文化服务体系建设，提升社区公共文化服务和文化产品供给能力，开展全民阅读等群众性文化文艺活动", false⟩
theorem rule_c4abc0ad9c84_21 (xs : List Entry) :
    review check_c4abc0ad9c84_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4abc0ad9c84_21 x :=
  witness _ _
example : tests check_c4abc0ad9c84_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第二十三条（节选）　各级人民政府及有关部门应当完善居民利益诉求表达机制，依法受理居民来信来访，做好接诉即办工作，及时处理有关诉求，有效化解矛盾纠纷。
各级职责
-/
def check_c4abc0ad9c84_23 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "完善居民利益诉求表达机制，依法受理居民来信来访，做好接诉即办工作，及时处理有关诉求，有效化解矛盾纠纷", false⟩
theorem rule_c4abc0ad9c84_23 (xs : List Entry) :
    review check_c4abc0ad9c84_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4abc0ad9c84_23 x :=
  witness _ _
example : tests check_c4abc0ad9c84_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十五条（节选）　各级人民政府应当加强煤炭质量管理，鼓励使用优质煤炭。
各级职责
-/
def check_1c5e40ec8ca9_45 : Rule := ⟨.localLevels, "各级人民政府", "加强煤炭质量管理，鼓励使用优质煤炭", false⟩
theorem rule_1c5e40ec8ca9_45 (xs : List Entry) :
    review check_1c5e40ec8ca9_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c5e40ec8ca9_45 x :=
  witness _ _
example : tests check_1c5e40ec8ca9_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第八条（节选）　各级人民政府应当制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，将履行安全生产工作职责情况纳入年度述职内容，并定期组织安全生产教育和培训。
各级职责
-/
def check_c565314c7ae0_8 : Rule := ⟨.localLevels, "各级人民政府", "制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，将履行安全生产工作职责情况纳入年度述职内容，并定期组织安全生产教育和培训", false⟩
theorem rule_c565314c7ae0_8 (xs : List Entry) :
    review check_c565314c7ae0_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c565314c7ae0_8 x :=
  witness _ _
example : tests check_c565314c7ae0_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第五十六条（节选）　县级以上人民政府应当根据本行政区域可能发生的生产安全事故的特点和危害，在重点行业、领域建立或者依托有条件的生产经营单位建立应急救援基地和专业应急救援队伍，增强应急救援处置能力，加强应急救援资源共享。
县级以上职责
-/
def check_c565314c7ae0_56 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本行政区域可能发生的生产安全事故的特点和危害，在重点行业、领域建立或者依托有条件的生产经营单位建立应急救援基地和专业应急救援队伍，增强应急救援处置能力，加强应急救援资源共享", false⟩
theorem rule_c565314c7ae0_56 (xs : List Entry) :
    review check_c565314c7ae0_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c565314c7ae0_56 x :=
  witness _ _
example : tests check_c565314c7ae0_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六条（节选）　县级以上人民政府应当加强宗教工作，建立健全宗教工作体制机制，属地管理、分级负责，保障工作力量和必要的工作条件，协调处理宗教工作中的重大事项、重要问题。
县级以上职责
-/
def check_72b689561d53_6 : Rule := ⟨.countyUp, "县级以上人民政府", "加强宗教工作，建立健全宗教工作体制机制，属地管理、分级负责，保障工作力量和必要的工作条件，协调处理宗教工作中的重大事项、重要问题", false⟩
theorem rule_72b689561d53_6 (xs : List Entry) :
    review check_72b689561d53_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b689561d53_6 x :=
  witness _ _
example : tests check_72b689561d53_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十四条（节选）　任何组织或者个人不得编辑、制作、复制、运送、销售、散发、传播和张贴非法出版、非法编印或者非法入境的宗教出版物、宗教宣传品。
普遍禁止
-/
def check_72b689561d53_44 : Rule := ⟨.publicActors, "任何组织或者个人", "编辑、制作、复制、运送、销售、散发、传播和张贴非法出版、非法编印或者非法入境的宗教出版物、宗教宣传品", true⟩
theorem rule_72b689561d53_44 (xs : List Entry) :
    review check_72b689561d53_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b689561d53_44 x :=
  witness _ _
example : tests check_72b689561d53_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十条（节选）　县级以上人民政府财政等部门应当定期组织开展宗教活动场所财务人员业务培训，提升财务管理能力。
县级以上职责
-/
def check_72b689561d53_50 : Rule := ⟨.countyUp, "县级以上人民政府财政等部门", "定期组织开展宗教活动场所财务人员业务培训，提升财务管理能力", false⟩
theorem rule_72b689561d53_50 (xs : List Entry) :
    review check_72b689561d53_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b689561d53_50 x :=
  witness _ _
example : tests check_72b689561d53_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十二条（节选）　各级人民政府、宗教事务部门及其他有关部门应当面向宗教团体、宗教院校和宗教活动场所开展宪法、法律、法规、规章和政策宣传教育。
各级职责
-/
def check_72b689561d53_62 : Rule := ⟨.localLevels, "各级人民政府、宗教事务部门及其他有关部门", "面向宗教团体、宗教院校和宗教活动场所开展宪法、法律、法规、规章和政策宣传教育", false⟩
theorem rule_72b689561d53_62 (xs : List Entry) :
    review check_72b689561d53_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b689561d53_62 x :=
  witness _ _
example : tests check_72b689561d53_62 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十三条（节选）　各级人民政府应当发挥网格化社会治理机制作用，定期排查宗教活动场所建筑、施工、消防、设施设备、文物保护以及宗教活动等安全风险隐患，依法调解宗教领域矛盾纠纷，防范、处置宗教领域突发事件，推进宗教事务依法管理、民主管理、社会化管理。
各级职责
-/
def check_72b689561d53_63 : Rule := ⟨.localLevels, "各级人民政府", "发挥网格化社会治理机制作用，定期排查宗教活动场所建筑、施工、消防、设施设备、文物保护以及宗教活动等安全风险隐患，依法调解宗教领域矛盾纠纷，防范、处置宗教领域突发事件，推进宗教事务依法管理、民主管理、社会化管理", false⟩
theorem rule_72b689561d53_63 (xs : List Entry) :
    review check_72b689561d53_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b689561d53_63 x :=
  witness _ _
example : tests check_72b689561d53_63 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四条（节选）　县级以上人民政府发改委、财政、建设、公安、文化、卫生等有关部门应当在各自的职责范围内负责义务教育实施工作。
县级以上职责
-/
def check_b7c3d480147a_4 : Rule := ⟨.countyUp, "县级以上人民政府发改委、财政、建设、公安、文化、卫生等有关部门", "在各自的职责范围内负责义务教育实施工作", false⟩
theorem rule_b7c3d480147a_4 (xs : List Entry) :
    review check_b7c3d480147a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7c3d480147a_4 x :=
  witness _ _
example : tests check_b7c3d480147a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第十七条（节选）　任何组织和个人不得非法占有、使用、处分学校财产。
普遍禁止
-/
def check_b7c3d480147a_17 : Rule := ⟨.publicActors, "任何组织和个人", "非法占有、使用、处分学校财产", true⟩
theorem rule_b7c3d480147a_17 (xs : List Entry) :
    review check_b7c3d480147a_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7c3d480147a_17 x :=
  witness _ _
example : tests check_b7c3d480147a_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十七条（节选）　任何组织和个人不得向学校非法收取或者摊派费用。
普遍禁止
-/
def check_b7c3d480147a_47 : Rule := ⟨.publicActors, "任何组织和个人", "向学校非法收取或者摊派费用", true⟩
theorem rule_b7c3d480147a_47 (xs : List Entry) :
    review check_b7c3d480147a_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7c3d480147a_47 x :=
  witness _ _
example : tests check_b7c3d480147a_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第五条（节选）　县级以上人民政府应当将人民防空建设纳入国民经济和社会发展计划。
县级以上职责
-/
def check_06ea8b6e57bf_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将人民防空建设纳入国民经济和社会发展计划", false⟩
theorem rule_06ea8b6e57bf_5 (xs : List Entry) :
    review check_06ea8b6e57bf_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06ea8b6e57bf_5 x :=
  witness _ _
example : tests check_06ea8b6e57bf_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十一条（节选）　县级以上人民政府科学技术行政部门和其他有关部门应当根据职责分工，为企业获取所需的科技成果提供帮助和支持。
县级以上职责
-/
def check_62a7c8aac3fc_21 : Rule := ⟨.countyUp, "县级以上人民政府科学技术行政部门和其他有关部门", "根据职责分工，为企业获取所需的科技成果提供帮助和支持", false⟩
theorem rule_62a7c8aac3fc_21 (xs : List Entry) :
    review check_62a7c8aac3fc_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62a7c8aac3fc_21 x :=
  witness _ _
example : tests check_62a7c8aac3fc_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十九条（节选）　任何单位或者个人不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_758e72528b0c_39 : Rule := ⟨.publicActors, "任何单位或者个人", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_758e72528b0c_39 (xs : List Entry) :
    review check_758e72528b0c_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_758e72528b0c_39 x :=
  witness _ _
example : tests check_758e72528b0c_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当为农牧民专业合作社的设立、发展以及生产经营提供便利和服务。
乡镇和街道职责
-/
def check_d65b11640eb8_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为农牧民专业合作社的设立、发展以及生产经营提供便利和服务", false⟩
theorem rule_d65b11640eb8_3 (xs : List Entry) :
    review check_d65b11640eb8_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d65b11640eb8_3 x :=
  witness _ _
example : tests check_d65b11640eb8_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十二条（节选）　县级以上人民政府应当每年向本级人大常委会报告国有资产管理情况。
县级以上职责
-/
def check_f88e84215aea_22 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向本级人大常委会报告国有资产管理情况", false⟩
theorem rule_f88e84215aea_22 (xs : List Entry) :
    review check_f88e84215aea_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f88e84215aea_22 x :=
  witness _ _
example : tests check_f88e84215aea_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十三条（节选）　县级以上人民政府应当每年向本级人大常委会报告政府债务的规模、结构、用途、风险和偿还计划等情况。
县级以上职责
-/
def check_f88e84215aea_23 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向本级人大常委会报告政府债务的规模、结构、用途、风险和偿还计划等情况", false⟩
theorem rule_f88e84215aea_23 (xs : List Entry) :
    review check_f88e84215aea_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f88e84215aea_23 x :=
  witness _ _
example : tests check_f88e84215aea_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第五条（节选）　村（居）民委员会应当协助人民政府以及有关部门做好国家安全风险防控、应急处置和宣传教育等工作。
村居委员会职责
-/
def check_c64de994d8bc_5 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府以及有关部门做好国家安全风险防控、应急处置和宣传教育等工作", false⟩
theorem rule_c64de994d8bc_5 (xs : List Entry) :
    review check_c64de994d8bc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64de994d8bc_5 x :=
  witness _ _
example : tests check_c64de994d8bc_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十四条（节选）　各级人民政府应当依法组织实施重要目标保护措施。
各级职责
-/
def check_c64de994d8bc_34 : Rule := ⟨.localLevels, "各级人民政府", "依法组织实施重要目标保护措施", false⟩
theorem rule_c64de994d8bc_34 (xs : List Entry) :
    review check_c64de994d8bc_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64de994d8bc_34 x :=
  witness _ _
example : tests check_c64de994d8bc_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第七条（节选）　各级人民政府、有关部门应当加强土地管理有关法律法规的宣传教育，引导全社会树立珍惜土地、节约用地、保护耕地的意识和绿色发展理念。
各级职责
-/
def check_b0e19c782bc7_7 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "加强土地管理有关法律法规的宣传教育，引导全社会树立珍惜土地、节约用地、保护耕地的意识和绿色发展理念", false⟩
theorem rule_b0e19c782bc7_7 (xs : List Entry) :
    review check_b0e19c782bc7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0e19c782bc7_7 x :=
  witness _ _
example : tests check_b0e19c782bc7_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三条（节选）　县级以上人民政府有关部门应当按照各自的职责，保障妇女的合法权益。
县级以上职责
-/
def check_c06d4353a3e2_3 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自的职责，保障妇女的合法权益", false⟩
theorem rule_c06d4353a3e2_3 (xs : List Entry) :
    review check_c06d4353a3e2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c06d4353a3e2_3 x :=
  witness _ _
example : tests check_c06d4353a3e2_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十条（节选）　县级以上人民政府其他有关部门应当在各自职责范围内做好促进就业工作。
县级以上职责
-/
def check_c2c340bb3ca0_10 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自职责范围内做好促进就业工作", false⟩
theorem rule_c2c340bb3ca0_10 (xs : List Entry) :
    review check_c2c340bb3ca0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c340bb3ca0_10 x :=
  witness _ _
example : tests check_c2c340bb3ca0_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十七条（节选）　任何单位和个人不得对农牧区劳动者在扶持政策、公共就业服务和职业中介活动等方面设置歧视性限制。
普遍禁止
-/
def check_c2c340bb3ca0_37 : Rule := ⟨.publicActors, "任何单位和个人", "对农牧区劳动者在扶持政策、公共就业服务和职业中介活动等方面设置歧视性限制", true⟩
theorem rule_c2c340bb3ca0_37 (xs : List Entry) :
    review check_c2c340bb3ca0_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c340bb3ca0_37 x :=
  witness _ _
example : tests check_c2c340bb3ca0_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第四十六条（节选）　县级以上人民政府财政、人力资源和社会保障行政部门应当按照国家有关就业专项资金管理规定，设立就业专项资金财政专户，建立健全财务管理制度，及时审核、拨付就业专项资金。
县级以上职责
-/
def check_c2c340bb3ca0_46 : Rule := ⟨.countyUp, "县级以上人民政府财政、人力资源和社会保障行政部门", "按照国家有关就业专项资金管理规定，设立就业专项资金财政专户，建立健全财务管理制度，及时审核、拨付就业专项资金", false⟩
theorem rule_c2c340bb3ca0_46 (xs : List Entry) :
    review check_c2c340bb3ca0_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c340bb3ca0_46 x :=
  witness _ _
example : tests check_c2c340bb3ca0_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第五十二条（节选）　县级以上人民政府应当加大对职业技能培训的投入。
县级以上职责
-/
def check_c2c340bb3ca0_52 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对职业技能培训的投入", false⟩
theorem rule_c2c340bb3ca0_52 (xs : List Entry) :
    review check_c2c340bb3ca0_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c340bb3ca0_52 x :=
  witness _ _
example : tests check_c2c340bb3ca0_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第五十六条（节选）　县级以上人民政府应当对失业人员、复员退伍军人、高校毕业生以及进城就业的农牧区劳动者，开展针对性、实用性和有效性的职业技能培训。
县级以上职责
-/
def check_c2c340bb3ca0_56 : Rule := ⟨.countyUp, "县级以上人民政府", "对失业人员、复员退伍军人、高校毕业生以及进城就业的农牧区劳动者，开展针对性、实用性和有效性的职业技能培训", false⟩
theorem rule_c2c340bb3ca0_56 (xs : List Entry) :
    review check_c2c340bb3ca0_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c340bb3ca0_56 x :=
  witness _ _
example : tests check_c2c340bb3ca0_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第六十七条（节选）　县级以上人民政府财政、人力资源和社会保障行政部门应当依法对就业专项资金的管理和使用情况进行监督检查。
县级以上职责
-/
def check_c2c340bb3ca0_67 : Rule := ⟨.countyUp, "县级以上人民政府财政、人力资源和社会保障行政部门", "依法对就业专项资金的管理和使用情况进行监督检查", false⟩
theorem rule_c2c340bb3ca0_67 (xs : List Entry) :
    review check_c2c340bb3ca0_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c340bb3ca0_67 x :=
  witness _ _
example : tests check_c2c340bb3ca0_67 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十五条（节选）　任何组织和个人不得以任何理由将工会经费作为所在单位财产冻结、查封或用于清偿债务。
普遍禁止
-/
def check_6b3e1c481ee2_35 : Rule := ⟨.publicActors, "任何组织和个人", "以任何理由将工会经费作为所在单位财产冻结、查封或用于清偿债务", true⟩
theorem rule_6b3e1c481ee2_35 (xs : List Entry) :
    review check_6b3e1c481ee2_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b3e1c481ee2_35 x :=
  witness _ _
example : tests check_6b3e1c481ee2_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十三条（节选）　任何组织和个人不得泄露遭受性侵害、性骚扰的未成年人个人隐私及其家庭信息。
普遍禁止
-/
def check_4bf38e4a815f_33 : Rule := ⟨.publicActors, "任何组织和个人", "泄露遭受性侵害、性骚扰的未成年人个人隐私及其家庭信息", true⟩
theorem rule_4bf38e4a815f_33 (xs : List Entry) :
    review check_4bf38e4a815f_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bf38e4a815f_33 x :=
  witness _ _
example : tests check_4bf38e4a815f_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十二条（节选）　各级人民政府、有关部门应当保障校园安全，监督指导学校、幼儿园、婴幼儿照护服务机构、校外培训机构等单位落实安全责任，建立突发事件的报告、处置和协调机制。
各级职责
-/
def check_4bf38e4a815f_52 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "保障校园安全，监督指导学校、幼儿园、婴幼儿照护服务机构、校外培训机构等单位落实安全责任，建立突发事件的报告、处置和协调机制", false⟩
theorem rule_4bf38e4a815f_52 (xs : List Entry) :
    review check_4bf38e4a815f_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bf38e4a815f_52 x :=
  witness _ _
example : tests check_4bf38e4a815f_52 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十六条（节选）　各级人民政府、有关部门应当采取措施，防止未成年人因虫草采集、菌类采摘等原因失学、辍学、旷课。
各级职责
-/
def check_4bf38e4a815f_56 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取措施，防止未成年人因虫草采集、菌类采摘等原因失学、辍学、旷课", false⟩
theorem rule_4bf38e4a815f_56 (xs : List Entry) :
    review check_4bf38e4a815f_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bf38e4a815f_56 x :=
  witness _ _
example : tests check_4bf38e4a815f_56 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处应当根据经济和社会发展实际，设立综合档案室或者指定专人负责档案工作，协助人民政府档案行政部门对所属单位和辖区内的村（居）民委员会档案工作进行监督、指导。
乡镇和街道职责
-/
def check_2baa97a9bbce_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据经济和社会发展实际，设立综合档案室或者指定专人负责档案工作，协助人民政府档案行政部门对所属单位和辖区内的村（居）民委员会档案工作进行监督、指导", false⟩
theorem rule_2baa97a9bbce_14 (xs : List Entry) :
    review check_2baa97a9bbce_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2baa97a9bbce_14 x :=
  witness _ _
example : tests check_2baa97a9bbce_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第七条（节选）　各级人民政府应当保障森林生态保护修复的投入，促进林业发展。
各级职责
-/
def check_e48b5233847f_7 : Rule := ⟨.localLevels, "各级人民政府", "保障森林生态保护修复的投入，促进林业发展", false⟩
theorem rule_e48b5233847f_7 (xs : List Entry) :
    review check_e48b5233847f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e48b5233847f_7 x :=
  witness _ _
example : tests check_e48b5233847f_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第十二条（节选）　县级以上人民政府自然资源、林业草原主管部门应当按照国家有关规定组织开展森林资源现状及变化情况调查、监测和评价工作。
县级以上职责
-/
def check_e48b5233847f_12 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、林业草原主管部门", "按照国家有关规定组织开展森林资源现状及变化情况调查、监测和评价工作", false⟩
theorem rule_e48b5233847f_12 (xs : List Entry) :
    review check_e48b5233847f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e48b5233847f_12 x :=
  witness _ _
example : tests check_e48b5233847f_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十六条（节选）　各级人民政府应当创新全民义务植树活动形式，组织各行各业和城乡居民科学造林绿化。
各级职责
-/
def check_e48b5233847f_26 : Rule := ⟨.localLevels, "各级人民政府", "创新全民义务植树活动形式，组织各行各业和城乡居民科学造林绿化", false⟩
theorem rule_e48b5233847f_26 (xs : List Entry) :
    review check_e48b5233847f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e48b5233847f_26 x :=
  witness _ _
example : tests check_e48b5233847f_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十五条（节选）　县级以上人民政府应当有计划地组织加强公益林建设，实施严格保护，监督指导林业经营者和其他林权权利人开展公益林管护、经营。
县级以上职责
-/
def check_e48b5233847f_35 : Rule := ⟨.countyUp, "县级以上人民政府", "有计划地组织加强公益林建设，实施严格保护，监督指导林业经营者和其他林权权利人开展公益林管护、经营", false⟩
theorem rule_e48b5233847f_35 (xs : List Entry) :
    review check_e48b5233847f_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e48b5233847f_35 x :=
  witness _ _
example : tests check_e48b5233847f_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十七条（节选）　县级以上人民政府林业草原主管部门应当优化政务服务措施，方便申请人办理采伐许可证。
县级以上职责
-/
def check_e48b5233847f_37 : Rule := ⟨.countyUp, "县级以上人民政府林业草原主管部门", "优化政务服务措施，方便申请人办理采伐许可证", false⟩
theorem rule_e48b5233847f_37 (xs : List Entry) :
    review check_e48b5233847f_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e48b5233847f_37 x :=
  witness _ _
example : tests check_e48b5233847f_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二十条（节选）　各级人民政府和有关部门应当积极帮助、指导残疾人家庭康复活动。
各级职责
-/
def check_1dfd55235607_20 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "积极帮助、指导残疾人家庭康复活动", false⟩
theorem rule_1dfd55235607_20 (xs : List Entry) :
    review check_1dfd55235607_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1dfd55235607_20 x :=
  witness _ _
example : tests check_1dfd55235607_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二十一条（节选）　县级以上人民政府应当优先开展零至六岁残疾儿童抢救性康复工作，逐步实现免费康复。
县级以上职责
-/
def check_1dfd55235607_21 : Rule := ⟨.countyUp, "县级以上人民政府", "优先开展零至六岁残疾儿童抢救性康复工作，逐步实现免费康复", false⟩
theorem rule_1dfd55235607_21 (xs : List Entry) :
    review check_1dfd55235607_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1dfd55235607_21 x :=
  witness _ _
example : tests check_1dfd55235607_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十二条（节选）　县级以上人民政府应当划定饮用水水源保护区，设置明显标志，并予以公告。
县级以上职责
-/
def check_2a384ddce6c1_32 : Rule := ⟨.countyUp, "县级以上人民政府", "划定饮用水水源保护区，设置明显标志，并予以公告", false⟩
theorem rule_2a384ddce6c1_32 (xs : List Entry) :
    review check_2a384ddce6c1_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a384ddce6c1_32 x :=
  witness _ _
example : tests check_2a384ddce6c1_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十八条（节选）　县级以上人民政府水行政主管部门应当加强对地下水开发、利用的监督管理。
县级以上职责
-/
def check_2a384ddce6c1_38 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "加强对地下水开发、利用的监督管理", false⟩
theorem rule_2a384ddce6c1_38 (xs : List Entry) :
    review check_2a384ddce6c1_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a384ddce6c1_38 x :=
  witness _ _
example : tests check_2a384ddce6c1_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十七条（节选）　县级以上人民政府渔业行政主管部门应当加强向开放水域投放水生生物的监督指导。
县级以上职责
-/
def check_aa2f8c3a4e9c_27 : Rule := ⟨.countyUp, "县级以上人民政府渔业行政主管部门", "加强向开放水域投放水生生物的监督指导", false⟩
theorem rule_aa2f8c3a4e9c_27 (xs : List Entry) :
    review check_aa2f8c3a4e9c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa2f8c3a4e9c_27 x :=
  witness _ _
example : tests check_aa2f8c3a4e9c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照有关规定，做好本辖区畜牧业发展工作。
乡镇和街道职责
-/
def check_ba9b2324490a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定，做好本辖区畜牧业发展工作", false⟩
theorem rule_ba9b2324490a_5 (xs : List Entry) :
    review check_ba9b2324490a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba9b2324490a_5 x :=
  witness _ _
example : tests check_ba9b2324490a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第三十一条（节选）　县级以上人民政府应当引导农牧民合理配置载畜量，科学利用天然草原，主动参与草原生态保护和建设。
县级以上职责
-/
def check_ba9b2324490a_31 : Rule := ⟨.countyUp, "县级以上人民政府", "引导农牧民合理配置载畜量，科学利用天然草原，主动参与草原生态保护和建设", false⟩
theorem rule_ba9b2324490a_31 (xs : List Entry) :
    review check_ba9b2324490a_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba9b2324490a_31 x :=
  witness _ _
example : tests check_ba9b2324490a_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第七条（节选）　县级以上人民政府农业农村、林业和草原主管部门应当加强种子科学知识的普及和相关法律、法规的宣传，提高种子生产经营者、使用者的法律意识，营造现代种业发展的良好法治氛围。
县级以上职责
-/
def check_ff32757226c4_7 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原主管部门", "加强种子科学知识的普及和相关法律、法规的宣传，提高种子生产经营者、使用者的法律意识，营造现代种业发展的良好法治氛围", false⟩
theorem rule_ff32757226c4_7 (xs : List Entry) :
    review check_ff32757226c4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff32757226c4_7 x :=
  witness _ _
example : tests check_ff32757226c4_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十一条（节选）　县级以上人民政府农业农村、林业和草原主管部门应当加强种质资源库、种质资源保护区和种质资源保护地的管护，保障种质资源安全。
县级以上职责
-/
def check_ff32757226c4_11 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原主管部门", "加强种质资源库、种质资源保护区和种质资源保护地的管护，保障种质资源安全", false⟩
theorem rule_ff32757226c4_11 (xs : List Entry) :
    review check_ff32757226c4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff32757226c4_11 x :=
  witness _ _
example : tests check_ff32757226c4_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十四条（节选）　县级以上人民政府农业农村、林业和草原主管部门应当加强本地优势特色农作物、林木、草的科技成果转化和新品种的示范推广。
县级以上职责
-/
def check_ff32757226c4_14 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原主管部门", "加强本地优势特色农作物、林木、草的科技成果转化和新品种的示范推广", false⟩
theorem rule_ff32757226c4_14 (xs : List Entry) :
    review check_ff32757226c4_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff32757226c4_14 x :=
  witness _ _
example : tests check_ff32757226c4_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二十三条（节选）　县级以上人民政府农业农村、林业和草原主管部门应当加强对审定、登记、认定品种的监督检查，建立品种可追溯制度，履行对品种申请者和品种测试、试验机构的监管责任，保证消费安全和用种安全。
县级以上职责
-/
def check_ff32757226c4_23 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原主管部门", "加强对审定、登记、认定品种的监督检查，建立品种可追溯制度，履行对品种申请者和品种测试、试验机构的监管责任，保证消费安全和用种安全", false⟩
theorem rule_ff32757226c4_23 (xs : List Entry) :
    review check_ff32757226c4_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff32757226c4_23 x :=
  witness _ _
example : tests check_ff32757226c4_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十四条（节选）　县级以上人民政府农业农村、林业和草原主管部门应当加强本行政区域内的转基因农作物、林木、草种子安全性的监督管理。
县级以上职责
-/
def check_ff32757226c4_34 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原主管部门", "加强本行政区域内的转基因农作物、林木、草种子安全性的监督管理", false⟩
theorem rule_ff32757226c4_34 (xs : List Entry) :
    review check_ff32757226c4_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff32757226c4_34 x :=
  witness _ _
example : tests check_ff32757226c4_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十六条（节选）　县级以上人民政府农业农村、林业和草原主管部门应当加强种子质量监督检查，制定并组织实施本行政区域内的种子质量监督检查计划，打击生产经营假、劣种子的违法行为，保障农业、林草业用种安全。
县级以上职责
-/
def check_ff32757226c4_36 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原主管部门", "加强种子质量监督检查，制定并组织实施本行政区域内的种子质量监督检查计划，打击生产经营假、劣种子的违法行为，保障农业、林草业用种安全", false⟩
theorem rule_ff32757226c4_36 (xs : List Entry) :
    review check_ff32757226c4_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff32757226c4_36 x :=
  witness _ _
example : tests check_ff32757226c4_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第八条（节选）　任何单位和个人不得截留、挪用科普经费。
普遍禁止
-/
def check_e2d48b415f45_8 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用科普经费", true⟩
theorem rule_e2d48b415f45_8 (xs : List Entry) :
    review check_e2d48b415f45_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2d48b415f45_8 x :=
  witness _ _
example : tests check_e2d48b415f45_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当在同等条件下优先支持企业牵头承担利用财政性资金设立、具有市场应用前景的科学技术计划项目。
县级以上职责
-/
def check_54079843570b_23 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "在同等条件下优先支持企业牵头承担利用财政性资金设立、具有市场应用前景的科学技术计划项目", false⟩
theorem rule_54079843570b_23 (xs : List Entry) :
    review check_54079843570b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54079843570b_23 x :=
  witness _ _
example : tests check_54079843570b_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当根据本地区产业特点，探索以科技创新为核心的发展模式，推广新型产学研用合作模式，提升区域创新能力，建设创新型城市和创新型县（区、市）。
县级以上职责
-/
def check_54079843570b_42 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "根据本地区产业特点，探索以科技创新为核心的发展模式，推广新型产学研用合作模式，提升区域创新能力，建设创新型城市和创新型县（区、市）", false⟩
theorem rule_54079843570b_42 (xs : List Entry) :
    review check_54079843570b_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54079843570b_42 x :=
  witness _ _
example : tests check_54079843570b_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十一条（节选）　县级以上人民政府科学技术、财政等部门应当完善财政性科学技术资金绩效管理制度，提高资金配置效率和使用效益，避免重复投入和低效投入。
县级以上职责
-/
def check_54079843570b_51 : Rule := ⟨.countyUp, "县级以上人民政府科学技术、财政等部门", "完善财政性科学技术资金绩效管理制度，提高资金配置效率和使用效益，避免重复投入和低效投入", false⟩
theorem rule_54079843570b_51 (xs : List Entry) :
    review check_54079843570b_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54079843570b_51 x :=
  witness _ _
example : tests check_54079843570b_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十二条（节选）　县级以上人民政府科学技术行政部门应当加强对利用财政性资金设立的科学技术计划项目申报、评审、立项、执行和验收的管理，强化科研项目资金协调、评估、绩效评价、监管。
县级以上职责
-/
def check_54079843570b_52 : Rule := ⟨.countyUp, "县级以上人民政府科学技术行政部门", "加强对利用财政性资金设立的科学技术计划项目申报、评审、立项、执行和验收的管理，强化科研项目资金协调、评估、绩效评价、监管", false⟩
theorem rule_54079843570b_52 (xs : List Entry) :
    review check_54079843570b_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54079843570b_52 x :=
  witness _ _
example : tests check_54079843570b_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第二十八条（节选）　县级以上人民政府应当支持红十字会在易发生意外伤害的教育、公共安全等领域以及交通运输、矿山、建筑、电力等行业中开展应急救护培训。
县级以上职责
-/
def check_6a78d5be8e88_28 : Rule := ⟨.countyUp, "县级以上人民政府", "支持红十字会在易发生意外伤害的教育、公共安全等领域以及交通运输、矿山、建筑、电力等行业中开展应急救护培训", false⟩
theorem rule_6a78d5be8e88_28 (xs : List Entry) :
    review check_6a78d5be8e88_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a78d5be8e88_28 x :=
  witness _ _
example : tests check_6a78d5be8e88_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第十一条（节选）　县级以上人民政府统计机构应当公布统计违法行为的举报方式和途径。
县级以上职责
-/
def check_e43192586c54_11 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "公布统计违法行为的举报方式和途径", false⟩
theorem rule_e43192586c54_11 (xs : List Entry) :
    review check_e43192586c54_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e43192586c54_11 x :=
  witness _ _
example : tests check_e43192586c54_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二十二条（节选）　县级以上人民政府统计机构应当依法责令停止有关统计调查活动。
县级以上职责
-/
def check_e43192586c54_22 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "依法责令停止有关统计调查活动", false⟩
theorem rule_e43192586c54_22 (xs : List Entry) :
    review check_e43192586c54_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e43192586c54_22 x :=
  witness _ _
example : tests check_e43192586c54_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二十九条（节选）　县级以上人民政府有关部门应当及时向本级人民政府统计机构提供统计所需的行政记录资料和国民经济核算所需的财务资料、财政资料、金融资料、税收资料及其他资料。
县级以上职责
-/
def check_e43192586c54_29 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "及时向本级人民政府统计机构提供统计所需的行政记录资料和国民经济核算所需的财务资料、财政资料、金融资料、税收资料及其他资料", false⟩
theorem rule_e43192586c54_29 (xs : List Entry) :
    review check_e43192586c54_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e43192586c54_29 x :=
  witness _ _
example : tests check_e43192586c54_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十五条（节选）　各级人民政府应当结合本地实际，将老年服务设施、福利设施和活动场所的建设，纳入城镇建设规划，并组织实施。
各级职责
-/
def check_d526e8aaf9ea_15 : Rule := ⟨.localLevels, "各级人民政府", "结合本地实际，将老年服务设施、福利设施和活动场所的建设，纳入城镇建设规划，并组织实施", false⟩
theorem rule_d526e8aaf9ea_15 (xs : List Entry) :
    review check_d526e8aaf9ea_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d526e8aaf9ea_15 x :=
  witness _ _
example : tests check_d526e8aaf9ea_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十七条（节选）　各级人民政府应当实行基本草原保护制度，草畜平衡制度，禁牧、休牧和轮牧制度。
各级职责
-/
def check_8d22e6f31869_27 : Rule := ⟨.localLevels, "各级人民政府", "实行基本草原保护制度，草畜平衡制度，禁牧、休牧和轮牧制度", false⟩
theorem rule_8d22e6f31869_27 (xs : List Entry) :
    review check_8d22e6f31869_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d22e6f31869_27 x :=
  witness _ _
example : tests check_8d22e6f31869_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十五条（节选）　任何单位和个人不得阻挠、抗拒或以煽动群体闹事等其他方式妨碍草原监督检查人员依法执行公务。
普遍禁止
-/
def check_8d22e6f31869_45 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠、抗拒或以煽动群体闹事等其他方式妨碍草原监督检查人员依法执行公务", true⟩
theorem rule_8d22e6f31869_45 (xs : List Entry) :
    review check_8d22e6f31869_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d22e6f31869_45 x :=
  witness _ _
example : tests check_8d22e6f31869_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第三十条（节选）　县级以上人民政府应当保证防洪规划和年度计划所需的资金。
县级以上职责
-/
def check_ccf0a55f88fc_30 : Rule := ⟨.countyUp, "县级以上人民政府", "保证防洪规划和年度计划所需的资金", false⟩
theorem rule_ccf0a55f88fc_30 (xs : List Entry) :
    review check_ccf0a55f88fc_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccf0a55f88fc_30 x :=
  witness _ _
example : tests check_ccf0a55f88fc_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十二条（节选）　县级以上人民政府有关部门应当及时无偿提供编制防震减灾规划需要的相关资料。
县级以上职责
-/
def check_c8a4fd7ea7a5_12 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "及时无偿提供编制防震减灾规划需要的相关资料", false⟩
theorem rule_c8a4fd7ea7a5_12 (xs : List Entry) :
    review check_c8a4fd7ea7a5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_12 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十一条（节选）　任何单位和个人不得编造、散布地震预测意见、地震谣言和地震虚假信息。
普遍禁止
-/
def check_c8a4fd7ea7a5_31 : Rule := ⟨.publicActors, "任何单位和个人", "编造、散布地震预测意见、地震谣言和地震虚假信息", true⟩
theorem rule_c8a4fd7ea7a5_31 (xs : List Entry) :
    review check_c8a4fd7ea7a5_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_31 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十五条（节选）　县级以上人民政府应当组织有关部门开展地震活动断层探测，为编制和修订土地利用总体规划和城乡规划提供依据。
县级以上职责
-/
def check_c8a4fd7ea7a5_35 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门开展地震活动断层探测，为编制和修订土地利用总体规划和城乡规划提供依据", false⟩
theorem rule_c8a4fd7ea7a5_35 (xs : List Entry) :
    review check_c8a4fd7ea7a5_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_35 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十九条（节选）　县级以上人民政府抗震救灾指挥机构应当公告地震可能影响的范围和程度，组织有关部门，按照地震应急预案采取相应措施。
县级以上职责
-/
def check_c8a4fd7ea7a5_49 : Rule := ⟨.countyUp, "县级以上人民政府抗震救灾指挥机构", "公告地震可能影响的范围和程度，组织有关部门，按照地震应急预案采取相应措施", false⟩
theorem rule_c8a4fd7ea7a5_49 (xs : List Entry) :
    review check_c8a4fd7ea7a5_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_49 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第五十一条（节选）　县级以上人民政府应当建立健全地震灾害事件新闻发布制度。
县级以上职责
-/
def check_c8a4fd7ea7a5_51 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全地震灾害事件新闻发布制度", false⟩
theorem rule_c8a4fd7ea7a5_51 (xs : List Entry) :
    review check_c8a4fd7ea7a5_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_51 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十五条（节选）　县级以上人民政府住房和城乡建设、交通运输、水利、电力、地震等有关部门应当按照职责分工，加强对工程建设强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查。
县级以上职责
-/
def check_c8a4fd7ea7a5_65 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、交通运输、水利、电力、地震等有关部门", "按照职责分工，加强对工程建设强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查", false⟩
theorem rule_c8a4fd7ea7a5_65 (xs : List Entry) :
    review check_c8a4fd7ea7a5_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_65 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_65 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十七条（节选）　县级以上人民政府监察、审计机关应当对抗震救灾资金使用和物资分配情况进行监督。
县级以上职责
-/
def check_c8a4fd7ea7a5_67 : Rule := ⟨.countyUp, "县级以上人民政府监察、审计机关", "对抗震救灾资金使用和物资分配情况进行监督", false⟩
theorem rule_c8a4fd7ea7a5_67 (xs : List Entry) :
    review check_c8a4fd7ea7a5_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8a4fd7ea7a5_67 x :=
  witness _ _
example : tests check_c8a4fd7ea7a5_67 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四条（节选）　县级以上人民政府应当加强对生态保护工作的组织领导，落实生态保护责任，将生态保护工作纳入国民经济和社会发展规划，并将开展生态保护工作所需经费按照规定纳入本级财政预算。
县级以上职责
-/
def check_ded72bf6e466_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对生态保护工作的组织领导，落实生态保护责任，将生态保护工作纳入国民经济和社会发展规划，并将开展生态保护工作所需经费按照规定纳入本级财政预算", false⟩
theorem rule_ded72bf6e466_4 (xs : List Entry) :
    review check_ded72bf6e466_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ded72bf6e466_4 x :=
  witness _ _
example : tests check_ded72bf6e466_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第二十二条（节选）　县级以上人民政府自然资源、水行政等有关部门应当按照职责分工，开展地热水资源调查评价工作，科学划定地热水资源保护范围，报同级人民政府批准后实施。
县级以上职责
-/
def check_ded72bf6e466_22 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、水行政等有关部门", "按照职责分工，开展地热水资源调查评价工作，科学划定地热水资源保护范围，报同级人民政府批准后实施", false⟩
theorem rule_ded72bf6e466_22 (xs : List Entry) :
    review check_ded72bf6e466_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ded72bf6e466_22 x :=
  witness _ _
example : tests check_ded72bf6e466_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十五条（节选）　县级以上人民政府应当建立健全奖惩机制，将生态保护工作纳入年度综合考核指标体系。
县级以上职责
-/
def check_ded72bf6e466_45 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全奖惩机制，将生态保护工作纳入年度综合考核指标体系", false⟩
theorem rule_ded72bf6e466_45 (xs : List Entry) :
    review check_ded72bf6e466_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ded72bf6e466_45 x :=
  witness _ _
example : tests check_ded72bf6e466_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十条（节选）　县级以上人民政府相关部门应当协助文化主管部门做好非物质文化遗产的保护、保存工作。
县级以上职责
-/
def check_2f78473c90f6_10 : Rule := ⟨.countyUp, "县级以上人民政府相关部门", "协助文化主管部门做好非物质文化遗产的保护、保存工作", false⟩
theorem rule_2f78473c90f6_10 (xs : List Entry) :
    review check_2f78473c90f6_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f78473c90f6_10 x :=
  witness _ _
example : tests check_2f78473c90f6_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第六条（节选）　县级以上人民政府应当推动预防未成年人犯罪工作信息化建设，组织教育、公安、司法行政、人民检察院、人民法院等有关部门和单位建立预防未成年人犯罪工作信息共享机制。
县级以上职责
-/
def check_b7d1c1323c52_6 : Rule := ⟨.countyUp, "县级以上人民政府", "推动预防未成年人犯罪工作信息化建设，组织教育、公安、司法行政、人民检察院、人民法院等有关部门和单位建立预防未成年人犯罪工作信息共享机制", false⟩
theorem rule_b7d1c1323c52_6 (xs : List Entry) :
    review check_b7d1c1323c52_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7d1c1323c52_6 x :=
  witness _ _
example : tests check_b7d1c1323c52_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十四条（节选）　任何单位和个人不得在原建筑物上违规搭建影响布达拉宫文化遗产视线廊和历史风貌的建（构）筑物、附属设施。
普遍禁止
-/
def check_bc75d3aab00d_14 : Rule := ⟨.publicActors, "任何单位和个人", "在原建筑物上违规搭建影响布达拉宫文化遗产视线廊和历史风貌的建（构）筑物、附属设施", true⟩
theorem rule_bc75d3aab00d_14 (xs : List Entry) :
    review check_bc75d3aab00d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc75d3aab00d_14 x :=
  witness _ _
example : tests check_bc75d3aab00d_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第二十三条（节选）　任何单位和个人不得伪造、变造、倒卖布达拉宫文化遗产门票及相关凭证。
普遍禁止
-/
def check_bc75d3aab00d_23 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、倒卖布达拉宫文化遗产门票及相关凭证", true⟩
theorem rule_bc75d3aab00d_23 (xs : List Entry) :
    review check_bc75d3aab00d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc75d3aab00d_23 x :=
  witness _ _
example : tests check_bc75d3aab00d_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十五条（节选）　各级人民政府应当建立健全网格化管理长效机制，科学细分基础网格，加强网格队伍建设，建立综合治理网格化管理平台，发挥网格化管理在采集基础信息、治安防范、实有人口和特殊人群服务管理、收集社情民意、排查整治安全隐患、排查化解矛盾纠纷、宣传法律法规政策、代办公共服务等基层平安建设工作中的基础性作用。
各级职责
-/
def check_80f33d97f99c_35 : Rule := ⟨.localLevels, "各级人民政府", "建立健全网格化管理长效机制，科学细分基础网格，加强网格队伍建设，建立综合治理网格化管理平台，发挥网格化管理在采集基础信息、治安防范、实有人口和特殊人群服务管理、收集社情民意、排查整治安全隐患、排查化解矛盾纠纷、宣传法律法规政策、代办公共服务等基层平安建设工作中的基础性作用", false⟩
theorem rule_80f33d97f99c_35 (xs : List Entry) :
    review check_80f33d97f99c_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80f33d97f99c_35 x :=
  witness _ _
example : tests check_80f33d97f99c_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当创新基层治理和公共服务方式，组织开展本区域内群防群治、创建平安村（社区）等活动，开展基层社会治理，做好社区矫正、安置帮教、化解矛盾纠纷等方面的工作，推动力量在基层整合、问题在基层解决。
乡镇和街道职责
-/
def check_80f33d97f99c_36 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "创新基层治理和公共服务方式，组织开展本区域内群防群治、创建平安村（社区）等活动，开展基层社会治理，做好社区矫正、安置帮教、化解矛盾纠纷等方面的工作，推动力量在基层整合、问题在基层解决", false⟩
theorem rule_80f33d97f99c_36 (xs : List Entry) :
    review check_80f33d97f99c_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80f33d97f99c_36 x :=
  witness _ _
example : tests check_80f33d97f99c_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第四十二条（节选）　县级以上人民政府住房和城乡建设主管部门或者其他有关部门应当制定本行政区域内建设工程安全生产事故应急救援预案。
县级以上职责
-/
def check_0fc350cb0dbe_42 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设主管部门或者其他有关部门", "制定本行政区域内建设工程安全生产事故应急救援预案", false⟩
theorem rule_0fc350cb0dbe_42 (xs : List Entry) :
    review check_0fc350cb0dbe_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fc350cb0dbe_42 x :=
  witness _ _
example : tests check_0fc350cb0dbe_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十二条（节选）　任何单位和个人不得利用志愿者组织或者志愿者的名义、标识进行营利性活动或者非法活动。
普遍禁止
-/
def check_4981980315b6_12 : Rule := ⟨.publicActors, "任何单位和个人", "利用志愿者组织或者志愿者的名义、标识进行营利性活动或者非法活动", true⟩
theorem rule_4981980315b6_12 (xs : List Entry) :
    review check_4981980315b6_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4981980315b6_12 x :=
  witness _ _
example : tests check_4981980315b6_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十九条（节选）　任何组织和个人不得侵占、私分、挪用。
普遍禁止
-/
def check_4981980315b6_29 : Rule := ⟨.publicActors, "任何组织和个人", "侵占、私分、挪用", true⟩
theorem rule_4981980315b6_29 (xs : List Entry) :
    review check_4981980315b6_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4981980315b6_29 x :=
  witness _ _
example : tests check_4981980315b6_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当履行属地管理责任，加强南北山绿化区域日常巡查，发现问题及时报告并协助处置。
乡镇和街道职责
-/
def check_c480ad08e44b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行属地管理责任，加强南北山绿化区域日常巡查，发现问题及时报告并协助处置", false⟩
theorem rule_c480ad08e44b_4 (xs : List Entry) :
    review check_c480ad08e44b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c480ad08e44b_4 x :=
  witness _ _
example : tests check_c480ad08e44b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十九条（节选）　县级以上人民政府或者相关主管部门应当将督导报告、约谈情况、整改情况作为对被督导单位及其主要负责人进行考核、奖惩的重要依据，作为被督导单位主要负责人任免的重要参考。
县级以上职责
-/
def check_23ef6a56e9fa_29 : Rule := ⟨.countyUp, "县级以上人民政府或者相关主管部门", "将督导报告、约谈情况、整改情况作为对被督导单位及其主要负责人进行考核、奖惩的重要依据，作为被督导单位主要负责人任免的重要参考", false⟩
theorem rule_23ef6a56e9fa_29 (xs : List Entry) :
    review check_23ef6a56e9fa_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23ef6a56e9fa_29 x :=
  witness _ _
example : tests check_23ef6a56e9fa_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第八条（节选）　各级人民政府应当鼓励专业文艺表演团体、民间文艺表演团体、演员到农牧区、企业、学校等基层演出，丰富广大人民群众的精神文化生活。
各级职责
-/
def check_b62d991f8e76_8 : Rule := ⟨.localLevels, "各级人民政府", "鼓励专业文艺表演团体、民间文艺表演团体、演员到农牧区、企业、学校等基层演出，丰富广大人民群众的精神文化生活", false⟩
theorem rule_b62d991f8e76_8 (xs : List Entry) :
    review check_b62d991f8e76_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b62d991f8e76_8 x :=
  witness _ _
example : tests check_b62d991f8e76_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十七条（节选）　任何单位或者个人不得非法收取费用。
普遍禁止
-/
def check_b62d991f8e76_47 : Rule := ⟨.publicActors, "任何单位或者个人", "非法收取费用", true⟩
theorem rule_b62d991f8e76_47 (xs : List Entry) :
    review check_b62d991f8e76_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b62d991f8e76_47 x :=
  witness _ _
example : tests check_b62d991f8e76_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十九条（节选）　县级以上人民政府文化市场行政主管部门及公安、市场监督管理等相关部门应当相互配合、整合执法力量，完善执法制度，定期或者不定期开展文化市场综合执法工作。
县级以上职责
-/
def check_b62d991f8e76_49 : Rule := ⟨.countyUp, "县级以上人民政府文化市场行政主管部门及公安、市场监督管理等相关部门", "相互配合、整合执法力量，完善执法制度，定期或者不定期开展文化市场综合执法工作", false⟩
theorem rule_b62d991f8e76_49 (xs : List Entry) :
    review check_b62d991f8e76_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b62d991f8e76_49 x :=
  witness _ _
example : tests check_b62d991f8e76_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十六条（节选）　县级以上人民政府文物行政部门应当根据文物保护需要，制定文物保护单位和未定级不可移动文物的具体保护措施，向本级人民政府报告，并公告施行。
县级以上职责
-/
def check_51bd77633b37_16 : Rule := ⟨.countyUp, "县级以上人民政府文物行政部门", "根据文物保护需要，制定文物保护单位和未定级不可移动文物的具体保护措施，向本级人民政府报告，并公告施行", false⟩
theorem rule_51bd77633b37_16 (xs : List Entry) :
    review check_51bd77633b37_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51bd77633b37_16 x :=
  witness _ _
example : tests check_51bd77633b37_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十四条（节选）　县级以上人民政府自然资源等有关部门应当按照国家和自治区有关规定，为主动性考古发掘项目办理临时用地审批。
县级以上职责
-/
def check_51bd77633b37_24 : Rule := ⟨.countyUp, "县级以上人民政府自然资源等有关部门", "按照国家和自治区有关规定，为主动性考古发掘项目办理临时用地审批", false⟩
theorem rule_51bd77633b37_24 (xs : List Entry) :
    review check_51bd77633b37_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51bd77633b37_24 x :=
  witness _ _
example : tests check_51bd77633b37_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十六条（节选）　任何单位或者个人不得破坏依法设置的无线电台（站）。
普遍禁止
-/
def check_0bb85db506d1_26 : Rule := ⟨.publicActors, "任何单位或者个人", "破坏依法设置的无线电台（站）", true⟩
theorem rule_0bb85db506d1_26 (xs : List Entry) :
    review check_0bb85db506d1_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bb85db506d1_26 x :=
  witness _ _
example : tests check_0bb85db506d1_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十七条（节选）　任何单位或者个人不得擅自改动、迁移依法设置的固定台址的无线电台（站）。
普遍禁止
-/
def check_0bb85db506d1_27 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自改动、迁移依法设置的固定台址的无线电台（站）", true⟩
theorem rule_0bb85db506d1_27 (xs : List Entry) :
    review check_0bb85db506d1_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bb85db506d1_27 x :=
  witness _ _
example : tests check_0bb85db506d1_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十一条（节选）　任何单位或者个人不得擅自使用无线电信号阻断（压制）设备。
普遍禁止
-/
def check_0bb85db506d1_41 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自使用无线电信号阻断（压制）设备", true⟩
theorem rule_0bb85db506d1_41 (xs : List Entry) :
    review check_0bb85db506d1_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bb85db506d1_41 x :=
  witness _ _
example : tests check_0bb85db506d1_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第四条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_86caae73d734_4 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_86caae73d734_4 (xs : List Entry) :
    review check_86caae73d734_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86caae73d734_4 x :=
  witness _ _
example : tests check_86caae73d734_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五条（节选）　各级人民政府应当支持民用机场的建设与发展，加大对民用机场的扶持力度。
各级职责
-/
def check_655d09f74285_5 : Rule := ⟨.localLevels, "各级人民政府", "支持民用机场的建设与发展，加大对民用机场的扶持力度", false⟩
theorem rule_655d09f74285_5 (xs : List Entry) :
    review check_655d09f74285_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655d09f74285_5 x :=
  witness _ _
example : tests check_655d09f74285_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十三条（节选）　各级人民政府、民航管理机构应当加强对民用机场保护的宣传，增强公民的机场保护意识。
各级职责
-/
def check_655d09f74285_13 : Rule := ⟨.localLevels, "各级人民政府、民航管理机构", "加强对民用机场保护的宣传，增强公民的机场保护意识", false⟩
theorem rule_655d09f74285_13 (xs : List Entry) :
    review check_655d09f74285_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655d09f74285_13 x :=
  witness _ _
example : tests check_655d09f74285_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十四条（节选）　任何单位和个人都不得妨碍民用机场安全。
普遍禁止
-/
def check_655d09f74285_14 : Rule := ⟨.publicActors, "任何单位和个人都", "妨碍民用机场安全", true⟩
theorem rule_655d09f74285_14 (xs : List Entry) :
    review check_655d09f74285_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655d09f74285_14 x :=
  witness _ _
example : tests check_655d09f74285_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第十一条（节选）　县级以上人民政府或者各级气象主管机构应当对在气候资源开发利用和保护研究中取得重大科技成果及气候资源开发利用和保护工作中取得显著成绩的组织和个人给予奖励。
县级以上职责
-/
def check_94a51d5fa0e1_11 : Rule := ⟨.countyUp, "县级以上人民政府或者各级气象主管机构", "对在气候资源开发利用和保护研究中取得重大科技成果及气候资源开发利用和保护工作中取得显著成绩的组织和个人给予奖励", false⟩
theorem rule_94a51d5fa0e1_11 (xs : List Entry) :
    review check_94a51d5fa0e1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94a51d5fa0e1_11 x :=
  witness _ _
example : tests check_94a51d5fa0e1_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本行政区域的水污染防治工作。
乡镇和街道职责
-/
def check_1b3607fc53e0_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域的水污染防治工作", false⟩
theorem rule_1b3607fc53e0_4 (xs : List Entry) :
    review check_1b3607fc53e0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b3607fc53e0_4 x :=
  witness _ _
example : tests check_1b3607fc53e0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十一条（节选）　县级以上人民政府应当采取有效措施，加大对本行政区域内重点流域水污染防治的监管力度，预防、控制和减少水环境污染。
县级以上职责
-/
def check_1b3607fc53e0_51 : Rule := ⟨.countyUp, "县级以上人民政府", "采取有效措施，加大对本行政区域内重点流域水污染防治的监管力度，预防、控制和减少水环境污染", false⟩
theorem rule_1b3607fc53e0_51 (xs : List Entry) :
    review check_1b3607fc53e0_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b3607fc53e0_51 x :=
  witness _ _
example : tests check_1b3607fc53e0_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第五十五条（节选）　各级人民政府、有关部门应当制定和完善水污染事故应急预案，明确责任主体、预警预报与响应程序、应急处置及保障措施等内容，依法做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
各级职责
-/
def check_1b3607fc53e0_55 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "制定和完善水污染事故应急预案，明确责任主体、预警预报与响应程序、应急处置及保障措施等内容，依法做好突发水污染事故的应急准备、应急处置和事后恢复等工作", false⟩
theorem rule_1b3607fc53e0_55 (xs : List Entry) :
    review check_1b3607fc53e0_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b3607fc53e0_55 x :=
  witness _ _
example : tests check_1b3607fc53e0_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当做好本辖区法治宣传教育工作，指导、支持和帮助村（居）民委员会开展法治宣传教育。
乡镇和街道职责
-/
def check_ea614c42eb4b_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区法治宣传教育工作，指导、支持和帮助村（居）民委员会开展法治宣传教育", false⟩
theorem rule_ea614c42eb4b_13 (xs : List Entry) :
    review check_ea614c42eb4b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea614c42eb4b_13 x :=
  witness _ _
example : tests check_ea614c42eb4b_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十九条（节选）　县级以上人民政府及司法行政部门应当对本行政区域国家机关、社会团体、企业事业单位和其他组织落实法治宣传教育规划、年度计划、普法责任清单情况进行阶段性考核和总体考核，考核结果作为表彰奖励的依据。
县级以上职责
-/
def check_ea614c42eb4b_39 : Rule := ⟨.countyUp, "县级以上人民政府及司法行政部门", "对本行政区域国家机关、社会团体、企业事业单位和其他组织落实法治宣传教育规划、年度计划、普法责任清单情况进行阶段性考核和总体考核，考核结果作为表彰奖励的依据", false⟩
theorem rule_ea614c42eb4b_39 (xs : List Entry) :
    review check_ea614c42eb4b_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea614c42eb4b_39 x :=
  witness _ _
example : tests check_ea614c42eb4b_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第八条（节选）　乡(镇)人民政府、街道办事处应当根据工作职责，开展本辖区内的流动人口服务管理工作。
乡镇和街道职责
-/
def check_485bb695aa8b_8 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "根据工作职责，开展本辖区内的流动人口服务管理工作", false⟩
theorem rule_485bb695aa8b_8 (xs : List Entry) :
    review check_485bb695aa8b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_485bb695aa8b_8 x :=
  witness _ _
example : tests check_485bb695aa8b_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四十条（节选）　任何单位和个人不得违法查询或者使用流动人口基本信息。
普遍禁止
-/
def check_485bb695aa8b_40 : Rule := ⟨.publicActors, "任何单位和个人", "违法查询或者使用流动人口基本信息", true⟩
theorem rule_485bb695aa8b_40 (xs : List Entry) :
    review check_485bb695aa8b_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_485bb695aa8b_40 x :=
  witness _ _
example : tests check_485bb695aa8b_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十一条（节选）　县级以上人民政府应当将文物保护单位消防安全所需经费纳入本级财政预算，保障文物保护单位消防工作需要。
县级以上职责
-/
def check_a62c00e7ea04_41 : Rule := ⟨.countyUp, "县级以上人民政府", "将文物保护单位消防安全所需经费纳入本级财政预算，保障文物保护单位消防工作需要", false⟩
theorem rule_a62c00e7ea04_41 (xs : List Entry) :
    review check_a62c00e7ea04_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a62c00e7ea04_41 x :=
  witness _ _
example : tests check_a62c00e7ea04_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第四条（节选）　县级以上人民政府应当加强湿地保护协调工作，将湿地保护纳入国民经济和社会发展规划，按照事权划分原则将开展湿地保护工作所需经费列入预算。
县级以上职责
-/
def check_78fb7a790ec8_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强湿地保护协调工作，将湿地保护纳入国民经济和社会发展规划，按照事权划分原则将开展湿地保护工作所需经费列入预算", false⟩
theorem rule_78fb7a790ec8_4 (xs : List Entry) :
    review check_78fb7a790ec8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78fb7a790ec8_4 x :=
  witness _ _
example : tests check_78fb7a790ec8_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十四条（节选）　各级人民政府、住房城乡建设主管部门应当加强对城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。
各级职责
-/
def check_78fb7a790ec8_24 : Rule := ⟨.localLevels, "各级人民政府、住房城乡建设主管部门", "加强对城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", false⟩
theorem rule_78fb7a790ec8_24 (xs : List Entry) :
    review check_78fb7a790ec8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78fb7a790ec8_24 x :=
  witness _ _
example : tests check_78fb7a790ec8_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十七条（节选）　县级以上人民政府文化旅游主管部门应当会同林业草原主管部门根据湿地资源承载能力和监测结果，合理确定游客最大承载量并予以公布。
县级以上职责
-/
def check_78fb7a790ec8_27 : Rule := ⟨.countyUp, "县级以上人民政府文化旅游主管部门", "会同林业草原主管部门根据湿地资源承载能力和监测结果，合理确定游客最大承载量并予以公布", false⟩
theorem rule_78fb7a790ec8_27 (xs : List Entry) :
    review check_78fb7a790ec8_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78fb7a790ec8_27 x :=
  witness _ _
example : tests check_78fb7a790ec8_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五条（节选）　各级人民政府应当积极鼓励、扶持和引导边远贫困地区从事矿业开发。
各级职责
-/
def check_94352a7cabee_5 : Rule := ⟨.localLevels, "各级人民政府", "积极鼓励、扶持和引导边远贫困地区从事矿业开发", false⟩
theorem rule_94352a7cabee_5 (xs : List Entry) :
    review check_94352a7cabee_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94352a7cabee_5 x :=
  witness _ _
example : tests check_94352a7cabee_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第六条（节选）　各级人民政府应当保护探矿权、采矿权不受侵犯，维护本行政区域内的国有矿山企业和其他矿山企业矿区范围内的正常秩序。
各级职责
-/
def check_94352a7cabee_6 : Rule := ⟨.localLevels, "各级人民政府", "保护探矿权、采矿权不受侵犯，维护本行政区域内的国有矿山企业和其他矿山企业矿区范围内的正常秩序", false⟩
theorem rule_94352a7cabee_6 (xs : List Entry) :
    review check_94352a7cabee_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94352a7cabee_6 x :=
  witness _ _
example : tests check_94352a7cabee_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第八条（节选）　村（居）民委员会应当教育引导村（居）民遵守网络安全法律、法规，倡导将网络信息安全相关内容纳入村规民约、居民公约。
村居委员会职责
-/
def check_40f5add89353_8 : Rule := ⟨.committees, "村（居）民委员会", "教育引导村（居）民遵守网络安全法律、法规，倡导将网络信息安全相关内容纳入村规民约、居民公约", false⟩
theorem rule_40f5add89353_8 (xs : List Entry) :
    review check_40f5add89353_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40f5add89353_8 x :=
  witness _ _
example : tests check_40f5add89353_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第九条（节选）　任何组织和个人应当对正在实施的见义勇为行为提供帮助和援助。
普遍义务
-/
def check_9964549933cd_9 : Rule := ⟨.publicActors, "任何组织和个人", "对正在实施的见义勇为行为提供帮助和援助", false⟩
theorem rule_9964549933cd_9 (xs : List Entry) :
    review check_9964549933cd_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9964549933cd_9 x :=
  witness _ _
example : tests check_9964549933cd_9 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三十七条（节选）　任何组织和个人不得占用、损毁盲道及盲道设施。
普遍禁止
-/
def check_cd73cbb174f5_37 : Rule := ⟨.publicActors, "任何组织和个人", "占用、损毁盲道及盲道设施", true⟩
theorem rule_cd73cbb174f5_37 (xs : List Entry) :
    review check_cd73cbb174f5_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd73cbb174f5_37 x :=
  witness _ _
example : tests check_cd73cbb174f5_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
