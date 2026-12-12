import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文
第十三条　中小学、幼儿园建设项目竣工验收时应当有勘察、设计、施工、工程监理等相关单位和教育、防震减灾、城乡规划、建设等相关行政主管部门参加。
由国家投资建设的中小学、幼儿园验收合格后，应当及时办理国有土地使用权证和产权证。开发建设单位应当在竣工验收结束之日起90日内，将所建中小学、幼儿园及其土地权属证件、产权证件和有关建设资料交付属地县（市、区）教育行政主管部门管理。
不得改变新建小区配套建设的中小学、幼儿园场地校舍的教育用途，工程验收合格后一年内应当用于办学。
开发建设单位和小区业主可以将其拥有产权的中小学、幼儿园捐赠或者委托教育行政主管部门组织办学。
期限余量 · 「90日内」
-/
def left_4028abcc61277793016127d2de191219 := remaining .day 90
theorem rule_4028abcc61277793016127d2de191219 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d2de191219 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc61277793016127d2de191219 .day 89, left_4028abcc61277793016127d2de191219 .day 90, left_4028abcc61277793016127d2de191219 .day 91, left_4028abcc61277793016127d2de191219 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文
第四十五条　市人民代表大会及其常务委员会通过的地方性法规，自通过之日起30日内，由常务委员会报请省人民代表大会常务委员会批准。
报请批准时应当提交报请批准的书面报告、法规文本以及草案的说明、审议意见报告、审议结果报告。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181927f1276019655f57d60486f := remaining .day 30
theorem rule_ff808181927f1276019655f57d60486f (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019655f57d60486f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019655f57d60486f .day 29, left_ff808181927f1276019655f57d60486f .day 30, left_ff808181927f1276019655f57d60486f .day 31, left_ff808181927f1276019655f57d60486f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文
第三十三条　公共汽车客运管理机构和公共汽车客运经营者应当建立投诉受理制度，接受社会监督。
公共汽车客运管理机构和公共汽车客运经营者应当自受理投诉之日起3日内作出答复或者处理。
期限余量 · 「自受理投诉之日起3日内」
-/
def left_4028abcc61277793016127d7e4df16dd := remaining .day 3
theorem rule_4028abcc61277793016127d7e4df16dd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d7e4df16dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127d7e4df16dd .day 2, left_4028abcc61277793016127d7e4df16dd .day 3, left_4028abcc61277793016127d7e4df16dd .day 4, left_4028abcc61277793016127d7e4df16dd .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文
第二十条　违反本条例第八条第二、四款规定的，由城市管理综合行政执法部门责令限期改正；逾期不改正的，处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127d7e93416e2 := inBand 500000 2000000
theorem rule_4028abcc61277793016127d7e93416e2 (fen : Nat) :
    fine_4028abcc61277793016127d7e93416e2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127d7e93416e2 499999, fine_4028abcc61277793016127d7e93416e2 500000, fine_4028abcc61277793016127d7e93416e2 2000000, fine_4028abcc61277793016127d7e93416e2 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文
第三十三条　违反本条例第十九条规定的，由农业（畜牧）、工商行政管理部门予以取缔，没收违法所得，并处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127e3d47722de := inBand 500000 1000000
theorem rule_4028abcc61277793016127e3d47722de (fen : Nat) :
    fine_4028abcc61277793016127e3d47722de fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127e3d47722de 499999, fine_4028abcc61277793016127e3d47722de 500000, fine_4028abcc61277793016127e3d47722de 1000000, fine_4028abcc61277793016127e3d47722de 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文
第四十六条　设立养老服务机构和养老服务组织，应当按照规定办理相应的登记和备案手续。
对已备案的养老服务机构，民政部门应当自备案之日起20个工作日内进行现场检查，并核实备案信息；对未备案的养老服务机构，民政部门应当自发现其提供服务或者收住老年人之日起20个工作日内进行现场检查，并督促其及时备案。
期限余量 · 「自发现其提供服务或者收住老年人之日起20个工作日内」
-/
def left_ff8081817e008c43017e058f62be131e := remaining .workday 20
theorem rule_ff8081817e008c43017e058f62be131e (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e058f62be131e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817e008c43017e058f62be131e .workday 19, left_ff8081817e008c43017e058f62be131e .workday 20, left_ff8081817e008c43017e058f62be131e .workday 21, left_ff8081817e008c43017e058f62be131e .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文
第三十二条　违反本条例第二十八条规定，再生资源回收经营者未按规定上报再生资源回收统计情况的，由商务行政管理部门责令限期改正；逾期不改正的，处以100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13d1e75fd29e0 := inBand 10000 50000
theorem rule_ff808181a0bc9b0a01a13d1e75fd29e0 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13d1e75fd29e0 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13d1e75fd29e0 9999, fine_ff808181a0bc9b0a01a13d1e75fd29e0 10000, fine_ff808181a0bc9b0a01a13d1e75fd29e0 50000, fine_ff808181a0bc9b0a01a13d1e75fd29e0 50001) =
    (false, true, true, false) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文
第四十条　违反本条例第二十六条第六项规定的，由所在地县（市、区）人民政府相关行政主管部门责令限期改正，恢复原状；逾期不改正的，由所在地县（市、区）人民政府依法拆除，由城市管理行政主管部门并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff80808171b9f1300171e802c78c0f6d := inBand 1000000 10000000
theorem rule_ff80808171b9f1300171e802c78c0f6d (fen : Nat) :
    fine_ff80808171b9f1300171e802c78c0f6d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808171b9f1300171e802c78c0f6d 999999, fine_ff80808171b9f1300171e802c78c0f6d 1000000, fine_ff80808171b9f1300171e802c78c0f6d 10000000, fine_ff80808171b9f1300171e802c78c0f6d 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文
第二十一条　经批准的发展规划，除涉及国家秘密外，应当在十五个工作日内向社会公布。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc61277793016127d7dc3d16d3 := remaining .workday 15
theorem rule_4028abcc61277793016127d7dc3d16d3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d7dc3d16d3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127d7dc3d16d3 .workday 14, left_4028abcc61277793016127d7dc3d16d3 .workday 15, left_4028abcc61277793016127d7dc3d16d3 .workday 16, left_4028abcc61277793016127d7dc3d16d3 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文
第二十五条　城乡规划主管部门应当自受理规划许可申请之日起7个工作日内审查完毕。符合城乡规划的，核发相关许可证件；不符合城乡规划的，不得核发相关许可证件，但应当书面答复申请人，并说明理由。
建设项目选址意见书、建设工程规划许可证的有效期限为一年；建设用地规划许可证、乡村建设规划许可证的有效期限为二年。确需延长的，建设单位或者个人应当在有效期届满30日前向城乡规划主管部门提出申请。经批准后，可以延续一次，延长期限不得超过一年。
期限余量 · 「自受理规划许可申请之日起7个工作日内」
-/
def left_4028abcc612777930161282d25cb705a := remaining .workday 7
theorem rule_4028abcc612777930161282d25cb705a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282d25cb705a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc612777930161282d25cb705a .workday 6, left_4028abcc612777930161282d25cb705a .workday 7, left_4028abcc612777930161282d25cb705a .workday 8, left_4028abcc612777930161282d25cb705a .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文
第四十一条　城市供水工程未按国家规定的技术标准和规范进行设计或者施工的，由城市供水用水行政主管部门责令停止违法行为，可以处以3万元以上10万元以下的罚款；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予行政处分。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def fine_ff8081817d99878a017dc15587cf668b := inBand 3000000 10000000
theorem rule_ff8081817d99878a017dc15587cf668b (fen : Nat) :
    fine_ff8081817d99878a017dc15587cf668b fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081817d99878a017dc15587cf668b 2999999, fine_ff8081817d99878a017dc15587cf668b 3000000, fine_ff8081817d99878a017dc15587cf668b 10000000, fine_ff8081817d99878a017dc15587cf668b 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文
第三十七条　违反本条例第二十二条规定的，由城市管理综合执法部门责令改正；拒不改正的，处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127d9432d1828 := inBand 500000 2000000
theorem rule_4028abcc61277793016127d9432d1828 (fen : Nat) :
    fine_4028abcc61277793016127d9432d1828 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127d9432d1828 499999, fine_4028abcc61277793016127d9432d1828 500000, fine_4028abcc61277793016127d9432d1828 2000000, fine_4028abcc61277793016127d9432d1828 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文
第十五条　城市临街建筑门头（面）装修施工，应当经所在地的城市管理部门审批。
违反前款规定的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13d1faede29f7 := inBand 50000 100000
theorem rule_ff808181a0bc9b0a01a13d1faede29f7 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13d1faede29f7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13d1faede29f7 49999, fine_ff808181a0bc9b0a01a13d1faede29f7 50000, fine_ff808181a0bc9b0a01a13d1faede29f7 100000, fine_ff808181a0bc9b0a01a13d1faede29f7 100001) =
    (false, true, true, false) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文
第二十七条　城市管理综合行政执法部门在调查取证过程中，需要查询有关资料的，有关行政管理部门应当按规定提供，不得收取费用。
需要有关行政管理部门提供专业意见的，有关行政管理部门应当自收到协助函件之日起五日内出具书面意见；情况复杂，需要延期的，应当以书面形式说明理由并明确答复期限。有关行政管理部门出具书面意见前需要补充资料的，应当及时告知城市管理综合行政执法部门，补充资料所用时间不计入答复期限。
期限余量 · 「自收到协助函件之日起五日内」
-/
def left_4028abcc612777930161282f9ec4731b := remaining .day 5
theorem rule_4028abcc612777930161282f9ec4731b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f9ec4731b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161282f9ec4731b .day 4, left_4028abcc612777930161282f9ec4731b .day 5, left_4028abcc612777930161282f9ec4731b .day 6, left_4028abcc612777930161282f9ec4731b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文
第二十二条　建设项目节约用水措施方案应当经市城市节约用水行政主管部门审查，市城市节约用水行政主管部门应当自受理之日起5个工作日内作出审查意见。建设单位在申办《建设工程规划许可证》时，应当向规划行政主管部门提交建设项目节约用水措施方案的审查意见。
建设项目设计单位应当按照国家和本市的节水标准和规范进行节水设施设计，施工图审查单位应当严格审查节水设施相关内容。
期限余量 · 「自受理之日起5个工作日内」
-/
def left_4028abcc61277793016127e41f1c2322 := remaining .workday 5
theorem rule_4028abcc61277793016127e41f1c2322 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e41f1c2322 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e41f1c2322 .workday 4, left_4028abcc61277793016127e41f1c2322 .workday 5, left_4028abcc61277793016127e41f1c2322 .workday 6, left_4028abcc61277793016127e41f1c2322 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文
第三十七条　市交通运输行政管理部门和城市轨道交通建设经营单位应当建立乘客投诉受理制度，自受理投诉之日起3个工作日内答复或者处理，保障乘客的合法权益。
期限余量 · 「自受理投诉之日起3个工作日内」
-/
def left_2c90e5b965c6ae13016680f168330583 := remaining .workday 3
theorem rule_2c90e5b965c6ae13016680f168330583 (used : Nat) :
    (∃ r : Int, left_2c90e5b965c6ae13016680f168330583 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_2c90e5b965c6ae13016680f168330583 .workday 2, left_2c90e5b965c6ae13016680f168330583 .workday 3, left_2c90e5b965c6ae13016680f168330583 .workday 4, left_2c90e5b965c6ae13016680f168330583 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文
第三十二条　违反本条例第二十三条规定，有下列行为之一的，由城市道路行政主管部门责令限期改正，对个人处以200元以上1000元以下罚款，对单位处以1万元以上2万元以下罚款：
（一）车辆载物拖刮路面的；
（二）利用城市道路附属设施进行围栏、吊装、牵拉等施工作业或者在桥梁、隧道保护范围内堆放物料的；
（三）擅自挪动城市道路附属设施的；
（四）擅自在城市道路附属设施或者桥梁、隧道上设置悬挂物的。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127c582ee0659 := inBand 1000000 2000000
theorem rule_4028abcc61277793016127c582ee0659 (fen : Nat) :
    fine_4028abcc61277793016127c582ee0659 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127c582ee0659 999999, fine_4028abcc61277793016127c582ee0659 1000000, fine_4028abcc61277793016127c582ee0659 2000000, fine_4028abcc61277793016127c582ee0659 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文
第十三条　城镇排水与污水处理设施建设工程竣工后，建设单位应当依法组织竣工验收。竣工验收合格的，方可交付使用，并自竣工验收合格之日起15日内，将竣工验收报告及相关资料报城镇排水主管部门备案。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_ff8081819ff54ab801a13d20d1622f77 := remaining .day 15
theorem rule_ff8081819ff54ab801a13d20d1622f77 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a13d20d1622f77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a13d20d1622f77 .day 14, left_ff8081819ff54ab801a13d20d1622f77 .day 15, left_ff8081819ff54ab801a13d20d1622f77 .day 16, left_ff8081819ff54ab801a13d20d1622f77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文
第四十四条　违反本条例第三十五条第一项、第二项规定的，由县（市、区）绿化行政管理部门责令停止违法行为，可以并处200元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十五条第三项至第六项规定的，由县（市、区）绿化行政管理部门责令限期改正；逾期不改的，处500元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13d22b5222a1c := inBand 20000 100000
theorem rule_ff808181a0bc9b0a01a13d22b5222a1c (fen : Nat) :
    fine_ff808181a0bc9b0a01a13d22b5222a1c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13d22b5222a1c 19999, fine_ff808181a0bc9b0a01a13d22b5222a1c 20000, fine_ff808181a0bc9b0a01a13d22b5222a1c 100000, fine_ff808181a0bc9b0a01a13d22b5222a1c 100001) =
    (false, true, true, false) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文
第五十四条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶未采取密闭或者其他措施防止物料遗撒的，由城市管理、住房城乡建设和交通运输等主管部门按照各自职责分工责令改正，处2000元以上2万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def fine_ff8081819ff54ab801a13d2499962fa7 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a13d2499962fa7 (fen : Nat) :
    fine_ff8081819ff54ab801a13d2499962fa7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13d2499962fa7 199999, fine_ff8081819ff54ab801a13d2499962fa7 200000, fine_ff8081819ff54ab801a13d2499962fa7 2000000, fine_ff8081819ff54ab801a13d2499962fa7 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文
第十四条　申请从事客运出租汽车经营的，应当根据经营区域向相应的客运出租汽车管理机构提出申请。客运出租汽车管理机构应当自受理之日起20日内作出决定，予以许可的，核发道路运输经营许可证；不予许可的，应当书面告知理由。
期限余量 · 「自受理之日起20日内」
-/
def left_ff8081819ff54ab801a1394fac551d5f := remaining .day 20
theorem rule_ff8081819ff54ab801a1394fac551d5f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a1394fac551d5f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a1394fac551d5f .day 19, left_ff8081819ff54ab801a1394fac551d5f .day 20, left_ff8081819ff54ab801a1394fac551d5f .day 21, left_ff8081819ff54ab801a1394fac551d5f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文
第十九条　工会劳动法律监督应当遵循下列程序：
（一）受理。对举报或者控告进行登记并审查，符合受理条件的，自登记之日起5个工作日内受理。
（二）调查。对已受理的，应当派员进行调查，听取用人单位的陈述，收集有关证明材料。
（三）处理。经调查核实，确有违反劳动法律、法规行为的，应当在调查核实后5个工作日内向用人单位发出《工会劳动法律监督意见书》，用人单位应当自收到《工会劳动法律监督意见书》10个工作日内向工会就整改情况作出书面答复。对拒不改正或不答复的，应当由县级以上地方总工会向有关行政管理部门递交《工会劳动法律监督建议书》，建议有关行政管理部门依法进行查处。有关行政管理部门应当在处理后1个月内书面反馈查处结果。如拖延不办或者不按时限反馈的，县级以上地方总工会可以向同级人民政府提出督查建议。
（四）督促。向用人单位发出《工会劳动法律监督意见书》或者向有关行政管理部门递交《工会劳动法律监督建议书》后，工会劳动法律监督委员会应当及时了解有关案件查处情况，督促用人单位尽快整改。
（五）归档。用人单位确已改正或者有关行政管理部门已经作出处理的，由工会劳动法律监督员写出报告，经工会劳动法律监督委员会批准归档。
期限余量 · 「自登记之日起5个工作日内」
-/
def left_4028abcc61277793016127d7e17916d8 := remaining .workday 5
theorem rule_4028abcc61277793016127d7e17916d8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d7e17916d8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127d7e17916d8 .workday 4, left_4028abcc61277793016127d7e17916d8 .workday 5, left_4028abcc61277793016127d7e17916d8 .workday 6, left_4028abcc61277793016127d7e17916d8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文
第十三条　用人单位与劳动者终止或者解除劳动关系的，应当自劳动关系终止或者解除之日起5个工作日内一次性付清劳动者工资。
期限余量 · 「自劳动关系终止或者解除之日起5个工作日内」
-/
def left_2c90e5b96a292396016b9196f4872763 := remaining .workday 5
theorem rule_2c90e5b96a292396016b9196f4872763 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016b9196f4872763 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5b96a292396016b9196f4872763 .workday 4, left_2c90e5b96a292396016b9196f4872763 .workday 5, left_2c90e5b96a292396016b9196f4872763 .workday 6, left_2c90e5b96a292396016b9196f4872763 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文
第三十一条　违反本条例第二十五条规定的，由工商行政管理部门或者城市管理行政部门责令限期改正；逾期不改正的，处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc61277793016127d7f60316ee := inBand 100000 500000
theorem rule_4028abcc61277793016127d7f60316ee (fen : Nat) :
    fine_4028abcc61277793016127d7f60316ee fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127d7f60316ee 99999, fine_4028abcc61277793016127d7f60316ee 100000, fine_4028abcc61277793016127d7f60316ee 500000, fine_4028abcc61277793016127d7f60316ee 500001) =
    (false, true, true, false) := by decide

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文
第五条　违反本规定，有故意侵扰、惊吓、驱赶、伤害红嘴鸥行为的，由有关行政主管部门责令改正；拒不改正的，处50元以上500元以下罚款。
违反本规定其他行为的，按照相关法律、法规的规定处罚。
罚款区间 · 「50元以上500元以下罚款」
-/
def fine_ff8081818b81a500018b81b1fb350069 := inBand 5000 50000
theorem rule_ff8081818b81a500018b81b1fb350069 (fen : Nat) :
    fine_ff8081818b81a500018b81b1fb350069 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081818b81a500018b81b1fb350069 4999, fine_ff8081818b81a500018b81b1fb350069 5000, fine_ff8081818b81a500018b81b1fb350069 50000, fine_ff8081818b81a500018b81b1fb350069 50001) =
    (false, true, true, false) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文
第三十九条　文物商店未经审核、加贴审核标识而销售文物，或伪造、挪用、涂改文物审核标识的，由市文物行政主管部门给予警告，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127f13e473103 := inBand 200000 1000000
theorem rule_4028abcc61277793016127f13e473103 (fen : Nat) :
    fine_4028abcc61277793016127f13e473103 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f13e473103 199999, fine_4028abcc61277793016127f13e473103 200000, fine_4028abcc61277793016127f13e473103 1000000, fine_4028abcc61277793016127f13e473103 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文
第十四条　对违法行为的处罚决定，应当自立案之日起45日内作出；案情复杂的，经旅游行政主管部门负责人批准，可以延期，延长期限不得超过45日。
期限余量 · 「自立案之日起45日内」
-/
def left_ff8080816eb1afb8016ebad8a5b06d26 := remaining .day 45
theorem rule_ff8080816eb1afb8016ebad8a5b06d26 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebad8a5b06d26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_ff8080816eb1afb8016ebad8a5b06d26 .day 44, left_ff8080816eb1afb8016ebad8a5b06d26 .day 45, left_ff8080816eb1afb8016ebad8a5b06d26 .day 46, left_ff8080816eb1afb8016ebad8a5b06d26 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文
第六条　从事机动车客运的经营者应当在取得经营资格后10个工作日内，持下列材料到当地公安部门备案。
（一）工商营业证照；
（二）客运车辆及从业人员的相关信息资料。
期限余量 · 「10个工作日内」
-/
def left_4028abcc61277793016127d327ed125d := remaining .workday 10
theorem rule_4028abcc61277793016127d327ed125d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d327ed125d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127d327ed125d .workday 9, left_4028abcc61277793016127d327ed125d .workday 10, left_4028abcc61277793016127d327ed125d .workday 11, left_4028abcc61277793016127d327ed125d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文
第十八条　村民对村务公开有意见的，可以向村务公开监督小组提出，村务公开监督小组应当自接到意见之日起5日内给予答复。
村务公开监督小组对村务公开有意见的，应当向村民委员会和村民小组提出书面意见。村民委员会和村民小组应当自收到意见之日起5日内给予书面答复；确有问题的，予以纠正。
村民、村务公开监督小组对答复或者纠正结果不满意的，可以向乡（镇）人民政府、街道办事处或者县级人民政府有关部门反映，有关方面应当调查处理。
期限余量 · 「自接到意见之日起5日内」
-/
def left_4028abcc61277793016127e5e3132500 := remaining .day 5
theorem rule_4028abcc61277793016127e5e3132500 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e5e3132500 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127e5e3132500 .day 4, left_4028abcc61277793016127e5e3132500 .day 5, left_4028abcc61277793016127e5e3132500 .day 6, left_4028abcc61277793016127e5e3132500 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文
第三十三条　违反本条例第十一条第（五）项规定的，由县级以上水行政主管部门责令其停止违法行为，可以并处5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def fine_4028abcc61277793016127f110ab30d6 := inBand 500000 3000000
theorem rule_4028abcc61277793016127f110ab30d6 (fen : Nat) :
    fine_4028abcc61277793016127f110ab30d6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127f110ab30d6 499999, fine_4028abcc61277793016127f110ab30d6 500000, fine_4028abcc61277793016127f110ab30d6 3000000, fine_4028abcc61277793016127f110ab30d6 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文
第三十九条　各级国家综合档案馆是同级人民政府的信息查阅场所，应当依照国家相关规定，将政府公开信息向社会提供服务。
属于公开的信息文件材料自发布之日起20日内，应当向同级国家综合档案馆送交纸质原件及电子文件。
期限余量 · 「自发布之日起20日内」
-/
def left_4028abcc61277793016127d8447d173c := remaining .day 20
theorem rule_4028abcc61277793016127d8447d173c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d8447d173c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127d8447d173c .day 19, left_4028abcc61277793016127d8447d173c .day 20, left_4028abcc61277793016127d8447d173c .day 21, left_4028abcc61277793016127d8447d173c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文
第三十条　违反本条例第十六条第二款规定的，由工商行政管理部门责令停止违法行为，没收生产设备、棺木、土葬墓碑，可并处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def fine_4028abcc61277793016127d8a3441793 := inBand 20000 100000
theorem rule_4028abcc61277793016127d8a3441793 (fen : Nat) :
    fine_4028abcc61277793016127d8a3441793 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127d8a3441793 19999, fine_4028abcc61277793016127d8a3441793 20000, fine_4028abcc61277793016127d8a3441793 100000, fine_4028abcc61277793016127d8a3441793 100001) =
    (false, true, true, false) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文
第二十二条　公安派出所和流动人口服务管理中心（站）应当自受理领取、变更、补领、换领《云南省居住证》申请之日起5个工作日内审验发证。
期限余量 · 「自受理领取、变更、补领、换领《云南省居住证》申请之日起5个工作日内」
-/
def left_2c90e5b96214c50101643abd8aaf6017 := remaining .workday 5
theorem rule_2c90e5b96214c50101643abd8aaf6017 (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c50101643abd8aaf6017 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5b96214c50101643abd8aaf6017 .workday 4, left_2c90e5b96214c50101643abd8aaf6017 .workday 5, left_2c90e5b96214c50101643abd8aaf6017 .workday 6, left_2c90e5b96214c50101643abd8aaf6017 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文
第五十一条　违反本条例第十二条第三项规定的，责令限期改正；逾期不改正的，处以500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff8080816eb1afb8016ebae1f1b56f3e := inBand 50000 200000
theorem rule_ff8080816eb1afb8016ebae1f1b56f3e (fen : Nat) :
    fine_ff8080816eb1afb8016ebae1f1b56f3e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebae1f1b56f3e 49999, fine_ff8080816eb1afb8016ebae1f1b56f3e 50000, fine_ff8080816eb1afb8016ebae1f1b56f3e 200000, fine_ff8080816eb1afb8016ebae1f1b56f3e 200001) =
    (false, true, true, false) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文
第二十九条　违反本条例第十五条第（六）项，第十八条第（一）项规定的，由清水海保护机构或者有关行政管理部门依法责令拆除或者关闭，处以10万元以上50万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13d1d58d629c8 := inBand 10000000 50000000
theorem rule_ff808181a0bc9b0a01a13d1d58d629c8 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13d1d58d629c8 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13d1d58d629c8 9999999, fine_ff808181a0bc9b0a01a13d1d58d629c8 10000000, fine_ff808181a0bc9b0a01a13d1d58d629c8 50000000, fine_ff808181a0bc9b0a01a13d1d58d629c8 50000001) =
    (false, true, true, false) := by decide

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文
第十二条　县（市、区）民族事务行政主管部门应当自收到申请之日起10个工作日内，对符合条件的，核发《清真食品准营证》；对不符合条件的，书面说明理由。
期限余量 · 「自收到申请之日起10个工作日内」
-/
def left_4028abcc61277793016127e8197d274f := remaining .workday 10
theorem rule_4028abcc61277793016127e8197d274f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e8197d274f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127e8197d274f .workday 9, left_4028abcc61277793016127e8197d274f .workday 10, left_4028abcc61277793016127e8197d274f .workday 11, left_4028abcc61277793016127e8197d274f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文
第四十六条　违反本条例第三十三条第一、二、三款规定的，由燃气管理部门处以3万元以上5万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def fine_4028abcc61277793016127e820f52757 := inBand 3000000 5000000
theorem rule_4028abcc61277793016127e820f52757 (fen : Nat) :
    fine_4028abcc61277793016127e820f52757 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127e820f52757 2999999, fine_4028abcc61277793016127e820f52757 3000000, fine_4028abcc61277793016127e820f52757 5000000, fine_4028abcc61277793016127e820f52757 5000001) =
    (false, true, true, false) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文
第四十二条　现制现售饮用水经营者违反本条例第二十九条第二款规定，出水水质达不到国家卫生标准的，由市、县（市、区）卫生健康主管部门责令限期改正，可以并处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_ff8081819ff54a6401a13d23c8554d17 := inBand 100000 500000
theorem rule_ff8081819ff54a6401a13d23c8554d17 (fen : Nat) :
    fine_ff8081819ff54a6401a13d23c8554d17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a13d23c8554d17 99999, fine_ff8081819ff54a6401a13d23c8554d17 100000, fine_ff8081819ff54a6401a13d23c8554d17 500000, fine_ff8081819ff54a6401a13d23c8554d17 500001) =
    (false, true, true, false) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文
第十六条　业主委员会应当自选举产生之日起三十日内，向物业所在地的乡（镇）人民政府、街道办事处备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081818073c95d0180923ce0875ee0 := remaining .day 30
theorem rule_ff8081818073c95d0180923ce0875ee0 (used : Nat) :
    (∃ r : Int, left_ff8081818073c95d0180923ce0875ee0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818073c95d0180923ce0875ee0 .day 29, left_ff8081818073c95d0180923ce0875ee0 .day 30, left_ff8081818073c95d0180923ce0875ee0 .day 31, left_ff8081818073c95d0180923ce0875ee0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文
第二十二条　违反本条例第十六条规定的，对网约房经营者处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff8081818793d8520187c055e18f5bee := inBand 20000 50000
theorem rule_ff8081818793d8520187c055e18f5bee (fen : Nat) :
    fine_ff8081818793d8520187c055e18f5bee fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818793d8520187c055e18f5bee 19999, fine_ff8081818793d8520187c055e18f5bee 20000, fine_ff8081818793d8520187c055e18f5bee 50000, fine_ff8081818793d8520187c055e18f5bee 50001) =
    (false, true, true, false) := by decide

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文
第二十四条　有下列行为之一的，由市、县（市、区）卫生行政管理部门和开发（度假）区管委会有关部门予以取缔，没收违法所得，可以并处4000元以上2万元以下的罚款；情节严重的，可以并处2万元以上10万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_2c90e5b96214c50101643ad764fc6047 := inBand 2000000 10000000
theorem rule_2c90e5b96214c50101643ad764fc6047 (fen : Nat) :
    fine_2c90e5b96214c50101643ad764fc6047 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5b96214c50101643ad764fc6047 1999999, fine_2c90e5b96214c50101643ad764fc6047 2000000, fine_2c90e5b96214c50101643ad764fc6047 10000000, fine_2c90e5b96214c50101643ad764fc6047 10000001) =
    (false, true, true, false) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文
第三十七条　单位违反本条例规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由城市管理部门责令改正，没收违法所得，处10万元以上100万元以下罚款。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13d2631e02a52 := inBand 10000000 100000000
theorem rule_ff808181a0bc9b0a01a13d2631e02a52 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13d2631e02a52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13d2631e02a52 9999999, fine_ff808181a0bc9b0a01a13d2631e02a52 10000000, fine_ff808181a0bc9b0a01a13d2631e02a52 100000000, fine_ff808181a0bc9b0a01a13d2631e02a52 100000001) =
    (false, true, true, false) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文
第十五条　生猪定点屠宰厂（场）变更生产地址的，应当依照本条例的规定，重新申请生猪定点屠宰证书；变更屠宰厂（场）名称、法定代表人（负责人）的，应当在市场监督管理部门办理变更登记手续后15个工作日内，向市人民政府办理变更生猪定点屠宰证书。
生猪定点屠宰厂（场）改建、扩建的，应当符合国家和省的规定。
期限余量 · 「15个工作日内」
-/
def left_ff808181927f09310193ddc0dc687136 := remaining .workday 15
theorem rule_ff808181927f09310193ddc0dc687136 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193ddc0dc687136 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181927f09310193ddc0dc687136 .workday 14, left_ff808181927f09310193ddc0dc687136 .workday 15, left_ff808181927f09310193ddc0dc687136 .workday 16, left_ff808181927f09310193ddc0dc687136 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文
第三十九条　违反本条例规定，提供虚假知识产权材料骗取知识产权奖励的，由授予部门予以撤销，处以2000元以上1万元以下罚款；提供虚假知识产权材料骗取政府资助资金的，由立项审批部门收回资助资金，处以5000元以上2万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127f211aa31dd := inBand 200000 1000000
theorem rule_4028abcc61277793016127f211aa31dd (fen : Nat) :
    fine_4028abcc61277793016127f211aa31dd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f211aa31dd 199999, fine_4028abcc61277793016127f211aa31dd 200000, fine_4028abcc61277793016127f211aa31dd 1000000, fine_4028abcc61277793016127f211aa31dd 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文
第三十四条　违反本条例第十八条规定的，由石林风景名胜区管理机构责令改正，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54ab801a13d1a25f02f2c := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a13d1a25f02f2c (fen : Nat) :
    fine_ff8081819ff54ab801a13d1a25f02f2c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13d1a25f02f2c 999999, fine_ff8081819ff54ab801a13d1a25f02f2c 1000000, fine_ff8081819ff54ab801a13d1a25f02f2c 3000000, fine_ff8081819ff54ab801a13d1a25f02f2c 3000001) =
    (false, true, true, false) := by decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文
第五十三条　禁止以欺骗方式诱导老年人消费。
市场监管部门、乡（镇）人民政府、街道办事处应当组织开展老年人预防诈骗知识宣传活动，及时制止、举报向老年人恶意推销保健品、食品、药品、器材、器械等产品或者服务的行为。
金融机构应当向办理转账、汇款或者购买金融产品等业务的老年人提示风险，按照规定对老年人风险承担能力进行评估，并建议其成年子女或者亲属陪同。
公安、市场监管、金融监管等部门应当及时处理老年人的投诉、控告、举报，实行首办责任制；依法查处针对老年人的传销、诈骗、非法集资等违法行为，为老年人营造安全、便利的消费环境。
经营者通过会议、讲座等方式有针对性地向老年人销售商品或者提供服务的，老年人或者其授权的人有权自购买商品或者接受服务之日起7日内提出退款退货或者终止服务，无需说明理由。
期限余量 · 「自购买商品或者接受服务之日起7日内」
-/
def left_ff80808175265dd40176b2c918493367 := remaining .day 7
theorem rule_ff80808175265dd40176b2c918493367 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b2c918493367 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80808175265dd40176b2c918493367 .day 6, left_ff80808175265dd40176b2c918493367 .day 7, left_ff80808175265dd40176b2c918493367 .day 8, left_ff80808175265dd40176b2c918493367 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文
第三十八条　违反本条例第十六条规定，重点用能单位不实施能源审计的，由节能行政主管部门处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_ff8080816eb1afb8016eba32157f6258 := inBand 500000 2000000
theorem rule_ff8080816eb1afb8016eba32157f6258 (fen : Nat) :
    fine_ff8080816eb1afb8016eba32157f6258 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eba32157f6258 499999, fine_ff8080816eb1afb8016eba32157f6258 500000, fine_ff8080816eb1afb8016eba32157f6258 2000000, fine_ff8080816eb1afb8016eba32157f6258 2000001) =
    (false, true, true, false) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文
第八十二条　采取锁门窗、冲卡或弃车逃跑等手段，拒不配合交通警察检查、调查的，由公安机关交通管理部门处以500元以上2000元以下罚款，可以并处暂扣机动车驾驶证3至6个月，情节严重的可以吊销机动车驾驶证。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181a0bc9b0a01a1394bfb19184c := inBand 50000 200000
theorem rule_ff808181a0bc9b0a01a1394bfb19184c (fen : Nat) :
    fine_ff808181a0bc9b0a01a1394bfb19184c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a1394bfb19184c 49999, fine_ff808181a0bc9b0a01a1394bfb19184c 50000, fine_ff808181a0bc9b0a01a1394bfb19184c 200000, fine_ff808181a0bc9b0a01a1394bfb19184c 200001) =
    (false, true, true, false) := by decide

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文
第三十条　违反本条例第十三条第二款规定的，由市、县（市、区）文化行政主管部门责令限期改正；逾期不改正的，给予警告；情节严重的，对单位处以2万元以上5万元以下罚款，对个人处以2000元以上1万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_2c90e5ba6200715a01634e3ad533439a := inBand 200000 1000000
theorem rule_2c90e5ba6200715a01634e3ad533439a (fen : Nat) :
    fine_2c90e5ba6200715a01634e3ad533439a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5ba6200715a01634e3ad533439a 199999, fine_2c90e5ba6200715a01634e3ad533439a 200000, fine_2c90e5ba6200715a01634e3ad533439a 1000000, fine_2c90e5ba6200715a01634e3ad533439a 1000001) =
    (false, true, true, false) := by decide

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文
第二十条　检察机关、审判机关、监察机关、审计机关在依法行使职权时，发现有关单位制度不健全，管理不规范的，有权以书面形式提出检察建议、司法建议、监察建议、审计建议，同时抄送被建议单位的上级机关。
被建议单位应当及时整改，并于收到建议之日起30日内向提出建议的机关书面反馈整改情况。
检察机关、审判机关、监察机关、审计机关应当对被建议单位整改情况进行实效评估。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016127e68a7225af := remaining .day 30
theorem rule_4028abcc61277793016127e68a7225af (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e68a7225af .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e68a7225af .day 29, left_4028abcc61277793016127e68a7225af .day 30, left_4028abcc61277793016127e68a7225af .day 31, left_4028abcc61277793016127e68a7225af .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文
第十六条　进入高新区的企业或者项目，应当向管委会提出申请。管委会应当自受理申请之日起5个工作日内作出批复。
期限余量 · 「自受理申请之日起5个工作日内」
-/
def left_4028abcc61277793016127c9c5800a9a := remaining .workday 5
theorem rule_4028abcc61277793016127c9c5800a9a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c9c5800a9a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127c9c5800a9a .workday 4, left_4028abcc61277793016127c9c5800a9a .workday 5, left_4028abcc61277793016127c9c5800a9a .workday 6, left_4028abcc61277793016127c9c5800a9a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
