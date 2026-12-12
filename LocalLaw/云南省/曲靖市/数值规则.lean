import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文
第二十一条　违反本条例第二十条第一项规定，擅自搭建钓鱼平台、钓鱼棚进行垂钓的，由水行政主管部门责令停止违法行为，限期拆除违法设施，恢复原状，逾期不拆除、不恢复原状的，可以处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff808181927f0e7b0193b88f736b744e := inBand 50000 500000
theorem rule_ff808181927f0e7b0193b88f736b744e (fen : Nat) :
    fine_ff808181927f0e7b0193b88f736b744e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181927f0e7b0193b88f736b744e 49999, fine_ff808181927f0e7b0193b88f736b744e 50000, fine_ff808181927f0e7b0193b88f736b744e 500000, fine_ff808181927f0e7b0193b88f736b744e 500001) =
    (false, true, true, false) := by decide

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文
第十五条　违反本条例第十三条第二项规定，违反乡村建设规划私搭乱建厕所、畜禽圈舍的，由乡（镇）人民政府、街道办事处责令改正，拒不改正的，对个人处100元以上500元以下罚款，对单位处500元以上2000元以下罚款。
违反本条例第十三条第三项规定，违规堆放农家肥、秸秆、柴草、建筑材料和其他杂物，违规排放粪便、污水的，由乡（镇）人民政府、街道办事处责令改正，拒不改正的，对个人处100元以上500元以下罚款，对单位处500元以上2000元以下罚款。
违反本条例第十三条第八项规定，擅自关闭、拆除或者闲置乡村卫生厕所、生活垃圾和污水处理等公共清洁设施的，由乡（镇）人民政府、街道办事处责令改正，拒不改正的，对个人处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff808181844230ec01856243182e7bae := inBand 20000 100000
theorem rule_ff808181844230ec01856243182e7bae (fen : Nat) :
    fine_ff808181844230ec01856243182e7bae fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181844230ec01856243182e7bae 19999, fine_ff808181844230ec01856243182e7bae 20000, fine_ff808181844230ec01856243182e7bae 100000, fine_ff808181844230ec01856243182e7bae 100001) =
    (false, true, true, false) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第三十六条　违反本条例第十七条第十三项、第十八条第四项规定的，由会泽县有关行政执法部门处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_2c90e5bb692e8155016a0ba5898371ce := inBand 20000 50000
theorem rule_2c90e5bb692e8155016a0ba5898371ce (fen : Nat) :
    fine_2c90e5bb692e8155016a0ba5898371ce fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5bb692e8155016a0ba5898371ce 19999, fine_2c90e5bb692e8155016a0ba5898371ce 20000, fine_2c90e5bb692e8155016a0ba5898371ce 50000, fine_2c90e5bb692e8155016a0ba5898371ce 50001) =
    (false, true, true, false) := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第五十条　违反本条例规定，未经法定程序批准擅自改变养老服务设施使用性质的，由民政部门责令限期改正，逾期不改正的，责令退赔已经发放的补助、补贴，处5万元以上10万元以下罚款。
违反本条例规定，损坏、擅自拆除养老服务设施的，由民政部门责令限期改正；逾期不改正或者情形严重的，责令退赔已经发放的补助、补贴，处损坏、拆除养老服务设施工程造价2倍的罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081817e008c43017e0595782a1587 := inBand 5000000 10000000
theorem rule_ff8081817e008c43017e0595782a1587 (fen : Nat) :
    fine_ff8081817e008c43017e0595782a1587 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817e008c43017e0595782a1587 4999999, fine_ff8081817e008c43017e0595782a1587 5000000, fine_ff8081817e008c43017e0595782a1587 10000000, fine_ff8081817e008c43017e0595782a1587 10000001) =
    (false, true, true, false) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第十九条　城市综合管理部门在证据可能灭失或者以后难以取得的情况下，依法经城市综合管理部门负责人批准，可以先行登记保存，并应当在7日内作出处理决定。
期限余量 · 「7日内」
-/
def left_ff808181799def980179ad35154e1505 := remaining .day 7
theorem rule_ff808181799def980179ad35154e1505 (used : Nat) :
    (∃ r : Int, left_ff808181799def980179ad35154e1505 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181799def980179ad35154e1505 .day 6, left_ff808181799def980179ad35154e1505 .day 7, left_ff808181799def980179ad35154e1505 .day 8, left_ff808181799def980179ad35154e1505 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文
第三十七条　有关责任单位违反本条例的，由住房城乡建设行政主管部门，按照下列规定处罚：
（一）违反第三十条第一项的，责令限期改正，予以警告，并处以5000元以上1万元以下罚款；
（二）违反第三十条第二项的，责令限期改正，予以警告，并处以5000元以上3万元以下罚款；
（三）违反第三十条第四项的，责令限期改正；逾期未改正的，处责任单位1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_2c90e5ba6200715a01643add290976fc := inBand 1000000 3000000
theorem rule_2c90e5ba6200715a01643add290976fc (fen : Nat) :
    fine_2c90e5ba6200715a01643add290976fc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6200715a01643add290976fc 999999, fine_2c90e5ba6200715a01643add290976fc 1000000, fine_2c90e5ba6200715a01643add290976fc 3000000, fine_2c90e5ba6200715a01643add290976fc 3000001) =
    (false, true, true, false) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第二十九条　违反本条例第十七条第十项规定的，由城市综合管理行政执法部门责令改正；拒不改正的，处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_ff8080816e4e1a67016e5ab68adb3448 := inBand 5000 20000
theorem rule_ff8080816e4e1a67016e5ab68adb3448 (fen : Nat) :
    fine_ff8080816e4e1a67016e5ab68adb3448 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816e4e1a67016e5ab68adb3448 4999, fine_ff8080816e4e1a67016e5ab68adb3448 5000, fine_ff8080816e4e1a67016e5ab68adb3448 20000, fine_ff8080816e4e1a67016e5ab68adb3448 20001) =
    (false, true, true, false) := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第二十九条　违反本条例第十六条第二款规定，擅自移动、损坏、掩盖界桩或者标识牌的，由县级以上水行政主管部门责令停止违法行为，限期恢复原状，可以处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff80818199e72d6e0199f113196329e2 := inBand 50000 100000
theorem rule_ff80818199e72d6e0199f113196329e2 (fen : Nat) :
    fine_ff80818199e72d6e0199f113196329e2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818199e72d6e0199f113196329e2 49999, fine_ff80818199e72d6e0199f113196329e2 50000, fine_ff80818199e72d6e0199f113196329e2 100000, fine_ff80818199e72d6e0199f113196329e2 100001) =
    (false, true, true, false) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第二十六条　违反本条例第十六条第二款规定，擅自损毁、改变或者移动集中式饮用水水源保护区的地理界标、警示标志和隔离防护设施的，由市生态环境主管部门责令改正，恢复原状；拒不改正的，照价赔偿损失，并处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff8080816fbc57c10170c222eeb900a1 := inBand 50000 100000
theorem rule_ff8080816fbc57c10170c222eeb900a1 (fen : Nat) :
    fine_ff8080816fbc57c10170c222eeb900a1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8080816fbc57c10170c222eeb900a1 49999, fine_ff8080816fbc57c10170c222eeb900a1 50000, fine_ff8080816fbc57c10170c222eeb900a1 100000, fine_ff8080816fbc57c10170c222eeb900a1 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
