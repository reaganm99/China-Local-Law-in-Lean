import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文
第十二条　热线主管部门应当会同有关部门，依照法律、法规、规章以及单位职责和权责清单、乡镇（街道）履职事项清单等，健全、细化诉求事项派单目录并动态更新。对新兴行业、领域的监督管理职责不明确的，由热线主管部门提请本级人民政府按照业务相近的原则确定。
热线工作机构对职责明确、管辖清晰的诉求事项，按照派单目录直接派单至承办单位；承办单位对派单有异议的，应当自收到服务表单之日起两个工作日内向热线工作机构提出并说明理由和依据。热线工作机构应当在一个工作日内进行审核，并将审核意见告知承办单位。省热线主管部门应当指导建立派单异议审核机制。
热线工作机构对职责不清、难以确定承办单位的，或者需要多个承办单位协同办理的疑难复杂诉求事项，提请热线主管部门与相关单位协商确定，必要时由热线主管部门商请机构编制、司法行政等部门进行职责界定。
热线工作机构派单时，应当由职能部门办理的诉求事项不得派单至乡镇（街道）和村（社区）办理；应当由乡镇（街道）和村（社区）协助办理的事项，不得交由其作为主要承办单位办理。
工作日数余量 · 「自收到服务表单之日起两个工作日内」
-/
def check_aa13687ab1fb_12 := remaining .workday 2
theorem rule_aa13687ab1fb_12 (used : Nat) :
    (∃ r : Int, check_aa13687ab1fb_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_aa13687ab1fb_12 .workday 1, check_aa13687ab1fb_12 .workday 2, check_aa13687ab1fb_12 .workday 3, check_aa13687ab1fb_12 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文
第三十六条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_aa13687ab1fb_36 := reached 20260601
theorem rule_aa13687ab1fb_36 (d : Nat) (h : check_aa13687ab1fb_36 d) (later : Nat) (le : d ≤ later) :
    check_aa13687ab1fb_36 later := reached_later h le
example : ¬ check_aa13687ab1fb_36 20260531 ∧ check_aa13687ab1fb_36 20260601 := by
  unfold check_aa13687ab1fb_36 reached
  decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第十五条　不动产登记应当由当事人双方共同申请。有下列情形之一，可以由当事人单方申请： 
（一）尚未登记的不动产申请首次登记的； 
（二）预售人和预购人订立商品房买卖合同后，预售人未按照约定与预购人申请预告登记的； 
（三）继承、受遗赠取得不动产权利的； 
（四）人民法院、仲裁委员会生效的法律文书或者人民政府生效的决定等设立、变更、转让、消灭不动产权利的； 
（五）权利人姓名、名称或者自然状况发生变化，申请变更登记的； 
（六）不动产灭失、不动产权利消灭或者权利人放弃不动产权利，权利人申请注销登记的； 
（七）申请更正登记或者异议登记的； 
（八）转让不动产的单位已注销或者转让不动产的自然人死亡，并且无权利义务承继人，受让方申请登记的； 
（九）法律、行政法规规定的其他情形。 
任一情形 · 「有下列情形之一，可以由当事人单方申请：」
-/
def check_4b6702646b86_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_4b6702646b86_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_4b6702646b86_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_4b6702646b86_15, and_assoc]
example : (check_4b6702646b86_15 false false false false false false false false false, check_4b6702646b86_15 false false false false false false false false true, check_4b6702646b86_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第十六条　不动产登记有下列情形之一的，申请人可以一并申请登记： 
（一）预购商品房预告登记与预购商品房抵押预告登记； 
（二）预购商品房预告登记转房屋所有权登记与预购商品房抵押预告登记转抵押权登记； 
（三）不动产转移登记与抵押权登记； 
（四）因不动产变更登记导致抵押权变更的，不动产变更登记与抵押权变更登记； 
（五）因不动产变更、转移登记致使地役权变更、转移的，不动产变更登记、转移登记与地役权变更、转移登记； 
（六）不动产坐落位置等自然状况发生变化的，可以与第一项至第五项情形发生后申请办理的登记一并办理； 
（七）继承人将自己的不动产份额转让给其他继承人，涉及的继承转移登记与其他转移登记。 
任一情形 · 「不动产登记有下列情形之一的，申请人可以一并申请登记：」
-/
def check_4b6702646b86_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4b6702646b86_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4b6702646b86_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4b6702646b86_16, and_assoc]
example : (check_4b6702646b86_16 false false false false false false false, check_4b6702646b86_16 false false false false false false true, check_4b6702646b86_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第二十九条　不动产登记机构应当自受理登记申请之日起五个工作日内办结不动产登记手续，其中查封登记、异议登记即时办结。 
政府组织开展的农村不动产登记和非公证的继承、受遗赠等复杂的不动产登记以及大宗批量不动产登记三十个工作日内办结。 
公告时间不计入本条规定时限。 
工作日数余量 · 「自受理登记申请之日起五个工作日内」
-/
def check_4b6702646b86_29 := remaining .workday 5
theorem rule_4b6702646b86_29 (used : Nat) :
    (∃ r : Int, check_4b6702646b86_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4b6702646b86_29 .workday 4, check_4b6702646b86_29 .workday 5, check_4b6702646b86_29 .workday 6, check_4b6702646b86_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第八十九条　不动产登记机构受理异议登记申请的，应当将异议事项记载于不动产登记簿，并向申请人出具异议登记证明。 
异议登记申请人应当在异议登记之日起十五日内，提交人民法院受理通知书、仲裁委员会受理通知书等提起诉讼、申请仲裁的材料；逾期不提交的，异议登记失效。异议登记失效后，申请人就同一事项以同一理由再次申请异议登记的，不动产登记机构不予受理。 
日数余量 · 「十五日内」
-/
def check_4b6702646b86_89 := remaining .day 15
theorem rule_4b6702646b86_89 (used : Nat) :
    (∃ r : Int, check_4b6702646b86_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b6702646b86_89 .day 14, check_4b6702646b86_89 .day 15, check_4b6702646b86_89 .day 16, check_4b6702646b86_89 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第一百零二条　符合查询条件，查询人需要出具不动产登记资料查询结果证明或者复制不动产登记资料的，不动产登记机构应当当场提供。因情况特殊不能当场提供查询的，应当在五个工作日内向查询人提供。 
查询人提交的查询目的、查询事项、申请材料或者申请查询的主体等不符合国家有关规定的，不动产登记机构不予查询，并出具不予查询告知书。 
工作日数余量 · 「五个工作日内」
-/
def check_4b6702646b86_102 := remaining .workday 5
theorem rule_4b6702646b86_102 (used : Nat) :
    (∃ r : Int, check_4b6702646b86_102 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4b6702646b86_102 .workday 4, check_4b6702646b86_102 .workday 5, check_4b6702646b86_102 .workday 6, check_4b6702646b86_102 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第一百零七条　房地产开发企业违反本条例第三十九条规定，未按期申请房屋所有权不动产首次登记的，由不动产登记机构责令限期办理；逾期不办理的，处十万元以上五十万元以下罚款。 
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_4b6702646b86_107 := inBand 10000000 50000000
theorem rule_4b6702646b86_107 (fen : Nat) :
    check_4b6702646b86_107 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4b6702646b86_107 9999999, check_4b6702646b86_107 10000000, check_4b6702646b86_107 50000000, check_4b6702646b86_107 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文
第十七条　从事继续教育培训活动的，应当符合下列条件：
（一）有相适应的组织机构和管理制度；
（二）有与培训任务相适应的教师和管理人员；
（三）有与进行培训相适应的场所、设施、设备；
（四）有与其培训活动相适应的经费；
（五）法律、行政法规规定的其他条件。
全部条件 · 「从事继续教育培训活动的，应当符合下列条件：」
-/
def check_f57fb986f099_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_f57fb986f099_17 (x1 x2 x3 x4 x5 : Bool) :
    check_f57fb986f099_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_f57fb986f099_17, and_assoc]
example : (check_f57fb986f099_17 true true true true true, check_f57fb986f099_17 true true true true false, check_f57fb986f099_17 false true true true true) =
    (true, false, false) := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文
第二十二条　有下列情形之一的，国有专利资产占有单位应当按照有关规定进行专利资产评估：
（一）以专利资产作价出资成立有限责任公司或者股份有限公司的；
（二）许可外国公司、企业、其他经济组织或者个人使用专利权，市场没有参照价格的；
（三）改制、上市、合并、分立、清算、投资、转让、置换、拍卖、偿还债务涉及专利资产的；
（四）其他需要进行专利资产评估的。
任一情形 · 「有下列情形之一的，国有专利资产占有单位应当按照有关规定进行专利资产评估：」
-/
def check_7a93a91a588b_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7a93a91a588b_22 (x1 x2 x3 x4 : Bool) :
    check_7a93a91a588b_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7a93a91a588b_22, and_assoc]
example : (check_7a93a91a588b_22 false false false false, check_7a93a91a588b_22 false false false true, check_7a93a91a588b_22 true false false false) =
    (false, true, true) := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文
第三十一条　专利行政管理部门受理的侵犯专利权纠纷案件，被请求人在答辩期间内请求宣告该项专利权无效并请求中止处理的，专利行政管理部门应当中止处理，但有下列情形之一的，可以不中止处理：
（一）被请求人请求宣告无效的专利权是发明专利权的，或者是经专利复审委员会审查维持有效或者部分有效的实用新型或者外观设计专利权的；
（二）专利权评价报告认为实用新型、外观设计专利权符合法律、行政法规规定的授予专利权的条件的；
（三）被请求人提供的证据足以证明其使用的技术或者设计属于现有技术或者设计的；
（四）被请求人请求宣告专利权无效所依据的证据或者理由明显不充分的；
（五）被控侵犯专利权的技术或者设计明显不属于该专利权的保护范围的；
（六）国家规定的其他情形。
任一情形 · 「专利行政管理部门受理的侵犯专利权纠纷案件，被请求人在答辩期间内请求宣告该项专利权无效并请求中止处理的，专利行政管理部门应当中止处理，但有下列情形之一的，可以不中止处理：」
-/
def check_7a93a91a588b_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7a93a91a588b_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7a93a91a588b_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7a93a91a588b_31, and_assoc]
example : (check_7a93a91a588b_31 false false false false false false, check_7a93a91a588b_31 false false false false false true, check_7a93a91a588b_31 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文
第六十八条　对有下列行为之一的组织和个人，按照国家和省有关规定给予表彰、奖励：
（一）贯彻执行中医药法律、法规、规章和方针、政策，对促进中医药事业发展有重大贡献的；
（二）在中医药医疗、教育、科研和管理方面取得突出成绩的；
（三）捐献具有独特疗效的民间中医药诊疗方法和有价值的中医药文献、文物、秘方、验方的；
（四）知名中医药专家带徒授业，取得突出成绩的；
（五）资助中医药事业发展，贡献突出的；
（六）在发展中医药事业方面作出其他突出贡献的。
任一情形 · 「对有下列行为之一的组织和个人，按照国家和省有关规定给予表彰、奖励：」
-/
def check_ce5961234a58_68 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ce5961234a58_68 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ce5961234a58_68 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ce5961234a58_68, and_assoc]
example : (check_ce5961234a58_68 false false false false false false, check_ce5961234a58_68 false false false false false true, check_ce5961234a58_68 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文
第二十二条　发生学生伤害事故，学校应当及时组织调查处理，并通知保险公司参与；学校无法调查处理的，由教育行政部门组织调查处理。发生重大学生伤害事故，由学校所在地人民政府组织教育、公安、卫生健康、应急等部门组成联合调查组进行事故调查，并在事故发生之日起三十日内提出事故调查处理意见。法律、法规另有规定的，从其规定。
受伤害学生的父母或者其他监护人可以参加学生伤害事故的调查处理，有权了解学生伤害事故及相关调查处理情况，学校及有关部门应当如实告知。
日数余量 · 「三十日内」
-/
def check_14effadbe613_22 := remaining .day 30
theorem rule_14effadbe613_22 (used : Nat) :
    (∃ r : Int, check_14effadbe613_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_14effadbe613_22 .day 29, check_14effadbe613_22 .day 30, check_14effadbe613_22 .day 31, check_14effadbe613_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文
第二十四条　教育行政等部门收到调解申请后，应当指派专人负责，调解时可以邀请其他学生家长、法律专家、社区服务工作人员等社会有关方面人员参加，听取他们的建议、意见。
教育行政等部门应当自接到调解申请之日起六十日内结束调解。当事人达成一致意见的，应当签订调解协议书；调解不成，或者当事人提起诉讼，人民法院已经受理的，应当终止调解。调解结束或者终止，教育行政等部门应当书面通知当事人。
经调解达成的协议，当事人不履行或者反悔的，可以依法提起诉讼。
日数余量 · 「自接到调解申请之日起六十日内」
-/
def check_14effadbe613_24 := remaining .day 60
theorem rule_14effadbe613_24 (used : Nat) :
    (∃ r : Int, check_14effadbe613_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_14effadbe613_24 .day 59, check_14effadbe613_24 .day 60, check_14effadbe613_24 .day 61, check_14effadbe613_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文
第十六条　风景区内禁止下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）在文物、景物或者设施上涂写、刻划；
（三）盗伐、攀折、刻划林木；
（四）捕杀野生动物；
（五）焚烧树叶、荒草、垃圾；
（六）在禁火区内吸烟、动用明火；
（七）乱扔垃圾；
（八）损毁公用设施；
（九）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（十）法律、法规禁止的其他行为。
禁止行为 · 「风景区内禁止下列行为：」
-/
def check_e5b45b057b67_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e5b45b057b67_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e5b45b057b67_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e5b45b057b67_16, and_assoc]
example : (check_e5b45b057b67_16 false false false false false false false false false false, check_e5b45b057b67_16 false false false false false false false false false true, check_e5b45b057b67_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文
第三十五条　本条例自2007年3月1日起施行。
施行日 · 「本条例自2007年3月1日起施行。」
-/
def check_e5b45b057b67_35 := reached 20070301
theorem rule_e5b45b057b67_35 (d : Nat) (h : check_e5b45b057b67_35 d) (later : Nat) (le : d ≤ later) :
    check_e5b45b057b67_35 later := reached_later h le
example : ¬ check_e5b45b057b67_35 20070228 ∧ check_e5b45b057b67_35 20070301 := by
  unfold check_e5b45b057b67_35 reached
  decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第三十八条　公路、水运建设工程竣工验收前，交通建设工程监督机构应当按照有关规定对工程质量进行复测，出具项目工程质量鉴定报告和工程质量监督管理工作报告。
因非工程质量原因导致无法组织竣工验收的，建设单位应当在缺陷责任期满后九十日内申请，交通运输主管部门应当自收到申请之日起九十日内组织工程质量专项验收。工程质量专项验收合格或者建设单位逾期不申请工程质量专项验收的，建设单位应当在规定的期限内退还质量保证金。
日数余量 · 「自收到申请之日起九十日内」
-/
def check_9b3bd28c1598_38 := remaining .day 90
theorem rule_9b3bd28c1598_38 (used : Nat) :
    (∃ r : Int, check_9b3bd28c1598_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_9b3bd28c1598_38 .day 89, check_9b3bd28c1598_38 .day 90, check_9b3bd28c1598_38 .day 91, check_9b3bd28c1598_38 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第三十九条　建设单位对交通建设工程监督机构根据职责作出的核验意见、鉴定报告有异议的，可以在收到核验意见、鉴定报告之日起三十日内向交通建设工程监督机构申请复核。
交通建设工程监督机构应当自受理复核申请之日起三十日内作出复核决定；发现核验意见、鉴定报告不适当的，应当予以变更或者撤销。
日数余量 · 「自受理复核申请之日起三十日内」
-/
def check_9b3bd28c1598_39 := remaining .day 30
theorem rule_9b3bd28c1598_39 (used : Nat) :
    (∃ r : Int, check_9b3bd28c1598_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9b3bd28c1598_39 .day 29, check_9b3bd28c1598_39 .day 30, check_9b3bd28c1598_39 .day 31, check_9b3bd28c1598_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第四十四条　违反本条例第十一条规定，建设单位未按照国家和省有关规定对设计单位出具的安全风险评估报告进行评审或者未对施工单位的安全生产条件进行审查的，由交通运输主管部门责令限期改正，可以给予警告；逾期不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_9b3bd28c1598_44 := inBand 5000000 20000000
theorem rule_9b3bd28c1598_44 (fen : Nat) :
    check_9b3bd28c1598_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9b3bd28c1598_44 4999999, check_9b3bd28c1598_44 5000000, check_9b3bd28c1598_44 20000000, check_9b3bd28c1598_44 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第四十五条　违反本条例第十二条第一款规定，针对不良地质、特殊性岩土、有毒有害物质等不良环境或者其他可能引发工程质量和生产安全事故的情形，勘察单位未在勘察文件中加以说明并提出防治建议的，由交通运输主管部门责令限期改正，可以给予警告；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_9b3bd28c1598_45 := inBand 10000000 30000000
theorem rule_9b3bd28c1598_45 (fen : Nat) :
    check_9b3bd28c1598_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9b3bd28c1598_45 9999999, check_9b3bd28c1598_45 10000000, check_9b3bd28c1598_45 30000000, check_9b3bd28c1598_45 30000001) =
    (false, true, true, false) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第四十六条　违反本条例第十四条第三款规定，施工单位未实行项目负责人带班生产制度的，由交通运输主管部门责令限期改正，可以给予警告；逾期不改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_9b3bd28c1598_46 := inBand 2000000 10000000
theorem rule_9b3bd28c1598_46 (fen : Nat) :
    check_9b3bd28c1598_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9b3bd28c1598_46 1999999, check_9b3bd28c1598_46 2000000, check_9b3bd28c1598_46 10000000, check_9b3bd28c1598_46 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第四十七条　违反本条例第十九条规定，监理单位有下列情形之一的，由交通运输主管部门责令限期改正，可以给予警告；逾期不改正的，处二万元以上十万元以下的罚款：
（一）未对专项施工方案执行情况进行检查；
（二）未对质量和安全生产保障措施落实情况进行检查；
（三）未对危险性较大的分部分项工程编制专项监理细则并组织实施；
（四）未按照监理规范实施旁站监理。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_9b3bd28c1598_47 := inBand 2000000 10000000
theorem rule_9b3bd28c1598_47 (fen : Nat) :
    check_9b3bd28c1598_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9b3bd28c1598_47 1999999, check_9b3bd28c1598_47 2000000, check_9b3bd28c1598_47 10000000, check_9b3bd28c1598_47 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第四十八条　违反本条例第二十条第三款规定，试验检测机构在项目的同一合同标段中同时接受建设和施工或者施工和监理单位的试验检测委托的，由交通运输主管部门责令限期改正，可以给予警告；逾期不改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_9b3bd28c1598_48 := inBand 2000000 10000000
theorem rule_9b3bd28c1598_48 (fen : Nat) :
    check_9b3bd28c1598_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9b3bd28c1598_48 1999999, check_9b3bd28c1598_48 2000000, check_9b3bd28c1598_48 10000000, check_9b3bd28c1598_48 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第四十九条　违反本条例第二十六条第一款规定，从业单位篡改、伪造工程资料的，由交通运输主管部门责令限期改正，给予警告；逾期不改正的，处五万元以上二十万元以下的罚款，并由原发证机关降低其资质等级或者吊销其资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_9b3bd28c1598_49 := inBand 5000000 20000000
theorem rule_9b3bd28c1598_49 (fen : Nat) :
    check_9b3bd28c1598_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9b3bd28c1598_49 4999999, check_9b3bd28c1598_49 5000000, check_9b3bd28c1598_49 20000000, check_9b3bd28c1598_49 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文
第三十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_ac22b8742974_32 := reached 20250101
theorem rule_ac22b8742974_32 (d : Nat) (h : check_ac22b8742974_32 d) (later : Nat) (le : d ≤ later) :
    check_ac22b8742974_32 later := reached_later h le
example : ¬ check_ac22b8742974_32 20241231 ∧ check_ac22b8742974_32 20250101 := by
  unfold check_ac22b8742974_32 reached
  decide

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文
第五十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_4ca68e2d3199_50 := reached 20250501
theorem rule_4ca68e2d3199_50 (d : Nat) (h : check_4ca68e2d3199_50 d) (later : Nat) (le : d ≤ later) :
    check_4ca68e2d3199_50 later := reached_later h le
example : ¬ check_4ca68e2d3199_50 20250430 ∧ check_4ca68e2d3199_50 20250501 := by
  unfold check_4ca68e2d3199_50 reached
  decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文
第十二条　代表向省人民代表大会及其常务委员会提出的建议、批评和意见，由省人民代表大会常务委员会代表工作机构交由有关机关、组织办理；属于省人民政府及其有关部门办理的，由省人民代表大会常务委员会代表工作机构统一交省人民政府办公厅，再由省人民政府办公厅按照部门职责分工，落实具体承办单位并协调相关事宜。
代表提出的建议、批评和意见有下列情形之一的，由省人民代表大会常务委员会代表工作机构转作人民来信处理，并告知相关代表：
（一）涉及解决代表本人及其亲属个人问题的；
（二）代转人民群众来信的；
（三）其他不属于代表建议、批评和意见范围的。
任一情形 · 「代表提出的建议、批评和意见有下列情形之一的，由省人民代表大会常务委员会代表工作机构转作人民来信处理，并告知相关代表：」
-/
def check_dc69ed600c13_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dc69ed600c13_12 (x1 x2 x3 : Bool) :
    check_dc69ed600c13_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dc69ed600c13_12, and_assoc]
example : (check_dc69ed600c13_12 false false false, check_dc69ed600c13_12 false false true, check_dc69ed600c13_12 true false false) =
    (false, true, true) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文
第五十八条　常务委员会通过的地方性法规、地方性法规解释、决议、决定、人事任免事项，有关说明、报告、审议审查意见，发布的公告等，应当及时在常务委员会公报、江苏人大网上刊载。其中，通过的决议、决定应当于次日在《新华日报》刊载，制定和修改的地方性法规应当在通过后十日内在《新华日报》刊载。
日数余量 · 「十日内」
-/
def check_4ed353778875_58 := remaining .day 10
theorem rule_4ed353778875_58 (used : Nat) :
    (∃ r : Int, check_4ed353778875_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4ed353778875_58 .day 9, check_4ed353778875_58 .day 10, check_4ed353778875_58 .day 11, check_4ed353778875_58 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文
第十五条　人民调解委员会应当在设立或者变更之日起三十日内，将名称、地址及人民调解员名单，向所在地县（市、区）人民政府司法行政部门备案。
设立、撤销人民调解工作室的，按照前款规定办理。
县（市、区）人民政府司法行政部门应当及时将人民调解委员会以及人员组成和调整情况通报所在地基层人民法院，并向社会公开。
日数余量 · 「三十日内」
-/
def check_1ea037ef26d3_15 := remaining .day 30
theorem rule_1ea037ef26d3_15 (used : Nat) :
    (∃ r : Int, check_1ea037ef26d3_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1ea037ef26d3_15 .day 29, check_1ea037ef26d3_15 .day 30, check_1ea037ef26d3_15 .day 31, check_1ea037ef26d3_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文
第十九条　人民调解员在调解活动中有下列行为之一的，由其所在的人民调解委员会给予批评教育、责令改正，情节严重的，由推选或者聘任单位予以罢免或者解聘：
（一）偏袒一方当事人；
（二）压制、打击、报复、侮辱当事人；
（三）阻止当事人依法通过仲裁、行政、司法等途径维护权利；
（四）泄露当事人个人隐私、商业秘密；
（五）索取、收受当事人财物或者牟取其他不正当利益；
（六）收费或者变相收费；
（七）损害当事人合法权益的其他行为。
任一情形 · 「人民调解员在调解活动中有下列行为之一的，由其所在的人民调解委员会给予批评教育、责令改正，情节严重的，由推选或者聘任单位予以罢免或者解聘：」
-/
def check_1ea037ef26d3_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1ea037ef26d3_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1ea037ef26d3_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1ea037ef26d3_19, and_assoc]
example : (check_1ea037ef26d3_19 false false false false false false false, check_1ea037ef26d3_19 false false false false false false true, check_1ea037ef26d3_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文
第三十二条　人民调解协议书自签订之日起生效，口头调解协议自各方当事人达成协议之日起生效。当事人另有约定的除外。
商请调解、委托调解的纠纷，应当在人民调解协议书生效之日起五个工作日内送商请方、委托方备案。
工作日数余量 · 「五个工作日内」
-/
def check_1ea037ef26d3_32 := remaining .workday 5
theorem rule_1ea037ef26d3_32 (used : Nat) :
    (∃ r : Int, check_1ea037ef26d3_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1ea037ef26d3_32 .workday 4, check_1ea037ef26d3_32 .workday 5, check_1ea037ef26d3_32 .workday 6, check_1ea037ef26d3_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第七条　治安保卫重点单位由县级以上地方人民政府公安机关按照下列范围提出，报本级人民政府确定：
（一）广播电台、电视台、通讯社、重点时政类报社、重点新闻网站等重要新闻单位，广播电视发射传输台；
（二）机场、港口、火车站、汽车渡口、跨江大桥、越江隧道等重要交通设施运营单位，地铁、轻轨、公交、长途客运等公共交通企业；
（三）国防科技工业重要产品的研制、生产、储存单位；
（四）通信运营企业，邮政企业、快递企业，银行、证券、保险等金融单位，大型数据中心运营单位；
（五）大型能源动力设施、水利设施运营单位，水、电、油、气、热力等生产、输送、供应企业；
（六）大型物资储备单位和大型商贸中心；
（七）教育、科研、医疗单位和大型文化、体育场所；
（八）博物馆、档案馆、图书馆、美术馆和重点文物保护单位；
（九）研制、生产、实验、销售、运输、储存易燃易爆物品、危险化学品、放射性物品等危险物品的单位，实验和保藏传染性菌种、毒种的单位；
（十）国家和省重点建设工程单位；
（十一）大型生产性工业企业以及关系国计民生的食品、药品等生产、加工企业；
（十二）关系国计民生、国家安全和公共安全，对国家或者所在地区经济发展、社会稳定和人民生活具有重要影响的其他单位。
县级以上地方人民政府公安机关应当自治安保卫重点单位确定之日起十个工作日内书面告知治安保卫重点单位。
治安保卫重点单位应当自接到通知之日起三十日内，将本单位涉及国家秘密、危险物品、贵重物品、重要设施的部位和出入口、人员密集场所以及其他对单位工作等起关键作用的部位和场所确定为治安保卫重要部位，并报主管公安机关备案。
工作日数余量 · 「自治安保卫重点单位确定之日起十个工作日内」
-/
def check_dfb792b14ae0_7 := remaining .workday 10
theorem rule_dfb792b14ae0_7 (used : Nat) :
    (∃ r : Int, check_dfb792b14ae0_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_dfb792b14ae0_7 .workday 9, check_dfb792b14ae0_7 .workday 10, check_dfb792b14ae0_7 .workday 11, check_dfb792b14ae0_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第二十一条　单位治安保卫人员依法履行职责的行为受法律保护。
单位治安保卫人员应当依法、文明履行职责，不得有下列行为：
（一）非法限制他人人身自由、搜查他人身体或者侮辱、殴打他人；
（二）扣押、没收他人证件、财物；
（三）阻碍依法执行公务；
（四）采用暴力或者以暴力相威胁的手段处置纠纷；
（五）删改或者扩散监控影像资料、报警记录；
（六）泄露在内部治安保卫工作中获知的国家秘密、商业秘密或者个人隐私；
（七）违反法律、法规的其他行为。
禁止行为 · 「单位治安保卫人员应当依法、文明履行职责，不得有下列行为：」
-/
def check_dfb792b14ae0_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_dfb792b14ae0_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_dfb792b14ae0_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_dfb792b14ae0_21, and_assoc]
example : (check_dfb792b14ae0_21 false false false false false false false, check_dfb792b14ae0_21 false false false false false false true, check_dfb792b14ae0_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第三十一条　违反本条例规定，单位有下列情形之一的，由公安机关责令限期整改：
（一）违反第七条规定，未确定治安保卫重要部位并报公安机关备案的；
（二）违反第八条规定，未确定治安保卫重要部位的；
（三）违反第九条规定，未建立和落实内部治安保卫工作责任制的；
（四）违反第十一条规定，未制定和落实内部治安保卫制度的；
（五）违反第十三条规定，治安保卫重点单位制定治安突发事件处置预案未报主管公安机关备案、治安保卫非重点单位未制定治安突发事件处置预案的；
（六）违反第十七条规定，治安保卫重点单位设置、配备、变更治安保卫机构和人员未报主管公安机关备案的；
（七）违反第十八条规定，任用不符合要求的人员担任治安保卫管理人员的；
（八）违反第二十二条规定，未组织治安保卫人员开展培训的。
任一情形 · 「违反本条例规定，单位有下列情形之一的，由公安机关责令限期整改：」
-/
def check_dfb792b14ae0_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_dfb792b14ae0_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_dfb792b14ae0_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_dfb792b14ae0_31, and_assoc]
example : (check_dfb792b14ae0_31 false false false false false false false false, check_dfb792b14ae0_31 false false false false false false false true, check_dfb792b14ae0_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第三十二条　违反本条例规定，单位有下列情形之一的，由公安机关责令限期整改，给予警告：
（一）违反第十二条规定，未对治安保卫重点单位、治安保卫重要部位设置安全防范措施或者设置不符合要求的；
（二）违反第十三条规定，治安保卫重点单位未制定治安突发事件处置预案或者未定期组织演练的；
（三）违反第十五条规定，在紧急情况或者特殊时段，未按规定采取应急处置、安全防范措施的；
（四）违反第十七条规定，未设置、明确治安保卫机构、配备治安保卫人员的。
任一情形 · 「违反本条例规定，单位有下列情形之一的，由公安机关责令限期整改，给予警告：」
-/
def check_dfb792b14ae0_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dfb792b14ae0_32 (x1 x2 x3 x4 : Bool) :
    check_dfb792b14ae0_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dfb792b14ae0_32, and_assoc]
example : (check_dfb792b14ae0_32 false false false false, check_dfb792b14ae0_32 false false false true, check_dfb792b14ae0_32 true false false false) =
    (false, true, true) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第三十三条　单位经公安机关责令限期整改后逾期不整改，严重威胁人身、财产安全或者公共安全的，由公安机关对单位处一万元以上五万元以下罚款，对单位主要负责人和其他直接责任人员处五百元以上三千元以下罚款；造成人身伤害、财产损失的，由公安机关对单位处二万元以上十万元以下罚款，对单位主要负责人和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_dfb792b14ae0_33 := inBand 1000000 5000000
theorem rule_dfb792b14ae0_33 (fen : Nat) :
    check_dfb792b14ae0_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dfb792b14ae0_33 999999, check_dfb792b14ae0_33 1000000, check_dfb792b14ae0_33 5000000, check_dfb792b14ae0_33 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第三十四条　单位违反本条例第二十七条规定，在整改期间因未采取必要的防范措施，造成人身伤害、财产损失的，由公安机关对单位处一万元以上五万元以下罚款，对单位主要负责人和其他直接责任人员处五百元以上三千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_dfb792b14ae0_34 := inBand 1000000 5000000
theorem rule_dfb792b14ae0_34 (fen : Nat) :
    check_dfb792b14ae0_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dfb792b14ae0_34 999999, check_dfb792b14ae0_34 1000000, check_dfb792b14ae0_34 5000000, check_dfb792b14ae0_34 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文
第十三条　县级以上地方人民政府有关部门应当深化商事制度改革，简化企业从设立到具备一般性经营条件所必须办理的环节，压缩办理时间。推进企业开办综合服务平台建设，提供企业登记、公章刻制、涉税业务办理、社保登记、银行开户、住房公积金缴存登记等一站式集成服务。除依法需要实质审查、前置许可或者涉及金融许可外，开办企业应当在三个工作日内办结。
县级以上地方人民政府及其有关部门应当根据国家和省有关规定推进“证照分离”改革，对所有涉企经营许可事项实行分类分级管理，建立清单管理制度。除法律、行政法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件。
按照国家规定推进市场主体住所与经营场所分离登记改革，市场主体可以登记一个或者多个经营场所；对市场主体在住所以外开展经营活动、属于同一县级登记机关管辖的，免于设立分支机构，可以直接申请增加经营场所登记。
县级以上地方人民政府有关部门应当依法及时办理企业变更登记申请，不得对企业变更住所地等设置障碍。除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理。
工作日数余量 · 「三个工作日内」
-/
def check_db1269d466ad_13 := remaining .workday 3
theorem rule_db1269d466ad_13 (used : Nat) :
    (∃ r : Int, check_db1269d466ad_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_db1269d466ad_13 .workday 2, check_db1269d466ad_13 .workday 3, check_db1269d466ad_13 .workday 4, check_db1269d466ad_13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文
第二十六条　违反本条例规定，在传统工艺美术保护、发展以及相关管理活动中有下列行为之一的，由有权机关依法处理：
（一）滥用职权、玩忽职守、徇私舞弊的；
（二）泄露知悉的传统工艺美术国家秘密、商业秘密和其他应当保密的信息的；
（三）借评选工作开展营利性活动，或者收取费用的。
任一情形 · 「违反本条例规定，在传统工艺美术保护、发展以及相关管理活动中有下列行为之一的，由有权机关依法处理：」
-/
def check_3a6dba065945_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3a6dba065945_26 (x1 x2 x3 : Bool) :
    check_3a6dba065945_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3a6dba065945_26, and_assoc]
example : (check_3a6dba065945_26 false false false, check_3a6dba065945_26 false false true, check_3a6dba065945_26 true false false) =
    (false, true, true) := by decide

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文
第三十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1c670f310d5c_39 := reached 20240101
theorem rule_1c670f310d5c_39 (d : Nat) (h : check_1c670f310d5c_39 d) (later : Nat) (le : d ≤ later) :
    check_1c670f310d5c_39 later := reached_later h le
example : ¬ check_1c670f310d5c_39 20231231 ∧ check_1c670f310d5c_39 20240101 := by
  unfold check_1c670f310d5c_39 reached
  decide

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文
第二十一条　法律、法规、规章以及国家有关规定对政务服务事项办理期限有明确规定的，行政机关应当在法定期限内办结。行政机关承诺政务服务事项办理期限少于法定期限的，应当在承诺期限内办结。
在本省行政区域内，除依法需要实质审查、前置许可或者涉及金融许可外，开办企业应当在三个工作日内办结，不动产登记应当在五个工作日内办结，工业建设项目施工许可应当在五十个工作日内办结；工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批，应当在一百个工作日内办结。但是法律、法规规定的办结时限少于上述期限的除外。
工作日数余量 · 「三个工作日内」
-/
def check_7f9882335c0b_21 := remaining .workday 3
theorem rule_7f9882335c0b_21 (used : Nat) :
    (∃ r : Int, check_7f9882335c0b_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_7f9882335c0b_21 .workday 2, check_7f9882335c0b_21 .workday 3, check_7f9882335c0b_21 .workday 4, check_7f9882335c0b_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文
第二十五条　支持企业加大对研究开发和成果转化的投入，建立企业研究开发机构，开展关键核心技术攻关，承接转化国内外科技成果。有下列情形之一的，县级以上地方人民政府可以按照有关规定给予财政资金资助、奖励等政策支持：
（一）承接转化重大创新项目；
（二）承接转化科技成果形成的重点新产品；
（三）与研究开发机构、高等学校等单位合作开展研究开发、成果应用与推广、标准研究与制定等活动；
（四）自建或者与研究开发机构、高等学校等单位合作建立企业研究开发机构；
（五）自建或者与研究开发机构、高等学校等单位合作建立科技型企业孵化机构、概念验证中心、中试验证平台等科技平台载体。
任一情形 · 「有下列情形之一的，县级以上地方人民政府可以按照有关规定给予财政资金资助、奖励等政策支持：」
-/
def check_dffa907e08c8_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dffa907e08c8_25 (x1 x2 x3 x4 x5 : Bool) :
    check_dffa907e08c8_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dffa907e08c8_25, and_assoc]
example : (check_dffa907e08c8_25 false false false false false, check_dffa907e08c8_25 false false false false true, check_dffa907e08c8_25 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文
第六十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_dffa907e08c8_62 := reached 20260101
theorem rule_dffa907e08c8_62 (d : Nat) (h : check_dffa907e08c8_62 d) (later : Nat) (le : d ≤ later) :
    check_dffa907e08c8_62 later := reached_later h le
example : ¬ check_dffa907e08c8_62 20251231 ∧ check_dffa907e08c8_62 20260101 := by
  unfold check_dffa907e08c8_62 reached
  decide

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文
第十五条　本规定自2026年5月1日起施行。
施行日 · 「本规定自2026年5月1日起施行。」
-/
def check_1339a8b75b42_15 := reached 20260501
theorem rule_1339a8b75b42_15 (d : Nat) (h : check_1339a8b75b42_15 d) (later : Nat) (le : d ≤ later) :
    check_1339a8b75b42_15 later := reached_later h le
example : ¬ check_1339a8b75b42_15 20260430 ∧ check_1339a8b75b42_15 20260501 := by
  unfold check_1339a8b75b42_15 reached
  decide

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文
第四十条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_31fb58e69907_40 := reached 20260601
theorem rule_31fb58e69907_40 (d : Nat) (h : check_31fb58e69907_40 d) (later : Nat) (le : d ≤ later) :
    check_31fb58e69907_40 later := reached_later h le
example : ¬ check_31fb58e69907_40 20260531 ∧ check_31fb58e69907_40 20260601 := by
  unfold check_31fb58e69907_40 reached
  decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第二十九条　人民政府信访工作机构以外的政府工作部门收到的信访事项，应当在七个工作日内作如下处理：
（一）属于本级行政机关职责范围的，应当受理并书面告知信访人；
（二）属于下级行政机关职责范围的，应当转送、交办有权处理机关；
（三）其他国家机关转送、交办的信访事项，不属于本机关以及下级机关职责范围的，应当退回并书面说明理由；
（四）信访人提出的信访事项，不属于本机关以及下级机关职责范围的，不予受理并书面说明理由。
工作日数余量 · 「七个工作日内」
-/
def check_b6b5b679d27a_29 := remaining .workday 7
theorem rule_b6b5b679d27a_29 (used : Nat) :
    (∃ r : Int, check_b6b5b679d27a_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b6b5b679d27a_29 .workday 6, check_b6b5b679d27a_29 .workday 7, check_b6b5b679d27a_29 .workday 8, check_b6b5b679d27a_29 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第四十条　负责处理信访事项的国家机关应当自受理之日起六十日内办理完毕；情况复杂的，经本机关负责人批准，可以适当延长办理期限，但是延长期限不得超过三十日，并告知信访人延期理由。法律、法规另有规定的，从其规定。
对交办的申诉、求决类信访事项，负责处理的国家机关应当在指定期限内反馈办理结果，提交办结报告。
日数余量 · 「自受理之日起六十日内」
-/
def check_b6b5b679d27a_40 := remaining .day 60
theorem rule_b6b5b679d27a_40 (used : Nat) :
    (∃ r : Int, check_b6b5b679d27a_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_b6b5b679d27a_40 .day 59, check_b6b5b679d27a_40 .day 60, check_b6b5b679d27a_40 .day 61, check_b6b5b679d27a_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第四十一条　对于下列信访事项，负责处理的国家机关可以进行简易办理，一般应在三个工作日内决定是否受理，十个工作日内作出处理意见，除信访人要求出具纸质受理告知书、处理意见书的，可以当面或者通过网络信访平台、电话、手机短信等快捷方式告知、答复信访人：
（一）事实清楚、责任明确、争议不大、易于解决的；
（二）涉及群众日常生产生活、时效性强、应当即时处理的；
（三）有关国家机关已有明确承诺或者结论的；
（四）其他可以简易办理的。
工作日数余量 · 「三个工作日内」
-/
def check_b6b5b679d27a_41 := remaining .workday 3
theorem rule_b6b5b679d27a_41 (used : Nat) :
    (∃ r : Int, check_b6b5b679d27a_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b6b5b679d27a_41 .workday 2, check_b6b5b679d27a_41 .workday 3, check_b6b5b679d27a_41 .workday 4, check_b6b5b679d27a_41 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第四十二条　行政机关处理申诉、求决类信访事项，实行处理、复查、复核三级程序。
信访人对处理意见不服的，可以自收到书面答复之日起三十日内请求处理机关的上一级行政机关复查。原处理机关应当在上一级机关受理复查请求之日起五个工作日内，向复查机关提交作出处理意见的证据、依据和其他有关材料。复查机关应当自收到复查请求之日起三十日内提出复查意见，并予以书面答复。
信访人对复查意见不服的，可以自收到书面答复之日起三十日内请求复查机关的上一级机关复核。原复查机关应当在上一级机关受理复核请求之日起五个工作日内，向复核机关提交作出复查意见的证据、依据和其他有关材料。复核机关应当自收到复核请求之日起三十日内提出复核意见，并予以书面答复。
日数余量 · 「自收到复查请求之日起三十日内」
-/
def check_b6b5b679d27a_42 := remaining .day 30
theorem rule_b6b5b679d27a_42 (used : Nat) :
    (∃ r : Int, check_b6b5b679d27a_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b6b5b679d27a_42 .day 29, check_b6b5b679d27a_42 .day 30, check_b6b5b679d27a_42 .day 31, check_b6b5b679d27a_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第四十四条　收到复查或者复核请求的行政机关经过审查，原处理意见或者复查意见认定事实清楚、证据确凿、适用依据正确、程序合法、内容适当的，应当予以维持；有下列情形之一，应当予以撤销或者变更：
（一）主要事实不清、证据不足的；
（二）适用法律、法规、规章或者其他有关规定错误的；
（三）违反法定程序的；
（四）超越或者滥用职权的；
（五）其他应当撤销或者变更的。
任一情形 · 「有下列情形之一，应当予以撤销或者变更：」
-/
def check_b6b5b679d27a_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b6b5b679d27a_44 (x1 x2 x3 x4 x5 : Bool) :
    check_b6b5b679d27a_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b6b5b679d27a_44, and_assoc]
example : (check_b6b5b679d27a_44 false false false false false, check_b6b5b679d27a_44 false false false false true, check_b6b5b679d27a_44 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第四十五条　有下列情形之一，国家机关信访工作机构应当及时督办，并提出改进建议：
（一）信访事项的处理不符合有关法律、法规或者政策规定的；
（二）未按照法定程序受理、办理信访事项，无正当理由未按照规定期限办结信访事项，或者未按照规定反馈信访事项办理结果的；
（三）办理信访事项推诿、敷衍、弄虚作假的；
（四）不执行信访处理意见的；
（五）其他需要督办的。
任一情形 · 「有下列情形之一，国家机关信访工作机构应当及时督办，并提出改进建议：」
-/
def check_b6b5b679d27a_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b6b5b679d27a_45 (x1 x2 x3 x4 x5 : Bool) :
    check_b6b5b679d27a_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b6b5b679d27a_45, and_assoc]
example : (check_b6b5b679d27a_45 false false false false false, check_b6b5b679d27a_45 false false false false true, check_b6b5b679d27a_45 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第四十八条　信访事项有下列情形之一，国家机关不再受理，并做好解释、疏导工作：
（一）信访事项经过处理、复查、复核三级程序，信访人对复核意见不服，仍然以同一事实和理由提出信访事项的；
（二）信访事项处理、复查意见书已送达信访人，信访人无正当理由未在规定期限内提出复查、复核申请的；
（三）通过和解、调解依法达成书面协议并已履行完毕的；
（四）法律、法规和国家规定的其他不再受理的情形。
任一情形 · 「信访事项有下列情形之一，国家机关不再受理，并做好解释、疏导工作：」
-/
def check_b6b5b679d27a_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b6b5b679d27a_48 (x1 x2 x3 x4 : Bool) :
    check_b6b5b679d27a_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b6b5b679d27a_48, and_assoc]
example : (check_b6b5b679d27a_48 false false false false, check_b6b5b679d27a_48 false false false true, check_b6b5b679d27a_48 true false false false) =
    (false, true, true) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第五十六条　国家机关信访工作机构对群众反映强烈或者有关国家机关工作中存在的问题，可以向有关国家机关提出改进工作的建议。
收到建议的国家机关应当在三十日内书面反馈情况；未采纳的，应当说明理由。
日数余量 · 「三十日内」
-/
def check_b6b5b679d27a_56 := remaining .day 30
theorem rule_b6b5b679d27a_56 (used : Nat) :
    (∃ r : Int, check_b6b5b679d27a_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b6b5b679d27a_56 .day 29, check_b6b5b679d27a_56 .day 30, check_b6b5b679d27a_56 .day 31, check_b6b5b679d27a_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第五十七条　国家机关信访工作机构应当综合分析研判信访形势，对信访事项中普遍性问题，以及信访人反映的有关地方性法规、规章和政策的问题，及时向有关国家机关报告，并提出完善政策、解决问题的建议。
收到建议的国家机关应当在三十日内书面反馈情况；未采纳的，应当说明理由。
日数余量 · 「三十日内」
-/
def check_b6b5b679d27a_57 := remaining .day 30
theorem rule_b6b5b679d27a_57 (used : Nat) :
    (∃ r : Int, check_b6b5b679d27a_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b6b5b679d27a_57 .day 29, check_b6b5b679d27a_57 .day 30, check_b6b5b679d27a_57 .day 31, check_b6b5b679d27a_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第四十二条　公共交通经营者有下列行为之一的，由公安机关责令限期改正；逾期不改正的，处二千元以上一万元以下罚款：
（一）违反本条例第十一条第二款规定，安排未经培训或者培训不合格的人员从事重要岗位工作；
（二）违反本条例第十七条第二款规定，未实施安全风险预警；
（三）违反本条例第十八条规定，未在场站、公共交通工具内开展治安防范知识宣传教育；
（四）违反本条例第二十二条第二款规定，未在经营场所、售票渠道公告禁止携带的物品目录。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fc8eb89f6135_42 := inBand 200000 1000000
theorem rule_fc8eb89f6135_42 (fen : Nat) :
    check_fc8eb89f6135_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fc8eb89f6135_42 199999, check_fc8eb89f6135_42 200000, check_fc8eb89f6135_42 1000000, check_fc8eb89f6135_42 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第四十三条　公共交通经营者违反本条例第十五条第二款规定，未依法将相关信息、数据向公安机关、交通运输等部门开放的，由公安机关责令限期改正，可以给予警告；逾期不改正的，由公安机关对单位处一万元以上五万元以下罚款，对主要负责人和其他直接责任人员处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc8eb89f6135_43 := inBand 1000000 5000000
theorem rule_fc8eb89f6135_43 (fen : Nat) :
    check_fc8eb89f6135_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc8eb89f6135_43 999999, check_fc8eb89f6135_43 1000000, check_fc8eb89f6135_43 5000000, check_fc8eb89f6135_43 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第四十四条　公共交通经营者违反本条例第二十条、第二十一条规定，未采取处置措施，严重威胁人身、财产安全或者公共安全的，由公安机关对单位处一万元以上五万元以下罚款，对主要负责人和其他直接责任人员处五千元以上一万元以下罚款；造成人身伤害、财产损失的，对单位处五万元以上十万元以下罚款，对主要负责人和其他直接责任人员处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc8eb89f6135_44 := inBand 1000000 5000000
theorem rule_fc8eb89f6135_44 (fen : Nat) :
    check_fc8eb89f6135_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc8eb89f6135_44 999999, check_fc8eb89f6135_44 1000000, check_fc8eb89f6135_44 5000000, check_fc8eb89f6135_44 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文
第四十九条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_4e288de2f90d_49 := reached 20251201
theorem rule_4e288de2f90d_49 (d : Nat) (h : check_4e288de2f90d_49 d) (later : Nat) (le : d ≤ later) :
    check_4e288de2f90d_49 later := reached_later h le
example : ¬ check_4e288de2f90d_49 20251130 ∧ check_4e288de2f90d_49 20251201 := by
  unfold check_4e288de2f90d_49 reached
  decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第十二条　游泳场、馆除符合本条例第十条规定外，还应当具备下列条件：
（一）人工游泳场、馆的深、浅水区和天然游泳场所的安全游泳区域，应当设有明显的标志，海滨浴场还应当设置防鲨网；
（二）设有广播设施、贵重物品寄存室和能够通观全场的救护观察台；
（三）夜间营业的游泳场所水面灯光亮度不得低于八十勒克司；
（四）人工游泳场、馆核定人数的人均水域面积不得低于二点五平方米，天然游泳场所核定人数的人均水域面积不得低于四平方米；
（五）配有必要的救生人员、设施、器材和医疗救护人员，天然游泳场所还应当配备相应的救生船艇。
全部条件 · 「游泳场、馆除符合本条例第十条规定外，还应当具备下列条件：」
-/
def check_7932f6c1a851_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7932f6c1a851_12 (x1 x2 x3 x4 x5 : Bool) :
    check_7932f6c1a851_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7932f6c1a851_12, and_assoc]
example : (check_7932f6c1a851_12 true true true true true, check_7932f6c1a851_12 true true true true false, check_7932f6c1a851_12 false true true true true) =
    (true, false, false) := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第十五条　设立本条例第二条第一款第一项规定的营业性娱乐场所的，在依法取得营业执照和相关批准文件、许可证后，应当在十五日内按照国家有关规定向所在地县级公安机关备案。
日数余量 · 「十五日内」
-/
def check_7932f6c1a851_15 := remaining .day 15
theorem rule_7932f6c1a851_15 (used : Nat) :
    (∃ r : Int, check_7932f6c1a851_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7932f6c1a851_15 .day 14, check_7932f6c1a851_15 .day 15, check_7932f6c1a851_15 .day 16, check_7932f6c1a851_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第十六条　设立本条例第二条第一款第二项至第四项规定的营业性公共场所的，经营者应当在领取营业执照后五个工作日内，书面告知所在地公安派出所，并由公安机关核查下列材料：
（一）营业执照；
（二）治安责任人的身份证件。
前款规定的公共场所变更名称、地址、法定代表人或者经营负责人、经营范围以及其他重要事项的，经营者应当在变更后三个工作日内书面告知所在地公安派出所。
服务场所应当如实登记雇用从业人员的基本情况和变动情况，并应当在雇用或者变动后三个工作日内书面告知所在地公安派出所。
工作日数余量 · 「五个工作日内」
-/
def check_7932f6c1a851_16 := remaining .workday 5
theorem rule_7932f6c1a851_16 (used : Nat) :
    (∃ r : Int, check_7932f6c1a851_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7932f6c1a851_16 .workday 4, check_7932f6c1a851_16 .workday 5, check_7932f6c1a851_16 .workday 6, check_7932f6c1a851_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第十七条　公安派出所接到本条例第十六条第一款、第二款规定的书面告知后，应当在五个工作日内进行治安安全条件检查。发现不具备条件的，应当书面通知经营者予以改正。
工作日数余量 · 「五个工作日内」
-/
def check_7932f6c1a851_17 := remaining .workday 5
theorem rule_7932f6c1a851_17 (used : Nat) :
    (∃ r : Int, check_7932f6c1a851_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7932f6c1a851_17 .workday 4, check_7932f6c1a851_17 .workday 5, check_7932f6c1a851_17 .workday 6, check_7932f6c1a851_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第二十六条　公共场所经营者违反本条例规定，有下列行为之一的，由公安机关责令公共场所停业整顿，可以处四千元以上二万元以下罚款：
（一）对发生的违法犯罪活动放任不管、不采取适当措施制止的；
（二）为发生在本单位的违法犯罪活动提供便利和条件的；
（三）为违法犯罪人员通风报信的。
公共场所内发生违法犯罪活动造成严重后果，或者多次发生违法犯罪活动，经营者有失职行为的，依照前款规定予以处罚。
罚款区间 · 「四千元以上二万元以下罚款」
-/
def check_7932f6c1a851_26 := inBand 400000 2000000
theorem rule_7932f6c1a851_26 (fen : Nat) :
    check_7932f6c1a851_26 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_7932f6c1a851_26 399999, check_7932f6c1a851_26 400000, check_7932f6c1a851_26 2000000, check_7932f6c1a851_26 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文
第二十八条　当事人、公证事项的利害关系人认为公证书有错误的，可以向出具公证书的公证机构提出复查申请；出具公证书的公证机构应当另行指派公证员进行复查，并自收到复查申请之日起一个月内按照以下规定处理：
（一）公证书的内容合法、正确，办理程序无误的，作出维持公证书的处理决定；
（二）公证书的内容违法或者与事实不符的，应当作出撤销公证书的处理决定；
（三）公证书的内容合法、正确，但表述、格式不当或者有其他错误的，应当予以更正。
公证机构处理复查事项需要补充证明材料、核实有关情况的，相关时间不计算在前款规定的期限内，但最长不得超过六个月。
公证机构应当将撤销公证书的处理决定告知当事人并予以公告。被撤销的公证书自始无效。公证机构撤销公证书，应当自作出处理决定之日起七个工作日内报省公证协会备案。
工作日数余量 · 「自作出处理决定之日起七个工作日内」
-/
def check_0b7b3c3720a4_28 := remaining .workday 7
theorem rule_0b7b3c3720a4_28 (used : Nat) :
    (∃ r : Int, check_0b7b3c3720a4_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_0b7b3c3720a4_28 .workday 6, check_0b7b3c3720a4_28 .workday 7, check_0b7b3c3720a4_28 .workday 8, check_0b7b3c3720a4_28 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第六十三条　违反本条例第三十四条第二款规定，修建或者扩建建筑物和构筑物的，由交通运输主管部门责令限期拆除，并可以处五千元以上五万元以下的罚款；逾期不拆除的，由交通运输主管部门拆除，有关费用由建筑者、构筑者承担。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_e1ae4f51926f_63 := inBand 500000 5000000
theorem rule_e1ae4f51926f_63 (fen : Nat) :
    check_e1ae4f51926f_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e1ae4f51926f_63 499999, check_e1ae4f51926f_63 500000, check_e1ae4f51926f_63 5000000, check_e1ae4f51926f_63 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第六十四条　有下列违法行为之一的，由交通运输主管部门责令停止违法行为，限期改正，并可以给予以下处罚：
（一）违反本条例第三十六条规定，从事危及公路、公路桥梁、公路隧道、公路渡口安全作业的，可以处一千元以上三万元以下的罚款。
（二）违反本条例第三十七条第一款第一项、第二项规定的，处二万元以上十万元以下的罚款。
（三）违反本条例第三十七条第一款第三项至第五项规定，造成公路路面损坏、污染或者影响公路畅通的，可以处五百元以上五千元以下的罚款。
（四）违反本条例第三十七条第二款规定，在公路用地范围内设置公路标志以外的其他标志的，可以处二万元以下的罚款，逾期不改正的，由交通运输主管部门强制拆除，有关费用由设置者承担。
（五）违反本条例第四十条第一款规定，未设置施工标志和安全标志的，可以处三百元以上三千元以下的罚款。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_e1ae4f51926f_64 := inBand 100000 3000000
theorem rule_e1ae4f51926f_64 (fen : Nat) :
    check_e1ae4f51926f_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_e1ae4f51926f_64 99999, check_e1ae4f51926f_64 100000, check_e1ae4f51926f_64 3000000, check_e1ae4f51926f_64 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第六十五条　违反本条例第四十一条规定，货物着地行驶或者车辆未采取有效的防护或者密封措施的，由交通运输主管部门责令改正；对公路造成污染或者损坏的，应当依法承担赔偿责任，并可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_e1ae4f51926f_65 := inBand 50000 500000
theorem rule_e1ae4f51926f_65 (fen : Nat) :
    check_e1ae4f51926f_65 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e1ae4f51926f_65 49999, check_e1ae4f51926f_65 50000, check_e1ae4f51926f_65 500000, check_e1ae4f51926f_65 500001) =
    (false, true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第六十六条　违反本条例四十二条第一款规定，通过公路渡口的车辆不服从渡口管理人员调度和指挥且影响渡区秩序的，交通运输主管部门可以处二百元以上二千元以下的罚款；情节严重的，处二千元以上一万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_e1ae4f51926f_66 := inBand 20000 200000
theorem rule_e1ae4f51926f_66 (fen : Nat) :
    check_e1ae4f51926f_66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e1ae4f51926f_66 19999, check_e1ae4f51926f_66 20000, check_e1ae4f51926f_66 200000, check_e1ae4f51926f_66 200001) =
    (false, true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第六十七条　违反本条例第四十二条第二款、第六十条第一款规定，超载渡运、擅自关闭收费道口的，由交通运输主管部门责令限期改正，给予警告，并可以根据情节轻重，对直接负责的主管人员和其他直接责任人员处五百元以上二千元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第五十八条第三款规定，不及时拆除收费站，继续收取车辆通行费的，由省交通运输主管部门按照国家规定予以查处。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_e1ae4f51926f_67 := inBand 50000 200000
theorem rule_e1ae4f51926f_67 (fen : Nat) :
    check_e1ae4f51926f_67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e1ae4f51926f_67 49999, check_e1ae4f51926f_67 50000, check_e1ae4f51926f_67 200000, check_e1ae4f51926f_67 200001) =
    (false, true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第七十条　违反本条例第五十条第一款规定，扰乱检测秩序的，由交通运输主管部门强制拖离或者扣押车辆，处三千元以上三万元以下的罚款。
违反本条例第五十条第二款规定，货运车辆采取多车辆并排、首尾紧随等方式逃避检测的，交通运输主管部门可以处五百元的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_e1ae4f51926f_70 := inBand 300000 3000000
theorem rule_e1ae4f51926f_70 (fen : Nat) :
    check_e1ae4f51926f_70 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e1ae4f51926f_70 299999, check_e1ae4f51926f_70 300000, check_e1ae4f51926f_70 3000000, check_e1ae4f51926f_70 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第七十一条　违反本条例第五十二条第一款规定，货物装载源头单位未按照规定装载配载货物，或者未如实登记车辆证件信息、计重、开票、签发货运运单的，由设区的市、县（市、区）人民政府确定的部门责令改正，可以处一万元以上三万元以下的罚款。
违反本条例第五十二条第一款规定，货物装载源头单位已出具货运运单但货运车辆驾驶人未随车携带，又不能提供有关证明的，交通运输主管部门可以对货运车辆驾驶人处二百元的罚款。
违反本条例第五十二条第二款规定，重点货物装载源头单位未安装称重监控设施或者未确保正常使用的，由设区的市、县（市、区）人民政府确定的部门责令限期改正，逾期未改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e1ae4f51926f_71 := inBand 1000000 3000000
theorem rule_e1ae4f51926f_71 (fen : Nat) :
    check_e1ae4f51926f_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e1ae4f51926f_71 999999, check_e1ae4f51926f_71 1000000, check_e1ae4f51926f_71 3000000, check_e1ae4f51926f_71 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文
第四十七条　养老服务收费应当按照国家和省价格管理的有关规定执行，收费标准根据养老机构的经营性质、设施设备条件、服务质量、照料护理等级、服务成本等因素确定。
养老机构应当在醒目位置公示各类服务项目收费标准和收费依据。
养老机构预先收取服务费的，应当有服务协议约定。预先收取的服务费金额不得超过六个月的服务费。服务关系终止后，养老机构应当在十日内退还预付费的余额。养老机构不得收取或者变相收取其他费用。
养老机构收取的预付费应当建立专户存储，并采取商业银行第三方存管方式确保资金管理使用安全。预付费的使用情况，应当每季度告知入住的老年人或者其代理人。
日数余量 · 「十日内」
-/
def check_56e31841522b_47 := remaining .day 10
theorem rule_56e31841522b_47 (used : Nat) :
    (∃ r : Int, check_56e31841522b_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_56e31841522b_47 .day 9, check_56e31841522b_47 .day 10, check_56e31841522b_47 .day 11, check_56e31841522b_47 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文
第八十一条　养老机构违反本条例第四十一条、第四十二条第一款、第四十六条第三款、第七十八条第二款规定，有下列情形之一的，由民政部门责令限期改正，给予警告；逾期不改正或者情节严重的，处一万元以上三万元以下的罚款：
（一）未建立入院评估制度或者未按照国家和省有关标准开展评估活动；
（二）未与老年人或者其代理人签订养老服务协议；
（三）未按照有关强制性国家标准提供服务；
（四）未按照规定预防和处置突发事件；
（五）向负责监督检查的部门隐瞒有关情况、提供虚假资料或者拒绝提供反映其活动情况的真实资料。
养老机构工作人员违反本条例第四十四条第三款规定，有歧视、侮辱、虐待、殴打老年人以及其他侵害老年人合法权益行为的，养老机构应当予以处理；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。养老机构履行管理教育责任不到位，多次出现工作人员侵害老年人合法权益行为的，由民政部门依照前款规定予以处罚。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_56e31841522b_81 := inBand 1000000 3000000
theorem rule_56e31841522b_81 (fen : Nat) :
    check_56e31841522b_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_56e31841522b_81 999999, check_56e31841522b_81 1000000, check_56e31841522b_81 3000000, check_56e31841522b_81 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文
第八十二条　违反本条例第四十八条规定，养老机构暂停、终止养老服务，未妥善安置入住的老年人的，由民政部门责令改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_56e31841522b_82 := inBand 1000000 3000000
theorem rule_56e31841522b_82 (fen : Nat) :
    check_56e31841522b_82 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_56e31841522b_82 999999, check_56e31841522b_82 1000000, check_56e31841522b_82 3000000, check_56e31841522b_82 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文
第二十九条　违反本条例第九条第一款规定，船闸及水上服务区未按照规定设置或者未正常使用船舶污染物、废弃物接收设施的，由市容环卫管理部门责令限期改正；逾期不改正的，可以处二百元以上二千元以下的罚款。
违反本条例第十二条规定，不接收船舶污染物、废弃物或者不按照规定处理接收船舶污染物、废弃物的，由市容环卫管理部门责令限期改正；逾期不改正的，可以处一千元以上五千元以下的罚款。
船舶污染物、废弃物接收单位虚假出具船舶污染物、废弃物接收凭证的，由市容环卫管理部门处五百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_7881c7da7e2e_29 := inBand 20000 200000
theorem rule_7881c7da7e2e_29 (fen : Nat) :
    check_7881c7da7e2e_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7881c7da7e2e_29 19999, check_7881c7da7e2e_29 20000, check_7881c7da7e2e_29 200000, check_7881c7da7e2e_29 200001) =
    (false, true, true, false) := by decide

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文
第三十条　违反本条例第十条第二款、第三款规定，超标排放或者向需要特别保护的区域排放含油污水、压载水、洗舱水、生活污水的，或者违反第十一条规定向内河水域排放危险货物运输船舶清舱、洗舱及清洗装运容器产生的污物、污水的，由交通运输主管部门或者海事管理机构责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，交通运输主管部门或者海事管理机构可以指定有治理能力的单位代为治理，所需费用由船舶承担。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7881c7da7e2e_30 := inBand 1000000 10000000
theorem rule_7881c7da7e2e_30 (fen : Nat) :
    check_7881c7da7e2e_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7881c7da7e2e_30 999999, check_7881c7da7e2e_30 1000000, check_7881c7da7e2e_30 10000000, check_7881c7da7e2e_30 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文
第三十二条　违反本条例第二十一条规定，不能提供本航次船舶污染物、废弃物接收凭证的，由交通运输主管部门或者海事管理机构给予警告，可以并处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_7881c7da7e2e_32 := inBand 5000 50000
theorem rule_7881c7da7e2e_32 (fen : Nat) :
    check_7881c7da7e2e_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7881c7da7e2e_32 4999, check_7881c7da7e2e_32 5000, check_7881c7da7e2e_32 50000, check_7881c7da7e2e_32 50001) =
    (false, true, true, false) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第三十八条　违反本条例第十六条第三款规定，转借、涂改、伪造、变造联合收割机、上道路行驶的拖拉机的证书、牌照的，由县级以上农业机械化主管部门收缴转借、涂改、伪造、变造的证书、牌照，对违法行为人予以批评教育，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_911b9463b56c_38 := inBand 20000 200000
theorem rule_911b9463b56c_38 (fen : Nat) :
    check_911b9463b56c_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_911b9463b56c_38 19999, check_911b9463b56c_38 20000, check_911b9463b56c_38 200000, check_911b9463b56c_38 200001) =
    (false, true, true, false) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第三十九条　违反本条例第十八条规定，改装、拆卸农业机械安全防护装置，或者使用失效的农业机械安全防护装置的，由县级以上农业机械化主管部门责令改正，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_911b9463b56c_39 := inBand 20000 200000
theorem rule_911b9463b56c_39 (fen : Nat) :
    check_911b9463b56c_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_911b9463b56c_39 19999, check_911b9463b56c_39 20000, check_911b9463b56c_39 200000, check_911b9463b56c_39 200001) =
    (false, true, true, false) := by decide

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文
第二十二条　按照国家规定需要核发牌证的拖拉机、联合收割机等农业机械，应当进行农业机械运行安全技术条件检验，并到农业机械管理部门申领牌证后，方可使用。
前款所列农业机械有下列情形之一的，不得核发牌证：
（一）无产品合格证的；
（二）无来历证明的；
（三）不符合农业机械运行安全技术条件的；
（四）国家明令淘汰或者报废的。
任一情形 · 「前款所列农业机械有下列情形之一的，不得核发牌证：」
-/
def check_6b293e4f4efd_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6b293e4f4efd_22 (x1 x2 x3 x4 : Bool) :
    check_6b293e4f4efd_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6b293e4f4efd_22, and_assoc]
example : (check_6b293e4f4efd_22 false false false false, check_6b293e4f4efd_22 false false false true, check_6b293e4f4efd_22 true false false false) =
    (false, true, true) := by decide

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文
第三十条　从事报废农业机械回收经营活动的企业，应当具备下列条件：
（一）有相应的专业技术人员和管理人员；
（二）有专门的拆解和停放报废农业机械的场地，面积不低于一千平方米；
（三）有必要的拆解设备和消防设施；
（四）没有出售、维修已报废农业机械或者出售已报废发动机、车架、变速箱、前后桥，拼装农业机械、收销赃等违法经营行为记录；
（五）符合国家规定的环境保护标准。
全部条件 · 「从事报废农业机械回收经营活动的企业，应当具备下列条件：」
-/
def check_6b293e4f4efd_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_6b293e4f4efd_30 (x1 x2 x3 x4 x5 : Bool) :
    check_6b293e4f4efd_30 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_6b293e4f4efd_30, and_assoc]
example : (check_6b293e4f4efd_30 true true true true true, check_6b293e4f4efd_30 true true true true false, check_6b293e4f4efd_30 false true true true true) =
    (true, false, false) := by decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文
第九条　开发县人民政府及其所辖乡（镇）人民政府等可以申报国家农业综合开发土地治理项目。申报国家农业综合开发土地治理项目应当具备下列条件：
（一）符合土地利用总体规划；
（二）有明确的区域范围，水源有保证，灌排骨干工程基本具备；
（三）拟开发治理的地块集中连片，开发治理能有效改善生产条件或者生态环境；
（四）拟开发治理的地块所在村的村民代表大会通过，或者所涉及的农户三分之二以上同意；
（五）国家和省农业综合开发主管部门规定的其他条件。
全部条件 · 「申报国家农业综合开发土地治理项目应当具备下列条件：」
-/
def check_10687ce7411d_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_10687ce7411d_9 (x1 x2 x3 x4 x5 : Bool) :
    check_10687ce7411d_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_10687ce7411d_9, and_assoc]
example : (check_10687ce7411d_9 true true true true true, check_10687ce7411d_9 true true true true false, check_10687ce7411d_9 false true true true true) =
    (true, false, false) := by decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文
第十条　农民专业合作社、涉农企业等市场经营主体可以申报国家农业综合开发产业化发展项目。申报国家农业综合开发产业化发展项目应当具备下列条件：
（一）符合产业政策和行业发展规划；
（二）资源优势突出，区域特色明显；
（三）开发目标明确，示范带动作用强，预期效益好；
（四）有项目建设资金筹集能力和项目实施能力；
（五）项目建设符合生态环境保护和资源节约利用要求；
（六）国家和省农业综合开发主管部门规定的其他条件。
全部条件 · 「申报国家农业综合开发产业化发展项目应当具备下列条件：」
-/
def check_10687ce7411d_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_10687ce7411d_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_10687ce7411d_10 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_10687ce7411d_10, and_assoc]
example : (check_10687ce7411d_10 true true true true true true, check_10687ce7411d_10 true true true true true false, check_10687ce7411d_10 false true true true true true) =
    (true, false, false) := by decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文
第十一条　开发县乡（镇）人民政府和农民专业合作社、涉农企业、家庭农场、种植养殖户等可以申报省级农业综合开发项目。申报省级农业综合开发项目应当具备下列条件：
（一）位于各类农业土地后备资源区域以内；
（二）利用形式适应资源特点，符合区域产业发展规划；
（三）兼顾保护与开发，开发目标明确，开发效益明显；
（四）与农民利益联结紧密，能有效地促进当地农民增收；
（五）省农业综合开发主管部门规定的其他条件。
全部条件 · 「申报省级农业综合开发项目应当具备下列条件：」
-/
def check_10687ce7411d_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_10687ce7411d_11 (x1 x2 x3 x4 x5 : Bool) :
    check_10687ce7411d_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_10687ce7411d_11, and_assoc]
example : (check_10687ce7411d_11 true true true true true, check_10687ce7411d_11 true true true true false, check_10687ce7411d_11 false true true true true) =
    (true, false, false) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文
第二十九条　农产品生产中禁止下列行为：
（一）使用国家禁止使用的农业投入品以及其他有毒有害物质；
（二）超范围、超剂量使用农业投入品；
（三）将人用药品用于动物，将激素类药品、原料药或者其他禁用药品直接添加到饲料、饵料及动物饮用水中，将原料药直接饲喂动物；
（四）在养殖水体中添加国家禁止使用的物质以及对人体具有直接或者潜在危害的其他物质，或者直接使用上述物质养殖动物；
（五）使用农药、兽药或者其他有毒有害物质捕捞、捕猎；
（六）收获、屠宰、捕捞未达到安全间隔期、休药期的农产品；
（七）对畜禽产品注水、注入其他物质；
（八）在农产品生产场所以及生产活动中使用不符合国家有关质量安全规定的设施、设备、消毒剂、洗涤剂等；
（九）使用的保鲜剂、防腐剂、添加剂、包装材料等不符合国家有关强制性标准或者其他农产品质量安全规定，或者未按照国家有关强制性标准或者其他农产品质量安全规定使用保鲜剂、防腐剂、添加剂、包装材料等；
（十）法律、法规禁止的其他行为。
禁止行为 · 「农产品生产中禁止下列行为：」
-/
def check_712c51b3bf79_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_712c51b3bf79_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_712c51b3bf79_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_712c51b3bf79_29, and_assoc]
example : (check_712c51b3bf79_29 false false false false false false false false false false, check_712c51b3bf79_29 false false false false false false false false false true, check_712c51b3bf79_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文
第六十条　违反本条例第二十一条第二款规定，利用互联网销售限制使用农药、销售国家规定的其他禁止利用互联网销售农药的，由农业农村主管部门责令停止经营，没收违法所得、违法经营的农药和用于违法经营的工具、设备等，违法经营的农药货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_712c51b3bf79_60 := inBand 500000 5000000
theorem rule_712c51b3bf79_60 (fen : Nat) :
    check_712c51b3bf79_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_712c51b3bf79_60 499999, check_712c51b3bf79_60 500000, check_712c51b3bf79_60 5000000, check_712c51b3bf79_60 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文
第六十二条　违反本条例第三十七条规定，有下列行为之一，由农业农村主管部门处五百元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款：
（一）农产品生产者、从事农产品收购的单位和个人，为其他单位和个人生产、收购的农产品开具承诺达标合格证的；
（二）除本条例第三十六条规定的农产品生产者、从事农产品收购的单位和个人外，其他单位和个人开具承诺达标合格证的；
（三）冒用他人名义开具承诺达标合格证的。
市场监管部门在监督检查中发现有前款规定行为的，应当及时通报当地农业农村主管部门。农业农村主管部门接到通报后，应当按照规定进行调查处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_712c51b3bf79_62 := inBand 50000 500000
theorem rule_712c51b3bf79_62 (fen : Nat) :
    check_712c51b3bf79_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_712c51b3bf79_62 49999, check_712c51b3bf79_62 50000, check_712c51b3bf79_62 500000, check_712c51b3bf79_62 500001) =
    (false, true, true, false) := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文
第四十九条　违反本条例第二十五条第三款、第四款规定，在村道建筑控制区内擅自新建、扩建建筑物、地面构筑物，或者在村道建筑控制区外修建的建筑物、地面构筑物以及其他设施遮挡公路标志、妨碍安全视距的，由县（市、区）交通运输主管部门责令限期拆除，可以处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_d1053381eeca_49 := inBand 100000 500000
theorem rule_d1053381eeca_49 (fen : Nat) :
    check_d1053381eeca_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d1053381eeca_49 99999, check_d1053381eeca_49 100000, check_d1053381eeca_49 500000, check_d1053381eeca_49 500001) =
    (false, true, true, false) := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文
第五十条　违反本条例第二十六条第一款第一项规定，擅自在村道上增设或者改造平面交叉道口的，由县（市、区）交通运输主管部门责令改正，可以处三千元以上三万元以下罚款。
违反本条例第二十六条第一款第二项至第五项规定，擅自进行涉及村道有关施工活动的，由县（市、区）交通运输主管部门责令限期改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_d1053381eeca_50 := inBand 300000 3000000
theorem rule_d1053381eeca_50 (fen : Nat) :
    check_d1053381eeca_50 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d1053381eeca_50 299999, check_d1053381eeca_50 300000, check_d1053381eeca_50 3000000, check_d1053381eeca_50 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文
第五十一条　违反本条例第二十七条第一款规定，由县（市、区）交通运输主管部门按照下列规定予以处罚：
（一）违反第一项规定，收费、非法设卡的，责令停止违法行为并依法拆除非法设置的关卡设施，没收违法所得，可以处违法所得一倍以上三倍以下罚款；没有违法所得的，可以处二千元以上二万元以下罚款。
（二）违反第二项、第三项、第七项、第九项规定，造成村道路面损坏、污染或者影响公路畅通的，责令停止违法行为，可以处五百元以上五千元以下罚款。
（三）违反第四项、第五项、第八项规定，侵害村道及其附属设施的，责令停止违法行为，可以处三千元以上三万元以下罚款。
（四）违反第六项规定，铁轮车、履带车或者其他可能损害公路路面的机具擅自在村道上行驶的，责令停止违法行为，可以处五百元以上五千元以下罚款；造成公路损坏的，责令恢复原状，可以处五千元以上三万元以下罚款，并依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d1053381eeca_51 := inBand 200000 2000000
theorem rule_d1053381eeca_51 (fen : Nat) :
    check_d1053381eeca_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d1053381eeca_51 199999, check_d1053381eeca_51 200000, check_d1053381eeca_51 2000000, check_d1053381eeca_51 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文
第五十八条　违反本条例第三十八条第二款规定，擅自移动、损毁地理界标或者警示标志的，由设区的市、县（市、区）人民政府确定的农村供水主管部门责令停止违法行为，恢复原状，可以处两百元以上二千元以下的罚款。
罚款区间 · 「两百元以上二千元以下的罚款」
-/
def check_f9e081984c0b_58 := inBand 20000 200000
theorem rule_f9e081984c0b_58 (fen : Nat) :
    check_f9e081984c0b_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f9e081984c0b_58 19999, check_f9e081984c0b_58 20000, check_f9e081984c0b_58 200000, check_f9e081984c0b_58 200001) =
    (false, true, true, false) := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第三十三条　有下列情形之一，需要确定农村集体资产价值的，应当进行评估：
（一）以入股、合资、合作等方式经营农村集体资产的；
（二）转让农村集体资产的；
（三）因农村集体经济组织合并、分立需要调整农村集体资产权属的；
（四）因农村集体经济组织解散需要处置农村集体资产的；
（五）法律、法规规定需要进行农村集体资产评估的其他情形。
任一情形 · 「有下列情形之一，需要确定农村集体资产价值的，应当进行评估：」
-/
def check_59d375b99fa9_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59d375b99fa9_33 (x1 x2 x3 x4 x5 : Bool) :
    check_59d375b99fa9_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59d375b99fa9_33, and_assoc]
example : (check_59d375b99fa9_33 false false false false false, check_59d375b99fa9_33 false false false false true, check_59d375b99fa9_33 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第四十二条　农村集体经济组织开展股份合作制改革，应当制定实施方案。实施方案应当在本集体经济组织范围内进行公示，征求本集体经济组织成员意见，征求意见时间不少于十五日。
股份合作实施方案征求意见后，应当报乡镇人民政府进行合法性审查。乡镇人民政府应当在十五个工作日内完成审查工作，对不符合法律、法规规定的实施方案，应当告知农村集体经济组织进行修改，农村集体经济组织应当修改。
经审查符合规定的实施方案，交由成员（代表）大会表决。表决通过后的实施方案应当报乡镇人民政府、县级农村集体资产主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_59d375b99fa9_42 := remaining .workday 15
theorem rule_59d375b99fa9_42 (used : Nat) :
    (∃ r : Int, check_59d375b99fa9_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_59d375b99fa9_42 .workday 14, check_59d375b99fa9_42 .workday 15, check_59d375b99fa9_42 .workday 16, check_59d375b99fa9_42 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第十六条　设区的市人民代表大会常务委员会立法规划应当在每届第一年度、年度立法计划应当在上一年十二月三十一日前、专项立法计划应当在通过之日起十日内，书面报送省人民代表大会常务委员会。
设区的市人民代表大会常务委员会立法规划、立法计划在执行过程中作出调整的，应当及时书面报送省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_b6c8d2f959a6_16 := remaining .day 10
theorem rule_b6c8d2f959a6_16 (used : Nat) :
    (∃ r : Int, check_b6c8d2f959a6_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b6c8d2f959a6_16 .day 9, check_b6c8d2f959a6_16 .day 10, check_b6c8d2f959a6_16 .day 11, check_b6c8d2f959a6_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第七十一条　制定和批准的地方性法规在公布后三十日内，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「三十日内」
-/
def check_b6c8d2f959a6_71 := remaining .day 30
theorem rule_b6c8d2f959a6_71 (used : Nat) :
    (∃ r : Int, check_b6c8d2f959a6_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b6c8d2f959a6_71 .day 29, check_b6c8d2f959a6_71 .day 30, check_b6c8d2f959a6_71 .day 31, check_b6c8d2f959a6_71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第七十四条　省人民代表大会常务委员会批准的地方性法规有本条例第七十二条第一款所列情形的，由设区的市人民代表大会常务委员会解释；作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见。
设区的市人民代表大会常务委员会对该市地方性法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_b6c8d2f959a6_74 := remaining .day 30
theorem rule_b6c8d2f959a6_74 (used : Nat) :
    (∃ r : Int, check_b6c8d2f959a6_74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b6c8d2f959a6_74 .day 29, check_b6c8d2f959a6_74 .day 30, check_b6c8d2f959a6_74 .day 31, check_b6c8d2f959a6_74 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第三十八条　违反本条例第九条第三款规定，未向当地动物疫病预防控制机构或者乡镇（街道）畜牧兽医站报告动物防疫信息的，由农业农村主管部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1328765c49c7_38 := inBand 20000 100000
theorem rule_1328765c49c7_38 (fen : Nat) :
    check_1328765c49c7_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1328765c49c7_38 19999, check_1328765c49c7_38 20000, check_1328765c49c7_38 100000, check_1328765c49c7_38 100001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第三十九条　违反本条例第十一条第二款规定，经营动物、动物产品的集贸市场不具备规定的动物防疫条件的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_1328765c49c7_39 := inBand 300000 3000000
theorem rule_1328765c49c7_39 (fen : Nat) :
    check_1328765c49c7_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1328765c49c7_39 299999, check_1328765c49c7_39 300000, check_1328765c49c7_39 3000000, check_1328765c49c7_39 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十条　违反本条例第十四条第一款规定，对饲养的犬只未按照规定定期进行狂犬病免疫接种的，由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
违反本条例第十四条第二款规定，未即时清除犬只粪便的，由城市管理部门责令改正，可以处二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1328765c49c7_40 := inBand 100000 500000
theorem rule_1328765c49c7_40 (fen : Nat) :
    check_1328765c49c7_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1328765c49c7_40 99999, check_1328765c49c7_40 100000, check_1328765c49c7_40 500000, check_1328765c49c7_40 500001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十二条　违反本条例第二十八条规定，出售或者收购未经结核、布鲁氏菌监测或者监测不合格的乳用动物及其产品的，由农业农村主管部门责令改正，并处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1328765c49c7_42 := inBand 100000 1000000
theorem rule_1328765c49c7_42 (fen : Nat) :
    check_1328765c49c7_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1328765c49c7_42 99999, check_1328765c49c7_42 100000, check_1328765c49c7_42 1000000, check_1328765c49c7_42 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十三条　违反本条例第三十一条规定，将屠宰动物运达目的地后再分销的，或者擅自将动物屠宰加工场所内的动物外运出场的，由农业农村主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1328765c49c7_43 := inBand 200000 2000000
theorem rule_1328765c49c7_43 (fen : Nat) :
    check_1328765c49c7_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1328765c49c7_43 199999, check_1328765c49c7_43 200000, check_1328765c49c7_43 2000000, check_1328765c49c7_43 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十四条　违反本条例第三十二条第二款规定，转让、出借、涂改、伪造、变造畜禽标识和检疫证、章、标志的，由农业农村主管部门没收违法所得和检疫证明、检疫标志或者畜禽标识，并处五千元以上五万元以下罚款。
违反本条例第三十二条第二款规定，持有、使用伪造或者变造畜禽标识和检疫证、章、标志的，由农业农村主管部门没收检疫证明、检疫标志、畜禽标识和对应的动物、动物产品，并处三千元以上三万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1328765c49c7_44 := inBand 500000 5000000
theorem rule_1328765c49c7_44 (fen : Nat) :
    check_1328765c49c7_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1328765c49c7_44 499999, check_1328765c49c7_44 500000, check_1328765c49c7_44 5000000, check_1328765c49c7_44 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十六条　违反本条例第三十五条第三款规定，随意弃置病死动物和病害动物产品的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_1328765c49c7_46 := inBand 300000 3000000
theorem rule_1328765c49c7_46 (fen : Nat) :
    check_1328765c49c7_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_1328765c49c7_46 299999, check_1328765c49c7_46 300000, check_1328765c49c7_46 3000000, check_1328765c49c7_46 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十七条　违反本条例第三十六条第一款规定，未配备国家规定的病死动物和病害动物产品无害化处理设施、设备的，由农业农村主管部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1328765c49c7_47 := inBand 100000 1000000
theorem rule_1328765c49c7_47 (fen : Nat) :
    check_1328765c49c7_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1328765c49c7_47 99999, check_1328765c49c7_47 100000, check_1328765c49c7_47 1000000, check_1328765c49c7_47 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文
第二十九条　变更劳动合同应当经当事人双方协商一致。变更劳动合同应当采用书面形式，注明变更日期，但提高劳动报酬等有利于劳动者的情形除外。
当事人一方要求变更劳动合同的，应当将变更要求书面送交另一方，另一方在收到之日起十五日内未作出书面答复的，视为不同意变更劳动合同。
日数余量 · 「十五日内」
-/
def check_8878110c6bcf_29 := remaining .day 15
theorem rule_8878110c6bcf_29 (used : Nat) :
    (∃ r : Int, check_8878110c6bcf_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8878110c6bcf_29 .day 14, check_8878110c6bcf_29 .day 15, check_8878110c6bcf_29 .day 16, check_8878110c6bcf_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第七十二条　用人单位不办理基本医疗保险登记的，由医疗保障行政部门责令限期改正；逾期不改正的，对用人单位处应缴基本医疗保险费数额一倍以上三倍以下的罚款，对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下的罚款。
用人单位未按时足额缴纳基本医疗保险费的，由税务机关责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由有关主管部门处欠缴数额一倍以上三倍以下的罚款。
用人单位逾期仍不缴纳基本医疗保险费的，自欠缴之日的下个月起，其参保人员应当享受的职工基本医疗保险待遇由用人单位承担。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_270edf5e71bd_72 := inBand 100000 300000
theorem rule_270edf5e71bd_72 (fen : Nat) :
    check_270edf5e71bd_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_270edf5e71bd_72 99999, check_270edf5e71bd_72 100000, check_270edf5e71bd_72 300000, check_270edf5e71bd_72 300001) =
    (false, true, true, false) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第七十四条　定点医药机构有下列情形之一的，由医疗保障行政部门责令改正，并可以约谈有关负责人；拒不改正的，依法处二万元以上五万元以下的罚款；违反其他法律、行政法规的，由有关主管部门依法处理：
（一）未建立医疗保障基金使用内部管理制度，或者没有专门机构或者人员负责医疗保障基金使用管理工作；
（二）未按照规定保管财务账目、会计凭证、处方、病历、治疗检查记录、费用明细、药品和医用耗材出入库记录等资料；
（三）未按照规定通过医疗保障信息系统传送医疗保障基金使用有关数据；
（四）未按照规定向医疗保障行政部门报告医疗保障基金使用监督管理所需信息；
（五）未按照规定向社会公开医药费用、费用结构等信息；
（六）除急诊、抢救等特殊情形外，未经参保人员或者其近亲属、监护人同意提供医疗保障基金支付范围以外的医药服务；
（七）定点医疗机构以医保支付政策为由拒收患者；
（八）拒绝医疗保障等行政部门监督检查或者提供虚假情况。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_270edf5e71bd_74 := inBand 2000000 5000000
theorem rule_270edf5e71bd_74 (fen : Nat) :
    check_270edf5e71bd_74 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_270edf5e71bd_74 1999999, check_270edf5e71bd_74 2000000, check_270edf5e71bd_74 5000000, check_270edf5e71bd_74 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文
第十五条　医疗机构及其医务人员不得有下列行为：
（一）违反诊疗规范实施不必要的检查、治疗；
（二）违法违规使用诊疗技术、药物或者医疗器械；
（三）篡改、伪造、隐匿、销毁、丢弃病历资料；
（四）接受患者及其近亲属财物，或者牟取其他不正当利益；
（五）法律、法规和诊疗规范禁止的其他行为。
禁止行为 · 「医疗机构及其医务人员不得有下列行为：」
-/
def check_140d761491b5_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_140d761491b5_15 (x1 x2 x3 x4 x5 : Bool) :
    check_140d761491b5_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_140d761491b5_15, and_assoc]
example : (check_140d761491b5_15 false false false false false, check_140d761491b5_15 false false false false true, check_140d761491b5_15 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文
第十三条　华侨捐赠财产价值在人民币一万元以上的，受赠人应当向所在地侨务部门办理登记手续。侨务部门应当在收到登记材料之日起七日内办理登记手续。
捐赠人临时捐赠的，受赠人可以先行接受捐赠，但是应当在三十日内补办登记手续。
日数余量 · 「七日内」
-/
def check_920ea95cbe14_13 := remaining .day 7
theorem rule_920ea95cbe14_13 (used : Nat) :
    (∃ r : Int, check_920ea95cbe14_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_920ea95cbe14_13 .day 6, check_920ea95cbe14_13 .day 7, check_920ea95cbe14_13 .day 8, check_920ea95cbe14_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文
第二十九条　本条例自2000年4月1日起施行。
施行日 · 「本条例自2000年4月1日起施行。」
-/
def check_920ea95cbe14_29 := reached 20000401
theorem rule_920ea95cbe14_29 (d : Nat) (h : check_920ea95cbe14_29 d) (later : Nat) (le : d ≤ later) :
    check_920ea95cbe14_29 later := reached_later h le
example : ¬ check_920ea95cbe14_29 20000331 ∧ check_920ea95cbe14_29 20000401 := by
  unfold check_920ea95cbe14_29 reached
  decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文
第十一条　省级历史文化保护区，应当同时具备下列条件：
（一）文物古迹比较集中，具有一定规模；
（二）区域内的建筑等要素能体现一定历史时期的传统风貌，建筑群体具有一定规模，历史建筑基本为原物；
（三）具有鲜明的地方、民族特色。
全部条件 · 「省级历史文化保护区，应当同时具备下列条件：」
-/
def check_2890a8c09f0c_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_2890a8c09f0c_11 (x1 x2 x3 : Bool) :
    check_2890a8c09f0c_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_2890a8c09f0c_11, and_assoc]
example : (check_2890a8c09f0c_11 true true true, check_2890a8c09f0c_11 true true false, check_2890a8c09f0c_11 false true true) =
    (true, false, false) := by decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文
第三十五条　在历史文化名城、名镇的重点保护区范围内，禁止下列行为：
（一）修建损害传统风貌的建筑物、构筑物和其他设施；
（二）损毁保护规划确定保护的建筑物、构筑物及其他设施；
（三）进行危及文物古迹安全的建设以及改变文物古迹周围地形地貌的爆破、挖沙、取土等活动；
（四）占用或者破坏保护规划确定保护的道路街巷、园林绿地、河湖水系；
（五）对保护规划确定保护的建筑物、构筑物进行改变原风貌的维修或者装饰；
（六）设置破坏或者影响风貌的广告、标牌、招贴、小品；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在历史文化名城、名镇的重点保护区范围内，禁止下列行为：」
-/
def check_2890a8c09f0c_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2890a8c09f0c_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2890a8c09f0c_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2890a8c09f0c_35, and_assoc]
example : (check_2890a8c09f0c_35 false false false false false false false, check_2890a8c09f0c_35 false false false false false false true, check_2890a8c09f0c_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文
第四十一条　违反本条例第二十六条第一款规定，擅自迁移、拆除文物保护单位的，由文物行政主管部门依法予以处罚；擅自迁移、拆除历史建筑的，由城乡规划主管部门依法予以处罚。
违反本条例第二十六条第一款规定，擅自拆除历史文化街区、历史文化名镇保护范围内文物保护单位、历史建筑以外的建筑物、构筑物及其他设施的，由城市、县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2890a8c09f0c_41 := inBand 5000000 10000000
theorem rule_2890a8c09f0c_41 (fen : Nat) :
    check_2890a8c09f0c_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2890a8c09f0c_41 4999999, check_2890a8c09f0c_41 5000000, check_2890a8c09f0c_41 10000000, check_2890a8c09f0c_41 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文
第二十七条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书；有下列情形之一的，应当出具告诫书：
（一）未能取得受害人谅解的；
（二）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者等实施家庭暴力的；
（三）因实施家庭暴力曾被公安机关或者其他相关组织批评教育，仍不改正的；
（四）受害人要求出具，公安机关认为必要的；
（五）其他依法应当出具告诫书的情形。
任一情形 · 「有下列情形之一的，应当出具告诫书：」
-/
def check_dd8c7fba045f_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dd8c7fba045f_27 (x1 x2 x3 x4 x5 : Bool) :
    check_dd8c7fba045f_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dd8c7fba045f_27, and_assoc]
example : (check_dd8c7fba045f_27 false false false false false, check_dd8c7fba045f_27 false false false false true, check_dd8c7fba045f_27 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第十八条　发展规划草案应当报送上一级发展改革部门进行衔接审查，专项规划、区域规划草案应当报送同级发展改革部门进行衔接审查。未经衔接审查不得提请批准或者决定。
衔接审查的重点包括发展规划明确的经济和社会发展方向、目标任务、指标体系、生产力和空间布局要求、基础设施、重要资源开发利用保护以及相关政策措施等。
规划草案报送衔接审查时，应当同时报送规划草案编制说明、专家论证报告、合法性审查意见、公平竞争审查意见以及法律、法规规定的其他材料；按照规定开展风险评估的，应当同时报送相关材料。
发展改革部门收到需要衔接审查的规划草案后，应当在二十个工作日内出具衔接审查意见，作为规划草案提请批准或者决定的必备要件；情况复杂的，可以延长二十个工作日。
工作日数余量 · 「二十个工作日内」
-/
def check_e55bd150b552_18 := remaining .workday 20
theorem rule_e55bd150b552_18 (used : Nat) :
    (∃ r : Int, check_e55bd150b552_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_e55bd150b552_18 .workday 19, check_e55bd150b552_18 .workday 20, check_e55bd150b552_18 .workday 21, check_e55bd150b552_18 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第三十六条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_e55bd150b552_36 := reached 20241101
theorem rule_e55bd150b552_36 (d : Nat) (h : check_e55bd150b552_36 d) (later : Nat) (le : d ≤ later) :
    check_e55bd150b552_36 later := reached_later h le
example : ¬ check_e55bd150b552_36 20241031 ∧ check_e55bd150b552_36 20241101 := by
  unfold check_e55bd150b552_36 reached
  decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第十一条　个人有下列情形之一的，不得从事司法鉴定业务：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚；
（二）受过开除公职处分；
（三）被司法行政机关撤销司法鉴定人登记；
（四）拟执业的鉴定机构受到停业处罚，处罚期未满；
（五）法律、法规规定的其他情形。
任一情形 · 「个人有下列情形之一的，不得从事司法鉴定业务：」
-/
def check_8fa0cd95c18d_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8fa0cd95c18d_11 (x1 x2 x3 x4 x5 : Bool) :
    check_8fa0cd95c18d_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8fa0cd95c18d_11, and_assoc]
example : (check_8fa0cd95c18d_11 false false false false false, check_8fa0cd95c18d_11 false false false false true, check_8fa0cd95c18d_11 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第十六条　鉴定人或者鉴定机构有下列情形之一的，由省司法行政部门注销其《司法鉴定人执业证》或者《司法鉴定许可证》：
（一）申请终止执业；
（二）登记事项发生变化，不符合登记条件；
（三）被撤销登记；
（四）法律、法规规定的其他情形。
任一情形 · 「鉴定人或者鉴定机构有下列情形之一的，由省司法行政部门注销其《司法鉴定人执业证》或者《司法鉴定许可证》：」
-/
def check_8fa0cd95c18d_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fa0cd95c18d_16 (x1 x2 x3 x4 : Bool) :
    check_8fa0cd95c18d_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fa0cd95c18d_16, and_assoc]
example : (check_8fa0cd95c18d_16 false false false false, check_8fa0cd95c18d_16 false false false true, check_8fa0cd95c18d_16 true false false false) =
    (false, true, true) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第二十二条　有下列情形之一的，鉴定机构不得接受委托：
（一）委托事项超出本机构业务范围、技术条件或者鉴定能力；
（二）委托人提供的材料不具备鉴定条件；
（三）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范；
（四）鉴定机构与委托鉴定事项存在利害关系，可能影响客观、公正鉴定；
（五）明知委托人已就同一鉴定事项委托其他鉴定机构鉴定，且鉴定意见尚未出具；
（六）不符合法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，鉴定机构不得接受委托：」
-/
def check_8fa0cd95c18d_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8fa0cd95c18d_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8fa0cd95c18d_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8fa0cd95c18d_22, and_assoc]
example : (check_8fa0cd95c18d_22 false false false false false false, check_8fa0cd95c18d_22 false false false false false true, check_8fa0cd95c18d_22 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第二十六条　鉴定人有下列情形之一的，应当回避：
（一）鉴定人是委托鉴定事项涉及案件的当事人、诉讼代理人，或者当事人、诉讼代理人的近亲属；
（二）鉴定人或者其近亲属与委托鉴定事项涉及的案件有利害关系；
（三）鉴定人在与委托鉴定事项有关的案件中担任侦查人员、检察人员、辩护人、诉讼代理人、证人；
（四）可能影响鉴定公正性的其他情形。
任一情形 · 「鉴定人有下列情形之一的，应当回避：」
-/
def check_8fa0cd95c18d_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fa0cd95c18d_26 (x1 x2 x3 x4 : Bool) :
    check_8fa0cd95c18d_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fa0cd95c18d_26, and_assoc]
example : (check_8fa0cd95c18d_26 false false false false, check_8fa0cd95c18d_26 false false false true, check_8fa0cd95c18d_26 true false false false) =
    (false, true, true) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第二十九条　鉴定机构应当在接受委托之日起三十个工作日内完成鉴定。
鉴定事项涉及复杂、疑难、特殊技术问题或者鉴定过程需要较长时间的，经鉴定机构负责人同意，可以延长鉴定时间；延长时间一般不得超过三十个工作日。鉴定时限延长的，应当及时告知委托人。
鉴定机构与委托人对鉴定时限另有约定的，从其约定。
在鉴定过程中补充或者重新提取鉴定材料所需时间，不计入鉴定时限。
工作日数余量 · 「三十个工作日内」
-/
def check_8fa0cd95c18d_29 := remaining .workday 30
theorem rule_8fa0cd95c18d_29 (used : Nat) :
    (∃ r : Int, check_8fa0cd95c18d_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_8fa0cd95c18d_29 .workday 29, check_8fa0cd95c18d_29 .workday 30, check_8fa0cd95c18d_29 .workday 31, check_8fa0cd95c18d_29 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第四十二条　投诉事项具有下列情形之一的，司法行政部门不予受理：
（一）投诉事项已经司法行政部门处理，或者经行政复议、行政诉讼结案，没有新的事实和证据；
（二）对人民法院采信或者不予采信鉴定意见有异议；
（三）仅对鉴定意见有异议；
（四）对司法鉴定程序规则、司法鉴定技术规范有异议；
（五）投诉事项不属于违反司法鉴定管理规定的其他情形。
任一情形 · 「投诉事项具有下列情形之一的，司法行政部门不予受理：」
-/
def check_8fa0cd95c18d_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8fa0cd95c18d_42 (x1 x2 x3 x4 x5 : Bool) :
    check_8fa0cd95c18d_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8fa0cd95c18d_42, and_assoc]
example : (check_8fa0cd95c18d_42 false false false false false, check_8fa0cd95c18d_42 false false false false true, check_8fa0cd95c18d_42 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第四十三条　涉及鉴定人或者鉴定机构登记的投诉，由省司法行政部门负责处理；其他投诉事项由被投诉人所在地设区的市司法行政部门负责处理。
司法行政部门应当及时审查投诉材料，对属于本机关管辖范围并符合受理条件的，应当在七日内受理，并在六十日内将处理结果书面答复投诉人。
日数余量 · 「七日内」
-/
def check_8fa0cd95c18d_43 := remaining .day 7
theorem rule_8fa0cd95c18d_43 (used : Nat) :
    (∃ r : Int, check_8fa0cd95c18d_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8fa0cd95c18d_43 .day 6, check_8fa0cd95c18d_43 .day 7, check_8fa0cd95c18d_43 .day 8, check_8fa0cd95c18d_43 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第四十六条　鉴定人或者鉴定机构有下列情形之一的，由省司法行政部门给予警告，并责令其改正：
（一）登记事项发生变化，未按规定办理变更登记；
（二）出租、出借《司法鉴定许可证》；
（三）指派未取得《司法鉴定人执业证》的人员从事司法鉴定业务；
（四）无正当理由未在规定或者约定的时限内完成鉴定；
（五）违反司法鉴定程序规则和技术规范，造成后果；
（六）违反规定收取费用或者其他财物；
（七）违反保密和回避规定；
（八）支付回扣、介绍费，诋毁其他鉴定人或者鉴定机构，进行虚假宣传；
（九）在司法行政部门处理投诉过程中拒绝接受调查、配合或者提供虚假材料；
（十）法律、法规规定的其他情形。
任一情形 · 「鉴定人或者鉴定机构有下列情形之一的，由省司法行政部门给予警告，并责令其改正：」
-/
def check_8fa0cd95c18d_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8fa0cd95c18d_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8fa0cd95c18d_46 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8fa0cd95c18d_46, and_assoc]
example : (check_8fa0cd95c18d_46 false false false false false false false false false false, check_8fa0cd95c18d_46 false false false false false false false false false true, check_8fa0cd95c18d_46 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第十三条　规范性文件应当自公布之日起三十日内报送备案。
备案材料应当包括备案报告、规范性文件文本、说明等，规章备案还应当包括对照表。
报送备案应当一并报送备案材料的纸质文本和电子文本。纸质文本应当装订成册，一式三份；电子文本应当符合备案审查信息平台的格式标准和要求。
日数余量 · 「自公布之日起三十日内」
-/
def check_9e5d8d8cfb92_13 := remaining .day 30
theorem rule_9e5d8d8cfb92_13 (used : Nat) :
    (∃ r : Int, check_9e5d8d8cfb92_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e5d8d8cfb92_13 .day 29, check_9e5d8d8cfb92_13 .day 30, check_9e5d8d8cfb92_13 .day 31, check_9e5d8d8cfb92_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第十四条　备案审查工作机构应当自收到备案材料之日起十个工作日内进行形式审查，对属于备案范围、备案材料齐全、符合格式标准和要求的，予以备案登记。
对不属于备案范围的，备案审查工作机构以电子指令形式予以退回，并通知报备责任单位。
对备案材料不齐全或者不符合格式标准和要求的，备案审查工作机构暂缓办理备案登记，并通知报备责任单位补充报送备案材料或者重新报送备案；报备责任单位应当按照要求补充报送备案材料或者重新报送备案。
工作日数余量 · 「自收到备案材料之日起十个工作日内」
-/
def check_9e5d8d8cfb92_14 := remaining .workday 10
theorem rule_9e5d8d8cfb92_14 (used : Nat) :
    (∃ r : Int, check_9e5d8d8cfb92_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9e5d8d8cfb92_14 .workday 9, check_9e5d8d8cfb92_14 .workday 10, check_9e5d8d8cfb92_14 .workday 11, check_9e5d8d8cfb92_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第十七条　国家机关、社会团体、企业事业组织和公民提出的审查建议，上级人民代表大会常务委员会和本级其他机关的备案审查工作机构移送处理的审查建议，由备案审查工作机构负责接收。
备案审查工作机构应当自收到审查建议之日起十个工作日内进行形式审查，对属于本级人民代表大会常务委员会审查范围且符合本条例第十六条第二款、第三款规定要求的，予以登记；对属于本级人民代表大会常务委员会审查范围但不符合本条例第十六条第二款、第三款规定要求的，暂缓登记，并通知审查建议提出人予以补正或者重新提出。需要补正的内容应当一次性告知。
工作日数余量 · 「自收到审查建议之日起十个工作日内」
-/
def check_9e5d8d8cfb92_17 := remaining .workday 10
theorem rule_9e5d8d8cfb92_17 (used : Nat) :
    (∃ r : Int, check_9e5d8d8cfb92_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9e5d8d8cfb92_17 .workday 9, check_9e5d8d8cfb92_17 .workday 10, check_9e5d8d8cfb92_17 .workday 11, check_9e5d8d8cfb92_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第十九条　审查建议有下列情形之一的，不启动审查程序：
（一）建议审查的规范性文件相关规定已经修改、废止或者自动失效；
（二）对建议审查的事项进行过审查，已有审查结论；
（三）对建议审查的事项进行过审查，制定机关明确表示同意修改或者废止相关规范性文件，并已提出书面处理计划；
（四）建议审查的理由不明确或者明显不成立；
（五）其他不宜启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起五个工作日内告知审查建议提出人，并说明理由。
工作日数余量 · 「自作出不启动审查程序决定之日起五个工作日内」
-/
def check_9e5d8d8cfb92_19 := remaining .workday 5
theorem rule_9e5d8d8cfb92_19 (used : Nat) :
    (∃ r : Int, check_9e5d8d8cfb92_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9e5d8d8cfb92_19 .workday 4, check_9e5d8d8cfb92_19 .workday 5, check_9e5d8d8cfb92_19 .workday 6, check_9e5d8d8cfb92_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第二十五条　有下列情形之一的，备案审查工作机构会同相关委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整的；
（二）涉及重要法律、法规实施的；
（三）涉及人民群众切身利益和社会普遍关注的重大问题的；
（四）上级人民代表大会常务委员会要求开展专项审查的；
（五）发现特定领域或者相关类别的规范性文件存在共性问题的；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，备案审查工作机构会同相关委员会可以对相关规范性文件进行专项审查：」
-/
def check_9e5d8d8cfb92_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e5d8d8cfb92_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e5d8d8cfb92_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e5d8d8cfb92_25, and_assoc]
example : (check_9e5d8d8cfb92_25 false false false false false false, check_9e5d8d8cfb92_25 false false false false false true, check_9e5d8d8cfb92_25 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第四十条　各级人民代表大会常务委员会作出的撤销有关规范性文件的决定，应当向社会公布；人民代表大会常务委员会要求修改或者废止有关规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
日数余量 · 「三十日内」
-/
def check_9e5d8d8cfb92_40 := remaining .day 30
theorem rule_9e5d8d8cfb92_40 (used : Nat) :
    (∃ r : Int, check_9e5d8d8cfb92_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9e5d8d8cfb92_40 .day 29, check_9e5d8d8cfb92_40 .day 30, check_9e5d8d8cfb92_40 .day 31, check_9e5d8d8cfb92_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第五十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_9e5d8d8cfb92_57 := reached 20250701
theorem rule_9e5d8d8cfb92_57 (d : Nat) (h : check_9e5d8d8cfb92_57 d) (later : Nat) (le : d ≤ later) :
    check_9e5d8d8cfb92_57 later := reached_later h le
example : ¬ check_9e5d8d8cfb92_57 20250630 ∧ check_9e5d8d8cfb92_57 20250701 := by
  unfold check_9e5d8d8cfb92_57 reached
  decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第二十条　地方各级人民代表大会代表的总名额经确定后，不再变动。如果由于行政区划变动或者重大工程建设等原因造成人口较大变动的，其代表总名额依照选举法和本细则的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
乡级人民代表大会代表名额重新确定后，设区的市人民代表大会常务委员会应当在二十日内将重新确定代表名额的情况报省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_85a0262c198f_20 := remaining .day 30
theorem rule_85a0262c198f_20 (used : Nat) :
    (∃ r : Int, check_85a0262c198f_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_85a0262c198f_20 .day 29, check_85a0262c198f_20 .day 30, check_85a0262c198f_20 .day 31, check_85a0262c198f_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文
第八十二条　违反本条例第二十条第二款规定，收集、贮存、利用、处置工业固体废物的单位和其他生产经营者未按照规定如实记录工业固体废物相关信息的，由生态环境主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b3896a6eb331_82 := inBand 2000000 10000000
theorem rule_b3896a6eb331_82 (fen : Nat) :
    check_b3896a6eb331_82 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b3896a6eb331_82 1999999, check_b3896a6eb331_82 2000000, check_b3896a6eb331_82 10000000, check_b3896a6eb331_82 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文
第三十六条　有下列行为之一的，依照《中华人民共和国国防教育法》的规定处理：
（一）拒不开展国防教育活动；
（二）挪用、克扣国防教育经费；
（三）侵占、破坏国防教育基地设施或者故意损毁展品；
（四）寻衅滋事，扰乱国防教育工作和活动秩序；
（五）负责国防教育的国家工作人员玩忽职守、滥用职权、徇私舞弊。
任一情形 · 「有下列行为之一的，依照《中华人民共和国国防教育法》的规定处理：」
-/
def check_3954124550da_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3954124550da_36 (x1 x2 x3 x4 x5 : Bool) :
    check_3954124550da_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3954124550da_36, and_assoc]
example : (check_3954124550da_36 false false false false false, check_3954124550da_36 false false false false true, check_3954124550da_36 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文
第四十五条　土地补偿费归被征地的农村集体经济组织所有。设区的市、县（市、区）人民政府应当在征收土地公告发布之日起十五个工作日内将土地补偿费足额支付到农村集体经济组织，农村集体经济组织应当在收到后十个工作日内将不少于百分之七十的土地补偿费支付给被征地农民。
安置补助费归被征地农民所有，农村村民住宅以外的其他地上附着物和青苗等的补偿费用归其所有者所有，设区的市、县（市、区）人民政府应当在征收土地公告发布之日起十五个工作日内足额支付。
征地补偿费用支付情况应当在征收土地所在的乡（镇）和村、村民小组范围内即时公布，公布时间不少于三十日。
工作日数余量 · 「十个工作日内」
-/
def check_9ab3ca9b6267_45 := remaining .workday 10
theorem rule_9ab3ca9b6267_45 (used : Nat) :
    (∃ r : Int, check_9ab3ca9b6267_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9ab3ca9b6267_45 .workday 9, check_9ab3ca9b6267_45 .workday 10, check_9ab3ca9b6267_45 .workday 11, check_9ab3ca9b6267_45 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文
第七十四条　违反本条例第十九条规定，输油管、加油站、地下储罐、填埋场，存放或者处理有毒有害物质的地下水池、半地下水池的设计、建设或者使用，不符合防腐蚀、防渗漏、防挥发等要求，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；造成严重后果的，处二十万元以上二百万元以下罚款；拒不改正的，责令限制生产、停产整治。
违反本条例第十九条规定，输油管、加油站、地下储罐、填埋场，存放或者处理有毒有害物质的地下水池、半地下水池的所有者、运营者未对设施定期开展腐蚀、泄漏检测，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令限制生产、停产整治。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_0a2b1f5bf235_74 := inBand 20000000 200000000
theorem rule_0a2b1f5bf235_74 (fen : Nat) :
    check_0a2b1f5bf235_74 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_0a2b1f5bf235_74 19999999, check_0a2b1f5bf235_74 20000000, check_0a2b1f5bf235_74 200000000, check_0a2b1f5bf235_74 200000001) =
    (false, true, true, false) := by decide

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文
第二十八条　设区的市、县（市、区）人民政府应当根据地下水水源条件和需要，建设应急备用饮用水水源，制定应急预案，确保需要时正常使用。
设区的市、县（市、区）水行政主管部门应当会同供水等主管部门建立健全应急饮用水水源井名录。应急饮用水水源井管理单位应当定期启用取水设备、对水源水质进行检测，建立日常维护管理台账，按照应急预案启用应急备用饮用水水源。
未经批准不得将应急备用地下水水源转为常态供水水源。应急备用地下水水源结束应急使用后，应当立即停止取用地下水，并于十日内向批准应急使用的水行政主管部门备案；水行政主管部门应当按照规定实施检查，并作出处理。
日数余量 · 「十日内」
-/
def check_3aa230e66e8c_28 := remaining .day 10
theorem rule_3aa230e66e8c_28 (used : Nat) :
    (∃ r : Int, check_3aa230e66e8c_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3aa230e66e8c_28 .day 9, check_3aa230e66e8c_28 .day 10, check_3aa230e66e8c_28 .day 11, check_3aa230e66e8c_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第十三条　地名命名、更名后，由批准机关自批准之日起十五日内按照国家有关规定报送备案；地名命名、更名备案应当通过国家地名信息库填写备案登记表，并提交国家规定的相关材料。
县级以上地方人民政府或者民政部门批准的地名，自批准之日起十五日内，由民政部门向社会公告；有关部门批准的地名，自按照规定报送备案之日起十五日内，由同级民政部门向社会公告。
日数余量 · 「自按照规定报送备案之日起十五日内」
-/
def check_fb58d434371f_13 := remaining .day 15
theorem rule_fb58d434371f_13 (used : Nat) :
    (∃ r : Int, check_fb58d434371f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fb58d434371f_13 .day 14, check_fb58d434371f_13 .day 15, check_fb58d434371f_13 .day 16, check_fb58d434371f_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第二十四条　任何单位和个人不得有下列行为：
（一）擅自设置、拆除、移动、涂改、遮挡、损毁地名标志；
（二）侵占、破坏地名标志；
（三）在地名标志上拴、挂物品；
（四）影响地名标志使用功能的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_fb58d434371f_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fb58d434371f_24 (x1 x2 x3 x4 : Bool) :
    check_fb58d434371f_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fb58d434371f_24, and_assoc]
example : (check_fb58d434371f_24 false false false false, check_fb58d434371f_24 false false false true, check_fb58d434371f_24 true false false false) =
    (false, true, true) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第二十五条　地名标志需要移动或者拆除的，应当征得地名标志的管理单位同意后，方可实施。
地名更名的，管理单位应当在更名批准之日起六十日内更换地名标志。
日数余量 · 「六十日内」
-/
def check_fb58d434371f_25 := remaining .day 60
theorem rule_fb58d434371f_25 (used : Nat) :
    (∃ r : Int, check_fb58d434371f_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_fb58d434371f_25 .day 59, check_fb58d434371f_25 .day 60, check_fb58d434371f_25 .day 61, check_fb58d434371f_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第三十七条　违反本条例第二十四条第一项、第二项规定的，由地名标志设置、管理部门责令改正，对责任人员处一千元以上五千元以下罚款。
违反本条例第二十四条第三项规定的，由地名标志设置、管理部门责令改正；拒不改正的，对责任人员处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fb58d434371f_37 := inBand 100000 500000
theorem rule_fb58d434371f_37 (fen : Nat) :
    check_fb58d434371f_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fb58d434371f_37 99999, check_fb58d434371f_37 100000, check_fb58d434371f_37 500000, check_fb58d434371f_37 500001) =
    (false, true, true, false) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第三十九条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_fb58d434371f_39 := reached 20251201
theorem rule_fb58d434371f_39 (d : Nat) (h : check_fb58d434371f_39 d) (later : Nat) (le : d ≤ later) :
    check_fb58d434371f_39 later := reached_later h le
example : ¬ check_fb58d434371f_39 20251130 ∧ check_fb58d434371f_39 20251201 := by
  unfold check_fb58d434371f_39 reached
  decide

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文
第二十六条　违反本条例第九条规定，有下列情形之一的，由县级以上地方人民政府责令采取相应措施予以纠正，并视情节轻重追究有关单位和个人的责任：
（一）地方志存在违反宪法、法律、法规规定内容的；
（二）篡改历史事实、杜撰历史事件的；
（三）要求地方志工作机构和编纂人员在地方志中作虚假记述的。
任一情形 · 「违反本条例第九条规定，有下列情形之一的，由县级以上地方人民政府责令采取相应措施予以纠正，并视情节轻重追究有关单位和个人的责任：」
-/
def check_d1b8ff1eb0d5_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d1b8ff1eb0d5_26 (x1 x2 x3 : Bool) :
    check_d1b8ff1eb0d5_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d1b8ff1eb0d5_26, and_assoc]
example : (check_d1b8ff1eb0d5_26 false false false, check_d1b8ff1eb0d5_26 false false true, check_d1b8ff1eb0d5_26 true false false) =
    (false, true, true) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文
第五十八条　违反本条例规定，有以下情形之一的，按照下列规定给予处罚：
（一）违反本条例第十一条第二款规定，擅自从事或者变相从事地方金融组织的业务活动的，责令停止经营，没收违法所得，并处五十万元以上一百万元以下的罚款，对相关责任人处一万元以上五万元以下的罚款。
（二）地方金融组织违反本条例第十八条、第十九条规定，未按照要求报送有关材料或者报告的，责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
（三）地方金融组织违反本条例第十八条规定，提供虚假材料的，处三万元以上三十万元以下的罚款。
（四）地方金融组织违反本条例第二十条第二项至第七项规定的，责令限期改正，没收违法所得，并处二十万元以上一百万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，由批准机关吊销相关金融业务许可证件或者取消相关金融业务经营资格。
（五）妨害地方金融监督管理部门履行职责，拒绝、阻碍地方金融监督管理部门依法采取监督管理和风险处置措施的，责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》予以处罚。
对前款规定的违法行为，法律、行政法规、部门规章已有处罚规定的，依照其规定。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_76758f2bcbd7_58 := inBand 50000000 100000000
theorem rule_76758f2bcbd7_58 (fen : Nat) :
    check_76758f2bcbd7_58 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_76758f2bcbd7_58 49999999, check_76758f2bcbd7_58 50000000, check_76758f2bcbd7_58 100000000, check_76758f2bcbd7_58 100000001) =
    (false, true, true, false) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文
第五十九条　地方金融组织未按照本条例第十二条、第十三条规定备案的，责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，责令停业整顿。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_76758f2bcbd7_59 := inBand 5000000 10000000
theorem rule_76758f2bcbd7_59 (fen : Nat) :
    check_76758f2bcbd7_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_76758f2bcbd7_59 4999999, check_76758f2bcbd7_59 5000000, check_76758f2bcbd7_59 10000000, check_76758f2bcbd7_59 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文
第六十条　地方金融组织违反本条例第十六条第一款、第二款规定，不履行金融消费者权益保护义务，损害金融消费者合法权益的，予以警告，责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_76758f2bcbd7_60 := inBand 500000 3000000
theorem rule_76758f2bcbd7_60 (fen : Nat) :
    check_76758f2bcbd7_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_76758f2bcbd7_60 499999, check_76758f2bcbd7_60 500000, check_76758f2bcbd7_60 3000000, check_76758f2bcbd7_60 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文
第四十条　违反本条例第十一条第二款规定，侵占、损毁、非法移动地质环境监测和保护设施及标志的，由县级以上地方人民政府自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，可以对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e47db444bd04_40 := inBand 50000 200000
theorem rule_e47db444bd04_40 (fen : Nat) :
    check_e47db444bd04_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e47db444bd04_40 49999, check_e47db444bd04_40 50000, check_e47db444bd04_40 200000, check_e47db444bd04_40 200001) =
    (false, true, true, false) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文
第四十二条　违反本条例第十七条规定，未履行矿山地质环境恢复和治理义务的，由县级以上地方人民政府自然资源主管部门责令限期改正，处以二万元以上十万元以下罚款；情节严重的，吊销采矿许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e47db444bd04_42 := inBand 2000000 10000000
theorem rule_e47db444bd04_42 (fen : Nat) :
    check_e47db444bd04_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e47db444bd04_42 1999999, check_e47db444bd04_42 2000000, check_e47db444bd04_42 10000000, check_e47db444bd04_42 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文
第四十三条　违反本条例第二十二条规定，有下列行为之一的，由县级以上地方人民政府自然资源主管部门责令立即停止违法行为，没收违法所得，并按照下列规定处以罚款：
（一）开山采石、露天采矿的，处以违法所得百分之十以上百分之五十以下罚款；违法所得无法计算或者没有违法所得的，处以五万元以上二十万元以下罚款；
（二）工程取土、设置固体废弃物堆放场所的，处以二万元以上十万元以下罚款；
（三）新建、扩建墓地的，对个人处以一千元以上五千元以下罚款，对单位处以二万元以上十万元以下罚款。
任一情形 · 「违反本条例第二十二条规定，有下列行为之一的，由县级以上地方人民政府自然资源主管部门责令立即停止违法行为，没收违法所得，并按照下列规定处以罚款：」
-/
def check_e47db444bd04_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e47db444bd04_43 (x1 x2 x3 : Bool) :
    check_e47db444bd04_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e47db444bd04_43, and_assoc]
example : (check_e47db444bd04_43 false false false, check_e47db444bd04_43 false false true, check_e47db444bd04_43 true false false) =
    (false, true, true) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文
第四十四条　违反本条例第二十四条规定，对被破坏的山体未进行修复治理的，由县级以上地方人民政府自然资源主管部门责令限期改正；逾期不改正的，处以五万元以上二十万元以下罚款，被破坏的山体由自然资源主管部门代为修复治理，所需费用由建设单位承担。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_e47db444bd04_44 := inBand 5000000 20000000
theorem rule_e47db444bd04_44 (fen : Nat) :
    check_e47db444bd04_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e47db444bd04_44 4999999, check_e47db444bd04_44 5000000, check_e47db444bd04_44 20000000, check_e47db444bd04_44 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文
第四十一条　用户发现结算水表损坏的，应当及时告知供水单位，供水单位应当在接到通知后三日内予以修复或者更换。结算水表损坏不能计量的，供水单位应当按照合同约定的方式估算水费；没有合同约定的，按照前十二个月平均月用水量估算水费。
日数余量 · 「三日内」
-/
def check_447d787a3cf1_41 := remaining .day 3
theorem rule_447d787a3cf1_41 (used : Nat) :
    (∃ r : Int, check_447d787a3cf1_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_447d787a3cf1_41 .day 2, check_447d787a3cf1_41 .day 3, check_447d787a3cf1_41 .day 4, check_447d787a3cf1_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文
第五十一条　违反本条例规定，有下列行为之一的，由城乡供水主管部门责令改正，并对单位处以三千元以上二万元以下罚款，对个人处以二百元以上一千元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）擅自在城乡公共供水管网系统上直接取水；
（二）擅自开启消火栓和消防防险装置取水；
（三）绕过结算水表接管取水；
（四）拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印；
（五）私装、改装、毁坏结算水表或者干扰结算水表正常计量。
对未经供水单位同意在供水设施上直接装泵抽水的处罚，依照国务院《供水条例》的规定执行。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_447d787a3cf1_51 := inBand 300000 2000000
theorem rule_447d787a3cf1_51 (fen : Nat) :
    check_447d787a3cf1_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_447d787a3cf1_51 299999, check_447d787a3cf1_51 300000, check_447d787a3cf1_51 2000000, check_447d787a3cf1_51 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第四十四条　  取得建设工程规划许可证、乡村建设规划许可证的建设工程开工前，建设单位或者个人应当向城市、县城乡规划主管部门申请验线，城乡规划主管部门应当在五个工作日内进行验线。未经验线，不得开工。农村集体土地上的农村村民自建住房的规划验线，城乡规划主管部门可以委托乡、镇人民政府进行。
工作日数余量 · 「五个工作日内」
-/
def check_29cc7912d1b1_44 := remaining .workday 5
theorem rule_29cc7912d1b1_44 (used : Nat) :
    (∃ r : Int, check_29cc7912d1b1_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_29cc7912d1b1_44 .workday 4, check_29cc7912d1b1_44 .workday 5, check_29cc7912d1b1_44 .workday 6, check_29cc7912d1b1_44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第六十四条　  未经验线，建设单位或者个人擅自开工的，由城乡规划主管部门责令停止建设，限期改正，可以处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_29cc7912d1b1_64 := inBand 100000 500000
theorem rule_29cc7912d1b1_64 (fen : Nat) :
    check_29cc7912d1b1_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_29cc7912d1b1_64 99999, check_29cc7912d1b1_64 100000, check_29cc7912d1b1_64 500000, check_29cc7912d1b1_64 500001) =
    (false, true, true, false) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第六十三条　违反本条例规定，有下列行为之一，影响市容的，由设区的市、县（市、区）城市管理主管部门按照下列规定处理：
（一）在主要街道两侧和重点地区的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品的，责令限期改正、采取补救措施；逾期不改正的，给予警告，并可以对单位处二百元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
（二）井盖等设施丢失、破损或者移位，所有人或者管理人未立即设立警示标志、护栏或者其他临时防护设施，或者未及时补装、更换、正位的，责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
（三）擅自在街道两侧和公共场地堆放物料的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
（四）擅自在街道两侧和公共场地搭建临时性建（构）筑物或者其他设施的，责令限期改正；逾期不改正的，对单位处五千元以上五万元以下罚款，对个人处五百元以上五千元以下罚款。
（五）在道路、公共广场和其他公共场地的护栏、杆线、树木、绿篱等处晾晒衣物、吊挂物品的，责令改正；拒不改正的，给予警告，并可以对单位处一百元以上一千元以下罚款，对个人处五十元以上二百元以下罚款。
（六）擅自占用道路、公共广场、人行过街桥、人行地下通道以及其他公共场地摆摊设点的，责令停止违法行为；继续违法经营的，可以依法扣押涉案的物品及其装盛器具，处二十元以上二百元以下罚款；擅自占用道路在货运车辆上兜售物品的，处五百元以上五千元以下罚款。依法决定实施扣押的，应当履行法定程序，制作并当场交付扣押决定书和清单。
（七）擅自超出门窗、外墙进行店外占道经营、作业或者展示商品的，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
（八）运输散装、流体物料的车辆，未采取密闭或者其他措施防止物料泄漏、遗撒的，责令改正、采取补救措施，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。车轮带泥行驶的，处二百元以上一千元以下罚款。
（九）互联网租赁车辆运营企业未按照规定有序投放车辆、实施跟踪管理和日常养护，或者未及时回收故障、破损、废弃车辆，影响市容环卫的，责令限期改正；逾期不改正的，可以处五千元以上五万元以下罚款。
（十）户外广告设施、户外招牌设施出现损毁、污染，未及时修复、更换、清洗或者拆除的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
（十一）在建（构）筑物或者其他设施以及树木、地面上涂写、刻画，或者未经批准在建（构）筑物、其他设施上张挂、张贴宣传品等的，责令限期改正、采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款，其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_1761c1f1f33c_63 := inBand 2000 20000
theorem rule_1761c1f1f33c_63 (fen : Nat) :
    check_1761c1f1f33c_63 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_1761c1f1f33c_63 1999, check_1761c1f1f33c_63 2000, check_1761c1f1f33c_63 20000, check_1761c1f1f33c_63 20001) =
    (false, true, true, false) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第六十四条　违反本条例规定，有下列行为之一，影响环境卫生的，由设区的市、县（市、区）城市管理主管部门按照下列规定处理：
（一）未按照有关规定和标准配套建设环境卫生设施的，责令限期改正，处应建配套设施工程造价一倍以上两倍以下罚款。
（二）环境卫生设施的管理单位和使用单位未做好环境卫生设施的维修、养护工作，导致其无法正常使用的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
（三）损坏环境卫生设施及其附属设施，随意占用、迁移环境卫生设施、改变其用途，或者擅自关闭、闲置或者拆除环境卫生设施的，责令限期改正、采取补救措施，可以处五百元以上五千元以下罚款。其中，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，依照《中华人民共和国生态环境法典》的规定处理。
（四）停工场地不及时整理或者竣工后不及时清理、平整场地的，责令限期改正、采取补救措施；逾期不改正的，给予警告，可以处一千元以上一万元以下罚款。
（五）从事车辆清洗、修理以及废品收购、废弃物接纳未保持经营场所和周围环境卫生整洁的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
（六）饲养宠物、信鸽或者投喂犬、猫等动物，未保持环境整洁的，责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
（七）随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、饮料罐、塑料袋等，乱倒污水、粪便，或者乱弃动物尸体的，责令改正、采取补救措施，可以给予警告，并可以处二十元以上二百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1761c1f1f33c_64 := inBand 100000 1000000
theorem rule_1761c1f1f33c_64 (fen : Nat) :
    check_1761c1f1f33c_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1761c1f1f33c_64 99999, check_1761c1f1f33c_64 100000, check_1761c1f1f33c_64 1000000, check_1761c1f1f33c_64 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第六十五条　违反本条例垃圾分类管理规定，有下列行为之一的，由设区的市、县（市、区）城市管理主管部门按照下列规定处理：
（一）未按照要求设置生活垃圾分类收集设施设备的，责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
（二）未在指定的地点分类投放生活垃圾的，责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处二十元以上二百元以下罚款。
（三）餐厨垃圾产生单位未将餐厨垃圾单独存放的，责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
（四）未按照规定将园林绿化垃圾单独分类、存放的，责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
（五）将已分类的垃圾混合收集、混合运输的，责令改正，处五千元以上五万元以下罚款。其中，混合收集、混合运输的垃圾属于性质不相容的危险废物的，依照《中华人民共和国生态环境法典》的规定处理。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1761c1f1f33c_65 := inBand 5000000 50000000
theorem rule_1761c1f1f33c_65 (fen : Nat) :
    check_1761c1f1f33c_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1761c1f1f33c_65 4999999, check_1761c1f1f33c_65 5000000, check_1761c1f1f33c_65 50000000, check_1761c1f1f33c_65 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第十三条　预售商品房的，应当符合下列条件：
（一）房地产开发企业具有法人营业执照和房地产开发企业资质证书；
（二）已交付全部土地使用权出让金，取得国有土地使用权证书；
（三）持有建设工程规划许可证和施工许可证；
（四）按提供预售的商品房计算，投入开发建设的资金达到工程建设总投资的百分之二十五以上，并已经确定施工进度和竣工交付日期。
房地产开发企业进行商品房预售，应当持前款规定的证明文件、工程施工合同、预售商品房分层平面图、商品房预售方案，向房产管理部门申请办理商品房预售登记。房产管理部门应当自收到商品房预售申请之日起十日内，作出同意或者不同意预售的答复。同意预售的，应当核发商品房预售许可证；不同意预售的，应当说明理由。
未取得商品房预售许可证的，不得预售商品房。
房产管理部门应当定期公布商品房预售许可证发放信息，并免费提供查询服务。
日数余量 · 「自收到商品房预售申请之日起十日内」
-/
def check_6f9de4c4238f_13 := remaining .day 10
theorem rule_6f9de4c4238f_13 (used : Nat) :
    (∃ r : Int, check_6f9de4c4238f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6f9de4c4238f_13 .day 9, check_6f9de4c4238f_13 .day 10, check_6f9de4c4238f_13 .day 11, check_6f9de4c4238f_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第十四条　商品房预售人与预购人应当依法签订商品房预售合同。
商品房预售人应当在预售合同签订后三十日内，持预售合同向房地产所在地的市、县（市）房产管理部门和自然资源部门登记备案，受理部门应当在一个工作日内予以登记。
日数余量 · 「三十日内」
-/
def check_6f9de4c4238f_14 := remaining .day 30
theorem rule_6f9de4c4238f_14 (used : Nat) :
    (∃ r : Int, check_6f9de4c4238f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f9de4c4238f_14 .day 29, check_6f9de4c4238f_14 .day 30, check_6f9de4c4238f_14 .day 31, check_6f9de4c4238f_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第二十二条　房地产抵押，应当按照下列程序办理：
（一）房地产抵押人和抵押权人签订书面抵押合同；
（二）当事人在合同签订后，依法申请办理不动产抵押登记；
（三）不动产登记机构应当在受理房地产抵押物登记申请之日起五个工作日内，对符合规定的，核准抵押物登记并颁发房屋他项权证书或者抵押物登记证明；对不符合规定的，不予核准登记，并书面通知申请人，说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_6f9de4c4238f_22 := remaining .workday 5
theorem rule_6f9de4c4238f_22 (used : Nat) :
    (∃ r : Int, check_6f9de4c4238f_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6f9de4c4238f_22 .workday 4, check_6f9de4c4238f_22 .workday 5, check_6f9de4c4238f_22 .workday 6, check_6f9de4c4238f_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第二十七条　抵押合同发生变更或者抵押关系终止的，抵押人和抵押权人应当在变更或者终止之日起十五日内到原登记机关办理变更或者注销登记。
日数余量 · 「十五日内」
-/
def check_6f9de4c4238f_27 := remaining .day 15
theorem rule_6f9de4c4238f_27 (used : Nat) :
    (∃ r : Int, check_6f9de4c4238f_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6f9de4c4238f_27 .day 14, check_6f9de4c4238f_27 .day 15, check_6f9de4c4238f_27 .day 16, check_6f9de4c4238f_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第二十九条　有下列情形之一的房屋，不得出租：
（一）已建成的房屋无房地产权证书或者房屋所有权证的；
（二）共有房屋未取得其他共有人书面同意的；
（三）依法被查封的；
（四）经鉴定属于危险房屋不能继续使用的；
（五）改变房屋用途，依法须经有关部门批准而未经批准的；
（六）法律、法规禁止出租的其他情形。
任一情形 · 「有下列情形之一的房屋，不得出租：」
-/
def check_6f9de4c4238f_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6f9de4c4238f_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6f9de4c4238f_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6f9de4c4238f_29, and_assoc]
example : (check_6f9de4c4238f_29 false false false false false false, check_6f9de4c4238f_29 false false false false false true, check_6f9de4c4238f_29 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第三十二条　房屋租赁合同当事人应当在签订合同后三十日内，持房地产权证书或者房屋所有权证书、房屋租赁合同和当事人合法证明，向市、县（市）房产管理部门申请登记备案，受理部门应当在三个工作日内予以办理，当事人要求出具备案登记证明的，房产管理部门应当出具。
日数余量 · 「三十日内」
-/
def check_6f9de4c4238f_32 := remaining .day 30
theorem rule_6f9de4c4238f_32 (used : Nat) :
    (∃ r : Int, check_6f9de4c4238f_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f9de4c4238f_32 .day 29, check_6f9de4c4238f_32 .day 30, check_6f9de4c4238f_32 .day 31, check_6f9de4c4238f_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第三十六条　房地产中介服务机构的执业人员承办业务由其所在中介服务机构统一受理，并与委托人签订书面委托合同。
房地产中介服务机构及其执业人员在房地产中介服务活动中不得有下列行为：
（一）索取、收受委托合同以外的酬金或者其他财物，或者利用工作之便牟取其他不正当利益；
（二）允许他人以自己的名义从事房地产中介业务；
（三）同时在两个或者两个以上的房地产中介服务机构执行业务；
（四）与一方当事人串通，损害另一方当事人的利益；
（五）法律、法规禁止的其他行为。
禁止行为 · 「房地产中介服务机构及其执业人员在房地产中介服务活动中不得有下列行为：」
-/
def check_6f9de4c4238f_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6f9de4c4238f_36 (x1 x2 x3 x4 x5 : Bool) :
    check_6f9de4c4238f_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6f9de4c4238f_36, and_assoc]
example : (check_6f9de4c4238f_36 false false false false false, check_6f9de4c4238f_36 false false false false true, check_6f9de4c4238f_36 true false false false false) =
    (false, true, true) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第四十条　违反本条例规定，出租不能继续使用的危险房屋的，由市、县（市）房产管理部门责令改正，没收违法所得，并可处以五百元以上二千元以下的罚款；造成人身、财产损害的，依法承担赔偿责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_6f9de4c4238f_40 := inBand 50000 200000
theorem rule_6f9de4c4238f_40 (fen : Nat) :
    check_6f9de4c4238f_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6f9de4c4238f_40 49999, check_6f9de4c4238f_40 50000, check_6f9de4c4238f_40 200000, check_6f9de4c4238f_40 200001) =
    (false, true, true, false) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第四十一条　违反本条例规定，擅自将在建高层建筑已建成的部分出租的，由市、县（市）住房城乡建设部门责令改正，没收违法所得；情节严重的，并处以三千元以上十万元以下的罚款。
罚款区间 · 「三千元以上十万元以下的罚款」
-/
def check_6f9de4c4238f_41 := inBand 300000 10000000
theorem rule_6f9de4c4238f_41 (fen : Nat) :
    check_6f9de4c4238f_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 9700000 :=
  offset_iff 300000 10000000 fen (by decide)
example : (check_6f9de4c4238f_41 299999, check_6f9de4c4238f_41 300000, check_6f9de4c4238f_41 10000000, check_6f9de4c4238f_41 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文
第二十五条　对不服从公共绿地管理单位管理的商业、服务摊点，由城市人民政府建设（园林）行政主管部门给予警告，可以并处一千元以上五千元以下的罚款；情节严重的，可以提请市场监督管理部门吊销营业执照。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_bb839f39828d_25 := inBand 100000 500000
theorem rule_bb839f39828d_25 (fen : Nat) :
    check_bb839f39828d_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bb839f39828d_25 99999, check_bb839f39828d_25 100000, check_bb839f39828d_25 500000, check_bb839f39828d_25 500001) =
    (false, true, true, false) := by decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文
第五十八条　违反本条例规定，基层医疗卫生人员在执业活动中有下列行为之一的，由县（市、区）卫生健康部门责令改正，给予警告，没收违法所得，并处一万元以上三万元以下的罚款；情节严重的，责令暂停六个月以上一年以下执业活动，直至吊销相关执业证书：
（一）泄露服务对象隐私或者个人信息；
（二）利用职务之便，索要、非法收受财物或者牟取其他不正当利益；
（三）未按照规范使用麻醉药品、医疗用毒性药品、精神药品、放射性药品等；
（四）出具虚假医学证明文件，或者未经亲自诊查、调查，签署诊断、治疗、流行病学或者有关出生、死亡等证明文件；
（五）隐匿、伪造、篡改或者擅自销毁病历等医学文书以及有关资料。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_cbe0ac9e59a3_58 := inBand 1000000 3000000
theorem rule_cbe0ac9e59a3_58 (fen : Nat) :
    check_cbe0ac9e59a3_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cbe0ac9e59a3_58 999999, check_cbe0ac9e59a3_58 1000000, check_cbe0ac9e59a3_58 3000000, check_cbe0ac9e59a3_58 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文
第二十一条　基本农田保护区内禁止下列行为：
（一）建房、建厂、建窑、建坟、采矿、采石、挖砂、取土、开挖鱼塘、堆放固体废弃物和发展林果业；
（二）弃耕、抛荒和破坏地力；
（三）向基本农田保护区排放污染物；
（四）其他破坏基本农田的行为。
禁止行为 · 「基本农田保护区内禁止下列行为：」
-/
def check_34af40edb745_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_34af40edb745_21 (x1 x2 x3 x4 : Bool) :
    check_34af40edb745_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_34af40edb745_21, and_assoc]
example : (check_34af40edb745_21 false false false false, check_34af40edb745_21 false false false true, check_34af40edb745_21 true false false false) =
    (false, true, true) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第七十四条　违反本条例第二十一条规定，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，可以责令限制生产、停产整治：
（一）实行排污许可管理的排污单位未按照规定监测大气污染物排放情况、保存或者公开监测数据等信息；
（二）实行排污许可重点管理的排污单位未按照规定安装、使用、维护大气污染物排放自动监测设备，或者未按照规定与生态环境主管部门的监控设备联网，并保证监测设备正常运行。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_30fd59594ff7_74 := inBand 2000000 20000000
theorem rule_30fd59594ff7_74 (fen : Nat) :
    check_30fd59594ff7_74 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_30fd59594ff7_74 1999999, check_30fd59594ff7_74 2000000, check_30fd59594ff7_74 20000000, check_30fd59594ff7_74 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
