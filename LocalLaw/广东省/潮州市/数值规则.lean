import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第三十八条　商品茶生产企业违反本条例第二十四条规定，未按照规定建立或者保存生产记录的，由市、县（区）人民政府市场监督管理主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f127601967fae3a6b3ad4 := inBand 500000 5000000
theorem rule_ff808181927f127601967fae3a6b3ad4 (fen : Nat) :
    fine_ff808181927f127601967fae3a6b3ad4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f127601967fae3a6b3ad4 499999, fine_ff808181927f127601967fae3a6b3ad4 500000, fine_ff808181927f127601967fae3a6b3ad4 5000000, fine_ff808181927f127601967fae3a6b3ad4 5000001) =
    (false, true, true, false) := by decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文
第二十八条　违反本条例第二十一条规定，不按照国家有关农药安全使用的规定使用农药的，由县（区）农业农村主管部门责令改正。对单位处五万元以上十万元以下罚款，对个人处一万元以下罚款。
不及时回收农药、肥料的包装物和难降解的残留废弃农膜的，由县（区）农业主管部门责令改正，并对单位处一万元以上十万元以下罚款，对个人处二百元以上二千以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808081752b7d430176930eae9f22eb := inBand 1000000 10000000
theorem rule_ff808081752b7d430176930eae9f22eb (fen : Nat) :
    fine_ff808081752b7d430176930eae9f22eb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081752b7d430176930eae9f22eb 999999, fine_ff808081752b7d430176930eae9f22eb 1000000, fine_ff808081752b7d430176930eae9f22eb 10000000, fine_ff808081752b7d430176930eae9f22eb 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第七十一条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
期限余量 · 「十五日内」
-/
def left_ff80818191d6169401921cebf6d33aee := remaining .day 15
theorem rule_ff80818191d6169401921cebf6d33aee (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401921cebf6d33aee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191d6169401921cebf6d33aee .day 14, left_ff80818191d6169401921cebf6d33aee .day 15, left_ff80818191d6169401921cebf6d33aee .day 16, left_ff80818191d6169401921cebf6d33aee .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第三十五条　任何单位、个人不得擅自拆除纳入保护名录的历史建筑。
建设工程选址，应当尽可能避开历史建筑；因特殊情况不能避开的，应当尽可能实施原址保护。对历史建筑实施原址保护的，建设单位应当事先确定保护措施，报市、县（区）住房城乡建设主管部门会同同级文物主管部门批准。
因严重损坏难以修复或者因公共利益确需拆除的，建设单位应当组织专家论证并做好建筑的详细测绘、信息记录、视频影像和档案资料保存工作，经市、县（区）住房城乡建设主管部门会同文物主管部门组织专家论证、制定补救措施后，由市住房城乡建设主管部门依法报省住房城乡建设主管部门会同同级文物主管部门批准。
经批准拆除历史建筑的，建设单位应当自批准之日起三十个工作日内，按照规定形成历史建筑测绘、图像等资料，报送市、县（区）住房城乡建设主管部门。
历史建筑原址保护、迁移、拆除所需费用，由建设单位列入建设工程预算。
期限余量 · 「自批准之日起三十个工作日内」
-/
def left_ff808181a1cf065401a21039c7b17ebb := remaining .workday 30
theorem rule_ff808181a1cf065401a21039c7b17ebb (used : Nat) :
    (∃ r : Int, left_ff808181a1cf065401a21039c7b17ebb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff808181a1cf065401a21039c7b17ebb .workday 29, left_ff808181a1cf065401a21039c7b17ebb .workday 30, left_ff808181a1cf065401a21039c7b17ebb .workday 31, left_ff808181a1cf065401a21039c7b17ebb .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文
第二十三条　违反本条例第十七条第二款第一项规定，砍伐古茶树的，由市、县（区）人民政府林业主管部门处砍伐古茶树价值五倍以上十倍以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十七条第二款第二项规定，擅自迁移古茶树的，由市、县（区）人民政府林业主管部门处擅自迁移古茶树价值三倍以上五倍以下的罚款；造成古茶树死亡的，依据本条第一款规定处罚；构成犯罪的，依法追究刑事责任。
违反本条例第十七条第二款第三项至第七项规定，影响古茶树正常生长的，由市、县（区）人民政府林业主管部门责令停止违法行为，处以一万元以上三万元以下罚款；造成古茶树死亡的，依据本条第一款规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818a1cb709018a6ec9bec538c8 := inBand 1000000 3000000
theorem rule_ff8081818a1cb709018a6ec9bec538c8 (fen : Nat) :
    fine_ff8081818a1cb709018a6ec9bec538c8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818a1cb709018a6ec9bec538c8 999999, fine_ff8081818a1cb709018a6ec9bec538c8 1000000, fine_ff8081818a1cb709018a6ec9bec538c8 3000000, fine_ff8081818a1cb709018a6ec9bec538c8 3000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十三条　违反本条例第十六条规定，道路绿化作业施工单位未采取相应抑尘降尘措施的，由市、县（区）城市管理和综合执法部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5ba681ce0d40168832621da18ac := inBand 1000000 3000000
theorem rule_2c90e5ba681ce0d40168832621da18ac (fen : Nat) :
    fine_2c90e5ba681ce0d40168832621da18ac fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba681ce0d40168832621da18ac 999999, fine_2c90e5ba681ce0d40168832621da18ac 1000000, fine_2c90e5ba681ce0d40168832621da18ac 3000000, fine_2c90e5ba681ce0d40168832621da18ac 3000001) =
    (false, true, true, false) := by decide

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文
第十二条　市、县（区）人民政府应当完善旅游投诉统一受理与分类分级办理机制。在主要交通客运站场、旅游景区、游客中心、酒店、购物广场等公共场所公布文化旅游投诉、举报的途径和方式。
市、县（区）文化和旅游主管部门接到旅游投诉后，投诉内容属于本地区、本部门职责范围的，应当在三十日内作出处理；投诉内容属于其他地区、其他部门处理的，应当在三个工作日内移交有关地区、有关部门处理并告知投诉者。
市、县（区）文化和旅游、市场监督管理、公安、交通运输、税务、通信管理、城管执法等有关部门及消费者协会等机构应当根据各自职责，及时受理旅游投诉。对事实清楚、证据确凿的违法旅游经营行为，应当及时处理；可以现场处理的，应当现场依法作出处理决定。
期限余量 · 「三个工作日内」
-/
def left_ff8081818f19d3bc018f4d0de1a674ed := remaining .workday 3
theorem rule_ff8081818f19d3bc018f4d0de1a674ed (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f4d0de1a674ed .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818f19d3bc018f4d0de1a674ed .workday 2, left_ff8081818f19d3bc018f4d0de1a674ed .workday 3, left_ff8081818f19d3bc018f4d0de1a674ed .workday 4, left_ff8081818f19d3bc018f4d0de1a674ed .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文
第四十四条　违反本条例第十二条第六项规定驾驶、乘坐电动自行车未佩戴安全头盔的，由公安机关交通管理部门处警告或者处二十元以上五十元以下罚款；驾驶人拒绝接受罚款处罚的，可以依法扣留其电动自行车。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff808181844232f7018556536beb2d7b := inBand 2000 5000
theorem rule_ff808181844232f7018556536beb2d7b (fen : Nat) :
    fine_ff808181844232f7018556536beb2d7b fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff808181844232f7018556536beb2d7b 1999, fine_ff808181844232f7018556536beb2d7b 2000, fine_ff808181844232f7018556536beb2d7b 5000, fine_ff808181844232f7018556536beb2d7b 5001) =
    (false, true, true, false) := by decide

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文
第三十一条　未经批准，擅自引进外来物种的，由县级以上人民政府有关部门根据职责分工，没收引进的外来物种，并处五万元以上二十五万元以下的罚款；未经批准，擅自释放或者丢弃外来物种的，由县级以上人民政府有关部门根据职责分工，责令限期捕回、找回释放或者丢弃的外来物种，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818191d6169401921cf511473b45 := inBand 1000000 5000000
theorem rule_ff80818191d6169401921cf511473b45 (fen : Nat) :
    fine_ff80818191d6169401921cf511473b45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191d6169401921cf511473b45 999999, fine_ff80818191d6169401921cf511473b45 1000000, fine_ff80818191d6169401921cf511473b45 5000000, fine_ff80818191d6169401921cf511473b45 5000001) =
    (false, true, true, false) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第三十条　从事废旧电力设施器材收购的企业和个体工商户，应当自取得营业执照或者办理变更登记之日起十五日内向所在地公安派出所备案。
从事废旧电力设施器材收购的企业和个体工商户，应当如实登记废旧电力设施器材的名称、数量、规格、新旧程度、收购日期，以及出售人、委托人的身份证号码或者出售单位的名称等信息。发现有公安机关通报寻查的赃物或者有赃物嫌疑的物品时，应当立即报告公安机关。收购登记记录的保存期不得少于两年。
期限余量 · 「自取得营业执照或者办理变更登记之日起十五日内」
-/
def left_ff808081736bb19d0173effc20673ddc := remaining .day 15
theorem rule_ff808081736bb19d0173effc20673ddc (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173effc20673ddc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736bb19d0173effc20673ddc .day 14, left_ff808081736bb19d0173effc20673ddc .day 15, left_ff808081736bb19d0173effc20673ddc .day 16, left_ff808081736bb19d0173effc20673ddc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文
第二十六条　违反本条例第二十条第二款规定，擅自改变畲族公共文化设施性质、功能、用途的，由县级以上文化主管部门责令限期改正，没收违法所得，违法所得五千元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得五千元以下的，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181791b8077017979e0bd823b02 := inBand 100000 1000000
theorem rule_ff808181791b8077017979e0bd823b02 (fen : Nat) :
    fine_ff808181791b8077017979e0bd823b02 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181791b8077017979e0bd823b02 99999, fine_ff808181791b8077017979e0bd823b02 100000, fine_ff808181791b8077017979e0bd823b02 1000000, fine_ff808181791b8077017979e0bd823b02 1000001) =
    (false, true, true, false) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第四十条　违反本条例第三十二条规定，在禁采区内进行采石、开矿、取土等破坏韩江流域水环境的行为，由市、县（区）自然资源管理部门责令停止违法行为，采取补救措施，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016be029219731f7 := inBand 2000000 5000000
theorem rule_2c90e5ba6a291d8f016be029219731f7 (fen : Nat) :
    fine_2c90e5ba6a291d8f016be029219731f7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016be029219731f7 1999999, fine_2c90e5ba6a291d8f016be029219731f7 2000000, fine_2c90e5ba6a291d8f016be029219731f7 5000000, fine_2c90e5ba6a291d8f016be029219731f7 5000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第五十条　违反本条例第四十条规定，在禁采区内进行开矿、取土、采石等破坏黄冈河流域水环境的行为，由饶平县自然资源主管部门责令停止违法行为，限期采取治理措施，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_2c90e5bb6a291f86016be02e630a3242 := inBand 2000000 5000000
theorem rule_2c90e5bb6a291f86016be02e630a3242 (fen : Nat) :
    fine_2c90e5bb6a291f86016be02e630a3242 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_2c90e5bb6a291f86016be02e630a3242 1999999, fine_2c90e5bb6a291f86016be02e630a3242 2000000, fine_2c90e5bb6a291f86016be02e630a3242 5000000, fine_2c90e5bb6a291f86016be02e630a3242 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
