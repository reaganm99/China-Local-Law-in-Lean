import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第六条（节选）　各级归国华侨联合会（以下简称侨联）应当团结和动员华侨参与本省现代化建设，积极为引进海外人才、资金和技术等服务，为华侨投资者服务，依法维护其合法权益。
同一义务下的连续要求记录
-/
def check_1787c6279cac_6 : Rule :=
  ⟨"各级归国华侨联合会（以下简称侨联）", ["团结和动员华侨参与本省现代化建设", "积极为引进海外人才、资金和技术等服务", "为华侨投资者服务", "依法维护其合法权益"]⟩
theorem rule_1787c6279cac_6 (e : Evidence) :
    complete check_1787c6279cac_6 e = true ↔ e.sameCase = true ∧ e.context check_1787c6279cac_6.subject = .yes ∧
      (∃ a ∈ check_1787c6279cac_6.actions, documented check_1787c6279cac_6 e a = true) ∧
      ∀ a ∈ check_1787c6279cac_6.actions, e.applicable a = .no ∨ documented check_1787c6279cac_6 e a = true :=
  complete_iff check_1787c6279cac_6 e
set_option maxRecDepth 4096 in
example : tests check_1787c6279cac_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动法治江苏建设，保障在法治轨道上全面推进中国式现代化江苏新实践。
同一义务下的连续要求记录
-/
def check_b6c8d2f959a6_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动法治江苏建设", "保障在法治轨道上全面推进中国式现代化江苏新实践"]⟩
theorem rule_b6c8d2f959a6_3 (e : Evidence) :
    complete check_b6c8d2f959a6_3 e = true ↔ e.sameCase = true ∧ e.context check_b6c8d2f959a6_3.subject = .yes ∧
      (∃ a ∈ check_b6c8d2f959a6_3.actions, documented check_b6c8d2f959a6_3 e a = true) ∧
      ∀ a ∈ check_b6c8d2f959a6_3.actions, e.applicable a = .no ∨ documented check_b6c8d2f959a6_3 e a = true :=
  complete_iff check_b6c8d2f959a6_3 e
set_option maxRecDepth 4096 in
example : tests check_b6c8d2f959a6_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四条（节选）　各级人民代表大会常务委员会应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，依照法定权限和程序开展备案审查工作，保证党中央决策部署贯彻落实，保障宪法和法律、法规实施，保护公民、法人和其他组织合法权益。
同一义务下的连续要求记录
-/
def check_9e5d8d8cfb92_4 : Rule :=
  ⟨"各级人民代表大会常务委员会", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "坚持有件必备、有备必审、有错必纠", "依照法定权限和程序开展备案审查工作", "保证党中央决策部署贯彻落实", "保障宪法和法律、法规实施", "保护公民、法人和其他组织合法权益"]⟩
theorem rule_9e5d8d8cfb92_4 (e : Evidence) :
    complete check_9e5d8d8cfb92_4 e = true ↔ e.sameCase = true ∧ e.context check_9e5d8d8cfb92_4.subject = .yes ∧
      (∃ a ∈ check_9e5d8d8cfb92_4.actions, documented check_9e5d8d8cfb92_4 e a = true) ∧
      ∀ a ∈ check_9e5d8d8cfb92_4.actions, e.applicable a = .no ∨ documented check_9e5d8d8cfb92_4 e a = true :=
  complete_iff check_9e5d8d8cfb92_4 e
set_option maxRecDepth 4096 in
example : tests check_9e5d8d8cfb92_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二十四条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门及其执法机构在行政执法中应当推广运用说服教育、劝导示范、行政指导等非强制性手段，依法慎重实施行政强制。
同一义务下的连续要求记录
-/
def check_494db03361b4_24 : Rule :=
  ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门及其执法机构在行政执法中", ["推广运用说服教育、劝导示范、行政指导等非强制性手段", "依法慎重实施行政强制"]⟩
theorem rule_494db03361b4_24 (e : Evidence) :
    complete check_494db03361b4_24 e = true ↔ e.sameCase = true ∧ e.context check_494db03361b4_24.subject = .yes ∧
      (∃ a ∈ check_494db03361b4_24.actions, documented check_494db03361b4_24 e a = true) ∧
      ∀ a ∈ check_494db03361b4_24.actions, e.applicable a = .no ∨ documented check_494db03361b4_24 e a = true :=
  complete_iff check_494db03361b4_24 e
set_option maxRecDepth 4096 in
example : tests check_494db03361b4_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第四条（节选）　符合本条例第三条征缴范围规定的单位和个人（以下简称缴费单位和缴费个人）应当依法参加社会保险，并按照法律、法规和国务院、省人民政府规定的费基、费率，以法定货币形式按时足额缴纳社会保险费。
同一义务下的连续要求记录
-/
def check_5503d16dbad6_4 : Rule :=
  ⟨"符合本条例第三条征缴范围规定的单位和个人（以下简称缴费单位和缴费个人）", ["依法参加社会保险", "并按照法律、法规和国务院、省人民政府规定的费基、费率", "以法定货币形式按时足额缴纳社会保险费"]⟩
theorem rule_5503d16dbad6_4 (e : Evidence) :
    complete check_5503d16dbad6_4 e = true ↔ e.sameCase = true ∧ e.context check_5503d16dbad6_4.subject = .yes ∧
      (∃ a ∈ check_5503d16dbad6_4.actions, documented check_5503d16dbad6_4 e a = true) ∧
      ∀ a ∈ check_5503d16dbad6_4.actions, e.applicable a = .no ∨ documented check_5503d16dbad6_4 e a = true :=
  complete_iff check_5503d16dbad6_4 e
set_option maxRecDepth 4096 in
example : tests check_5503d16dbad6_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四十九条（节选）　网信、新闻出版（版权）、电影、文化和旅游（文物）、广电等部门和单位应当依法对红色资源保护利用开展日常巡查、行政执法，依法查处违法行为。
同一义务下的连续要求记录
-/
def check_0b778cd6cc46_49 : Rule :=
  ⟨"网信、新闻出版（版权）、电影、文化和旅游（文物）、广电等部门和单位", ["依法对红色资源保护利用开展日常巡查、行政执法", "依法查处违法行为"]⟩
theorem rule_0b778cd6cc46_49 (e : Evidence) :
    complete check_0b778cd6cc46_49 e = true ↔ e.sameCase = true ∧ e.context check_0b778cd6cc46_49.subject = .yes ∧
      (∃ a ∈ check_0b778cd6cc46_49.actions, documented check_0b778cd6cc46_49 e a = true) ∧
      ∀ a ∈ check_0b778cd6cc46_49.actions, e.applicable a = .no ∨ documented check_0b778cd6cc46_49 e a = true :=
  complete_iff check_0b778cd6cc46_49 e
set_option maxRecDepth 4096 in
example : tests check_0b778cd6cc46_49 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第八条（节选）　地方工会、产业（行业）工会应当组织、指导、协调、帮助职工方与用人单位开展集体协商，对集体合同等约定事项的履行情况进行监督。
同一义务下的连续要求记录
-/
def check_7456336c1af2_8 : Rule :=
  ⟨"地方工会、产业（行业）工会", ["组织、指导、协调、帮助职工方与用人单位开展集体协商", "对集体合同等约定事项的履行情况进行监督"]⟩
theorem rule_7456336c1af2_8 (e : Evidence) :
    complete check_7456336c1af2_8 e = true ↔ e.sameCase = true ∧ e.context check_7456336c1af2_8.subject = .yes ∧
      (∃ a ∈ check_7456336c1af2_8.actions, documented check_7456336c1af2_8 e a = true) ∧
      ∀ a ∈ check_7456336c1af2_8.actions, e.applicable a = .no ∨ documented check_7456336c1af2_8 e a = true :=
  complete_iff check_7456336c1af2_8 e
set_option maxRecDepth 4096 in
example : tests check_7456336c1af2_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十八条（节选）　县（市、区）矛盾纠纷多元化解“一站式”平台应当吸纳诉讼服务中心、检察服务中心、公共法律服务中心和信访接待中心等进驻，对接有关部门、群团组织，对矛盾纠纷实行统一受理、分流、调处和会办。
同一义务下的连续要求记录
-/
def check_bfddedf5b047_38 : Rule :=
  ⟨"县（市、区）矛盾纠纷多元化解“一站式”平台", ["吸纳诉讼服务中心、检察服务中心、公共法律服务中心和信访接待中心等进驻", "对接有关部门、群团组织", "对矛盾纠纷实行统一受理、分流、调处和会办"]⟩
theorem rule_bfddedf5b047_38 (e : Evidence) :
    complete check_bfddedf5b047_38 e = true ↔ e.sameCase = true ∧ e.context check_bfddedf5b047_38.subject = .yes ∧
      (∃ a ∈ check_bfddedf5b047_38.actions, documented check_bfddedf5b047_38 e a = true) ∧
      ∀ a ∈ check_bfddedf5b047_38.actions, e.applicable a = .no ∨ documented check_bfddedf5b047_38 e a = true :=
  complete_iff check_bfddedf5b047_38 e
set_option maxRecDepth 4096 in
example : tests check_bfddedf5b047_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十九条（节选）　乡镇（街道）矛盾纠纷多元化解“一站式”平台应当发挥调解的基础性作用，及时就地化解矛盾纠纷。
同一义务下的连续要求记录
-/
def check_bfddedf5b047_39 : Rule :=
  ⟨"乡镇（街道）矛盾纠纷多元化解“一站式”平台", ["发挥调解的基础性作用", "及时就地化解矛盾纠纷"]⟩
theorem rule_bfddedf5b047_39 (e : Evidence) :
    complete check_bfddedf5b047_39 e = true ↔ e.sameCase = true ∧ e.context check_bfddedf5b047_39.subject = .yes ∧
      (∃ a ∈ check_bfddedf5b047_39.actions, documented check_bfddedf5b047_39 e a = true) ∧
      ∀ a ∈ check_bfddedf5b047_39.actions, e.applicable a = .no ∨ documented check_bfddedf5b047_39 e a = true :=
  complete_iff check_bfddedf5b047_39 e
set_option maxRecDepth 4096 in
example : tests check_bfddedf5b047_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第三条（节选）　食品小作坊和食品摊贩应当依法从事食品生产经营活动，对其生产经营的食品安全负责，接受社会监督，承担社会责任。
同一义务下的连续要求记录
-/
def check_2a254412145f_3 : Rule :=
  ⟨"食品小作坊和食品摊贩", ["依法从事食品生产经营活动", "对其生产经营的食品安全负责", "接受社会监督", "承担社会责任"]⟩
theorem rule_2a254412145f_3 (e : Evidence) :
    complete check_2a254412145f_3 e = true ↔ e.sameCase = true ∧ e.context check_2a254412145f_3.subject = .yes ∧
      (∃ a ∈ check_2a254412145f_3.actions, documented check_2a254412145f_3 e a = true) ∧
      ∀ a ∈ check_2a254412145f_3.actions, e.applicable a = .no ∨ documented check_2a254412145f_3 e a = true :=
  complete_iff check_2a254412145f_3 e
set_option maxRecDepth 4096 in
example : tests check_2a254412145f_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
