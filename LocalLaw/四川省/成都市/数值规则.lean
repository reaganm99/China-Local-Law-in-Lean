import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文
第二十七条　违反本实施办法的规定，有下列行为之一的，由水行政主管部门责令其停止违法行为，限期整改，没收违法所得；情节严重的，处以一万元以上五万元以下罚款：
（一）未经批准进行围垦河道以及开采地下资源等活动的；
（二）在河道内种植阻碍行洪的高杆农作物和树木（堤防防护林除外）的；
（三）未经批准在河道滩地从事存放物料等活动的；
（四）在堤防、护堤地擅自进行砍伐林木、放牧、开渠、打井、挖窖、存放物料等活动的；
（五）未经批准或者不按照水行政主管部门的规定在河道管理范围内，进行采石、取土、淘金、爆破、钻探、挖筑鱼塘等活动的；
（六）未经批准或者不按照水行政主管部门的规定，在河道保护范围内进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全活动的；
（七）损毁堤防、护岸、闸坝、水工程建（构）筑物和防汛设施、水文监测设施、河岸地质监测设施以及通讯照明等设施的。
违反本实施办法的规定，在河道管理范围内弃置混凝土、砖石、矿渣、石渣、煤灰、泥土、垃圾等固体废弃物的，按照固体废弃物管理有关法律法规规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817dc68bb1017dda95f8511e2f := inBand 1000000 5000000
theorem rule_ff8081817dc68bb1017dda95f8511e2f (fen : Nat) :
    fine_ff8081817dc68bb1017dda95f8511e2f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817dc68bb1017dda95f8511e2f 999999, fine_ff8081817dc68bb1017dda95f8511e2f 1000000, fine_ff8081817dc68bb1017dda95f8511e2f 5000000, fine_ff8081817dc68bb1017dda95f8511e2f 5000001) =
    (false, true, true, false) := by decide

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文
第二十九条　违反本实施办法规定，有下列行为之一的，给予行政处罚：
（一）偷捕、抢夺他人养殖的水产品或者破坏他人养殖水体、养殖设施、标志的，责令改正，并处以一千元以上二万元以下罚款；
（二）无证生产水产种苗的，没收实物和违法所得，并处以五千元以上五万元以下罚款；有水产种苗生产许可证但违规生产的，责令改正，并处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a13e5c7c6c381b := inBand 100000 1000000
theorem rule_ff808181a0bc9b0a01a13e5c7c6c381b (fen : Nat) :
    fine_ff808181a0bc9b0a01a13e5c7c6c381b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13e5c7c6c381b 99999, fine_ff808181a0bc9b0a01a13e5c7c6c381b 100000, fine_ff808181a0bc9b0a01a13e5c7c6c381b 1000000, fine_ff808181a0bc9b0a01a13e5c7c6c381b 1000001) =
    (false, true, true, false) := by decide

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文
第十八条　伪造、转让、租借、涂改《无偿献血证》的，由市或者区（市）县卫生行政管理部门处二百元以上一千元以下罚款;其中以牟取经济利益为目的的，没收违法所得和非法财物，可并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161288700963e7e := inBand 100000 500000
theorem rule_4028abcc612777930161288700963e7e (fen : Nat) :
    fine_4028abcc612777930161288700963e7e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161288700963e7e 99999, fine_4028abcc612777930161288700963e7e 100000, fine_4028abcc612777930161288700963e7e 500000, fine_4028abcc612777930161288700963e7e 500001) =
    (false, true, true, false) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文
第三十四条　违反本条例第十六条规定，擅自驾驶船舶入湖的，由管委会责令停止违法行为，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a042142b770a84 := inBand 200000 1000000
theorem rule_ff8081819ff54a6401a042142b770a84 (fen : Nat) :
    fine_ff8081819ff54a6401a042142b770a84 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a042142b770a84 199999, fine_ff8081819ff54a6401a042142b770a84 200000, fine_ff8081819ff54a6401a042142b770a84 1000000, fine_ff8081819ff54a6401a042142b770a84 1000001) =
    (false, true, true, false) := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第十五条　当事人请求市市场监管部门处理专利侵权纠纷，应当提交请求书以及相关证据和证明材料，并按被请求人的数量提供副本。
市市场监管部门应当自收到请求书和有关证据之日起五日内，作出是否受理的决定，并书面通知请求人。
市市场监管部门应当自决定受理专利侵权纠纷之日起五日内，将请求书副本和答辩通知书送达被请求人。
被请求人应当自收到请求书副本后的十五日内提交答辩书和有关证据。被请求人未提交答辩书和有关证据的，不影响专利侵权案件的处理。
期限余量 · 「自决定受理专利侵权纠纷之日起五日内」
-/
def left_ff80818191d60d410191df0cfda023a6 := remaining .day 5
theorem rule_ff80818191d60d410191df0cfda023a6 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d410191df0cfda023a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818191d60d410191df0cfda023a6 .day 4, left_ff80818191d60d410191df0cfda023a6 .day 5, left_ff80818191d60d410191df0cfda023a6 .day 6, left_ff80818191d60d410191df0cfda023a6 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文
第三十三条　生产者、销售者以不正当手段推销、采购本条例规定不得生产、销售的产品的，没收全部违法所得和该批产品，对直接责任者可处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc6127779301612885d16e3d8f := inBand 100000 1000000
theorem rule_4028abcc6127779301612885d16e3d8f (fen : Nat) :
    fine_4028abcc6127779301612885d16e3d8f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612885d16e3d8f 99999, fine_4028abcc6127779301612885d16e3d8f 100000, fine_4028abcc6127779301612885d16e3d8f 1000000, fine_4028abcc6127779301612885d16e3d8f 1000001) =
    (false, true, true, false) := by decide

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文
第十五条　执法检查组应当在执法检查结束后十五日内提出执法检查报告，由主任会议决定提请市人大常委会审议。
执法检查报告应当包含下列内容：
（一）执法检查的基本情况；
（二）相关法律、法规实施情况的总体评价；
（三）相关法律、法规实施中的主要问题和原因分析；
（四）改进行政执法或者司法工作的建议；
（五）相关法律、法规的修改完善建议；
（六）执法检查组认为应当向市人大常委会报告的其他内容。
期限余量 · 「十五日内」
-/
def left_4028abcc6127779301612822b8de64b2 := remaining .day 15
theorem rule_4028abcc6127779301612822b8de64b2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612822b8de64b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612822b8de64b2 .day 14, left_4028abcc6127779301612822b8de64b2 .day 15, left_4028abcc6127779301612822b8de64b2 .day 16, left_4028abcc6127779301612822b8de64b2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第十八条　住房租赁企业、住房租赁经纪机构及其分支机构应当按照国家有关规定，通过住房租赁管理服务平台向登记所在地的县（市、区）人民政府住建主管部门报送开业信息。报送开业信息应当包含以下内容：
（一）市场主体登记信息；
（二）自有资金信息；
（三）从业人员信息及管理人员信息；
（四）固定经营服务场所信息；
（五）内部管理制度信息；
（六）住房租赁企业开展住房租赁资金监管的，提供住房租赁资金监管账户信息；
（七）法律、法规规定报送的其他信息。
开业信息发生变更的，应当自变更之日起三十日内，向原报送开业信息的住建主管部门申请变更开业信息。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081819e48b493019ed9d137ae2a0e := remaining .day 30
theorem rule_ff8081819e48b493019ed9d137ae2a0e (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019ed9d137ae2a0e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b493019ed9d137ae2a0e .day 29, left_ff8081819e48b493019ed9d137ae2a0e .day 30, left_ff8081819e48b493019ed9d137ae2a0e .day 31, left_ff8081819e48b493019ed9d137ae2a0e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文
第三十三条　违反本条例第二十八条规定，实施相应禁止行为的，责令改正、赔偿损失；情节严重的，对违法行为人处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081818364d9f601837c94925031e5 := inBand 20000 100000
theorem rule_ff8081818364d9f601837c94925031e5 (fen : Nat) :
    fine_ff8081818364d9f601837c94925031e5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081818364d9f601837c94925031e5 19999, fine_ff8081818364d9f601837c94925031e5 20000, fine_ff8081818364d9f601837c94925031e5 100000, fine_ff8081818364d9f601837c94925031e5 100001) =
    (false, true, true, false) := by decide

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文
第二十一条　违反本条例第十条第二款规定的，由烟草专卖部门责令改正，处三万元以上十万元以下罚款。
违反本条例第十三条第一款规定，向未成年人销售烟草制品的，按照《中华人民共和国未成年人保护法》予以处理。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181844232f701855cf5b2ce3a31 := inBand 3000000 10000000
theorem rule_ff808181844232f701855cf5b2ce3a31 (fen : Nat) :
    fine_ff808181844232f701855cf5b2ce3a31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181844232f701855cf5b2ce3a31 2999999, fine_ff808181844232f701855cf5b2ce3a31 3000000, fine_ff808181844232f701855cf5b2ce3a31 10000000, fine_ff808181844232f701855cf5b2ce3a31 10000001) =
    (false, true, true, false) := by decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文
第十九条　违反本规定第七条、第十一条规定的，由公安机关责令限期改正。逾期不改正的，对公共场所治安责任人处警告或一百元以上五百元以下罚款，对公共场所处二百元以上一千元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc612777930161288035ee3a07 := inBand 10000 50000
theorem rule_4028abcc612777930161288035ee3a07 (fen : Nat) :
    fine_4028abcc612777930161288035ee3a07 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161288035ee3a07 9999, fine_4028abcc612777930161288035ee3a07 10000, fine_4028abcc612777930161288035ee3a07 50000, fine_4028abcc612777930161288035ee3a07 50001) =
    (false, true, true, false) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第四十条　在公园内有下列行为之一者，责令其改正、采取相应补救措施，可并处以50元以上200元以下罚款;造成损失的，应当予以赔偿:
(一)擅自攀爬、移动、刻划、涂改或其他损坏围栏、亭、廊、雕塑、标牌等公园设施的行为;
(二)攀折花草树木，采摘花卉、果实，损害树木、草坪等植被;
(三)擅自采石取土;
(四)擅自捕捉动物或捕捞水生动植物;
(五)恐吓、伤害动物或在非投喂区投喂动物。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_4028abcc612777930161282061c861fa := inBand 5000 20000
theorem rule_4028abcc612777930161282061c861fa (fen : Nat) :
    fine_4028abcc612777930161282061c861fa fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc612777930161282061c861fa 4999, fine_4028abcc612777930161282061c861fa 5000, fine_4028abcc612777930161282061c861fa 20000, fine_4028abcc612777930161282061c861fa 20001) =
    (false, true, true, false) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文
第三十条　违反本条例规定，在兴隆湖区域内燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54ab801a1393140b91bbd := inBand 10000 50000
theorem rule_ff8081819ff54ab801a1393140b91bbd (fen : Nat) :
    fine_ff8081819ff54ab801a1393140b91bbd fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a1393140b91bbd 9999, fine_ff8081819ff54ab801a1393140b91bbd 10000, fine_ff8081819ff54ab801a1393140b91bbd 50000, fine_ff8081819ff54ab801a1393140b91bbd 50001) =
    (false, true, true, false) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第十七条　养犬人应当自取得免疫犬只或者犬只免疫完成之日起十日内通过养犬管理信息系统或者现场办理等方式向市和县（市、区）人民政府公安机关申请养犬登记，获取养犬登记证明。
镇人民政府、街道办事处应当在组织实施犬只狂犬病强制免疫工作时，协助开展养犬登记。
期限余量 · 「自取得免疫犬只或者犬只免疫完成之日起十日内」
-/
def left_ff8081819e48b493019ed9cb6e4c29bd := remaining .day 10
theorem rule_ff8081819e48b493019ed9cb6e4c29bd (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019ed9cb6e4c29bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819e48b493019ed9cb6e4c29bd .day 9, left_ff8081819e48b493019ed9cb6e4c29bd .day 10, left_ff8081819e48b493019ed9cb6e4c29bd .day 11, left_ff8081819e48b493019ed9cb6e4c29bd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文
第六十二条　违反本条例规定，擅自改变政府资助建设的养老服务设施使用性质的，由区（市）县民政部门责令改正，收回补助、补贴和有关费用，并处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff808181844232f701855ce3835639a5 := inBand 10000000 30000000
theorem rule_ff808181844232f701855ce3835639a5 (fen : Nat) :
    fine_ff808181844232f701855ce3835639a5 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff808181844232f701855ce3835639a5 9999999, fine_ff808181844232f701855ce3835639a5 10000000, fine_ff808181844232f701855ce3835639a5 30000000, fine_ff808181844232f701855ce3835639a5 30000001) =
    (false, true, true, false) := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文
第四十五条　违反本条例第十五条第四款规定，擅自设置、移动、涂改、损毁历史建筑、历史文化街区保护标志的，分别由市、区（市）县房产、规划主管部门责令限期改正或者恢复原状；逾期不改正或者不恢复原状的，对单位处一万元以上三万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf2ab9cd40ae := inBand 1000000 3000000
theorem rule_ff8080816eb1afb8016ebf2ab9cd40ae (fen : Nat) :
    fine_ff8080816eb1afb8016ebf2ab9cd40ae fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf2ab9cd40ae 999999, fine_ff8080816eb1afb8016ebf2ab9cd40ae 1000000, fine_ff8080816eb1afb8016ebf2ab9cd40ae 3000000, fine_ff8080816eb1afb8016ebf2ab9cd40ae 3000001) =
    (false, true, true, false) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第十九条　市级历史文化名镇、名村所在地的区（市）县人民政府应当组织编制历史文化名镇、名村保护规划，经市规划和自然资源主管部门会同有关部门审查，报市人民政府批准。保护规划报市规划和自然资源主管部门审查前，应当征求专家和公众意见。保护规划应当自历史文化名镇、名村批准公布之日起一年内编制完成。
市级传统村落所在地的区（市）县住建主管部门应当会同规划和自然资源主管部门、文物主管部门自保护名录公布之日起一年内组织编制保护规划，经市住建主管部门会同有关部门进行技术审查，报区（市）县人民政府批准。保护规划报市住建主管部门技术审查前，应当征求专家和公众意见，并依法经村民会议或者村民代表会议讨论同意。
市级历史文化名镇、名村和传统村落保护规划自批准之日起三十日内向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff808181842c261c01855ce854fe796a := remaining .day 30
theorem rule_ff808181842c261c01855ce854fe796a (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01855ce854fe796a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181842c261c01855ce854fe796a .day 29, left_ff808181842c261c01855ce854fe796a .day 30, left_ff808181842c261c01855ce854fe796a .day 31, left_ff808181842c261c01855ce854fe796a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第二十一条　古树名木疑似死亡的，日常养护责任人应当及时报告古树名木主管部门。古树名木主管部门应当自接到报告之日起十个工作日内组织专业技术人员进行核实、鉴定，查明原因和责任，确系死亡的，按照古树名木等级报相应古树名木主管部门注销档案。
死亡的古树名木仍具有重要价值或者重要纪念意义的，由区（市）县人民政府采取措施消除安全隐患后予以妥善保留。
期限余量 · 「自接到报告之日起十个工作日内」
-/
def left_ff80808177e75f880178fd9851065064 := remaining .workday 10
theorem rule_ff80808177e75f880178fd9851065064 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fd9851065064 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808177e75f880178fd9851065064 .workday 9, left_ff80808177e75f880178fd9851065064 .workday 10, left_ff80808177e75f880178fd9851065064 .workday 11, left_ff80808177e75f880178fd9851065064 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第三十二条　违反本条例规定，拒不履行园林绿地管理养护责任的，由城市管理综合行政执法部门责令限期改正；逾期不改正的，处以一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def fine_2c90e5b96c128b4c016e01c92c035362 := inBand 100000 200000
theorem rule_2c90e5b96c128b4c016e01c92c035362 (fen : Nat) :
    fine_2c90e5b96c128b4c016e01c92c035362 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_2c90e5b96c128b4c016e01c92c035362 99999, fine_2c90e5b96c128b4c016e01c92c035362 100000, fine_2c90e5b96c128b4c016e01c92c035362 200000, fine_2c90e5b96c128b4c016e01c92c035362 200001) =
    (false, true, true, false) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第三十五条　违反本条例第二十一条规定，损坏地名标志的，由公安机关责令其限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080817321d5560173513cb7911e4c := inBand 100000 500000
theorem rule_ff8080817321d5560173513cb7911e4c (fen : Nat) :
    fine_ff8080817321d5560173513cb7911e4c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080817321d5560173513cb7911e4c 99999, fine_ff8080817321d5560173513cb7911e4c 100000, fine_ff8080817321d5560173513cb7911e4c 500000, fine_ff8080817321d5560173513cb7911e4c 500001) =
    (false, true, true, false) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第五十九条　市人民政府规章（以下简称规章），是指市人民政府以政府令方式公布，在本市行政区域内实施，具有普遍约束力的规范性文件。
规章应当在公布后的三十日内报常务委员会备案。报送备案的文件应当包括下列内容：
（一）备案报告；
（二）规章文本及其说明；
（三）条文依据对照表。
常务委员会法制工作机构收到报送备案的规章后，对符合前款规定的，应当及时进行登记；对不符合前款规定的，应当暂缓登记并通知报备机关于十日内补充报送或者重新报送。
期限余量 · 「三十日内」
-/
def left_ff8081818f19d612018f290f35d62953 := remaining .day 30
theorem rule_ff8081818f19d612018f290f35d62953 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f290f35d62953 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d612018f290f35d62953 .day 29, left_ff8081818f19d612018f290f35d62953 .day 30, left_ff8081818f19d612018f290f35d62953 .day 31, left_ff8081818f19d612018f290f35d62953 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第五十五条　建设工程竣工后，建设单位或者个人应当向城乡规划主管部门提交竣工实测图、竣工测绘面积报告和建设工程档案认可文件等资料，申请规划核实。
城乡规划主管部门受理申请后，应当对建设工程是否符合规划条件、建设工程规划许可证及其附图、附件的内容进行核实。经核实，符合要求的，应当自受理申请之日起二十日内核发建设工程规划核实意见书。未经核实或者经核实不符合规划要求的，不予核发建设工程规划核实意见书。
建设单位或者个人在申请办理规划核实手续时，应当将建设工程的规划实施情况予以公示。公示时间不得少于七日。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8080816eb1afb8016ebf38976e4446 := remaining .day 20
theorem rule_ff8080816eb1afb8016ebf38976e4446 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf38976e4446 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebf38976e4446 .day 19, left_ff8080816eb1afb8016ebf38976e4446 .day 20, left_ff8080816eb1afb8016ebf38976e4446 .day 21, left_ff8080816eb1afb8016ebf38976e4446 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第四十七条　城市公共交通主管部门、运营企业应当分别建立投诉举报制度，公开监督电话、信箱或者其他联系方式，接受乘客投诉和社会监督。
投诉人应当如实反映情况，按要求提供有关材料和信息，并配合协助调查。
城市公共交通主管部门、运营企业应当自受理投诉之日起五个工作日内作出处理并答复投诉人。投诉人对运营企业的答复有异议的，可以向城市公共交通主管部门申诉。
期限余量 · 「自受理投诉之日起五个工作日内」
-/
def left_ff8081817dc68c03017ddabbe7761ef1 := remaining .workday 5
theorem rule_ff8081817dc68c03017ddabbe7761ef1 (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017ddabbe7761ef1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817dc68c03017ddabbe7761ef1 .workday 4, left_ff8081817dc68c03017ddabbe7761ef1 .workday 5, left_ff8081817dc68c03017ddabbe7761ef1 .workday 6, left_ff8081817dc68c03017ddabbe7761ef1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文
第二十八条　违反本条例第二十三条第二款规定，景观照明设施的图案、文字、灯光显示不全、灯具损坏未及时修复、更换的，由城市管理综合行政执法部门责令限期改正；逾期不改正的，由城市管理综合行政执法部门处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818a1cb709018a267315332e5d := inBand 50000 200000
theorem rule_ff8081818a1cb709018a267315332e5d (fen : Nat) :
    fine_ff8081818a1cb709018a267315332e5d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818a1cb709018a267315332e5d 49999, fine_ff8081818a1cb709018a267315332e5d 50000, fine_ff8081818a1cb709018a267315332e5d 200000, fine_ff8081818a1cb709018a267315332e5d 200001) =
    (false, true, true, false) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第三十八条　城市管理综合行政执法需要实施鉴定、检验、检测的，城市管理综合行政执法部门可以开展鉴定、检验、检测，或者按照有关规定委托第三方实施。
需要其他部门就专业问题作出解释或者提供专业意见的，有关部门应当自收到协助函件之日起五日内出具书面意见；案情复杂需要延期的，应当以书面形式说明理由并明确答复期限。有关部门提供专业意见依法需要检验、检测、检疫或者鉴定的，所需时间不计算在期限内。
期限余量 · 「自收到协助函件之日起五日内」
-/
def left_4028abcc612777930161282f024c726f := remaining .day 5
theorem rule_4028abcc612777930161282f024c726f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f024c726f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161282f024c726f .day 4, left_4028abcc612777930161282f024c726f .day 5, left_4028abcc612777930161282f024c726f .day 6, left_4028abcc612777930161282f024c726f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第四十六条　城市轨道交通运营单位应当完善投诉受理制度，设立公开投诉电话，接受乘客投诉，并在接到投诉之日起十个工作日内作出答复。投诉人对答复有异议的，可以向交通运输主管部门投诉。交通运输主管部门应当自受理乘客投诉之日起十个工作日内将调查情况、处理结果告知投诉人。
任何单位和个人发现有扰乱城市轨道交通管理秩序或者影响运营安全情形的，应当及时报警或者向城市轨道交通运营单位举报，公安机关或者城市轨道交通运营单位应当及时处理。
期限余量 · 「自受理乘客投诉之日起十个工作日内」
-/
def left_ff8081818c24e05b018ca3f8f1456a9c := remaining .workday 10
theorem rule_ff8081818c24e05b018ca3f8f1456a9c (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca3f8f1456a9c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24e05b018ca3f8f1456a9c .workday 9, left_ff8081818c24e05b018ca3f8f1456a9c .workday 10, left_ff8081818c24e05b018ca3f8f1456a9c .workday 11, left_ff8081818c24e05b018ca3f8f1456a9c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文
第四十四条　违反本条例第二十八条第二款规定，住宅小区内部共用排水设施运行维护单位未履行养护和维护责任，确保设施安全运行的，由排水主管部门责令限期改正，逾期不改正或者造成严重后果的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a139ef24782530 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a139ef24782530 (fen : Nat) :
    fine_ff8081819ff54ab801a139ef24782530 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a139ef24782530 999999, fine_ff8081819ff54ab801a139ef24782530 1000000, fine_ff8081819ff54ab801a139ef24782530 5000000, fine_ff8081819ff54ab801a139ef24782530 5000001) =
    (false, true, true, false) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第五十九条　违反本条例第三十条第二款规定的，由生态环境主管部门责令改正，处以五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff808181a1440bbc01a1570e56264333 := inBand 5000000 20000000
theorem rule_ff808181a1440bbc01a1570e56264333 (fen : Nat) :
    fine_ff808181a1440bbc01a1570e56264333 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1570e56264333 4999999, fine_ff808181a1440bbc01a1570e56264333 5000000, fine_ff808181a1440bbc01a1570e56264333 20000000, fine_ff808181a1440bbc01a1570e56264333 20000001) =
    (false, true, true, false) := by decide

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文
第二十五条　违反本条例第十六条第一款规定的，由文物主管部门责令改正，造成严重后果的，处十万元以上五十万元以下罚款；情节严重的，依法由原发证机关吊销许可证件。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181857bc62f01859b3a4ecc3f3c := inBand 10000000 50000000
theorem rule_ff808181857bc62f01859b3a4ecc3f3c (fen : Nat) :
    fine_ff808181857bc62f01859b3a4ecc3f3c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181857bc62f01859b3a4ecc3f3c 9999999, fine_ff808181857bc62f01859b3a4ecc3f3c 10000000, fine_ff808181857bc62f01859b3a4ecc3f3c 50000000, fine_ff808181857bc62f01859b3a4ecc3f3c 50000001) =
    (false, true, true, false) := by decide

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文
第三十七条　违反本条例第十七条第二款规定的，由人社行政管理部门责令改正。情节严重的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc6127779301612821d39d63a8 := inBand 500000 2000000
theorem rule_4028abcc6127779301612821d39d63a8 (fen : Nat) :
    fine_4028abcc6127779301612821d39d63a8 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612821d39d63a8 499999, fine_4028abcc6127779301612821d39d63a8 500000, fine_4028abcc6127779301612821d39d63a8 2000000, fine_4028abcc6127779301612821d39d63a8 2000001) =
    (false, true, true, false) := by decide

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文
第九条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向主管机关的同级人民政府申请复议。
人民政府应当在接到申请复议书之日起三日内作出书面决定。逾期不作出书面决定的，视为撤销主管机关的决定，许可集会、游行、示威。申请复议人应当在法定期限内到人民政府领取复议决定，逾期不到复议机关接收或者拒不签收复议决定通知书的，视为撤回申请。
经人民政府复议许可的集会、游行、示威，其负责人应持复议决定通知书到主管机关办理有关手续。
人民政府的复议决定为终局决定。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc61277793016128838f063bfd := remaining .day 3
theorem rule_4028abcc61277793016128838f063bfd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128838f063bfd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016128838f063bfd .day 2, left_4028abcc61277793016128838f063bfd .day 3, left_4028abcc61277793016128838f063bfd .day 4, left_4028abcc61277793016128838f063bfd .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十条　申请人拟从事网约车经营的，应当向区（市）县交通运输主管部门提出申请，并提供符合本条例第十九条要求的材料。
区（市）县交通运输主管部门应当自受理申请之日起十五个工作日内作出许可或者不予许可的决定。
期限余量 · 「自受理申请之日起十五个工作日内」
-/
def left_ff8081818364d90301837ca7697e376b := remaining .workday 15
theorem rule_ff8081818364d90301837ca7697e376b (used : Nat) :
    (∃ r : Int, left_ff8081818364d90301837ca7697e376b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818364d90301837ca7697e376b .workday 14, left_ff8081818364d90301837ca7697e376b .workday 15, left_ff8081818364d90301837ca7697e376b .workday 16, left_ff8081818364d90301837ca7697e376b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文
第五十六条　违反本条例第十九条第二款未进行就业登记的，由人力资源社会保障行政部门给予警告，责令限期改正，逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612822c18264bc := inBand 200000 1000000
theorem rule_4028abcc6127779301612822c18264bc (fen : Nat) :
    fine_4028abcc6127779301612822c18264bc fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612822c18264bc 199999, fine_4028abcc6127779301612822c18264bc 200000, fine_4028abcc6127779301612822c18264bc 1000000, fine_4028abcc6127779301612822c18264bc 1000001) =
    (false, true, true, false) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第六十九条　违反本条例第四十六条第二款规定的，责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf217c693efe := inBand 20000 100000
theorem rule_ff8080816eb1afb8016ebf217c693efe (fen : Nat) :
    fine_ff8080816eb1afb8016ebf217c693efe fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf217c693efe 19999, fine_ff8080816eb1afb8016ebf217c693efe 20000, fine_ff8080816eb1afb8016ebf217c693efe 100000, fine_ff8080816eb1afb8016ebf217c693efe 100001) =
    (false, true, true, false) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第五十九条　违反本条例第四十三条规定，排水户未取得污水排入排水管网许可证排放污水的，由市政工程设施主管部门责令停止违法行为，限期采取治理措施，补办污水排入排水管网许可证，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808081713927d10171b55e518d14c6 := inBand 10000000 50000000
theorem rule_ff808081713927d10171b55e518d14c6 (fen : Nat) :
    fine_ff808081713927d10171b55e518d14c6 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808081713927d10171b55e518d14c6 9999999, fine_ff808081713927d10171b55e518d14c6 10000000, fine_ff808081713927d10171b55e518d14c6 50000000, fine_ff808081713927d10171b55e518d14c6 50000001) =
    (false, true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第二十条　城市管理行政主管部门应当自收到备案申请之日起五日内进行核实。符合本条例第十九条第二款规定条件的，予以备案，并纳人建筑垃圾运输企业名录；不符合规定的，不予备案，并向申请人书面告知原因。
市城市管理行政主管部门应当根据备案情况建立全市统一的建筑垃圾运输企业名录，向社会公布并提供免费查询服务。
期限余量 · 「自收到备案申请之日起五日内」
-/
def left_ff8081819ff54ab801a042142a6e4fe7 := remaining .day 5
theorem rule_ff8081819ff54ab801a042142a6e4fe7 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a042142a6e4fe7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819ff54ab801a042142a6e4fe7 .day 4, left_ff8081819ff54ab801a042142a6e4fe7 .day 5, left_ff8081819ff54ab801a042142a6e4fe7 .day 6, left_ff8081819ff54ab801a042142a6e4fe7 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文
第四十三条　违反本条例第九条、第十一条第二款或者第十四条第二款规定的，责令限期改正，并处一万元以上三万元以下的罚款。
违反本条例第十七条第二款、第二十一条、第二十五条、第二十九条第二款或者第三十八条规定的，责令限期改正；逾期不改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80808174861d1101748f8fdcd60794 := inBand 1000000 3000000
theorem rule_ff80808174861d1101748f8fdcd60794 (fen : Nat) :
    fine_ff80808174861d1101748f8fdcd60794 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808174861d1101748f8fdcd60794 999999, fine_ff80808174861d1101748f8fdcd60794 1000000, fine_ff80808174861d1101748f8fdcd60794 3000000, fine_ff80808174861d1101748f8fdcd60794 3000001) =
    (false, true, true, false) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第三十七条　违反本条例第二十四条规定的，由城市管理行政主管部门责令限期拆除，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf348a7e4344 := inBand 5000000 10000000
theorem rule_ff8080816eb1afb8016ebf348a7e4344 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf348a7e4344 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf348a7e4344 4999999, fine_ff8080816eb1afb8016ebf348a7e4344 5000000, fine_ff8080816eb1afb8016ebf348a7e4344 10000000, fine_ff8080816eb1afb8016ebf348a7e4344 10000001) =
    (false, true, true, false) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第二十九条　房屋使用安全管理部门应当自收到房屋结构安全批准申请之日起五日内作出是否批准的决定。符合条件的，应当颁发《房屋结构安全批准书》；不符合条件的，应当书面说明理由。
房屋使用安全管理部门办理房屋结构安全审批事项不得收取费用。
期限余量 · 「自收到房屋结构安全批准申请之日起五日内」
-/
def left_ff8081817bdd7e17017be8d8a9f745ee := remaining .day 5
theorem rule_ff8081817bdd7e17017be8d8a9f745ee (used : Nat) :
    (∃ r : Int, left_ff8081817bdd7e17017be8d8a9f745ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817bdd7e17017be8d8a9f745ee .day 4, left_ff8081817bdd7e17017be8d8a9f745ee .day 5, left_ff8081817bdd7e17017be8d8a9f745ee .day 6, left_ff8081817bdd7e17017be8d8a9f745ee .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文
第十四条　市公共数据管理部门应当统筹做好本市公共数据目录化管理，并根据国家和四川省有关要求，细化完善本市公共数据目录编制规范。公共数据目录应当明确数据来源、安全级别、共享开放属性、更新频率等内容。
公共数据目录发生变化的，应当在发生变化之日起十个工作日内更新。
期限余量 · 「十个工作日内」
-/
def left_ff8081819014e99a01904330a1007884 := remaining .workday 10
theorem rule_ff8081819014e99a01904330a1007884 (used : Nat) :
    (∃ r : Int, left_ff8081819014e99a01904330a1007884 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819014e99a01904330a1007884 .workday 9, left_ff8081819014e99a01904330a1007884 .workday 10, left_ff8081819014e99a01904330a1007884 .workday 11, left_ff8081819014e99a01904330a1007884 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第三十五条　违反本条例第十三条第二款规定，发现文物隐匿不报或者拒不上交国家的，由市、区（市）县文物主管部门会同公安机关追缴文物；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080817321d55601735155aecb1e77 := inBand 1000000 5000000
theorem rule_ff8080817321d55601735155aecb1e77 (fen : Nat) :
    fine_ff8080817321d55601735155aecb1e77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080817321d55601735155aecb1e77 999999, fine_ff8080817321d55601735155aecb1e77 1000000, fine_ff8080817321d55601735155aecb1e77 5000000, fine_ff8080817321d55601735155aecb1e77 5000001) =
    (false, true, true, false) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第二十七条　公共停车场备案事项发生变化的，停车场经营者应当自发生变化之日起二十个工作日内向原备案机关变更备案，调整停车场标志标识；停止经营服务的，停车场经营者应当提前二十个工作日告知原备案机关并同步向社会公示，拆除停车场标志标识。
期限余量 · 「自发生变化之日起二十个工作日内」
-/
def left_ff8081818c24df58018caf92423e06fc := remaining .workday 20
theorem rule_ff8081818c24df58018caf92423e06fc (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018caf92423e06fc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818c24df58018caf92423e06fc .workday 19, left_ff8081818c24df58018caf92423e06fc .workday 20, left_ff8081818c24df58018caf92423e06fc .workday 21, left_ff8081818c24df58018caf92423e06fc .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文
第五十一条　违反本条例第二十条第二款规定，未将初期雨水收集处理而直接排放的，由生态环境主管部门责令限期改正，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff541ea01a042142a1d5c56 := inBand 5000000 50000000
theorem rule_ff8081819ff541ea01a042142a1d5c56 (fen : Nat) :
    fine_ff8081819ff541ea01a042142a1d5c56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a042142a1d5c56 4999999, fine_ff8081819ff541ea01a042142a1d5c56 5000000, fine_ff8081819ff541ea01a042142a1d5c56 50000000, fine_ff8081819ff541ea01a042142a1d5c56 50000001) =
    (false, true, true, false) := by decide

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文
第三十四条　违反本条例第二十八条第三款规定，未进行水资源论证或者论证未通过，建设单位擅自开工建设或者投入使用的，违反第二十九条第二款规定，施工降水无证取水的，由水行政主管部门责令停止违法行为，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a042142c2e0a86 := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a042142c2e0a86 (fen : Nat) :
    fine_ff8081819ff54a6401a042142c2e0a86 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a042142c2e0a86 2999999, fine_ff8081819ff54a6401a042142c2e0a86 3000000, fine_ff8081819ff54a6401a042142c2e0a86 10000000, fine_ff8081819ff54a6401a042142c2e0a86 10000001) =
    (false, true, true, false) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二十九条　对于民事、行政法律援助案件，法律援助机构应当自作出提供法律援助决定之日起三个工作日内指派法律援助人员，并通知受援人。
对于刑事法律援助案件，法律援助机构应当自作出提供法律援助决定或者收到通知辩护公函、通知代理公函、通知法律帮助公函之日起三日内指派法律援助人员，并通知受援人，函告作出通知的公安机关、人民检察院、人民法院。
期限余量 · 「自作出提供法律援助决定之日起三个工作日内」
-/
def left_ff80808174861d1101748f892bc10737 := remaining .workday 3
theorem rule_ff80808174861d1101748f892bc10737 (used : Nat) :
    (∃ r : Int, left_ff80808174861d1101748f892bc10737 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808174861d1101748f892bc10737 .workday 2, left_ff80808174861d1101748f892bc10737 .workday 3, left_ff80808174861d1101748f892bc10737 .workday 4, left_ff80808174861d1101748f892bc10737 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文
第三十八条　违反本条例第十六条第一款，建设单位未按规定进行其他建设工程消防验收备案的，由市、县（市、区）人民政府住建主管部门责令改正，处二千元以上五千元以下罚款；拒不改正的，责令停产停业。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181a144173201a153091a54334d := inBand 200000 500000
theorem rule_ff808181a144173201a153091a54334d (fen : Nat) :
    fine_ff808181a144173201a153091a54334d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181a144173201a153091a54334d 199999, fine_ff808181a144173201a153091a54334d 200000, fine_ff808181a144173201a153091a54334d 500000, fine_ff808181a144173201a153091a54334d 500001) =
    (false, true, true, false) := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文
第十三条　清真食品生产经营者违反本规定第五条第一款规定的，由区（市）县民族事务行政主管部门责令限期改正，给予警告，并处以二百元以上一千元以下的罚款；拒不改正或者情节严重的，吊销清真食品登记证。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_4028abcc6127779301612881863b3abd := inBand 20000 100000
theorem rule_4028abcc6127779301612881863b3abd (fen : Nat) :
    fine_4028abcc6127779301612881863b3abd fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc6127779301612881863b3abd 19999, fine_4028abcc6127779301612881863b3abd 20000, fine_4028abcc6127779301612881863b3abd 100000, fine_4028abcc6127779301612881863b3abd 100001) =
    (false, true, true, false) := by decide

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文
第十一条　违反本规定第三条第一款、第二款或者第四条、第五条规定的，由公安机关责令停止燃放，处一百元以上五百元以下罚款。
违反本规定第三条第三款规定的，擅自举办焰火晚会或者其他大型焰火燃放活动的，处二万元以上五万元以下罚款。
违反本规定的其他行为，由负有监管责任的部门按照《中华人民共和国治安管理处罚法》、国务院《烟花爆竹安全管理条例》和相关法律、法规的规定处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167aa9e63991fe4 := inBand 10000 50000
theorem rule_2c90e5bb65c68cfd0167aa9e63991fe4 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167aa9e63991fe4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167aa9e63991fe4 9999, fine_2c90e5bb65c68cfd0167aa9e63991fe4 10000, fine_2c90e5bb65c68cfd0167aa9e63991fe4 50000, fine_2c90e5bb65c68cfd0167aa9e63991fe4 50001) =
    (false, true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十一条　违反本条例第八条规定的，由烟草专卖行政主管部门没收其违法物品，可并处以二千元以上五万元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612881a7ed3ad9 := inBand 200000 5000000
theorem rule_4028abcc6127779301612881a7ed3ad9 (fen : Nat) :
    fine_4028abcc6127779301612881a7ed3ad9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612881a7ed3ad9 199999, fine_4028abcc6127779301612881a7ed3ad9 200000, fine_4028abcc6127779301612881a7ed3ad9 5000000, fine_4028abcc6127779301612881a7ed3ad9 5000001) =
    (false, true, true, false) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第三十七条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向价格主管部门、燃气管理部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理。
期限余量 · 「自收到投诉之日起十五个工作日内」
-/
def left_4028abcc612777930161282d3e1b7074 := remaining .workday 15
theorem rule_4028abcc612777930161282d3e1b7074 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282d3e1b7074 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161282d3e1b7074 .workday 14, left_4028abcc612777930161282d3e1b7074 .workday 15, left_4028abcc612777930161282d3e1b7074 .workday 16, left_4028abcc612777930161282d3e1b7074 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文
第十五条　违反本规定第十二条第二款规定，单位和个人不配合开展或者不参与杀灭病媒生物活动，病媒生物密度超过国家规定标准的，由区（市）县卫生行政主管部门责令限期改正，逾期不改正的，对单位处以一千元以上五千元以下罚款，对个人处以五十元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612823c8cc65ed := inBand 100000 500000
theorem rule_4028abcc6127779301612823c8cc65ed (fen : Nat) :
    fine_4028abcc6127779301612823c8cc65ed fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612823c8cc65ed 99999, fine_4028abcc6127779301612823c8cc65ed 100000, fine_4028abcc6127779301612823c8cc65ed 500000, fine_4028abcc6127779301612823c8cc65ed 500001) =
    (false, true, true, false) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第七十九条　业主转让、出租、出借物业或者设立居住权的，应当将管理规约、物业服务标准、收费标准等事项告知受让人、承租人、借用人或者居住权人，明确约定物业费结算等事项，并自物业交付之日起七日内，将物业转让、出租、出借或者设立居住权的情况告知业主委员会、物业服务人。
期限余量 · 「自物业交付之日起七日内」
-/
def left_ff8081818f19d3bc018f290bb414323d := remaining .day 7
theorem rule_ff8081818f19d3bc018f290bb414323d (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f290bb414323d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818f19d3bc018f290bb414323d .day 6, left_ff8081818f19d3bc018f290bb414323d .day 7, left_ff8081818f19d3bc018f290bb414323d .day 8, left_ff8081818f19d3bc018f290bb414323d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文
第六十七条　违反本条例第三十一条或者第三十五条第二款规定的，由城市管理部门责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181a144173201a1570fd8d04d62 := inBand 100000 500000
theorem rule_ff808181a144173201a1570fd8d04d62 (fen : Nat) :
    fine_ff808181a144173201a1570fd8d04d62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a144173201a1570fd8d04d62 99999, fine_ff808181a144173201a1570fd8d04d62 100000, fine_ff808181a144173201a1570fd8d04d62 500000, fine_ff808181a144173201a1570fd8d04d62 500001) =
    (false, true, true, false) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第四十六条　违反本条例第十八条第一款、第二款规定的，由市或者区（市）县卫生健康主管部门没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081817bdd7e17017be8d07880459a := inBand 5000000 10000000
theorem rule_ff8081817bdd7e17017be8d07880459a (fen : Nat) :
    fine_ff8081817bdd7e17017be8d07880459a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817bdd7e17017be8d07880459a 4999999, fine_ff8081817bdd7e17017be8d07880459a 5000000, fine_ff8081817bdd7e17017be8d07880459a 10000000, fine_ff8081817bdd7e17017be8d07880459a 10000001) =
    (false, true, true, false) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文
第五十二条　违反本条例第二十一条规定，工程质量检测机构对绿色建筑的相关工程出具虚假检测报告的，由住建主管部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181857bbb7601859b3d4ff73fb7 := inBand 5000000 10000000
theorem rule_ff808181857bbb7601859b3d4ff73fb7 (fen : Nat) :
    fine_ff808181857bbb7601859b3d4ff73fb7 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181857bbb7601859b3d4ff73fb7 4999999, fine_ff808181857bbb7601859b3d4ff73fb7 5000000, fine_ff808181857bbb7601859b3d4ff73fb7 10000000, fine_ff808181857bbb7601859b3d4ff73fb7 10000001) =
    (false, true, true, false) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十二条　违反本条例第十四条规定的，由水行政主管部门责令限期改正，可以并处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def fine_ff808181a1440bbc01a1571588cb43b0 := inBand 500000 2000000
theorem rule_ff808181a1440bbc01a1571588cb43b0 (fen : Nat) :
    fine_ff808181a1440bbc01a1571588cb43b0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1571588cb43b0 499999, fine_ff808181a1440bbc01a1571588cb43b0 500000, fine_ff808181a1440bbc01a1571588cb43b0 2000000, fine_ff808181a1440bbc01a1571588cb43b0 2000001) =
    (false, true, true, false) := by decide

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文
第二十二条　行政执法机关作出责令停产停业、吊销许可证或者执照、较大数额罚款或者没收较大数额的违法所得、非法财物等重大行政处罚决定的，应当在作出决定之日起十五日内将处罚决定书和必要的说明材料抄送本级人民政府法制工作部门和上一级行政执法机关备案。
前款规定的较大数额的罚款、违法所得的具体标准，按四川省人民政府的规定执行。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161288457213c7f := remaining .day 15
theorem rule_4028abcc612777930161288457213c7f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288457213c7f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161288457213c7f .day 14, left_4028abcc612777930161288457213c7f .day 15, left_4028abcc612777930161288457213c7f .day 16, left_4028abcc612777930161288457213c7f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文
第二十九条　违反本条例第十六条第二款规定的，责令改正，可处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161288279763b75 := inBand 500000 1000000
theorem rule_4028abcc612777930161288279763b75 (fen : Nat) :
    fine_4028abcc612777930161288279763b75 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc612777930161288279763b75 499999, fine_4028abcc612777930161288279763b75 500000, fine_4028abcc612777930161288279763b75 1000000, fine_4028abcc612777930161288279763b75 1000001) =
    (false, true, true, false) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文
第十九条　查处机关应当自调查终结之日起五个工作日内作出行政处理决定。对需要拆除的违法建设，依法作出限期自行拆除决定。
期限余量 · 「自调查终结之日起五个工作日内」
-/
def left_ff80808175265dd40175640b4d892efb := remaining .workday 5
theorem rule_ff80808175265dd40175640b4d892efb (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40175640b4d892efb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808175265dd40175640b4d892efb .workday 4, left_ff80808175265dd40175640b4d892efb .workday 5, left_ff80808175265dd40175640b4d892efb .workday 6, left_ff80808175265dd40175640b4d892efb .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文
第十五条　快递企业及其分支机构根据业务需要在本市行政区域内开办快递末端网点的，应当自开办之日起二十日内依法向市邮政管理部门备案。
智能快件箱运营企业应当自智能快件箱提供寄递服务之日起二十日内，按照有关规定向市邮政管理部门备案。
期限余量 · 「自开办之日起二十日内」
-/
def left_ff8081817a6bd661017a758a56b30a31 := remaining .day 20
theorem rule_ff8081817a6bd661017a758a56b30a31 (used : Nat) :
    (∃ r : Int, left_ff8081817a6bd661017a758a56b30a31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817a6bd661017a758a56b30a31 .day 19, left_ff8081817a6bd661017a758a56b30a31 .day 20, left_ff8081817a6bd661017a758a56b30a31 .day 21, left_ff8081817a6bd661017a758a56b30a31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文
第四十三条　违反本条例第十四条第二款规定，由市或者区（市）县水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物，可处三万元以上十万元以下罚款。
违反本条例第十四条第三款规定，由市或者区（市）县水行政主管部门责令其停止违法行为、采取补救措施，处一万元以上五万元以下罚款，可并处没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181a1440bbc01a15714662f43a0 := inBand 1000000 5000000
theorem rule_ff808181a1440bbc01a15714662f43a0 (fen : Nat) :
    fine_ff808181a1440bbc01a15714662f43a0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1440bbc01a15714662f43a0 999999, fine_ff808181a1440bbc01a15714662f43a0 1000000, fine_ff808181a1440bbc01a15714662f43a0 5000000, fine_ff808181a1440bbc01a15714662f43a0 5000001) =
    (false, true, true, false) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第三十六条　违反本条例第二十条第二款，伪造、变造或者买卖非机动车号牌的，由公安机关处五百元以上一千元以下罚款，收缴伪造、变造或者买卖的非机动车号牌。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081818f19d612018f28fe49bc288e := inBand 50000 100000
theorem rule_ff8081818f19d612018f28fe49bc288e (fen : Nat) :
    fine_ff8081818f19d612018f28fe49bc288e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818f19d612018f28fe49bc288e 49999, fine_ff8081818f19d612018f28fe49bc288e 50000, fine_ff8081818f19d612018f28fe49bc288e 100000, fine_ff8081818f19d612018f28fe49bc288e 100001) =
    (false, true, true, false) := by decide

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文
第二十七条　违反本条例第十条第一款的规定销售违禁农药、肥料等投入品的，由农业行政主管部门没收其产品并作无害化处理，没收违法所得，并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_4028abcc612777930161281fc5876146 := inBand 1000000 3000000
theorem rule_4028abcc612777930161281fc5876146 (fen : Nat) :
    fine_4028abcc612777930161281fc5876146 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161281fc5876146 999999, fine_4028abcc612777930161281fc5876146 1000000, fine_4028abcc612777930161281fc5876146 3000000, fine_4028abcc612777930161281fc5876146 3000001) =
    (false, true, true, false) := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文
第三十七条　违反本条例第十五条第三款规定的，由市或者区（市）县人民政府生态环境行政主管部门责令停止违法行为，恢复原状；情节严重的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181a144173201a1570d20134cf1 := inBand 500000 2000000
theorem rule_ff808181a144173201a1570d20134cf1 (fen : Nat) :
    fine_ff808181a144173201a1570d20134cf1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a144173201a1570d20134cf1 499999, fine_ff808181a144173201a1570d20134cf1 500000, fine_ff808181a144173201a1570d20134cf1 2000000, fine_ff808181a144173201a1570d20134cf1 2000001) =
    (false, true, true, false) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文
第七条　城市森林公园国土空间规划由城市森林公园管理机构会同有关市级主管部门、区（市）县人民政府组织编制，按照有关程序报市人民政府批准。市人民政府在批准前应当报市人民代表大会常务委员会审议。
城市森林公园专项规划由城市森林公园管理机构会同有关市级主管部门、区（市）县人民政府组织编制，按照有关程序报市人民政府批准。
城市森林公园的国土空间规划和专项规划经批准后二十日内，向社会公布。
期限余量 · 「二十日内」
-/
def left_ff8081819ff541ea01a042142d585c86 := remaining .day 20
theorem rule_ff8081819ff541ea01a042142d585c86 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a042142d585c86 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff541ea01a042142d585c86 .day 19, left_ff8081819ff541ea01a042142d585c86 .day 20, left_ff8081819ff541ea01a042142d585c86 .day 21, left_ff8081819ff541ea01a042142d585c86 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
