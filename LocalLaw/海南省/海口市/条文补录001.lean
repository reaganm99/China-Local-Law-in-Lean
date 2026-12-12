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

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文
第五条　万绿园的土地和水域属国家所有，任何单位和个人不得侵占。
因城市基础设施建设需要临时占用万绿园绿地，占用两千平方米以下的，由市园林绿化行政主管部门批准；占用两千平方米以上的，由市人民政府批准并报省建设行政主管部门备案。经批准后按照有关规定办理临时用地审批手续。临时占用期满后，占用单位应当及时清场退地并恢复原状。
擅自占用万绿园绿地或者逾期不归还的，由综合行政执法部门责令限期退出，恢复原状，并按照临时占用绿地面积处每日每平方米五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_3e6b904af512_5 := inBand 5000 10000
theorem rule_3e6b904af512_5 (fen : Nat) :
    check_3e6b904af512_5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_3e6b904af512_5 4999, check_3e6b904af512_5 5000, check_3e6b904af512_5 10000, check_3e6b904af512_5 10001) =
    (false, true, true, false) := by decide

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文
第十条　违反本规定第九条第一项规定，践踏、损毁、偷盗树木花草的，由综合行政执法部门责令停止侵害、恢复原状，处该树木花草价值三倍的罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
违反本规定第九条第二项规定，擅自在树木上悬挂、张贴广告的，由综合行政执法部门责令停止侵害、恢复原状，每处处五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
违反本规定第九条第三项规定，单位随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由综合行政执法部门责令改正，处五万元以上五十万元以下的罚款，没收违法所得；个人随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由综合行政执法部门责令改正，处一百元以上五百元以下的罚款，没收违法所得。
违反本规定第九条第四项规定，损坏园林绿化设施的，由综合行政执法部门责令停止侵害、恢复原状，处该设施价值三倍的罚款；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
违反本规定第九条第六项规定，机动车辆、电动自行车进入园内的，由综合行政执法部门责令改正，处五十元以上两百元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_3e6b904af512_10 := inBand 5000 10000
theorem rule_3e6b904af512_10 (fen : Nat) :
    check_3e6b904af512_10 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_3e6b904af512_10 4999, check_3e6b904af512_10 5000, check_3e6b904af512_10 10000, check_3e6b904af512_10 10001) =
    (false, true, true, false) := by decide

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文
第十一条　代表建议、批评和意见需要两个以上单位共同办理的，交办或者转办时应确定主办单位和协办单位。
主办和协办单位应当及时联系和协商。协办单位应当在三十日内将办理意见函告主办单位，主办单位负责按规定期限答复代表。
日数余量 · 「三十日内」
-/
def check_d452c2f4128a_11 := remaining .day 30
theorem rule_d452c2f4128a_11 (used : Nat) :
    (∃ r : Int, check_d452c2f4128a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d452c2f4128a_11 .day 29, check_d452c2f4128a_11 .day 30, check_d452c2f4128a_11 .day 31, check_d452c2f4128a_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文
第十九条　代表收到办理结果的答复后，应当在三十日内用书面或者其他形式向承办单位和市人大常委会代表工作机构进行反馈意见。
代表对办理结果不满意的，可以提出书面意见，交市人大常委会代表工作机构督促承办单位重新办理。承办单位应当在一个月内将重新办理情况作出答复。
日数余量 · 「三十日内」
-/
def check_d452c2f4128a_19 := remaining .day 30
theorem rule_d452c2f4128a_19 (used : Nat) :
    (∃ r : Int, check_d452c2f4128a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d452c2f4128a_19 .day 29, check_d452c2f4128a_19 .day 30, check_d452c2f4128a_19 .day 31, check_d452c2f4128a_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文
第十二条　传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的行为；
（二）占用传统村落保护发展规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）擅自拆除、扩建、改建传统建筑或者拆卸、损坏传统建筑构件；
（五）在传统建筑上刻划、涂污、张贴；
（六）法律、法规禁止的其他行为。
禁止行为 · 「传统村落保护范围内禁止下列行为：」
-/
def check_4ad65a9a9418_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4ad65a9a9418_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4ad65a9a9418_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4ad65a9a9418_12, and_assoc]
example : (check_4ad65a9a9418_12 false false false false false false, check_4ad65a9a9418_12 false false false false false true, check_4ad65a9a9418_12 true false false false false false) =
    (false, true, true) := by decide

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文
第二十一条　违反本规定第十二条第四项规定，擅自拆除传统建筑或者拆卸、损坏传统建筑构件的，由综合行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，除依法应当退赔的外，应当予以没收；造成严重后果的，对单位并处一万元以上五万元以下的罚款，对个人并处二千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
在传统村落保护范围内擅自扩建、改建传统建筑的，依照城乡规划、村庄规划、违法建筑处置等有关法律、法规的规定给予处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4ad65a9a9418_21 := inBand 1000000 5000000
theorem rule_4ad65a9a9418_21 (fen : Nat) :
    check_4ad65a9a9418_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4ad65a9a9418_21 999999, check_4ad65a9a9418_21 1000000, check_4ad65a9a9418_21 5000000, check_4ad65a9a9418_21 5000001) =
    (false, true, true, false) := by decide

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文
第二十五条　本规定自2022年12月1日起施行。
施行日 · 「本规定自2022年12月1日起施行。」
-/
def check_4ad65a9a9418_25 := reached 20221201
theorem rule_4ad65a9a9418_25 (d : Nat) (h : check_4ad65a9a9418_25 d) (later : Nat) (le : d ≤ later) :
    check_4ad65a9a9418_25 later := reached_later h le
example : ¬ check_4ad65a9a9418_25 20221130 ∧ check_4ad65a9a9418_25 20221201 := by
  unfold check_4ad65a9a9418_25 reached
  decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第九条　市园林绿化行政主管部门应当会同市自然资源和规划等有关部门，依据国土空间总体规划和绿地系统规划，组织编制本市公园建设与保护专项规划，报市人民政府批准后实施，并在批准后的三十个工作日内报市人民代表大会常务委员会备案。
公园建设与保护专项规划报送审批前，市园林绿化行政主管部门应当公布规划草案，并采取论证会、听证会或者其他方式征求专家和公众的意见。
经批准的公园建设与保护专项规划非因公共利益需要不得变更；因公共利益需要确需变更的，应当按照法定程序报批和备案。
经批准的公园建设与保护专项规划应当向社会公布，任何单位和个人都有权查阅。
工作日数余量 · 「三十个工作日内」
-/
def check_91a3e2e534f7_9 := remaining .workday 30
theorem rule_91a3e2e534f7_9 (used : Nat) :
    (∃ r : Int, check_91a3e2e534f7_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_91a3e2e534f7_9 .workday 29, check_91a3e2e534f7_9 .workday 30, check_91a3e2e534f7_9 .workday 31, check_91a3e2e534f7_9 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第二十四条　本市公园按照城市绿地的标准实行分级保护。
因公共服务设施、市政基础设施建设确需改变公园的城市绿地性质，涉及调整城市绿线的，市园林绿化行政主管部门应当会同市规划等相关行政主管部门按照同类、就近补足面积的原则制定调整方案，组织有关部门和专家进行评估，公开征求公众意见，并按照下列规定审批：
（一）公园属于一级保护绿地的，由市人民政府提出调整方案，报市人民代表大会常务委员会审议决定；
（二）公园属于二级保护绿地的，由市园林绿化行政主管部门会同市规划行政主管部门作出审核意见，报市人民政府批准，并自批准之日起三十个工作日内报市人民代表大会常务委员会备案；
（三）公园属于三级保护绿地的，应当由建设单位或者管理单位报市园林绿化行政主管部门审查，市规划行政主管部门批准。
改变公园的城市绿地性质，调整城市绿线，涉及规划调整的，应当依法修改相关的规划。
一级、二级、三级保护绿地的标准按照《海口市城市绿线管理办法》的规定执行。
工作日数余量 · 「自批准之日起三十个工作日内」
-/
def check_91a3e2e534f7_24 := remaining .workday 30
theorem rule_91a3e2e534f7_24 (used : Nat) :
    (∃ r : Int, check_91a3e2e534f7_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_91a3e2e534f7_24 .workday 29, check_91a3e2e534f7_24 .workday 30, check_91a3e2e534f7_24 .workday 31, check_91a3e2e534f7_24 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第四十四条　公园内禁止下列行为：
（一）擅自在建（构）筑物、自然景物及各类设施上攀爬、涂写、刻画、粘贴、喷涂；
（二）随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔果皮（果核）、烟头等废弃物；
（三）损毁花草树木，采摘果实，损坏设备设施；
（四）流动兜售和摆摊销售物品；
（五）散发广告；
（六）在非指定区域游泳、垂钓、放风筝、烧烤等；
（七）捕捞、捕捉动物，投打、伤害动物或者在非投喂区投喂动物；
（八）排放污水；
（九）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（十）非法携带枪支弹药、管制刀具、易燃易爆物品及其他危险品；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_91a3e2e534f7_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_91a3e2e534f7_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_91a3e2e534f7_44 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_91a3e2e534f7_44, and_assoc]
example : (check_91a3e2e534f7_44 false false false false false false false false false false false, check_91a3e2e534f7_44 false false false false false false false false false false true, check_91a3e2e534f7_44 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第四十五条　违反本条例第三十四条规定，机动车、电动自行车进入公园停车场以外区域的，由综合行政执法部门责令改正，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_91a3e2e534f7_45 := inBand 5000 20000
theorem rule_91a3e2e534f7_45 (fen : Nat) :
    check_91a3e2e534f7_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_91a3e2e534f7_45 4999, check_91a3e2e534f7_45 5000, check_91a3e2e534f7_45 20000, check_91a3e2e534f7_45 20001) =
    (false, true, true, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第四十六条　违反本条例第三十七条规定，在禁止的时间段内使用音响设备开展健身、娱乐等活动的，或者在公园内开展健身、娱乐等活动不服从公园管理机构（单位）管理的，由综合行政执法部门责令改正；拒不改正的，处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_91a3e2e534f7_46 := inBand 20000 50000
theorem rule_91a3e2e534f7_46 (fen : Nat) :
    check_91a3e2e534f7_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_91a3e2e534f7_46 19999, check_91a3e2e534f7_46 20000, check_91a3e2e534f7_46 50000, check_91a3e2e534f7_46 50001) =
    (false, true, true, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第四十七条　违反本条例第三十八条规定，携带禁止入园的动物进入公园的，由公安机关或者综合行政执法部门责令改正；拒不改正的，处五十元以上三百元以下的罚款。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_91a3e2e534f7_47 := inBand 5000 30000
theorem rule_91a3e2e534f7_47 (fen : Nat) :
    check_91a3e2e534f7_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_91a3e2e534f7_47 4999, check_91a3e2e534f7_47 5000, check_91a3e2e534f7_47 30000, check_91a3e2e534f7_47 30001) =
    (false, true, true, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第四十八条　违反本条例第四十二条规定，未经园林绿化行政主管部门批准擅自在公园内举办活动的，由综合行政执法部门处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_91a3e2e534f7_48 := inBand 200000 1000000
theorem rule_91a3e2e534f7_48 (fen : Nat) :
    check_91a3e2e534f7_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_91a3e2e534f7_48 199999, check_91a3e2e534f7_48 200000, check_91a3e2e534f7_48 1000000, check_91a3e2e534f7_48 1000001) =
    (false, true, true, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第四十九条　违反本条例第四十四条第一项规定，擅自在建（构）筑物、自然景物及各类设施上攀爬、涂写、刻画、粘贴、喷涂的，由综合行政执法部门责令改正，处二百元以上一千元以下的罚款；情节严重的，处一千元以上二千元以下的罚款。
违反本条例第四十四条第二项规定，随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔果皮（果核）、烟头等废弃物的，由综合行政执法部门责令清除，处五十元罚款。
违反本条例第四十四条第三项规定，损毁花草树木、采摘果实、损坏设备设施的，由综合行政执法部门责令停止侵害、恢复原状，处该树木花草、果实或者设备设施价值三倍的罚款；造成损失的，依法承担赔偿责任。
违反本条例第四十四条第四项规定，流动兜售或者摆摊销售物品的，由综合行政执法部门责令改正；拒不改正的，处五十元以上五百元以下的罚款，可以对违法行为人的物品、工具实施扣押。
违反本条例第四十四条第九项规定，单位随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由综合行政执法部门责令改正，处五万元以上五十万元以下的罚款，没收违法所得；个人随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由综合行政执法部门责令改正，处一百元以上五百元以下的罚款，没收违法所得。
违反本条例第四十四条第十项规定，非法携带枪支弹药、管制刀具、易燃易爆物品及其他危险品的，移送有关部门依法处理。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_91a3e2e534f7_49 := inBand 20000 100000
theorem rule_91a3e2e534f7_49 (fen : Nat) :
    check_91a3e2e534f7_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_91a3e2e534f7_49 19999, check_91a3e2e534f7_49 20000, check_91a3e2e534f7_49 100000, check_91a3e2e534f7_49 100001) =
    (false, true, true, false) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文
第五十一条　公园管理机构（单位）有下列行为之一的，由园林绿化行政主管部门责令改正，并对直接负责的主管人员和其他直接责任人员依法追究相关责任：
（一）违反规定在公园范围内进行建设的；
（二）违反规定在公园范围内开设商业服务项目的；
（三）公园管理达不到相关标准和要求的；
（四）擅自改变公园的功能，擅自进行经营性开发的；
（五）将政府投资建设公园的亭、台、楼、阁等园林建筑以租赁、承包、买断等形式转交营利性组织、个人经营，或者利用“园中园”等形式开展变相经营活动的；
（六）其他违法、失职行为。
任一情形 · 「公园管理机构（单位）有下列行为之一的，由园林绿化行政主管部门责令改正，并对直接负责的主管人员和其他直接责任人员依法追究相关责任：」
-/
def check_91a3e2e534f7_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_91a3e2e534f7_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_91a3e2e534f7_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_91a3e2e534f7_51, and_assoc]
example : (check_91a3e2e534f7_51 false false false false false false, check_91a3e2e534f7_51 false false false false false true, check_91a3e2e534f7_51 true false false false false false) =
    (false, true, true) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第十六条　重点管理区内的养犬人应当自取得犬类免疫证明之日起十五日内，向公安机关申请办理养犬登记，取得养犬登记证。
携带外地犬只进入本市的，应当持有效的犬类检疫证明、免疫证明。在重点管理区域停留七日以上六个月以内的，应当自进入本市起七日内到公安机关备案，提供养犬人的身份证明和居所证明、犬类检疫证明和免疫证明等材料，并取得养犬备案证；连续停留时间超过六个月的，应当自进入本市起三十日内到公安机关按照本条例规定申请办理养犬登记手续。
携带境外犬只进入本市的，应当符合动物进出境检疫的相关规定，并按照前款规定备案或者申请办理养犬登记手续。
日数余量 · 「自取得犬类免疫证明之日起十五日内」
-/
def check_46551f9efa12_16 := remaining .day 15
theorem rule_46551f9efa12_16 (used : Nat) :
    (∃ r : Int, check_46551f9efa12_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_46551f9efa12_16 .day 14, check_46551f9efa12_16 .day 15, check_46551f9efa12_16 .day 16, check_46551f9efa12_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第二十条　公安机关应当在收到养犬申请之日起五个工作日内，对符合养犬登记条件的予以登记，发放养犬登记证、智能犬牌，并对犬只植入电子识别标识；不符合登记条件的，不予登记，并告知申请人十日内将犬只自行处理或者送交犬类收容场所。智能犬牌、电子识别标识的费用由养犬人承担。
公安机关在办理养犬登记时，应当对申请人进行依法养犬、文明养犬宣传教育。
鼓励养犬人投保犬只责任保险。鼓励养犬人对犬只进行绝育。
工作日数余量 · 「五个工作日内」
-/
def check_46551f9efa12_20 := remaining .workday 5
theorem rule_46551f9efa12_20 (used : Nat) :
    (∃ r : Int, check_46551f9efa12_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_46551f9efa12_20 .workday 4, check_46551f9efa12_20 .workday 5, check_46551f9efa12_20 .workday 6, check_46551f9efa12_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第二十一条　具有下列情形之一的，公安机关不予办理养犬登记：
（一）不符合本条例第十八条规定的申请养犬条件的；
（二）申请饲养犬只未取得犬类免疫证明的；
（三）申请人或者其共同生活的家庭成员因骗取养犬登记被行政处罚未满一年的；
（四）申请人或者其共同生活的家庭成员违反本条例规定，被依法没收犬只未满五年的；
（五）申请人或者其共同生活的家庭成员有二次以上遗弃或者虐待犬只记录的；
（六）申请人或者其共同生活的家庭成员违反本条例规定，受到三次以上行政处罚的；
（七）法律、法规规定的其他情形。
任一情形 · 「具有下列情形之一的，公安机关不予办理养犬登记：」
-/
def check_46551f9efa12_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_46551f9efa12_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_46551f9efa12_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_46551f9efa12_21, and_assoc]
example : (check_46551f9efa12_21 false false false false false false false, check_46551f9efa12_21 false false false false false false true, check_46551f9efa12_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第二十四条　重点管理区的养犬人居住地、联系方式等信息发生变更的，应当自变更之日起七日内办理养犬登记变更手续。
重点管理区的养犬人将饲养的犬只转让他人的，应当自转让之日起七日内办理养犬登记注销手续；受让人依照本条例规定申请养犬登记，取得养犬登记证。
重点管理区的养犬人放弃饲养的犬只的，应当将犬只送交犬类收容场所并办理养犬登记注销手续；饲养的犬只遗失或者死亡的，应当自犬只遗失或者死亡之日起三十日内办理养犬登记注销手续。
犬只被没收的，公安机关应当注销养犬登记。
日数余量 · 「自变更之日起七日内」
-/
def check_46551f9efa12_24 := remaining .day 7
theorem rule_46551f9efa12_24 (used : Nat) :
    (∃ r : Int, check_46551f9efa12_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_46551f9efa12_24 .day 6, check_46551f9efa12_24 .day 7, check_46551f9efa12_24 .day 8, check_46551f9efa12_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第三十四条　公安机关对收容的流浪犬只，应当自收容之日起五个工作日内发布公告，并核查养犬人的身份信息。
能够查明养犬人身份信息的犬只，公安机关应当及时通知养犬人认领。养犬人应当自收到通知之日起三个工作日内认领，并承担犬只在犬类收容场所发生的饲养、医疗等费用；养犬人逾期不认领的，视为遗弃，犬只按照无主犬只处理。
无法查明养犬人身份信息且公告后无人认领的犬只，依法按照无主犬只处理。
工作日数余量 · 「自收容之日起五个工作日内」
-/
def check_46551f9efa12_34 := remaining .workday 5
theorem rule_46551f9efa12_34 (used : Nat) :
    (∃ r : Int, check_46551f9efa12_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_46551f9efa12_34 .workday 4, check_46551f9efa12_34 .workday 5, check_46551f9efa12_34 .workday 6, check_46551f9efa12_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第三十九条　违反本条例规定，在禁止养犬区内饲养、繁殖、经营犬只或者在重点管理区内饲养、繁殖、经营禁养犬只的，由公安机关责令限期改正，给予警告；逾期不改正的，没收犬只，并处每只犬二千元的罚款。
携带犬只进入禁止养犬区或者携带禁养犬只进入重点管理区的，由公安机关责令限期改正，处五十元以上三百元以下的罚款。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_46551f9efa12_39 := inBand 5000 30000
theorem rule_46551f9efa12_39 (fen : Nat) :
    check_46551f9efa12_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_46551f9efa12_39 4999, check_46551f9efa12_39 5000, check_46551f9efa12_39 30000, check_46551f9efa12_39 30001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第四十一条　违反本条例规定，单位饲养犬只的，由公安机关责令限期改正；逾期不改正的，没收犬只，并处每只犬二千元以上六千元以下的罚款。
罚款区间 · 「二千元以上六千元以下的罚款」
-/
def check_46551f9efa12_41 := inBand 200000 600000
theorem rule_46551f9efa12_41 (fen : Nat) :
    check_46551f9efa12_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 400000 :=
  offset_iff 200000 600000 fen (by decide)
example : (check_46551f9efa12_41 199999, check_46551f9efa12_41 200000, check_46551f9efa12_41 600000, check_46551f9efa12_41 600001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第四十五条　违反本条例规定，犬只经营者未建立和保存经营台账的，由公安机关责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
在居民住宅楼从事犬只经营性养殖、销售活动的，由公安机关责令改正；拒不改正的，没收犬只，并处一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_46551f9efa12_45 := inBand 100000 1000000
theorem rule_46551f9efa12_45 (fen : Nat) :
    check_46551f9efa12_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_46551f9efa12_45 99999, check_46551f9efa12_45 100000, check_46551f9efa12_45 1000000, check_46551f9efa12_45 1000001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第四十六条　违反本条例规定，犬吠、养犬污染环境影响他人正常生活的，由公安机关给予警告；警告后仍不改正的，处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_46551f9efa12_46 := inBand 20000 50000
theorem rule_46551f9efa12_46 (fen : Nat) :
    check_46551f9efa12_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_46551f9efa12_46 19999, check_46551f9efa12_46 20000, check_46551f9efa12_46 50000, check_46551f9efa12_46 50001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第四十七条　违反本条例规定，遗弃或者虐待犬只的，由公安机关责令改正；拒不改正的，没收犬只，并处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_46551f9efa12_47 := inBand 50000 300000
theorem rule_46551f9efa12_47 (fen : Nat) :
    check_46551f9efa12_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_46551f9efa12_47 49999, check_46551f9efa12_47 50000, check_46551f9efa12_47 300000, check_46551f9efa12_47 300001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第四十八条　违反本条例规定，在重点管理区内携犬出户具有下列情形之一的，由有关部门分别予以处罚：
（一）未为犬只佩戴智能犬牌的，由公安机关责令改正，处五十元以上二百元以下的罚款；
（二）未即时清除犬只排泄物的，由综合行政执法部门责令改正，处五十元以上三百元以下的罚款；
（三）携犬乘坐公共汽车、城市轨道交通等大、中型公共交通工具的，由交通运输和港航部门责令改正，处五十元以上三百元以下的罚款。
任一情形 · 「违反本条例规定，在重点管理区内携犬出户具有下列情形之一的，由有关部门分别予以处罚：」
-/
def check_46551f9efa12_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_46551f9efa12_48 (x1 x2 x3 : Bool) :
    check_46551f9efa12_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_46551f9efa12_48, and_assoc]
example : (check_46551f9efa12_48 false false false, check_46551f9efa12_48 false false true, check_46551f9efa12_48 true false false) =
    (false, true, true) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第四十九条　违反本条例规定，具有下列情形之一的，由公安机关责令改正，处五十元以上三百元以下的罚款；致使犬只伤害他人的，由公安机关予以警告，处一千元以上二千元以下的罚款，并依法承担侵权责任；致使犬只伤害他人二次以上的，由公安机关没收犬只，处三千元以上五千元以下的罚款，并依法承担侵权责任；构成犯罪的，依法追究刑事责任：
（一）重点管理区内养犬未在居住场所内饲养，或者一般管理区内饲养被列入重点管理区禁养犬名录的犬只未进行圈养、拴养的；
（二）重点管理区内携犬出户未为犬只束犬链（绳），或者犬链（绳）超过规定长度的；
（三）重点管理区内携犬乘坐电梯未采取有效防护措施，或者携犬出户未主动避让他人的。
犬只伤害他人后，未在二十四小时内将伤人犬只送至犬类收容场所或者需要对犬只进行检测时拒不检测的，由公安机关没收犬只。
放任犬只恐吓他人或者驱使犬只伤人的，由公安机关按照《中华人民共和国治安管理处罚法》相关规定予以处罚，并依法承担侵权责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_46551f9efa12_49 := inBand 5000 30000
theorem rule_46551f9efa12_49 (fen : Nat) :
    check_46551f9efa12_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_46551f9efa12_49 4999, check_46551f9efa12_49 5000, check_46551f9efa12_49 30000, check_46551f9efa12_49 30001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第五十条　违反本条例规定，未对犬尸进行无害化处理的，由农业农村部门责令无害化处理，所需处理费用由违法行为人承担，并处三百元以上三千元以下的罚款；情节严重的，处一万元以上十万元以下的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_46551f9efa12_50 := inBand 30000 300000
theorem rule_46551f9efa12_50 (fen : Nat) :
    check_46551f9efa12_50 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_46551f9efa12_50 29999, check_46551f9efa12_50 30000, check_46551f9efa12_50 300000, check_46551f9efa12_50 300001) =
    (false, true, true, false) := by decide

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文
第二十三条　随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由综合行政执法部门责令改正，没收违法所得，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_11d69a996a9d_23 := inBand 5000000 50000000
theorem rule_11d69a996a9d_23 (fen : Nat) :
    check_11d69a996a9d_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_11d69a996a9d_23 4999999, check_11d69a996a9d_23 5000000, check_11d69a996a9d_23 50000000, check_11d69a996a9d_23 50000001) =
    (false, true, true, false) := by decide

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文
第二十六条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_11d69a996a9d_26 := reached 20240101
theorem rule_11d69a996a9d_26 (d : Nat) (h : check_11d69a996a9d_26 d) (later : Nat) (le : d ≤ later) :
    check_11d69a996a9d_26 later := reached_later h le
example : ¬ check_11d69a996a9d_26 20231231 ∧ check_11d69a996a9d_26 20240101 := by
  unfold check_11d69a996a9d_26 reached
  decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第十条　申请从事出租汽车经营的企业应当具备下列条件：
（一）具备企业法人资格且注册资本达到规定标准；
（二）有与经营规模相适应、符合本条例第十二条规定条件的客运车辆、配套设施和设备或者相应的资金；
（三）有与经营规模相适应的停车场地和经营场所；
（四）有良好的银行资信、财务状况及相应的偿债能力；
（五）有与经营规模相适应的技术、财务和经营管理人员及管理制度；
（六）有与经营业务相适应并取得客运资格证的出租汽车驾驶员；
（七）法律、法规规定的其他条件。
全部条件 · 「申请从事出租汽车经营的企业应当具备下列条件：」
-/
def check_eb2336caf7cb_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_eb2336caf7cb_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_eb2336caf7cb_10 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_eb2336caf7cb_10, and_assoc]
example : (check_eb2336caf7cb_10 true true true true true true true, check_eb2336caf7cb_10 true true true true true true false, check_eb2336caf7cb_10 false true true true true true true) =
    (true, false, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第十一条　申请从事出租汽车经营的个体工商户应当具备下列条件：
（一）有独立承担民事责任的能力；
（二）有符合本条例第十二条规定条件的客运车辆；
（三）有固定停车场所及相应的设备、设施；
（四）符合本条例第十九条规定的条件；
（五）符合法律、法规规定的其他条件。
全部条件 · 「申请从事出租汽车经营的个体工商户应当具备下列条件：」
-/
def check_eb2336caf7cb_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_eb2336caf7cb_11 (x1 x2 x3 x4 x5 : Bool) :
    check_eb2336caf7cb_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_eb2336caf7cb_11, and_assoc]
example : (check_eb2336caf7cb_11 true true true true true, check_eb2336caf7cb_11 true true true true false, check_eb2336caf7cb_11 false true true true true) =
    (true, false, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第十二条　出租汽车客运车辆应当符合下列条件：
（一）车辆技术性能完好，尾气排放等符合国家和地方规定的标准；
（二）车辆设施依照国家和地方有关规范配置；
（三）车顶安装出租汽车标志灯；
（四）外观颜色和服务标志的样式符合市交通部门的规定；
（五）安装符合规定要求的计价器及无线调度报警装置，张贴价格标签和监督电话号码；
（六）车容整洁卫生，运营标志完好、证牌齐全；
（七）新投入或更新的出租汽车，应当是出厂新车；
（八）法律、法规规定的其他条件。
全部条件 · 「出租汽车客运车辆应当符合下列条件：」
-/
def check_eb2336caf7cb_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_eb2336caf7cb_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_eb2336caf7cb_12 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_eb2336caf7cb_12, and_assoc]
example : (check_eb2336caf7cb_12 true true true true true true true true, check_eb2336caf7cb_12 true true true true true true true false, check_eb2336caf7cb_12 false true true true true true true true) =
    (true, false, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第十九条　从事出租汽车客运驾驶服务，应当具备下列条件：
（一）有依法取得的相应的准驾机动车驾驶证，有3年以上驾龄，3年内无重大以上交通责任事故记录；
（二）男性年龄在60周岁以下，女性年龄在55周岁以下，初中毕业以上文化程度，身体健康；
（三）经培训考试合格；
（四）被吊销出租汽车客运资格证的驾驶员，从吊销之日起已经满5年。
从事出租汽车驾驶业务，应当向市交通部门申请出租汽车驾驶员客运资格证。市交通部门应当自收到申请之日起20日内，对符合前款规定条件的申请人核发出租汽车驾驶员客运资格证；不予核发的，应当书面通知申请人并说明理由。
日数余量 · 「自收到申请之日起20日内」
-/
def check_eb2336caf7cb_19 := remaining .day 20
theorem rule_eb2336caf7cb_19 (used : Nat) :
    (∃ r : Int, check_eb2336caf7cb_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_eb2336caf7cb_19 .day 19, check_eb2336caf7cb_19 .day 20, check_eb2336caf7cb_19 .day 21, check_eb2336caf7cb_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第三十八条　市交通部门和公交客运管理机构应当建立健全投诉受理制度。对出租汽车运营过程中违反本条例行为的投诉，市交通部门和公交客运管理机构的工作人员应当及时到现场调查处理；不能到现场调查处理的，应当说明理由，并记录投诉事项。
市交通部门和公交客运管理机构对乘客、驾驶员和经营者的投诉应当自受理之日起10日内调查处理完毕；情况复杂的，经单位负责人批准可延长10日。依法应当由其他部门调查处理的，及时移送其他部门。
出租汽车驾驶员违反本条例有关规定被投诉后，驾驶员及其所属出租汽车经营企业或者个体工商户经营者应当在市交通部门规定的期限内到市公交客运管理机构接受查询。
对超过标准收费、故意绕道行驶、中途甩客、违反规定拒载等行为的投诉，市公交客运管理机构查实后对投诉人给予奖励。
日数余量 · 「自受理之日起10日内」
-/
def check_eb2336caf7cb_38 := remaining .day 10
theorem rule_eb2336caf7cb_38 (used : Nat) :
    (∃ r : Int, check_eb2336caf7cb_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eb2336caf7cb_38 .day 9, check_eb2336caf7cb_38 .day 10, check_eb2336caf7cb_38 .day 11, check_eb2336caf7cb_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十条　违反本条例第九条规定，无出租汽车经营资格证、车辆运营证从事出租汽车客运经营活动的，由市公交客运管理机构责令停止经营，没收违法所得，按每辆车处以5000元以上3万元以下的罚款。
违反本条例第九条规定，无驾驶员客运资格证从事出租汽车客运活动的，由市公交客运管理机构责令改正，处以400元以上2000元以下罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_eb2336caf7cb_40 := inBand 500000 3000000
theorem rule_eb2336caf7cb_40 (fen : Nat) :
    check_eb2336caf7cb_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_eb2336caf7cb_40 499999, check_eb2336caf7cb_40 500000, check_eb2336caf7cb_40 3000000, check_eb2336caf7cb_40 3000001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十一条　取得出租汽车经营资格证的经营者有下列情形之一的，由市公交客运管理机构责令停止违法行为，没收违法所得，处以1万元以上5万元以下罚款；情节严重的，由市交通部门吊销出租汽车经营资格证和车辆运营证：
（一）违反本条例第十七条规定，利用出租汽车客运经营权，以一次性卖断或者分期卖断、收取风险抵押金和运营收入保证金等方式牟取暴利的；
（二）违反本条例第二十四条规定，转让、出租、出借出租汽车经营资格证或车辆运营证的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_eb2336caf7cb_41 := inBand 1000000 5000000
theorem rule_eb2336caf7cb_41 (fen : Nat) :
    check_eb2336caf7cb_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eb2336caf7cb_41 999999, check_eb2336caf7cb_41 1000000, check_eb2336caf7cb_41 5000000, check_eb2336caf7cb_41 5000001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十二条　违反本条例第二十三条第二款规定，非本市出租汽车从事起点和终点均在本市行政区域内的客运活动的，由市公交客运管理机构责令停止经营，按每辆车处以1000元以上5000元以下的罚款；载客进入本市行政区域，乘客下车后显示空车待租标志或者重新载客的，由市公交客运管理机构责令改正，处以400元以上2000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_eb2336caf7cb_42 := inBand 100000 500000
theorem rule_eb2336caf7cb_42 (fen : Nat) :
    check_eb2336caf7cb_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eb2336caf7cb_42 99999, check_eb2336caf7cb_42 100000, check_eb2336caf7cb_42 500000, check_eb2336caf7cb_42 500001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十三条　经营者或驾驶员违反本条例第二十四条规定，出租、出借驾驶员客运资格证，或者将出租汽车交给无驾驶员客运资格证的人员从事客运经营活动的，由市公交客运管理机构责令改正，处以400元以上2000元以下罚款；情节严重的，由市交通部门吊销有关证件。
罚款区间 · 「400元以上2000元以下罚款」
-/
def check_eb2336caf7cb_43 := inBand 40000 200000
theorem rule_eb2336caf7cb_43 (fen : Nat) :
    check_eb2336caf7cb_43 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_eb2336caf7cb_43 39999, check_eb2336caf7cb_43 40000, check_eb2336caf7cb_43 200000, check_eb2336caf7cb_43 200001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十四条　违反本条例规定，经营者有下列情形之一的，由市公交客运管理机构责令改正，并按照以下规定给予处罚：
（一）违反本条例第二十二条规定，未经批准擅自停业、歇业或者终止经营的，处以1万元以上5万元以下罚款；情节严重的，由市交通部门吊销其出租汽车经营资格证。发生工商登记变更等事项而未向市交通部门申请办理变更、注销手续的，处以600元以上3000元以下罚款；
（二）违反本条例第二十五条第（一）、（四）、（五）、（七）、（八）项规定从事经营活动的，处以200元以上1000元以下罚款；
（三）违反本条例第二十五条第（二）、（六）项规定的，处以1000元以上5000元以下罚款；情节严重的，处以5000元以上2万元以下的罚款，并可由市交通部门吊销其出租汽车经营资格证、车辆运营证。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_eb2336caf7cb_44 := inBand 1000000 5000000
theorem rule_eb2336caf7cb_44 (fen : Nat) :
    check_eb2336caf7cb_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eb2336caf7cb_44 999999, check_eb2336caf7cb_44 1000000, check_eb2336caf7cb_44 5000000, check_eb2336caf7cb_44 5000001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十五条　驾驶员违反本条例第二十一条规定，或者违反本条例第二十七条第一款第（一）、（三）、（六）、（七）、（九）项规定的，由市公交客运管理机构处以400元以上2000元以下罚款；情节严重的，由市交通部门吊销其客运资格证。违反本条例第二十七条第一款其他规定，或者违反本条例第三十二条规定不配合监督检查的，由市公交客运管理机构处以100元以上500元以下的罚款。
驾驶员在营运过程中出现服务质量事件的，由市公交客运管理机构暂扣客运资格证，重新培训考核直至合格。
罚款区间 · 「400元以上2000元以下罚款」
-/
def check_eb2336caf7cb_45 := inBand 40000 200000
theorem rule_eb2336caf7cb_45 (fen : Nat) :
    check_eb2336caf7cb_45 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_eb2336caf7cb_45 39999, check_eb2336caf7cb_45 40000, check_eb2336caf7cb_45 200000, check_eb2336caf7cb_45 200001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第四十六条　违反本条例第三十六条规定，乘客不遵守有关乘车规定的，由市公交客运管理机构责令改正，可以处以50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_eb2336caf7cb_46 := inBand 5000 20000
theorem rule_eb2336caf7cb_46 (fen : Nat) :
    check_eb2336caf7cb_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_eb2336caf7cb_46 4999, check_eb2336caf7cb_46 5000, check_eb2336caf7cb_46 20000, check_eb2336caf7cb_46 20001) =
    (false, true, true, false) := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第五十一条　违反本条例第二十九条第一项规定，损坏或者擅自迁移、拆除历史建筑的，由综合行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，综合行政执法部门可以指定有能力的单位代为恢复或者补救，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_606fdc3be4c2_51 := inBand 20000000 50000000
theorem rule_606fdc3be4c2_51 (fen : Nat) :
    check_606fdc3be4c2_51 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_606fdc3be4c2_51 19999999, check_606fdc3be4c2_51 20000000, check_606fdc3be4c2_51 50000000, check_606fdc3be4c2_51 50000001) =
    (false, true, true, false) := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第五十二条　在历史文化街区保护范围内从事下列活动，对历史文化街区的传统格局、历史风貌或者历史建筑构成破坏性影响的，由综合行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，综合行政执法部门可以指定有能力的单位代为恢复或者补救，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）改变园林绿地、河湖水系等自然状态的活动；
（二）在核心保护范围内进行影视摄制或者举办展览、演艺、游乐等大型群众性活动；
（三）其他影响历史文化街区传统格局、历史风貌或者历史建筑的活动。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_606fdc3be4c2_52 := inBand 5000000 10000000
theorem rule_606fdc3be4c2_52 (fen : Nat) :
    check_606fdc3be4c2_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_606fdc3be4c2_52 4999999, check_606fdc3be4c2_52 5000000, check_606fdc3be4c2_52 10000000, check_606fdc3be4c2_52 10000001) =
    (false, true, true, false) := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第五十三条　违反本条例第二十九条第二项、第三十一条规定，有下列行为之一的，由综合行政执法部门按照下列规定给予处罚：
（一）安装影响历史建筑使用寿命的设备的，责令限期拆除；逾期未拆除的，对单位处以五万元以上十万元以下罚款，对个人处以二万元以上五万元以下罚款。
（二）未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，综合行政执法部门可以指定有能力的单位代为恢复或者补救，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_606fdc3be4c2_53 := inBand 5000000 10000000
theorem rule_606fdc3be4c2_53 (fen : Nat) :
    check_606fdc3be4c2_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_606fdc3be4c2_53 4999999, check_606fdc3be4c2_53 5000000, check_606fdc3be4c2_53 10000000, check_606fdc3be4c2_53 10000001) =
    (false, true, true, false) := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第五十四条　违反本条例第二十九条第三项规定，在历史建筑及其附属建筑设施内修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的，由综合行政执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，综合行政执法部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_606fdc3be4c2_54 := inBand 50000000 100000000
theorem rule_606fdc3be4c2_54 (fen : Nat) :
    check_606fdc3be4c2_54 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_606fdc3be4c2_54 49999999, check_606fdc3be4c2_54 50000000, check_606fdc3be4c2_54 100000000, check_606fdc3be4c2_54 100000001) =
    (false, true, true, false) := by decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文
第二十五条　违反本规定第十四条第（一）项、第（二）项、第（三）项、第（六）项、第十九条第一款、第二十条规定的，由市古树名木行政主管部门责令限期改正，可以并处500元以上1000元以下罚款；情节严重，造成名木和一级保护古树严重损伤或死亡的，每株处5万元以上15万元以下罚款；造成二级保护古树严重损伤或死亡的，每株处3万元以上5万元以下罚款；造成古树后续资源严重损伤或死亡的，每株处5000元以上3万元以下罚款。
违反本规定第十四条第（四）项、第（五）项规定的，由市古树名木行政主管部门责令恢复原状，并处200元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_d1ddec3364b8_25 := inBand 50000 100000
theorem rule_d1ddec3364b8_25 (fen : Nat) :
    check_d1ddec3364b8_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d1ddec3364b8_25 49999, check_d1ddec3364b8_25 50000, check_d1ddec3364b8_25 100000, check_d1ddec3364b8_25 100001) =
    (false, true, true, false) := by decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文
第二十六条　违反本规定第十五条规定的，由市古树名木行政主管部门按下列规定予以处罚：
（一）砍伐名木或一级保护古树的，每株处15万元以上25万元以下罚款；砍伐二级保护古树的，每株处5万元以上15万元以下罚款；砍伐古树后续资源的，每株处以1万元以上5万元以下罚款；
（二）擅自移植名木或一级保护古树的，以砍伐论处；擅自移植二级保护古树的，每株处1万元以上5万元以下罚款；擅自移植古树后续资源的，每株处5000元以上1万元以下罚款；擅自移植二级保护古树和古树后续资源造成树木死亡的，以砍伐论处；
（三）转让、买卖古树名木和古树后续资源的，没收违法所得，并处以违法所得3倍以上5倍以下罚款。
罚款区间 · 「15万元以上25万元以下罚款」
-/
def check_d1ddec3364b8_26 := inBand 15000000 25000000
theorem rule_d1ddec3364b8_26 (fen : Nat) :
    check_d1ddec3364b8_26 fen = true ↔ 15000000 ≤ fen ∧ fen - 15000000 ≤ 10000000 :=
  offset_iff 15000000 25000000 fen (by decide)
example : (check_d1ddec3364b8_26 14999999, check_d1ddec3364b8_26 15000000, check_d1ddec3364b8_26 25000000, check_d1ddec3364b8_26 25000001) =
    (false, true, true, false) := by decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文
第二十七条　违反本规定第十八条规定的，由市古树名木行政主管部门责令其限期改正，逾期不改正的，处5000元以上2万元以下的罚款；不具备相应专业资质的单位从事古树名木和古树后续资源移植或者养护的，没收其违法所得，并处违法所得1倍以上5倍以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_d1ddec3364b8_27 := inBand 500000 2000000
theorem rule_d1ddec3364b8_27 (fen : Nat) :
    check_d1ddec3364b8_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d1ddec3364b8_27 499999, check_d1ddec3364b8_27 500000, check_d1ddec3364b8_27 2000000, check_d1ddec3364b8_27 2000001) =
    (false, true, true, false) := by decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文
第二十二条　违反本办法规定，因特殊需要必须连续施工作业，建设单位未按照规定公告附近居民的，由生态环境行政主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c6b1965e2153_22 := inBand 500000 5000000
theorem rule_c6b1965e2153_22 (fen : Nat) :
    check_c6b1965e2153_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c6b1965e2153_22 499999, check_c6b1965e2153_22 500000, check_c6b1965e2153_22 5000000, check_c6b1965e2153_22 5000001) =
    (false, true, true, false) := by decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文
第二十三条　违反本办法规定，有下列行为之一，由市场监督管理行政主管部门、综合行政执法部门按照职责责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业：
（一）超过噪声排放标准排放社会生活噪声的；
（二）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c6b1965e2153_23 := inBand 500000 5000000
theorem rule_c6b1965e2153_23 (fen : Nat) :
    check_c6b1965e2153_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c6b1965e2153_23 499999, check_c6b1965e2153_23 500000, check_c6b1965e2153_23 5000000, check_c6b1965e2153_23 5000001) =
    (false, true, true, false) := by decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文
第二十四条　违反本办法规定，有下列行为之一，由综合行政执法部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在噪声敏感建筑物集中区域使用高音广播喇叭的；
（二）在街道、广场、公园、公共绿地等公共场所组织或者开展娱乐、聚会、广场舞、体育锻炼等活动，未遵守公共场所相关规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量的；
（三）对已竣工交付使用的建筑物进行室内装修活动，未按照规定在限定的作业时间内进行，或者未采取有效措施造成噪声污染的。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c6b1965e2153_24 := inBand 20000 100000
theorem rule_c6b1965e2153_24 (fen : Nat) :
    check_c6b1965e2153_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c6b1965e2153_24 19999, check_c6b1965e2153_24 20000, check_c6b1965e2153_24 100000, check_c6b1965e2153_24 100001) =
    (false, true, true, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第十条　城乡规划经批准后30日内，组织编制机关应当依法在相关网站、主要新闻媒体进行公布。法律、行政法规规定不得公开的内容除外。
日数余量 · 「30日内」
-/
def check_bfbbf9ab7d58_10 := remaining .day 30
theorem rule_bfbbf9ab7d58_10 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bfbbf9ab7d58_10 .day 29, check_bfbbf9ab7d58_10 .day 30, check_bfbbf9ab7d58_10 .day 31, check_bfbbf9ab7d58_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第十三条　主城区以外的国有农（林）场总体规划，由其所在区城乡规划主管部门会同国有农（林）场组织编制，经区人民政府审查同意后报市人民政府审批，批准后30日内报市人民代表大会常务委员会备案。
前款规定以外经国家、省人民政府批准的特定地区的总体规划，由市人民政府组织编制，报省人民政府审批；经市人民政府批准的特定地区的总体规划，由市城乡规划主管部门组织编制，报市人民政府审批。法律、法规另有规定的，从其规定。
日数余量 · 「30日内」
-/
def check_bfbbf9ab7d58_13 := remaining .day 30
theorem rule_bfbbf9ab7d58_13 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bfbbf9ab7d58_13 .day 29, check_bfbbf9ab7d58_13 .day 30, check_bfbbf9ab7d58_13 .day 31, check_bfbbf9ab7d58_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第十六条　交通、给排水、电力、通信、绿地、水利水系、燃气等各类专项规划由市城乡规划主管部门组织编制，或者由有关专业主管部门会同市城乡规划主管部门组织编制，报市人民政府审批后纳入城市总体规划，经批准后30日内报市人民代表大会常务委员会备案。
专项规划的编制成果应当达到作为控制性详细规划直接编制依据的深度要求。
日数余量 · 「30日内」
-/
def check_bfbbf9ab7d58_16 := remaining .day 30
theorem rule_bfbbf9ab7d58_16 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bfbbf9ab7d58_16 .day 29, check_bfbbf9ab7d58_16 .day 30, check_bfbbf9ab7d58_16 .day 31, check_bfbbf9ab7d58_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第二十条　城市中心区、重要景观地带、大型公共服务设施、大型公园绿地及广场周边、城市主干道两侧、特定地区（不含国有农场、林场）等重要地块的修建性详细规划，由市城乡规划主管部门组织编制，报市人民政府审定；主城区外的镇、国有农（林）场的修建性详细规划，由区城乡规划主管部门组织编制，报区人民政府审定，经批准后20日内报市城乡规划主管部门备案；其他的修建性详细规划由市、区城乡规划主管部门根据管理权限审定。法律、法规另有规定的，从其规定。
建设单位应当对用地规模4公顷以上的建设项目编制修建性详细规划。建设项目位于主城区内的，报市城乡规划主管部门审定；位于主城区以外的，报区城乡规划主管部门审定。法律、法规另有规定的，从其规定。
日数余量 · 「20日内」
-/
def check_bfbbf9ab7d58_20 := remaining .day 20
theorem rule_bfbbf9ab7d58_20 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bfbbf9ab7d58_20 .day 19, check_bfbbf9ab7d58_20 .day 20, check_bfbbf9ab7d58_20 .day 21, check_bfbbf9ab7d58_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第三十四条　城乡规划主管部门在受理以划拨方式提供国有土地使用权的建设项目选址或者建设用地规划行政许可申请后，对符合规划的，应当在20个工作日内核发建设项目选址意见书、建设用地规划许可证。对不符合规划的，不予核发建设项目选址意见书、建设用地规划许可证，并书面说明理由。
工作日数余量 · 「20个工作日内」
-/
def check_bfbbf9ab7d58_34 := remaining .workday 20
theorem rule_bfbbf9ab7d58_34 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfbbf9ab7d58_34 .workday 19, check_bfbbf9ab7d58_34 .workday 20, check_bfbbf9ab7d58_34 .workday 21, check_bfbbf9ab7d58_34 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第三十五条　以出让方式提供国有土地使用权的，在国有土地使用权出让前，土地行政主管部门应当函请城乡规划主管部门出具用地规划条件，城乡规划主管部门应当依据控制性详细规划，提出出让地块的规划条件，作为国有土地使用权出让合同的组成部分。未确定规划条件的地块，不得出让国有土地使用权。
以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持建设项目的批准、核准、备案文件和国有土地使用权出让合同、现状地形图等材料，向市、区城乡规划主管部门申领建设用地规划许可证。市、区城乡规划主管部门应当在20个工作日内核发建设用地规划许可证；不予核发的，应当书面说明理由。
工作日数余量 · 「20个工作日内」
-/
def check_bfbbf9ab7d58_35 := remaining .workday 20
theorem rule_bfbbf9ab7d58_35 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfbbf9ab7d58_35 .workday 19, check_bfbbf9ab7d58_35 .workday 20, check_bfbbf9ab7d58_35 .workday 21, check_bfbbf9ab7d58_35 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第三十六条　规划条件未纳入国有土地使用权出让合同的，或者在签订国有土地使用权出让合同时擅自改变城乡规划主管部门提供的规划条件的，该园有土地使用权出让合同无效；对未取得建设用地规划许可证的建设单位批准用地的，由市人民政府撤销有关批准文件；占用土地的，应当及时退回；给当事人造成损失的，应当依法给予赔偿。
本条例实施前已取得国有上地使用权而未取得规划条件和建设用地规划许可证的，建设单位或者个人应当持国有土地使用权证或者相关权属证明文件等有关材料，向市、区城乡规划主管部门申请核定规划条件，市、区城乡规划主管部门应当根据控制性详细规划进行审查，并按照下列规定办理：
（一）国有土地使用权证或者相关权属证明文件登记的用途与控制性详细规划相符的条件。建设单位或者个人可以持规划条件等有关材料申请建设工程规划许可证。
（二）国有土地使用权证或者相关权属证明文件登记的用途与控制性详细规划不相符，建设单位或者个人提出申请并同意按控制性详细规划确定的用途进行建设的，城乡规划主管部门应当根据控制性详细规划核定规划条件，并核发建设用地规划许可证，建设单位或者个人应当持建设用地规划许可证和规划条件，向土地行政主管部门申请办理变更土地用途的有关手续。
（三）国有土地使用权证或者相关权属证明文件登记的用途与控制性详细规划不相符，建设单位或者个人不同意或者不能按控制性详细规划确定的用途进行建设的，城乡规划主管部门不得核定规划条件，不得核发建设用地规划许可证，市人民政府撤回有关批准文件，并依法给予补偿。
本条例实施前已取得的国有土地使用权的规划条件与新的控制性详细规划所要求的规划条件不一致的，建设单位或者个人应当向市，区城乡规划主管部门申请重新核定规划条件，并按照新的规划条件申请建设工程规划许可证。城乡规划主管部门应当在20个工作日内重新核定规划条件。
工作日数余量 · 「20个工作日内」
-/
def check_bfbbf9ab7d58_36 := remaining .workday 20
theorem rule_bfbbf9ab7d58_36 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfbbf9ab7d58_36 .workday 19, check_bfbbf9ab7d58_36 .workday 20, check_bfbbf9ab7d58_36 .workday 21, check_bfbbf9ab7d58_36 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第四十四条　建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：
（一）使用土地的有关证明文件；
（二）城乡规划主管部门审定的建设工程设计方案；
（三）初步设计图纸；
（四）法律、法规、规章规定的其他材料。
市、区城乡规划主管部门应当在20个工作日进行审核，对符合条件的，核发建设工程规划许可证；不符合条件的，不予核发建设工程规划许可证，并书面说明理由。
本条第一款第（二）项建设工程设计方案的审定按照下列程序办理：
（一）建设单位或者个人持土地使用权证、地形图（含规划信息）等有关材料向市、区城乡规划主管部门申领建设工程规划设计要点，市、区城乡规划主管部门应当在10个工作日内提出建设工程规划设计要点；
（二）建设单位或者个人按照建设工程规划设计要点制定建设工程设计方案，报市、区城乡规划主管部门审查；市、区城乡规划主管部门应当在20个工作日审查完毕，对符合建设工程规划设计要点的，出具建设工程设计方案审定通知书；对不符合建设工程规划设计要点的，下达建设工程设计方案修改通知书，并书面说明理由；
（三）城乡规划主管部门在审定建设工程设计方案前，可以组织专家对建设工程设计方案进行论证、评审和向社会公示。
本条第一款第（四）项法律、法规、规章规定的其他材料，由建设单位或者个人在取得城乡规划主管部门出具的建设工程设计方案审定通知书后，向有关行政主管部门申请办理。
工作日数余量 · 「10个工作日内」
-/
def check_bfbbf9ab7d58_44 := remaining .workday 10
theorem rule_bfbbf9ab7d58_44 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_bfbbf9ab7d58_44 .workday 9, check_bfbbf9ab7d58_44 .workday 10, check_bfbbf9ab7d58_44 .workday 11, check_bfbbf9ab7d58_44 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第四十五条　在主城区以外的镇、村庄规划区（不含特定地区）内使用集体所有的土地进行镇企业、村公共设施和公益事业以及农村居民集中住宅楼建设的，建设单位或个人应当持建设工程设计方案和项目批准、核准、备案文件等材料向镇人民政府提出申请，由镇人民政府审查同意后，报区城乡规划主管部门核发乡村建设规划许可证。
镇人民政府、区城乡规划主管部门在受理乡村建设规划行政许可申请后，对符合规划的，应当在20个工作日内核发乡村建设规划许可证，对不符合规划的，不予核发乡村建设规划许可证，并书面说明理由。
在主城区以外的镇、村庄规划区内使用原有宅基地建设农村村民住宅的规划管理，按照省人民政府的规定执行。
工作日数余量 · 「20个工作日内」
-/
def check_bfbbf9ab7d58_45 := remaining .workday 20
theorem rule_bfbbf9ab7d58_45 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfbbf9ab7d58_45 .workday 19, check_bfbbf9ab7d58_45 .workday 20, check_bfbbf9ab7d58_45 .workday 21, check_bfbbf9ab7d58_45 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第五十条　单位或者个人因公益事业和基础设施建设等需要进行临时建设的，应当向城乡规划主管部门申请临时建设工程规划许可证。
城乡规划主管部门应当在20个工作日内进行审核，对符合条件的，核发临时建设工程规划许可证；不符合条件的，不予核发临时建设工程规划许可证，并书面说明理由。
市、区城乡规划主管部门核发临时建设工程规划许可证的权限，按照本条例第四十三条的规定执行。
工作日数余量 · 「20个工作日内」
-/
def check_bfbbf9ab7d58_50 := remaining .workday 20
theorem rule_bfbbf9ab7d58_50 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfbbf9ab7d58_50 .workday 19, check_bfbbf9ab7d58_50 .workday 20, check_bfbbf9ab7d58_50 .workday 21, check_bfbbf9ab7d58_50 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第五十三条　城乡规划主管部门应当在建设工程放线、±0.00标高、主体封顶时，对是否符合规划条件和建设工程规划许可证的要求予以规划核验。
建设工程基础轴线放线时，建设单位或者个人应书面通知建设工程规划许可证或者乡村建设规划许可证的发放机关，许可证发放机关应当自接到书面申请之日起7个工作日对放线情况进行现场核验；未经核验的，建设单位或者个人不得开挖基础。
建设工程竣工后，建设单位或者个人应当持建设工程竣工测绘报告等材料，向建设工程规划许可证或者乡村建设规划许可证的发放机关申请办理竣工规划核实手续。许可证发放机关应当自受理申请之日起20个工作日内，对符合建设工程规划许可证或者乡村建设规划许可证的，出具建设工程竣工规划核实证明；不符合的，出具未通过建设工程竣工规划核实的书面处理意见。
工作日数余量 · 「自受理申请之日起20个工作日内」
-/
def check_bfbbf9ab7d58_53 := remaining .workday 20
theorem rule_bfbbf9ab7d58_53 (used : Nat) :
    (∃ r : Int, check_bfbbf9ab7d58_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfbbf9ab7d58_53 .workday 19, check_bfbbf9ab7d58_53 .workday 20, check_bfbbf9ab7d58_53 .workday 21, check_bfbbf9ab7d58_53 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第五十九条　有下列情形之一的，组织编制机关方可修改各类总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院或者省、市人民政府批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）各类总体规划的审批机关认为应当修改规划的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关方可修改各类总体规划：」
-/
def check_bfbbf9ab7d58_59 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bfbbf9ab7d58_59 (x1 x2 x3 x4 x5 : Bool) :
    check_bfbbf9ab7d58_59 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bfbbf9ab7d58_59, and_assoc]
example : (check_bfbbf9ab7d58_59 false false false false false, check_bfbbf9ab7d58_59 false false false false true, check_bfbbf9ab7d58_59 true false false false false) =
    (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第六十一条　有下列情形之一的，组织编制机关方可对控制性详细规划进行修改：
（一）总体规划修改对用地布局和功能产生重大影响的；
（二）实施国家、省、市重点工程需要修改的；
（三）实施市重点基础设施和公共服务设施、防灾减灾工程等民生工程建设需要修改的。
任一情形 · 「有下列情形之一的，组织编制机关方可对控制性详细规划进行修改：」
-/
def check_bfbbf9ab7d58_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bfbbf9ab7d58_61 (x1 x2 x3 : Bool) :
    check_bfbbf9ab7d58_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bfbbf9ab7d58_61, and_assoc]
example : (check_bfbbf9ab7d58_61 false false false, check_bfbbf9ab7d58_61 false false true, check_bfbbf9ab7d58_61 true false false) =
    (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第六十三条　有下列情形之一的，组织编制机关方可对修建性详细规划、建设工程设计方案总平面图进行修改：
（一）因控制性详细规划修改，致使无法按照修建性详细规划、建设工程设计方案总平面图建设的；
（二）因文物保护、地质灾害和其他涉及公共利益原因，致使无法按照修建性详细规划、建设工程设计方案总平面图进行建设的；
（三）在不改变控制性详细规划强制性内容的前提下，确需修改修建性详细规划、建设工程设计方案总平面图的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关方可对修建性详细规划、建设工程设计方案总平面图进行修改：」
-/
def check_bfbbf9ab7d58_63 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bfbbf9ab7d58_63 (x1 x2 x3 : Bool) :
    check_bfbbf9ab7d58_63 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bfbbf9ab7d58_63, and_assoc]
example : (check_bfbbf9ab7d58_63 false false false, check_bfbbf9ab7d58_63 false false true, check_bfbbf9ab7d58_63 true false false) =
    (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第七十六条　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处以建设工程造价5％以上10％以下的罚款，按控制性详细规划要求和规划条件，补办相应规划手续；无法采取改正措施消除规划实施影响的，限期拆除，不能拆除的，没收建筑实物或者违法建筑的全部销售收入，可并处以建设工程造价10％以下的罚款。
有下列情形之一的，均属无法采取改正措施消除规划实施影响的违法建设：
（一）已经构成改变城市规划确定的上地使用性质的；
（二）侵占城市水源地或者对城市水源地构成污染威胁的；
（三）侵占现有的或者城市规划确定保留的城市公共绿地，文物保护区、市政基础州地和其他公共活动场所的；
（四）对城市风景旅游区的环境构成直接影响的；
（五）侵占经城市规划确定的城市道路控制红线或者直接影响城市道路交通的；
（六）对机场、铁路的正常运行构成直接影响的；
（七）对城市电讯广播通道构成直接影响的；
（八）对城市消防安全、防洪防汛等构成直接影响的；
（九）侵占城市高压供电走廊或者压占城市地下管线的；
（十）在近期建设规划确定的控制区范围和市、区人民政府确定的旧城改建区域内擅自进行建设的；
（十一）有其他违反城乡规划的情况，后果严重、不拆除难以补救的；
（十二）对违法建筑部分拆除会影响建筑整体结构安全的。
任一情形 · 「有下列情形之一的，均属无法采取改正措施消除规划实施影响的违法建设：」
-/
def check_bfbbf9ab7d58_76 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_bfbbf9ab7d58_76 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_bfbbf9ab7d58_76 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_bfbbf9ab7d58_76, and_assoc]
example : (check_bfbbf9ab7d58_76 false false false false false false false false false false false false, check_bfbbf9ab7d58_76 false false false false false false false false false false false true, check_bfbbf9ab7d58_76 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第七十七条　建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价1倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物，构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价1倍以下的罚款：」
-/
def check_bfbbf9ab7d58_77 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bfbbf9ab7d58_77 (x1 x2 x3 : Bool) :
    check_bfbbf9ab7d58_77 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bfbbf9ab7d58_77, and_assoc]
example : (check_bfbbf9ab7d58_77 false false false, check_bfbbf9ab7d58_77 false false true, check_bfbbf9ab7d58_77 true false false) =
    (false, true, true) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第七十九条　违反本条例规定，未通知城乡规划主管部门到现场核验基础轴线放线、±0.00标高、主体封顶情况或者核验不合格擅自建设的，由城乡规划主管部门责令停止施工，补办相关手续，并处以1万元以上2万元以下的罚款。
罚款区间 · 「1万元以上2万元以下的罚款」
-/
def check_bfbbf9ab7d58_79 := inBand 1000000 2000000
theorem rule_bfbbf9ab7d58_79 (fen : Nat) :
    check_bfbbf9ab7d58_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_bfbbf9ab7d58_79 999999, check_bfbbf9ab7d58_79 1000000, check_bfbbf9ab7d58_79 2000000, check_bfbbf9ab7d58_79 2000001) =
    (false, true, true, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第八十条　违反本条例规定，擅自改变现状建（构）筑物使用性质的，由城乡规划主管部门责令限期改正；逾期不改正的，每逾期一日按改变使用性质部分的建筑面积处以每平方米10元罚款。
违反本条例规定，擅自变更建筑物外立面造型或者色彩的，由城乡规划主管部门责令限期改正，并处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_bfbbf9ab7d58_80 := inBand 1000000 5000000
theorem rule_bfbbf9ab7d58_80 (fen : Nat) :
    check_bfbbf9ab7d58_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bfbbf9ab7d58_80 999999, check_bfbbf9ab7d58_80 1000000, check_bfbbf9ab7d58_80 5000000, check_bfbbf9ab7d58_80 5000001) =
    (false, true, true, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第八十一条　违反本条例规定，未在项目建设现场设置或者不按照许可内容设置建设工程规划许可公示牌的，由城乡规划主管部门责令限期改正，逾期不改正的，处以5000元以上1万元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_bfbbf9ab7d58_81 := inBand 500000 1000000
theorem rule_bfbbf9ab7d58_81 (fen : Nat) :
    check_bfbbf9ab7d58_81 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_bfbbf9ab7d58_81 499999, check_bfbbf9ab7d58_81 500000, check_bfbbf9ab7d58_81 1000000, check_bfbbf9ab7d58_81 1000001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第十三条　有下列情形之一的，建设单位应当按照规划的要求配套建设公交客运服务设施，并与主体工程同时投入使用：
（一）新建改建或者扩建机场、火车站、长途汽车站、客运码头、大型商业区等客流集散的公共场所；
（二）新建改建或者扩建文化、卫生、体育、娱乐等大型公共设施。
任一情形 · 「有下列情形之一的，建设单位应当按照规划的要求配套建设公交客运服务设施，并与主体工程同时投入使用：」
-/
def check_11d0d8697cc2_13 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_11d0d8697cc2_13 (x1 x2 : Bool) :
    check_11d0d8697cc2_13 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_11d0d8697cc2_13]
example : (check_11d0d8697cc2_13 false false, check_11d0d8697cc2_13 false true, check_11d0d8697cc2_13 true false) =
    (false, true, true) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第二十四条　《公交客运线路特许经营协议》应当载明下列事项：
（一）运营线路、站点、首末班车时间、发车间隔、车型及车辆数量、运价标准；
（二）线路经营权期限；
（三）各项运营服务指标；
（四）主管部门应当履行的职责；
（五）协议的变更和终止；
（六）违约责任；
（七）双方约定的其他事项。
本条例施行前已获准从事公交客运线路经营但没有办理线路经营权手续的经营者，应当在本条例施行后60日内到市交通部门补办城市公交客运线路经营权手续，并补签公交客运线路特许经营协议。逾期不办理的视为自动放弃其线路经营权。
日数余量 · 「60日内」
-/
def check_11d0d8697cc2_24 := remaining .day 60
theorem rule_11d0d8697cc2_24 (used : Nat) :
    (∃ r : Int, check_11d0d8697cc2_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_11d0d8697cc2_24 .day 59, check_11d0d8697cc2_24 .day 60, check_11d0d8697cc2_24 .day 61, check_11d0d8697cc2_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第四十二条　市公交客运管理机构和经营者应当建立投诉受理制度，接受乘客的投诉，并在20日内调查处理完毕，将结果告知投诉人。市交通部门应当定期核查投诉处理情况。
日数余量 · 「20日内」
-/
def check_11d0d8697cc2_42 := remaining .day 20
theorem rule_11d0d8697cc2_42 (used : Nat) :
    (∃ r : Int, check_11d0d8697cc2_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_11d0d8697cc2_42 .day 19, check_11d0d8697cc2_42 .day 20, check_11d0d8697cc2_42 .day 21, check_11d0d8697cc2_42 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第四十五条　违反本条例第十一条第二款和第十九条规定的，由市交通部门责令改正，并处以3万元以上8万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「3万元以上8万元以下罚款」
-/
def check_11d0d8697cc2_45 := inBand 3000000 8000000
theorem rule_11d0d8697cc2_45 (fen : Nat) :
    check_11d0d8697cc2_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 5000000 :=
  offset_iff 3000000 8000000 fen (by decide)
example : (check_11d0d8697cc2_45 2999999, check_11d0d8697cc2_45 3000000, check_11d0d8697cc2_45 8000000, check_11d0d8697cc2_45 8000001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第四十六条　违反本条例第十八条规定，利用站牌、候车亭、客运车辆等发布广告信息，不符合广告管理法律、法规规定的，由市交通部门移交有关部门依法处理；覆盖站牌标识和车辆运营标识，或者妨碍乘客观察进站车辆视线及车辆行驶安全视线的，由市公交客运管理机构责令限期改正，逾期不改正的处以500元以上3000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_11d0d8697cc2_46 := inBand 50000 300000
theorem rule_11d0d8697cc2_46 (fen : Nat) :
    check_11d0d8697cc2_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_11d0d8697cc2_46 49999, check_11d0d8697cc2_46 50000, check_11d0d8697cc2_46 300000, check_11d0d8697cc2_46 300001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第四十七条　违反本条例第二十条规定，未取得公交客运线路经营许可证擅自从事公交客运线路经营活动的，由市公交客运管理机构责令停止经营，没收违法所得，并处以10万元以上20万元以下的罚款。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_11d0d8697cc2_47 := inBand 10000000 20000000
theorem rule_11d0d8697cc2_47 (fen : Nat) :
    check_11d0d8697cc2_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_11d0d8697cc2_47 9999999, check_11d0d8697cc2_47 10000000, check_11d0d8697cc2_47 20000000, check_11d0d8697cc2_47 20000001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第四十八条　取得公交客运线路经营许可证的经营者，违反本条例第二十六条第一款规定，有下列情形之一的，由市公交客运管理机构责令停止违法行为，没收违法所得，并处以1万元以上3万元以下的罚款；情节严重的，由市交通部门吊销公交客运线路经营许可证及相应的车辆运营证：
（一）转让、出租其公交客运线路经营许可证的；
（二）将公交客运线路经营权以单车承包、带车挂靠等方式发包、分包给其他单位或者个人经营的。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_11d0d8697cc2_48 := inBand 1000000 3000000
theorem rule_11d0d8697cc2_48 (fen : Nat) :
    check_11d0d8697cc2_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_11d0d8697cc2_48 999999, check_11d0d8697cc2_48 1000000, check_11d0d8697cc2_48 3000000, check_11d0d8697cc2_48 3000001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第四十九条　经营者违反本条例第二十九条第一款、第三十条第（一）项、第三十七条和第三十八规定，有下列情形之一的，由市公交客运管理机构责令改正，并处以1万元以上3万元以下的罚款；情节严重的，由市交通部门吊销公交客运线路经营许可证及相应的车辆运营证：
（一）未按照核准的线路、站点、车型、班次（车数）及时间运营的；
（二）运营车辆技术性能和设施等不符合有关标准的；
（三）抢险救灾或者其他特殊情况时不服从市交通部门对车辆的统一调度，组织疏运的；
（四）未经批准擅自停业、歇业的。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_11d0d8697cc2_49 := inBand 1000000 3000000
theorem rule_11d0d8697cc2_49 (fen : Nat) :
    check_11d0d8697cc2_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_11d0d8697cc2_49 999999, check_11d0d8697cc2_49 1000000, check_11d0d8697cc2_49 3000000, check_11d0d8697cc2_49 3000001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第五十条　驾驶员、乘务员违反本条例第三十一条规定的，由市公交客运管理机构责令改正，情节严重的，由市交通部门吊销其客运服务资格证，并对经营者处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_11d0d8697cc2_50 := inBand 100000 300000
theorem rule_11d0d8697cc2_50 (fen : Nat) :
    check_11d0d8697cc2_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_11d0d8697cc2_50 99999, check_11d0d8697cc2_50 100000, check_11d0d8697cc2_50 300000, check_11d0d8697cc2_50 300001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第五十一条　违反本条例第三十二条规定，驾驶员、乘务员未按照物价部门核定的收费标准计收车费的，按照有关价格管理法律、法规规定处理；未使用税务部门统一监制车票的，由市公交客运管理机构责令改正，并对经营者处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_11d0d8697cc2_51 := inBand 100000 300000
theorem rule_11d0d8697cc2_51 (fen : Nat) :
    check_11d0d8697cc2_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_11d0d8697cc2_51 99999, check_11d0d8697cc2_51 100000, check_11d0d8697cc2_51 300000, check_11d0d8697cc2_51 300001) =
    (false, true, true, false) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第五十二条　违反本条例第三十条第（二）项至第（七）项、第三十三条第二款和第三十四条规定的，由市公交客运管理机构责令改正，并对经营者处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def check_11d0d8697cc2_52 := inBand 100000 300000
theorem rule_11d0d8697cc2_52 (fen : Nat) :
    check_11d0d8697cc2_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_11d0d8697cc2_52 99999, check_11d0d8697cc2_52 100000, check_11d0d8697cc2_52 300000, check_11d0d8697cc2_52 300001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第七条　市城市容貌行政主管部门应当会同市自然资源和规划、发展和改革、住房和城乡建设、公安、水务、生态环境等有关行政主管部门，编制城市户外广告设施、景观照明、专业洗车场、临时停车场等专项规划，报市人民政府批准后实施。
市城市容貌行政主管部门应当根据相关城市规划以及国家和本省的现行有关标准，结合本市实际制定本市的城市容貌标准，报市人民政府批准后实施。
各类专项规划和城市容貌标准应当在市人民政府批准后三十日内向社会公布，接受公众监督。
日数余量 · 「三十日内」
-/
def check_383742da7f32_7 := remaining .day 30
theorem rule_383742da7f32_7 (used : Nat) :
    (∃ r : Int, check_383742da7f32_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_383742da7f32_7 .day 29, check_383742da7f32_7 .day 30, check_383742da7f32_7 .day 31, check_383742da7f32_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第八条　城市新区开发、旧城区更新改造需要新建、扩建、改建建筑物、构筑物的，应当保持本地风貌，体现海口特色。建筑物、构筑物的造型、色彩应当与所在区域环境相协调。
任何单位和个人不得擅自变更经批准的建筑物、构筑物外立面造型、色彩，确需变更的，应当报原批准机关批准。擅自变更建筑物外立面造型或者色彩的，由综合行政执法部门责令限期改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_383742da7f32_8 := inBand 1000000 5000000
theorem rule_383742da7f32_8 (fen : Nat) :
    check_383742da7f32_8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_383742da7f32_8 999999, check_383742da7f32_8 1000000, check_383742da7f32_8 5000000, check_383742da7f32_8 5000001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第九条　快速路、主干路、次干路，高铁沿线和市人民政府确定的重点区域的临街建筑物外立面设置、安装门窗、空调外机和遮阳篷以及其他改变外立面行为的，应当保证安全、美观，不得违反有关城市设计的要求。违反规定的，由综合行政执法部门责令限期改正，处四百元以上二千元以下的罚款；逾期未改正的，依法强制改造或者拆除，所需费用由违法行为人承担。
快速路、主干路、次干路，高铁沿线和市人民政府确定的重点区域的建筑物、构筑物的外立面和其他设施应当保持整洁、完好，并按规定定期清洗、粉刷和修饰；出现残损、脱落、褪色等情形，影响城市容貌的，应当及时修补或者装饰、装修。违反规定的，由综合行政执法部门责令限期改正，处四百元以上二千元以下的罚款。
快速路、主干路、次干路，高铁沿线和市人民政府确定的重点区域的临街建筑物的窗外、阳台外和屋顶，不得晾晒、吊挂和堆放物品。违反规定的，由综合行政执法部门责令限期改正，处六十元以上三百元以下的罚款。
重点区域的范围由市城市容貌行政主管部门会同有关行政部门提出意见，报市人民政府批准后向社会公布。
罚款区间 · 「六十元以上三百元以下的罚款」
-/
def check_383742da7f32_9 := inBand 6000 30000
theorem rule_383742da7f32_9 (fen : Nat) :
    check_383742da7f32_9 fen = true ↔ 6000 ≤ fen ∧ fen - 6000 ≤ 24000 :=
  offset_iff 6000 30000 fen (by decide)
example : (check_383742da7f32_9 5999, check_383742da7f32_9 6000, check_383742da7f32_9 30000, check_383742da7f32_9 30001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十一条　禁止在城市道路两侧及其他公共场所的树木和护栏、路牌、电线杆等设施上吊挂、晾晒物品。违反规定的，由综合行政执法部门责令改正，处六十元以上三百元以下的罚款。
罚款区间 · 「六十元以上三百元以下的罚款」
-/
def check_383742da7f32_11 := inBand 6000 30000
theorem rule_383742da7f32_11 (fen : Nat) :
    check_383742da7f32_11 fen = true ↔ 6000 ≤ fen ∧ fen - 6000 ≤ 24000 :=
  offset_iff 6000 30000 fen (by decide)
example : (check_383742da7f32_11 5999, check_383742da7f32_11 6000, check_383742da7f32_11 30000, check_383742da7f32_11 30001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十三条　任何单位和个人不得擅自占用城市道路、桥梁、地下通道以及其他公共场所设摊经营、兜售物品。违反规定的，由综合行政执法部门责令改正；拒不改正的，处一百元以上五百元以下的罚款，并可对违法行为人的物品、工具实施扣押。
除特色街区的管理按专项规划实施外，主干路、次干路、广场周边和市人民政府确定的重点区域临街商店的经营者不得超出其经营店的门、窗进行店外经营。违反规定的，由综合行政执法部门责令改正，处六十元以上三百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_383742da7f32_13 := inBand 10000 50000
theorem rule_383742da7f32_13 (fen : Nat) :
    check_383742da7f32_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_383742da7f32_13 9999, check_383742da7f32_13 10000, check_383742da7f32_13 50000, check_383742da7f32_13 50001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十四条　散发各类广告和宣传品，不得影响城市容貌。禁止在机动车道散发广告和宣传品。散发各类广告和宣传品影响城市容貌的，由综合行政执法部门责令行为人停止散发行为，及时清理被丢弃的广告和宣传品，并可处二十元以上五十元以下的罚款。在机动车道散发广告和宣传品的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等法律法规的规定予以处罚。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_383742da7f32_14 := inBand 2000 5000
theorem rule_383742da7f32_14 (fen : Nat) :
    check_383742da7f32_14 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_383742da7f32_14 1999, check_383742da7f32_14 2000, check_383742da7f32_14 5000, check_383742da7f32_14 5001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十五条　城市容貌行政主管部门应当根据实际需要，在特定的地点设置公共广告宣传栏，方便市民依法有序张贴小广告。
禁止在城市道路、建筑物、构筑物、设施上乱涂写、乱刻画、乱张贴；禁止擅自利用建筑物阳台、门窗等发布广告信息。违反规定的，由综合行政执法部门责令清除，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_383742da7f32_15 := inBand 20000 200000
theorem rule_383742da7f32_15 (fen : Nat) :
    check_383742da7f32_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_383742da7f32_15 19999, check_383742da7f32_15 20000, check_383742da7f32_15 200000, check_383742da7f32_15 200001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十六条　任何单位和个人不得在街道两侧和公共场地堆放物料。因建设工程等特殊情形，需要临时堆放物料的，应当经城市容貌行政主管部门批准；影响道路交通安全和通行的，城市容貌行政主管部门在批准前还应当征得公安机关交通管理部门的同意。建设项目竣工后，应当及时清除留存的物料，恢复原状。
违反前款规定堆放物料的，由综合行政执法部门责令改正；逾期不改正的，处四百元以上二千元以下的罚款。
罚款区间 · 「四百元以上二千元以下的罚款」
-/
def check_383742da7f32_16 := inBand 40000 200000
theorem rule_383742da7f32_16 (fen : Nat) :
    check_383742da7f32_16 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_383742da7f32_16 39999, check_383742da7f32_16 40000, check_383742da7f32_16 200000, check_383742da7f32_16 200001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十七条　因举办商业、公益性宣传活动等特殊需要，在街道两侧和公共场地搭建临时构筑物或者其他设施的，应当经城市容貌行政主管部门同意后，按照有关规定办理审批手续，并按照批准的时间、地段以及规格等要求设置。
未经城市容貌行政主管部门批准，擅自在街道两侧和公共场地搭建临时构筑物或者其他设施，影响城市容貌的，由综合行政执法部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_383742da7f32_17 := inBand 200000 1000000
theorem rule_383742da7f32_17 (fen : Nat) :
    check_383742da7f32_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_383742da7f32_17 199999, check_383742da7f32_17 200000, check_383742da7f32_17 1000000, check_383742da7f32_17 1000001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十八条　户外设置物应当内容健康、文字规范、外形美观、安全牢固。设置人或者管理人应当加强对户外设置物的日常维护管理，保持外型美观、安全牢固，对破损、污浊、腐蚀、陈旧或者图案、文字显示不全的，应当及时整修、清洗、更换；对有安全隐患的，应当加固或者拆除；在潮汛、台风或者暴雨期间，应当加强对户外设置物的安全检查。违反规定的，由综合行政执法部门责令改正，处四百元以上二千元以下的罚款。
本条所称的户外设置物，是指利用户外场所、空间和设施等设置的广告设施、单位指示牌、门面招牌、电子显示牌（屏）及书报亭、保安亭、收费亭，宣传栏、公告栏、阅报栏、画廊等设置物。
罚款区间 · 「四百元以上二千元以下的罚款」
-/
def check_383742da7f32_18 := inBand 40000 200000
theorem rule_383742da7f32_18 (fen : Nat) :
    check_383742da7f32_18 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_383742da7f32_18 39999, check_383742da7f32_18 40000, check_383742da7f32_18 200000, check_383742da7f32_18 200001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第十九条　候车亭应当保持完整、美观，顶棚内外无污迹；座位保持完好、清洁，亭内无垃圾杂物；广告灯箱表面保持明亮，灯光效果均匀；站台及周边环境保持整洁。
违反前款规定的，由综合行政执法部门责令设置人或者管理人限期改正，处四百元以上二千元以下的罚款。
罚款区间 · 「四百元以上二千元以下的罚款」
-/
def check_383742da7f32_19 := inBand 40000 200000
theorem rule_383742da7f32_19 (fen : Nat) :
    check_383742da7f32_19 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_383742da7f32_19 39999, check_383742da7f32_19 40000, check_383742da7f32_19 200000, check_383742da7f32_19 200001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十一条　垃圾收集容器、垃圾收集站、垃圾转运站、垃圾分类屋（亭）、公共厕所等环境卫生公共设施应当保持完好、整洁，不得影响城市容貌。
违反前款规定，导致环境卫生公共设施无法正常使用或者影响城市容貌的，由综合行政执法部门责令设置人或者管理人限期改正；逾期不改正的，可处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_383742da7f32_21 := inBand 100000 500000
theorem rule_383742da7f32_21 (fen : Nat) :
    check_383742da7f32_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_383742da7f32_21 99999, check_383742da7f32_21 100000, check_383742da7f32_21 500000, check_383742da7f32_21 500001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十三条　设置大型户外广告设施应当符合下列条件：
（一）符合户外广告设施专项规划；
（二）符合大型户外广告设施设置技术规范；
（三）符合道路交通安全的要求，不遮挡道路交通设施，不影响交通视线；
（四）法律、法规规定的其他条件。
全部条件 · 「设置大型户外广告设施应当符合下列条件：」
-/
def check_383742da7f32_23 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_383742da7f32_23 (x1 x2 x3 x4 : Bool) :
    check_383742da7f32_23 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_383742da7f32_23, and_assoc]
example : (check_383742da7f32_23 true true true true, check_383742da7f32_23 true true true false, check_383742da7f32_23 false true true true) =
    (true, false, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十五条　城市容貌行政主管部门应当自收到设置大型户外广告设施申请之日起十五个工作日内进行审查，对符合条件的决定予以批准，向申请人颁发大型户外广告设施设置许可证；不符合条件的不予批准，并向申请人书面说明理由。
城市容貌行政主管部门在批准大型户外广告设施设置申请前，应当征求自然资源和规划、公安机关交通管理等部门的意见。
大型户外广告设施设置许可期限最高不得超过八年。除利用公共资源设置大型户外广告设施的设置期限届满应当重新通过招标、拍卖等公平竞争的方式设置外，其他大型户外广告设施设置期限届满，需要继续设置的，设置人应当于期限届满三十日前向城市容貌行政主管部门申请延期。
工作日数余量 · 「自收到设置大型户外广告设施申请之日起十五个工作日内」
-/
def check_383742da7f32_25 := remaining .workday 15
theorem rule_383742da7f32_25 (used : Nat) :
    (∃ r : Int, check_383742da7f32_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_383742da7f32_25 .workday 14, check_383742da7f32_25 .workday 15, check_383742da7f32_25 .workday 16, check_383742da7f32_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十六条　未经许可擅自设置大型户外广告设施的，由综合行政执法部门责令限期拆除，并处二万元以上十万元以下的罚款；逾期不拆除的，依法强制拆除。未按照许可的规定设置大型户外广告设施的，由综合行政执法部门责令限期改正，处一万元以上五万元以下的罚款；逾期不改正的，责令限期拆除；逾期不拆除的，依法强制拆除。
大型户外广告设施设置期限届满未经依法批准延期的，设置人应当自行拆除所设置的大型户外广告设施；未自行拆除的，由综合行政执法部门责令限期拆除，并处六千元以上三万元以下的罚款；逾期不拆除的，依法强制拆除。
因城市规划调整需要拆除大型户外广告设施的，设置人应当自行拆除，城市容貌行政主管部门依法对设置人给予补偿。未自行拆除的，由综合行政执法部门责令限期拆除；逾期不拆除的，依法强制拆除。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_383742da7f32_26 := inBand 2000000 10000000
theorem rule_383742da7f32_26 (fen : Nat) :
    check_383742da7f32_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_383742da7f32_26 1999999, check_383742da7f32_26 2000000, check_383742da7f32_26 10000000, check_383742da7f32_26 10000001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十八条　本市城市景观照明规划区域内的建筑物、构筑物、公共设施、道路、公共场所的产权人或者管理人应当根据景观照明专项规划的要求和城市容貌标准设置景观照明设施。违反规定的，由综合行政执法部门责令限期改正；逾期不改正的，处四千元以上一万元以下的罚款。
前款所称的城市景观照明，是指在公共场所、公共设施、建筑物、构筑物等处设置的美化城市夜间景观的装饰性照明。
景观照明设施的产权人或者管理人应当根据城市容貌行政主管部门的要求，在规定的时间内启闭景观照明设施，保持景观照明效果符合城市容貌标准。
违反前款规定的，由综合行政执法部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
市人民政府对景观照明设施的建设和使用应当给予适当的经费补贴。
罚款区间 · 「四千元以上一万元以下的罚款」
-/
def check_383742da7f32_28 := inBand 400000 1000000
theorem rule_383742da7f32_28 (fen : Nat) :
    check_383742da7f32_28 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 600000 :=
  offset_iff 400000 1000000 fen (by decide)
example : (check_383742da7f32_28 399999, check_383742da7f32_28 400000, check_383742da7f32_28 1000000, check_383742da7f32_28 1000001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十九条　任何单位和个人不得擅自移建、拆除景观照明设施。投入使用的景观照明设施，由产权人或者管理人负责日常维护管理，保持功能完好。违反规定的，由综合行政执法部门责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_383742da7f32_29 := inBand 200000 1000000
theorem rule_383742da7f32_29 (fen : Nat) :
    check_383742da7f32_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_383742da7f32_29 199999, check_383742da7f32_29 200000, check_383742da7f32_29 1000000, check_383742da7f32_29 1000001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第三十一条　开设专业洗车场应当符合城市容貌标准，并遵守下列规定：
（一）保持洗车场整洁，在作业范围外四周设置截水沟，防止洗车废水、废油等流入洗车场之外的路面，污染周边环境；
（二）设置沉淀池沉淀、收集污泥等固体废弃物，并及时清运；
（三）洗车工具和设施按照规定摆放整齐，不沿街晾晒脚垫、擦布等洗车用品；
（四）不得占用城市道路的机动车道、非机动车道和人行道进行经营活动。
违反前款第一项、第二项规定导致污水、废油外流的，由综合行政执法部门责令改正，处四百元以上二千元以下的罚款；违反前款第三项、第四项规定的，由综合行政执法部门责令改正，处六十元以上三百元以下的罚款。
罚款区间 · 「四百元以上二千元以下的罚款」
-/
def check_383742da7f32_31 := inBand 40000 200000
theorem rule_383742da7f32_31 (fen : Nat) :
    check_383742da7f32_31 fen = true ↔ 40000 ≤ fen ∧ fen - 40000 ≤ 160000 :=
  offset_iff 40000 200000 fen (by decide)
example : (check_383742da7f32_31 39999, check_383742da7f32_31 40000, check_383742da7f32_31 200000, check_383742da7f32_31 200001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第三十二条　运输建筑垃圾、砂石、泥浆、生活垃圾和其他散体、流体物质的车辆，应当采取密闭和覆盖等措施防止物料泄露、遗撒。违反规定的，由综合行政执法部门责令改正，处二千元以上二万元以下的罚款，拒不改正的，车辆不得上道路行驶；造成所运载的物料泄露、遗撒，污染城市道路的，按照《中华人民共和国固体废物污染环境防治法》《海南省生活垃圾管理条例》等规定处理。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_383742da7f32_32 := inBand 200000 2000000
theorem rule_383742da7f32_32 (fen : Nat) :
    check_383742da7f32_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_383742da7f32_32 199999, check_383742da7f32_32 200000, check_383742da7f32_32 2000000, check_383742da7f32_32 2000001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第三十四条　单位或者个人擅自占用人行道路、公共场所划定临时停车场或者停车泊位的，由综合行政执法部门责令改正，处一千元以上五千元以下的罚款。
违反规定在道路人行道上停放车辆，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，由市公安机关交通管理部门依法予以处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_383742da7f32_34 := inBand 100000 500000
theorem rule_383742da7f32_34 (fen : Nat) :
    check_383742da7f32_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_383742da7f32_34 99999, check_383742da7f32_34 100000, check_383742da7f32_34 500000, check_383742da7f32_34 500001) =
    (false, true, true, false) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第二十一条　综合执法部门在证据可能灭失或者以后难以取得的情况下，经综合执法部门负责人批准，可以先行登记保存或者依法办理证据保全。
实施先行登记保存，应当当场制作清单，经当事人和综合执法部门签名或者盖章后交付当事人。清单应当载明下列事项：
（一）当事人姓名或者名称、地址；
（二）先行登记保存的物品的名称、种类、规格、数量和完好程度；
（三）综合执法部门的名称、印章和日期。
对先行登记保存的证据，综合执法部门应当在七日内作出处理决定，逾期不作出处理决定的，先行登记保存措施自动解除。
日数余量 · 「七日内」
-/
def check_d98fb19957b8_21 := remaining .day 7
theorem rule_d98fb19957b8_21 (used : Nat) :
    (∃ r : Int, check_d98fb19957b8_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d98fb19957b8_21 .day 6, check_d98fb19957b8_21 .day 7, check_d98fb19957b8_21 .day 8, check_d98fb19957b8_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第二十五条　先行登记保存、查封、扣押措施解除的，综合执法部门应当立即通知当事人及时认领；无法通知的，应当在综合执法部门的网站和公告栏公告。通知或者公告领回的期限届满，当事人未领回的，综合执法部门应当定期发布招领公告，当事人应当在发布招领公告之日起六十日内领回。因逾期未领回所造成的损失，由当事人承担。
已将鲜活物品或者其他不易保管的财物拍卖或者变卖的，退还拍卖或者变卖所得款项。变卖价格明显低于市场价格，给当事人造成损失的，应当给予补偿。
日数余量 · 「六十日内」
-/
def check_d98fb19957b8_25 := remaining .day 60
theorem rule_d98fb19957b8_25 (used : Nat) :
    (∃ r : Int, check_d98fb19957b8_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_d98fb19957b8_25 .day 59, check_d98fb19957b8_25 .day 60, check_d98fb19957b8_25 .day 61, check_d98fb19957b8_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第三十条　综合执法部门和有关行政管理部门应当建立健全信息共享机制，相互通报下列行政管理信息：
（一）有关行政管理部门实施涉及综合执法范围内的行政许可事项和监督管理的相关信息；
（二）综合执法部门实施行政处罚的情况和在执法中发现应当告知有关行政管理部门的信息；
（三）城市管理中的专项整治行动；
（四）其他需要共享的相关信息。
前款第（一）项和第（二）项行政管理信息的通报应当在信息获取或者具体行政行为结束后的三日内完成。
日数余量 · 「三日内」
-/
def check_d98fb19957b8_30 := remaining .day 3
theorem rule_d98fb19957b8_30 (used : Nat) :
    (∃ r : Int, check_d98fb19957b8_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d98fb19957b8_30 .day 2, check_d98fb19957b8_30 .day 3, check_d98fb19957b8_30 .day 4, check_d98fb19957b8_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第四十五条　公民、法人或者其他组织妨碍综合执法人员依法执行职务，有下列情形之一的，由公安部门依照《中华人民共和国治安管理处罚法》的有关规定处理，构成犯罪的，依法追究刑事责任：
（一）以暴力、威胁方法妨碍综合执法人员依法执行职务的；
（二）阻碍执法车辆通行或者破坏执法车辆和执法设备的；
（三）扰乱公共秩序或者办公秩序，致使综合执法工作不能正常进行的；
（四）对综合执法人员及其亲属进行威胁、侮辱、殴打或者打击报复的；
（五）其他妨碍综合执法人员依法执行职务的情形。
任一情形 · 「公民、法人或者其他组织妨碍综合执法人员依法执行职务，有下列情形之一的，由公安部门依照《中华人民共和国治安管理处罚法》的有关规定处理，构成犯罪的，依法追究刑事责任：」
-/
def check_d98fb19957b8_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d98fb19957b8_45 (x1 x2 x3 x4 x5 : Bool) :
    check_d98fb19957b8_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d98fb19957b8_45, and_assoc]
example : (check_d98fb19957b8_45 false false false false false, check_d98fb19957b8_45 false false false false true, check_d98fb19957b8_45 true false false false false) =
    (false, true, true) := by decide

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文
第八条　市规划行政主管部门应当会同市园林绿化、土地、林业等行政主管部门根据已批准的绿地系统规划，对已建成的各类绿地和规划预留绿地划定绿线，报市人民政府批准，并自批准之日起30个工作日内报市人大常委会备案。
依法划定并经市人民政府批准的城市绿线应当向社会公布，接受社会监督。
工作日数余量 · 「自批准之日起30个工作日内」
-/
def check_478a8727bc8a_8 := remaining .workday 30
theorem rule_478a8727bc8a_8 (used : Nat) :
    (∃ r : Int, check_478a8727bc8a_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_478a8727bc8a_8 .workday 29, check_478a8727bc8a_8 .workday 30, check_478a8727bc8a_8 .workday 31, check_478a8727bc8a_8 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文
第十三条　任何单位和个人不得擅自调整城市绿线。
前款所称城市绿线的调整，是指因减少绿地面积、改变绿地使用性质或者占用绿地等情形致使城市绿地发生变化，城市绿线需要重新划定的行为。
因公共服务设施、市政基础设施建设等特殊情形，确需调整城市绿线的，按照下列规定审批：
（一）属于一级保护绿地的，由市人民政府提出调整议案，报市人大常委会审议决定；
（二）属于二级保护绿地的，由市园林绿化行政主管部门会同市规划行政主管部门作出审核意见，报市人民政府批准，并自批准之日起30个工作日内报市人大常委会备案；
（三）属于三级保护绿地的，应当报经市园林绿化行政主管部门审查同意，由市规划行政主管部门审核批准。其中，竣工验收前申请调整的，由建设单位提出，调整标准根据建设工程规划许可证确定的绿地率和市园林绿化行政主管部门竣工验收合格的附属绿化工程现状确定；竣工验收后申请调整的，由产权单位或者业主委员会提出，涉及居住区的，报批前还应当经本小区业主大会同意。
根据城乡规划管理的需要，依法修改城市总体规划、详细规划涉及的城市绿线调整，依照城乡规划法律，法规的规定执行。
工作日数余量 · 「自批准之日起30个工作日内」
-/
def check_478a8727bc8a_13 := remaining .workday 30
theorem rule_478a8727bc8a_13 (used : Nat) :
    (∃ r : Int, check_478a8727bc8a_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_478a8727bc8a_13 .workday 29, check_478a8727bc8a_13 .workday 30, check_478a8727bc8a_13 .workday 31, check_478a8727bc8a_13 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文
第二十四条　违反本办法第十九条规定，在城市绿线范围内擅自进行拦河截溪、取土采石、设置垃圾堆场、排放污水以及其他对生态环境构成破坏的活动的，由市园林绿化行政主管部门责令限期改正，恢复原状，并处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_478a8727bc8a_24 := inBand 1000000 3000000
theorem rule_478a8727bc8a_24 (fen : Nat) :
    check_478a8727bc8a_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_478a8727bc8a_24 999999, check_478a8727bc8a_24 1000000, check_478a8727bc8a_24 3000000, check_478a8727bc8a_24 3000001) =
    (false, true, true, false) := by decide

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文
第二十二条　本办法自2018年1月1日起施行。
施行日 · 「本办法自2018年1月1日起施行。」
-/
def check_4d59b310d134_22 := reached 20180101
theorem rule_4d59b310d134_22 (d : Nat) (h : check_4d59b310d134_22 d) (later : Nat) (le : d ≤ later) :
    check_4d59b310d134_22 later := reached_later h le
example : ¬ check_4d59b310d134_22 20171231 ∧ check_4d59b310d134_22 20180101 := by
  unfold check_4d59b310d134_22 reached
  decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第二十七条　严格限制砍伐树木。树木有下列情形之一的，经批准可以砍伐：
（一）已经死亡的；
（二）危及公共安全和人身安全的；
（三）妨碍交通或者危及市政及其他设施安全的；
（四）发生检疫性病虫害或者其他严重病虫害的；
（五）因抚育或者更新改造需要且无移植价值的；
（六）建设工程项目用地范围内无法保留且无移植价值的；
（七）其他特殊原因的。
任一情形 · 「树木有下列情形之一的，经批准可以砍伐：」
-/
def check_3b0caa63b752_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3b0caa63b752_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3b0caa63b752_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3b0caa63b752_27, and_assoc]
example : (check_3b0caa63b752_27 false false false false false false false, check_3b0caa63b752_27 false false false false false false true, check_3b0caa63b752_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第三十条　禁止下列损坏城市绿化及其设施的行为：
（一）偷盗、践踏、损毁树木花草；
（二）擅自在树木上悬挂或者张贴广告；
（三）在树木上晾晒、吊挂物品或者拉设管线、包裹装饰；
（四）在绿地、树池内倾倒垃圾、有害废渣废水、油类或者堆放杂物；
（五）在绿地内建设建筑物和构筑物；
（六）在绿地内取土或者焚烧；
（七）违反规划在绿地内设置各类摊点；
（八）损坏喷灌、座凳、雕塑、护栏等园林绿化设施及绿地内的其他附属设施；
（九）在绿地上停放车辆；
（十）在绿地和道路两侧绿化带内私囤苗木、种植蔬菜及其他农作物；
（十一）其他危害绿化或者绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_3b0caa63b752_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_3b0caa63b752_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_3b0caa63b752_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_3b0caa63b752_30, and_assoc]
example : (check_3b0caa63b752_30 false false false false false false false false false false false, check_3b0caa63b752_30 false false false false false false false false false false true, check_3b0caa63b752_30 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第三十一条　居住区内的树木生长影响居民采光、通风和居住安全，居民提出修剪请求的，绿地养护管理单位应当在三个工作日内组织修剪。
电力、电讯、建筑、燃气、市政、交通等管理部门因施工、维护管线安全使用或者保证道路交通安全等原因需要修剪树木的，可以向园林绿化行政主管部门提出修剪请求，园林绿化行政主管部门应当在五个工作日内组织修剪。
因不可抗力原因致使树木倾倒危及公共安全的，有关单位可以先行修剪树木或者采取其他处理措施，但应当在二十四小时内向园林绿化行政主管部门和绿地养护管理单位报告。采取砍伐、移植处理措施的，应当在三个工作日内向园林绿化行政主管部门补办审批手续。
工作日数余量 · 「五个工作日内」
-/
def check_3b0caa63b752_31 := remaining .workday 5
theorem rule_3b0caa63b752_31 (used : Nat) :
    (∃ r : Int, check_3b0caa63b752_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3b0caa63b752_31 .workday 4, check_3b0caa63b752_31 .workday 5, check_3b0caa63b752_31 .workday 6, check_3b0caa63b752_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第三十九条　违反本条例第十三条规定，建设工程项目竣工验收时未达到核定的绿地率标准的，由综合行政执法部门责令限期改正，并按照不足绿地面积数处每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_3b0caa63b752_39 := inBand 50000 100000
theorem rule_3b0caa63b752_39 (fen : Nat) :
    check_3b0caa63b752_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3b0caa63b752_39 49999, check_3b0caa63b752_39 50000, check_3b0caa63b752_39 100000, check_3b0caa63b752_39 100001) =
    (false, true, true, false) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第四十一条　违反本条例第二十二条、第二十三条规定，非法占用城镇绿地的，或者虽经批准临时占用绿地但逾期未退还的，由综合行政执法部门责令限期退还，恢复原状，并按照临时占用绿地面积处每日每平方米五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_3b0caa63b752_41 := inBand 5000 10000
theorem rule_3b0caa63b752_41 (fen : Nat) :
    check_3b0caa63b752_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_3b0caa63b752_41 4999, check_3b0caa63b752_41 5000, check_3b0caa63b752_41 10000, check_3b0caa63b752_41 10001) =
    (false, true, true, false) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第四十四条　违反本条例第三十条第一项、第八项规定，偷盗、践踏、损毁树木花草，或者损坏城镇园林绿化设施及绿地内其他附属设施的，由综合行政执法部门责令停止侵害、恢复原状，处该树木花草或者设施价值三倍的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第二项规定，擅自在树木上悬挂或者张贴广告的，由综合行政执法部门责令停止侵害、恢复原状，每处处五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第七项规定，违反规划在绿地内设置各类摊点的，由综合行政执法部门责令停止侵害、恢复原状，处五百元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第九项规定，在绿地上停放车辆的，由综合行政执法部门责令改正，处五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十条第十项规定，在绿地和道路两侧绿化带内私囤苗木、种植蔬菜及其他农作物的，由综合行政执法部门责令停止侵害、恢复原状，处五百元以上一千元以下的罚款；情节严重或者屡教不改的，处一千元以上二千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_3b0caa63b752_44 := inBand 50000 500000
theorem rule_3b0caa63b752_44 (fen : Nat) :
    check_3b0caa63b752_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3b0caa63b752_44 49999, check_3b0caa63b752_44 50000, check_3b0caa63b752_44 500000, check_3b0caa63b752_44 500001) =
    (false, true, true, false) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第四十五条　违反本条例第三十一条第二款、第三款规定，擅自修剪树木或者未在规定时间内向园林绿化行政主管部门和绿地养护管理单位报告的，由综合行政执法部门予以警告，可并处一千元以上五千元以下的罚款；采取砍伐、移植处理措施未按照规定补办审批手续的，按照本条例擅自砍伐、移植树木的规定处罚；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_3b0caa63b752_45 := inBand 100000 500000
theorem rule_3b0caa63b752_45 (fen : Nat) :
    check_3b0caa63b752_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3b0caa63b752_45 99999, check_3b0caa63b752_45 100000, check_3b0caa63b752_45 500000, check_3b0caa63b752_45 500001) =
    (false, true, true, false) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第四十六条　违反本条例第三十三条规定，绿地植物受损或死亡，建设和养护责任人未及时修护、补种或者更换的，由综合行政执法部门责令限期改正；逾期不改的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_3b0caa63b752_46 := inBand 20000 200000
theorem rule_3b0caa63b752_46 (fen : Nat) :
    check_3b0caa63b752_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3b0caa63b752_46 19999, check_3b0caa63b752_46 20000, check_3b0caa63b752_46 200000, check_3b0caa63b752_46 200001) =
    (false, true, true, false) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第二十八条　在城市道路设施管理范围内，禁止下列行为：
（一）擅自占用或者挖掘城市道路；
（二）擅自建设建筑物、构筑物；
（三）在道路上搅拌水泥、砂浆、混凝土等；
（四）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（五）擅自设置门前台阶、固定坡道及修筑道路出入口；
（六）擅自拆卸、移动窨井盖等城市道路附属设施；
（七）其他非法占用和损坏道路及其附属设施的行为。
禁止行为 · 「在城市道路设施管理范围内，禁止下列行为：」
-/
def check_49e1a0e23cd7_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_49e1a0e23cd7_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_49e1a0e23cd7_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_49e1a0e23cd7_28, and_assoc]
example : (check_49e1a0e23cd7_28 false false false false false false false, check_49e1a0e23cd7_28 false false false false false false true, check_49e1a0e23cd7_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第三十条　因建设工程施工、沿街建筑物（构筑物）维修以及经市或者区人民政府批准举办重大活动等特殊情况需要，确需临时占用城市道路的，应当向城市管理部门提出申请。
申请人应当提交下列材料：
（一）建设工程规划许可证、沿街建筑物房产证或者举办重大活动批准文书等；
（二）最大限度减少对交通影响、保障通行安全的交通组织方案；
（三）施工组织设计方案或者非施工原因需要提交的其他材料。
城市管理部门应当在受理申请之日起二十日内作出批准或者不批准的决定，在法定期限内作出承诺的，其承诺期限为最终期限；不予批准的，应当书面说明理由。影响交通安全的，城市管理部门在批准前，应当征得公安交通管理部门同意。
日数余量 · 「二十日内」
-/
def check_49e1a0e23cd7_30 := remaining .day 20
theorem rule_49e1a0e23cd7_30 (used : Nat) :
    (∃ r : Int, check_49e1a0e23cd7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_49e1a0e23cd7_30 .day 19, check_49e1a0e23cd7_30 .day 20, check_49e1a0e23cd7_30 .day 21, check_49e1a0e23cd7_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第三十一条　因建设工程施工，确需挖掘城市道路的，应当向城市管理部门提出申请，按照规定缴纳道路挖掘修复费，并提供下列材料：
（一）建设工程规划许可证；
（二）施工组织设计方案；
（三）最大限度减少对交通影响、保障通行安全的交通组织方案；
（四）掘路工程修复方案；
（五）施工单位资质证书。
城市管理部门应当自受理申请之日起二十日内作出批准或者不批准的决定，在法定期限内作出承诺的，其承诺期限为最终期限；不予批准的，应当书面说明理由。影响交通安全的，城市管理部门在批准前，应当征得公安交通管理部门同意。
城市管理部门批准挖掘城市道路的，应当予以公开。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_49e1a0e23cd7_31 := remaining .day 20
theorem rule_49e1a0e23cd7_31 (used : Nat) :
    (∃ r : Int, check_49e1a0e23cd7_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_49e1a0e23cd7_31 .day 19, check_49e1a0e23cd7_31 .day 20, check_49e1a0e23cd7_31 .day 21, check_49e1a0e23cd7_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第四十二条　在城市桥涵设施范围内，禁止下列行为：
（一）挖沙取土，倾倒废弃物；
（二）擅自依附桥涵设置管线；
（三）擅自停放车辆，停泊船只，堆放物料；
（四）擅自建设建筑物和构筑物；
（五）履带车、铁轮车或者超重、超高、超长的车辆擅自在桥涵路面上行使；
（六）其他损害、侵占桥涵设施的行为。
禁止行为 · 「在城市桥涵设施范围内，禁止下列行为：」
-/
def check_49e1a0e23cd7_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_49e1a0e23cd7_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_49e1a0e23cd7_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_49e1a0e23cd7_42, and_assoc]
example : (check_49e1a0e23cd7_42 false false false false false false, check_49e1a0e23cd7_42 false false false false false true, check_49e1a0e23cd7_42 true false false false false false) =
    (false, true, true) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第五十条　在城市道路照明设施范围内，禁止下列行为：
（一）擅自拆除、迁移、改动城市道路照明设施；
（二）在城市道路照明设施附近堆放杂物、挖坑取土、搭建建筑物；
（三）擅自在照明灯杆上架设通讯线（缆）或者安置其他设施；
（四）擅自在路灯设施上悬挂广告或者其他挂浮物；
（五）擅自接用、切断路灯电源；
（六）偷盗城市道路照明设施；
（七）故意打、砸城市道路照明设施；
（八）其他损坏、侵占照明设施的行为。
禁止行为 · 「在城市道路照明设施范围内，禁止下列行为：」
-/
def check_49e1a0e23cd7_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_49e1a0e23cd7_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_49e1a0e23cd7_50 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_49e1a0e23cd7_50, and_assoc]
example : (check_49e1a0e23cd7_50 false false false false false false false false, check_49e1a0e23cd7_50 false false false false false false false true, check_49e1a0e23cd7_50 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第五十三条　违反本条例第二十条第二款规定，建设工程竣工验收后，建设单位未按照规定向城建档案管理机构报送建设工程档案的，由城市管理部门或者其他有关部门依照法定职权责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_49e1a0e23cd7_53 := inBand 1000000 10000000
theorem rule_49e1a0e23cd7_53 (fen : Nat) :
    check_49e1a0e23cd7_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_49e1a0e23cd7_53 999999, check_49e1a0e23cd7_53 1000000, check_49e1a0e23cd7_53 10000000, check_49e1a0e23cd7_53 10000001) =
    (false, true, true, false) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第五十四条　违反本条例第二十二条规定，施工单位未履行保修义务或者拖延履行保修义务的，由城市管理部门或者其他有关部门依照法定职权责令改正，处十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_49e1a0e23cd7_54 := inBand 10000000 20000000
theorem rule_49e1a0e23cd7_54 (fen : Nat) :
    check_49e1a0e23cd7_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_49e1a0e23cd7_54 9999999, check_49e1a0e23cd7_54 10000000, check_49e1a0e23cd7_54 20000000, check_49e1a0e23cd7_54 20000001) =
    (false, true, true, false) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第五十六条　违反本条例第二十七条、第二十八条、第三十三条、第三十四条、第四十二条规定，有下列行为之一的，由城市管理部门或者其他有关部门依照法定职权责令限期改正，并处一千元以上二万元以下的罚款；造成损失的，应当依法赔偿损失：
（一）未按照批准的位置、面积、期限占用或者挖掘城市道路，或者需要移动位置、扩大面积、延长时间，未提前办理变更审批手续的；
（二）未在城市道路施工现场设置明显标志和安全防围设施的；
（三）占用城市道路期满或者挖掘城市道路后，未及时清理现场的；
（四）未对设在城市道路上的各种管线的检查井、箱盖或者城市道路附属设施的缺损及时补缺或者修复的；
（五）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路、桥涵路面上行驶的；
（六）紧急抢修埋设在城市道路下的管线，未按照规定补办批准手续的。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_49e1a0e23cd7_56 := inBand 100000 2000000
theorem rule_49e1a0e23cd7_56 (fen : Nat) :
    check_49e1a0e23cd7_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_49e1a0e23cd7_56 99999, check_49e1a0e23cd7_56 100000, check_49e1a0e23cd7_56 2000000, check_49e1a0e23cd7_56 2000001) =
    (false, true, true, false) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第五十七条　违反本条例第二十八条、第三十六条、第三十七条、第四十二条、第四十五条、第五十条规定，有下列行为之一的，由城市管理部门或者其他有关部门依照法定职权责令限期改正，可以处四千元以上二万元以下的罚款；造成损失的，应当依法赔偿损失：
（一）擅自占用、挖掘城市道路的；
（二）擅自在城市道路上、城市桥涵设施范围内建设建筑物、构筑物的；
（三）擅自修筑道路出入口的；
（四）擅自依附城市道路或者桥涵设置管线的；
（五）擅自在城市桥涵或者路灯设施上悬挂广告或者其他悬挂物的。
罚款区间 · 「四千元以上二万元以下的罚款」
-/
def check_49e1a0e23cd7_57 := inBand 400000 2000000
theorem rule_49e1a0e23cd7_57 (fen : Nat) :
    check_49e1a0e23cd7_57 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_49e1a0e23cd7_57 399999, check_49e1a0e23cd7_57 400000, check_49e1a0e23cd7_57 2000000, check_49e1a0e23cd7_57 2000001) =
    (false, true, true, false) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第六十条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_49e1a0e23cd7_60 := reached 20260101
theorem rule_49e1a0e23cd7_60 (d : Nat) (h : check_49e1a0e23cd7_60 d) (later : Nat) (le : d ≤ later) :
    check_49e1a0e23cd7_60 later := reached_later h le
example : ¬ check_49e1a0e23cd7_60 20251231 ∧ check_49e1a0e23cd7_60 20260101 := by
  unfold check_49e1a0e23cd7_60 reached
  decide

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文
第四十四条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_fd2b0c6a2d57_44 := reached 20190701
theorem rule_fd2b0c6a2d57_44 (d : Nat) (h : check_fd2b0c6a2d57_44 d) (later : Nat) (le : d ≤ later) :
    check_fd2b0c6a2d57_44 later := reached_later h le
example : ¬ check_fd2b0c6a2d57_44 20190630 ∧ check_fd2b0c6a2d57_44 20190701 := by
  unfold check_fd2b0c6a2d57_44 reached
  decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第九条　房地产中介服务机构及其分支机构应当自取得营业执照之日起三十日内，持下列材料到市房产行政主管部门备案：
（一）房地产中介服务机构备案申请表；
（二）营业执照副本、机构章程和主要的内部管理制度；
（三）固定经营场所证明（房屋所有权证、已备案的商品房买卖合同或者房屋租赁备案证明等）；
（四）机构法定代表人或者负责人的身份证明及任职文件；
（五）房地产中介服务人员的身份证明、房地产经纪专业人员职业资格证书和登记证书、劳动合同等。
日数余量 · 「自取得营业执照之日起三十日内」
-/
def check_30a32e3b248e_9 := remaining .day 30
theorem rule_30a32e3b248e_9 (used : Nat) :
    (∃ r : Int, check_30a32e3b248e_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_30a32e3b248e_9 .day 29, check_30a32e3b248e_9 .day 30, check_30a32e3b248e_9 .day 31, check_30a32e3b248e_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第十一条　房地产中介服务机构及其分支机构根据本办法第九条、第十条申请备案，符合备案条件的，市房产行政主管部门应当在五个工作日内发给备案证明；对申请材料不齐全的，市房产行政主管部门应当场一次性告知申请人需要补正的全部内容。
市房产行政主管部门应当在政府网站等媒体上公示房地产中介服务机构及其分支机构的备案信息。
工作日数余量 · 「五个工作日内」
-/
def check_30a32e3b248e_11 := remaining .workday 5
theorem rule_30a32e3b248e_11 (used : Nat) :
    (∃ r : Int, check_30a32e3b248e_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_30a32e3b248e_11 .workday 4, check_30a32e3b248e_11 .workday 5, check_30a32e3b248e_11 .workday 6, check_30a32e3b248e_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第十三条　有下列情形之一的，房地产中介服务机构和人员不得提供中介服务：
（一）依法禁止转让或者限制销售的房地产；
（二）未取得房屋预售许可证，或者不符合其他销售条件的商品房；
（三）违法建筑或者不符合房屋安全标准的；
（四）租赁双方或者一方当事人无合法有效身份证明的；
（五）不符合交易条件的保障性住房；
（六）法律、法规等规定禁止提供中介服务的其他情形。
任一情形 · 「有下列情形之一的，房地产中介服务机构和人员不得提供中介服务：」
-/
def check_30a32e3b248e_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_30a32e3b248e_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_30a32e3b248e_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_30a32e3b248e_13, and_assoc]
example : (check_30a32e3b248e_13 false false false false false false, check_30a32e3b248e_13 false false false false false true, check_30a32e3b248e_13 true false false false false false) =
    (false, true, true) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第十七条　网络运营者不得有下列行为：
（一）为不提供真实身份信息的房地产中介服务机构和人员提供发布房源信息服务；
（二）允许不具备发布主体资格、被列入经营异常名录或者严重违法失信名单的房地产中介服务机构和人员发布房源信息。
禁止行为 · 「网络运营者不得有下列行为：」
-/
def check_30a32e3b248e_17 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_30a32e3b248e_17 (x1 x2 : Bool) :
    check_30a32e3b248e_17 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_30a32e3b248e_17]
example : (check_30a32e3b248e_17 false false, check_30a32e3b248e_17 false true, check_30a32e3b248e_17 true false) =
    (false, true, true) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第二十二条　房地产中介服务机构和人员在提供中介服务中不得有下列行为：
（一）索取合同以外的酬金或者其他财物，或者利用工作之便，牟取其他不正当的利益；
（二）同时在两个以上房地产中介服务机构从业；
（三）允许他人以自己的名义从事房地产中介业务；
（四）与一方当事人串通损害另一方当事人利益；
（五）强制提供代办服务；
（六）提供或者与其他机构合作提供违法违规的金融产品和服务；
（七）隐瞒价格信息，从中赚取差价；
（八）以个人名义接受委托，收取费用；
（九）以不正当手段损害其他房地产中介服务机构和人员的信誉、权益；
（十）法律、法规和规章禁止的其他行为。
禁止行为 · 「房地产中介服务机构和人员在提供中介服务中不得有下列行为：」
-/
def check_30a32e3b248e_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_30a32e3b248e_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_30a32e3b248e_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_30a32e3b248e_22, and_assoc]
example : (check_30a32e3b248e_22 false false false false false false false false false false, check_30a32e3b248e_22 false false false false false false false false false true, check_30a32e3b248e_22 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第二十九条　房地产中介服务机构违反本办法第九条、第十条规定，有下列情形之一的，由市房产行政主管部门责令限期改正；逾期不改正的，处以罚款：
（一）取得营业执照后未按规定备案的，处一千元以上五千元以下的罚款；
（二）发生变更事项后未按规定备案的，处四百元以上二千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_30a32e3b248e_29 := inBand 100000 500000
theorem rule_30a32e3b248e_29 (fen : Nat) :
    check_30a32e3b248e_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_30a32e3b248e_29 99999, check_30a32e3b248e_29 100000, check_30a32e3b248e_29 500000, check_30a32e3b248e_29 500001) =
    (false, true, true, false) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第三十条　房地产中介服务机构违反本办法第十二条规定未在经营场所醒目位置公示有关事项的，由市房产行政主管部门责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_30a32e3b248e_30 := inBand 100000 300000
theorem rule_30a32e3b248e_30 (fen : Nat) :
    check_30a32e3b248e_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_30a32e3b248e_30 99999, check_30a32e3b248e_30 100000, check_30a32e3b248e_30 300000, check_30a32e3b248e_30 300001) =
    (false, true, true, false) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第三十一条　房地产中介服务机构和人员违反本办法第十六条规定发布虚假信息的，由市房产行政主管部门责令限期改正，有违法所得的，没收违法所得；对房地产中介服务机构处六千元以上三万元以下的罚款；对房地产中介服务人员处二千元以上一万元以下的罚款。法律、行政法规、省人大及其常委会制定的法规对上述违法行为另有处罚规定的，依照其规定处罚。
罚款区间 · 「六千元以上三万元以下的罚款」
-/
def check_30a32e3b248e_31 := inBand 600000 3000000
theorem rule_30a32e3b248e_31 (fen : Nat) :
    check_30a32e3b248e_31 fen = true ↔ 600000 ≤ fen ∧ fen - 600000 ≤ 2400000 :=
  offset_iff 600000 3000000 fen (by decide)
example : (check_30a32e3b248e_31 599999, check_30a32e3b248e_31 600000, check_30a32e3b248e_31 3000000, check_30a32e3b248e_31 3000001) =
    (false, true, true, false) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第三十二条　房地产中介服务机构和人员违反本办法第二十二条第一项至第七项禁止性规定的，由市房产行政主管部门责令限期改正，有违法所得的，没收违法所得；对房地产中介服务机构处六千元以上三万元以下的罚款，情节严重的，责令停业整顿；对房地产中介服务人员处二千元以上一万元以下的罚款。法律、行政法规、省人大及其常委会制定的法规对上述违法行为另有处罚规定的，依照其规定处罚。
罚款区间 · 「六千元以上三万元以下的罚款」
-/
def check_30a32e3b248e_32 := inBand 600000 3000000
theorem rule_30a32e3b248e_32 (fen : Nat) :
    check_30a32e3b248e_32 fen = true ↔ 600000 ≤ fen ∧ fen - 600000 ≤ 2400000 :=
  offset_iff 600000 3000000 fen (by decide)
example : (check_30a32e3b248e_32 599999, check_30a32e3b248e_32 600000, check_30a32e3b248e_32 3000000, check_30a32e3b248e_32 3000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第三十条　市房屋行政管理部门应当自收到依据本条例第二十七条第一款规定备案的房屋安全鉴定报告之日起三日内，向房屋安全责任人发出《危险房屋治理通知书》，提出限期治理的意见，同时通报房屋所在地的区房屋行政管理部门和街道办事处、镇人民政府。
房屋安全责任人应当按照房屋安全鉴定报告的处理意见和《危险房屋治理通知书》的要求进行治理。
日数余量 · 「自收到依据本条例第二十七条第一款规定备案的房屋安全鉴定报告之日起三日内」
-/
def check_60382a2061a4_30 := remaining .day 3
theorem rule_60382a2061a4_30 (used : Nat) :
    (∃ r : Int, check_60382a2061a4_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_60382a2061a4_30 .day 2, check_60382a2061a4_30 .day 3, check_60382a2061a4_30 .day 4, check_60382a2061a4_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第五十六条　建设单位违反本条例第八条第二款规定的，由房屋行政管理部门责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_60382a2061a4_56 := inBand 1000000 5000000
theorem rule_60382a2061a4_56 (fen : Nat) :
    check_60382a2061a4_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_60382a2061a4_56 999999, check_60382a2061a4_56 1000000, check_60382a2061a4_56 5000000, check_60382a2061a4_56 5000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第五十七条　违反本条例第十四条规定之一的，由房屋行政管理部门责令其采取改正措施，排除危害，属于住宅的，并处以四千元以上二万元以下的罚款；属于住宅以外其他房屋的，处以一万元以上五万元以下的罚款。
罚款区间 · 「四千元以上二万元以下的罚款」
-/
def check_60382a2061a4_57 := inBand 400000 2000000
theorem rule_60382a2061a4_57 (fen : Nat) :
    check_60382a2061a4_57 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_60382a2061a4_57 399999, check_60382a2061a4_57 400000, check_60382a2061a4_57 2000000, check_60382a2061a4_57 2000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第五十八条　房屋装修、改造或者维修违反本条例第十五条规定，不接受房屋安全利害关系人、物业服务企业或者其他管理人现场察看的，由房屋行政管理部门责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_60382a2061a4_58 := inBand 100000 500000
theorem rule_60382a2061a4_58 (fen : Nat) :
    check_60382a2061a4_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_60382a2061a4_58 99999, check_60382a2061a4_58 100000, check_60382a2061a4_58 500000, check_60382a2061a4_58 500001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第五十九条　房屋安全责任人违反本条例第十六条、第十七条规定，未委托房屋安全鉴定的，由房屋行政管理部门责令限期改正；逾期不改正的，处以二千元以上一万元以下的罚款；造成严重后果的，处以一万元以上五万元以下的罚款。
建设单位违反本条例第十八条规定，在进行隧道、桩基、开挖深基坑等施工作业时未采取安全防护措施保障周边区域房屋安全的，由建设行政管理部门责令停工整改，并处以一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_60382a2061a4_59 := inBand 200000 1000000
theorem rule_60382a2061a4_59 (fen : Nat) :
    check_60382a2061a4_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_60382a2061a4_59 199999, check_60382a2061a4_59 200000, check_60382a2061a4_59 1000000, check_60382a2061a4_59 1000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第六十条　房屋安全鉴定单位违反本条例的规定，有下列行为之一的，由市房屋行政管理部门责令改正，并处以四千元以上二万元以下的罚款；造成严重后果的，提请有关机关取消其鉴定资格，并处以二万元以上十万元以下的罚款：
（一）不具备条件而从事房屋安全鉴定活动的；
（二）出具虚假房屋安全鉴定报告的。
房屋安全鉴定单位未依照本条例第二十七条第一款的规定向市房屋行政管理部门报送鉴定报告的，由市房屋行政管理部门责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「四千元以上二万元以下的罚款」
-/
def check_60382a2061a4_60 := inBand 400000 2000000
theorem rule_60382a2061a4_60 (fen : Nat) :
    check_60382a2061a4_60 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_60382a2061a4_60 399999, check_60382a2061a4_60 400000, check_60382a2061a4_60 2000000, check_60382a2061a4_60 2000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第六十一条　房屋安全责任人违反本条例第三十条规定，未按照房屋安全鉴定报告的处理意见和《危险房屋治理通知书》的要求进行治理的，由房屋行政管理部门责令限期治理；逾期不治理的，处以二千元以上一万元以下的罚款；造成严重后果的，处以一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_60382a2061a4_61 := inBand 200000 1000000
theorem rule_60382a2061a4_61 (fen : Nat) :
    check_60382a2061a4_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_60382a2061a4_61 199999, check_60382a2061a4_61 200000, check_60382a2061a4_61 1000000, check_60382a2061a4_61 1000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第六十二条　单位或者个人违反本条例第三十七条规定，未实施白蚁预防的，由市房屋行政管理部门责令限期改正，并处以四千元以上二万元以下的罚款。
建设单位违反本条例第三十八条规定，实施白蚁预防处理前未报备案或者处理后再报备案的，由市房屋行政管理部门责令重新进行白蚁预防处理，并处以四千元以上二万元以下的罚款。
建设单位违反本条例第四十条规定的，由市房屋行政管理部门责令限期改正，并处以四千元以上二万元以下的罚款。
白蚁防治单位违反本条例第四十一条第二款规定的，由市房屋行政管理部门责令限期改正，并处以二千元以上一万元以下的罚款；违反本条例第四十一条第三款规定，使用不合格药物的，由市房屋行政管理部门责令限期改正，并处以四千元以上二万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_60382a2061a4_62 := inBand 200000 1000000
theorem rule_60382a2061a4_62 (fen : Nat) :
    check_60382a2061a4_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_60382a2061a4_62 199999, check_60382a2061a4_62 200000, check_60382a2061a4_62 1000000, check_60382a2061a4_62 1000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第十条　有下列情形之一的房屋不得出租：
（一）违法建筑；
（二）不符合安全、防灾等工程建设强制性标准的；
（三）违反法律、法规规定改变房屋使用性质的；
（四）法律、法规规定禁止出租的其他情形。
任一情形 · 「有下列情形之一的房屋不得出租：」
-/
def check_817aa7a2d896_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_817aa7a2d896_10 (x1 x2 x3 x4 : Bool) :
    check_817aa7a2d896_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_817aa7a2d896_10, and_assoc]
example : (check_817aa7a2d896_10 false false false false, check_817aa7a2d896_10 false false false true, check_817aa7a2d896_10 true false false false) =
    (false, true, true) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第十九条　对符合下列要求的，区房屋行政管理部门应当自收到房屋租赁备案证件和材料之日起三个工作日内，完成办理备案手续，向房屋出租人开具房屋租赁备案证明，并将相关信息更新至房屋租赁综合管理信息系统：
（一）申请人提交的证件和材料齐全；
（二）房屋出租人与房屋权属证书或者房屋其他合法来源证明记载的主体一致；
（三）不属于本法第十条规定不得出租的房屋。
申请人提交的证件和材料不齐全的，区房屋行政管理部门应当一次性告知需要补正的全部内容。
工作日数余量 · 「自收到房屋租赁备案证件和材料之日起三个工作日内」
-/
def check_817aa7a2d896_19 := remaining .workday 3
theorem rule_817aa7a2d896_19 (used : Nat) :
    (∃ r : Int, check_817aa7a2d896_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_817aa7a2d896_19 .workday 2, check_817aa7a2d896_19 .workday 3, check_817aa7a2d896_19 .workday 4, check_817aa7a2d896_19 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第三十条　违反本条例第九条第二款、第三款的规定，出租住宅房屋未以原设计的房间为最小出租单位，或者人均租住建筑面积低于本市规定的最低标准，或者将厨房、卫生间、阳台和地下储藏室出租供人员居住的，由房屋行政管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_817aa7a2d896_30 := inBand 500000 3000000
theorem rule_817aa7a2d896_30 (fen : Nat) :
    check_817aa7a2d896_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_817aa7a2d896_30 499999, check_817aa7a2d896_30 500000, check_817aa7a2d896_30 3000000, check_817aa7a2d896_30 3000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第三十二条　违反本条例第十七条的规定，不按规定办理房屋租赁备案手续的，由房屋行政管理部门责令限期改正；个人逾期不改正的，处一千元以下的罚款；单位逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_817aa7a2d896_32 := inBand 100000 1000000
theorem rule_817aa7a2d896_32 (fen : Nat) :
    check_817aa7a2d896_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_817aa7a2d896_32 99999, check_817aa7a2d896_32 100000, check_817aa7a2d896_32 1000000, check_817aa7a2d896_32 1000001) =
    (false, true, true, false) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第三十三条　违反本条例第二十一条的规定，伪造、变造房屋租赁备案证明或者使用伪造、变造的房屋租赁备案证明的，由房屋行政管理部门责令改正，并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_817aa7a2d896_33 := inBand 100000 500000
theorem rule_817aa7a2d896_33 (fen : Nat) :
    check_817aa7a2d896_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_817aa7a2d896_33 99999, check_817aa7a2d896_33 100000, check_817aa7a2d896_33 500000, check_817aa7a2d896_33 500001) =
    (false, true, true, false) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文
第三十条　违反本办法规定，施工单位有下列行为之一的，由综合行政执法部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质密闭围挡的；
（二）施工工地未采取洒水、遮盖、冲洗等防尘措施的；
（三）建筑土方、建筑垃圾、工程渣土未采用密闭式防尘网遮盖的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_11e05a88ce23_30 := inBand 1000000 10000000
theorem rule_11e05a88ce23_30 (fen : Nat) :
    check_11e05a88ce23_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_11e05a88ce23_30 999999, check_11e05a88ce23_30 1000000, check_11e05a88ce23_30 10000000, check_11e05a88ce23_30 10000001) =
    (false, true, true, false) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文
第三十二条　违反本办法第二十条的规定，设置物料堆放场所的单位或者个人有下列行为之一的，由综合行政执法部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭石膏粉、重钙粉、腻子粉等易产生扬尘的物料的；
（二）露天堆放的易产生扬尘的物料，未采取挡墙、遮盖等防尘措施的；
（三）装卸物料未采取密闭、喷淋等防尘措施的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_11e05a88ce23_32 := inBand 1000000 10000000
theorem rule_11e05a88ce23_32 (fen : Nat) :
    check_11e05a88ce23_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_11e05a88ce23_32 999999, check_11e05a88ce23_32 1000000, check_11e05a88ce23_32 10000000, check_11e05a88ce23_32 10000001) =
    (false, true, true, false) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文
第三十三条　违反本办法第二十一条的规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由综合行政执法部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_11e05a88ce23_33 := inBand 1000000 10000000
theorem rule_11e05a88ce23_33 (fen : Nat) :
    check_11e05a88ce23_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_11e05a88ce23_33 999999, check_11e05a88ce23_33 1000000, check_11e05a88ce23_33 10000000, check_11e05a88ce23_33 10000001) =
    (false, true, true, false) := by decide

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文
第四十二条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_43fca26123dc_42 := reached 20220201
theorem rule_43fca26123dc_42 (d : Nat) (h : check_43fca26123dc_42 d) (later : Nat) (le : d ≤ later) :
    check_43fca26123dc_42 later := reached_later h le
example : ¬ check_43fca26123dc_42 20220131 ∧ check_43fca26123dc_42 20220201 := by
  unfold check_43fca26123dc_42 reached
  decide

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文
第十九条　在江东新区禁止下列行为：
（一）向水体违法排放水污染物；
（二）擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑污泥等建筑垃圾；
（三）非法砍伐或者毁坏红树林；
（四）炸鱼、毒鱼、电鱼以及在政府规定的禁止区域内垂钓、围网鱼虾等水生动物；
（五）非法开采河砂、海砂；
（六）非法围填海；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在江东新区禁止下列行为：」
-/
def check_12485d76007f_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_12485d76007f_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_12485d76007f_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_12485d76007f_19, and_assoc]
example : (check_12485d76007f_19 false false false false false false false, check_12485d76007f_19 false false false false false false true, check_12485d76007f_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文
第二十五条　违反本条例第十九条第四项规定，炸鱼、毒鱼、电鱼以及在政府规定的禁止区域内垂钓、围网鱼虾等水生动物的，由农业农村行政主管部门或者渔政监督管理机构没收渔获物和违法所得，处五百元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五万元以下的罚款」
-/
def check_12485d76007f_25 := inBand 50000 5000000
theorem rule_12485d76007f_25 (fen : Nat) :
    check_12485d76007f_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 4950000 :=
  offset_iff 50000 5000000 fen (by decide)
example : (check_12485d76007f_25 49999, check_12485d76007f_25 50000, check_12485d76007f_25 5000000, check_12485d76007f_25 5000001) =
    (false, true, true, false) := by decide

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文
第二十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_12485d76007f_29 := reached 20211001
theorem rule_12485d76007f_29 (d : Nat) (h : check_12485d76007f_29 d) (later : Nat) (le : d ≤ later) :
    check_12485d76007f_29 later := reached_later h le
example : ¬ check_12485d76007f_29 20210930 ∧ check_12485d76007f_29 20211001 := by
  unfold check_12485d76007f_29 reached
  decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文
第三十九条　本条例自2024年11月9日起施行。
施行日 · 「本条例自2024年11月9日起施行。」
-/
def check_bb1b3e249e94_39 := reached 20241109
theorem rule_bb1b3e249e94_39 (d : Nat) (h : check_bb1b3e249e94_39 d) (later : Nat) (le : d ≤ later) :
    check_bb1b3e249e94_39 later := reached_later h le
example : ¬ check_bb1b3e249e94_39 20241108 ∧ check_bb1b3e249e94_39 20241109 := by
  unfold check_bb1b3e249e94_39 reached
  decide

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文
第二十五条　本规定自2019年11月1日起施行。
施行日 · 「本规定自2019年11月1日起施行。」
-/
def check_cf4085c03796_25 := reached 20191101
theorem rule_cf4085c03796_25 (d : Nat) (h : check_cf4085c03796_25 d) (later : Nat) (le : d ≤ later) :
    check_cf4085c03796_25 later := reached_later h le
example : ¬ check_cf4085c03796_25 20191031 ∧ check_cf4085c03796_25 20191101 := by
  unfold check_cf4085c03796_25 reached
  decide

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文
第二十七条　在湿地内炸鱼、毒鱼、电鱼的，由渔业行政管理部门或者其所属的渔政监督管理机构没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
在湿地内电蚯蚓的，由综合行政执法部门没收捕获物和违法所得，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0ce9a4b9a5e4_27 := inBand 200000 2000000
theorem rule_0ce9a4b9a5e4_27 (fen : Nat) :
    check_0ce9a4b9a5e4_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0ce9a4b9a5e4_27 199999, check_0ce9a4b9a5e4_27 200000, check_0ce9a4b9a5e4_27 2000000, check_0ce9a4b9a5e4_27 2000001) =
    (false, true, true, false) := by decide

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文
第三十条　本规定自2018年11月1日起施行。
施行日 · 「本规定自2018年11月1日起施行。」
-/
def check_0ce9a4b9a5e4_30 := reached 20181101
theorem rule_0ce9a4b9a5e4_30 (d : Nat) (h : check_0ce9a4b9a5e4_30 d) (later : Nat) (le : d ≤ later) :
    check_0ce9a4b9a5e4_30 later := reached_later h le
example : ¬ check_0ce9a4b9a5e4_30 20181031 ∧ check_0ce9a4b9a5e4_30 20181101 := by
  unfold check_0ce9a4b9a5e4_30 reached
  decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文
第十六条　违反本规定第六条至第九条规定，在禁止燃放烟花爆竹的区域、地点、时间燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安部门责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_5e25d388b7e0_16 := inBand 10000 50000
theorem rule_5e25d388b7e0_16 (fen : Nat) :
    check_5e25d388b7e0_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5e25d388b7e0_16 9999, check_5e25d388b7e0_16 10000, check_5e25d388b7e0_16 50000, check_5e25d388b7e0_16 50001) =
    (false, true, true, false) := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文
第十八条　违反本规定第十一条规定，未经许可经营、超许可范围经营、许可证过期继续经营烟花爆竹的，由应急管理行政主管部门责令停止非法经营活动，处二万元以上十万元以下的罚款，并没收非法经营的物品及违法所得；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
从事烟花爆竹零售的经营者销售非法生产、经营的烟花爆竹的，由应急管理行政主管部门责令停止违法行为，处一千元以上五千元以下的罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_5e25d388b7e0_18 := inBand 2000000 10000000
theorem rule_5e25d388b7e0_18 (fen : Nat) :
    check_5e25d388b7e0_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5e25d388b7e0_18 1999999, check_5e25d388b7e0_18 2000000, check_5e25d388b7e0_18 10000000, check_5e25d388b7e0_18 10000001) =
    (false, true, true, false) := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文
第十九条　违反本规定第十三条第一款规定，未经许可经由道路运输烟花爆竹的，由公安部门责令停止非法运输活动，处一万元以上五万元以下的罚款，并没收非法运输的物品及违法所得；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5e25d388b7e0_19 := inBand 1000000 5000000
theorem rule_5e25d388b7e0_19 (fen : Nat) :
    check_5e25d388b7e0_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5e25d388b7e0_19 999999, check_5e25d388b7e0_19 1000000, check_5e25d388b7e0_19 5000000, check_5e25d388b7e0_19 5000001) =
    (false, true, true, false) := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文
第二十条　违反本规定第十四条规定，携带烟花爆竹搭乘公共交通工具，或者邮寄烟花爆竹以及在托运的行李、包裹、邮件中夹带烟花爆竹的，由公安部门没收非法携带、邮寄、夹带的烟花爆竹，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_5e25d388b7e0_20 := inBand 20000 100000
theorem rule_5e25d388b7e0_20 (fen : Nat) :
    check_5e25d388b7e0_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5e25d388b7e0_20 19999, check_5e25d388b7e0_20 20000, check_5e25d388b7e0_20 100000, check_5e25d388b7e0_20 100001) =
    (false, true, true, false) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第十条　燃气企业应当经燃气行政主管部门审批，取得燃气经营许可证后，方可从事燃气经营活动。燃气企业设立瓶装燃气分销网点的，应当经燃气行政主管部门批准。
申请经营燃气的企业，应当向燃气行政主管部门提交下列材料：
（一）符合本条例第八条规定条件的相关材料；
（二）市场监督管理部门批准的营业执照；
（三）法律、法规规定的其他材料。
燃气行政主管部门应当自受理申请之日起二十日内审查完毕，作出许可或者不予许可的决定，并书面通知申请人。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_a85441047056_10 := remaining .day 20
theorem rule_a85441047056_10 (used : Nat) :
    (∃ r : Int, check_a85441047056_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a85441047056_10 .day 19, check_a85441047056_10 .day 20, check_a85441047056_10 .day 21, check_a85441047056_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第十九条　燃气用户以及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置或者进行危害室内燃气设施安全的装饰、装修等活动；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气；
（八）加热、摔砸、倒卧、曝晒燃气气瓶或者改换燃气气瓶检验标志、漆色；
（九）倾倒燃气残液或者用燃气气瓶相互转充；
（十）擅自安装、改装、拆除燃气气瓶角阀；
（十一）擅自对气瓶瓶体进行焊接、切割。
禁止行为 · 「燃气用户以及相关单位和个人不得有下列行为：」
-/
def check_a85441047056_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a85441047056_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a85441047056_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a85441047056_19, and_assoc]
example : (check_a85441047056_19 false false false false false false false false false false false, check_a85441047056_19 false false false false false false false false false false true, check_a85441047056_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第二十六条　市燃气行政主管部门应当会同市自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
燃气设施保护范围设立明确标识，禁止下列行为：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）进行爆破、取土等作业或者动用明火；
（三）倾倒、排放腐蚀性物质；
（四）放置易燃易爆危险物品或者种植深根植物；
（五）擅自移动、覆盖、涂改、拆除、损坏燃气设施；
（六）在管道设施上牵挂电线、绳索或者晾晒衣物；
（七）其他危及燃气设施安全的活动。
禁止行为 · 「燃气设施保护范围设立明确标识，禁止下列行为：」
-/
def check_a85441047056_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a85441047056_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a85441047056_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a85441047056_26, and_assoc]
example : (check_a85441047056_26 false false false false false false false, check_a85441047056_26 false false false false false false true, check_a85441047056_26 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
