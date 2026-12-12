import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文
第三十一条　违反本规定第十条，擅自减少最小下泄流量的，由县级以上人民政府水行政主管部门责令改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5ba6200715a0162b7de50fe37d1 := inBand 1000000 5000000
theorem rule_2c90e5ba6200715a0162b7de50fe37d1 (fen : Nat) :
    fine_2c90e5ba6200715a0162b7de50fe37d1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba6200715a0162b7de50fe37d1 999999, fine_2c90e5ba6200715a0162b7de50fe37d1 1000000, fine_2c90e5ba6200715a0162b7de50fe37d1 5000000, fine_2c90e5ba6200715a0162b7de50fe37d1 5000001) =
    (false, true, true, false) := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第二十四条　乡镇人民代表大会进行选举和通过决议、决定，以全体代表的过半数通过。
乡镇人民代表大会通过的决议、决定应当自公布之日起三十日内报送上一级人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff80818189e35e490189f3c2f28a192e := remaining .day 30
theorem rule_ff80818189e35e490189f3c2f28a192e (used : Nat) :
    (∃ r : Int, left_ff80818189e35e490189f3c2f28a192e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818189e35e490189f3c2f28a192e .day 29, left_ff80818189e35e490189f3c2f28a192e .day 30, left_ff80818189e35e490189f3c2f28a192e .day 31, left_ff80818189e35e490189f3c2f28a192e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文
第二十条　当事人对产品质量监督检验结果如有异议，可以在接到检验结果通知书之日起十五日内向市场监督管理部门申请复检。经复检证实原检验结果有误的，应当予以改正；原检验结果正确的，应当予以维持。复检费用由责任方承担。
期限余量 · 「十五日内」
-/
def left_ff8081817cbae136017ccc1c75f655c7 := remaining .day 15
theorem rule_ff8081817cbae136017ccc1c75f655c7 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccc1c75f655c7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817cbae136017ccc1c75f655c7 .day 14, left_ff8081817cbae136017ccc1c75f655c7 .day 15, left_ff8081817cbae136017ccc1c75f655c7 .day 16, left_ff8081817cbae136017ccc1c75f655c7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文
第十三条　代表在人民代表大会会议期间提出的建议、批评和意见，自闭会之日起15个工作日内交办；代表在闭会期间提出的建议、批评和意见，自受理之日起10个工作日内交办。
期限余量 · 「自受理之日起10个工作日内」
-/
def left_4028abcc6127779301612806eaab48a8 := remaining .workday 10
theorem rule_4028abcc6127779301612806eaab48a8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612806eaab48a8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612806eaab48a8 .workday 9, left_4028abcc6127779301612806eaab48a8 .workday 10, left_4028abcc6127779301612806eaab48a8 .workday 11, left_4028abcc6127779301612806eaab48a8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文
第十八条　企业和企业经营者对侵害其合法权益的行为，可以自行或者通过工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会向有关部门举报、投诉、申诉、控告。
任何单位和个人有权举报、投诉侵害企业和企业经营者权益的行为。
有关部门应当自接到举报、投诉之日起十个工作日内作出处理意见，或者移送相关主管部门处理，并对实名举报人、投诉人依法予以保护。
期限余量 · 「自接到举报、投诉之日起十个工作日内」
-/
def left_ff8081818225750b018272b5cc045921 := remaining .workday 10
theorem rule_ff8081818225750b018272b5cc045921 (used : Nat) :
    (∃ r : Int, left_ff8081818225750b018272b5cc045921 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818225750b018272b5cc045921 .workday 9, left_ff8081818225750b018272b5cc045921 .workday 10, left_ff8081818225750b018272b5cc045921 .workday 11, left_ff8081818225750b018272b5cc045921 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文
第三十七条　违反本条例规定，非法购买、持有、使用辅警工作证件、制式服装、标识的，由公安机关予以没收，处警告或者五百元以上三千元以下罚款；非法制造、销售辅警工作证件、制式服装、标识的，由公安机关予以没收，货值金额不足一万元的，处三千元以上一万元以下罚款；货值金额超过一万元的，处货值金额一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff808181971b86bf01976305225200ce := inBand 300000 1000000
theorem rule_ff808181971b86bf01976305225200ce (fen : Nat) :
    fine_ff808181971b86bf01976305225200ce fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808181971b86bf01976305225200ce 299999, fine_ff808181971b86bf01976305225200ce 300000, fine_ff808181971b86bf01976305225200ce 1000000, fine_ff808181971b86bf01976305225200ce 1000001) =
    (false, true, true, false) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第二十九条　新建、改建公路的建筑控制区范围，应当自公路初步设计批准之日起30日内，由公路沿线县级以上人民政府划定并公告。
公路建筑控制区划定后，由公路管理机构负责设置标桩、界桩。任何单位和个人不得损坏或者擅自挪动公路建筑控制区标桩、界桩。
期限余量 · 「自公路初步设计批准之日起30日内」
-/
def left_4028abcc612777930161280081b941d9 := remaining .day 30
theorem rule_4028abcc612777930161280081b941d9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280081b941d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161280081b941d9 .day 29, left_4028abcc612777930161280081b941d9 .day 30, left_4028abcc612777930161280081b941d9 .day 31, left_4028abcc612777930161280081b941d9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文
第五十二条　违反本条例规定，擅自改变依法规划建设或者配置的养老服务设施使用性质的，由县级以上人民政府民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181889567210188ad596aad2f9f := inBand 5000000 10000000
theorem rule_ff808181889567210188ad596aad2f9f (fen : Nat) :
    fine_ff808181889567210188ad596aad2f9f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181889567210188ad596aad2f9f 4999999, fine_ff808181889567210188ad596aad2f9f 5000000, fine_ff808181889567210188ad596aad2f9f 10000000, fine_ff808181889567210188ad596aad2f9f 10000001) =
    (false, true, true, false) := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第十四条　养老机构变更名称、住所、法定代表人、服务范围等事项的，应当自变动之日起30日内到实施许可的民政部门办理许可变更手续，并到登记管理机关依法办理登记变更手续。
期限余量 · 「自变动之日起30日内」
-/
def left_4028abcc61277793016127fb20473c0b := remaining .day 30
theorem rule_4028abcc61277793016127fb20473c0b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fb20473c0b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fb20473c0b .day 29, left_4028abcc61277793016127fb20473c0b .day 30, left_4028abcc61277793016127fb20473c0b .day 31, left_4028abcc61277793016127fb20473c0b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文
第二十六条　违反本条例第九条规定转让、买卖报废的拖拉机的，依照《中华人民共和国道路交通安全法》的规定进行处罚。
违反本条例第九条规定转让、买卖报废的联合收割机的，由县级以上人民政府农业机械化主管部门没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819b697249019bc60ad8354ea1 := inBand 100000 500000
theorem rule_ff8081819b697249019bc60ad8354ea1 (fen : Nat) :
    fine_ff8081819b697249019bc60ad8354ea1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819b697249019bc60ad8354ea1 99999, fine_ff8081819b697249019bc60ad8354ea1 100000, fine_ff8081819b697249019bc60ad8354ea1 500000, fine_ff8081819b697249019bc60ad8354ea1 500001) =
    (false, true, true, false) := by decide

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文
第二十六条　违反本规定，农产品经营者未执行进货检查验收制度、未建立进货记录的，由县级以上人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。储存农产品不符合质量安全要求的，由县级以上人民政府市场监督管理部门责令改正，给予警告，对变质的农产品进行无害化处理或者予以监督销毁；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181922891870192742ed76300e4 := inBand 500000 3000000
theorem rule_ff808181922891870192742ed76300e4 (fen : Nat) :
    fine_ff808181922891870192742ed76300e4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181922891870192742ed76300e4 499999, fine_ff808181922891870192742ed76300e4 500000, fine_ff808181922891870192742ed76300e4 3000000, fine_ff808181922891870192742ed76300e4 3000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第三十一条　南繁所在地市、县、自治县人民政府和乡镇人民政府应当协调、指导国家南繁科研育种保护区土地流转工作。
南繁单位和个人选定科研、生产基地的，应当自农村土地承包经营权流转合同签订之日起三十日内，向所在地市、县、自治县南繁管理机构、乡镇人民政府和发包方备案。
期限余量 · 「自农村土地承包经营权流转合同签订之日起三十日内」
-/
def left_2c90e5b965c6ae130166af70fba7086b := remaining .day 30
theorem rule_2c90e5b965c6ae130166af70fba7086b (used : Nat) :
    (∃ r : Int, left_2c90e5b965c6ae130166af70fba7086b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b965c6ae130166af70fba7086b .day 29, left_2c90e5b965c6ae130166af70fba7086b .day 30, left_2c90e5b965c6ae130166af70fba7086b .day 31, left_2c90e5b965c6ae130166af70fba7086b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第五十四条　海南自由贸易港法规涉及依法应当由全国人民代表大会及其常务委员会制定法律或者由国务院制定行政法规事项的，应当自通过之日起十五日内分别报请全国人民代表大会常务委员会或者国务院批准。
前款规定的海南自由贸易港法规在提请省人民代表大会或者常务委员会会议审议通过前，应当做好与国家有关部门的沟通工作。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081818d170a71018d58101d6259b7 := remaining .day 15
theorem rule_ff8081818d170a71018d58101d6259b7 (used : Nat) :
    (∃ r : Int, left_ff8081818d170a71018d58101d6259b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d170a71018d58101d6259b7 .day 14, left_ff8081818d170a71018d58101d6259b7 .day 15, left_ff8081818d170a71018d58101d6259b7 .day 16, left_ff8081818d170a71018d58101d6259b7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文
第十八条　劳动保障行政部门立案后，发现有下列情形之一的，经劳动保障行政部门负责人批准，可以撤销案件：
（一）违法事实不成立的；
（二）违法情节轻微、且已改正的；
（三）被调查人死亡或者被调查的用人单位或者组织依法宣告破产、解散、关闭，没有财产进行分配，又没有相关权利义务承受人的；
（四）投诉事项已被仲裁机构、人民法院受理或者已经通过仲裁、诉讼等法定途径解决的；
（五）经劳动保障行政部门协调达成一致意见，已全部履行或者置换劳动争议仲裁调解书的；
（六）案件投诉人撤诉的；
（七）法律、法规和规章规定的其他情形。
决定撤销案件的，应当自决定之日起五个工作日内书面告知有关单位和人员。
期限余量 · 「自决定之日起五个工作日内」
-/
def left_ff80818187c2962001881ed638c43b42 := remaining .workday 5
theorem rule_ff80818187c2962001881ed638c43b42 (used : Nat) :
    (∃ r : Int, left_ff80818187c2962001881ed638c43b42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818187c2962001881ed638c43b42 .workday 4, left_ff80818187c2962001881ed638c43b42 .workday 5, left_ff80818187c2962001881ed638c43b42 .workday 6, left_ff80818187c2962001881ed638c43b42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文
第九条　受赠人接受华侨捐赠的财产应当办理受赠手续，并将受赠财产登记造册，实行专项管理。
受赠财产价值在人民币1万元以上的，受赠人应当自受赠之日起30日内报所在地市、县、自治县人民政府侨务行政主管部门备案；其中，受赠财产价值在人民币50万元以上的，市、县、自治县人民政府侨务行政主管部门应当报省侨务行政主管部门备案。县级以上人民政府或者侨务行政主管部门应当向捐赠人颁发捐赠证书。
受赠财产价值在人民币1万元以下（不含1万元）的，受赠人应当在翌年的1月份报告所在地乡镇人民政府或者街道办事处，由乡镇人民政府或者街道办事处报所在地市、县、自治县人民政府侨务行政主管部门备案。
期限余量 · 「自受赠之日起30日内」
-/
def left_4028abcc61277793016127f623cb3674 := remaining .day 30
theorem rule_4028abcc61277793016127f623cb3674 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f623cb3674 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f623cb3674 .day 29, left_4028abcc61277793016127f623cb3674 .day 30, left_4028abcc61277793016127f623cb3674 .day 31, left_4028abcc61277793016127f623cb3674 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第三十六条　违反本规定第二十四条第二款，擅自减少最小下泄流量的，由县级以上人民政府水行政主管部门处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817cbae2b2017ccc10a1385ff4 := inBand 1000000 5000000
theorem rule_ff8081817cbae2b2017ccc10a1385ff4 (fen : Nat) :
    fine_ff8081817cbae2b2017ccc10a1385ff4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817cbae2b2017ccc10a1385ff4 999999, fine_ff8081817cbae2b2017ccc10a1385ff4 1000000, fine_ff8081817cbae2b2017ccc10a1385ff4 5000000, fine_ff8081817cbae2b2017ccc10a1385ff4 5000001) =
    (false, true, true, false) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文
第三十一条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉，选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081819cf9f588019d4d8020285d9b := remaining .day 3
theorem rule_ff8081819cf9f588019d4d8020285d9b (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d4d8020285d9b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819cf9f588019d4d8020285d9b .day 2, left_ff8081819cf9f588019d4d8020285d9b .day 3, left_ff8081819cf9f588019d4d8020285d9b .day 4, left_ff8081819cf9f588019d4d8020285d9b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第十八条　古树名木发生病虫害或者遭受雷击等自然损害、人为损害，出现了明显的生长衰弱、濒危症状的，日常养护责任人应当及时向市、县、自治县古树名木主管部门报告。
市、县、自治县古树名木主管部门应当自接到报告之日起五个工作日内，组织专家和技术人员现场调查，查明原因和责任，采取抢救、治理、复壮等措施。
期限余量 · 「自治县古树名木主管部门应当自接到报告之日起五个工作日内」
-/
def left_ff80818181951ad50181a4000dd2289e := remaining .workday 5
theorem rule_ff80818181951ad50181a4000dd2289e (used : Nat) :
    (∃ r : Int, left_ff80818181951ad50181a4000dd2289e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818181951ad50181a4000dd2289e .workday 4, left_ff80818181951ad50181a4000dd2289e .workday 5, left_ff80818181951ad50181a4000dd2289e .workday 6, left_ff80818181951ad50181a4000dd2289e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文
第二十条　县级以上政府应当在每年六月至九月期间，向本级人大常委会报告本年度上一阶段预算执行情况，在下一年第一季度向本级人民代表大会报告全年预算执行情况。
县级以上人民政府财政主管部门应当在每一季度终了后七个工作日内向本级人大常委会预算工作机构通报预算执行情况。
期限余量 · 「七个工作日内」
-/
def left_ff80818199e72d6e019a0085418054a5 := remaining .workday 7
theorem rule_ff80818199e72d6e019a0085418054a5 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a0085418054a5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818199e72d6e019a0085418054a5 .workday 6, left_ff80818199e72d6e019a0085418054a5 .workday 7, left_ff80818199e72d6e019a0085418054a5 .workday 8, left_ff80818199e72d6e019a0085418054a5 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第十一条　规范性文件应当自公布之日起三十日内报送备案。
每年一月底前，制定机关应当将上一年度制定、修改、废止文件的发文目录报送备查。
法制工作机构应当在每年第一季度通过门户网站向社会公布上一年度备案登记的规范性文件目录。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f1276019391e4ffe20eb6 := remaining .day 30
theorem rule_ff808181927f1276019391e4ffe20eb6 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019391e4ffe20eb6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019391e4ffe20eb6 .day 29, left_ff808181927f1276019391e4ffe20eb6 .day 30, left_ff808181927f1276019391e4ffe20eb6 .day 31, left_ff808181927f1276019391e4ffe20eb6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文
第四十一条　乡镇人民政府和土地权属争议调处机构应当自收到土地权属争议调查处理申请书之日起7个工作日内进行审查；决定受理的，将申请书副本送达被申请人；决定不予受理的，应当说明理由并送达申请人。
被申请人应当自接到申请书副本之日起30日内提交答辩书和有关证据材料。逾期不提交答辩书和有关证据材料的，不影响案件的处理。
乡镇人民政府和土地权属争议调处机构对不属于其受理范围或者不符合受理条件的土地权属争议申请，应当书面告知申请人。
承办人与争议案件有利害关系的，应当申请回避；当事人认为承办人与争议案件有利害关系的，有权请求该承办人回避。承办人是否回避，由受理案件的乡镇人民政府或土地权属争议调处机构决定。
期限余量 · 「自接到申请书副本之日起30日内」
-/
def left_ff80818181951e170181a405aac23712 := remaining .day 30
theorem rule_ff80818181951e170181a405aac23712 (used : Nat) :
    (∃ r : Int, left_ff80818181951e170181a405aac23712 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181951e170181a405aac23712 .day 29, left_ff80818181951e170181a405aac23712 .day 30, left_ff80818181951e170181a405aac23712 .day 31, left_ff80818181951e170181a405aac23712 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文
第三十四条　二次供水设施的运行、维护和管理单位违反本条例第十八条第二款规定，未按照规定对二次供水设施清洗、消毒，或者未按照规定管理导致二次供水水质不符合国家标准的，由市、县、自治县人民政府卫生健康行政主管部门责令改正，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff80808177e75f880178f8d37081454d := inBand 2000000 20000000
theorem rule_ff80808177e75f880178f8d37081454d (fen : Nat) :
    fine_ff80808177e75f880178f8d37081454d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808177e75f880178f8d37081454d 1999999, fine_ff80808177e75f880178f8d37081454d 2000000, fine_ff80808177e75f880178f8d37081454d 20000000, fine_ff80808177e75f880178f8d37081454d 20000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第五十六条　县级以上人民政府城乡容貌和环境卫生行政主管部门、乡（镇）人民政府、街道办事处应当建立城乡容貌和环境卫生的投诉处理制度。
任何单位和个人对损害城乡容貌和环境卫生的行为，有权向市、县、自治县城乡容貌和环境卫生行政主管部门、乡（镇）人民政府、街道办事处投诉。市、县（区）、自治县城乡容貌和环境卫生行政主管部门、乡（镇）人民政府、街道办事处应当自受理投诉之日起十五个工作日内将处理意见答复投诉人。
期限余量 · 「自治县城乡容貌和环境卫生行政主管部门、乡（镇）人民政府、街道办事处应当自受理投诉之日起十五个工作日内」
-/
def left_4028abcc612777930161288d35fb439b := remaining .workday 15
theorem rule_4028abcc612777930161288d35fb439b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d35fb439b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161288d35fb439b .workday 14, left_4028abcc612777930161288d35fb439b .workday 15, left_4028abcc612777930161288d35fb439b .workday 16, left_4028abcc612777930161288d35fb439b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文
第四十七条　有下列行为之一的，责令限期改正，并处一千元以上二万元以下的罚款；造成人身伤害或者财产损失的，应当依法承担赔偿责任：
（一）依附于城市道路建设各种管线、杆线等设施，不按照规定办理批准手续的；
（二）未对设在城市道路上的各种管线的检查井、箱盖或者城市道路附属设施的缺损及时补缺或者修复的；
（三）擅自在铺装路面的道路上行驶履带式车辆、铁轮车和其他对道路有损坏的车辆的；
（四）擅自占用或者挖掘城市道路的；
（五）未在城市道路施工现场设置明显标志和安全防围设施的；
（六）占用城市道路期满或者挖掘城市道路后，不及时清理现场的；
（七）紧急抢修埋设在城市道路下的管线，不按照规定补办批准手续的；
（八）未按照批准的位置、面积、期限占用或者挖掘城市道路，或者需要移动位置、扩大面积、延长时间，未提前办理变更审批手续的；
（九）道路挖掘回填、修复达不到本条例第二十六条规定标准的。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def fine_ff8081818def4e1c018e613b2ca9571e := inBand 100000 2000000
theorem rule_ff8081818def4e1c018e613b2ca9571e (fen : Nat) :
    fine_ff8081818def4e1c018e613b2ca9571e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (fine_ff8081818def4e1c018e613b2ca9571e 99999, fine_ff8081818def4e1c018e613b2ca9571e 100000, fine_ff8081818def4e1c018e613b2ca9571e 2000000, fine_ff8081818def4e1c018e613b2ca9571e 2000001) =
    (false, true, true, false) := by decide

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文
第十一条　用人单位在取得营业执照或者获准成立后三十日内，必须到医疗保障经办机构办理基本医疗保险登记。
用人单位依法终止或者其基本医疗保险登记事项发生变更的，应当自依法终止或者变更之日起三十日内，到医疗保障经办机构办理相关手续。医疗保障经办机构应当将登记、变更和注销情况及时通知医疗保险费征收机构。
期限余量 · 「自依法终止或者变更之日起三十日内」
-/
def left_ff8081817fd9834101800322ee0f7598 := remaining .day 30
theorem rule_ff8081817fd9834101800322ee0f7598 (used : Nat) :
    (∃ r : Int, left_ff8081817fd9834101800322ee0f7598 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817fd9834101800322ee0f7598 .day 29, left_ff8081817fd9834101800322ee0f7598 .day 30, left_ff8081817fd9834101800322ee0f7598 .day 31, left_ff8081817fd9834101800322ee0f7598 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第八条　用人单位在登记管理机关办理登记时同步申请失业保险登记，由失业保险经办机构予以办理。
失业保险登记事项发生变更或者用人单位依法终止的，用人单位应当自变更或者终止之日起三十日内，到失业保险经办机构办理失业保险变更或者注销登记手续。
期限余量 · 「自变更或者终止之日起三十日内」
-/
def left_ff8081819c46f9bb019cf4b722a64c5a := remaining .day 30
theorem rule_ff8081819c46f9bb019cf4b722a64c5a (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019cf4b722a64c5a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819c46f9bb019cf4b722a64c5a .day 29, left_ff8081819c46f9bb019cf4b722a64c5a .day 30, left_ff8081819c46f9bb019cf4b722a64c5a .day 31, left_ff8081819c46f9bb019cf4b722a64c5a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文
第七条　用人单位应当及时办理生育保险参保登记。新成立的用人单位应当自取得营业执照或者获准成立后三十日内，到医疗保障经办机构办理生育保险参保登记。
用人单位的生育保险登记事项发生变更或者依法终止的，应当自变更或者依法终止之日起三十日内，到医疗保障经办机构办理变更或者注销手续。
医疗保障经办机构应当及时向生育保险费征收机构提供用人单位生育保险登记及变更登记、注销登记等情况。
期限余量 · 「自变更或者依法终止之日起三十日内」
-/
def left_ff8081819fad31e2019fdb23c0334d03 := remaining .day 30
theorem rule_ff8081819fad31e2019fdb23c0334d03 (used : Nat) :
    (∃ r : Int, left_ff8081819fad31e2019fdb23c0334d03 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819fad31e2019fdb23c0334d03 .day 29, left_ff8081819fad31e2019fdb23c0334d03 .day 30, left_ff8081819fad31e2019fdb23c0334d03 .day 31, left_ff8081819fad31e2019fdb23c0334d03 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第三十七条　违反本条例第十五条规定，建设工程项目竣工验收时未达到核定的绿地率标准的，由市、县、自治县规划行政主管部门责令限期改正，并按照不足绿地面积数处每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081818e750bc6018e7ef3c73b34a4 := inBand 50000 100000
theorem rule_ff8081818e750bc6018e7ef3c73b34a4 (fen : Nat) :
    fine_ff8081818e750bc6018e7ef3c73b34a4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818e750bc6018e7ef3c73b34a4 49999, fine_ff8081818e750bc6018e7ef3c73b34a4 50000, fine_ff8081818e750bc6018e7ef3c73b34a4 100000, fine_ff8081818e750bc6018e7ef3c73b34a4 100001) =
    (false, true, true, false) := by decide

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文
第二十六条　公民、法人和其他组织可以申请获取有条件开放的政务信息资源。申请者应当向全省统一的政务数据开放平台提交数据使用申请，说明数据用途、应用场景、使用时限和安全保障措施等。
政务部门应当自受理申请之日起五个工作日内通过全省统一的政务数据开放平台向申请者开放所需数据；不同意开放的，应当说明理由并提供依据。
期限余量 · 「自受理申请之日起五个工作日内」
-/
def left_2c90e5b96c128b4c016dd8bb2b814a5e := remaining .workday 5
theorem rule_2c90e5b96c128b4c016dd8bb2b814a5e (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016dd8bb2b814a5e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5b96c128b4c016dd8bb2b814a5e .workday 4, left_2c90e5b96c128b4c016dd8bb2b814a5e .workday 5, left_2c90e5b96c128b4c016dd8bb2b814a5e .workday 6, left_2c90e5b96c128b4c016dd8bb2b814a5e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十一条　违反本条例第二十四条第二款规定，进入船舶大气污染物排放控制区的船舶不符合船舶相关排放要求的，由海事管理机构责令改正，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a1348f1acd7c96 := inBand 3000000 30000000
theorem rule_ff808181a0bc9b0a01a1348f1acd7c96 (fen : Nat) :
    fine_ff808181a0bc9b0a01a1348f1acd7c96 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a1348f1acd7c96 2999999, fine_ff808181a0bc9b0a01a1348f1acd7c96 3000000, fine_ff808181a0bc9b0a01a1348f1acd7c96 30000000, fine_ff808181a0bc9b0a01a1348f1acd7c96 30000001) =
    (false, true, true, false) := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文
第三十二条　对严重侵害妇女权益的行为和造成严重社会影响的侵害妇女权益事件，县级以上人民政府妇女儿童工作委员会可以向有关部门发出督促执行书。有关部门应当自接到督促执行书之日起十五个工作日内依法处理并作出答复。逾期不作出答复也不处理的，妇女儿童工作委员会可以建议同级人民政府责令其改正，并可以建议有关部门对直接负责的主管人员和其他直接责任人员给予处分。
期限余量 · 「自接到督促执行书之日起十五个工作日内」
-/
def left_ff808181841ce5d401841ddc75160357 := remaining .workday 15
theorem rule_ff808181841ce5d401841ddc75160357 (used : Nat) :
    (∃ r : Int, left_ff808181841ce5d401841ddc75160357 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181841ce5d401841ddc75160357 .workday 14, left_ff808181841ce5d401841ddc75160357 .workday 15, left_ff808181841ce5d401841ddc75160357 .workday 16, left_ff808181841ce5d401841ddc75160357 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第三十一条　经人民调解委员会调解达成调解协议后，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
人民调解委员会应当告知当事人申请司法确认的权利。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_4028abcc612777930161282f6dbf72e6 := remaining .day 30
theorem rule_4028abcc612777930161282f6dbf72e6 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f6dbf72e6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282f6dbf72e6 .day 29, left_4028abcc612777930161282f6dbf72e6 .day 30, left_4028abcc612777930161282f6dbf72e6 .day 31, left_4028abcc612777930161282f6dbf72e6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文
第十八条　建设单位应当在人民防空工程竣工后的60日内将人民防空工程档案移送人民防空主管部门备案。
期限余量 · 「60日内」
-/
def left_4028abcc612777930161285f7a811ea9 := remaining .day 60
theorem rule_4028abcc612777930161285f7a811ea9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285f7a811ea9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161285f7a811ea9 .day 59, left_4028abcc612777930161285f7a811ea9 .day 60, left_4028abcc612777930161285f7a811ea9 .day 61, left_4028abcc612777930161285f7a811ea9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第二十条　通过家庭承包方式取得的土地承包经营权，承包方有权依法按照平等协商、自愿、有偿的原则，采取转让、转包、出租、互换、代耕或者其他方式进行流转。土地承包经营权流转需经承包方家庭成员一致同意，并在流转合同中签名。
土地承包经营权采取转让方式流转的，应当经发包方同意。发包方应当自收到承包方申请后30日内答复；逾期不答复的，视为同意。采取其他方式流转土地承包经营权的，承包方应当自流转合同签订之日起30日内报发包方和乡镇人民政府备案。季节性流转的，不需报发包方同意或者备案。
承包方将土地承包经营权流转给本集体经济组织外的单位或者个人的，发包方应当在订立流转合同前，采取公示等形式告知本集体经济组织其他成员。在同等条件下，本集体经济组织成员享有优先权。
期限余量 · 「自流转合同签订之日起30日内」
-/
def left_4028abcc61277793016128006bf941be := remaining .day 30
theorem rule_4028abcc61277793016128006bf941be (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128006bf941be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128006bf941be .day 29, left_4028abcc61277793016128006bf941be .day 30, left_4028abcc61277793016128006bf941be .day 31, left_4028abcc61277793016128006bf941be .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第二十八条　规范性文件应当自公布之日起30日内，按照下列规定报送备案：
（一）省人民政府制定的规章，报送省人大常委会备案；
（二）海口市人民政府制定的规章，报送海口市人大常委会备案，同时报送省人大常委会备案；
（三）市、县、自治县人大及其常委会作出的决议、决定，报送省人大常委会备案；
（四）县级以上人民政府发布的具有普遍约束力的决定、命令、规定、办法等，报送本级人大常委会备案；
（五）区级人大及其常委会和乡镇人民代表大会作出的决议、决定等，报送上一级人大常委会备案。
期限余量 · 「自公布之日起30日内」
-/
def left_4028abcc61277793016127fd05fd3e07 := remaining .day 30
theorem rule_4028abcc61277793016127fd05fd3e07 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd05fd3e07 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fd05fd3e07 .day 29, left_4028abcc61277793016127fd05fd3e07 .day 30, left_4028abcc61277793016127fd05fd3e07 .day 31, left_4028abcc61277793016127fd05fd3e07 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文
第二十三条　企业名称，广告、招牌用语用字违反本办法规定的，由县级以上工商行政管理部门对相关责任人给予警告，责令限期改正；拒不改正的，责令限期拆除，并处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016127f973553a2b := inBand 100000 1000000
theorem rule_4028abcc61277793016127f973553a2b (fen : Nat) :
    fine_4028abcc61277793016127f973553a2b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f973553a2b 99999, fine_4028abcc61277793016127f973553a2b 100000, fine_4028abcc61277793016127f973553a2b 1000000, fine_4028abcc61277793016127f973553a2b 1000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文
第二十六条　用人单位招用人员后，应当于录用之日起三十日内到所在地公共就业服务机构为劳动者办理就业登记手续。
劳动者从事个体经营或者灵活就业的，由本人到常住地公共就业服务机构办理就业登记。
公共就业服务机构应当免费为劳动者发放就业登记证。
期限余量 · 「三十日内」
-/
def left_ff8081819bdff260019be8b748454259 := remaining .day 30
theorem rule_ff8081819bdff260019be8b748454259 (used : Nat) :
    (∃ r : Int, left_ff8081819bdff260019be8b748454259 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819bdff260019be8b748454259 .day 29, left_ff8081819bdff260019be8b748454259 .day 30, left_ff8081819bdff260019be8b748454259 .day 31, left_ff8081819bdff260019be8b748454259 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文
第六条　工会主席、副主席、委员和经费审查委员会主任、副主任由会员大会或者会员代表大会选举产生，实行任期制，可以连选连任。上级工会可以推荐基层工会主席候选人。
企业、事业单位、社会组织的主要负责人、法定代表人、合伙人及其近亲属不得作为本单位工会委员会委员、常务委员会委员和主席、副主席的人选。
工会主席、副主席任期未满，不得随意调动其工作；确因工作需要调动，在作出决定前，应当以书面形式征得本级工会委员会和上一级工会的同意。本级工会和上一级工会应当自接到征求意见函之日起十五日内以书面形式作出答复；逾期未答复的，视为同意。
期限余量 · 「自接到征求意见函之日起十五日内」
-/
def left_ff80818196802109019685863d821dab := remaining .day 15
theorem rule_ff80818196802109019685863d821dab (used : Nat) :
    (∃ r : Int, left_ff80818196802109019685863d821dab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818196802109019685863d821dab .day 14, left_ff80818196802109019685863d821dab .day 15, left_ff80818196802109019685863d821dab .day 16, left_ff80818196802109019685863d821dab .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第三十条　采购人应当自供应商履行完合同义务之日起10日内组织验收。大型或者复杂的政府采购项目，采购人应当邀请质量检测机构参加验收。
采购人出具的验收合格报告或者产品验收单是支付政府采购项目资金的必备文件。
期限余量 · 「自供应商履行完合同义务之日起10日内」
-/
def left_4028abcc61277793016127efbb4b2f8b := remaining .day 10
theorem rule_4028abcc61277793016127efbb4b2f8b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127efbb4b2f8b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127efbb4b2f8b .day 9, left_4028abcc61277793016127efbb4b2f8b .day 10, left_4028abcc61277793016127efbb4b2f8b .day 11, left_4028abcc61277793016127efbb4b2f8b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第三十一条　村民委员会成员实行任期和离任经济责任审计。
任期和离任经济责任审计由县级人民政府农业农村部门、财政部门或者乡镇人民政府负责组织。
审计结果应当公布，其中因被罢免或者辞职进行经济责任审计的，审计结果应当在被罢免或者辞职正式生效之日起三十日内公布；因任期届满进行离任经济责任审计的，审计结果应当在下一届村民委员会选举之前公布。
期限余量 · 「三十日内」
-/
def left_ff8081819b697220019bdae514d74e52 := remaining .day 30
theorem rule_ff8081819b697220019bdae514d74e52 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019bdae514d74e52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697220019bdae514d74e52 .day 29, left_ff8081819b697220019bdae514d74e52 .day 30, left_ff8081819b697220019bdae514d74e52 .day 31, left_ff8081819b697220019bdae514d74e52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文
第二十七条　有关单位违反本办法规定，对残疾人不提供优惠服务或者不执行减免收费的，由相关行政主管部门责令改正；逾期不改正的，可处一千元以上五千元以下的罚款，并依照有关规定对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161285ec95c1dfb := inBand 100000 500000
theorem rule_4028abcc612777930161285ec95c1dfb (fen : Nat) :
    fine_4028abcc612777930161285ec95c1dfb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161285ec95c1dfb 99999, fine_4028abcc612777930161285ec95c1dfb 100000, fine_4028abcc612777930161285ec95c1dfb 500000, fine_4028abcc612777930161285ec95c1dfb 500001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文
第二十三条　违反本办法规定，有下列行为之一的，由县级以上卫生健康主管部门予以制止，并根据情节给予警告，没收违法所得，对单位处五千元以上二万元以下、对个人处一千元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）擅自从事助产技术工作的；
（二）违反规定开展家庭接生的；
（三）擅自增加或者减少婚前医学检查项目的；
（四）伪造、变造、出卖本办法规定的合格证或者有关证明的；
（五）擅自向当事人提供胎儿性别信息的。
医疗保健机构工作人员有前款所列行为之一的，由其所在单位或者卫生健康主管部门根据情节给予处分；情节严重的，依法取消执业资格。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181841ce5d401841de4fa56039f := inBand 100000 500000
theorem rule_ff808181841ce5d401841de4fa56039f (fen : Nat) :
    fine_ff808181841ce5d401841de4fa56039f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181841ce5d401841de4fa56039f 99999, fine_ff808181841ce5d401841de4fa56039f 100000, fine_ff808181841ce5d401841de4fa56039f 500000, fine_ff808181841ce5d401841de4fa56039f 500001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第十六条　水土保持方案实行分级审批制度。县级以上有关部门审批、核准或者备案的生产建设项目，其水土保持方案由同级水行政主管部门审批。
县级以上水行政主管部门应当自收到水土保持方案之日起十五个工作日内，作出是否予以批准的决定。不予批准的，应当书面说明理由。
期限余量 · 「自收到水土保持方案之日起十五个工作日内」
-/
def left_ff8080816eb1afb8016eba7fbd82678b := remaining .workday 15
theorem rule_ff8080816eb1afb8016eba7fbd82678b (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eba7fbd82678b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816eb1afb8016eba7fbd82678b .workday 14, left_ff8080816eb1afb8016eba7fbd82678b .workday 15, left_ff8080816eb1afb8016eba7fbd82678b .workday 16, left_ff8080816eb1afb8016eba7fbd82678b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文
第十五条　经有审批权的人民政府批准同意的用海项目，由同级自然资源和规划主管部门出具项目用海批复文件。
沿海市、县、自治县人民政府应当在办理项目用海审批事项后五个工作日内报省人民政府自然资源和规划主管部门备案。
海域使用申请不予批准的，自然资源和规划主管部门应当书面通知用海申请人。
期限余量 · 「五个工作日内」
-/
def left_ff808181927f0e7b0196d1eca909757e := remaining .workday 5
theorem rule_ff808181927f0e7b0196d1eca909757e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196d1eca909757e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f0e7b0196d1eca909757e .workday 4, left_ff808181927f0e7b0196d1eca909757e .workday 5, left_ff808181927f0e7b0196d1eca909757e .workday 6, left_ff808181927f0e7b0196d1eca909757e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文
第十八条　实行"三包"的商品，有下列情形之一的，消费者有权选择换货，销售者应当免费为消费者调换同型号同规格的商品：
(一)自售出之日起15日内，发生性能故障的；
(二)在"三包"有效期内两次修理仍不能正常使用的；
(三)在"三包"有效期内，因生产者未供应零配件，自送修之日起超过90日未修好的。
期限余量 · 「自售出之日起15日内」
-/
def left_4028abcc61277793016127ee20c92dea := remaining .day 15
theorem rule_4028abcc61277793016127ee20c92dea (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee20c92dea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127ee20c92dea .day 14, left_4028abcc61277793016127ee20c92dea .day 15, left_4028abcc61277793016127ee20c92dea .day 16, left_4028abcc61277793016127ee20c92dea .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文
第十四条　单位和个人使用水域、滩涂养殖规划确定用于养殖业的全民所有的水域、滩涂的，应当依法向市、县（区）、自治县人民政府渔业行政主管部门申请养殖证，由市、县（区）、自治县人民政府核发养殖证。但跨市、县、自治县养殖的，应当向省人民政府渔业行政主管部门申请养殖证，由省人民政府核发养殖证。
县级以上人民政府渔业行政主管部门应当在受理申请之日起10个工作日内对申请材料进行书面审查和实地核查。符合规定的，应当在5个工作日内报请同级人民政府批准；不符合规定的，应当书面告知申请人并说明理由。
集体所有或者全民所有的由农业集体经济组织使用的水域、滩涂，可以由个人或者集体承包，从事养殖生产。
从事养殖生产的单位和个人应当按照养殖证核定的内容进行生产。
期限余量 · 「10个工作日内」
-/
def left_4028abcc6127779301612807224748e7 := remaining .workday 10
theorem rule_4028abcc6127779301612807224748e7 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612807224748e7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612807224748e7 .workday 9, left_4028abcc6127779301612807224748e7 .workday 10, left_4028abcc6127779301612807224748e7 .workday 11, left_4028abcc6127779301612807224748e7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第二十三条　规划部门在审批城市道路沿线的大型建筑建设项目时，应当事先征求公安机关交通管理部门的意见，公安机关交通管理部门应当在5个工作日内出具书面意见。
期限余量 · 「5个工作日内」
-/
def left_4028abcc61277793016127f44a5f3461 := remaining .workday 5
theorem rule_4028abcc61277793016127f44a5f3461 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f44a5f3461 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127f44a5f3461 .workday 4, left_4028abcc61277793016127f44a5f3461 .workday 5, left_4028abcc61277793016127f44a5f3461 .workday 6, left_4028abcc61277793016127f44a5f3461 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文
第十三条　人工繁育省重点保护野生动物的，应当向市、县、自治县人民政府野生动物保护主管部门备案。
违反前款规定的，由市、县、自治县人民政府野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818793d8520187b64a4fb54af8 := inBand 50000 200000
theorem rule_ff8081818793d8520187b64a4fb54af8 (fen : Nat) :
    fine_ff8081818793d8520187b64a4fb54af8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818793d8520187b64a4fb54af8 49999, fine_ff8081818793d8520187b64a4fb54af8 50000, fine_ff8081818793d8520187b64a4fb54af8 200000, fine_ff8081818793d8520187b64a4fb54af8 200001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文
第十三条　集会、游行、示威的负责人对不许可的决定不服的，可以在接到通知之日起3日内，用书面向主管机关的同级人民政府申请复议。人民政府应当自接到申请复议书之日起3日内作出复议决定。撤销原决定的，应作出许可决定，并及时送达集会、游行、示威的负责人，同时将副本抄送主管机关。
期限余量 · 「自接到申请复议书之日起3日内」
-/
def left_4028abcc612777930161284a7785095a := remaining .day 3
theorem rule_4028abcc612777930161284a7785095a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284a7785095a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161284a7785095a .day 2, left_4028abcc612777930161284a7785095a .day 3, left_4028abcc612777930161284a7785095a .day 4, left_4028abcc612777930161284a7785095a .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文
第五十六条　审计机关出具的审计报告、审计调查报告中提出的审计建议，被审计（调查）单位和有关部门、单位应当采纳，并将采纳情况自收到报告之日起90日内书面告知审计机关。对审计建议有异议的，可以向审计机关提出事实和理由，审计机关应当予以处理。
期限余量 · 「自收到报告之日起90日内」
-/
def left_4028abcc612777930161288b963e4238 := remaining .day 90
theorem rule_4028abcc612777930161288b963e4238 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288b963e4238 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc612777930161288b963e4238 .day 89, left_4028abcc612777930161288b963e4238 .day 90, left_4028abcc612777930161288b963e4238 .day 91, left_4028abcc612777930161288b963e4238 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文
第十六条　缴款人要求退付的，应当向执收单位提出书面申请。执收单位应当自受理之日起5个工作日内审核，对不符合退付规定的，直接答复并说明理由；对符合退付规定的，报同级财政部门审批。财政部门应当自受理之日起10个工作日内办理审批和退付。执收单位应当自收到退付款项之日起3个工作日内退还缴款人。国家和本省另有规定的，从其规定。
期限余量 · 「自受理之日起10个工作日内」
-/
def left_4028abcc61277793016127fb04f73beb := remaining .workday 10
theorem rule_4028abcc61277793016127fb04f73beb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fb04f73beb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127fb04f73beb .workday 9, left_4028abcc61277793016127fb04f73beb .workday 10, left_4028abcc61277793016127fb04f73beb .workday 11, left_4028abcc61277793016127fb04f73beb .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文
第四十九条　违反本条例第十四条规定，在城区道路抛洒、焚烧丧葬祭奠物的，由相关行政执法部门责令改正；拒不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff808081752b7d4301756987c28c3ab2 := inBand 100000 200000
theorem rule_ff808081752b7d4301756987c28c3ab2 (fen : Nat) :
    fine_ff808081752b7d4301756987c28c3ab2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff808081752b7d4301756987c28c3ab2 99999, fine_ff808081752b7d4301756987c28c3ab2 100000, fine_ff808081752b7d4301756987c28c3ab2 200000, fine_ff808081752b7d4301756987c28c3ab2 200001) =
    (false, true, true, false) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第四十一条　违反本规定第十三条第一款规定，旅游景区未设置符合国家、行业和地方标准的中英文导向、解说标识的，由县级以上人民政府旅游主管部门给予警告，责令改正；拒不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_4028abcc61277793016127f424633435 := inBand 200000 2000000
theorem rule_4028abcc61277793016127f424633435 (fen : Nat) :
    fine_4028abcc61277793016127f424633435 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127f424633435 199999, fine_4028abcc61277793016127f424633435 200000, fine_4028abcc61277793016127f424633435 2000000, fine_4028abcc61277793016127f424633435 2000001) =
    (false, true, true, false) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第二十六条　无线电台执照的有效期不超过无线电频率的使用期限。无线电台执照使用期限届满需要延期的，应当在期限届满三十个工作日前向省人民政府无线电主管部门提出申请。省人民政府无线电主管部门应当自受理之日起八个工作日内作出准予延期或者不予延期的决定。不予延期的，应当书面说明理由。申请未获延期批准或者逾期未申请的，省人民政府无线电主管部门应当注销无线电台执照。
期限余量 · 「自受理之日起八个工作日内」
-/
def left_ff8081818073c85f01807482111b126b := remaining .workday 8
theorem rule_ff8081818073c85f01807482111b126b (used : Nat) :
    (∃ r : Int, left_ff8081818073c85f01807482111b126b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 8 :=
  remaining_iff .workday 8 used
example : (left_ff8081818073c85f01807482111b126b .workday 7, left_ff8081818073c85f01807482111b126b .workday 8, left_ff8081818073c85f01807482111b126b .workday 9, left_ff8081818073c85f01807482111b126b .day 8) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文
第二十六条　违反本条例第十四条规定，饲养动物的单位和个人对规定禁止免疫的病种实施免疫的，由县级以上人民政府农业农村主管部门处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819150458d01919e0d5fcd3f9b := inBand 100000 500000
theorem rule_ff8081819150458d01919e0d5fcd3f9b (fen : Nat) :
    fine_ff8081819150458d01919e0d5fcd3f9b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819150458d01919e0d5fcd3f9b 99999, fine_ff8081819150458d01919e0d5fcd3f9b 100000, fine_ff8081819150458d01919e0d5fcd3f9b 500000, fine_ff8081819150458d01919e0d5fcd3f9b 500001) =
    (false, true, true, false) := by decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文
第三十条　违反本条例第二十二条规定，无障碍设施的所有权人或者管理人未设置符合标准的无障碍标志标识，或者未及时对损毁、脱落的无障碍标志标识进行修复，导致无法正常使用的，由有关主管部门责令限期改正；逾期不改正的，由有关主管部门给予一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081713927d10171c02d3dec1b9a := inBand 100000 1000000
theorem rule_ff808081713927d10171c02d3dec1b9a (fen : Nat) :
    fine_ff808081713927d10171c02d3dec1b9a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081713927d10171c02d3dec1b9a 99999, fine_ff808081713927d10171c02d3dec1b9a 100000, fine_ff808081713927d10171c02d3dec1b9a 1000000, fine_ff808081713927d10171c02d3dec1b9a 1000001) =
    (false, true, true, false) := by decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文
第十六条　违反本规定第七条规定，进入机动车低排放区域或者零排放区域的机动车未达到相关要求的，由县级以上人民政府公安机关交通管理部门对机动车驾驶人处警告或者二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a13483cf097c13 := inBand 2000 20000
theorem rule_ff808181a0bc9b0a01a13483cf097c13 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13483cf097c13 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13483cf097c13 1999, fine_ff808181a0bc9b0a01a13483cf097c13 2000, fine_ff808181a0bc9b0a01a13483cf097c13 20000, fine_ff808181a0bc9b0a01a13483cf097c13 20001) =
    (false, true, true, false) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第四十三条　村民委员会成员要求辞去职务的，应当以书面形式向村民委员会提出，村民委员会应当自收到辞职申请之日起三十日内召开村民会议或者村民代表会议，并以投票或者举手方式表决通过，其职务自村民会议或者村民代表会议审议通过之日起终止。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819b697220019b73a9d5560fdb := remaining .day 30
theorem rule_ff8081819b697220019b73a9d5560fdb (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b73a9d5560fdb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697220019b73a9d5560fdb .day 29, left_ff8081819b697220019b73a9d5560fdb .day 30, left_ff8081819b697220019b73a9d5560fdb .day 31, left_ff8081819b697220019b73a9d5560fdb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十六条　违反本规定第十条第四项、第八项的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，并可处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161288b9ca8423c := inBand 500000 5000000
theorem rule_4028abcc612777930161288b9ca8423c (fen : Nat) :
    fine_4028abcc612777930161288b9ca8423c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc612777930161288b9ca8423c 499999, fine_4028abcc612777930161288b9ca8423c 500000, fine_4028abcc612777930161288b9ca8423c 5000000, fine_4028abcc612777930161288b9ca8423c 5000001) =
    (false, true, true, false) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第四十七条　违反本条例第二十三条第二款规定，销售转基因林木种子，未使用明显的文字标注并提示使用时安全控制措施的，由县级以上人民政府林业主管部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016c83601d433e90 := inBand 500000 5000000
theorem rule_2c90e5ba6a291d8f016c83601d433e90 (fen : Nat) :
    fine_2c90e5ba6a291d8f016c83601d433e90 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016c83601d433e90 499999, fine_2c90e5ba6a291d8f016c83601d433e90 500000, fine_2c90e5ba6a291d8f016c83601d433e90 5000000, fine_2c90e5ba6a291d8f016c83601d433e90 5000001) =
    (false, true, true, false) := by decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文
第十四条　负有查处职责的机关处理正在建设的城镇违法建筑，应当自发现或者受理举报之日起30个工作日内作出处理决定；案情特别重大或者复杂的，经负有查处职责的机关主要负责人批准，可以适当延期，但最长不得超过60个工作日。
负有查处职责的机关处理已经建成的城镇违法建筑，应当自发现或者受理举报之日起45个工作日内作出处理决定；案情特别重大或者复杂的，经负有查处职责的机关主要负责人批准，可以适当延期，但最长不得超过90个工作日。
期限余量 · 「自发现或者受理举报之日起30个工作日内」
-/
def left_4028abcc6127779301612805e6604794 := remaining .workday 30
theorem rule_4028abcc6127779301612805e6604794 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612805e6604794 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc6127779301612805e6604794 .workday 29, left_4028abcc6127779301612805e6604794 .workday 30, left_4028abcc6127779301612805e6604794 .workday 31, left_4028abcc6127779301612805e6604794 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第十九条　校外托管机构违反本规定第八条第一款第二项至第四项的，由市场监督管理部门责令改正；拒不改正的，给予警告，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff80818190734f1d01912bb26f410144 := inBand 500000 3000000
theorem rule_ff80818190734f1d01912bb26f410144 (fen : Nat) :
    fine_ff80818190734f1d01912bb26f410144 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818190734f1d01912bb26f410144 499999, fine_ff80818190734f1d01912bb26f410144 500000, fine_ff80818190734f1d01912bb26f410144 3000000, fine_ff80818190734f1d01912bb26f410144 3000001) =
    (false, true, true, false) := by decide

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文
第十五条　单位和个人持有介绍信或者身份证、工作证等合法证明，可以利用已开放的档案。档案馆不按规定开放利用档案的，单位和个人可以向档案主管部门投诉；档案主管部门应当及时调查处理，并在接到投诉之日起六十日内将处理结果告知投诉人。
期限余量 · 「六十日内」
-/
def left_ff8081819c46fdc3019c4f9c086f352b := remaining .day 60
theorem rule_ff8081819c46fdc3019c4f9c086f352b (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019c4f9c086f352b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819c46fdc3019c4f9c086f352b .day 59, left_ff8081819c46fdc3019c4f9c086f352b .day 60, left_ff8081819c46fdc3019c4f9c086f352b .day 61, left_ff8081819c46fdc3019c4f9c086f352b .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文
第五十九条　违反本条例规定，破坏和侵占森林防火标志、宣传牌、瞭望台（塔）、隔离带等设施设备的，依法赔偿损失，由县级以上人民政府林业主管部门责令停止违法行为，对个人处500元以上2000元以下罚款，对单位处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_4028abcc6127779301612802a5fc4444 := inBand 1000000 3000000
theorem rule_4028abcc6127779301612802a5fc4444 (fen : Nat) :
    fine_4028abcc6127779301612802a5fc4444 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612802a5fc4444 999999, fine_4028abcc6127779301612802a5fc4444 1000000, fine_4028abcc6127779301612802a5fc4444 3000000, fine_4028abcc6127779301612802a5fc4444 3000001) =
    (false, true, true, false) := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文
第五十条　违反本条例第十四条第二款规定，气象灾害防御重点单位未做好气象灾害防御准备工作的，由市、县、自治县气象主管机构责令限期改正；逾期仍不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80808172b5f6e301730d56e2c927a1 := inBand 1000000 3000000
theorem rule_ff80808172b5f6e301730d56e2c927a1 (fen : Nat) :
    fine_ff80808172b5f6e301730d56e2c927a1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808172b5f6e301730d56e2c927a1 999999, fine_ff80808172b5f6e301730d56e2c927a1 1000000, fine_ff80808172b5f6e301730d56e2c927a1 3000000, fine_ff80808172b5f6e301730d56e2c927a1 3000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第五十九条　违反本条例规定，在禁养区内建设畜禽养殖场、养殖小区的，由县级以上人民政府环境保护主管部门责令改正；拒不改正的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_4028abcc612777930161282e11ec716b := inBand 3000000 10000000
theorem rule_4028abcc612777930161282e11ec716b (fen : Nat) :
    fine_4028abcc612777930161282e11ec716b fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161282e11ec716b 2999999, fine_4028abcc612777930161282e11ec716b 3000000, fine_4028abcc612777930161282e11ec716b 10000000, fine_4028abcc612777930161282e11ec716b 10000001) =
    (false, true, true, false) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第十四条　县级以上人民政府水行政主管部门应当自颁发河道采砂许可证之日起五个工作日内，将河道采砂许可证办理情况书面告知公安、自然资源、交通运输、航道、生态环境、海洋、农业农村、海事和铁路等部门，并向社会公布。
县级以上人民政府水行政主管部门颁发采砂许可证后十个工作日内，应当在采砂点岸上明显位置设立公告牌，载明采砂许可证号、采砂单位或者个人名称、开采范围、开采量、采砂船舶证号、联系方式等，接受社会监督。
期限余量 · 「自颁发河道采砂许可证之日起五个工作日内」
-/
def left_ff8081819b697249019bc5cc33ee46b1 := remaining .workday 5
theorem rule_ff8081819b697249019bc5cc33ee46b1 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bc5cc33ee46b1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819b697249019bc5cc33ee46b1 .workday 4, left_ff8081819b697249019bc5cc33ee46b1 .workday 5, left_ff8081819b697249019bc5cc33ee46b1 .workday 6, left_ff8081819b697249019bc5cc33ee46b1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第十一条　公安边防机关应当在其办证场所和部门网站上公示办理出海边防证件的依据、条件、程序、期限、需要提交的材料等；对申请材料不齐全的，应当一次告知申请人需要补正的全部内容。
公安边防机关应当自受理申请之日起3个工作日内办理完毕，对符合条件的，应当发放相关证件；能够当场办理的，应当当场办理；对不符合条件的，应当说明理由，并书面告知当事人。
出海边防证件由市、县、自治县公安边防机关签发，必要时也可以委托公安边防派出所签发。
期限余量 · 「自受理申请之日起3个工作日内」
-/
def left_4028abcc612777930161286909d027af := remaining .workday 3
theorem rule_4028abcc612777930161286909d027af (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286909d027af .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc612777930161286909d027af .workday 2, left_4028abcc612777930161286909d027af .workday 3, left_4028abcc612777930161286909d027af .workday 4, left_4028abcc612777930161286909d027af .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文
第二十七条　违反本规定第二十二条规定的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复原状，并处3000元以上3万元以下的罚款。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def fine_ff80818181951e170181a3fd91883618 := inBand 300000 3000000
theorem rule_ff80818181951e170181a3fd91883618 (fen : Nat) :
    fine_ff80818181951e170181a3fd91883618 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80818181951e170181a3fd91883618 299999, fine_ff80818181951e170181a3fd91883618 300000, fine_ff80818181951e170181a3fd91883618 3000000, fine_ff80818181951e170181a3fd91883618 3000001) =
    (false, true, true, false) := by decide

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文
第十五条　法律援助人员应当在法律援助事项办理结束之日起三十日内，向法律援助机构提交有关法律文书的副本或者复印件、办理情况报告等材料。
法律援助机构应当自收到法律援助事项办理情况报告等材料之日起三十日内，向法律援助人员支付法律援助补贴。法律援助机构工作人员及其他承办法律援助事项具有公职身份的人员不得领取法律援助补贴。办理事项产生的成本费用，按有关规定据实报销。
法律援助补贴的标准，由省人民政府司法行政部门会同财政部门，根据本省经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等确定，并实行动态调整。
期限余量 · 「自收到法律援助事项办理情况报告等材料之日起三十日内」
-/
def left_ff8081818180a22501819391cd4108f1 := remaining .day 30
theorem rule_ff8081818180a22501819391cd4108f1 (used : Nat) :
    (∃ r : Int, left_ff8081818180a22501819391cd4108f1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818180a22501819391cd4108f1 .day 29, left_ff8081818180a22501819391cd4108f1 .day 30, left_ff8081818180a22501819391cd4108f1 .day 31, left_ff8081818180a22501819391cd4108f1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文
第十三条　违反本规定，有下列情形之一的，其他有关法律、法规有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由公安机关海岸管理部门按照下列规定处罚：
（一）出海船舶未报告或者未如实报告信息的，责令改正，处警告或者五百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款；
（二）从事旅游观光、休闲渔业等经营性活动的船舶经营者未查验、如实登记乘船人员身份或者未对随船携带的物品进行安全检查的，责令改正，给予警告，并可处二千元以上一万元以下罚款；
（三）雇用或者载运未持有有效身份证件的人员出海的，处五百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款；有违法所得的，没收违法所得；
（四）出海船舶在划定的停泊点外停泊、装卸货物和上下人员的，责令改正，给予警告，并可处五百元以下罚款；情节严重的，处五百元以上一千元以下罚款；
（五）擅自将外国籍（含无国籍）或者香港及澳门特别行政区、台湾地区的船舶引领到非指定或者未对上述船舶开放的港口、锚地停靠的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；
（六）非法接载、运输游客出海的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；有违法所得的，没收违法所得；
（七）实施妨害海岸公共安全行为的，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818e750883018f03cf4e8d1f7c := inBand 200000 1000000
theorem rule_ff8081818e750883018f03cf4e8d1f7c (fen : Nat) :
    fine_ff8081818e750883018f03cf4e8d1f7c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818e750883018f03cf4e8d1f7c 199999, fine_ff8081818e750883018f03cf4e8d1f7c 200000, fine_ff8081818e750883018f03cf4e8d1f7c 1000000, fine_ff8081818e750883018f03cf4e8d1f7c 1000001) =
    (false, true, true, false) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文
第三十三条　未经批准引进海洋动植物物种对海洋生态环境造成危害的，由渔业行政主管部门处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161285af9861a57 := inBand 500000 5000000
theorem rule_4028abcc612777930161285af9861a57 (fen : Nat) :
    fine_4028abcc612777930161285af9861a57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285af9861a57 499999, fine_4028abcc612777930161285af9861a57 500000, fine_4028abcc612777930161285af9861a57 5000000, fine_4028abcc612777930161285af9861a57 5000001) =
    (false, true, true, false) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文
第十三条　行政检查主体结合数据分析，对有证据证明以捏造事实、伪造证据、隐瞒真相等方式恶意投诉举报的，可以不予检查。
对于已经办结且未提出新理由或者新线索的重复投诉举报，可以不予检查。
不予检查的，应当自收到投诉举报之日起十个工作日内告知投诉举报人并说明理由。
期限余量 · 「自收到投诉举报之日起十个工作日内」
-/
def left_ff808181989c88400198a15a1b8c2bf4 := remaining .workday 10
theorem rule_ff808181989c88400198a15a1b8c2bf4 (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a15a1b8c2bf4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181989c88400198a15a1b8c2bf4 .workday 9, left_ff808181989c88400198a15a1b8c2bf4 .workday 10, left_ff808181989c88400198a15a1b8c2bf4 .workday 11, left_ff808181989c88400198a15a1b8c2bf4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文
第二十二条　违反本条例第十条第二款规定，擅自移动或者破坏重要湿地保护标志的，由市、县、自治县人民政府有关部门责令改正，处五百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款；造成损失的，应当予以赔偿。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818c24df58018c90b364017ee8 := inBand 200000 500000
theorem rule_ff8081818c24df58018c90b364017ee8 (fen : Nat) :
    fine_ff8081818c24df58018c90b364017ee8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818c24df58018c90b364017ee8 199999, fine_ff8081818c24df58018c90b364017ee8 200000, fine_ff8081818c24df58018c90b364017ee8 500000, fine_ff8081818c24df58018c90b364017ee8 500001) =
    (false, true, true, false) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第二十四条　需要使用管道燃气的用户，可以要求当地管道燃气经营者供气。
管道燃气用户安装、改装、拆除固定的燃气设施或者改变燃气用途的，应当向管道燃气经营者提出申请，办理有关手续，并按照国家有关工程建设标准实施作业。管道燃气经营者应当自收到申请之日起五日内答复。
期限余量 · 「自收到申请之日起五日内」
-/
def left_ff808181927f0e7b0193af6a146456ea := remaining .day 5
theorem rule_ff808181927f0e7b0193af6a146456ea (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193af6a146456ea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f0e7b0193af6a146456ea .day 4, left_ff808181927f0e7b0193af6a146456ea .day 5, left_ff808181927f0e7b0193af6a146456ea .day 6, left_ff808181927f0e7b0193af6a146456ea .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文
第三十七条　违反本条例第二十四条第一款规定，易孳生病媒生物场所病媒生物密度超过国家规定标准范围的，由爱卫会办事机构责令改正，市、县、自治县综合行政执法机构可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081752b7d43017554c2ca952329 := inBand 100000 1000000
theorem rule_ff808081752b7d43017554c2ca952329 (fen : Nat) :
    fine_ff808081752b7d43017554c2ca952329 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d43017554c2ca952329 99999, fine_ff808081752b7d43017554c2ca952329 100000, fine_ff808081752b7d43017554c2ca952329 1000000, fine_ff808081752b7d43017554c2ca952329 1000001) =
    (false, true, true, false) := by decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第二十四条　违反本规定，在珊瑚礁自然保护区内围海造地和修建损害自然保护区的海上、海岸设施，或者非法占用、填毁珊瑚礁的，由海洋主管部门责令停止违法行为，限期采取补救措施；对珊瑚礁造成破坏的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127f7540737cf := inBand 5000000 10000000
theorem rule_4028abcc61277793016127f7540737cf (fen : Nat) :
    fine_4028abcc61277793016127f7540737cf fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127f7540737cf 4999999, fine_4028abcc61277793016127f7540737cf 5000000, fine_4028abcc61277793016127f7540737cf 10000000, fine_4028abcc61277793016127f7540737cf 10000001) =
    (false, true, true, false) := by decide

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文
第二十五条　  违反本规定，破坏或者擅自移动生态保护红线地理界标、宣传牌和警示标志的，由市、县、自治县人民政府综合行政执法机构责令恢复原状，可处以一千元以上二千元以下的罚款;情节严重的，处以二千元以上五千元以下的罚款;造成损失的，应当依法予以赔偿。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def fine_ff80818181951d9b0181a8bc79664369 := inBand 100000 200000
theorem rule_ff80818181951d9b0181a8bc79664369 (fen : Nat) :
    fine_ff80818181951d9b0181a8bc79664369 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff80818181951d9b0181a8bc79664369 99999, fine_ff80818181951d9b0181a8bc79664369 100000, fine_ff80818181951d9b0181a8bc79664369 200000, fine_ff80818181951d9b0181a8bc79664369 200001) =
    (false, true, true, false) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第二十五条　种植的植物应当与电信设施保持安全距离。
对电信设施保护范围内原有不符合法律法规和国家技术规范强制性要求的安全距离规定的植物，其所有者应当在电信业务经营者告知的期限内予以修剪；拒不修剪的，由电信业务经营者自行修剪。
对电信设施保护范围内新种植或者自然生长的、可能危及电信设施安全的植物，电信设施产权人或者管理人应当征得园林绿化行政部门或者林业行政部门的同意，按照规定的安全距离直接予以修剪、砍伐，并不予赔偿、补偿。
因不可抗力、自然灾害或者生产、交通等事故，造成植物倾斜、倒伏直接危及电信设施安全的，电信业务经营者可以先行修剪、扶正、砍伐或者采取其他必要的安全处理措施，并应当自采取措施之日起三日内告知植物管理人并补办相关手续。
新建、改建、扩建电信线路通过林地时，需要砍伐林木的，应当依法办理林木采伐手续，电信业务经营者应当依法给予林地、林木所有人或者使用权人一次性经济补偿。
经济补偿标准应当与当地国民经济发展水平相适应。具体标准由省人民政府制定。
期限余量 · 「自采取措施之日起三日内」
-/
def left_ff808081752b7d43017673bd55e40747 := remaining .day 3
theorem rule_ff808081752b7d43017673bd55e40747 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017673bd55e40747 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081752b7d43017673bd55e40747 .day 2, left_ff808081752b7d43017673bd55e40747 .day 3, left_ff808081752b7d43017673bd55e40747 .day 4, left_ff808081752b7d43017673bd55e40747 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第十五条　在电力线路保护区内不得种植危及电力设施安全的高秆植物，不得堆放可能危及电力设施安全的物品。
电力线路保护区内新种植或者自然生长的高秆植物可能危及电力设施安全的，应当按照以下规定办理：
（一）在城镇规划区范围内的，电力设施所有人或者管理人应当根据涉及城镇绿地、林地情况征得园林绿化主管部门或者林业主管部门同意后按照规定的安全距离，以兼顾线路安全和树木正常生长为原则直接予以修剪、砍伐，或者由园林绿化主管部门予以修剪、砍伐，在林地范围内的，可以向林业主管部门申请砍伐，并不予赔偿、补偿；
（二）在城镇规划区范围外的，电力设施所有人或者管理人可以按照规定的安全距离直接予以修剪；严重危及电力设施安全的，且在林地范围内的，可以向林业主管部门申请砍伐，并不予赔偿、补偿。
对电力设施保护范围周边和电力线路保护区外危及电力设施安全的高秆植物，参照前款的规定处理。
园林绿化管理责任人应当在每年台风来临前对电力线路保护区内高秆植物进行防风加固、修剪或者砍伐。
因台风、特大暴雨、地震、泥石流等紧急情况，对可能危及电力设施安全的高秆植物，供电企业可以先行修剪、扶正、砍伐或者采取其他必要的安全处理措施，于采取措施之日起三日内告知高秆植物所有人或者管理人，并自紧急情况或者事故结束之日起三十日内补办相关手续。
涉及古树名木的，应当按照法律法规的有关规定执行。
期限余量 · 「自紧急情况或者事故结束之日起三十日内」
-/
def left_ff80818199e72aa4019a15328b294c8b := remaining .day 30
theorem rule_ff80818199e72aa4019a15328b294c8b (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a15328b294c8b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72aa4019a15328b294c8b .day 29, left_ff80818199e72aa4019a15328b294c8b .day 30, left_ff80818199e72aa4019a15328b294c8b .day 31, left_ff80818199e72aa4019a15328b294c8b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第十九条　探矿权人应当自实施勘查之日起十日内向省和所在地市、县、自治县人民政府自然资源主管部门书面报告施工情况。
探矿权人应当按照有关规定填报和公示矿产资源勘查年度信息。
期限余量 · 「自实施勘查之日起十日内」
-/
def left_ff8081817cbadfae017ccc1716115782 := remaining .day 10
theorem rule_ff8081817cbadfae017ccc1716115782 (used : Nat) :
    (∃ r : Int, left_ff8081817cbadfae017ccc1716115782 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817cbadfae017ccc1716115782 .day 9, left_ff8081817cbadfae017ccc1716115782 .day 10, left_ff8081817cbadfae017ccc1716115782 .day 11, left_ff8081817cbadfae017ccc1716115782 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文
第四十一条　对否决决定不服的，可以在收到否决决定书之日起15日内向作出否决决定的上一级社会治安综合治理委员会申请复议。受理复议的机构，应当在收到复议申请书之日起1个月内作出复议决定。复议期间原决定暂不执行。对复议的决定仍不服的，由受理复议的机构提交同级人民政府作出最后决定。
期限余量 · 「15日内」
-/
def left_4028abcc61277793016128009c7641fb := remaining .day 15
theorem rule_4028abcc61277793016128009c7641fb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128009c7641fb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128009c7641fb .day 14, left_4028abcc61277793016128009c7641fb .day 15, left_4028abcc61277793016128009c7641fb .day 16, left_4028abcc61277793016128009c7641fb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文
第二十条　违反本规定，在红树林自然保护区内从事畜禽饲养、水产养殖的，由红树林自然保护区管理机构责令停止违法行为，未对红树林造成毁坏的，处五百元以上一万元以下罚款；对红树林造成毁坏的，依照本规定第十九条处理。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def fine_ff8081818c24df58018c90aa306b7e74 := inBand 50000 1000000
theorem rule_ff8081818c24df58018c90aa306b7e74 (fen : Nat) :
    fine_ff8081818c24df58018c90aa306b7e74 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (fine_ff8081818c24df58018c90aa306b7e74 49999, fine_ff8081818c24df58018c90aa306b7e74 50000, fine_ff8081818c24df58018c90aa306b7e74 1000000, fine_ff8081818c24df58018c90aa306b7e74 1000001) =
    (false, true, true, false) := by decide

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文
第十六条　县级以上人民政府统计机构有权对本行政区域内的统计调查对象进行监督检查，有关单位和个人不得拒绝、阻碍检查。在调查统计违法行为或者核查统计数据时，有权发出统计检查查询书，向被检查对象查询有关事项。被检查对象应当自接到统计检查查询书之日起十五日内作出答复，并提供相关证明和资料。
县级以上人民政府统计机构应当根据需要配备统计执法人员，负责统计监督检查工作。统计执法人员从事统计监督检查工作应当取得统计执法证。
期限余量 · 「自接到统计检查查询书之日起十五日内」
-/
def left_ff80818188d322d501898c6d8d2e6e91 := remaining .day 15
theorem rule_ff80818188d322d501898c6d8d2e6e91 (used : Nat) :
    (∃ r : Int, left_ff80818188d322d501898c6d8d2e6e91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188d322d501898c6d8d2e6e91 .day 14, left_ff80818188d322d501898c6d8d2e6e91 .day 15, left_ff80818188d322d501898c6d8d2e6e91 .day 16, left_ff80818188d322d501898c6d8d2e6e91 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文
第十六条　业务主管部门移送线索时，应当出具线索移送函，并附有载明涉嫌行政违法行为发生或者发现时间、地点、基本事实的说明和相关证据材料。
综合行政执法部门收到业务主管部门移送的涉嫌行政违法问题线索，应当依法开展核查，并将是否立案意见和案件处理结果在决定作出后五个工作日内反馈业务主管部门。情况紧急或者不及时核查将造成严重后果的，应当即时进行核查。
业务主管部门依法获取的证据材料，综合行政执法部门经查证属实，符合证据效力要求的，可以作为行政执法证据使用。
综合行政执法部门查处案件的证据材料涉及技术鉴定等专业意见，属于相关业务主管部门职责范围事项的，可以向相关业务主管部门提出协助请求，相关业务主管部门应当自收到请求函之日起十五日内出具专业意见并附相关依据；不能按时提供的，应当书面说明理由并明确答复期限。
期限余量 · 「自收到请求函之日起十五日内」
-/
def left_ff8081818c24e05b018c90a16f742f43 := remaining .day 15
theorem rule_ff8081818c24e05b018c90a16f742f43 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c90a16f742f43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24e05b018c90a16f742f43 .day 14, left_ff8081818c24e05b018c90a16f742f43 .day 15, left_ff8081818c24e05b018c90a16f742f43 .day 16, left_ff8081818c24e05b018c90a16f742f43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文
第二十四条　任何部门和单位不得擅自撤销已经批准设立的自然保护区。
已经设立的自然保护区因受到严重破坏或者自然衰退并且无法恢复，不再符合设立条件或者失去保护价值的，省人民政府环境保护主管部门或者提出申请设立自然保护区的机关，应当提出撤销该自然保护区的建议。撤销的程序按照本条例规定的批准设立程序进行。
对破坏特别严重、失去保护价值的自然保护区，除按前款规定的程序予以撤销外，还应当追究相关责任人员的法律责任。
省级自然保护区设立为国家级自然保护区或者市县级自然保护区设立为省级自然保护区、国家级自然保护区的，原批准设立机关应当自收到批准设立文件之日起三十个工作日内撤销原批准设立的相关自然保护区。
期限余量 · 「自收到批准设立文件之日起三十个工作日内」
-/
def left_ff80818181951d9b0181a2f4b4e118ea := remaining .workday 30
theorem rule_ff80818181951d9b0181a2f4b4e118ea (used : Nat) :
    (∃ r : Int, left_ff80818181951d9b0181a2f4b4e118ea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80818181951d9b0181a2f4b4e118ea .workday 29, left_ff80818181951d9b0181a2f4b4e118ea .workday 30, left_ff80818181951d9b0181a2f4b4e118ea .workday 31, left_ff80818181951d9b0181a2f4b4e118ea .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文
第四十七条　违反本条例，船舶在沿海港口水域内使用焚烧炉的，由海事管理机构责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081819ff54a6401a066a66d8b748a := inBand 500000 3000000
theorem rule_ff8081819ff54a6401a066a66d8b748a (fen : Nat) :
    fine_ff8081819ff54a6401a066a66d8b748a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a066a66d8b748a 499999, fine_ff8081819ff54a6401a066a66d8b748a 500000, fine_ff8081819ff54a6401a066a66d8b748a 3000000, fine_ff8081819ff54a6401a066a66d8b748a 3000001) =
    (false, true, true, false) := by decide

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文
第三十六条　节能服务机构从事节能咨询、设计、评估、检测、审计等活动提供虚假信息的，由县级以上人民政府节能主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016eba49c0f5648f := inBand 5000000 10000000
theorem rule_ff8080816eb1afb8016eba49c0f5648f (fen : Nat) :
    fine_ff8080816eb1afb8016eba49c0f5648f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eba49c0f5648f 4999999, fine_ff8080816eb1afb8016eba49c0f5648f 5000000, fine_ff8080816eb1afb8016eba49c0f5648f 10000000, fine_ff8080816eb1afb8016eba49c0f5648f 10000001) =
    (false, true, true, false) := by decide

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文
第二十七条　计量监督检查的结果应予公布，对生产质量不合格的计量器具的单位和个人，责令其限期整改。整改后的首批产品必须经计量行政部门抽样检定合格后方可销售。
对执法监督的检定结果不服的，应当在收到检定结果通知之日起十五日内申请复检。
期限余量 · 「十五日内」
-/
def left_ff8081818def4e1c018e613fe46e5731 := remaining .day 15
theorem rule_ff8081818def4e1c018e613fe46e5731 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e613fe46e5731 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818def4e1c018e613fe46e5731 .day 14, left_ff8081818def4e1c018e613fe46e5731 .day 15, left_ff8081818def4e1c018e613fe46e5731 .day 16, left_ff8081818def4e1c018e613fe46e5731 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第十九条　邮政企业应当建立和完善邮政普遍服务质量自查机制，并定期将自查结果报送邮政管理部门。邮政管理部门应当组织对邮政普遍服务质量进行评价，并将质量评价情况向社会公布。
邮政企业应当公布服务、监督电话，提供查询服务，接受用户对邮政服务质量的监督。
对用户的投诉，邮政企业应当自接到投诉之日起20个工作日内将处理结果答复用户。用户对处理结果不满意或者邮政企业在规定期限内不答复的，可以向邮政管理部门申诉；邮政管理部门应当自接到申诉之日起20个工作日内将处理结果答复用户。
期限余量 · 「自接到投诉之日起20个工作日内」
-/
def left_4028abcc61277793016128592ed01890 := remaining .workday 20
theorem rule_4028abcc61277793016128592ed01890 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128592ed01890 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016128592ed01890 .workday 19, left_4028abcc61277793016128592ed01890 .workday 20, left_4028abcc61277793016128592ed01890 .workday 21, left_4028abcc61277793016128592ed01890 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文
第二十八条　违反本规定第二十条规定的，由公安机关责令改正，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081817e00906b017e1010497d3b40 := inBand 50000 200000
theorem rule_ff8081817e00906b017e1010497d3b40 (fen : Nat) :
    fine_ff8081817e00906b017e1010497d3b40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817e00906b017e1010497d3b40 49999, fine_ff8081817e00906b017e1010497d3b40 50000, fine_ff8081817e00906b017e1010497d3b40 200000, fine_ff8081817e00906b017e1010497d3b40 200001) =
    (false, true, true, false) := by decide

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文
第二十六条　院前医疗急救机构、院内医疗急救机构违反本规定，有下列情形之一的，由市、县、自治县人民政府卫生健康主管部门或者有关部门责令改正，可以并处五千元以上二万元以下罚款；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分；造成他人损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）不服从指挥调度机构的指挥调度，或者接受指挥调度后未在规定时间内出车；
（二）未按照规定与急救呼叫人员取得联系并指导急救；
（三）未按照规定转运患者；
（四）拒绝、推诿、拖延接收患者；
（五）留滞救护车以及车载设备、设施；
（六）停止或者暂停院前医疗急救服务前未按照规定报告；
（七）调用院前医疗急救救护车未按照规定履行相关程序；
（八）未按照规定配备急救人员，或者配备的急救人员不符合条件。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80818199e72d6e019a30788e9028e8 := inBand 500000 2000000
theorem rule_ff80818199e72d6e019a30788e9028e8 (fen : Nat) :
    fine_ff80818199e72d6e019a30788e9028e8 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818199e72d6e019a30788e9028e8 499999, fine_ff80818199e72d6e019a30788e9028e8 500000, fine_ff80818199e72d6e019a30788e9028e8 2000000, fine_ff80818199e72d6e019a30788e9028e8 2000001) =
    (false, true, true, false) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第二十九条　用人单位应当自双方首席代表签字之日起10日内，将集体合同文本和相关附件各一式三份报送所在地县级以上人民政府劳动行政部门进行合法性审查。
劳动行政部门应当对报送的集体合同文本和相关附件办理登记手续并予以备案。
期限余量 · 「自双方首席代表签字之日起10日内」
-/
def left_4028abcc6127779301612802055a4393 := remaining .day 10
theorem rule_4028abcc6127779301612802055a4393 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802055a4393 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612802055a4393 .day 9, left_4028abcc6127779301612802055a4393 .day 10, left_4028abcc6127779301612802055a4393 .day 11, left_4028abcc6127779301612802055a4393 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第三十九条　违反本条例第十八条规定，损毁、涂改或者擅自移动饮用水水源保护区及准保护区地理界标、宣传牌、警示标志的，由县级以上人民政府环境保护主管部门责令改正，处一千元以上五千元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8080816eb1afb8016eba87a760680e := inBand 100000 500000
theorem rule_ff8080816eb1afb8016eba87a760680e (fen : Nat) :
    fine_ff8080816eb1afb8016eba87a760680e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016eba87a760680e 99999, fine_ff8080816eb1afb8016eba87a760680e 100000, fine_ff8080816eb1afb8016eba87a760680e 500000, fine_ff8080816eb1afb8016eba87a760680e 500001) =
    (false, true, true, false) := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文
第二十条　国际船舶具有下列情形之一的，国际船舶登记机构应当注销其国际船舶国籍登记：
（一）申请人提交虚假国际船舶登记申请材料的；
（二）不再符合本条例规定的国际船舶登记资格要求的；
（三）船舶检验证书失效三个月以上的；
（四）临时船舶国籍登记有效期届满，未提交上一船籍港船舶登记机关出具的船舶注销登记证明书的；
（五）光船租赁合同期满或者光船租赁关系终止之日起十五日内未办理注销登记的；
（六）国际船舶质量评价连续三年达不到规定标准的；
（七）其他不再符合船舶登记要求的。
期限余量 · 「十五日内」
-/
def left_ff8081817a388fca017a6114a69c2c7c := remaining .day 15
theorem rule_ff8081817a388fca017a6114a69c2c7c (used : Nat) :
    (∃ r : Int, left_ff8081817a388fca017a6114a69c2c7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817a388fca017a6114a69c2c7c .day 14, left_ff8081817a388fca017a6114a69c2c7c .day 15, left_ff8081817a388fca017a6114a69c2c7c .day 16, left_ff8081817a388fca017a6114a69c2c7c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
