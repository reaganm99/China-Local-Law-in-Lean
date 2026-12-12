import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文
第十七条　在风景区内从事建设活动，应当符合下列要求：
（一）符合风景区总体规划、详细规划和土地管理的规定，并依法办理土地、规划、建设等相关行政许可手续；
（二）建（构）筑物的布局、高度、体量、造型和色彩等应当与周围景观和环境相协调；
（三）符合环境保护的规定，采取有效措施保护周围生态环境和文物古迹；
（四）法律法规规定的其他要求。
分项义务 · 「在风景区内从事建设活动，应当符合下列要求：」
-/
def check_423e666bec29_17 := review .obligation 4
theorem rule_423e666bec29_17 (xs : List Item) :
    check_423e666bec29_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_423e666bec29_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_423e666bec29_17 (List.replicate 4 .yes) = .clear := by decide
example : check_423e666bec29_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_423e666bec29_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文
第二条　本条例适用于本市行政区域内人力资源市场的培育、规范、服务和监督管理。
地域和事项 · 「本条例适用于本市行政区域内人力资源市场的培育、规范、服务和监督管理。」
-/
def domain_c217686a9158_2 : Domain := ⟨"湖北省", "武汉市", "人力资源市场的培育、规范、服务和监督管理", false⟩
def check_c217686a9158_2 := route domain_c217686a9158_2
theorem rule_c217686a9158_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c217686a9158_2 p c fact other = .included ↔ territory domain_c217686a9158_2 p c ∧
    fact domain_c217686a9158_2.subject = .yes ∧ (domain_c217686a9158_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c217686a9158_2 p c fact other
example : check_c217686a9158_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_c217686a9158_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c217686a9158_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文
第四条　制定地方性法规必须遵循下列原则：
（一）遵循宪法的基本原则，以经济建设为中心，坚持社会主义道路、坚持人民民主专政、坚持中国共产党的领导、坚持马克思列宁主义毛泽东思想邓小平理论，坚持改革开放；
（二）从本市具体情况和实际需要出发，不同宪法、法律、行政法规和湖北省地方性法规相抵触；
（三）遵守法定的权限和程序；
（四）充分发扬民主，广泛听取意见，保障人民通过多种途径参与制定地方性法规活动；
（五）公平、公正地规定公民、法人和其他组织的权利与义务；
（六）科学、合理地规定国家机关的权力与责任，防止强化部门利益。
分项义务 · 「制定地方性法规必须遵循下列原则：」
-/
def check_e5f148387d01_4 := review .obligation 6
theorem rule_e5f148387d01_4 (xs : List Item) :
    check_e5f148387d01_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e5f148387d01_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e5f148387d01_4 (List.replicate 6 .yes) = .clear := by decide
example : check_e5f148387d01_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_e5f148387d01_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文
第二条　本条例适用于本市行政区域内的人民调解工作。
本条例所称人民调解，是指人民调解委员会经民间纠纷当事人（以下称当事人）申请或者同意，依据法律、法规、规章和国家政策，遵循社会公德，通过规劝、疏导等方式，促使当事人平等协商、互谅互让、消除纷争，自愿达成和解协议的活动。
人民调解委员会是调解民间纠纷的群众性组织。
地域和事项 · 「本条例适用于本市行政区域内的人民调解工作。」
-/
def domain_48547aa4c076_2 : Domain := ⟨"湖北省", "武汉市", "的人民调解工作", false⟩
def check_48547aa4c076_2 := route domain_48547aa4c076_2
theorem rule_48547aa4c076_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48547aa4c076_2 p c fact other = .included ↔ territory domain_48547aa4c076_2 p c ∧
    fact domain_48547aa4c076_2.subject = .yes ∧ (domain_48547aa4c076_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48547aa4c076_2 p c fact other
example : check_48547aa4c076_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_48547aa4c076_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48547aa4c076_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文
第十六条　人民调解委员会的委员和调解员统称为人民调解员。
人民调解员应当符合下列条件：
（一）具有民事行为能力；
（二）遵守法律，品行端正，办事公道；
（三）联系群众，热心人民调解工作；
（四）有与调解工作相适应的文化、法律知识和政策水平。
人民调解员任期三年，任期届满可以连选连任或者续聘；人民调解员不能履行职务的，由原选举或者聘任单位另行选举或者聘任。
分项义务 · 「人民调解员应当符合下列条件：」
-/
def check_48547aa4c076_16 := review .obligation 4
theorem rule_48547aa4c076_16 (xs : List Item) :
    check_48547aa4c076_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48547aa4c076_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48547aa4c076_16 (List.replicate 4 .yes) = .clear := by decide
example : check_48547aa4c076_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_48547aa4c076_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文
第三十条　人民调解委员会可以根据需要或者当事人请求制作调解协议书。调解协议书应当载明下列事项：
（一）当事人、委托代理人的基本情况；
（二）纠纷简要事实、争议事项；
（三）当事人的民事权利和义务；
（四）履行协议的方式、地点、期限；
（五）当事人、人民调解员签名，人民调解委员会印章。
调解协议书不得有违反法律、法规的强制性规定和违背公序良俗的内容。
调解协议书由当事人各执一份，人民调解委员会留存一份。
分项义务 · 「调解协议书应当载明下列事项：」
-/
def check_48547aa4c076_30 := review .obligation 5
theorem rule_48547aa4c076_30 (xs : List Item) :
    check_48547aa4c076_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_48547aa4c076_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_48547aa4c076_30 (List.replicate 5 .yes) = .clear := by decide
example : check_48547aa4c076_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_48547aa4c076_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文
第二条　本条例适用于本市行政区域内企业和企业经营者权益保护工作。
本条例所称企业经营者，是指依法行使企业生产经营管理职权并承担相应责任的企业主要负责人，包括企业的法定代表人、董事长、执行董事、执行事务合伙人、厂长、经理，以及拥有企业经营权的承租人、承包人等。
地域和事项 · 「本条例适用于本市行政区域内企业和企业经营者权益保护工作。」
-/
def domain_eea03cf3f952_2 : Domain := ⟨"湖北省", "武汉市", "企业和企业经营者权益保护工作", false⟩
def check_eea03cf3f952_2 := route domain_eea03cf3f952_2
theorem rule_eea03cf3f952_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eea03cf3f952_2 p c fact other = .included ↔ territory domain_eea03cf3f952_2 p c ∧
    fact domain_eea03cf3f952_2.subject = .yes ∧ (domain_eea03cf3f952_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eea03cf3f952_2 p c fact other
example : check_eea03cf3f952_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_eea03cf3f952_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eea03cf3f952_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文
第五条　市、区经济和信息化主管部门负责本级人民政府企业和企业经营者权益保护日常工作，履行下列监督管理职责：
（一）贯彻执行涉及企业和企业经营者权益保护的法律、法规、规章；
（二）受理涉及损害企业和企业经营者合法权益的投诉、举报，并依法进行处理；
（三）协调有关部门查处损害企业和企业经营者合法权益的行为；
（四）每年定期向本级人民政府报告企业和企业经营者权益保护工作情况；
（五）其他涉及企业和企业经营者权益保护的监督管理工作。
分项义务 · 「市、区经济和信息化主管部门负责本级人民政府企业和企业经营者权益保护日常工作，履行下列监督管理职责：」
-/
def check_eea03cf3f952_5 := review .obligation 5
theorem rule_eea03cf3f952_5 (xs : List Item) :
    check_eea03cf3f952_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eea03cf3f952_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eea03cf3f952_5 (List.replicate 5 .yes) = .clear := by decide
example : check_eea03cf3f952_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_eea03cf3f952_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第十一条　出租人应当遵守下列规定：
（一）向承租人出示身份证明、房屋权属证明材料；
（二）不得向未提供身份证明材料的自然人、法人或者非法人组织出租房屋；
（三）依法依约履行租赁住房及其附属设施的安全管理义务，告知承租人安全使用事项，与承租人约定安全检查事项；
（四）发现租赁住房内有涉嫌违法犯罪行为或者存放危险物品的，及时向公安机关或者其他相关部门报告；
（五）法律、法规的其他相关规定。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_6d3113ccfabc_11 := review .obligation 5
theorem rule_6d3113ccfabc_11 (xs : List Item) :
    check_6d3113ccfabc_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6d3113ccfabc_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6d3113ccfabc_11 (List.replicate 5 .yes) = .clear := by decide
example : check_6d3113ccfabc_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_6d3113ccfabc_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文
第十二条　承租人应当遵守下列规定：
（一）向出租人出示承租人、共同居住人的身份证明材料；
（二）合理使用房屋及其附属设施、室内设施，不得擅自改变租赁用途，不得擅自拆改房屋结构和设施，不得实施违法建设行为；
（三）履行物业使用人义务，遵守物业管理规定和小区管理规约；
（四）不得在租赁住房内从事违法犯罪活动或者存放危险物品；
（五）法律、法规的其他相关规定。
分项义务 · 「承租人应当遵守下列规定：」
-/
def check_6d3113ccfabc_12 := review .obligation 5
theorem rule_6d3113ccfabc_12 (xs : List Item) :
    check_6d3113ccfabc_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6d3113ccfabc_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6d3113ccfabc_12 (List.replicate 5 .yes) = .clear := by decide
example : check_6d3113ccfabc_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_6d3113ccfabc_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第二条　本条例适用于本市行政区域内供水、用水及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内供水、用水及相关管理活动。」
-/
def domain_91bbf04d9f30_2 : Domain := ⟨"湖北省", "武汉市", "供水、用水及相关管理活动", false⟩
def check_91bbf04d9f30_2 := route domain_91bbf04d9f30_2
theorem rule_91bbf04d9f30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91bbf04d9f30_2 p c fact other = .included ↔ territory domain_91bbf04d9f30_2 p c ∧
    fact domain_91bbf04d9f30_2.subject = .yes ∧ (domain_91bbf04d9f30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91bbf04d9f30_2 p c fact other
example : check_91bbf04d9f30_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_91bbf04d9f30_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91bbf04d9f30_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文
第三十九条　供水单位应当遵守下列规定：
（一）供水水质符合国家生活饮用水卫生标准；
（二）按照国家有关规定设置供水管网测压点，确保供水管网服务压力及合格率符合国家标准；
（三）保障不间断供水，不得擅自停水；
（四）安装的结算水表符合国家计量法律法规规定，并定期检定、维修和更换；
（五）建立服务信息公开制度，公开业务受理范围、办事程序、受理时限、投诉电话、收费标准、水质、水价等，接受公众监督；
（六）建立投诉、查询专线和投诉处理机制，及时答复、处理用户反映的供水问题；
（七）接受水行政主管部门和卫生健康、生态环境、市场监督管理等有关部门的监督检查；
（八）法律、法规规定的其他义务。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_91bbf04d9f30_39 := review .obligation 8
theorem rule_91bbf04d9f30_39 (xs : List Item) :
    check_91bbf04d9f30_39 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_91bbf04d9f30_39 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_91bbf04d9f30_39 (List.replicate 8 .yes) = .clear := by decide
example : check_91bbf04d9f30_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_91bbf04d9f30_39 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文
第二条　本条例适用于本市行政区域内全民健身活动的开展及其管理。
地域和事项 · 「本条例适用于本市行政区域内全民健身活动的开展及其管理。」
-/
def domain_bb68b8c52b37_2 : Domain := ⟨"湖北省", "武汉市", "全民健身活动的开展及其管理", false⟩
def check_bb68b8c52b37_2 := route domain_bb68b8c52b37_2
theorem rule_bb68b8c52b37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb68b8c52b37_2 p c fact other = .included ↔ territory domain_bb68b8c52b37_2 p c ∧
    fact domain_bb68b8c52b37_2.subject = .yes ∧ (domain_bb68b8c52b37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb68b8c52b37_2 p c fact other
example : check_bb68b8c52b37_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_bb68b8c52b37_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb68b8c52b37_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第十二条　公安机关是养犬管理工作的主管部门，履行下列职责：
（一）办理养犬登记；
（二）查处违规饲养、出售烈性犬、大型犬行为；
（三）处置狂犬；
（四）查处无证养犬、不按规定携犬出户等行为；
（五）查处犬只扰民、放任或者驱使犬只恐吓、伤害他人等行为；
（六）监督管理犬只收容、留检场所；
（七）法律、法规规定的其他职责。
分项义务 · 「公安机关是养犬管理工作的主管部门，履行下列职责：」
-/
def check_c6901a439bd2_12 := review .obligation 7
theorem rule_c6901a439bd2_12 (xs : List Item) :
    check_c6901a439bd2_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c6901a439bd2_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c6901a439bd2_12 (List.replicate 7 .yes) = .clear := by decide
example : check_c6901a439bd2_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_c6901a439bd2_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第二十条　单位申请办理养犬登记，应当提交下列材料：
（一）统一社会信用代码证或者营业执照等证明主体资格的材料；
（二）专职驯养人员的身份证明；
（三）养犬安全管理制度；
（四）护卫区域的书面说明及图示；
（五）包含犬只用途、种类、数量的书面材料和犬只近期全身电子彩色照片；
（六）包含犬只饲养的地点和犬笼、犬舍等管理设施的书面材料；
（七）狂犬病免疫证明；
（八）法律、法规规定的其他材料。
分项义务 · 「单位申请办理养犬登记，应当提交下列材料：」
-/
def check_c6901a439bd2_20 := review .obligation 8
theorem rule_c6901a439bd2_20 (xs : List Item) :
    check_c6901a439bd2_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c6901a439bd2_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c6901a439bd2_20 (List.replicate 8 .yes) = .clear := by decide
example : check_c6901a439bd2_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_c6901a439bd2_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第二十五条　在重点管理区内携犬出户时，应当遵守下列规定：
（一）由完全民事行为能力人牵引或者陪伴牵引；
（二）为犬只束1.5米以内的非伸缩犬绳，主动避让他人；
（三）进入电梯、楼道等密闭空间或者人群密集场所，为犬只佩戴嘴套、怀抱犬只或者收紧犬绳并贴身携带犬只，或者将犬只装入犬袋（笼）；
（四）即时清理犬只排泄物；
（五）法律、法规的其他规定。
分项义务 · 「在重点管理区内携犬出户时，应当遵守下列规定：」
-/
def check_c6901a439bd2_25 := review .obligation 5
theorem rule_c6901a439bd2_25 (xs : List Item) :
    check_c6901a439bd2_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c6901a439bd2_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c6901a439bd2_25 (List.replicate 5 .yes) = .clear := by decide
example : check_c6901a439bd2_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_c6901a439bd2_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文
第三十七条　从事犬只养殖、销售、诊疗、美容、寄养、训练、展览、表演、竞赛等经营活动的，应当遵守下列规定：
（一）依法办理相关许可手续；
（二）制定养犬安全管理制度；
（三）犬只和经营场所符合动物防疫条件；
（四）除免疫、诊疗、人工繁育、交易或者有其他正当理由外，不得将犬只带出经营场所；
（五）采取措施，防止犬只扰民、伤人、影响环境卫生；
（六）法律、法规的其他规定。
举办犬只展览、表演、竞赛等活动的，组织者应当在活动开始七日前向活动所在地区公安机关备案。
从事犬只救助活动的行业协会、动物保护组织、志愿服务组织等社会组织，不得利用救助的犬只从事营利性活动。
分项义务 · 「从事犬只养殖、销售、诊疗、美容、寄养、训练、展览、表演、竞赛等经营活动的，应当遵守下列规定：」
-/
def check_c6901a439bd2_37 := review .obligation 6
theorem rule_c6901a439bd2_37 (xs : List Item) :
    check_c6901a439bd2_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c6901a439bd2_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c6901a439bd2_37 (List.replicate 6 .yes) = .clear := by decide
example : check_c6901a439bd2_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_c6901a439bd2_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理等活动。」
-/
def domain_44df46b30abd_2 : Domain := ⟨"湖北省", "武汉市", "养老服务及其监督管理等活动", false⟩
def check_44df46b30abd_2 := route domain_44df46b30abd_2
theorem rule_44df46b30abd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44df46b30abd_2 p c fact other = .included ↔ territory domain_44df46b30abd_2 p c ∧
    fact domain_44df46b30abd_2.subject = .yes ∧ (domain_44df46b30abd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44df46b30abd_2 p c fact other
example : check_44df46b30abd_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_44df46b30abd_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44df46b30abd_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文
第十六条　再生资源回收站（点）应当遵守下列规定：
（一）配备相应的储存设施设备，并符合消防、环境保护和环境卫生要求；
（二）不同种类的物品应当分类储存，并在储存设施、设备和场地的可视位置标示所存物品的名称；
（三）不得在回收储存易燃物品的场所内使用明火；
（四）法律、法规的其他规定。
分项义务 · 「再生资源回收站（点）应当遵守下列规定：」
-/
def check_365204189779_16 := review .obligation 4
theorem rule_365204189779_16 (xs : List Item) :
    check_365204189779_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_365204189779_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_365204189779_16 (List.replicate 4 .yes) = .clear := by decide
example : check_365204189779_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_365204189779_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文
第二条　本市行政区域内农业机械化促进工作及其农业机械科研生产、推广使用、销售维修、服务管理等活动，适用本办法。
地域和事项 · 「本市行政区域内农业机械化促进工作及其农业机械科研生产、推广使用、销售维修、服务管理等活动，适用本办法。」
-/
def domain_e964c7842c5b_2 : Domain := ⟨"湖北省", "武汉市", "农业机械化促进工作及其农业机械科研生产、推广使用、销售维修、服务管理等活动", false⟩
def check_e964c7842c5b_2 := route domain_e964c7842c5b_2
theorem rule_e964c7842c5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e964c7842c5b_2 p c fact other = .included ↔ territory domain_e964c7842c5b_2 p c ∧
    fact domain_e964c7842c5b_2.subject = .yes ∧ (domain_e964c7842c5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e964c7842c5b_2 p c fact other
example : check_e964c7842c5b_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_e964c7842c5b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e964c7842c5b_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文
第十三条　农业机械生产者、销售者应当对其生产、销售的农业机械产品质量负责，对不符合质量要求的农业机械产品应当按照国家有关规定负责修理、更换、退货。
农业机械生产者、销售者不得实施下列行为：
（一）生产、销售国家明令淘汰的农业机械；
（二）生产、销售利用残次零配件和报废机具部件拼装的农业机械；
（三）生产、销售不符合标准或者国家技术规范强制性要求的农业机械；
（四）国家、省规定禁止的其他行为。
农业机械产品不符合质量要求或者存在质量缺陷，给农业机械使用者造成农业生产损失或者人身伤害、财产损失的，应当依法赔偿。
分项禁止 · 「农业机械生产者、销售者不得实施下列行为：」
-/
def check_e964c7842c5b_13 := review .prohibition 4
theorem rule_e964c7842c5b_13 (xs : List Item) :
    check_e964c7842c5b_13 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e964c7842c5b_13 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e964c7842c5b_13 (List.replicate 4 .no) = .clear := by decide
example : check_e964c7842c5b_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_e964c7842c5b_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文
第十五条　农业机械维修者不得实施下列行为：
（一）超越核定的维修等级或者修理范围承揽维修业务；
（二）使用不符合标准或者技术规范的维修配件维修农业机械；
（三）利用维修零配件或者报废机具的部件拼装农业机械整机；
（四）承揽已报废的农业机械的维修业务；
（五）国家、省规定禁止的其他行为。
分项禁止 · 「农业机械维修者不得实施下列行为：」
-/
def check_e964c7842c5b_15 := review .prohibition 5
theorem rule_e964c7842c5b_15 (xs : List Item) :
    check_e964c7842c5b_15 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e964c7842c5b_15 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e964c7842c5b_15 (List.replicate 5 .no) = .clear := by decide
example : check_e964c7842c5b_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_e964c7842c5b_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文
第三条　人大街道工委履行下列职责：
（一）宣传宪法、法律、法规和人民代表大会及其常务委员会的决议、决定，协助区人大常委会保证宪法、法律、法规和人民代表大会及其常务委员会的决议、决定在本辖区内的遵守和执行；
（二）组织本辖区的区人民代表大会代表（以下简称区人大代表）开展联系选民、向原选区选民报告履职情况等活动，加强人大代表履职服务平台建设，为人大代表执行职务提供服务；
（三）协助本辖区的区人大代表提出议案、建议、批评和意见，协调和督促办理相关工作；
（四）组织本辖区的区人大代表听取街道办事处和区国家机关派驻街道工作机构的工作汇报；
（五）办理区人大常委会交办的执法检查、专项工作评议、本辖区的区人大代表的选举等工作；
（六）组织本辖区的各级人大代表围绕经济社会发展、基层民主法治建设和关系人民群众切身利益以及社会普遍关注的重大问题，开展视察、调研等活动；
（七）听取和反映本辖区的各级人大代表对人大街道工委、街道办事处和区国家机关派驻街道工作机构的建议、批评和意见；
（八）承办区人大常委会交办的其他工作。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_e756dbbe1a81_3 := review .obligation 8
theorem rule_e756dbbe1a81_3 (xs : List Item) :
    check_e756dbbe1a81_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e756dbbe1a81_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e756dbbe1a81_3 (List.replicate 8 .yes) = .clear := by decide
example : check_e756dbbe1a81_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_e756dbbe1a81_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文
第五条　人大街道工委主任履行下列职责：
（一）召集并主持人大街道工委会议；
（二）组织实施人大街道工委会议议定的有关事项；
（三）根据人大街道工委的工作计划组织本辖区的区人大代表开展活动，为其依法履行职责提供服务；
（四）联系本辖区的人大代表和人民群众，听取和反映人大代表、人民群众的意见和要求；
（五）主持人大街道工委的日常工作。
人大街道工委副主任协助主任工作。
分项义务 · 「人大街道工委主任履行下列职责：」
-/
def check_e756dbbe1a81_5 := review .obligation 5
theorem rule_e756dbbe1a81_5 (xs : List Item) :
    check_e756dbbe1a81_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e756dbbe1a81_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e756dbbe1a81_5 (List.replicate 5 .yes) = .clear := by decide
example : check_e756dbbe1a81_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_e756dbbe1a81_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文
第二十条　历史文化风貌街区保护规划应当包括下列内容：
（一）历史文化风貌街区的历史文化风貌特色及其保护准则；
（二）历史文化风貌街区的保护范围和建设控制地带；
（三）历史文化风貌街区的土地使用性质、开发强度、建筑高度、空间格局、环境景观的保护和控制要求；
（四）历史文化风貌街区内与历史文化风貌不协调的建（构）筑物的整改要求；
（五）实施方案；
（六）规划管理的其他要求和措施。
分项义务 · 「历史文化风貌街区保护规划应当包括下列内容：」
-/
def check_a8199ea501d2_20 := review .obligation 6
theorem rule_a8199ea501d2_20 (xs : List Item) :
    check_a8199ea501d2_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a8199ea501d2_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a8199ea501d2_20 (List.replicate 6 .yes) = .clear := by decide
example : check_a8199ea501d2_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_a8199ea501d2_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文
第三条　本条例适用于本市行政区域内古树、名木和古树后续资源的保护管理。
地域和事项 · 「本条例适用于本市行政区域内古树、名木和古树后续资源的保护管理。」
-/
def domain_c600f3dcce7b_3 : Domain := ⟨"湖北省", "武汉市", "古树、名木和古树后续资源的保护管理", false⟩
def check_c600f3dcce7b_3 := route domain_c600f3dcce7b_3
theorem rule_c600f3dcce7b_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c600f3dcce7b_3 p c fact other = .included ↔ territory domain_c600f3dcce7b_3 p c ∧
    fact domain_c600f3dcce7b_3.subject = .yes ∧ (domain_c600f3dcce7b_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_c600f3dcce7b_3 p c fact other
example : check_c600f3dcce7b_3 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_c600f3dcce7b_3 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c600f3dcce7b_3 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文
第二条　本条例适用于本市行政区域内地质灾害防治和地质环境保护等活动。
地域和事项 · 「本条例适用于本市行政区域内地质灾害防治和地质环境保护等活动。」
-/
def domain_e1a445aef35f_2 : Domain := ⟨"湖北省", "武汉市", "地质灾害防治和地质环境保护等活动", false⟩
def check_e1a445aef35f_2 := route domain_e1a445aef35f_2
theorem rule_e1a445aef35f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e1a445aef35f_2 p c fact other = .included ↔ territory domain_e1a445aef35f_2 p c ∧
    fact domain_e1a445aef35f_2.subject = .yes ∧ (domain_e1a445aef35f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e1a445aef35f_2 p c fact other
example : check_e1a445aef35f_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_e1a445aef35f_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e1a445aef35f_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文
第五十五条　建设活动的规划监督检查应当包括下列内容：
（一）建设工程是否经规划许可；
（二）建设工程是否按照规划许可的内容进行建设；
（三）建设工程是否经过规划条件核实；
（四）临时建设是否按照规定拆除；
（五）依法应当监督检查的其他事项。
分项义务 · 「建设活动的规划监督检查应当包括下列内容：」
-/
def check_052e8e0f0cf3_55 := review .obligation 5
theorem rule_052e8e0f0cf3_55 (xs : List Item) :
    check_052e8e0f0cf3_55 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_052e8e0f0cf3_55 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_052e8e0f0cf3_55 (List.replicate 5 .yes) = .clear := by decide
example : check_052e8e0f0cf3_55 (List.replicate 5 .unknown) = .pending := by decide
example : check_052e8e0f0cf3_55 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第十七条　经营者应当遵守下列规定：
（一）按照核准的线路、站点（码头）、时间从事营运；
（二）加强安全教育和安全管理，建立健全安全管理制度，保证营运安全；
（三）执行行业服务标准和规范，保证服务质量；
（四）执行政府价格主管部门依法核准的价格；
（五）接受乘客的监督，受理乘客的投诉。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_1af9c50b099a_17 := review .obligation 5
theorem rule_1af9c50b099a_17 (xs : List Item) :
    check_1af9c50b099a_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1af9c50b099a_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1af9c50b099a_17 (List.replicate 5 .yes) = .clear := by decide
example : check_1af9c50b099a_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_1af9c50b099a_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第十八条　经营者投入的营运车船，除应当符合机动车船国家技术安全标准外，还应当符合下列要求：
（一）车船整洁，服务设施齐备完好；
（二）在规定位置标明经营者、线路名称、行驶路线图和营运收费标准；
（三）在规定位置放置城市公共客运交通营运证和标明服务投诉电话号码；
（四）无人售票车装有投币箱、电子报站设施，使用IC卡投币的车辆验卡设施完好准确；
（五）空调车装有温度计、通风换气设备；
（六）轮渡按照规定配备安全救生设施。
分项义务 · 「经营者投入的营运车船，除应当符合机动车船国家技术安全标准外，还应当符合下列要求：」
-/
def check_1af9c50b099a_18 := review .obligation 6
theorem rule_1af9c50b099a_18 (xs : List Item) :
    check_1af9c50b099a_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1af9c50b099a_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1af9c50b099a_18 (List.replicate 6 .yes) = .clear := by decide
example : check_1af9c50b099a_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_1af9c50b099a_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第十九条　驾驶员和乘务员营运服务时应当遵守下列规定：
（一）着装整洁，佩戴标志，礼貌待客，周到服务；
（二）按照核准的收费标准收费，向乘客提供有效的等额票据；
（三）按照规定的行驶路线准点均衡运行，不得追抢、超载，不得中途甩站、逐客；
（四）在规定的站点（码头）停靠和上下乘客，不得无故拒载或者滞留；
（五）规范服务，准确报清线路、站点（码头）名称，提示安全注意事项，为老、幼、病、残、孕及怀抱小孩的乘客提供必要的帮助；
（六）保持车船整洁，不得向车船外抛洒垃圾，并劝阻乘客向车船外抛洒垃圾；
（七）不得拒绝或歧视持规定证件免费乘车船的乘客；
（八）不得在车船内吸烟，并劝阻乘客在车船内吸烟。
前款规定，应当在车船内公示。
分项义务 · 「驾驶员和乘务员营运服务时应当遵守下列规定：」
-/
def check_1af9c50b099a_19 := review .obligation 8
theorem rule_1af9c50b099a_19 (xs : List Item) :
    check_1af9c50b099a_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1af9c50b099a_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1af9c50b099a_19 (List.replicate 8 .yes) = .clear := by decide
example : check_1af9c50b099a_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_1af9c50b099a_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第二十三条　乘客享有获得安全、便捷客运服务的权利。遇有下列情形之一，乘客可以拒付车船费：
（一）不按照核准的收费标准收费的；
（二）不提供有效票据的；
（三）核定票价中包含空调费而未开启空调的；
（四）电子读卡机未开启或者发生故障，所持电子乘车卡无法使用的。
乘客乘坐车船时，因非交通事故造成人身意外伤害的，经营者应当依法承担相应的赔偿责任。
列举情形之一 · 「遇有下列情形之一，乘客可以拒付车船费：」
-/
def check_1af9c50b099a_23 := review .alternative 4
theorem rule_1af9c50b099a_23 (xs : List Item) :
    check_1af9c50b099a_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1af9c50b099a_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1af9c50b099a_23 (List.replicate 4 .no) = .clear := by decide
example : check_1af9c50b099a_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_1af9c50b099a_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文
第四十条　市交通行政部门、市城市公共客运交通管理机构和其他管理部门及其工作人员有下列行为之一的，由其所在单位或上级主管部门给予行政处分：
（一）不按规定办理城市公共客运交通营运手续的；
（二）不按规定履行监督管理职能，致使营运秩序混乱的；
（三）不按规定受理和处理投诉的；
（四）不按法律、法规规定实施行政处罚的；
（五）滥用职权、玩忽职守、徇私舞弊的。
有前款所列行为，造成他人经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
列举情形之一 · 「市交通行政部门、市城市公共客运交通管理机构和其他管理部门及其工作人员有下列行为之一的，由其所在单位或上级主管部门给予行政处分：」
-/
def check_1af9c50b099a_40 := review .alternative 5
theorem rule_1af9c50b099a_40 (xs : List Item) :
    check_1af9c50b099a_40 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1af9c50b099a_40 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1af9c50b099a_40 (List.replicate 5 .no) = .clear := by decide
example : check_1af9c50b099a_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_1af9c50b099a_40 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文
第二条　本条例适用于本市行政区域内城市更新及相关监督管理活动。
本条例所称城市更新，是指对城市空间形态和城市功能进行持续完善和优化调整的活动，包括：
（一）改造危旧房、老旧小区、城中村，提升城市居住品质；
（二）改造老旧街区、老旧工业园区、老旧厂区，促进城市产业升级；
（三）完善市政基础设施、公共服务设施和公共安全设施，推进新型基础设施建设，增强城市安全韧性；
（四）修复完善湖泊、河流、湿地、公园、山体、绿道、生态廊道以及城市生态基础设施，提升沿江、环湖生态环境品质，推动城市绿色发展；
（五）保护利用历史文化街区、优秀历史建筑、文物建筑等历史文化资源，塑造城市特色风貌；
（六）市人民政府确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内城市更新及相关监督管理活动。」
-/
def domain_88e8154fb0b1_2 : Domain := ⟨"湖北省", "武汉市", "城市更新及相关监督管理活动", false⟩
def check_88e8154fb0b1_2 := route domain_88e8154fb0b1_2
theorem rule_88e8154fb0b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88e8154fb0b1_2 p c fact other = .included ↔ territory domain_88e8154fb0b1_2 p c ∧
    fact domain_88e8154fb0b1_2.subject = .yes ∧ (domain_88e8154fb0b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88e8154fb0b1_2 p c fact other
example : check_88e8154fb0b1_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_88e8154fb0b1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88e8154fb0b1_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第六条　市、区城市管理部门是本级城市综合管理工作的主管部门，根据本条例授权履行下列职责：
（一）组织编制本级城市综合管理工作计划、实施方案和考核标准，经本级人民政府批准后组织实施；
（二）指挥、协调、监督本级城市综合管理相关部门开展城市综合管理工作；
（三）组织开展本级城市综合管理考核工作；
（四）行使城市管理相对集中行政处罚权；
（五）完成本级人民政府和上级交办的其他工作。
分项义务 · 「市、区城市管理部门是本级城市综合管理工作的主管部门，根据本条例授权履行下列职责：」
-/
def check_3af3303b7a9b_6 := review .obligation 5
theorem rule_3af3303b7a9b_6 (xs : List Item) :
    check_3af3303b7a9b_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3af3303b7a9b_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3af3303b7a9b_6 (List.replicate 5 .yes) = .clear := by decide
example : check_3af3303b7a9b_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_3af3303b7a9b_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文
第六十四条　有下列情形之一的，由公安机关交通管理部门按照《中华人民共和国道路交通安全法》、《湖北省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规的规定予以查处：
（一）行人、非机动车随意横穿道路、闯红灯或者跨越道路隔离设施的；
（二）机动车闯红灯的，在禁鸣区鸣喇叭的，或者在禁行区域内行使的；
（三）未经登记上牌的电动自行车上路行驶的；
（四）机动车驾驶人和乘车人向车外抛撒物品的。
警用、急救、抢险等车辆在出勤时不受前款第二项规定的限制。
列举情形之一 · 「有下列情形之一的，由公安机关交通管理部门按照《中华人民共和国道路交通安全法》、《湖北省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规的规定予以查处：」
-/
def check_3af3303b7a9b_64 := review .alternative 4
theorem rule_3af3303b7a9b_64 (xs : List Item) :
    check_3af3303b7a9b_64 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3af3303b7a9b_64 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3af3303b7a9b_64 (List.replicate 4 .no) = .clear := by decide
example : check_3af3303b7a9b_64 (List.replicate 4 .unknown) = .pending := by decide
example : check_3af3303b7a9b_64 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文
第二条　本条例适用于本市行政区域内的城市节约用水工作。
地域和事项 · 「本条例适用于本市行政区域内的城市节约用水工作。」
-/
def domain_6282b8a740fe_2 : Domain := ⟨"湖北省", "武汉市", "的城市节约用水工作", false⟩
def check_6282b8a740fe_2 := route domain_6282b8a740fe_2
theorem rule_6282b8a740fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6282b8a740fe_2 p c fact other = .included ↔ territory domain_6282b8a740fe_2 p c ∧
    fact domain_6282b8a740fe_2.subject = .yes ∧ (domain_6282b8a740fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6282b8a740fe_2 p c fact other
example : check_6282b8a740fe_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_6282b8a740fe_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6282b8a740fe_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第十七条　宗教活动场所管理组织应当履行下列职责：
（一）建立健全治安、消防、环境保护、文物及优秀历史建筑保护、卫生防疫等管理制度，做好相关工作，接受有关部门的监督检查；
（二）制订突发事件应急处置方案，并报公安机关和所在地的区人民政府宗教事务部门或者管委会备案；
（三）协助有关部门对本场所常住和暂住人员的登记、备案管理；
（四）定期向所在地的区人民政府宗教事务部门或者管委会提交本场所管理情况的报告；
（五）法律、法规规定的其他职责。
分项义务 · 「宗教活动场所管理组织应当履行下列职责：」
-/
def check_95f689ff31a6_17 := review .obligation 5
theorem rule_95f689ff31a6_17 (xs : List Item) :
    check_95f689ff31a6_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95f689ff31a6_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95f689ff31a6_17 (List.replicate 5 .yes) = .clear := by decide
example : check_95f689ff31a6_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_95f689ff31a6_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文
第二十七条　在宗教活动场所内举办大型宗教活动，宗教团体、宗教活动场所管理组织应当履行下列责任：
（一）制订活动方案、安全工作方案和突发事件应急处置预案，确定安全责任人及其职责；
（二）配备与活动安全工作相适应的安全保卫人员和相关工作人员；
（三）为活动的安全工作提供必需的物质或者经费保障；
（四）组织实施现场安全工作，开展安全检查，发现安全隐患及时消除，并向有关部门报告；
（五）需要临时搭建灯光、看台等设施的，按照国家有关安全标准搭建；
（六）对参加活动的人员进行安全宣传和教育，及时劝阻和制止妨碍活动秩序的行为，发现违法犯罪行为及时向公安机关报告；
（七）法律、法规规定应当履行的其他责任。
大型宗教活动举办地的乡、镇人民政府和街道办事处以及市、区人民政府有关部门，应当按照各自职责实施必要的管理，提供必要的支持，保证活动安全、有序进行。
分项义务 · 「在宗教活动场所内举办大型宗教活动，宗教团体、宗教活动场所管理组织应当履行下列责任：」
-/
def check_95f689ff31a6_27 := review .obligation 7
theorem rule_95f689ff31a6_27 (xs : List Item) :
    check_95f689ff31a6_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_95f689ff31a6_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_95f689ff31a6_27 (List.replicate 7 .yes) = .clear := by decide
example : check_95f689ff31a6_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_95f689ff31a6_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文
第二条　本办法适用于本市行政区域内循环经济发展工作。
地域和事项 · 「本办法适用于本市行政区域内循环经济发展工作。」
-/
def domain_f13be06f7fe1_2 : Domain := ⟨"湖北省", "武汉市", "循环经济发展工作", false⟩
def check_f13be06f7fe1_2 := route domain_f13be06f7fe1_2
theorem rule_f13be06f7fe1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f13be06f7fe1_2 p c fact other = .included ↔ territory domain_f13be06f7fe1_2 p c ∧
    fact domain_f13be06f7fe1_2.subject = .yes ∧ (domain_f13be06f7fe1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f13be06f7fe1_2 p c fact other
example : check_f13be06f7fe1_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_f13be06f7fe1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f13be06f7fe1_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文
第二条　本办法适用于本市行政区域内红十字会工作及其相关活动。
地域和事项 · 「本办法适用于本市行政区域内红十字会工作及其相关活动。」
-/
def domain_40b5b63a820c_2 : Domain := ⟨"湖北省", "武汉市", "红十字会工作及其相关活动", false⟩
def check_40b5b63a820c_2 := route domain_40b5b63a820c_2
theorem rule_40b5b63a820c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40b5b63a820c_2 p c fact other = .included ↔ territory domain_40b5b63a820c_2 p c ∧
    fact domain_40b5b63a820c_2.subject = .yes ∧ (domain_40b5b63a820c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40b5b63a820c_2 p c fact other
example : check_40b5b63a820c_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_40b5b63a820c_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40b5b63a820c_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第二十九条　公安交管部门根据道路交通状况，在城市道路范围内施划、调整道路停车泊位，应当遵循下列规定：
（一）不影响行人、车辆的通行；
（二）不得占用消防通道、医疗急救通道和市政基础设施，不得妨碍消防设施、医疗急救设施和市政基础设施的正常使用；
（三）符合区域道路停车总量控制要求。
公安交管部门根据道路交通状况，可以在特定的时段和路段禁止车辆在道路停车泊位上停放，并及时向社会公示。
分项义务 · 「公安交管部门根据道路交通状况，在城市道路范围内施划、调整道路停车泊位，应当遵循下列规定：」
-/
def check_d0d85bf6baa2_29 := review .obligation 3
theorem rule_d0d85bf6baa2_29 (xs : List Item) :
    check_d0d85bf6baa2_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d0d85bf6baa2_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d0d85bf6baa2_29 (List.replicate 3 .yes) = .clear := by decide
example : check_d0d85bf6baa2_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_d0d85bf6baa2_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第四十一条　驾驶渣土运输车、水泥搅拌车应当遵守下列规定：
（一）按照规定悬挂车辆号牌、喷涂放大号牌，保持车辆号牌和放大号牌清晰、完整，不得故意遮挡、污损；
（二）按照公安交管部门指定的运输路线和时间行驶；
（三）严禁超高、超载、超速；
（四）法律、法规规定的其他行为。
运输单位应当加强对渣土运输车、水泥搅拌车及其驾驶人的管理，落实交通安全责任制。
分项义务 · 「驾驶渣土运输车、水泥搅拌车应当遵守下列规定：」
-/
def check_d0d85bf6baa2_41 := review .obligation 4
theorem rule_d0d85bf6baa2_41 (xs : List Item) :
    check_d0d85bf6baa2_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0d85bf6baa2_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0d85bf6baa2_41 (List.replicate 4 .yes) = .clear := by decide
example : check_d0d85bf6baa2_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0d85bf6baa2_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第四十四条　行人不得有下列行为：
（一）不按交通信号灯指示通过人行横道；
（二）在机动车专用道内行走、停留；
（三）在车行道上发放广告、兜售物品；
（四）跨越、倚坐道路交通安全隔离设施；
（五）法律、法规禁止的其他行为。
在道路上从事测量、清扫、维修等作业的，应当合理安排作业时间和作业方式，遵守安全作业规程，不得影响道路正常通行和交通安全。
分项禁止 · 「行人不得有下列行为：」
-/
def check_d0d85bf6baa2_44 := review .prohibition 5
theorem rule_d0d85bf6baa2_44 (xs : List Item) :
    check_d0d85bf6baa2_44 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_d0d85bf6baa2_44 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_d0d85bf6baa2_44 (List.replicate 5 .no) = .clear := by decide
example : check_d0d85bf6baa2_44 (List.replicate 5 .unknown) = .pending := by decide
example : check_d0d85bf6baa2_44 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第四十九条　从事道路旅客运输、货物运输经营或者其他拥有专业运输车辆的单位除应当遵守本办法第四十八条的规定外，还应当遵守下列规定：
（一）对本单位专业运输车辆及其驾驶人进行登记，对驾驶人进行安全培训、考核，建立档案；
（二）所属专业运输车辆的驾驶人具备相应资质，并与之签订交通安全责任书；
（三）掌握本单位机动车驾驶人的交通违法信息，对有违法行为的机动车驾驶人进行专项教育；
（四）按照法律、法规的规定安装行驶记录仪，并定期对行驶记录设备记载的行驶状态信息进行检查和分析，落实防范措施。
分项义务 · 「从事道路旅客运输、货物运输经营或者其他拥有专业运输车辆的单位除应当遵守本办法第四十八条的规定外，还应当遵守下列规定：」
-/
def check_d0d85bf6baa2_49 := review .obligation 4
theorem rule_d0d85bf6baa2_49 (xs : List Item) :
    check_d0d85bf6baa2_49 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0d85bf6baa2_49 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0d85bf6baa2_49 (List.replicate 4 .yes) = .clear := by decide
example : check_d0d85bf6baa2_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0d85bf6baa2_49 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文
第六十一条　有下列行为之一的，由公安交管部门责令改正，并处五十元罚款：
（一）未经本市公安交管部门登记上牌的电动自行车、残疾人机动轮椅车在本市道路上行驶的；
（二）使用其他电动自行车、残疾人机动轮椅车的号牌、登记证、行驶证的；
（三）改变电动自行车、残疾人机动轮椅车的外形结构、主要技术参数，加装遮阳伞、顶篷、座位等妨碍交通安全装置的；
（四）饮酒后驾驶电动自行车、残疾人机动轮椅车的；
（五）残疾人驾驶残疾人机动轮椅车搭乘人员的；
（六）驾驶电动自行车违反规定载人的；
（七）违反公安交管部门有关非机动车、行人限制通行、禁止通行规定的；
（八）非机动车违反交通信号通行、逆向行驶或者未在规定的地点停放的。
有第六十条第一项、第二项和本条第一项至四项规定行为的，公安交管部门可以扣留车辆、没收非法装置。
列举情形之一 · 「有下列行为之一的，由公安交管部门责令改正，并处五十元罚款：」
-/
def check_d0d85bf6baa2_61 := review .alternative 8
theorem rule_d0d85bf6baa2_61 (xs : List Item) :
    check_d0d85bf6baa2_61 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_d0d85bf6baa2_61 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_d0d85bf6baa2_61 (List.replicate 8 .no) = .clear := by decide
example : check_d0d85bf6baa2_61 (List.replicate 8 .unknown) = .pending := by decide
example : check_d0d85bf6baa2_61 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第二条　本条例适用于本市行政区域内客运出租汽车的经营及其监督管理活动。
本条例所称客运出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营及其监督管理活动。」
-/
def domain_4def67cc9945_2 : Domain := ⟨"湖北省", "武汉市", "客运出租汽车的经营及其监督管理活动", false⟩
def check_4def67cc9945_2 := route domain_4def67cc9945_2
theorem rule_4def67cc9945_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4def67cc9945_2 p c fact other = .included ↔ territory domain_4def67cc9945_2 p c ∧
    fact domain_4def67cc9945_2.subject = .yes ∧ (domain_4def67cc9945_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4def67cc9945_2 p c fact other
example : check_4def67cc9945_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_4def67cc9945_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4def67cc9945_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第十二条　申请从事巡游车经营的企业，应当符合下列条件：
（一）依法办理企业法人登记；
（二）有符合国家规定的安全生产条件；
（三）有与经营规模相适应的资金、经营场所和停车场地；
（四）有符合规定的车辆和驾驶员；
（五）有符合规定的管理制度和管理人员；
（六）法律、法规规定的其他条件。
从事巡游车经营的自然人，应当取得本条例规定的客运出租汽车驾驶员从业资格证（以下简称从业资格证），并有符合规定的车辆和车辆停放场地。
分项义务 · 「申请从事巡游车经营的企业，应当符合下列条件：」
-/
def check_4def67cc9945_12 := review .obligation 6
theorem rule_4def67cc9945_12 (xs : List Item) :
    check_4def67cc9945_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4def67cc9945_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4def67cc9945_12 (List.replicate 6 .yes) = .clear := by decide
example : check_4def67cc9945_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_4def67cc9945_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第二十七条　巡游车经营企业和网约车平台公司应当遵守下列规定：
（一）依法与驾驶员签订经营合同或者劳动合同，明确双方权利义务，开展有关法律法规、职业道德、服务规范和安全营运等方面的培训，保障驾驶员的合法权益；
（二）提供服务的车辆符合营运相关标准、条件，驾驶员依法取得相关营运服务证件；
（三）按照规定办理营运车辆相关保险；
（四）对服务中发生安全责任事故致乘客遭受损害的，承担先行赔付责任；
（五）按照规定维护车载设施设备；
（六）建立服务评价体系和乘客投诉、举报处理制度，设立二十四小时服务投诉、举报咨询电话，按照规定处理乘客投诉、举报；
（七）向交通运输主管部门实时准确传输车辆营运信息；
（八）法律、法规规定的其他要求。
分项义务 · 「巡游车经营企业和网约车平台公司应当遵守下列规定：」
-/
def check_4def67cc9945_27 := review .obligation 8
theorem rule_4def67cc9945_27 (xs : List Item) :
    check_4def67cc9945_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4def67cc9945_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4def67cc9945_27 (List.replicate 8 .yes) = .clear := by decide
example : check_4def67cc9945_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_4def67cc9945_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第二十八条　驾驶员应当遵守下列规定：
（一）随车携带从业资格证和巡游车道路运输证或者网约车运输证；
（二）保持车身内外整洁、设施设备完好；
（三）按照规定的计程计价方式和标准收费，提供符合税务部门规定的发票；
（四）按照乘客意愿使用空调、音响等服务设备；
（五）未经乘客允许不得另载其他乘客；
（六）不得在车内吸烟，营运中不得进食；
（七）法律、法规规定的其他要求。
分项义务 · 「驾驶员应当遵守下列规定：」
-/
def check_4def67cc9945_28 := review .obligation 7
theorem rule_4def67cc9945_28 (xs : List Item) :
    check_4def67cc9945_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4def67cc9945_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4def67cc9945_28 (List.replicate 7 .yes) = .clear := by decide
example : check_4def67cc9945_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_4def67cc9945_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第三十二条　驾驶员在从事巡游车营运服务过程中应当遵守下列规定：
（一）在有客、空车待租、暂停服务和电召时，显示明确标志；
（二）不得议价、中途甩客倒客、故意绕道行驶；
（三）在机场、火车站、客运码头、长途客运汽车站、旅游景点和其他主要人流集散地载客时，应当文明排队，服从调度；
（四）不得使用未经检定或者检定不合格的计价器，不得私自拆除、改装计价器，不得破坏计价及附属管理功能；
（五）法律、法规规定的其他要求。
分项义务 · 「驾驶员在从事巡游车营运服务过程中应当遵守下列规定：」
-/
def check_4def67cc9945_32 := review .obligation 5
theorem rule_4def67cc9945_32 (xs : List Item) :
    check_4def67cc9945_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4def67cc9945_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4def67cc9945_32 (List.replicate 5 .yes) = .clear := by decide
example : check_4def67cc9945_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_4def67cc9945_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文
第三十六条　驾驶员在从事网约车营运服务过程中应当遵守下列规定：
（一）约车成功后主动与乘客联系，确认上车时间、地点等信息；
（二）按照服务平台生成的订单提供营运服务，不得拒载、中途甩客倒客、故意绕道行驶；
（三）不得通过未取得经营许可的网约车平台或者使用未取得经营许可的车辆提供营运服务；
（四）不得巡游揽客，不得在巡游车营业站排队候客；
（五）法律、法规、规章规定的其他要求。
分项义务 · 「驾驶员在从事网约车营运服务过程中应当遵守下列规定：」
-/
def check_4def67cc9945_36 := review .obligation 5
theorem rule_4def67cc9945_36 (xs : List Item) :
    check_4def67cc9945_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4def67cc9945_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4def67cc9945_36 (List.replicate 5 .yes) = .clear := by decide
example : check_4def67cc9945_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_4def67cc9945_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文
第二条　本条例适用于本市行政区域内由国家认定的各少数民族的合法权益的保障。
地域和事项 · 「本条例适用于本市行政区域内由国家认定的各少数民族的合法权益的保障。」
-/
def domain_99f506cd5744_2 : Domain := ⟨"湖北省", "武汉市", "由国家认定的各少数民族的合法权益的保障", false⟩
def check_99f506cd5744_2 := route domain_99f506cd5744_2
theorem rule_99f506cd5744_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99f506cd5744_2 p c fact other = .included ↔ territory domain_99f506cd5744_2 p c ∧
    fact domain_99f506cd5744_2.subject = .yes ∧ (domain_99f506cd5744_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99f506cd5744_2 p c fact other
example : check_99f506cd5744_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_99f506cd5744_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99f506cd5744_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文
第二条　本条例适用于本市行政区域内建筑节能和新型墙体材料应用的管理。
地域和事项 · 「本条例适用于本市行政区域内建筑节能和新型墙体材料应用的管理。」
-/
def domain_72b048b017f6_2 : Domain := ⟨"湖北省", "武汉市", "建筑节能和新型墙体材料应用的管理", false⟩
def check_72b048b017f6_2 := route domain_72b048b017f6_2
theorem rule_72b048b017f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72b048b017f6_2 p c fact other = .included ↔ territory domain_72b048b017f6_2 p c ∧
    fact domain_72b048b017f6_2.subject = .yes ∧ (domain_72b048b017f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72b048b017f6_2 p c fact other
example : check_72b048b017f6_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_72b048b017f6_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72b048b017f6_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文
第二条　本市行政区域内的志愿者、志愿服务组织和志愿服务，适用本条例。
地域和事项 · 「本市行政区域内的志愿者、志愿服务组织和志愿服务，适用本条例。」
-/
def domain_365b5dc7a592_2 : Domain := ⟨"湖北省", "武汉市", "的志愿者、志愿服务组织和志愿服务", false⟩
def check_365b5dc7a592_2 := route domain_365b5dc7a592_2
theorem rule_365b5dc7a592_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_365b5dc7a592_2 p c fact other = .included ↔ territory domain_365b5dc7a592_2 p c ∧
    fact domain_365b5dc7a592_2.subject = .yes ∧ (domain_365b5dc7a592_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_365b5dc7a592_2 p c fact other
example : check_365b5dc7a592_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_365b5dc7a592_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_365b5dc7a592_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文
第十三条　志愿者应当履行下列义务：
（一）履行志愿服务承诺或者志愿服务协议约定的义务；
（二）掌握必要的志愿服务知识和技能；
（三）因故中止或者终止志愿服务活动时，及时告知志愿服务组织者和志愿服务对象；
（四）尊重志愿服务对象，不得损害志愿服务对象的合法权益；
（五）不得以志愿者身份或者志愿服务组织的名义从事营利性活动，不得向志愿服务对象收取或者变相收取报酬；
（六）不得泄露在参与志愿服务活动过程中知悉的商业秘密、个人隐私和其他依法受保护的信息；
（七）法律、法规以及志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_365b5dc7a592_13 := review .obligation 7
theorem rule_365b5dc7a592_13 (xs : List Item) :
    check_365b5dc7a592_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_365b5dc7a592_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_365b5dc7a592_13 (List.replicate 7 .yes) = .clear := by decide
example : check_365b5dc7a592_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_365b5dc7a592_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文
第十六条　志愿服务组织应当履行下列职责：
（一）建立健全志愿服务相关制度；
（二）制定志愿服务计划，组织和开展志愿服务活动并提供必要的条件；
（三）真实、准确、完整地发布志愿服务组织及相关活动信息；
（四）开展志愿者招募、注册、培训、考核、管理、表彰等工作；
（五）建立志愿者服务档案，真实记录志愿服务时间、内容和评价，并根据志愿者申请，如实出具相关证明；
（六）依法筹集、接收、使用和管理志愿服务活动的资金和物资；
（七）开展志愿服务的宣传、合作与交流活动；
（八）维护志愿者的合法权益；
（九）法律、法规以及志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_365b5dc7a592_16 := review .obligation 9
theorem rule_365b5dc7a592_16 (xs : List Item) :
    check_365b5dc7a592_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_365b5dc7a592_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_365b5dc7a592_16 (List.replicate 9 .yes) = .clear := by decide
example : check_365b5dc7a592_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_365b5dc7a592_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文
第二十一条　志愿服务组织提供志愿服务应当遵守下列规定：
（一）向社会公开其志愿服务的具体内容和方式；
（二）为志愿者提供相应的安全、交通、误餐等保障；
（三）非经志愿者同意，不得安排其从事超出约定范围的服务；
（四）非经志愿者同意，不得公开志愿者的个人隐私等信息；
（五）法律、法规的其他规定。
分项义务 · 「志愿服务组织提供志愿服务应当遵守下列规定：」
-/
def check_365b5dc7a592_21 := review .obligation 5
theorem rule_365b5dc7a592_21 (xs : List Item) :
    check_365b5dc7a592_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_365b5dc7a592_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_365b5dc7a592_21 (List.replicate 5 .yes) = .clear := by decide
example : check_365b5dc7a592_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_365b5dc7a592_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文
第二十三条　志愿服务协议应当包括下列内容：
（一）当事人基本信息；
（二）志愿服务活动的内容、时间、地点和方式；
（三）当事人的权利、义务；
（四）志愿服务的基本条件；
（五）风险以及基本保障措施；
（六）相关责任条款；
（七）协议的变更和解除；
（八）争议解决方式；
（九）需要明确的其他事项。
分项义务 · 「志愿服务协议应当包括下列内容：」
-/
def check_365b5dc7a592_23 := review .obligation 9
theorem rule_365b5dc7a592_23 (xs : List Item) :
    check_365b5dc7a592_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_365b5dc7a592_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_365b5dc7a592_23 (List.replicate 9 .yes) = .clear := by decide
example : check_365b5dc7a592_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_365b5dc7a592_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第十五条　禁止实施下列危害房屋安全的行为：
（一）未经原设计单位或者具有相应资质等级的设计单位提出设计方案，且未经施工图设计审查机构审查同意，擅自变动建筑主体和承重结构；
（二）在承重墙上开挖壁柜、门窗洞口或者扩大房屋承重墙上原有的门、窗尺寸；
（三）超过设计标准增大荷载；
（四）在楼面、屋面结构层开凿洞口或者扩大洞口；
（五）降低房屋地面地坪标高；
（六）拆除或者改变商场、宾馆、饭店、影剧院、体育场馆等大型建筑中具有房屋抗震、防火整体功能的主体结构；
（七）违法存放爆炸性、毒害性、放射性、腐蚀性等危险性物品；
（八）擅自改变房屋使用性质，或者将住房原设计的房间分隔后出租，危害房屋安全；
（九）法律、法规、规章禁止的其他危害房屋安全的行为。
分项禁止 · 「禁止实施下列危害房屋安全的行为：」
-/
def check_de65460be91e_15 := review .prohibition 9
theorem rule_de65460be91e_15 (xs : List Item) :
    check_de65460be91e_15 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_de65460be91e_15 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_de65460be91e_15 (List.replicate 9 .no) = .clear := by decide
example : check_de65460be91e_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_de65460be91e_15 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第十八条　本市实行房屋安全鉴定单位名录管理制度。具体办法由市房屋主管部门另行制定。
房屋安全鉴定单位应当具备下列条件：
（一）具有独立的法人资格；
（二）具有必要的专业性设备、设施；
（三）具有实践经验的建筑结构及其他相关专业技术人员，其中至少有两名国家注册结构工程师和一名结构专业副高以上职称的专业技术人员；
（四）法律法规规定的其他条件。
符合条件的房屋安全鉴定单位应当将相关资料报送房屋主管部门。
房屋主管部门应当将符合条件的房屋安全鉴定单位列入房屋安全鉴定单位名录，每两年向社会公布一次。
房屋安全鉴定委托人应当从房屋主管部门公布的名录中选择房屋安全鉴定单位进行房屋安全鉴定。
分项义务 · 「房屋安全鉴定单位应当具备下列条件：」
-/
def check_de65460be91e_18 := review .obligation 4
theorem rule_de65460be91e_18 (xs : List Item) :
    check_de65460be91e_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de65460be91e_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de65460be91e_18 (List.replicate 4 .yes) = .clear := by decide
example : check_de65460be91e_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_de65460be91e_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文
第四十二条　有下列情形之一的，区房屋主管部门应当及时到现场查勘：
（一）接到相关当事人的报警、投诉的；
（二）相关部门、单位反映在房屋安全检查中发现房屋存在安全隐患的；
（三）通过其他方式和渠道获知房屋存在安全隐患的。
区房屋主管部门经现场查勘后发现确有房屋安全隐患的，应当告知房屋安全责任人委托房屋安全鉴定单位进行鉴定。发现房屋存在重大险情的，应当采取应急排险措施。
列举情形之一 · 「有下列情形之一的，区房屋主管部门应当及时到现场查勘：」
-/
def check_de65460be91e_42 := review .alternative 3
theorem rule_de65460be91e_42 (xs : List Item) :
    check_de65460be91e_42 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_de65460be91e_42 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_de65460be91e_42 (List.replicate 3 .no) = .clear := by decide
example : check_de65460be91e_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_de65460be91e_42 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文
第二条　本条例适用于本市行政区域内托育服务及相关支持保障、监督管理等活动。
本条例所称托育服务，是指由托育机构、托育点、幼儿园托班等托育服务组织对三周岁以下婴幼儿实施的全日制、半日制、计时制或者临时的照护和保育。
地域和事项 · 「本条例适用于本市行政区域内托育服务及相关支持保障、监督管理等活动。」
-/
def domain_a361da0f0272_2 : Domain := ⟨"湖北省", "武汉市", "托育服务及相关支持保障、监督管理等活动", false⟩
def check_a361da0f0272_2 := route domain_a361da0f0272_2
theorem rule_a361da0f0272_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a361da0f0272_2 p c fact other = .included ↔ territory domain_a361da0f0272_2 p c ∧
    fact domain_a361da0f0272_2.subject = .yes ∧ (domain_a361da0f0272_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a361da0f0272_2 p c fact other
example : check_a361da0f0272_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_a361da0f0272_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a361da0f0272_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第二条　本市行政区域内控制吸烟工作，适用本条例。
地域和事项 · 「本市行政区域内控制吸烟工作，适用本条例。」
-/
def domain_a55396d5dbd2_2 : Domain := ⟨"湖北省", "武汉市", "控制吸烟工作", false⟩
def check_a55396d5dbd2_2 := route domain_a55396d5dbd2_2
theorem rule_a55396d5dbd2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a55396d5dbd2_2 p c fact other = .included ↔ territory domain_a55396d5dbd2_2 p c ∧
    fact domain_a55396d5dbd2_2.subject = .yes ∧ (domain_a55396d5dbd2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a55396d5dbd2_2 p c fact other
example : check_a55396d5dbd2_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_a55396d5dbd2_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a55396d5dbd2_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第九条　公共场所非禁止吸烟的室外区域，可以设置吸烟点。
吸烟点的设置应当遵守下列规定：
（一）符合消防技术标准；
（二）避开人群密集区域和行人必经的主要通道；
（三）设置明显的指引标识、吸烟点标识和吸烟有害健康的警示标识；
（四）配置烟灰缸等器具。
分项义务 · 「吸烟点的设置应当遵守下列规定：」
-/
def check_a55396d5dbd2_9 := review .obligation 4
theorem rule_a55396d5dbd2_9 (xs : List Item) :
    check_a55396d5dbd2_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a55396d5dbd2_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a55396d5dbd2_9 (List.replicate 4 .yes) = .clear := by decide
example : check_a55396d5dbd2_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_a55396d5dbd2_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文
第十一条　禁止吸烟场所的经营者、管理者应当履行下列义务：
(一)建立控制吸烟管理制度，指定控制吸烟监督员，开展控制吸烟宣传教育工作；
(二)不得放置与吸烟有关的器具或者附有烟草广告的物品；
(三)在场所的入口及其他显著位置设置醒目、清晰的禁止吸烟标识，公布投诉举报电话；
(四)对在场所内吸烟的人予以劝阻，对不听劝阻的要求其离开；对拒绝离开的，向有关部门报告。
前款规定的经营者、管理者可以采用烟雾报警、浓度监测、视频图像采集等技术手段，对禁止吸烟场所实施监控。
分项义务 · 「禁止吸烟场所的经营者、管理者应当履行下列义务：」
-/
def check_a55396d5dbd2_11 := review .obligation 4
theorem rule_a55396d5dbd2_11 (xs : List Item) :
    check_a55396d5dbd2_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a55396d5dbd2_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a55396d5dbd2_11 (List.replicate 4 .yes) = .clear := by decide
example : check_a55396d5dbd2_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_a55396d5dbd2_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第二条　本条例适用于本市行政区域内违法建设的控制和查处及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内违法建设的控制和查处及相关管理活动。」
-/
def domain_382b34c31b66_2 : Domain := ⟨"湖北省", "武汉市", "违法建设的控制和查处及相关管理活动", false⟩
def check_382b34c31b66_2 := route domain_382b34c31b66_2
theorem rule_382b34c31b66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_382b34c31b66_2 p c fact other = .included ↔ territory domain_382b34c31b66_2 p c ∧
    fact domain_382b34c31b66_2.subject = .yes ∧ (domain_382b34c31b66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_382b34c31b66_2 p c fact other
example : check_382b34c31b66_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_382b34c31b66_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_382b34c31b66_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文
第十四条　相关单位应当遵守下列规定：
（一）市政公用服务单位不得为违法建设办理供水、供电、供气、供热、通信等服务手续；
（二）建设工程设计单位不得为未取得建设工程规划许可证的建设项目出具正式的设计施工图纸；
（三）施工单位不得承建违法建设项目；
（四）工程监理单位不得为违法建设提供监理服务；
（五）房地产经纪机构不得为违法建设提供经纪服务。
分项义务 · 「相关单位应当遵守下列规定：」
-/
def check_382b34c31b66_14 := review .obligation 5
theorem rule_382b34c31b66_14 (xs : List Item) :
    check_382b34c31b66_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_382b34c31b66_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_382b34c31b66_14 (List.replicate 5 .yes) = .clear := by decide
example : check_382b34c31b66_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_382b34c31b66_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文
第二条　本条例适用于本市行政区域内推进科技创新中心建设的相关工作。
地域和事项 · 「本条例适用于本市行政区域内推进科技创新中心建设的相关工作。」
-/
def domain_0a33ebb02b22_2 : Domain := ⟨"湖北省", "武汉市", "推进科技创新中心建设的相关工作", false⟩
def check_0a33ebb02b22_2 := route domain_0a33ebb02b22_2
theorem rule_0a33ebb02b22_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a33ebb02b22_2 p c fact other = .included ↔ territory domain_0a33ebb02b22_2 p c ∧
    fact domain_0a33ebb02b22_2.subject = .yes ∧ (domain_0a33ebb02b22_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a33ebb02b22_2 p c fact other
example : check_0a33ebb02b22_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_0a33ebb02b22_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a33ebb02b22_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文
第二十条　审计机关在政府投资项目审计中发现被审计单位有下列情形之一，属于由其他有关部门处理的，应当制作审计移送处理书，连同相关资料移送有关部门：
（一）建设、勘察、设计、施工、监理、采购、供货等活动未依法经过招标投标，或者违法分包、转包的；
（二）概算调整未按照规定程序报批的；
（三）设计变更和现场签证未按照规定程序进行的；
（四）设备和材料的采购、保管、使用手续不完备，造成严重损失浪费的；
（五）因勘察、设计单位的责任造成预算严重失控的；
（六）工程造价咨询机构编制虚假工程造价文件，或者少算、高估冒算工程造价，或者串通虚报工程造价的；
（七）违反法律、法规规定的其他情形。
有关部门收到移送处理书后，应当依法调查处理，并将调查处理情况书面告知审计机关。
列举情形之一 · 「审计机关在政府投资项目审计中发现被审计单位有下列情形之一，属于由其他有关部门处理的，应当制作审计移送处理书，连同相关资料移送有关部门：」
-/
def check_d6ecd238b10b_20 := review .alternative 7
theorem rule_d6ecd238b10b_20 (xs : List Item) :
    check_d6ecd238b10b_20 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_d6ecd238b10b_20 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_d6ecd238b10b_20 (List.replicate 7 .no) = .clear := by decide
example : check_d6ecd238b10b_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_d6ecd238b10b_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_5d0326d43d71_2 : Domain := ⟨"湖北省", "武汉市", "的文明行为促进工作", false⟩
def check_5d0326d43d71_2 := route domain_5d0326d43d71_2
theorem rule_5d0326d43d71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d0326d43d71_2 p c fact other = .included ↔ territory domain_5d0326d43d71_2 p c ∧
    fact domain_5d0326d43d71_2.subject = .yes ∧ (domain_5d0326d43d71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d0326d43d71_2 p c fact other
example : check_5d0326d43d71_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_5d0326d43d71_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d0326d43d71_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文
第四条　市、区精神文明建设工作机构应当履行下列职责：
（一）拟订文明行为促进工作规划；
（二）指导、协调相关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作情况；
（四）定期评估和通报本条例的实施情况；
（五）办理有关建议、投诉；
（六）其他有关文明行为促进工作。
市、区人民政府有关部门应当按照各自职责做好文明行为促进工作。
分项义务 · 「市、区精神文明建设工作机构应当履行下列职责：」
-/
def check_5d0326d43d71_4 := review .obligation 6
theorem rule_5d0326d43d71_4 (xs : List Item) :
    check_5d0326d43d71_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5d0326d43d71_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5d0326d43d71_4 (List.replicate 6 .yes) = .clear := by decide
example : check_5d0326d43d71_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_5d0326d43d71_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文
第二条　本规定适用于本市行政区域内的文物保护、利用和管理。
地域和事项 · 「本规定适用于本市行政区域内的文物保护、利用和管理。」
-/
def domain_11341d9b6433_2 : Domain := ⟨"湖北省", "武汉市", "的文物保护、利用和管理", false⟩
def check_11341d9b6433_2 := route domain_11341d9b6433_2
theorem rule_11341d9b6433_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11341d9b6433_2 p c fact other = .included ↔ territory domain_11341d9b6433_2 p c ∧
    fact domain_11341d9b6433_2.subject = .yes ∧ (domain_11341d9b6433_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11341d9b6433_2 p c fact other
example : check_11341d9b6433_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_11341d9b6433_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11341d9b6433_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文
第五条　市、区人民政府设立未成年人保护委员会，其办事机构设在同级共产主义青年团委员会，工作经费列入财政预算。
未成年人保护委员会履行下列职责：
（一）宣传贯彻有关未成年人保护的法律法规，并对实施情况进行监督、检查；
（二）制定未成年人保护工作发展规划、年度工作计划和相关工作制度；
（三）组织、指导、协调、督促有关部门做好未成年人保护、教育和救助工作；
（四）建立12355未成年人保护综合服务平台，受理有关未成年人权益保护的求助、投诉、举报、建议和咨询，督促有关部门及时处理；
（五）开展未成年人保护工作的调查研究，建立健全未成年人风险评估机制，向同级人民政府和有关部门提出意见和建议；
（六）加强未成年人保护专业社会工作者、志愿者等工作队伍建设；
（七）向同级人民政府提出表彰、奖励在未成年人保护工作中取得显著成绩的组织和个人的建议；
（八）做好有关未成年人保护的其他工作。
未成年人保护委员会依法设立未成年人保护基金，用于未成年人保护事业。
分项义务 · 「未成年人保护委员会履行下列职责：」
-/
def check_486b456528a5_5 := review .obligation 8
theorem rule_486b456528a5_5 (xs : List Item) :
    check_486b456528a5_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_486b456528a5_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_486b456528a5_5 (List.replicate 8 .yes) = .clear := by decide
example : check_486b456528a5_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_486b456528a5_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文
第十八条　机动车排放检验机构应当遵守下列规定：
（一）按照规定的业务范围、机构地址、检验地址、有效期限开展机动车排放检验；
（二）按照国家、省和本市规定的排放检验方法、技术规范进行检验，提供真实、准确、完整的检验报告；
（三）检验使用的设施、设备应当符合法律、行政法规规定和国家标准；
（四）定期开展内部检测线的比对和检验设备的校准；
（五）向市生态环境主管部门实时传送机动车排放检验数据；
（六）建立机动车排放检验档案，并按照国家规定保存排放检验信息和有关技术资料；
（七）不得以任何方式经营或者参与经营机动车维修业务，不得参与排放检验中介活动。
机动车排放检验机构应当公开检验资质、检验制度、检验程序、检验方法、机动车排放标准、收费项目和标准、监督投诉电话，接受社会监督。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_3e1c0df76e8c_18 := review .obligation 7
theorem rule_3e1c0df76e8c_18 (xs : List Item) :
    check_3e1c0df76e8c_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3e1c0df76e8c_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3e1c0df76e8c_18 (List.replicate 7 .yes) = .clear := by decide
example : check_3e1c0df76e8c_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_3e1c0df76e8c_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文
第二条　本市行政区域内气象灾害的预防、监测、预报、预警和应急处置等防御活动，适用本条例。
本条例所称气象灾害，是指暴雨（雪）、干旱、大雾、霾、雷电、大风、冰雹、高温、低温、冰（霜）冻、寒潮等所造成的灾害。
水旱灾害、地质灾害、森林火灾、植物病虫害、环境污染、流行疫情等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内气象灾害的预防、监测、预报、预警和应急处置等防御活动，适用本条例。」
-/
def domain_319b0441d5e1_2 : Domain := ⟨"湖北省", "武汉市", "气象灾害的预防、监测、预报、预警和应急处置等防御活动", false⟩
def check_319b0441d5e1_2 := route domain_319b0441d5e1_2
theorem rule_319b0441d5e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_319b0441d5e1_2 p c fact other = .included ↔ territory domain_319b0441d5e1_2 p c ∧
    fact domain_319b0441d5e1_2.subject = .yes ∧ (domain_319b0441d5e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_319b0441d5e1_2 p c fact other
example : check_319b0441d5e1_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_319b0441d5e1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_319b0441d5e1_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第三条　本条例由市公安机关负责组织实施。本市行政区域内的长江干流河段、汉江河段的水上治安管理工作，由市公安机关水上派出机关负责；其他水上的治安管理工作，由市公安机关指定的相关派出机关负责，接受市公安机关水上派出机关的指导。
市公安机关水上派出机关和市公安机关指定的相关派出机关(以下统称公安机关)，履行下列职责：
(一)督促设在水上的机关、团体、企业、事业单位和港口、码头、渡口、船舶及其相关设施的管理单位（以下统称水上单位）建立健全治安保卫和防火安全制度，落实治安防范和防火安全措施，制定处理突发治安事件、治安灾害事故的预案并组织必要的演练；
(二)检查治安安全情况，发现隐患和其他治安问题，及时向有关单位和个人提出改正意见，并督促其改正；
(三)查处水上各类刑事、治安案件，处理有关单位和人员的举报、报警和突发的治安事件、治安灾害事故，并对突发治安事件、治安灾害事故中需要救助的人员和财产组织救助；
(四)宣传治安管理法律、法规和规章，组织或者指导水上单位治安保卫人员的业务培训，支持和监督水上单位治安责任人和治安保卫人员依法履行职责；
(五)指导水上群众性治安防范和保安服务组织开展治安防范工作；
(六)法律、法规规定的其他职责。
分项义务 · 「市公安机关水上派出机关和市公安机关指定的相关派出机关(以下统称公安机关)，履行下列职责：」
-/
def check_8cc97f50a3f3_3 := review .obligation 6
theorem rule_8cc97f50a3f3_3 (xs : List Item) :
    check_8cc97f50a3f3_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8cc97f50a3f3_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8cc97f50a3f3_3 (List.replicate 6 .yes) = .clear := by decide
example : check_8cc97f50a3f3_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_8cc97f50a3f3_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文
第十八条　任何单位和个人不得有下列危害水上治安的行为：
(一)盗窃、破坏、损毁防洪、通信、航道等设施；
(二)冒用、转借、伪造、变造船舶户牌、船民证或者使用伪造、变造的船舶户牌、船民证；
(三)偷开他人船舶；
(四)强迫驾驶人员违章航行；
(五)非法拦截、强行靠登、搭靠、冲撞他人船舶或者非法扣押他人船舶及船上物品；
(六)其他危害水上治安的行为。
分项禁止 · 「任何单位和个人不得有下列危害水上治安的行为：」
-/
def check_8cc97f50a3f3_18 := review .prohibition 6
theorem rule_8cc97f50a3f3_18 (xs : List Item) :
    check_8cc97f50a3f3_18 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_8cc97f50a3f3_18 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_8cc97f50a3f3_18 (List.replicate 6 .no) = .clear := by decide
example : check_8cc97f50a3f3_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_8cc97f50a3f3_18 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文
第二条　本条例适用于本市行政区域内水土流失的预防、治理和监督管理工作。
本条例所称水土保持，是指对自然因素和人为活动造成水土流失所采取的预防和治理措施。
地域和事项 · 「本条例适用于本市行政区域内水土流失的预防、治理和监督管理工作。」
-/
def domain_e86d94a9dbed_2 : Domain := ⟨"湖北省", "武汉市", "水土流失的预防、治理和监督管理工作", false⟩
def check_e86d94a9dbed_2 := route domain_e86d94a9dbed_2
theorem rule_e86d94a9dbed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e86d94a9dbed_2 p c fact other = .included ↔ territory domain_e86d94a9dbed_2 p c ∧
    fact domain_e86d94a9dbed_2.subject = .yes ∧ (domain_e86d94a9dbed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e86d94a9dbed_2 p c fact other
example : check_e86d94a9dbed_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_e86d94a9dbed_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e86d94a9dbed_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文
第二条　本条例适用于本市行政区域内的水资源保护工作。
本条例所称水资源，是指地表水和地下水。
地域和事项 · 「本条例适用于本市行政区域内的水资源保护工作。」
-/
def domain_41e768e84e07_2 : Domain := ⟨"湖北省", "武汉市", "的水资源保护工作", false⟩
def check_41e768e84e07_2 := route domain_41e768e84e07_2
theorem rule_41e768e84e07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41e768e84e07_2 p c fact other = .included ↔ territory domain_41e768e84e07_2 p c ∧
    fact domain_41e768e84e07_2.subject = .yes ∧ (domain_41e768e84e07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41e768e84e07_2 p c fact other
example : check_41e768e84e07_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_41e768e84e07_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41e768e84e07_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文
第二条　本条例适用于本市行政区域内汉剧的保护、传承、利用、发展及其保障、监督等活动。
地域和事项 · 「本条例适用于本市行政区域内汉剧的保护、传承、利用、发展及其保障、监督等活动。」
-/
def domain_2113465f2545_2 : Domain := ⟨"湖北省", "武汉市", "汉剧的保护、传承、利用、发展及其保障、监督等活动", false⟩
def check_2113465f2545_2 := route domain_2113465f2545_2
theorem rule_2113465f2545_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2113465f2545_2 p c fact other = .included ↔ territory domain_2113465f2545_2 p c ∧
    fact domain_2113465f2545_2.subject = .yes ∧ (domain_2113465f2545_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2113465f2545_2 p c fact other
example : check_2113465f2545_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_2113465f2545_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2113465f2545_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文
第二十七条　法律援助人员在法律援助服务过程中，有权要求受援人提供与法律援助事项有关的材料及其他必要的配合与协助。法律援助事项完成后，法律援助人员应当及时将有关材料整理归档并向法律援助机构提交结案报告。
法律援助人员应当提供符合标准的法律服务，及时向受援人通报法律援助事项的进展情况，依法维护受援人的合法权益，并不得实施下列行为：
（一）收取当事人钱物或者牟取其他不正当利益；
（二）泄露法律援助事项所涉及的国家秘密、商业秘密或者个人隐私；
（三）无正当理由拒绝、中止或者终止承办的法律援助事项。
分项禁止 · 「法律援助人员应当提供符合标准的法律服务，及时向受援人通报法律援助事项的进展情况，依法维护受援人的合法权益，并不得实施下列行为：」
-/
def check_f08b8d734dc0_27 := review .prohibition 3
theorem rule_f08b8d734dc0_27 (xs : List Item) :
    check_f08b8d734dc0_27 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_f08b8d734dc0_27 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_f08b8d734dc0_27 (List.replicate 3 .no) = .clear := by decide
example : check_f08b8d734dc0_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_f08b8d734dc0_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文
第二条　本条例适用于本市行政区域内的测绘活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内的测绘活动及其管理。」
-/
def domain_b34aa2023799_2 : Domain := ⟨"湖北省", "武汉市", "的测绘活动及其管理", false⟩
def check_b34aa2023799_2 := route domain_b34aa2023799_2
theorem rule_b34aa2023799_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b34aa2023799_2 p c fact other = .included ↔ territory domain_b34aa2023799_2 p c ∧
    fact domain_b34aa2023799_2.subject = .yes ∧ (domain_b34aa2023799_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b34aa2023799_2 p c fact other
example : check_b34aa2023799_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_b34aa2023799_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b34aa2023799_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文
第四十二条　编制本市各种地图以及相关地图产品应当符合下列要求：
（一）取得相应的测绘资质，并在资质等级许可的范围内编制地图；
（二）绘制本市行政区域界线，应当按照国务院或者省人民政府批准的行政区域界线标准画法图绘制；
（三）正确反映各要素的地理位置、形态、名称及相互关系；
（四）具备符合地图使用目的的有关数据和专业内容。
普通地图、行政区划图、教学地图、内部地图上不得刊登广告。在其他地图上刊登广告的，其版面不得超过整个版面的四分之一，广告不得压盖地图内容。用于赠送的地图，在注明“赠送”并且没有标明价格的情况下，其广告幅面可以适当增加。
分项义务 · 「编制本市各种地图以及相关地图产品应当符合下列要求：」
-/
def check_b34aa2023799_42 := review .obligation 4
theorem rule_b34aa2023799_42 (xs : List Item) :
    check_b34aa2023799_42 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b34aa2023799_42 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b34aa2023799_42 (List.replicate 4 .yes) = .clear := by decide
example : check_b34aa2023799_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_b34aa2023799_42 (List.replicate 3 .no) = .wrongCount := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第十六条　燃气经营者应当遵守下列规定：
（一）建立并落实企业安全管理制度、用户服务制度；
（二）与燃气用户签订供气用气合同，明确双方权利义务，并建立健全用户档案；
（三）供应的燃气符合国家质量标准，并向社会公布其组分、热值、压力等指标；
（四）不得向不具备安全条件的用户供气；
（五）不得超过物价部门批准或者备案的服务项目和收费标准收取额外费用；
（六）不得限定用户购买其指定的燃气器具和相关产品，或者限定用户委托其指定的安装单位安装燃气器具；
（七）依法定期向燃气主管部门报送统计报表；
（八）法律、法规的其他规定。
分项义务 · 「燃气经营者应当遵守下列规定：」
-/
def check_6d4f35d209c5_16 := review .obligation 8
theorem rule_6d4f35d209c5_16 (xs : List Item) :
    check_6d4f35d209c5_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6d4f35d209c5_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6d4f35d209c5_16 (List.replicate 8 .yes) = .clear := by decide
example : check_6d4f35d209c5_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_6d4f35d209c5_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第十八条　瓶装气经营者除应当遵守本条例第十六条的规定外，还应当遵守下列规定：
（一）在经营服务场所明示燃气供气场站许可证；
（二）建立钢瓶管理台帐制度，对自有钢瓶喷涂权属单位标记，对进出站钢瓶实行登记管理；
（三）及时淘汰不符合安全技术标准的钢瓶和超过使用年限的钢瓶；
（四）不得销售不合格或者超过检修周期的钢瓶充装的瓶装气；
（五）按法定计量单位计量，并明码标价；
（六）按照技术标准充装燃气，充装前对钢瓶称重并按规定抽取残液；
（七）销售的瓶装气充装量与钢瓶标称充装量相符合，误差不得超过国家规定范围；
（八）充装完毕后，要逐瓶检重检漏，检查合格的，粘贴合格标识，并向用户出具载有钢瓶自重和燃气重量的凭据；
（九）在经营场所配备称重器具，方便用户核实燃气重量；
（十）不得向无燃气经营许可证的单位或者个人提供经营性气源。
分项义务 · 「瓶装气经营者除应当遵守本条例第十六条的规定外，还应当遵守下列规定：」
-/
def check_6d4f35d209c5_18 := review .obligation 10
theorem rule_6d4f35d209c5_18 (xs : List Item) :
    check_6d4f35d209c5_18 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6d4f35d209c5_18 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6d4f35d209c5_18 (List.replicate 10 .yes) = .clear := by decide
example : check_6d4f35d209c5_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_6d4f35d209c5_18 (List.replicate 9 .no) = .wrongCount := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第二十条　汽车加气经营者除应当遵守本条例第十六条的规定外，还应当遵守下列规定：
（一）对汽车加气前，主动提示驾驶员将加气车辆熄火并在车旁监护，乘客离车到安全区域等候；
（二）不得向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气；
（三）不得向汽车储气瓶以外的其他气瓶或者装置加气；
（四）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业；
（五）储气瓶拖车或者槽车在划定的区域内停放，站内拖车或者槽车储气瓶（罐）总容量不得超过核定的容量；
（六）定期检验燃气泄漏报警系统。
分项义务 · 「汽车加气经营者除应当遵守本条例第十六条的规定外，还应当遵守下列规定：」
-/
def check_6d4f35d209c5_20 := review .obligation 6
theorem rule_6d4f35d209c5_20 (xs : List Item) :
    check_6d4f35d209c5_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6d4f35d209c5_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6d4f35d209c5_20 (List.replicate 6 .yes) = .clear := by decide
example : check_6d4f35d209c5_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_6d4f35d209c5_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文
第三十七条　燃气用户应当遵守用气规定，安全使用燃气，不得实施下列行为：
（一）隐蔽、迁移、拆改燃气计量表及表前的燃气管道设施；
（二）擅自在燃气计量表前的管道上加装辅助装置；
（三）以摔、砸、滚动、倒置、火烤等方式损坏钢瓶；
（四）倾倒钢瓶内燃气残液或者用钢瓶相互倒灌；
（五）使用国家明令淘汰或者有安全隐患的燃气器具；
（六）法律、法规禁止的其他行为。
分项禁止 · 「燃气用户应当遵守用气规定，安全使用燃气，不得实施下列行为：」
-/
def check_6d4f35d209c5_37 := review .prohibition 6
theorem rule_6d4f35d209c5_37 (xs : List Item) :
    check_6d4f35d209c5_37 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_6d4f35d209c5_37 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_6d4f35d209c5_37 (List.replicate 6 .no) = .clear := by decide
example : check_6d4f35d209c5_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_6d4f35d209c5_37 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文
第二条　本市行政区域内的爱国卫生工作及其监督管理，适用本条例。
本条例所称爱国卫生工作，是指为增强卫生意识，改善卫生环境，倡导健康生活方式，减少健康危害因素，提高公民健康水平而开展的社会性、群众性卫生活动。
爱国卫生工作包括城乡环境卫生治理、饮用水安全保障、农村厕所无害化改造、病媒生物预防控制、健康教育和健康促进、全民健身推进、烟草控制、卫生城镇创建、健康城市建设等内容。
地域和事项 · 「本市行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_bdb807bda002_2 : Domain := ⟨"湖北省", "武汉市", "的爱国卫生工作及其监督管理", false⟩
def check_bdb807bda002_2 := route domain_bdb807bda002_2
theorem rule_bdb807bda002_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bdb807bda002_2 p c fact other = .included ↔ territory domain_bdb807bda002_2 p c ∧
    fact domain_bdb807bda002_2.subject = .yes ∧ (domain_bdb807bda002_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bdb807bda002_2 p c fact other
example : check_bdb807bda002_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_bdb807bda002_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bdb807bda002_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第二条　本条例适用于本市行政区域内物业管理活动及其监督管理。
本条例所称物业管理，是指业主自行或者通过选聘物业服务企业等方式，对建筑物及其配套设施设备和相关场地进行维修、养护和管理，维护物业管理区域内的环境卫生和秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内物业管理活动及其监督管理。」
-/
def domain_e20e554c4e88_2 : Domain := ⟨"湖北省", "武汉市", "物业管理活动及其监督管理", false⟩
def check_e20e554c4e88_2 := route domain_e20e554c4e88_2
theorem rule_e20e554c4e88_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e20e554c4e88_2 p c fact other = .included ↔ territory domain_e20e554c4e88_2 p c ∧
    fact domain_e20e554c4e88_2.subject = .yes ∧ (domain_e20e554c4e88_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e20e554c4e88_2 p c fact other
example : check_e20e554c4e88_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_e20e554c4e88_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e20e554c4e88_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第二十七条　业主大会会议分为定期会议和临时会议，由业主委员会组织召开。业主大会定期会议按照业主大会议事规则的规定召开。有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）业主委员会半数以上委员或者人数占比百分之二十以上的业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）法律、法规、管理规约或者业主大会议事规则规定的其他情形。
有前款所列情形之一，业主委员会未及时组织召开业主大会会议的，街道办事处、乡镇人民政府应当责令其在三十日内组织召开；逾期不组织召开的，由街道办事处、乡镇人民政府组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_e20e554c4e88_27 := review .alternative 3
theorem rule_e20e554c4e88_27 (xs : List Item) :
    check_e20e554c4e88_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e20e554c4e88_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e20e554c4e88_27 (List.replicate 3 .no) = .clear := by decide
example : check_e20e554c4e88_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_e20e554c4e88_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第三十四条　业主委员会应当履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，定期向业主大会报告工作，并在物业管理区域内显著位置公布报告内容，接受业主询问；
（三）根据业主大会决定，代表业主与业主大会选聘或者续聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同，协调处理物业管理活动中的相关问题，维护业主合法权益；
（五）督促业主、物业使用人遵守管理规约，调解因物业使用、维护和管理产生的纠纷；
（六）组织、监督专项维修资金的筹集、使用；
（七）根据业主大会的决定或者授权，决定共用部位、共用设施设备的经营方式和收益的管理、分配、使用；
（八）每半年公布业主委员会委员、候补委员交纳物业服务费、停车费情况；
（九）配合街道办事处、乡镇人民政府、居（村）民委员会、公安机关等做好物业管理区域内社会治安、社区建设和公益宣传等工作；
（十）法律、法规和管理规约规定的其他职责。
业主委员会未按照规定履行职责的，街道办事处、乡镇人民政府应当约谈业主委员会。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_e20e554c4e88_34 := review .obligation 10
theorem rule_e20e554c4e88_34 (xs : List Item) :
    check_e20e554c4e88_34 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_e20e554c4e88_34 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_e20e554c4e88_34 (List.replicate 10 .yes) = .clear := by decide
example : check_e20e554c4e88_34 (List.replicate 10 .unknown) = .pending := by decide
example : check_e20e554c4e88_34 (List.replicate 9 .no) = .wrongCount := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第三十六条　业主委员会委员有下列情形之一的，街道办事处、乡镇人民政府应当责令其暂停履行职责，由业主大会决定终止其委员职务：
（一）拒绝或者放弃履行委员职责；
（二）挪用、侵占业主共有财产；
（三）在本物业管理区域内违法搭建、违法占用物业共有部分；
（四）索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益，利用职务之便接受减免物业服务费、停车费等费用；
（五）本人和本人的配偶、父母、子女在为本物业管理区域提供服务的物业服务企业中任职；
（六）打击、报复、诽谤、陷害有关投诉人、举报人；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）违规使用业主委员会的印章；
（九）其他损害业主共同利益或者可能影响其公正履行职责的情形。
业主委员会候补委员有前款第二项至第九项所列情形之一的，丧失候补委员资格。
十名以上业主联名向街道办事处、乡镇人民政府举报业主委员会委员、候补委员有本条第一款所列情形，并提供有关证据的，街道办事处、乡镇人民政府应当组织调查核实，有关部门应当在职责范围内予以协助。
列举情形之一 · 「业主委员会委员有下列情形之一的，街道办事处、乡镇人民政府应当责令其暂停履行职责，由业主大会决定终止其委员职务：」
-/
def check_e20e554c4e88_36 := review .alternative 9
theorem rule_e20e554c4e88_36 (xs : List Item) :
    check_e20e554c4e88_36 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_e20e554c4e88_36 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_e20e554c4e88_36 (List.replicate 9 .no) = .clear := by decide
example : check_e20e554c4e88_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_e20e554c4e88_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第五十三条　物业管理区域内禁止下列行为：
（一）损坏或者擅自改变房屋承重结构、主体结构，扩大承重墙上原有的门窗尺寸；
（二）将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、厨房、卧室、书房的上方；
（三）擅自下挖建筑物内底层地面；
（四）破坏房屋外观，未经备案或批准擅自改变房屋外观；
（五）应当取得建设工程规划许可证但未取得或者未按照建设工程规划许可证的规定建设建筑物、构筑物或者其他设施；
（六）超荷载存放、铺设物品，严重危害房屋安全；
（七）擅自改变架空层、设备层等共用部位、共用设施设备规划用途，擅自占用、处分共用部位、共用设施设备；
（八）擅自占用、挖掘物业管理区域内道路、场地，损毁树木、绿地；
（九）违反安全标准存放易燃、易爆、剧毒、放射性等危险物品，擅自占压、迁移燃气管道，损坏或者擅自停用公共消防设施和器材，妨碍公共通道、安全出口、消防通道畅通；
（十）随意弃置垃圾、排放污水、高空抛物或者露天焚烧杂物，制造超过规定标准的噪声、振动、光源等；
（十一）擅自架设电线、电缆，在共用部位、共用设施设备上悬挂、张贴物品或者涂写、刻画，在楼道、消防通道等共用部位堆放物品；
（十二）违反规定停放车辆；
（十三）违反规定出租房屋；
（十四）违反消防安全管理规定为电动汽车、电动自行车充电；
（十五）违反规定饲养动物或者种植植物；
（十六）法律、法规、规章和管理规约禁止的其他行为。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_e20e554c4e88_53 := review .prohibition 16
theorem rule_e20e554c4e88_53 (xs : List Item) :
    check_e20e554c4e88_53 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_e20e554c4e88_53 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_e20e554c4e88_53 (List.replicate 16 .no) = .clear := by decide
example : check_e20e554c4e88_53 (List.replicate 16 .unknown) = .pending := by decide
example : check_e20e554c4e88_53 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文
第六十九条　本市建立物业管理综合协调和投诉、处理机制，加强物业管理区域内的监督管理，处理物业管理活动中出现的矛盾纠纷，及时依法查处违法行为。
有关部门依法履行下列职责：
（一）房屋主管部门负责对物业服务企业服务质量和住宅专项维修资金的交存、使用等进行监督管理，对物业服务企业及其从业人员、业主委员会进行业务指导、培训，对物业承接查验、物业服务企业退出交接活动等进行指导和监督；
（二）发展改革主管部门负责制定和调整涉及实行政府指导价的物业服务收费标准；
（三）公安机关负责指导物业服务企业维护小区治安，依法查处违反治安管理的行为，公安派出所按照国家、省有关规定会同消防救援机构开展物业管理区域内日常消防监督检查和消防宣传教育；
（四）民政主管部门负责物业管理区域内养老服务设施建设运营的监督管理；
（五）规划主管部门、建设主管部门负责房屋建筑建设工程及其质量安全的监督管理；
（六）城市管理执法部门负责生活垃圾、建筑垃圾管理工作的监督检查，查处违法建设、毁绿、室内从事餐饮经营违规排放油烟等行为；
（七）水务主管部门负责依法查处未按照规定对二次供水水质进行检测和对二次供水储水设施进行清洗消毒的行为；
（八）消防救援机构负责对物业服务企业遵守消防法律、法规的情况依法进行监督检查，查处消防安全违法行为，开展应急救援、火灾事故调查和消防宣传教育等工作；
（九）市场监督管理部门负责对收费行为实施指导和监督，对在用电梯等特种设备安全实施监督管理，依法查处不正当竞争、价格违法、广告违法等行为；
（十）园林主管部门负责对小区绿化进行监督检查，并为养护管理责任人提供技术指导和服务；
（十一）通信管理部门负责督促指导通信、广播电视网络等专业经营单位做好物业管理区域内的通信设施建设和网络运营管理；
（十二）邮政管理部门负责物业管理区域内快递服务站和智能快件箱等设施的寄递服务规范管理。
分项义务 · 「有关部门依法履行下列职责：」
-/
def check_e20e554c4e88_69 := review .obligation 12
theorem rule_e20e554c4e88_69 (xs : List Item) :
    check_e20e554c4e88_69 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_e20e554c4e88_69 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_e20e554c4e88_69 (List.replicate 12 .yes) = .clear := by decide
example : check_e20e554c4e88_69 (List.replicate 12 .unknown) = .pending := by decide
example : check_e20e554c4e88_69 (List.replicate 11 .no) = .wrongCount := by decide

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文
第二条　本条例适用于本市行政区域内知识产权促进、保护及相关活动。
地域和事项 · 「本条例适用于本市行政区域内知识产权促进、保护及相关活动。」
-/
def domain_be4e22bd5afe_2 : Domain := ⟨"湖北省", "武汉市", "知识产权促进、保护及相关活动", false⟩
def check_be4e22bd5afe_2 := route domain_be4e22bd5afe_2
theorem rule_be4e22bd5afe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be4e22bd5afe_2 p c fact other = .included ↔ territory domain_be4e22bd5afe_2 p c ∧
    fact domain_be4e22bd5afe_2.subject = .yes ∧ (domain_be4e22bd5afe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be4e22bd5afe_2 p c fact other
example : check_be4e22bd5afe_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_be4e22bd5afe_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be4e22bd5afe_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第三条　本条例适用于本市行政区域内禁毒宣传教育、毒品管制、戒毒管理与服务等工作。
地域和事项 · 「本条例适用于本市行政区域内禁毒宣传教育、毒品管制、戒毒管理与服务等工作。」
-/
def domain_88dc54c14d2b_3 : Domain := ⟨"湖北省", "武汉市", "禁毒宣传教育、毒品管制、戒毒管理与服务等工作", false⟩
def check_88dc54c14d2b_3 := route domain_88dc54c14d2b_3
theorem rule_88dc54c14d2b_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88dc54c14d2b_3 p c fact other = .included ↔ territory domain_88dc54c14d2b_3 p c ∧
    fact domain_88dc54c14d2b_3.subject = .yes ∧ (domain_88dc54c14d2b_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_88dc54c14d2b_3 p c fact other
example : check_88dc54c14d2b_3 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_88dc54c14d2b_3 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88dc54c14d2b_3 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文
第六条　禁毒工作实行党委领导、政府负责、部门协同、社会共治的工作机制。
市、区设立禁毒委员会，负责组织、协调、指导本辖区内的禁毒工作，具体履行下列职责：
（一）制定禁毒工作规划、计划和政策措施；
（二）组织各成员单位开展禁毒工作，督促落实禁毒工作责任并定期开展考核；
（三）组织指挥毒品整治重大行动，对毒品问题严重的地区实行重点整治；
（四）建立健全禁毒联席会议制度，协调解决禁毒工作中的重大问题；
（五）宣传禁毒法律、法规和政策；
（六）监督检查禁毒法律、法规和政策的贯彻实施情况；
（七）组织开展禁毒工作调查研究，发布年度禁毒报告；
（八）完成上级禁毒委员会、本级党委和人民政府交办的其他工作。
禁毒委员会下设办公室，明确专职工作人员，承担禁毒委员会的日常工作。
分项义务 · 「市、区设立禁毒委员会，负责组织、协调、指导本辖区内的禁毒工作，具体履行下列职责：」
-/
def check_88dc54c14d2b_6 := review .obligation 8
theorem rule_88dc54c14d2b_6 (xs : List Item) :
    check_88dc54c14d2b_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_88dc54c14d2b_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_88dc54c14d2b_6 (List.replicate 8 .yes) = .clear := by decide
example : check_88dc54c14d2b_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_88dc54c14d2b_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文
第二条　本条例适用于本市行政区域内科学研究、技术创新和科学技术成果转化、推广及相关活动。
地域和事项 · 「本条例适用于本市行政区域内科学研究、技术创新和科学技术成果转化、推广及相关活动。」
-/
def domain_7255433f243b_2 : Domain := ⟨"湖北省", "武汉市", "科学研究、技术创新和科学技术成果转化、推广及相关活动", false⟩
def check_7255433f243b_2 := route domain_7255433f243b_2
theorem rule_7255433f243b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7255433f243b_2 p c fact other = .included ↔ territory domain_7255433f243b_2 p c ∧
    fact domain_7255433f243b_2.subject = .yes ∧ (domain_7255433f243b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7255433f243b_2 p c fact other
example : check_7255433f243b_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_7255433f243b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7255433f243b_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文
第二条　本条例适用于本市行政区域内终身学习促进工作及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内终身学习促进工作及其相关活动。」
-/
def domain_f4d256f462ea_2 : Domain := ⟨"湖北省", "武汉市", "终身学习促进工作及其相关活动", false⟩
def check_f4d256f462ea_2 := route domain_f4d256f462ea_2
theorem rule_f4d256f462ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4d256f462ea_2 p c fact other = .included ↔ territory domain_f4d256f462ea_2 p c ∧
    fact domain_f4d256f462ea_2.subject = .yes ∧ (domain_f4d256f462ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4d256f462ea_2 p c fact other
example : check_f4d256f462ea_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_f4d256f462ea_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4d256f462ea_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
