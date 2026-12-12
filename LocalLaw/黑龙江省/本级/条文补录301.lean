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

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第二条　本省行政区域内的专利管理、专利纠纷的行政处理和调解以及有关专利违法行为的查处等活动，适用本条例。
地域和事项 · 「本省行政区域内的专利管理、专利纠纷的行政处理和调解以及有关专利违法行为的查处等活动，适用本条例。」
-/
def domain_5798946539f6_2 : Domain := ⟨"黑龙江省", "", "的专利管理、专利纠纷的行政处理和调解以及有关专利违法行为的查处等活动", false⟩
def check_5798946539f6_2 := route domain_5798946539f6_2
theorem rule_5798946539f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5798946539f6_2 p c fact other = .included ↔ territory domain_5798946539f6_2 p c ∧
    fact domain_5798946539f6_2.subject = .yes ∧ (domain_5798946539f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5798946539f6_2 p c fact other
example : check_5798946539f6_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5798946539f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5798946539f6_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第十一条　申请人或者申报人有下列情形之一的，应当向政府主管部门出具有法定机构专利检索内容的报告：
（一）申报应用技术的科研和新技术、新产品立项；
（二）国家给予知识产权保护的进出口专利项目；
（三） 申报省、市（行署）政府科学技术进步奖项目；
（四）
申报省、市（行署）的高新技术产业化项目时，申报前不能明确该项目的专利权法律状态的。
以专利技术作为投资申办企业的，应当提交相关证明文件，证明出资者对该技术成果拥有权利；属于实用新型专利的技术，还应当提交专利检索报告。
列举情形之一 · 「申请人或者申报人有下列情形之一的，应当向政府主管部门出具有法定机构专利检索内容的报告：」
-/
def check_5798946539f6_11 := review .alternative 4
theorem rule_5798946539f6_11 (xs : List Item) :
    check_5798946539f6_11 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5798946539f6_11 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5798946539f6_11 (List.replicate 4 .no) = .clear := by decide
example : check_5798946539f6_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_5798946539f6_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第十八条　请求调解和处理的专利纠纷，应当符合下列条件：
（一）请求人与专利纠纷有直接的利害关系；
（二）有明确的被请求人和具体的请求事项、事实、理由；
（三）当事人任何一方未向人民法院起诉且无仲裁约定；
（四）属于专利管理部门管辖范围。
请求人应当提交请求书和相关证据。
分项义务 · 「请求调解和处理的专利纠纷，应当符合下列条件：」
-/
def check_5798946539f6_18 := review .obligation 4
theorem rule_5798946539f6_18 (xs : List Item) :
    check_5798946539f6_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5798946539f6_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5798946539f6_18 (List.replicate 4 .yes) = .clear := by decide
example : check_5798946539f6_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_5798946539f6_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第三十三条　专利管理部门的工作人员有下列情形之一的，由其所在单位或者上级主管部门依法给予行政处分：
（一）包庇或者放纵假冒他人专利、冒充专利的单位或者个人的；
（二）向假冒他人专利、冒充专利的单位或者个人通风报信，帮助其逃避查处的；
（三）在专利纠纷调解过程中，偏袒一方，侵害另一方合法权益的；
（四）泄露当事人的技术秘密或者商业秘密的；
（五）对违反本条例的行为不查处的；
（六）利用职务便利，索取或者收受他人财物的；
（七）其他滥用职权、玩忽职守、徇私舞弊的。
上述行为构成犯罪的，依法追究刑事责任。
列举情形之一 · 「专利管理部门的工作人员有下列情形之一的，由其所在单位或者上级主管部门依法给予行政处分：」
-/
def check_5798946539f6_33 := review .alternative 7
theorem rule_5798946539f6_33 (xs : List Item) :
    check_5798946539f6_33 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_5798946539f6_33 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_5798946539f6_33 (List.replicate 7 .no) = .clear := by decide
example : check_5798946539f6_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_5798946539f6_33 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文
第二条　本省行政区域内中医药事业发展以及相关监督管理活动，适用本条例。
本条例所称中医药，包括汉族和少数民族医药。
地域和事项 · 「本省行政区域内中医药事业发展以及相关监督管理活动，适用本条例。」
-/
def domain_ff926fcc50f5_2 : Domain := ⟨"黑龙江省", "", "中医药事业发展以及相关监督管理活动", false⟩
def check_ff926fcc50f5_2 := route domain_ff926fcc50f5_2
theorem rule_ff926fcc50f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff926fcc50f5_2 p c fact other = .included ↔ territory domain_ff926fcc50f5_2 p c ∧
    fact domain_ff926fcc50f5_2.subject = .yes ∧ (domain_ff926fcc50f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff926fcc50f5_2 p c fact other
example : check_ff926fcc50f5_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff926fcc50f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff926fcc50f5_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第二十条　乡镇的代表资格审查委员会依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向乡镇人民代表大会主席团报告。
对有下列行为之一，破坏选举，违反治安管理规定的，依法给予治安管理处罚：
（一）以金钱或者其他财物贿赂选民或者代表，妨害选民和代表自由行使选举权和被选举权的；
（二）以暴力、威胁、欺骗或者其他非法手段妨害选民和代表自由行使选举权和被选举权的；
（三）伪造选举文件、虚报选举票数或者有其他违法行为的；
（四）对于控告、检举选举中违法行为的人，或者对于提出要求罢免代表的人进行压制、报复的。
国家工作人员有前款所列行为的，应当依法给予行政处分。
以本条第二款所列违法行为当选的，其当选无效。
主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；需要追究法律责任的，及时移送有关机关予以处理。
列举情形之一 · 「对有下列行为之一，破坏选举，违反治安管理规定的，依法给予治安管理处罚：」
-/
def check_a5e50f10c443_20 := review .alternative 4
theorem rule_a5e50f10c443_20 (xs : List Item) :
    check_a5e50f10c443_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a5e50f10c443_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a5e50f10c443_20 (List.replicate 4 .no) = .clear := by decide
example : check_a5e50f10c443_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_a5e50f10c443_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第二十二条　乡镇人民代表大会主席团在本级人民代表大会会议期间，履行下列职责：
（一）主持本届本次人民代表大会会议； 
（二）决定代表提出议案的截止时间；
（三）提出选举办法草案；
（四）提出属于本级人民代表大会职权范围内的议案和各项决议、决定草案；
（五）依法提出和确定本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单 ；
（六）向本级人民代表大会报告工作；
（七）组织审议列入会议议程的议案和有关报告；
（八）依法处理代表提出的议案、质询案、罢免案；
（九）组织本级人民代表大会选举、通过的国家工作人员进行宪法宣誓；
（十）发布公告；
（十一）其他依法需由主席团讨论决定的事项。
分项义务 · 「乡镇人民代表大会主席团在本级人民代表大会会议期间，履行下列职责：」
-/
def check_a5e50f10c443_22 := review .obligation 11
theorem rule_a5e50f10c443_22 (xs : List Item) :
    check_a5e50f10c443_22 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_a5e50f10c443_22 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_a5e50f10c443_22 (List.replicate 11 .yes) = .clear := by decide
example : check_a5e50f10c443_22 (List.replicate 11 .unknown) = .pending := by decide
example : check_a5e50f10c443_22 (List.replicate 10 .no) = .wrongCount := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第二十三条　乡镇人民代表大会主席团在本级人民代表大会闭会期间，负责处理日常工作，履行下列职责：
（一）组织代表对宪法、法律、行政法规、地方性法规以及上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定实施情况进行检查；
（二）有计划地安排代表听取和讨论本级人民政府的专项工作报告；
（三）根据代表要求，联系安排本级或者上级人民代表大会代表就地视察；
（四）安排代表对本级人民政府和有关单位的工作进行视察，根据代表要求，安排约见有关国家机关负责人；
（五）安排代表围绕本地区群众普遍关注的问题开展调研等活动；
（六）向本级有关机关和组织转交执法检查、视察和专题调研报告，并向代表反馈研究处理情况；
（七）听取和反映代表和群众对本级人民政府工作的建议、批评和意见；
（八）向本级有关机关和组织转交代表提出的建议、批评和意见，负责催办检查，并向下一次人民代表大会会议印发办理情况的书面报告；
（九）定期组织本级人民代表大会代表向原选区选民报告履职情况，开展测评工作；
（十）根据代表资格审查委员会提出的报告，确认代表的资格或者当选无效，并予以公告；
（十一）组织本级人民代表大会代表，采用多种形式，听取选民和社会各界对预算草案、预算调整方案、决算草案的意见；
（十二）组织代表参加履职学习；
（十三）筹备和召集下一次人民代表大会会议；
（十四）办理本级人民代表大会和上级人民代表大会常务委员会交办和委托的其他工作。
分项义务 · 「乡镇人民代表大会主席团在本级人民代表大会闭会期间，负责处理日常工作，履行下列职责：」
-/
def check_a5e50f10c443_23 := review .obligation 14
theorem rule_a5e50f10c443_23 (xs : List Item) :
    check_a5e50f10c443_23 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_a5e50f10c443_23 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_a5e50f10c443_23 (List.replicate 14 .yes) = .clear := by decide
example : check_a5e50f10c443_23 (List.replicate 14 .unknown) = .pending := by decide
example : check_a5e50f10c443_23 (List.replicate 13 .no) = .wrongCount := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第三十二条　乡镇人民代表大会代表应当履行下列义务：
（一）模范遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）与原选区选民和人民群众保持密切联系，听取和反映他们的意见和要求；
（三）按时出席本级人民代表大会，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强学习和调查研究，不断提高代表履职能力；
（六）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（七）法律规定的其他义务。
分项义务 · 「乡镇人民代表大会代表应当履行下列义务：」
-/
def check_a5e50f10c443_32 := review .obligation 7
theorem rule_a5e50f10c443_32 (xs : List Item) :
    check_a5e50f10c443_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a5e50f10c443_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a5e50f10c443_32 (List.replicate 7 .yes) = .clear := by decide
example : check_a5e50f10c443_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_a5e50f10c443_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第六十三条　常务委员会法制工作机构在常务委员会会议审议法规案过程中，应当履行下列职责：
（一）汇总、整理组成人员和有关专门委员会的意见；
（二）收集、整理社会各方面对法规草案的意见；
（三）向省人民代表大会专门委员会、常务委员会组成人员反馈意见、建议的采纳情况；
（四）起草法制委员会审议结果的报告和修改情况的汇报等材料草稿；
（五）其他审议服务工作。
分项义务 · 「常务委员会法制工作机构在常务委员会会议审议法规案过程中，应当履行下列职责：」
-/
def check_56ec4f7d4708_63 := review .obligation 5
theorem rule_56ec4f7d4708_63 (xs : List Item) :
    check_56ec4f7d4708_63 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_56ec4f7d4708_63 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_56ec4f7d4708_63 (List.replicate 5 .yes) = .clear := by decide
example : check_56ec4f7d4708_63 (List.replicate 5 .unknown) = .pending := by decide
example : check_56ec4f7d4708_63 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第八十七条　适用地方性法规时，应当遵循下列原则：
（一）下位法与上位法规定不一致的，适用上位法的规定；
（二）特别规定与一般规定不一致的，适用特别规定；
（三）新的规定与旧的规定不一致的，适用新的规定；
（四）不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
分项义务 · 「适用地方性法规时，应当遵循下列原则：」
-/
def check_56ec4f7d4708_87 := review .obligation 4
theorem rule_56ec4f7d4708_87 (xs : List Item) :
    check_56ec4f7d4708_87 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_56ec4f7d4708_87 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_56ec4f7d4708_87 (List.replicate 4 .yes) = .clear := by decide
example : check_56ec4f7d4708_87 (List.replicate 4 .unknown) = .pending := by decide
example : check_56ec4f7d4708_87 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文
第二条　本条例适用于本省行政区域内的企业、事业单位。
地域和事项 · 「本条例适用于本省行政区域内的企业、事业单位。」
-/
def domain_6093593b1cdf_2 : Domain := ⟨"黑龙江省", "", "的企业、事业单位", false⟩
def check_6093593b1cdf_2 := route domain_6093593b1cdf_2
theorem rule_6093593b1cdf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6093593b1cdf_2 p c fact other = .included ↔ territory domain_6093593b1cdf_2 p c ∧
    fact domain_6093593b1cdf_2.subject = .yes ∧ (domain_6093593b1cdf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6093593b1cdf_2 p c fact other
example : check_6093593b1cdf_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_6093593b1cdf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6093593b1cdf_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文
第三十四条　县级以上人民政府向市场主体供应国有建设用地应当符合下列要求：
（一）土地权属清晰；
（二）安置补偿落实到位；
（三）没有法律、经济纠纷；
（四）地块位置、使用性质、容积率等规划条件明确；
（五）具备动工开发所必需的其他基本条件。
县级以上人民政府应当完善土地供应制度，通过长期租赁、先租后让、弹性年期出让等方式供应土地，但房地产开发用地除外。
分项义务 · 「县级以上人民政府向市场主体供应国有建设用地应当符合下列要求：」
-/
def check_d525f3e32ae3_34 := review .obligation 5
theorem rule_d525f3e32ae3_34 (xs : List Item) :
    check_d525f3e32ae3_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d525f3e32ae3_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d525f3e32ae3_34 (List.replicate 5 .yes) = .clear := by decide
example : check_d525f3e32ae3_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_d525f3e32ae3_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二条　本省行政区域内的住宅物业管理以及相关监督管理活动，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指住宅区内的业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本省行政区域内的住宅物业管理以及相关监督管理活动，适用本条例。」
-/
def domain_e2ed5c52b1e0_2 : Domain := ⟨"黑龙江省", "", "的住宅物业管理以及相关监督管理活动", false⟩
def check_e2ed5c52b1e0_2 := route domain_e2ed5c52b1e0_2
theorem rule_e2ed5c52b1e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2ed5c52b1e0_2 p c fact other = .included ↔ territory domain_e2ed5c52b1e0_2 p c ∧
    fact domain_e2ed5c52b1e0_2.subject = .yes ∧ (domain_e2ed5c52b1e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2ed5c52b1e0_2 p c fact other
example : check_e2ed5c52b1e0_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_e2ed5c52b1e0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2ed5c52b1e0_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第五条　街道办事处或者乡镇人民政府应当统筹协调、监督管理辖区内物业管理活动，履行下列职责：
（一）组织、协助、指导业主大会成立和业主委员会选举换届、物业管理委员会组建；
（二）指导、监督业主大会、业主委员会或者物业管理委员会依法履行职责；
（三）测评业主委员会年度工作；
（四）参加物业承接查验，指导、监督物业服务项目移交和接管；
（五）指导、检查、监督物业服务人依法履行义务，配合采集物业服务信用信息；
（六）依法调处物业管理纠纷；
（七）依照法律授权规定行使相应的行政处罚权；
（八）法律、法规规定或者市、县级人民政府确定的其他职责。
居（村）民委员会应当协助街道办事处或者乡镇人民政府做好与物业管理有关的具体工作，并在筹备首次业主大会会议、选举业主委员会、组建物业管理委员会时，协助做好相关人员推荐工作。
分项义务 · 「街道办事处或者乡镇人民政府应当统筹协调、监督管理辖区内物业管理活动，履行下列职责：」
-/
def check_e2ed5c52b1e0_5 := review .obligation 8
theorem rule_e2ed5c52b1e0_5 (xs : List Item) :
    check_e2ed5c52b1e0_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e2ed5c52b1e0_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e2ed5c52b1e0_5 (List.replicate 8 .yes) = .clear := by decide
example : check_e2ed5c52b1e0_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_e2ed5c52b1e0_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十一条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，报告业主委员会年度履职情况；
（二）代表业主与业主大会依法选聘的物业服务人订立物业服务合同，与解聘的物业服务人进行交接；
（三）拟定物业共有部分、共有资金使用与管理办法；
（四）组织维修资金的使用以及维修资金的补交、续交；
（五）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同，督促物业服务人对物业服务中存在的问题进行整改，督促业主交纳物业费用；
（六）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（七）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（八）定期向业主通报工作情况，每年公示业主委员会成员、候补成员应当交纳的物业费用情况；
（九）协调解决因物业使用、维护和管理产生的纠纷；
（十）配合行政执法部门在物业管理区域内开展的执法管理工作；
（十一）配合、支持居（村）民委员会依法履行职责，并接受其指导和监督；
（十二）业主大会赋予的其他职责。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_e2ed5c52b1e0_21 := review .obligation 12
theorem rule_e2ed5c52b1e0_21 (xs : List Item) :
    check_e2ed5c52b1e0_21 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_e2ed5c52b1e0_21 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_e2ed5c52b1e0_21 (List.replicate 12 .yes) = .clear := by decide
example : check_e2ed5c52b1e0_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_e2ed5c52b1e0_21 (List.replicate 11 .no) = .wrongCount := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十六条　业主委员会成员不得有下列行为：
（一）干扰、阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人订立、变更、解除物业服务合同；
（六）违规使用经费，将业主共有财产借给他人，或者挪用、侵占业主共有财产；
（七）与物业服务人有可能影响其公正履行职务的经济往来或者利益交换；
（八）泄露业主信息；
（九）其他侵害业主合法权益的行为。
违反前款规定的，经业主大会会议讨论通过，罢免其成员资格。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_e2ed5c52b1e0_26 := review .prohibition 9
theorem rule_e2ed5c52b1e0_26 (xs : List Item) :
    check_e2ed5c52b1e0_26 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_e2ed5c52b1e0_26 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_e2ed5c52b1e0_26 (List.replicate 9 .no) = .clear := by decide
example : check_e2ed5c52b1e0_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_e2ed5c52b1e0_26 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第五十三条　业主、物业使用人或者物业服务人对物业的使用和维护，应当遵守有关规定，不得有下列行为：
（一）擅自改变物业规划用途；
（二）损坏或者擅自变动房屋建筑主体、承重结构；
（三）违法搭建建筑物、构筑物或者乱挖地下空间；
（四）破坏或者擅自改变房屋外貌；
（五）损坏或者擅自占用、改动物业共用部位、共用设施设备；
（六）擅自设置或者改变烟道、排风、排水管道；
（七）存放易燃、易爆、剧毒、腐蚀性、放射性物质或者超负重物品；
（八）侵占、损坏消防设施，占用消防车通道，堵塞、封闭疏散通道以及安全出口；
（九）在共用走廊、楼梯间、安全出口等公共区域堆放杂物、停放摩托车、电动车、自行车或者为电动车充电；
（十）产生明显异味或者超过规定标准的噪声；
（十一）不当妨碍其他业主采光、通风；
（十二）从建筑物中抛掷物品；
（十三）违反规定倾倒垃圾、排放污水和露天焚烧；
（十四）在建筑物、构筑物上乱悬挂、乱张贴、乱涂写、乱刻画；
（十五）违反规定饲养动物干扰他人正常生活；
（十六）法律、法规、规章以及管理规约和业主大会决定禁止的其他行为。
有前款规定行为之一的，物业服务人、业主委员会或者物业管理委员会、业主或者物业使用人有权劝阻、制止；劝阻、制止无效的，应当及时报告相关县级行政主管部门，相关县级行政主管部门应当及时依法处理。
发生本条第一款第七项、第十二项、第十五项情形的，公安机关接到报警后，应当及时调查并依法处理。
业主或者物业使用人对侵害自身合法权益的行为，可以依法提起诉讼；业主委员会或者物业管理委员会对侵害业主共同利益的行为，可以依法提起诉讼。
分项禁止 · 「业主、物业使用人或者物业服务人对物业的使用和维护，应当遵守有关规定，不得有下列行为：」
-/
def check_e2ed5c52b1e0_53 := review .prohibition 16
theorem rule_e2ed5c52b1e0_53 (xs : List Item) :
    check_e2ed5c52b1e0_53 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_e2ed5c52b1e0_53 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_e2ed5c52b1e0_53 (List.replicate 16 .no) = .clear := by decide
example : check_e2ed5c52b1e0_53 (List.replicate 16 .unknown) = .pending := by decide
example : check_e2ed5c52b1e0_53 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文
第二条　本条例适用于本省行政区域内体育事业发展和管理。
地域和事项 · 「本条例适用于本省行政区域内体育事业发展和管理。」
-/
def domain_bb38994544c2_2 : Domain := ⟨"黑龙江省", "", "体育事业发展和管理", false⟩
def check_bb38994544c2_2 := route domain_bb38994544c2_2
theorem rule_bb38994544c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb38994544c2_2 p c fact other = .included ↔ territory domain_bb38994544c2_2 p c ∧
    fact domain_bb38994544c2_2.subject = .yes ∧ (domain_bb38994544c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb38994544c2_2 p c fact other
example : check_bb38994544c2_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_bb38994544c2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb38994544c2_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第二条　本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、经营、运输、贮存、使用和监督管理，适用本条例。
本条例所称水泥包括袋装水泥和散装水泥。
本条例所称散装水泥，是指不用包装，直接通过专用设备出厂、运输、贮存和使用的水泥。
本条例所称预拌混凝土，是指由水泥、集料、水以及根据需要掺入的外加剂和掺合料等，按一定比例，经集中计量搅拌后，通过专用设备运输、使用的拌合物。
本条例所称预拌砂浆，是指由专业生产厂生产的湿拌砂浆或者干混砂浆。
地域和事项 · 「本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、经营、运输、贮存、使用和监督管理，适用本条例。」
-/
def domain_7511d632e827_2 : Domain := ⟨"黑龙江省", "", "水泥、预拌混凝土和预拌砂浆的生产、经营、运输、贮存、使用和监督管理", false⟩
def check_7511d632e827_2 := route domain_7511d632e827_2
theorem rule_7511d632e827_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7511d632e827_2 p c fact other = .included ↔ territory domain_7511d632e827_2 p c ∧
    fact domain_7511d632e827_2.subject = .yes ∧ (domain_7511d632e827_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7511d632e827_2 p c fact other
example : check_7511d632e827_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_7511d632e827_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7511d632e827_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文
第二条　本省行政区域内促进旅游业发展的活动，适用本条例。
地域和事项 · 「本省行政区域内促进旅游业发展的活动，适用本条例。」
-/
def domain_1d49744e4d96_2 : Domain := ⟨"黑龙江省", "", "促进旅游业发展的活动", false⟩
def check_1d49744e4d96_2 := route domain_1d49744e4d96_2
theorem rule_1d49744e4d96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d49744e4d96_2 p c fact other = .included ↔ territory domain_1d49744e4d96_2 p c ∧
    fact domain_1d49744e4d96_2.subject = .yes ∧ (domain_1d49744e4d96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d49744e4d96_2 p c fact other
example : check_1d49744e4d96_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1d49744e4d96_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d49744e4d96_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文
第二条　本省行政区域内科技成果转化及相关活动，适用本条例。
地域和事项 · 「本省行政区域内科技成果转化及相关活动，适用本条例。」
-/
def domain_e2406d99cb28_2 : Domain := ⟨"黑龙江省", "", "科技成果转化及相关活动", false⟩
def check_e2406d99cb28_2 := route domain_e2406d99cb28_2
theorem rule_e2406d99cb28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2406d99cb28_2 p c fact other = .included ↔ territory domain_e2406d99cb28_2 p c ∧
    fact domain_e2406d99cb28_2.subject = .yes ∧ (domain_e2406d99cb28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2406d99cb28_2 p c fact other
example : check_e2406d99cb28_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_e2406d99cb28_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2406d99cb28_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二条　本省行政区域内公共场所和从事特种行业的单位和个人，适用本条例。
地域和事项 · 「本省行政区域内公共场所和从事特种行业的单位和个人，适用本条例。」
-/
def domain_864f6caba34a_2 : Domain := ⟨"黑龙江省", "", "公共场所和从事特种行业的单位和个人", false⟩
def check_864f6caba34a_2 := route domain_864f6caba34a_2
theorem rule_864f6caba34a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_864f6caba34a_2 p c fact other = .included ↔ territory domain_864f6caba34a_2 p c ∧
    fact domain_864f6caba34a_2.subject = .yes ∧ (domain_864f6caba34a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_864f6caba34a_2 p c fact other
example : check_864f6caba34a_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_864f6caba34a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_864f6caba34a_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第六条　公安机关是本省公共场所和特种行业治安管理工作的主管部门。县级以上公安机关具体负责管辖范围内的公共场所和特种行业的治安管理工作，并依法履行下列职责：
（一）实施行政许可；
（二）监督、检查公共场所和特种行业治安防范制度以及治安防范措施的落实；
（三）组织、指导法定代表人或者负责人和从业人员的治安培训；
（四）检查治安情况，对存在的隐患及时提出整改意见，并督促整改；
（五）及时查处治安案件，处置突发事件和治安灾害事故。
分项义务 · 「县级以上公安机关具体负责管辖范围内的公共场所和特种行业的治安管理工作，并依法履行下列职责：」
-/
def check_864f6caba34a_6 := review .obligation 5
theorem rule_864f6caba34a_6 (xs : List Item) :
    check_864f6caba34a_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_864f6caba34a_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_864f6caba34a_6 (List.replicate 5 .yes) = .clear := by decide
example : check_864f6caba34a_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_864f6caba34a_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第七条　开办特种行业的，应当具备下列条件：
（一）有符合条件的法定代表人或者负责人；
（二）有符合条件的固定经营场所和营业设施；
（三）场地应当与易燃、易爆、剧毒、放射性等危险物品的工厂、仓库保持安全距离，场地的布局和设施符合有关安全的要求；
（四）有治安管理制度及相应的管理措施；
（五）不得与居民共用一个楼门通道。
在铁路、矿区、油田、港口、机场、施工工地、军事禁区和金属冶炼加工企业附近不得设立废旧金属收购网点，禁止设立网点的区域由所在地县级公安机关划定，并抄告同级市场监督管理部门。
分项义务 · 「开办特种行业的，应当具备下列条件：」
-/
def check_864f6caba34a_7 := review .obligation 5
theorem rule_864f6caba34a_7 (xs : List Item) :
    check_864f6caba34a_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_864f6caba34a_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_864f6caba34a_7 (List.replicate 5 .yes) = .clear := by decide
example : check_864f6caba34a_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_864f6caba34a_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第十六条　公共场所和特种行业应当遵守下列规定：
（一）不得为卖淫、嫖娼、赌博、吸毒、贩毒、封建迷信等违法犯罪活动提供条件；
（二）不得影响周围单位和居民的正常工作、生活；
（三）产生的社会生活噪声污染不得超过规定要求；
（四）不得收购、窝藏、销售赃物；
（五）对公安机关下发的协查通知，应当指定专人负责登记、保管和查对，严禁泄密；
（六）对本条例要求登记的项目，应当如实登记，并保存一年以上。
经营旅馆业、公章刻制业、典当业的，应当具备符合治安管理信息系统要求的设施。
其他特种行业治安管理信息系统的建立，由省人民政府规定。国家有规定的，从其规定。
分项义务 · 「公共场所和特种行业应当遵守下列规定：」
-/
def check_864f6caba34a_16 := review .obligation 6
theorem rule_864f6caba34a_16 (xs : List Item) :
    check_864f6caba34a_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_864f6caba34a_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_864f6caba34a_16 (List.replicate 6 .yes) = .clear := by decide
example : check_864f6caba34a_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_864f6caba34a_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第十八条　经营公章刻制业的，应当遵守下列规定：
（一）按照规定的规格、式样、文字和数量刻制；
（二）对委托单位的名称、经办人的姓名、身份证号码、住址以及所刻制公章的名称、数量、规格逐项登记，并向公安机关备案，同时对登记的信息应当保存三年；
（三）指定专人负责承接、保管公章和作废公章的销毁工作，对逾期三个月不领取的，应当造册登记，送交所在地县级公安机关处理；
（四）不得委托其他单位和个人加工、制作公章。
分项义务 · 「经营公章刻制业的，应当遵守下列规定：」
-/
def check_864f6caba34a_18 := review .obligation 4
theorem rule_864f6caba34a_18 (xs : List Item) :
    check_864f6caba34a_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_864f6caba34a_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_864f6caba34a_18 (List.replicate 4 .yes) = .clear := by decide
example : check_864f6caba34a_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_864f6caba34a_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第十九条　经营典当业的，应当遵守下列规定：
（一）收当、续当、赎当实行查验登记、保管等制度，并按规定向公安机关报送相关信息；
（二）不得经营国家禁止典当的物品；
（三）不得收当无民事行为能力人、限制民事行为能力人所持有的贵重物品。
分项义务 · 「经营典当业的，应当遵守下列规定：」
-/
def check_864f6caba34a_19 := review .obligation 3
theorem rule_864f6caba34a_19 (xs : List Item) :
    check_864f6caba34a_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_864f6caba34a_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_864f6caba34a_19 (List.replicate 3 .yes) = .clear := by decide
example : check_864f6caba34a_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_864f6caba34a_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二十条　经营开锁业的，应当遵守下列规定：
（一）经营者和从业人员应当到公安机关留存相关信息；
（二）建立开锁业务登记制度；
（三）到居民家开入户门锁，开锁人、申请人应当到辖区公安派出所登记，开锁人应当出示本人有效身份证件和营业执照（或者复印件），公安派出所查验、出具登记证明后，由物业（社区）管理人员或者居（村）民委员会人员到场，方可开启；
（四）开启银行金库、机动车锁具、机关企事业单位门锁，应当通知“110”报警服务台，予以登记，并查验申请人的有效身份证件、行车执照或者单位书面证明。
分项义务 · 「经营开锁业的，应当遵守下列规定：」
-/
def check_864f6caba34a_20 := review .obligation 4
theorem rule_864f6caba34a_20 (xs : List Item) :
    check_864f6caba34a_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_864f6caba34a_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_864f6caba34a_20 (List.replicate 4 .yes) = .clear := by decide
example : check_864f6caba34a_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_864f6caba34a_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二十一条　经营旧移动电话、电脑交易业的，应当遵守下列规定：
（一）不得在登记的交易场所外从事交易活动；
（二）建立移动电话、电脑交易登记、查验制度；
（三）不得收售无原始发票或者无本人有效身份证件的移动电话、电脑；
（四）不得收购无民事行为能力人、限制民事行为能力人所持有的旧移动电话、电脑。
分项义务 · 「经营旧移动电话、电脑交易业的，应当遵守下列规定：」
-/
def check_864f6caba34a_21 := review .obligation 4
theorem rule_864f6caba34a_21 (xs : List Item) :
    check_864f6caba34a_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_864f6caba34a_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_864f6caba34a_21 (List.replicate 4 .yes) = .clear := by decide
example : check_864f6caba34a_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_864f6caba34a_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二十二条　经营废旧金属收购业的，应当遵守下列规定：
（一）建立登记、查验、保管等制度；
（二）收购单位出售的油田、电力、电信通讯、水利、测量、矿山、军用和城市公用设施等报废的专用器材时，应当有出售单位的证明；
（三）不得收购国家禁止收购的物品。
分项义务 · 「经营废旧金属收购业的，应当遵守下列规定：」
-/
def check_864f6caba34a_22 := review .obligation 3
theorem rule_864f6caba34a_22 (xs : List Item) :
    check_864f6caba34a_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_864f6caba34a_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_864f6caba34a_22 (List.replicate 3 .yes) = .clear := by decide
example : check_864f6caba34a_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_864f6caba34a_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二十三条　经营信托寄卖业的，应当遵守下列规定：
（一）建立登记、查验、保管等制度，对寄卖人的姓名、住址、有效身份证件以及物品的名称、数量、规格、新旧程度等情况如实登记；
（二）不得寄卖无民事行为能力人、限制民事行为能力人所持有的贵重物品。
分项义务 · 「经营信托寄卖业的，应当遵守下列规定：」
-/
def check_864f6caba34a_23 := review .obligation 2
theorem rule_864f6caba34a_23 (xs : List Item) :
    check_864f6caba34a_23 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_864f6caba34a_23 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_864f6caba34a_23 (List.replicate 2 .yes) = .clear := by decide
example : check_864f6caba34a_23 (List.replicate 2 .unknown) = .pending := by decide
example : check_864f6caba34a_23 (List.replicate 1 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二十五条　经营金银首饰加工、置换业的，应当遵守下列规定：
（一）对顾客的姓名、住址、有效身份证件以及物品的名称、数量、规格、新旧程度等情况如实登记；
（二）不得加工、置换无民事行为能力人、限制民事行为能力人所持有的金银首饰。
分项义务 · 「经营金银首饰加工、置换业的，应当遵守下列规定：」
-/
def check_864f6caba34a_25 := review .obligation 2
theorem rule_864f6caba34a_25 (xs : List Item) :
    check_864f6caba34a_25 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_864f6caba34a_25 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_864f6caba34a_25 (List.replicate 2 .yes) = .clear := by decide
example : check_864f6caba34a_25 (List.replicate 2 .unknown) = .pending := by decide
example : check_864f6caba34a_25 (List.replicate 1 .no) = .wrongCount := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第二十九条　公安机关及其人民警察对公共场所和特种行业实施管理检查时，应当遵守下列规定：
（一）在批准的辖区内实施检查，依法办理治安案件；
（二）对查获的违法犯罪嫌疑人，应当带离现场；
（三）对扣押、收缴的物品应当依照规定办理相关手续，开具单据，并按法定的程序对物品进行处理；
（四）认真履行检查职责，了解、掌握辖区内公共场所和特种行业的基本情况；落实监督检查措施，避免发生重大治安灾害事故；
（五）根据实际情况采取定期检查、个别抽查等不同形式，避免影响公共场所、特种行业正常合法的经营活动。
分项义务 · 「公安机关及其人民警察对公共场所和特种行业实施管理检查时，应当遵守下列规定：」
-/
def check_864f6caba34a_29 := review .obligation 5
theorem rule_864f6caba34a_29 (xs : List Item) :
    check_864f6caba34a_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_864f6caba34a_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_864f6caba34a_29 (List.replicate 5 .yes) = .clear := by decide
example : check_864f6caba34a_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_864f6caba34a_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第二条　在本省行政区域内，从事安全技术防范产品的生产、销售和安全技术防范系统的设计、安装、验收、使用、运营服务等活动及其管理，适用本条例。
地域和事项 · 「在本省行政区域内，从事安全技术防范产品的生产、销售和安全技术防范系统的设计、安装、验收、使用、运营服务等活动及其管理，适用本条例。」
-/
def domain_4291c2ce2b84_2 : Domain := ⟨"黑龙江省", "", "，从事安全技术防范产品的生产、销售和安全技术防范系统的设计、安装、验收、使用、运营服务等活动及其管理", false⟩
def check_4291c2ce2b84_2 := route domain_4291c2ce2b84_2
theorem rule_4291c2ce2b84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4291c2ce2b84_2 p c fact other = .included ↔ territory domain_4291c2ce2b84_2 p c ∧
    fact domain_4291c2ce2b84_2.subject = .yes ∧ (domain_4291c2ce2b84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4291c2ce2b84_2 p c fact other
example : check_4291c2ce2b84_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_4291c2ce2b84_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4291c2ce2b84_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第二十条　安全技术防范系统的使用单位应当履行下列义务：
（一）制定安全技术防范系统的使用、保养、维护、更新制度；
（二）确定专门人员使用安全技术防范系统；
（三）建立健全值班制度和治安突发事件处置预案；
（四）保障安全技术防范系统的正常运行。
分项义务 · 「安全技术防范系统的使用单位应当履行下列义务：」
-/
def check_4291c2ce2b84_20 := review .obligation 4
theorem rule_4291c2ce2b84_20 (xs : List Item) :
    check_4291c2ce2b84_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4291c2ce2b84_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4291c2ce2b84_20 (List.replicate 4 .yes) = .clear := by decide
example : check_4291c2ce2b84_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_4291c2ce2b84_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文
第二条　本省行政区域内公安机关辅警的招聘使用、权益保障、管理监督等，适用本条例。
本条例所称辅警，是指面向社会公开招聘、为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，包括文职辅警和勤务辅警。
治安联防、治安志愿者、护村队、护校队等社会群防群治力量以及在公安机关从事膳食、保卫、保洁等后勤服务工作的人员，不属于辅警。
地域和事项 · 「本省行政区域内公安机关辅警的招聘使用、权益保障、管理监督等，适用本条例。」
-/
def domain_1c05df9149d2_2 : Domain := ⟨"黑龙江省", "", "公安机关辅警的招聘使用、权益保障、管理监督等", false⟩
def check_1c05df9149d2_2 := route domain_1c05df9149d2_2
theorem rule_1c05df9149d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c05df9149d2_2 p c fact other = .included ↔ territory domain_1c05df9149d2_2 p c ∧
    fact domain_1c05df9149d2_2.subject = .yes ∧ (domain_1c05df9149d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c05df9149d2_2 p c fact other
example : check_1c05df9149d2_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1c05df9149d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c05df9149d2_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文
第十六条　辅警应当履行下列义务：
（一）加强学习，提高工作能力；
（二）依法履行工作职责，忠于职守，勤勉尽责；
（三）服从管理，听从指挥，遵守纪律，保守工作秘密；
（四）法律法规规定和劳动合同约定的其他义务。
分项义务 · 「辅警应当履行下列义务：」
-/
def check_1c05df9149d2_16 := review .obligation 4
theorem rule_1c05df9149d2_16 (xs : List Item) :
    check_1c05df9149d2_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1c05df9149d2_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1c05df9149d2_16 (List.replicate 4 .yes) = .clear := by decide
example : check_1c05df9149d2_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_1c05df9149d2_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文
第十二条　内部审计机构负责人应当具备下列条件：
（一）具有内部审计从业资格；
（二）具有审计师或者其他经济类中级以上专业技术职务任职资格；
（三）从事三年以上审计、会计或者相关工作。
机关所属的内部审计机构负责人，可以不具备前款第二项规定的专业技术职务任职资格。
分项义务 · 「内部审计机构负责人应当具备下列条件：」
-/
def check_b8a8b0246b34_12 := review .obligation 3
theorem rule_b8a8b0246b34_12 (xs : List Item) :
    check_b8a8b0246b34_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b8a8b0246b34_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b8a8b0246b34_12 (List.replicate 3 .yes) = .clear := by decide
example : check_b8a8b0246b34_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_b8a8b0246b34_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文
第十五条　内部审计机构或者人员在本单位及其所属单位范围内履行下列职责：
（一）审计财政收支、财务收支及其有关经济活动；
（二）审计 长期和短期投资；
（三）
固定资产投资项目的事前、事中、事后审计以及审签基本建设工程概算（预算）、决算等事项；
（四）审计本单位内设机构、所属单位有关人员的经济责任；
（五）审计经济效益情况，审签有关合同；
（六）评审内部经济控制制度；
（七）根据需要开展有关专项审计调查；
（八）法律、法规规定和本单位负责人要求办理的其他事项。
分项义务 · 「内部审计机构或者人员在本单位及其所属单位范围内履行下列职责：」
-/
def check_b8a8b0246b34_15 := review .obligation 8
theorem rule_b8a8b0246b34_15 (xs : List Item) :
    check_b8a8b0246b34_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b8a8b0246b34_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b8a8b0246b34_15 (List.replicate 8 .yes) = .clear := by decide
example : check_b8a8b0246b34_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_b8a8b0246b34_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文
第二条　在本省行政区域内开展农产品气候品质评价促进工作，从事技术研发、品牌建设、申报评价、证书和标识使用管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内开展农产品气候品质评价促进工作，从事技术研发、品牌建设、申报评价、证书和标识使用管理等活动，适用本条例。」
-/
def domain_d1fd2b37119a_2 : Domain := ⟨"黑龙江省", "", "开展农产品气候品质评价促进工作，从事技术研发、品牌建设、申报评价、证书和标识使用管理等活动", false⟩
def check_d1fd2b37119a_2 := route domain_d1fd2b37119a_2
theorem rule_d1fd2b37119a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1fd2b37119a_2 p c fact other = .included ↔ territory domain_d1fd2b37119a_2 p c ∧
    fact domain_d1fd2b37119a_2.subject = .yes ∧ (domain_d1fd2b37119a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1fd2b37119a_2 p c fact other
example : check_d1fd2b37119a_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_d1fd2b37119a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1fd2b37119a_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第二条　本省行政区域内农村公路的规划、建设、养护和管理，适用本条例。
本条例所称农村公路,是指纳入农村公路规划，并按照公路建设技术标准修建的县道、乡道和村道，包括桥涵和渡口。
地域和事项 · 「本省行政区域内农村公路的规划、建设、养护和管理，适用本条例。」
-/
def domain_9f51e910a6a9_2 : Domain := ⟨"黑龙江省", "", "农村公路的规划、建设、养护和管理", false⟩
def check_9f51e910a6a9_2 := route domain_9f51e910a6a9_2
theorem rule_9f51e910a6a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f51e910a6a9_2 p c fact other = .included ↔ territory domain_9f51e910a6a9_2 p c ∧
    fact domain_9f51e910a6a9_2.subject = .yes ∧ (domain_9f51e910a6a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f51e910a6a9_2 p c fact other
example : check_9f51e910a6a9_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9f51e910a6a9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f51e910a6a9_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文
第二条　本省行政区域内的农村扶贫开发以及管理活动，适用本条例。
本条例所称农村扶贫开发是指各级国家机关、社会各界和个人,通过政策、资金、物资、智力、技术、信息服务等方式，帮扶贫困地区和扶贫对象改善生产生活条件，提高发展能力，实现脱贫致富的活动。
地域和事项 · 「本省行政区域内的农村扶贫开发以及管理活动，适用本条例。」
-/
def domain_3fe91283670b_2 : Domain := ⟨"黑龙江省", "", "的农村扶贫开发以及管理活动", false⟩
def check_3fe91283670b_2 := route domain_3fe91283670b_2
theorem rule_3fe91283670b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3fe91283670b_2 p c fact other = .included ↔ territory domain_3fe91283670b_2 p c ∧
    fact domain_3fe91283670b_2.subject = .yes ∧ (domain_3fe91283670b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3fe91283670b_2 p c fact other
example : check_3fe91283670b_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_3fe91283670b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3fe91283670b_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第二条　本省行政区域内农村集体经济组织及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内农村集体经济组织及其管理活动，适用本条例。」
-/
def domain_dfdb2f762c2a_2 : Domain := ⟨"黑龙江省", "", "农村集体经济组织及其管理活动", false⟩
def check_dfdb2f762c2a_2 := route domain_dfdb2f762c2a_2
theorem rule_dfdb2f762c2a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfdb2f762c2a_2 p c fact other = .included ↔ territory domain_dfdb2f762c2a_2 p c ∧
    fact domain_dfdb2f762c2a_2.subject = .yes ∧ (domain_dfdb2f762c2a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfdb2f762c2a_2 p c fact other
example : check_dfdb2f762c2a_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_dfdb2f762c2a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfdb2f762c2a_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文
第二条　在本省行政区域内从事农田灌溉、排水等农田水利建设、管理和工程使用活动，适用本条例。
地域和事项 · 「在本省行政区域内从事农田灌溉、排水等农田水利建设、管理和工程使用活动，适用本条例。」
-/
def domain_342de8a767b8_2 : Domain := ⟨"黑龙江省", "", "从事农田灌溉、排水等农田水利建设、管理和工程使用活动", false⟩
def check_342de8a767b8_2 := route domain_342de8a767b8_2
theorem rule_342de8a767b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_342de8a767b8_2 p c fact other = .included ↔ territory domain_342de8a767b8_2 p c ∧
    fact domain_342de8a767b8_2.subject = .yes ∧ (domain_342de8a767b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_342de8a767b8_2 p c fact other
example : check_342de8a767b8_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_342de8a767b8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_342de8a767b8_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十六条　用人单位有下列情形之一的，由人力资源和社会保障行政部门责令改正，并处一千元的罚款：
（一）招（聘）用台、港、澳人员，未为其办理就业证或者未办理备案手续的；
（二）与招（聘）用的台、港、澳人员终止、解除劳动合同或者台、港、澳人员任职期满，用人单位未办理就业证注销手续的。
用人单位冒用、转让台、港、澳人员就业证的，由人力资源和社会保障行政部门责令改正，并处一千元的罚款，该用人单位一年内不得招（聘）用台、港、澳人员。
列举情形之一 · 「用人单位有下列情形之一的，由人力资源和社会保障行政部门责令改正，并处一千元的罚款：」
-/
def check_87247e0a3ac6_46 := review .alternative 2
theorem rule_87247e0a3ac6_46 (xs : List Item) :
    check_87247e0a3ac6_46 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_87247e0a3ac6_46 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_87247e0a3ac6_46 (List.replicate 2 .no) = .clear := by decide
example : check_87247e0a3ac6_46 (List.replicate 2 .unknown) = .pending := by decide
example : check_87247e0a3ac6_46 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十九条　劳动保障监察人员有下列行为之一的，视其情节，由有关部门依法给予警告直至开除的行政处分：
（一）不认真履行工作职责，监管不力，造成重大违法案件发生的；
（二）不依法受理或者拖延、拒绝处理案件，损害当事人合法权益的；
（三）违反法定程序作出具体行政行为，侵害当事人合法权益的；
（四）违法实施行政处罚、行政强制措施或者其他执法行为，造成损失的；
（五）弄虚作假、滥用职权违法处理案件，谋取私利的；
（六）泄露案情和举报者，造成不良影响的；
（七）泄露用人单位商业秘密，造成损失的。人力资源和社会保障行政部门和劳动保障监察人员违法行使职权，侵犯用人单位或者劳动者合法权益的，依法承担赔偿责任。
列举情形之一 · 「劳动保障监察人员有下列行为之一的，视其情节，由有关部门依法给予警告直至开除的行政处分：」
-/
def check_87247e0a3ac6_49 := review .alternative 7
theorem rule_87247e0a3ac6_49 (xs : List Item) :
    check_87247e0a3ac6_49 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_87247e0a3ac6_49 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_87247e0a3ac6_49 (List.replicate 7 .no) = .clear := by decide
example : check_87247e0a3ac6_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_87247e0a3ac6_49 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第二条　本条例适用于本省行政区域内医疗保障基金筹集、运行、经办、使用的监督管理。
本条例所称医疗保障基金，包括基本医疗保险（含职工基本医疗保险、城乡居民基本医疗保险、生育保险）基金、医疗救助基金等。
地域和事项 · 「本条例适用于本省行政区域内医疗保障基金筹集、运行、经办、使用的监督管理。」
-/
def domain_afcbd31cdcbd_2 : Domain := ⟨"黑龙江省", "", "医疗保障基金筹集、运行、经办、使用的监督管理", false⟩
def check_afcbd31cdcbd_2 := route domain_afcbd31cdcbd_2
theorem rule_afcbd31cdcbd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_afcbd31cdcbd_2 p c fact other = .included ↔ territory domain_afcbd31cdcbd_2 p c ∧
    fact domain_afcbd31cdcbd_2.subject = .yes ∧ (domain_afcbd31cdcbd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_afcbd31cdcbd_2 p c fact other
example : check_afcbd31cdcbd_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_afcbd31cdcbd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_afcbd31cdcbd_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第四十一条　定点医药机构及其工作人员不得有下列行为：
（一）分解住院、挂床住院；
（二）违反诊疗规范过度诊疗、过度检查、分解处方、超量开药、重复开药或者提供其他不必要的医药服务；
（三）重复收费、超标准收费、分解项目收费；
（四）串换药品、医用耗材、诊疗项目和服务设施；
（五）诱导、协助他人冒名或者虚假就医、购药；
（六）造成医疗保障基金损失的其他违法行为。
定点医药机构及其工作人员以外的单位或者个人，不得协助他人以欺诈、伪造证明材料或者其他手段骗取医疗保障基金。
分项禁止 · 「定点医药机构及其工作人员不得有下列行为：」
-/
def check_afcbd31cdcbd_41 := review .prohibition 6
theorem rule_afcbd31cdcbd_41 (xs : List Item) :
    check_afcbd31cdcbd_41 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_afcbd31cdcbd_41 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_afcbd31cdcbd_41 (List.replicate 6 .no) = .clear := by decide
example : check_afcbd31cdcbd_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_afcbd31cdcbd_41 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文
第二条　本省行政区域内历史文化建筑保护及相关活动，适用本条例。
本条例所称历史文化建筑，包括文物保护单位和不可移动文物中的建（构）筑物，以及历史建筑。
地域和事项 · 「本省行政区域内历史文化建筑保护及相关活动，适用本条例。」
-/
def domain_6a7768162515_2 : Domain := ⟨"黑龙江省", "", "历史文化建筑保护及相关活动", false⟩
def check_6a7768162515_2 := route domain_6a7768162515_2
theorem rule_6a7768162515_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a7768162515_2 p c fact other = .included ↔ territory domain_6a7768162515_2 p c ∧
    fact domain_6a7768162515_2.subject = .yes ∧ (domain_6a7768162515_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a7768162515_2 p c fact other
example : check_6a7768162515_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a7768162515_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a7768162515_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文
第二十三条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安部门对加害人给予批评教育或者出具告诫书。有下列情形之一的，公安部门应当出具告诫书：
（一）受害人要求出具告诫书，公安部门认为有必要的；
（二）因实施家庭暴力曾受到公安部门批评教育，再次实施家庭暴力的；
（三）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力的；
（四）在公众场所实施家庭暴力的；
（五）持械实施家庭暴力的；
（六）法律法规规定的应当出具告诫书的其他情形。
符合上述情形的，公安部门应当自受理报案之时起二十四小时内出具告诫书；事实清楚，加害人拒不接受批评教育的，可以当场出具告诫书。
列举情形之一 · 「有下列情形之一的，公安部门应当出具告诫书：」
-/
def check_b1f945b5241f_23 := review .alternative 6
theorem rule_b1f945b5241f_23 (xs : List Item) :
    check_b1f945b5241f_23 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_b1f945b5241f_23 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_b1f945b5241f_23 (List.replicate 6 .no) = .clear := by decide
example : check_b1f945b5241f_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_b1f945b5241f_23 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文
第三十三条　临时庇护场所应当符合下列条件：
（一）有必要的经费、固定场所、设施设备、专业人员和安全保障措施；
（二）有明确的管理单位；
（三）能够为家庭暴力受害人提供庇护救助服务；
（四）与公安部门以及其他反家庭暴力机构建立合作与转介机制。
临时庇护场所应当将其地址、联系方式等信息向社会公布。
分项义务 · 「临时庇护场所应当符合下列条件：」
-/
def check_b1f945b5241f_33 := review .obligation 4
theorem rule_b1f945b5241f_33 (xs : List Item) :
    check_b1f945b5241f_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b1f945b5241f_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b1f945b5241f_33 (List.replicate 4 .yes) = .clear := by decide
example : check_b1f945b5241f_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_b1f945b5241f_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第三十二条　电力行政管理部门依法履行下列职责：
（一）监督供电企业用电检查行为；
（二）调解供电企业和用电户在反窃电工作中的纠纷；
（三）处理用电户投诉；
（四）依法对窃电行为实施行政处罚。
分项义务 · 「电力行政管理部门依法履行下列职责：」
-/
def check_ad98c66443ab_32 := review .obligation 4
theorem rule_ad98c66443ab_32 (xs : List Item) :
    check_ad98c66443ab_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ad98c66443ab_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ad98c66443ab_32 (List.replicate 4 .yes) = .clear := by decide
example : check_ad98c66443ab_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_ad98c66443ab_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文
第二条　本省行政区域内的机关、人民团体、企业事业组织、其他社会组织和公民履行反间谍安全防范责任和义务，参与反间谍安全防范活动，适用本条例。
地域和事项 · 「本省行政区域内的机关、人民团体、企业事业组织、其他社会组织和公民履行反间谍安全防范责任和义务，参与反间谍安全防范活动，适用本条例。」
-/
def domain_1f71c0aa5ab6_2 : Domain := ⟨"黑龙江省", "", "的机关、人民团体、企业事业组织、其他社会组织和公民履行反间谍安全防范责任和义务，参与反间谍安全防范活动", false⟩
def check_1f71c0aa5ab6_2 := route domain_1f71c0aa5ab6_2
theorem rule_1f71c0aa5ab6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f71c0aa5ab6_2 p c fact other = .included ↔ territory domain_1f71c0aa5ab6_2 p c ∧
    fact domain_1f71c0aa5ab6_2.subject = .yes ∧ (domain_1f71c0aa5ab6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f71c0aa5ab6_2 p c fact other
example : check_1f71c0aa5ab6_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f71c0aa5ab6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f71c0aa5ab6_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第十六条　有下列情形之一的，不得申请从事司法鉴定业务：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被司法行政部门撤销司法鉴定人登记的；
（四）所在的司法鉴定机构受到停业处罚，处罚期未满的；
（五）无民事行为能力或者限制行为能力的；
（六）法律、法规规定的其他情形。
无责任的司法鉴定人申请变更执业司法鉴定机构的，不受前款第四项规定限制。
列举情形之一 · 「有下列情形之一的，不得申请从事司法鉴定业务：」
-/
def check_a7757cac9279_16 := review .alternative 6
theorem rule_a7757cac9279_16 (xs : List Item) :
    check_a7757cac9279_16 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_a7757cac9279_16 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_a7757cac9279_16 (List.replicate 6 .no) = .clear := by decide
example : check_a7757cac9279_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7757cac9279_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第二十二条　当事人申请进行司法鉴定的，经委托人同意并出具委托书后，申请人与司法鉴定机构应当签订鉴定协议书。鉴定协议书应当载明下列事项：
（一）申请人和司法鉴定机构的基本情况；
（二）鉴定事项及用途和要求；
（三）鉴定材料的目录、种类、数量、性状、保存状况，以及可能耗尽、损坏或者在鉴定后无法完整退还鉴定材料的情况说明；
（四）鉴定事项是否属于重新鉴定；
（五）鉴定时限要求；
（六）鉴定的收费项目、收费标准、收费方式、收费金额、出庭作证费用标准及收取方式；
（七）鉴定终止所产生的费用的计算方法；
（八）对鉴定结果的风险提示；
（九）其他需要载明的事项。
分项义务 · 「鉴定协议书应当载明下列事项：」
-/
def check_a7757cac9279_22 := review .obligation 9
theorem rule_a7757cac9279_22 (xs : List Item) :
    check_a7757cac9279_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a7757cac9279_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a7757cac9279_22 (List.replicate 9 .yes) = .clear := by decide
example : check_a7757cac9279_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_a7757cac9279_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第二十三条　委托人委托司法鉴定机构进行鉴定的，应当出具委托书。委托书应当载明下列事项：
（一）委托人、当事人及其辩护人、代理人，代理人的权限；
（二）鉴定事项及用途和要求；
（三）鉴定材料的目录、来源、种类、数量、性状、保存状况；
（四）鉴定事项是否属于重新鉴定；
（五）鉴定时限要求；
（六）鉴定文书及鉴定材料的移交方式；
（七）鉴定的收费标准；
（八）对鉴定结果的风险提示；
（九）其他需要载明的事项。
省司法行政部门应当会同省高级人民法院、省人民检察院、省公安厅制定委托书标准文本。
司法鉴定机构对有关鉴定事宜有异议的，应当提出书面意见，经委托人书面同意后方可继续鉴定。
分项义务 · 「委托书应当载明下列事项：」
-/
def check_a7757cac9279_23 := review .obligation 9
theorem rule_a7757cac9279_23 (xs : List Item) :
    check_a7757cac9279_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a7757cac9279_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a7757cac9279_23 (List.replicate 9 .yes) = .clear := by decide
example : check_a7757cac9279_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_a7757cac9279_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第二十五条　司法鉴定委托有下列情形之一的，司法鉴定机构不得受理：
（一）委托事项超出本机构业务范围的；
（二）鉴定材料不真实、不完整、不充分、取得方式不合法；
（三）鉴定事项的用途不合法或者违背社会公德的；
（四）鉴定要求不符合司法鉴定执业规则或者技术规范的；
（五）鉴定要求超出本机构技术条件和鉴定能力的；
（六）委托人要求司法鉴定机构和司法鉴定人按其意图或者特定目的出具鉴定意见的；
（七）其他不符合法律、法规规定情形的。
对不予受理的，司法鉴定机构应当书面说明理由并退还鉴定材料。
列举情形之一 · 「司法鉴定委托有下列情形之一的，司法鉴定机构不得受理：」
-/
def check_a7757cac9279_25 := review .alternative 7
theorem rule_a7757cac9279_25 (xs : List Item) :
    check_a7757cac9279_25 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_a7757cac9279_25 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_a7757cac9279_25 (List.replicate 7 .no) = .clear := by decide
example : check_a7757cac9279_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_a7757cac9279_25 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第二十七条　司法鉴定人有下列情形之一的，应当回避：
（一）本人或者其近亲属与委托人、当事人、委托鉴定事项或者鉴定事项涉及的案件有利害关系的；
（二）曾参加过同一鉴定事项的鉴定或者为其提供过咨询意见的；
（三）法律、法规规定应当回避的其他情形。
司法鉴定人自行提出回避的，由其所属的司法鉴定机构决定；委托人要求司法鉴定人回避的，应当向该司法鉴定人所属的司法鉴定机构提出，由司法鉴定机构决定。委托人对司法鉴定机构是否回避的决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_a7757cac9279_27 := review .alternative 3
theorem rule_a7757cac9279_27 (xs : List Item) :
    check_a7757cac9279_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a7757cac9279_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a7757cac9279_27 (List.replicate 3 .no) = .clear := by decide
example : check_a7757cac9279_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_a7757cac9279_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第二十九条　在进行鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）发现鉴定目的不合法或者违背社会公德的；
（二）发现委托人提供的鉴定材料不真实或者取得方式不合法的；
（三）鉴定材料耗尽、自然损坏，委托人不能或者拒绝补充提供符合要求的鉴定材料的；
（四）当事人不予配合，致使鉴定无法继续进行的；
（五）委托人撤销鉴定委托或者主动要求终止鉴定的；
（六）委托人或者当事人拒绝支付鉴定费用的；
（七）因不可抗力致使鉴定无法继续进行的；
（八）双方书面约定的其他终止鉴定的情形。
终止鉴定的，司法鉴定机构应当书面告知委托人，说明理由，退还鉴定材料，并按照约定退还鉴定费用。
列举情形之一 · 「在进行鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_a7757cac9279_29 := review .alternative 8
theorem rule_a7757cac9279_29 (xs : List Item) :
    check_a7757cac9279_29 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_a7757cac9279_29 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_a7757cac9279_29 (List.replicate 8 .no) = .clear := by decide
example : check_a7757cac9279_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_a7757cac9279_29 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文
第三十一条　有下列情形之一的，委托人可以委托司法鉴定机构重新鉴定：
（一）原司法鉴定机构、司法鉴定人不具备司法鉴定资质、资格的；
（二）原司法鉴定机构、司法鉴定人超出登记的业务范围进行鉴定的；
（三）原司法鉴定人应当回避而未回避的；
（四）原司法鉴定严重违反规定程序、技术操作规范或者适用技术标准明显不当的；
（五）当事人对原鉴定意见有异议，并能提出合法依据和合理理由的；
（六）法律、法规和规章规定可以委托重新鉴定的其他情形。
重新鉴定应当委托其他司法鉴定机构进行，受委托的司法鉴定机构的资质条件，应当不低于原司法鉴定机构的资质条件；当事人协商一致的，经委托人同意，也可以委托原司法鉴定机构鉴定，由其他司法鉴定人实施。
委托司法鉴定机构重新鉴定，应当在重新鉴定的委托书中注明。
列举情形之一 · 「有下列情形之一的，委托人可以委托司法鉴定机构重新鉴定：」
-/
def check_a7757cac9279_31 := review .alternative 6
theorem rule_a7757cac9279_31 (xs : List Item) :
    check_a7757cac9279_31 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_a7757cac9279_31 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_a7757cac9279_31 (List.replicate 6 .no) = .clear := by decide
example : check_a7757cac9279_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7757cac9279_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文
第三条　在本省行政区域内，经营者与为生活消费需要而购买、使用商品或者接受服务的消费者订立合同采用格式条款的，适用本条例。
地域和事项 · 「在本省行政区域内，经营者与为生活消费需要而购买、使用商品或者接受服务的消费者订立合同采用格式条款的，适用本条例。」
-/
def domain_89e90b813dbc_3 : Domain := ⟨"黑龙江省", "", "，经营者与为生活消费需要而购买、使用商品或者接受服务的消费者订立合同采用格式条款的", false⟩
def check_89e90b813dbc_3 := route domain_89e90b813dbc_3
theorem rule_89e90b813dbc_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89e90b813dbc_3 p c fact other = .included ↔ territory domain_89e90b813dbc_3 p c ∧
    fact domain_89e90b813dbc_3.subject = .yes ∧ (domain_89e90b813dbc_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_89e90b813dbc_3 p c fact other
example : check_89e90b813dbc_3 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_89e90b813dbc_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89e90b813dbc_3 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文
第二条　本省行政区域内开展哲学社会科学普及活动，适用本条例。
本条例所称哲学社会科学普及，是指采取公众易于理解、接受和参与的方式，推广哲学社会科学知识和理论成果，倡导科学方法，传播科学思想，弘扬科学精神和人文精神的活动。
地域和事项 · 「本省行政区域内开展哲学社会科学普及活动，适用本条例。」
-/
def domain_0f36afe8b8b3_2 : Domain := ⟨"黑龙江省", "", "开展哲学社会科学普及活动", false⟩
def check_0f36afe8b8b3_2 := route domain_0f36afe8b8b3_2
theorem rule_0f36afe8b8b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f36afe8b8b3_2 p c fact other = .included ↔ territory domain_0f36afe8b8b3_2 p c ∧
    fact domain_0f36afe8b8b3_2.subject = .yes ∧ (domain_0f36afe8b8b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f36afe8b8b3_2 p c fact other
example : check_0f36afe8b8b3_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_0f36afe8b8b3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f36afe8b8b3_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文
第十一条　县级以上社科联是推动哲学社会科学普及工作的主要力量，履行下列职责：
（一）协助拟定哲学社会科学普及规划和计划；
（二）设立和管理哲学社会科学普及基地等；
（三）组织和指导高等学校社科联、哲学社会科学类社会组织、哲学社会科学学术交流基地、哲学社会科学普及基地等开展哲学社会科学普及活动；
（四）组织开展哲学社会科学普及人才培训；
（五）组织开展哲学社会科学普及交流合作；
（六）承担哲学社会科学普及的其他工作。
分项义务 · 「县级以上社科联是推动哲学社会科学普及工作的主要力量，履行下列职责：」
-/
def check_0f36afe8b8b3_11 := review .obligation 6
theorem rule_0f36afe8b8b3_11 (xs : List Item) :
    check_0f36afe8b8b3_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0f36afe8b8b3_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0f36afe8b8b3_11 (List.replicate 6 .yes) = .clear := by decide
example : check_0f36afe8b8b3_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_0f36afe8b8b3_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文
第二条　本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本条例。」
-/
def domain_c35184502caf_2 : Domain := ⟨"黑龙江省", "", "土地的保护、开发、利用及相关监督管理活动", false⟩
def check_c35184502caf_2 := route domain_c35184502caf_2
theorem rule_c35184502caf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c35184502caf_2 p c fact other = .included ↔ territory domain_c35184502caf_2 p c ∧
    fact domain_c35184502caf_2.subject = .yes ∧ (domain_c35184502caf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c35184502caf_2 p c fact other
example : check_c35184502caf_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_c35184502caf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c35184502caf_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文
第六条　国土空间总体规划应当包括下列内容：
（一）规划目标、期限和范围；
（二）国土空间开发保护格局和规划用地布局、结构、用途管制要求；
（三）国土空间分区；
（四）规划实施措施；
（五）其他需要载明的事项。
分项义务 · 「国土空间总体规划应当包括下列内容：」
-/
def check_c35184502caf_6 := review .obligation 5
theorem rule_c35184502caf_6 (xs : List Item) :
    check_c35184502caf_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c35184502caf_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c35184502caf_6 (List.replicate 5 .yes) = .clear := by decide
example : check_c35184502caf_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_c35184502caf_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_84ad85b43a94_8 := review .obligation 8
theorem rule_84ad85b43a94_8 (xs : List Item) :
    check_84ad85b43a94_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_84ad85b43a94_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_84ad85b43a94_8 (List.replicate 8 .yes) = .clear := by decide
example : check_84ad85b43a94_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_84ad85b43a94_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文
第六十条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：」
-/
def check_84ad85b43a94_60 := review .alternative 2
theorem rule_84ad85b43a94_60 (xs : List Item) :
    check_84ad85b43a94_60 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_84ad85b43a94_60 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_84ad85b43a94_60 (List.replicate 2 .no) = .clear := by decide
example : check_84ad85b43a94_60 (List.replicate 2 .unknown) = .pending := by decide
example : check_84ad85b43a94_60 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文
第六十一条　代表有下列情形之一的，其代表资格终止：
（一）地方各级人民代表大会代表迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_84ad85b43a94_61 := review .alternative 7
theorem rule_84ad85b43a94_61 (xs : List Item) :
    check_84ad85b43a94_61 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_84ad85b43a94_61 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_84ad85b43a94_61 (List.replicate 7 .no) = .clear := by decide
example : check_84ad85b43a94_61 (List.replicate 7 .unknown) = .pending := by decide
example : check_84ad85b43a94_61 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第二十五条　以划拨方式取得国有土地使用权的建设项目，建设单位在依法报送有关部门批准或者核准前，向城市、县城乡规划主管部门申请核发选址意见书时，应当提交下列材料：
（一）建设项目选址申请书；
（二）符合规划审批要求且能够反映拟建项目用地位置以及周围空间关系的现状地形图；
（三）建设项目土地证明文件。
市政管线工程还应当提供拟建工程示意图。
分项义务 · 「以划拨方式取得国有土地使用权的建设项目，建设单位在依法报送有关部门批准或者核准前，向城市、县城乡规划主管部门申请核发选址意见书时，应当提交下列材料：」
-/
def check_2f5df1a2147b_25 := review .obligation 3
theorem rule_2f5df1a2147b_25 (xs : List Item) :
    check_2f5df1a2147b_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f5df1a2147b_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f5df1a2147b_25 (List.replicate 3 .yes) = .clear := by decide
example : check_2f5df1a2147b_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f5df1a2147b_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第二十六条　以出让方式取得国有土地使用权的建设项目，建设单位向城市、县城乡规划主管部门领取建设用地规划许可证时，应当提交下列材料：
（一）建设项目用地规划申请书；
（二）建设项目批准、核准、备案文件；
（三）国有土地使用权出让合同。
以划拨方式取得国有土地使用权的建设项目，建设单位向城市、县城乡规划主管部门申请建设用地规划许可证时，应当提供前款第一项、第二项规定的材料。
分项义务 · 「以出让方式取得国有土地使用权的建设项目，建设单位向城市、县城乡规划主管部门领取建设用地规划许可证时，应当提交下列材料：」
-/
def check_2f5df1a2147b_26 := review .obligation 3
theorem rule_2f5df1a2147b_26 (xs : List Item) :
    check_2f5df1a2147b_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f5df1a2147b_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f5df1a2147b_26 (List.replicate 3 .yes) = .clear := by decide
example : check_2f5df1a2147b_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f5df1a2147b_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第二十九条　建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：
（一）建设工程规划申请书；
（二）使用土地的有关证明文件；
（三）建设工程设计方案。
重要地块和重要建筑物的建设，还应当提交经城乡规划委员会审查通过的建设工程设计方案；需要编制修建性详细规划的建设项目，还应当提交修建性详细规划。属于原有建筑物改建、扩建的，还应当提供房屋产权证明。
在已建成的城市道路上进行结构改造、维修的项目以及地下管线建设项目，应当提供本条第一款第一项、第三项规定的材料。
建设项目开工前，建设单位应当按照城乡规划主管部门的规定，在施工现场设置建设项目工程规划许可公告牌。
分项义务 · 「建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_2f5df1a2147b_29 := review .obligation 3
theorem rule_2f5df1a2147b_29 (xs : List Item) :
    check_2f5df1a2147b_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f5df1a2147b_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f5df1a2147b_29 (List.replicate 3 .yes) = .clear := by decide
example : check_2f5df1a2147b_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f5df1a2147b_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第二十一条　供热单位应当履行下列义务：
（一）遵守国家、省有关规定及当地供热专项规划，依法经营、自负盈亏，承担相应的经营风险和法律责任；
（二）科学合理地制定供热单位年度生产、供应计划；
（三）按照国家安全生产法规和行业安全生产标准规范，组织安全生产；
（四）为用户提供合格的产品和服务；
（五）接受供热主管部门对供热产品和服务质量的监督检查；
（六）依法缴纳有关税金和费用；
（七）按照本条例的规定，对供热设施进行管理、维护和检修，保证设施完好、安全；
（八）当地人民政府依法规定的其他义务。
分项义务 · 「供热单位应当履行下列义务：」
-/
def check_4e963ceef32e_21 := review .obligation 8
theorem rule_4e963ceef32e_21 (xs : List Item) :
    check_4e963ceef32e_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4e963ceef32e_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4e963ceef32e_21 (List.replicate 8 .yes) = .clear := by decide
example : check_4e963ceef32e_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_4e963ceef32e_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第二十二条　供热主管部门应当履行下列职责：
（一）监督供热单位履行法定义务和约定义务；
（二）对供热单位经营计划的实施情况、产品和服务的质量以及安全生产情况进行监督；
（三）受理用户对供热单位的投诉；
（四）在发生危及或者可能危及公共利益、公共安全等紧急情况时，组织符合条件的供热单位临时接管供热经营项目；
（五）根据省住房和城乡建设行政主管部门有关规定对供热单位进行信用评价，实行分级管理，于每年度供热期开始前向社会公布评价结果，并根据评价结果进行激励和惩戒。
将用户室温满意度测评列为信用评价的重要指标。对于连续2年评价不合格的供热单位，责令退出供热市场。
分项义务 · 「供热主管部门应当履行下列职责：」
-/
def check_4e963ceef32e_22 := review .obligation 5
theorem rule_4e963ceef32e_22 (xs : List Item) :
    check_4e963ceef32e_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4e963ceef32e_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4e963ceef32e_22 (List.replicate 5 .yes) = .clear := by decide
example : check_4e963ceef32e_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_4e963ceef32e_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第二十四条　供热单位有下列情形之一的，主管部门应当责令改正;逾期未改正的，依法吊销其《供热许可证》：
（一）擅自转让、出租供热经营项目的；
（二）擅自将运行的主要供热设施变卖的；
（三）擅自停业、歇业、弃管的；
（四）擅自对供热区域推迟供热、提前停热、中途停热的；
（五）擅自转让、移交、接管供热设施、供热区域的；
（六）对供热设施不履行养护、维修和更新改造义务的；
（七）环境保护审批手续不完备或者供热设施达不到环境保护标准的；
（八）锅炉不符合节能或者安全技术标准或者超过报废期限继续使用的；
（九）供热质量不符合本条例规定标准的；
（十）法律、法规规定应当停止经营活动的其他行为。
对于擅自停业、歇业、弃管以及被依法吊销《供热许可证》的，当地人民政府应当组织其他供热单位临时接管。供热单位擅自停业、歇业、弃管，给他人造成损失的，应当予以赔偿。弃管的供热单位的资产由当地人民政府依法处置。
列举情形之一 · 「供热单位有下列情形之一的，主管部门应当责令改正;逾期未改正的，依法吊销其《供热许可证》：」
-/
def check_4e963ceef32e_24 := review .alternative 10
theorem rule_4e963ceef32e_24 (xs : List Item) :
    check_4e963ceef32e_24 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_4e963ceef32e_24 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_4e963ceef32e_24 (List.replicate 10 .no) = .clear := by decide
example : check_4e963ceef32e_24 (List.replicate 10 .unknown) = .pending := by decide
example : check_4e963ceef32e_24 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第三十六条　未经供热单位同意，用户不得有下列行为：
（一）连接或者隔断供热设施；
（二）改动供热设施，影响供热质量；
（三）安装热水循环装置或者放水装置；
（四）改变热用途；
（五）改动热计量及温控设施；
（六）改变供热采暖方式。
用户违反前款规定或者损害供热设施，给他人造成损失的，应当依法承担责任。
分项禁止 · 「未经供热单位同意，用户不得有下列行为：」
-/
def check_4e963ceef32e_36 := review .prohibition 6
theorem rule_4e963ceef32e_36 (xs : List Item) :
    check_4e963ceef32e_36 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_4e963ceef32e_36 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_4e963ceef32e_36 (List.replicate 6 .no) = .clear := by decide
example : check_4e963ceef32e_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_4e963ceef32e_36 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第二条　本省行政区域内城镇燃气发展规划与设施建设、燃气经营与服务、燃气使用以及安全监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内城镇燃气发展规划与设施建设、燃气经营与服务、燃气使用以及安全监督管理等活动，适用本条例。」
-/
def domain_0a5e361c8c30_2 : Domain := ⟨"黑龙江省", "", "城镇燃气发展规划与设施建设、燃气经营与服务、燃气使用以及安全监督管理等活动", false⟩
def check_0a5e361c8c30_2 := route domain_0a5e361c8c30_2
theorem rule_0a5e361c8c30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a5e361c8c30_2 p c fact other = .included ↔ territory domain_0a5e361c8c30_2 p c ∧
    fact domain_0a5e361c8c30_2.subject = .yes ∧ (domain_0a5e361c8c30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a5e361c8c30_2 p c fact other
example : check_0a5e361c8c30_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_0a5e361c8c30_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a5e361c8c30_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第十八条　燃气经营企业应当遵守下列规定：
（一）按照国家燃气服务标准提供服务，并为燃气用户交纳、查询燃气费和其他服务需求提供便利；
（二）向燃气用户持续、稳定、安全供应符合国家质量标准的燃气；
（三）不得向不具备用气条件的燃气用户供气；
（四）不得要求燃气用户购买其指定的产品或者接受其提供的服务；
（五）不得要求燃气用户接受其指定的安装单位安装燃气燃烧器具；
（六）向社会公布客户服务和投诉电话；
（七）法律、法规的其他有关规定。
分项义务 · 「燃气经营企业应当遵守下列规定：」
-/
def check_0a5e361c8c30_18 := review .obligation 7
theorem rule_0a5e361c8c30_18 (xs : List Item) :
    check_0a5e361c8c30_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0a5e361c8c30_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0a5e361c8c30_18 (List.replicate 7 .yes) = .clear := by decide
example : check_0a5e361c8c30_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_0a5e361c8c30_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第二十条　瓶装燃气经营企业除应当遵守本条例第十八条的规定外，还应当遵守下列规定：
（一）建立气瓶管理台账制度，对自有气瓶喷涂权属单位标志，对进出站气瓶进行登记管理；
（二）气瓶充装量、残液量误差不得超过国家规定范围；
（三）气瓶充装前按照规定免费抽取燃气残液；
（四）不得使用燃气槽车直接充装，或者用气瓶相互转充；
（五）不得充装未经检验、超过检验期限或者经检验不符合安全技术规范的气瓶。
分项义务 · 「瓶装燃气经营企业除应当遵守本条例第十八条的规定外，还应当遵守下列规定：」
-/
def check_0a5e361c8c30_20 := review .obligation 5
theorem rule_0a5e361c8c30_20 (xs : List Item) :
    check_0a5e361c8c30_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0a5e361c8c30_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0a5e361c8c30_20 (List.replicate 5 .yes) = .clear := by decide
example : check_0a5e361c8c30_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_0a5e361c8c30_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第二十一条　燃气汽车加气经营企业除应当遵守本条例第十八条的规定外，还应当遵守下列规定：
（一）加气前主动提示驾驶员将加气车辆熄火并在车旁监护，告知乘客离车到安全区域等候；
（二）不得向无车用气瓶使用登记证或者与使用登记信息不一致的车用气瓶加气；
（三）不得向车用气瓶以外的其他气瓶或者装置加气；
（四）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气。
分项义务 · 「燃气汽车加气经营企业除应当遵守本条例第十八条的规定外，还应当遵守下列规定：」
-/
def check_0a5e361c8c30_21 := review .obligation 4
theorem rule_0a5e361c8c30_21 (xs : List Item) :
    check_0a5e361c8c30_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0a5e361c8c30_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0a5e361c8c30_21 (List.replicate 4 .yes) = .clear := by decide
example : check_0a5e361c8c30_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a5e361c8c30_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文
第三十一条　燃气管理部门负责燃气安全生产工作的行业监督管理，应当履行下列职责：
（一）会同有关部门制定燃气安全事故应急预案；
（二）建立燃气安全事故统计分析制度；
（三）制定燃气安全生产年度监督检查计划；
（四）定期对燃气经营、使用和服务的安全状况进行监督检查，及时处理发现的燃气安全事故隐患，并通报处理结果。
分项义务 · 「燃气管理部门负责燃气安全生产工作的行业监督管理，应当履行下列职责：」
-/
def check_0a5e361c8c30_31 := review .obligation 4
theorem rule_0a5e361c8c30_31 (xs : List Item) :
    check_0a5e361c8c30_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0a5e361c8c30_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0a5e361c8c30_31 (List.replicate 4 .yes) = .clear := by decide
example : check_0a5e361c8c30_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a5e361c8c30_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文
第二条　本省行政区域内大气污染防治及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内大气污染防治及其监督管理活动，适用本条例。」
-/
def domain_97badc8bd6e7_2 : Domain := ⟨"黑龙江省", "", "大气污染防治及其监督管理活动", false⟩
def check_97badc8bd6e7_2 := route domain_97badc8bd6e7_2
theorem rule_97badc8bd6e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97badc8bd6e7_2 p c fact other = .included ↔ territory domain_97badc8bd6e7_2 p c ∧
    fact domain_97badc8bd6e7_2.subject = .yes ∧ (domain_97badc8bd6e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97badc8bd6e7_2 p c fact other
example : check_97badc8bd6e7_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_97badc8bd6e7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97badc8bd6e7_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第二条　本省行政区域内国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位及其女职工，适用本条例。
地域和事项 · 「本省行政区域内国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位及其女职工，适用本条例。」
-/
def domain_5fdd8cd342ff_2 : Domain := ⟨"黑龙江省", "", "国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位及其女职工", false⟩
def check_5fdd8cd342ff_2 := route domain_5fdd8cd342ff_2
theorem rule_5fdd8cd342ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5fdd8cd342ff_2 p c fact other = .included ↔ territory domain_5fdd8cd342ff_2 p c ∧
    fact domain_5fdd8cd342ff_2.subject = .yes ∧ (domain_5fdd8cd342ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5fdd8cd342ff_2 p c fact other
example : check_5fdd8cd342ff_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_5fdd8cd342ff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5fdd8cd342ff_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第四条　用人单位加强对女职工的劳动保护，应当履行下列职责：
（一）明确负责女职工劳动保护工作的机构或者人员；
（二）依法建立健全和落实女职工劳动保护制度；
（三）为女职工提供符合国家规定的工作环境、劳动条件和保护措施、保护用品；
（四）对女职工进行劳动安全、职业卫生和心理健康等教育培训；
（五）保护女职工在劳动场所中的安全；
（六）法律、法规规定的其他职责。
分项义务 · 「用人单位加强对女职工的劳动保护，应当履行下列职责：」
-/
def check_5fdd8cd342ff_4 := review .obligation 6
theorem rule_5fdd8cd342ff_4 (xs : List Item) :
    check_5fdd8cd342ff_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5fdd8cd342ff_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5fdd8cd342ff_4 (List.replicate 6 .yes) = .clear := by decide
example : check_5fdd8cd342ff_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_5fdd8cd342ff_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第十条　用人单位给予孕期女职工保护，应当遵守下列规定：
（一）不得安排从事国家规定的孕期禁忌的劳动；
（二）不适应原劳动岗位的女职工，经本人申请，应当减轻其劳动量或者安排其他适合的岗位；
（三）怀孕不满三个月和怀孕七个月以上的，经本人告知并出具医疗机构诊断，不得延长劳动时间或者安排夜班劳动，并且每日给予一小时工间休息并计入劳动时间；有劳动定额的，适当减少劳动量；
（四）有流产先兆或者习惯性流产史的，根据医疗机构的诊断，应当安排保胎休息或者暂时调离不适应的岗位；
（五）在劳动时间内进行必要的产前检查的，所需检查时间计入劳动时间。
分项义务 · 「用人单位给予孕期女职工保护，应当遵守下列规定：」
-/
def check_5fdd8cd342ff_10 := review .obligation 5
theorem rule_5fdd8cd342ff_10 (xs : List Item) :
    check_5fdd8cd342ff_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5fdd8cd342ff_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5fdd8cd342ff_10 (List.replicate 5 .yes) = .clear := by decide
example : check_5fdd8cd342ff_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_5fdd8cd342ff_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文
第二条　在本省行政区域内开发、利用、节约、保护、管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护、管理水资源，适用本条例。」
-/
def domain_abb45b412ec9_2 : Domain := ⟨"黑龙江省", "", "开发、利用、节约、保护、管理水资源", false⟩
def check_abb45b412ec9_2 := route domain_abb45b412ec9_2
theorem rule_abb45b412ec9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abb45b412ec9_2 p c fact other = .included ↔ territory domain_abb45b412ec9_2 p c ∧
    fact domain_abb45b412ec9_2.subject = .yes ∧ (domain_abb45b412ec9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abb45b412ec9_2 p c fact other
example : check_abb45b412ec9_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_abb45b412ec9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abb45b412ec9_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文
第二条　在本省行政区域内从事种质资源保护、品种选育、种子生产经营和管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事种质资源保护、品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_9c206fe880b5_2 : Domain := ⟨"黑龙江省", "", "从事种质资源保护、品种选育、种子生产经营和管理等活动", false⟩
def check_9c206fe880b5_2 := route domain_9c206fe880b5_2
theorem rule_9c206fe880b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c206fe880b5_2 p c fact other = .included ↔ territory domain_9c206fe880b5_2 p c ∧
    fact domain_9c206fe880b5_2.subject = .yes ∧ (domain_9c206fe880b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c206fe880b5_2 p c fact other
example : check_9c206fe880b5_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_9c206fe880b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c206fe880b5_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文
第三条　本条例适用于本省行政区域内从事实验动物生产、使用以及监督管理等活动的单位和个人。
地域和事项 · 「本条例适用于本省行政区域内从事实验动物生产、使用以及监督管理等活动的单位和个人。」
-/
def domain_ba49bb382bdf_3 : Domain := ⟨"黑龙江省", "", "从事实验动物生产、使用以及监督管理等活动的单位和个人", false⟩
def check_ba49bb382bdf_3 := route domain_ba49bb382bdf_3
theorem rule_ba49bb382bdf_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba49bb382bdf_3 p c fact other = .included ↔ territory domain_ba49bb382bdf_3 p c ∧
    fact domain_ba49bb382bdf_3.subject = .yes ∧ (domain_ba49bb382bdf_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba49bb382bdf_3 p c fact other
example : check_ba49bb382bdf_3 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ba49bb382bdf_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba49bb382bdf_3 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文
第五条　工会应当依法维护职工合法权益，竭诚服务职工群众，履行下列职责：
（一）推动健全劳动关系协商协调机制，维护职工劳动权益，构建和谐劳动关系；
（二）组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督；
（三）建立联系广泛、服务职工的工会工作体系，密切联系职工，听取和反映职工的意见、要求，关心职工的生活，帮助职工解决困难，全心全意为职工服务；
（四）法律、法规规定的其他职责。
分项义务 · 「工会应当依法维护职工合法权益，竭诚服务职工群众，履行下列职责：」
-/
def check_d15cef4cd80c_5 := review .obligation 4
theorem rule_d15cef4cd80c_5 (xs : List Item) :
    check_d15cef4cd80c_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d15cef4cd80c_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d15cef4cd80c_5 (List.replicate 4 .yes) = .clear := by decide
example : check_d15cef4cd80c_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_d15cef4cd80c_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第二条　在本省行政区域内从事房屋建筑工程和市政基础设施工程（以下统称工程）的相关建筑市场活动及其监督管理，适用本条例。
本条例所称房屋建筑工程，是指各类房屋建筑及其附属设施和与其配套的线路、管道、设备安装工程以及建筑装修装饰工程。
本条例所称市政基础设施工程，是指城市道路、公共交通、供水、排水、燃气、热力、园林、环卫、污水处理、垃圾处理、防洪、地下公共设施及其附属设施的土建、管道、设备安装工程。
地域和事项 · 「在本省行政区域内从事房屋建筑工程和市政基础设施工程（以下统称工程）的相关建筑市场活动及其监督管理，适用本条例。」
-/
def domain_ad3088d52116_2 : Domain := ⟨"黑龙江省", "", "从事房屋建筑工程和市政基础设施工程（以下统称工程）的相关建筑市场活动及其监督管理", false⟩
def check_ad3088d52116_2 := route domain_ad3088d52116_2
theorem rule_ad3088d52116_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ad3088d52116_2 p c fact other = .included ↔ territory domain_ad3088d52116_2 p c ∧
    fact domain_ad3088d52116_2.subject = .yes ∧ (domain_ad3088d52116_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ad3088d52116_2 p c fact other
example : check_ad3088d52116_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_ad3088d52116_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ad3088d52116_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文
第十九条　依法必须进行招标的项目应当具备下列条件：
（一）招标人依法成立；
（二）已经依法履行相应项目审批、核准或者备案手续；
（三）有相应资金或者资金来源已经落实，并应当在招标文件中如实载明；
（四）法律、行政法规规定的其他条件。
施工招标还应当有满足招标需要的设计文件以及其他技术资料。
分项义务 · 「依法必须进行招标的项目应当具备下列条件：」
-/
def check_ad3088d52116_19 := review .obligation 4
theorem rule_ad3088d52116_19 (xs : List Item) :
    check_ad3088d52116_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ad3088d52116_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ad3088d52116_19 (List.replicate 4 .yes) = .clear := by decide
example : check_ad3088d52116_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_ad3088d52116_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第二十五条　   勘察、设计单位应当对勘察、设计的科学性和正确性负责。勘察、设计文件应当符合下列要求：
（一）法律、法规、规章的规定；
（二）建设项目勘察、设计发包书的要求和勘察、设计合同的约定；
（三）勘察、设计标准和规范、规程的要求；
（四）经济合理，计算准确，表述清楚，图纸清晰；
（五）有关勘察、设计责任人员签字齐全；
（六）按照规定加盖印章。
分项义务 · 「勘察、设计文件应当符合下列要求：」
-/
def check_c2c080fa5a85_25 := review .obligation 6
theorem rule_c2c080fa5a85_25 (xs : List Item) :
    check_c2c080fa5a85_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c2c080fa5a85_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c2c080fa5a85_25 (List.replicate 6 .yes) = .clear := by decide
example : check_c2c080fa5a85_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_c2c080fa5a85_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文
第十六条　建设工程施工所使用的建筑材料、建筑构配件和设备应当符合下列要求：
（一）国家和省有关标准、设计要求和合同约定；
（二）有产品出厂质量证明文件和具有相应资质的检测单位出具的检测合格报告；
（三）有国家实行生产许可证管理产品的生产许可证；
（四）国家和省规定的其他有关产品质量要求。
建筑材料和建筑装修材料还应当符合国家规定的环境保护标准。
分项义务 · 「建设工程施工所使用的建筑材料、建筑构配件和设备应当符合下列要求：」
-/
def check_751d72f078e2_16 := review .obligation 4
theorem rule_751d72f078e2_16 (xs : List Item) :
    check_751d72f078e2_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_751d72f078e2_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_751d72f078e2_16 (List.replicate 4 .yes) = .clear := by decide
example : check_751d72f078e2_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_751d72f078e2_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文
第二条　本省行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。
本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
地域和事项 · 「本省行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。」
-/
def domain_73d48fc7b4ed_2 : Domain := ⟨"黑龙江省", "", "开展志愿服务以及与志愿服务有关的活动", false⟩
def check_73d48fc7b4ed_2 := route domain_73d48fc7b4ed_2
theorem rule_73d48fc7b4ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73d48fc7b4ed_2 p c fact other = .included ↔ territory domain_73d48fc7b4ed_2 p c ∧
    fact domain_73d48fc7b4ed_2.subject = .yes ∧ (domain_73d48fc7b4ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73d48fc7b4ed_2 p c fact other
example : check_73d48fc7b4ed_2 "黑龙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_73d48fc7b4ed_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73d48fc7b4ed_2 "黑龙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文
第十五条　志愿者应当履行下列义务：
（一）按照约定提供志愿服务，因故不能按照约定提供志愿服务的，应当及时告知志愿服务组织或者志愿服务对象；
（二）参与志愿服务组织安排的志愿服务活动的，服从志愿服务组织管理，接受必要的培训；
（三）保守志愿服务中知悉的国家秘密、商业秘密；
（四）维护志愿者、志愿服务组织的形象和声誉；
（五）尊重志愿服务对象的人格尊严，不得侵害志愿服务对象的个人隐私；
（六）不得向志愿服务对象收取或者变相收取报酬，不得以志愿服务名义进行营利性活动；
（七）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_73d48fc7b4ed_15 := review .obligation 7
theorem rule_73d48fc7b4ed_15 (xs : List Item) :
    check_73d48fc7b4ed_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_73d48fc7b4ed_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_73d48fc7b4ed_15 (List.replicate 7 .yes) = .clear := by decide
example : check_73d48fc7b4ed_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_73d48fc7b4ed_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文
第二十条　志愿服务组织应当按照章程开展志愿服务活动，建立健全志愿服务工作制度，公开其名称、住所、章程、服务范围、联系方式和活动开展情况，并履行下列职责：
（一）负责志愿者招募、注册、培训、评价、激励和管理等工作；
（二）为志愿者提供志愿服务必要的物质条件和安全保障，维护志愿者的合法权益；
（三）建立志愿服务档案，如实记录志愿服务信息，无偿出具志愿服务记录证明；
（四）依法筹集、使用和管理志愿服务资金、物资，定期公布财务状况；
（五）组织开展志愿服务宣传、交流与合作；
（六）法律、法规规定的其他职责。
分项义务 · 「志愿服务组织应当按照章程开展志愿服务活动，建立健全志愿服务工作制度，公开其名称、住所、章程、服务范围、联系方式和活动开展情况，并履行下列职责：」
-/
def check_73d48fc7b4ed_20 := review .obligation 6
theorem rule_73d48fc7b4ed_20 (xs : List Item) :
    check_73d48fc7b4ed_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_73d48fc7b4ed_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_73d48fc7b4ed_20 (List.replicate 6 .yes) = .clear := by decide
example : check_73d48fc7b4ed_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_73d48fc7b4ed_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文
第十一条　执收单位应当履行下列职责：
（一）按照规定的政府非税收入项目名称和征收对象、标准、范围、期限和方式，征收、上缴政府非税收入；
（二）记录、汇总、核对政府非税收入征收、上缴情况，并按照本级人民政府财政部门规定报送；
（三）向社会公布本单位及其主管部门以及本级人民政府财政、价格主管部门和审计机关的投诉、举报电话和电子邮箱；
（四）执行政府非税收入管理的其他有关规定。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_c6a58f4084db_11 := review .obligation 4
theorem rule_c6a58f4084db_11 (xs : List Item) :
    check_c6a58f4084db_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c6a58f4084db_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c6a58f4084db_11 (List.replicate 4 .yes) = .clear := by decide
example : check_c6a58f4084db_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_c6a58f4084db_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文
第十七条　政府非税收入有下列情形之一的，应当办理退付：
（一）违法征收的；
（二）误缴、误收的；
（三）按照规定预收的政府非税收入在结算后应当退付的；
（四）因征收依据调整应当退付的；
（五）其他应当退付的情形。
省人民政府财政部门应当制定政府非税收入退付的具体管理办法，明确退付时限和流程。
列举情形之一 · 「政府非税收入有下列情形之一的，应当办理退付：」
-/
def check_c6a58f4084db_17 := review .alternative 5
theorem rule_c6a58f4084db_17 (xs : List Item) :
    check_c6a58f4084db_17 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_c6a58f4084db_17 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_c6a58f4084db_17 (List.replicate 5 .no) = .clear := by decide
example : check_c6a58f4084db_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_c6a58f4084db_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第十条　督学接受本级教育督导机构的管理和考核，履行下列职责：
（一）受本级教育督导机构指派实施教育督导；
（二）参加本级教育督导机构组织的学校教育评估监测；
（三）完成本级教育督导机构指派的其他工作。
督学实施教育督导，应当客观反映情况、公正作出评价，不得隐瞒或者虚构事实，并自觉接受社会监督。
分项义务 · 「督学接受本级教育督导机构的管理和考核，履行下列职责：」
-/
def check_48947e66ee34_10 := review .obligation 3
theorem rule_48947e66ee34_10 (xs : List Item) :
    check_48947e66ee34_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48947e66ee34_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48947e66ee34_10 (List.replicate 3 .yes) = .clear := by decide
example : check_48947e66ee34_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_48947e66ee34_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第四十一条　被督导的学校及其相关责任人有下列情形之一的，应当进行问责：
（一）贯彻落实党和国家教育方针、政策和决策部署不力，履行教育职责评价、评估监测不合格的；
（二）违反教育法律、法规、规章规定，在招生入学、人才培养、科学研究、课程开设和教材使用等工作中存在办学行为不规范或者出现严重违规的；
（三）违法违规办学，侵害师生合法权益，出现教师师德严重失范、学生欺凌等危害学生身心健康情况或者重大负面舆情的；
（四）教育群体性事件多发高发、应对不力、处置失当，群众反映强烈的；
（五）落实安全主体责任、卫生防疫主体责任、食品安全校长负责制不力，安全风险防控体系建设不达标，导致发生重大安全事故、严重食品安全事件或者重大涉校事件的；
（六）对教育督导发现问题整改不力或者整改后出现严重反弹的；
（七）阻挠、干扰或者不配合教育督导工作，提供虚假信息，威胁恐吓、打击报复教育督导人员的；
（八）法律、行政法规以及党和国家有关规定明确的其他情形。
在职中小学教师有偿补课、收受礼金的，视情节轻重，予以诫勉谈话、通报批评、转岗解聘，直至撤销教师资格。
列举情形之一 · 「被督导的学校及其相关责任人有下列情形之一的，应当进行问责：」
-/
def check_48947e66ee34_41 := review .alternative 8
theorem rule_48947e66ee34_41 (xs : List Item) :
    check_48947e66ee34_41 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_48947e66ee34_41 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_48947e66ee34_41 (List.replicate 8 .no) = .clear := by decide
example : check_48947e66ee34_41 (List.replicate 8 .unknown) = .pending := by decide
example : check_48947e66ee34_41 (List.replicate 7 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
