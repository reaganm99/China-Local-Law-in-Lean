import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文
第四十二条　市、县（区）人民政府不动产登记机构应当加强与住房城乡建设等部门和税务机关的协同配合，推动交易、纳税、登记等事项全程网办、一窗受理、并行办理，实现不动产转移登记与水、电、气、暖等事项过户同步办理。
鼓励在金融机构、公积金管理中心等场所设立不动产登记便民服务办理点，提供办理不动产抵押权登记等服务。
不动产抵押权登记应当在一个工作日内办结。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f0e7b01964831b91c19fc := remaining .workday 1
theorem rule_ff808181927f0e7b01964831b91c19fc (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01964831b91c19fc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f0e7b01964831b91c19fc .workday 0, left_ff808181927f0e7b01964831b91c19fc .workday 1, left_ff808181927f0e7b01964831b91c19fc .workday 2, left_ff808181927f0e7b01964831b91c19fc .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文
第三十九条　违反本条例规定，供热企业有下列行为之一的，由供热主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下罚款，有违法所得的，没收违法所得：
（一）具备供热能力而拒绝向其供热范围内符合集中供热条件的用户实施供热的；
（二）擅自超出供热范围发展用户的。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_ff8081818793dad60187977a62601d59 := inBand 3000000 30000000
theorem rule_ff8081818793dad60187977a62601d59 (fen : Nat) :
    fine_ff8081818793dad60187977a62601d59 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff8081818793dad60187977a62601d59 2999999, fine_ff8081818793dad60187977a62601d59 3000000, fine_ff8081818793dad60187977a62601d59 30000000, fine_ff8081818793dad60187977a62601d59 30000001) =
    (false, true, true, false) := by decide

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文
第六十九条　违反本条例规定，擅自改变依法规划建设或者配置的养老服务设施使用性质的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817e008eb5017e0a4af6642688 := inBand 5000000 10000000
theorem rule_ff8081817e008eb5017e0a4af6642688 (fen : Nat) :
    fine_ff8081817e008eb5017e0a4af6642688 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817e008eb5017e0a4af6642688 4999999, fine_ff8081817e008eb5017e0a4af6642688 5000000, fine_ff8081817e008eb5017e0a4af6642688 10000000, fine_ff8081817e008eb5017e0a4af6642688 10000001) =
    (false, true, true, false) := by decide

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文
第七条　消费者自购买预付卡之日起七日内未兑付商品或者服务的，除双方另有约定外，有权要求经营者退卡，经营者应当自消费者要求退卡之日起五日内一次性全额退还预付款；消费者因购买预付卡获得的赠品或者赠送的服务，应当退回或者支付合理的价款。
期限余量 · 「自消费者要求退卡之日起五日内」
-/
def left_ff808181927f0e7b0195132367fe1e5b := remaining .day 5
theorem rule_ff808181927f0e7b0195132367fe1e5b (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0195132367fe1e5b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f0e7b0195132367fe1e5b .day 4, left_ff808181927f0e7b0195132367fe1e5b .day 5, left_ff808181927f0e7b0195132367fe1e5b .day 6, left_ff808181927f0e7b0195132367fe1e5b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文
第五十六条　任何单位和个人都有权举报、控告违反城乡规划的行为。城乡规划主管部门或者其他有关部门应当自接到举报、控告之日起七个工作日内作出是否受理的决定，并在六十日内作出处理决定。
接受举报、控告的部门，应当为举报人、控告人保密。
期限余量 · 「自接到举报、控告之日起七个工作日内」
-/
def left_4028abcc61277793016127d6ea5815dd := remaining .workday 7
theorem rule_4028abcc61277793016127d6ea5815dd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d6ea5815dd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016127d6ea5815dd .workday 6, left_4028abcc61277793016127d6ea5815dd .workday 7, left_4028abcc61277793016127d6ea5815dd .workday 8, left_4028abcc61277793016127d6ea5815dd .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第十八条　电力、有线电视、通信等各类管线、杆体、箱体的设置，应当规范、安全、有序，标明产权单位，并符合城镇容貌标准。
因线路改造废弃的管线、杆体、箱体等设施，产权单位应当自线路改造完成之日起十五日内拆除并清理完毕。
期限余量 · 「自线路改造完成之日起十五日内」
-/
def left_ff80808177e75f880177ec8c488906f5 := remaining .day 15
theorem rule_ff80808177e75f880177ec8c488906f5 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880177ec8c488906f5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808177e75f880177ec8c488906f5 .day 14, left_ff80808177e75f880177ec8c488906f5 .day 15, left_ff80808177e75f880177ec8c488906f5 .day 16, left_ff80808177e75f880177ec8c488906f5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文
第四十一条　违反本条例规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由城市管理主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0241bbf5d7f79 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a0241bbf5d7f79 (fen : Nat) :
    fine_ff8081819ff54a6401a0241bbf5d7f79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0241bbf5d7f79 999999, fine_ff8081819ff54a6401a0241bbf5d7f79 1000000, fine_ff8081819ff54a6401a0241bbf5d7f79 10000000, fine_ff8081819ff54a6401a0241bbf5d7f79 10000001) =
    (false, true, true, false) := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第四十七条　违反本条例规定，城镇道路两侧的经营者超出门窗、外墙摆卖商品或者从事维修、清洗等经营活动的，由城市管理主管部门责令改正，可以对个人处二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a0241e87a86a91 := inBand 50000 200000
theorem rule_ff8081819ff541ea01a0241e87a86a91 (fen : Nat) :
    fine_ff8081819ff541ea01a0241e87a86a91 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a0241e87a86a91 49999, fine_ff8081819ff541ea01a0241e87a86a91 50000, fine_ff8081819ff541ea01a0241e87a86a91 200000, fine_ff8081819ff541ea01a0241e87a86a91 200001) =
    (false, true, true, false) := by decide

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文
第三十一条　村民委员会应当实行村务公开制度，通过村务公开栏、手机应用程序等便于村民知晓的方式落实村级事务公开。
村民对公开事项存有疑义的，可以向村民委员会提出查询要求，村民委员会应当为村民查询提供便利并作出解释；村民也可以向乡镇人民政府、街道办事处或者县（区）人民政府及其有关部门反映，有关人民政府或者主管部门应当在三十日内调查核实，并予以答复。
期限余量 · 「三十日内」
-/
def left_ff8081817e008c43017e0a4d5cea24e8 := remaining .day 30
theorem rule_ff8081817e008c43017e0a4d5cea24e8 (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e0a4d5cea24e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008c43017e0a4d5cea24e8 .day 29, left_ff8081817e008c43017e0a4d5cea24e8 .day 30, left_ff8081817e008c43017e0a4d5cea24e8 .day 31, left_ff8081817e008c43017e0a4d5cea24e8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文
第十八条　违反本条例规定，在禁止燃放烟花爆竹的区域、地点和限制燃放烟花爆竹区域的禁止燃放时间内，从事庆典、婚庆、殡仪、宴席等服务的单位或者个人，为服务对象提供燃放烟花爆竹相关服务的，由公安机关责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080816fbc57c1017075c612207c6d := inBand 100000 500000
theorem rule_ff8080816fbc57c1017075c612207c6d (fen : Nat) :
    fine_ff8080816fbc57c1017075c612207c6d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816fbc57c1017075c612207c6d 99999, fine_ff8080816fbc57c1017075c612207c6d 100000, fine_ff8080816fbc57c1017075c612207c6d 500000, fine_ff8080816fbc57c1017075c612207c6d 500001) =
    (false, true, true, false) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第四十三条　违反本条例规定，建设单位有下列情形之一的，由住房城乡建设部门给予处罚：
（一）违反本条例第三十三条第二款规定，对业主、物业使用人要求承租车位、车库，建设单位拒绝出租的，责令限期改正；逾期未改正的，处五万元以上十万元以下的罚款；
（二）违反本条例第三十三条第四款规定，未将物业服务区域内用于出售、附赠或者出租的车位、车库的数量予以明确并公示的，责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818191504445019153e10ae90490 := inBand 1000000 5000000
theorem rule_ff80818191504445019153e10ae90490 (fen : Nat) :
    fine_ff80818191504445019153e10ae90490 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191504445019153e10ae90490 999999, fine_ff80818191504445019153e10ae90490 1000000, fine_ff80818191504445019153e10ae90490 5000000, fine_ff80818191504445019153e10ae90490 5000001) =
    (false, true, true, false) := by decide

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文
第三十八条　违反本条例规定，血站、医疗机构未履行献血者信息保密义务，造成信息泄露的，由卫生主管部门处一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_2c90e5ba692e7f82016979e5c96c6275 := inBand 100000 1000000
theorem rule_2c90e5ba692e7f82016979e5c96c6275 (fen : Nat) :
    fine_2c90e5ba692e7f82016979e5c96c6275 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5ba692e7f82016979e5c96c6275 99999, fine_2c90e5ba692e7f82016979e5c96c6275 100000, fine_2c90e5ba692e7f82016979e5c96c6275 1000000, fine_2c90e5ba692e7f82016979e5c96c6275 1000001) =
    (false, true, true, false) := by decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文
第四十条　违反本条例第三十四条、第三十五条规定的，由发展改革部门责令停止违法行为或者责令改正；拒不停止违法行为或者改正的，对个人处一千元以上一万元以下的罚款，对单位处五千元以上一万元以下的罚款。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181927f0e7b019513209e361e31 := inBand 100000 1000000
theorem rule_ff808181927f0e7b019513209e361e31 (fen : Nat) :
    fine_ff808181927f0e7b019513209e361e31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b019513209e361e31 99999, fine_ff808181927f0e7b019513209e361e31 100000, fine_ff808181927f0e7b019513209e361e31 1000000, fine_ff808181927f0e7b019513209e361e31 1000001) =
    (false, true, true, false) := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第五十一条　违反本条例规定，在红色文化物质资源保护单位保护范围内张贴商业广告或者刻划、涂污的，由文化和旅游主管部门给予警告，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8080817321d55601732d695421099d := inBand 20000 100000
theorem rule_ff8080817321d55601732d695421099d (fen : Nat) :
    fine_ff8080817321d55601732d695421099d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8080817321d55601732d695421099d 19999, fine_ff8080817321d55601732d695421099d 20000, fine_ff8080817321d55601732d695421099d 100000, fine_ff8080817321d55601732d695421099d 100001) =
    (false, true, true, false) := by decide

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文
第六十一条　违反本条例规定，擅自在农村村庄内的建筑物、构筑物外墙或者公共设施上喷涂、张贴经营性广告的，由环境卫生主管部门责令限期改正；逾期不改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a0241cf8826194 := inBand 10000 50000
theorem rule_ff8081819ff54ab801a0241cf8826194 (fen : Nat) :
    fine_ff8081819ff54ab801a0241cf8826194 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a0241cf8826194 9999, fine_ff8081819ff54ab801a0241cf8826194 10000, fine_ff8081819ff54ab801a0241cf8826194 50000, fine_ff8081819ff54ab801a0241cf8826194 50001) =
    (false, true, true, false) := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文
第三十七条　蒙山风景名胜区管理机构应当公布投诉电话、设立投诉点，受理公众对重点保护区管理和服务的投诉。对公众投诉，能够当场处理的，应当当场作出处理决定；不能当场处理的，应当在三个工作日内作出是否受理的决定。决定受理的，应当自接到投诉之日起四十五日内作出处理决定，情况复杂的，经蒙山风景名胜区管理机构负责人批准，可以延长三十日作出处理决定，并回复投诉者；决定不予受理的，应当向投诉者说明理由。属于有关部门处理的事项，应当在三个工作日内移交，并告知投诉者。
期限余量 · 「自接到投诉之日起四十五日内」
-/
def left_ff8081819ff541ea01a0241dbb6e6a8f := remaining .day 45
theorem rule_ff8081819ff541ea01a0241dbb6e6a8f (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0241dbb6e6a8f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_ff8081819ff541ea01a0241dbb6e6a8f .day 44, left_ff8081819ff541ea01a0241dbb6e6a8f .day 45, left_ff8081819ff541ea01a0241dbb6e6a8f .day 46, left_ff8081819ff541ea01a0241dbb6e6a8f .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文
第三十一条　违反本条例规定，在饮用水水源保护区内从事围网、网箱养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a0241f332f6a93 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a0241f332f6a93 (fen : Nat) :
    fine_ff8081819ff541ea01a0241f332f6a93 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0241f332f6a93 1999999, fine_ff8081819ff541ea01a0241f332f6a93 2000000, fine_ff8081819ff541ea01a0241f332f6a93 10000000, fine_ff8081819ff541ea01a0241f332f6a93 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
