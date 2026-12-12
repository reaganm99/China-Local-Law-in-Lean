import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第二十九条　违反本条例规定，未办理食品经营许可，采用自行配餐方式向中小学生提供集中就餐服务的，由市场监管部门没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b0193f7be642e5f43 := inBand 5000000 10000000
theorem rule_ff808181927f0e7b0193f7be642e5f43 (fen : Nat) :
    fine_ff808181927f0e7b0193f7be642e5f43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0193f7be642e5f43 4999999, fine_ff808181927f0e7b0193f7be642e5f43 5000000, fine_ff808181927f0e7b0193f7be642e5f43 10000000, fine_ff808181927f0e7b0193f7be642e5f43 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文
第十八条　供热企业不得擅自停业，确需停业的，应当在采暖期开始六个月前向供热主管部门提出申请，并对供热范围内的热用户用热作出妥善安排。供热主管部门应当自收到申请之日起二十日内作出是否批准的决定。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff8081818364d9f60183ea1648a77a48 := remaining .day 20
theorem rule_ff8081818364d9f60183ea1648a77a48 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f60183ea1648a77a48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818364d9f60183ea1648a77a48 .day 19, left_ff8081818364d9f60183ea1648a77a48 .day 20, left_ff8081818364d9f60183ea1648a77a48 .day 21, left_ff8081818364d9f60183ea1648a77a48 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第二十六条　建设单位或者个人应当在开工前和基础垫层完成后，及时向城乡规划主管部门申请验线；在主体封顶时申请核验。
城乡规划主管部门应当自收到申请之日起三日内完成验线。验线及核验合格后，方可开工或者继续施工；不合格的，城乡规划执法部门责令建设单位或者个人立即停止施工并改正。
期限余量 · 「自收到申请之日起三日内」
-/
def left_4028abcc612777930161282ceb557012 := remaining .day 3
theorem rule_4028abcc612777930161282ceb557012 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ceb557012 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161282ceb557012 .day 2, left_4028abcc612777930161282ceb557012 .day 3, left_4028abcc612777930161282ceb557012 .day 4, left_4028abcc612777930161282ceb557012 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第四十一条　违反本条例第三十三条，未按城区道路冬季除雪预案的要求履行清除冰雪职责的，由城市管理行政执法部门责令限期改正；逾期不改正的，予以通报批评，并对单位处以五千元以上三万元以下罚款，对个人处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127cff2d20fc0 := inBand 20000 100000
theorem rule_4028abcc61277793016127cff2d20fc0 (fen : Nat) :
    fine_4028abcc61277793016127cff2d20fc0 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127cff2d20fc0 19999, fine_4028abcc61277793016127cff2d20fc0 20000, fine_4028abcc61277793016127cff2d20fc0 100000, fine_4028abcc61277793016127cff2d20fc0 100001) =
    (false, true, true, false) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文
第三十条　违反本条例规定，有下列行为之一的，由城市绿化行政主管部门予以处罚：
（一）违反本条例第二十三条第一项至第五项规定的，责令停止违法行为，恢复原状，并处五十元以上五百元以下罚款；
（二）违反本条例第二十三条第六项、第七项规定的，责令停止违法行为，恢复原状，并处赔偿费三至五倍罚款；
（三）违反本条例第二十八条规定，擅自砍伐树木的，责令停止违法行为，并处树木赔偿费三至五倍罚款。
违法行为人违反前款规定的行为造成损失的，应当承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8080816fbc57c1017075cbf01e7ce3 := inBand 5000 50000
theorem rule_ff8080816fbc57c1017075cbf01e7ce3 (fen : Nat) :
    fine_ff8080816fbc57c1017075cbf01e7ce3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8080816fbc57c1017075cbf01e7ce3 4999, fine_ff8080816fbc57c1017075cbf01e7ce3 5000, fine_ff8080816fbc57c1017075cbf01e7ce3 50000, fine_ff8080816fbc57c1017075cbf01e7ce3 50001) =
    (false, true, true, false) := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第四十七条　违反本条例第三十四条规定，损坏保洁车、垃圾桶、果皮箱等环境卫生设施的，依法赔偿，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a02459c98b6b2b := inBand 50000 200000
theorem rule_ff8081819ff541ea01a02459c98b6b2b (fen : Nat) :
    fine_ff8081819ff541ea01a02459c98b6b2b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a02459c98b6b2b 49999, fine_ff8081819ff541ea01a02459c98b6b2b 50000, fine_ff8081819ff541ea01a02459c98b6b2b 200000, fine_ff8081819ff541ea01a02459c98b6b2b 200001) =
    (false, true, true, false) := by decide

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文
第十条　申请材料齐全、符合法定形式的，牵头部门应当受理申请，并出具书面凭证。牵头部门受理依法由其他审批部门办理的申请事项，应当接受委托，受理申报材料。
经审核需要申请人补正、更正材料的，应当在二个工作日内一次性告知需要补正、更正的内容和期限。申请人逾期未补正、更正或者补正、更正后仍不符合要求的，审批部门应当作出不予审批的决定。
期限余量 · 「二个工作日内」
-/
def left_ff80808172b5f24f01732d5ff94239d6 := remaining .workday 2
theorem rule_ff80808172b5f24f01732d5ff94239d6 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f01732d5ff94239d6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80808172b5f24f01732d5ff94239d6 .workday 1, left_ff80808172b5f24f01732d5ff94239d6 .workday 2, left_ff80808172b5f24f01732d5ff94239d6 .workday 3, left_ff80808172b5f24f01732d5ff94239d6 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第二十一条　养护绿化工程土地平整后，施工单位应当及时进行建植。未及时建植的，应当采取洒水、覆盖等措施。
违反本条规定的，由市、县（市、区）人民政府城市管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a0245e85586b3c := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a0245e85586b3c (fen : Nat) :
    fine_ff8081819ff541ea01a0245e85586b3c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0245e85586b3c 999999, fine_ff8081819ff541ea01a0245e85586b3c 1000000, fine_ff8081819ff541ea01a0245e85586b3c 10000000, fine_ff8081819ff541ea01a0245e85586b3c 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第四十七条　违反本条例第七条第十四项规定，在城区道路、交通路口向过往车辆驾驶员发放小广告、小卡片等宣传品的，由公安机关责令改正，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5b96214c5010163fbe775925987 := inBand 10000 50000
theorem rule_2c90e5b96214c5010163fbe775925987 (fen : Nat) :
    fine_2c90e5b96214c5010163fbe775925987 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5b96214c5010163fbe775925987 9999, fine_2c90e5b96214c5010163fbe775925987 10000, fine_2c90e5b96214c5010163fbe775925987 50000, fine_2c90e5b96214c5010163fbe775925987 50001) =
    (false, true, true, false) := by decide

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文
第三十九条　违反本条例第二十一条第一款规定，损毁或者破坏海岸带防护设施的，由自然资源规划、海洋发展渔业部门按照各自职责责令停止违法行为，采取补救措施，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a0245c74486b2c := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a0245c74486b2c (fen : Nat) :
    fine_ff8081819ff541ea01a0245c74486b2c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0245c74486b2c 999999, fine_ff8081819ff541ea01a0245c74486b2c 1000000, fine_ff8081819ff541ea01a0245c74486b2c 5000000, fine_ff8081819ff541ea01a0245c74486b2c 5000001) =
    (false, true, true, false) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文
第二十九条　违反本条例第十九条规定的，由文物行政部门责令限期改正，逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161282d36cf706c := inBand 100000 500000
theorem rule_4028abcc612777930161282d36cf706c (fen : Nat) :
    fine_4028abcc612777930161282d36cf706c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161282d36cf706c 99999, fine_4028abcc612777930161282d36cf706c 100000, fine_4028abcc612777930161282d36cf706c 500000, fine_4028abcc612777930161282d36cf706c 500001) =
    (false, true, true, false) := by decide

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文
第十二条　生活垃圾分类投放管理责任人应当履行以下职责：
（一）按照相关标准设置标志清晰、便于识别的生活垃圾分类收集容器；
（二）定期清理、维护，保持收集容器完好无损及周边环境干净整洁；
（三）开展生活垃圾分类知识宣传，指导、督促单位和个人分类投放生活垃圾；
（四）发现投放人不按照分类标准投放的，应当及时劝阻制止并督促改正；投放人拒不改正的，向所在地市容环境卫生行政主管部门报告；
（五）在显著位置公布本责任区生活垃圾分类投放规范、收运时间、处理去向及责任人信息、监督电话等；
（六）将生活垃圾交由具备条件的单位分类收集、运输；
（七）建立生活垃圾分类管理台账，记录生活垃圾种类、数量和去向。
乡镇人民政府、街道办事处在职责范围内对所辖区域内管理责任人履行职责情况进行监督。
管理责任人按照规定履行职责的，有关单位和个人应当予以配合。
生活垃圾分类投放管理责任人违反第一款第二项规定的，由市、县（市、区）人民政府市容环境卫生行政主管部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819ff541ea01a0245d2fa56b34 := inBand 100000 300000
theorem rule_ff8081819ff541ea01a0245d2fa56b34 (fen : Nat) :
    fine_ff8081819ff541ea01a0245d2fa56b34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819ff541ea01a0245d2fa56b34 99999, fine_ff8081819ff541ea01a0245d2fa56b34 100000, fine_ff8081819ff541ea01a0245d2fa56b34 300000, fine_ff8081819ff541ea01a0245d2fa56b34 300001) =
    (false, true, true, false) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第三十三条　违反本条例第十九条第五项规定，编造虚假维护保养记录不真实履行维护保养义务的，由特种设备安全监督管理部门责令改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80808175265dd40176b29e4bc13273 := inBand 1000000 10000000
theorem rule_ff80808175265dd40176b29e4bc13273 (fen : Nat) :
    fine_ff80808175265dd40176b29e4bc13273 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808175265dd40176b29e4bc13273 999999, fine_ff80808175265dd40176b29e4bc13273 1000000, fine_ff80808175265dd40176b29e4bc13273 10000000, fine_ff80808175265dd40176b29e4bc13273 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
