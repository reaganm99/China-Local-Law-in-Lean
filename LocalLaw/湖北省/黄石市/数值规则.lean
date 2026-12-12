import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规应当自公布之日起七日内，将有关备案材料报省人民代表大会常务委员会。
期限余量 · 「自公布之日起七日内」
-/
def left_ff8081819ff54a6401a04646a03d2384 := remaining .day 7
theorem rule_ff8081819ff54a6401a04646a03d2384 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a04646a03d2384 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff54a6401a04646a03d2384 .day 6, left_ff8081819ff54a6401a04646a03d2384 .day 7, left_ff8081819ff54a6401a04646a03d2384 .day 8, left_ff8081819ff54a6401a04646a03d2384 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文
第三十五条　交通运输主管部门应当建立公共交通服务举报、投诉制度，公开举报、投诉方式，接受社会监督。
交通运输主管部门应当自受理举报、投诉之日起十日内作出处理并答复；情况复杂的，可延长十日作出处理并答复。
期限余量 · 「自受理举报、投诉之日起十日内」
-/
def left_ff80818198a7eafa019936aed1467acd := remaining .day 10
theorem rule_ff80818198a7eafa019936aed1467acd (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa019936aed1467acd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818198a7eafa019936aed1467acd .day 9, left_ff80818198a7eafa019936aed1467acd .day 10, left_ff80818198a7eafa019936aed1467acd .day 11, left_ff80818198a7eafa019936aed1467acd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文
第二十八条　列为统计调查对象的商业网点经营者违反本条例第二十一条规定，不按要求提供信息、数据和资料的，由统计行政主管部门责令限期改正，给予警告；逾期不改正的，对企业或者其他组织处2000元以上1万元以下的罚款；对个体工商户处200元以上1000元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def fine_4028abcc612777930161282c63046f7c := inBand 200000 1000000
theorem rule_4028abcc612777930161282c63046f7c (fen : Nat) :
    fine_4028abcc612777930161282c63046f7c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc612777930161282c63046f7c 199999, fine_4028abcc612777930161282c63046f7c 200000, fine_4028abcc612777930161282c63046f7c 1000000, fine_4028abcc612777930161282c63046f7c 1000001) =
    (false, true, true, false) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文
第十九条　城镇排水设施竣工后，建设单位应当依法组织竣工验收。验收合格的，方可交付使用。
建设单位应当自竣工验收合格之日起十五日内，将竣工验收报告、竣工图纸、管网内窥检测报告等相关资料报城镇排水主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819ff54ab801a032bc24b00b0c := remaining .day 15
theorem rule_ff8081819ff54ab801a032bc24b00b0c (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a032bc24b00b0c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a032bc24b00b0c .day 14, left_ff8081819ff54ab801a032bc24b00b0c .day 15, left_ff8081819ff54ab801a032bc24b00b0c .day 16, left_ff8081819ff54ab801a032bc24b00b0c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文
第三十二条　违反本条例第二十一条第一款、第二十二条第一款规定的，由文物行政主管部门或者公安机关责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；造成严重后果的，并处5万元以上20万元以下的罚款。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def fine_4028abcc612777930161280a6d174bbe := inBand 5000000 20000000
theorem rule_4028abcc612777930161280a6d174bbe (fen : Nat) :
    fine_4028abcc612777930161280a6d174bbe fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_4028abcc612777930161280a6d174bbe 4999999, fine_4028abcc612777930161280a6d174bbe 5000000, fine_4028abcc612777930161280a6d174bbe 20000000, fine_4028abcc612777930161280a6d174bbe 20000001) =
    (false, true, true, false) := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文
第四十二条　有下列行为之一的，由县（市、区）城市管理部门按照下列规定处理：
（一）违反本条例第十二条规定的，责令限期改正；逾期不改正的，对个人处200元以上1000元以下罚款，对单位处1000元以上5000元以下罚款；
（二）违反本条例第二十一条规定的，责令改正；拒不改正的，处100元以上500元以下罚款；
（三）违反本条例第二十二条、第三十六条第一款规定的，给予警告，责令清除或者清理；拒不清除或者清理的，处50元以上200元以下罚款；
（四）违反本条例第二十九条第一款规定的，责令停止违法行为，限期改正；逾期不改正的，处2000元以上1万元以下罚款；
（五）违反本条例第二十九条第二款规定的，责令限期改正；逾期不改正的，处5000元以上3万元以下罚款；
（六）违反本条例第三十条规定的，责令限期改正；逾期不改正的，处3万元以上10万元以下罚款；
（七）违反本条例第三十一条第二款规定的，责令停止违法行为，限期改正；逾期不改正的，对个人处50元以上200元以下罚款，对单位处1万元以上5万元以下罚款；
（八）违反本条例第三十三条第一款、第二款规定的，责令改正；拒不改正的，处50元以上1000元以下罚款；
（九）违反本条例第三十四条第二款规定的，责令清除或者清理，可以处50元以上200元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081819ff54a6401a032bd2672295d := inBand 100000 500000
theorem rule_ff8081819ff54a6401a032bd2672295d (fen : Nat) :
    fine_ff8081819ff54a6401a032bd2672295d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a032bd2672295d 99999, fine_ff8081819ff54a6401a032bd2672295d 100000, fine_ff8081819ff54a6401a032bd2672295d 500000, fine_ff8081819ff54a6401a032bd2672295d 500001) =
    (false, true, true, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第四十七条　违反本条例第二十八条第一款规定的，由市、县（市）房地产行政主管部门处500元以上2000元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def fine_ff8081819ff54a6401a0464666ca2374 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a0464666ca2374 (fen : Nat) :
    fine_ff8081819ff54a6401a0464666ca2374 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0464666ca2374 49999, fine_ff8081819ff54a6401a0464666ca2374 50000, fine_ff8081819ff54a6401a0464666ca2374 200000, fine_ff8081819ff54a6401a0464666ca2374 200001) =
    (false, true, true, false) := by decide

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文
第三十九条　违反本条例第九条第五项规定，在公共场所进行娱乐、健身等活动，未遵守噪声污染防治有关规定，干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，可以处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff8081819ff54ab801a04646fb5b671f := inBand 20000 100000
theorem rule_ff8081819ff54ab801a04646fb5b671f (fen : Nat) :
    fine_ff8081819ff54ab801a04646fb5b671f fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a04646fb5b671f 19999, fine_ff8081819ff54ab801a04646fb5b671f 20000, fine_ff8081819ff54ab801a04646fb5b671f 100000, fine_ff8081819ff54ab801a04646fb5b671f 100001) =
    (false, true, true, false) := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文
第十条　加装人应当向所在地县（市、区）住房和城乡建设部门提出初步申请。
县（市、区）住房和城乡建设部门应当在收到申请之日起10个工作日内，组织自然资源和规划、城市管理等部门现场勘查，提出加装电梯的可行性意见。
期限余量 · 「10个工作日内」
-/
def left_ff8081818c24da9e018cf7367fb813c0 := remaining .workday 10
theorem rule_ff8081818c24da9e018cf7367fb813c0 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018cf7367fb813c0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24da9e018cf7367fb813c0 .workday 9, left_ff8081818c24da9e018cf7367fb813c0 .workday 10, left_ff8081818c24da9e018cf7367fb813c0 .workday 11, left_ff8081818c24da9e018cf7367fb813c0 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文
第三十五条　运营维护责任主体违反本条例第二十六条第一款规定，未履行海绵城市设施日常巡查、维修养护责任，影响设施正常运行的，由城市管理、水利和湖泊、交通运输等部门按照职责分工责令限期改正；逾期未改正的，处五千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80818190734f1d019095832af01e5f := inBand 500000 2000000
theorem rule_ff80818190734f1d019095832af01e5f (fen : Nat) :
    fine_ff80818190734f1d019095832af01e5f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818190734f1d019095832af01e5f 499999, fine_ff80818190734f1d019095832af01e5f 500000, fine_ff80818190734f1d019095832af01e5f 2000000, fine_ff80818190734f1d019095832af01e5f 2000001) =
    (false, true, true, false) := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第十三条　电动自行车所有人应当自购车之日起三十日内，向公安机关交通管理部门申请登记上牌；登记上牌前，可以凭有效购车凭证或者其他合法来源凭证临时上道路行驶。
本条例施行前购买的符合国家安全技术标准的未登记上牌的电动自行车，应当自本条例施行之日起三个月内，向公安机关交通管理部门申请登记上牌。
期限余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def left_ff8081817e00906b017e08f4abcc1da1 := remaining .day 30
theorem rule_ff8081817e00906b017e08f4abcc1da1 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e08f4abcc1da1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e00906b017e08f4abcc1da1 .day 29, left_ff8081817e00906b017e08f4abcc1da1 .day 30, left_ff8081817e00906b017e08f4abcc1da1 .day 31, left_ff8081817e00906b017e08f4abcc1da1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文
第三十条　违反本条例第二十一条规定，采矿权人或者历史遗留废弃矿山生态修复项目承担单位不履行管护责任的，由市、县（市）自然资源主管部门责令限期改正；逾期不改正的，由责令限期改正的自然资源主管部门根据需要委托他人管护，所需费用由责任人承担，并处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def fine_ff8081819ff54a6401a032bcc8df2953 := inBand 2000000 5000000
theorem rule_ff8081819ff54a6401a032bcc8df2953 (fen : Nat) :
    fine_ff8081819ff54a6401a032bcc8df2953 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a032bcc8df2953 1999999, fine_ff8081819ff54a6401a032bcc8df2953 2000000, fine_ff8081819ff54a6401a032bcc8df2953 5000000, fine_ff8081819ff54a6401a032bcc8df2953 5000001) =
    (false, true, true, false) := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文
第三十二条　违反本条例第十六条第二款规定，损毁、擅自移动饮用水水源保护区地理界标、护栏围网、警示标志、视频监控和宣传牌的，由生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff8081819ff54ab801a032bd623f0b12 := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a032bd623f0b12 (fen : Nat) :
    fine_ff8081819ff54ab801a032bd623f0b12 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a032bd623f0b12 199999, fine_ff8081819ff54ab801a032bd623f0b12 200000, fine_ff8081819ff54ab801a032bd623f0b12 1000000, fine_ff8081819ff54ab801a032bd623f0b12 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
