import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文
第十八条　供热企业不得擅自停业。确需停业的，应当在采暖期开始的六个月前向供热主管部门提出申请，并对供热范围内的热用户用热作出妥善安排。供热主管部门应当自收到申请之日起二十日内作出是否批准的决定。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_4028abcc612777930161282d336c7068 := remaining .day 20
theorem rule_4028abcc612777930161282d336c7068 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282d336c7068 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161282d336c7068 .day 19, left_4028abcc612777930161282d336c7068 .day 20, left_4028abcc612777930161282d336c7068 .day 21, left_4028abcc612777930161282d336c7068 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文
第十三条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，持养犬登记证以及相关材料到公安机关公布的地点或者网络平台申请办理变更或者注销登记：
（一）养犬地、养犬人变更的；
（二）犬只死亡、失踪的；
（三）放弃饲养并将犬只送交犬只收容救助留检场所的。
期限余量 · 「自相关事项发生之日起十五日内」
-/
def left_ff8081817cbae136017ccb1816904fa3 := remaining .day 15
theorem rule_ff8081817cbae136017ccb1816904fa3 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccb1816904fa3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817cbae136017ccb1816904fa3 .day 14, left_ff8081817cbae136017ccb1816904fa3 .day 15, left_ff8081817cbae136017ccb1816904fa3 .day 16, left_ff8081817cbae136017ccb1816904fa3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文
第四十条　违反本条例第三十三条规定，地下管线建设单位未向城建档案管理机构移交工程档案资料的，由住房城乡建设主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081818c24e05b018caf7c03692f5c := inBand 1000000 10000000
theorem rule_ff8081818c24e05b018caf7c03692f5c (fen : Nat) :
    fine_ff8081818c24e05b018caf7c03692f5c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818c24e05b018caf7c03692f5c 999999, fine_ff8081818c24e05b018caf7c03692f5c 1000000, fine_ff8081818c24e05b018caf7c03692f5c 10000000, fine_ff8081818c24e05b018caf7c03692f5c 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文
第三十九条　城乡规划主管部门在作出建设项目规划许可决定前,应当在政府（部门）网站、主要新闻媒体、建设工程现场醒目位置,对拟作出的规划许可有关内容进行公告。公告时间不得少于七日。
城乡规划主管部门应当自作出建设工程规划许可决定之日起十五日内,将许可有关内容在政府（部门）网站、建设工程现场醒目位置进行公布。
建设单位和个人在取得建设工程规划许可证后，建设工程开工前，应当按照要求在建设工程现场醒目位置设置规划公示牌，并在建设工程竣工规划核实前保持公示牌及其内容的完整。
期限余量 · 「自作出建设工程规划许可决定之日起十五日内」
-/
def left_2c90e5bb681ce128016860090429131e := remaining .day 15
theorem rule_2c90e5bb681ce128016860090429131e (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce128016860090429131e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb681ce128016860090429131e .day 14, left_2c90e5bb681ce128016860090429131e .day 15, left_2c90e5bb681ce128016860090429131e .day 16, left_2c90e5bb681ce128016860090429131e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文
第四十七条　违反本条例规定，城镇容貌和环境卫生责任区的责任人未按照规定要求完成责任区内卫生保洁、清除乱贴乱画等城镇容貌和环境卫生工作的，由城市管理行政主管部门责令改正，给予警告；拒不改正的，对单位处五百元以上五千元以下的罚款，对个人处一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff8081819ff541ea01a0246a22446b60 := inBand 10000 20000
theorem rule_ff8081819ff541ea01a0246a22446b60 (fen : Nat) :
    fine_ff8081819ff541ea01a0246a22446b60 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a0246a22446b60 9999, fine_ff8081819ff541ea01a0246a22446b60 10000, fine_ff8081819ff541ea01a0246a22446b60 20000, fine_ff8081819ff541ea01a0246a22446b60 20001) =
    (false, true, true, false) := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文
第五十五条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由市、县（区）人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0246b3d076b67 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a0246b3d076b67 (fen : Nat) :
    fine_ff8081819ff541ea01a0246b3d076b67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0246b3d076b67 999999, fine_ff8081819ff541ea01a0246b3d076b67 1000000, fine_ff8081819ff541ea01a0246b3d076b67 10000000, fine_ff8081819ff541ea01a0246b3d076b67 10000001) =
    (false, true, true, false) := by decide

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文
第三十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治：
（一）未按照规定对所排放的水污染物进行自行监测或者未按照规定保存原始监测记录，以及未如实报告；
（二）未按照规定安装与生态环境主管部门监控设备联网的水污染物排放自动监测设备，未保证监测设备正常运行，以及未如实报告；
（三）未按照规定向社会公开或者不如实公开排污信息、水污染防治设施的建设和运行情况等信息；
（四）未按照规定对有毒有害水污染物的排污口和周边环境进行监测，或者未公开有毒有害水污染物信息。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0246bf2106b69 := inBand 2000000 20000000
theorem rule_ff8081819ff541ea01a0246bf2106b69 (fen : Nat) :
    fine_ff8081819ff541ea01a0246bf2106b69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0246bf2106b69 1999999, fine_ff8081819ff541ea01a0246bf2106b69 2000000, fine_ff8081819ff541ea01a0246bf2106b69 20000000, fine_ff8081819ff541ea01a0246bf2106b69 20000001) =
    (false, true, true, false) := by decide

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文
第十五条　违反本条例规定，在禁止燃放烟花爆竹的区域、场所和时间，燃放烟花爆竹或者以禁止的方式燃放烟花爆竹的，由公安部门责令停止燃放，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016e103cfd22079d := inBand 10000 50000
theorem rule_2c90e5ba6a291d8f016e103cfd22079d (fen : Nat) :
    fine_2c90e5ba6a291d8f016e103cfd22079d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016e103cfd22079d 9999, fine_2c90e5ba6a291d8f016e103cfd22079d 10000, fine_2c90e5ba6a291d8f016e103cfd22079d 50000, fine_2c90e5ba6a291d8f016e103cfd22079d 50001) =
    (false, true, true, false) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文
第七条　符合《山东省物业管理条例》规定的首次业主大会会议召开条件的，街道办事处或者乡镇人民政府应当在六十日内，组建业主大会筹备组。
筹备组由七人以上单数组成，可以由建设单位、前期物业服务人、业主和街道办事处、乡镇人民政府、社区居民委员会等派员组成，其中业主所占比例不得低于筹备组总人数的二分之一。
筹备组应当自成立之日起十日内，将其成员名单和工作职责在物业服务区域内进行书面公告。
筹备组组长由街道办事处或者乡镇人民政府代表担任，具体负责组织、协调业主大会的筹备工作。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff8081817f214a63017f24b0cb071cb6 := remaining .day 90
theorem rule_ff8081817f214a63017f24b0cb071cb6 (used : Nat) :
    (∃ r : Int, left_ff8081817f214a63017f24b0cb071cb6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817f214a63017f24b0cb071cb6 .day 89, left_ff8081817f214a63017f24b0cb071cb6 .day 90, left_ff8081817f214a63017f24b0cb071cb6 .day 91, left_ff8081817f214a63017f24b0cb071cb6 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文
第二十三条　违反本条例第十二条、第十七条第四款规定的，由文化主管部门责令限期改正；逾期不改正的，对单位处五千元以上三万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5b965c6ae130166c7bcc9600c00 := inBand 100000 500000
theorem rule_2c90e5b965c6ae130166c7bcc9600c00 (fen : Nat) :
    fine_2c90e5b965c6ae130166c7bcc9600c00 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5b965c6ae130166c7bcc9600c00 99999, fine_2c90e5b965c6ae130166c7bcc9600c00 100000, fine_2c90e5b965c6ae130166c7bcc9600c00 500000, fine_2c90e5b965c6ae130166c7bcc9600c00 500001) =
    (false, true, true, false) := by decide

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文
第二十六条　违反本条例规定，餐厨废弃物处置单位有下列行为之一的，由城市管理行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款：
（一）未建立餐厨废弃物处置电子台账或者未执行联单制度；
（二）未按月向城市管理行政主管部门报告餐厨废弃物处置电子台账；
（三）未按照规定配备餐厨废弃物处置设施、设备；
（四）未按照经营协议及技术标准规范处置餐厨废弃物。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808081752b7d4301757887f5734a6f := inBand 1000000 3000000
theorem rule_ff808081752b7d4301757887f5734a6f (fen : Nat) :
    fine_ff808081752b7d4301757887f5734a6f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081752b7d4301757887f5734a6f 999999, fine_ff808081752b7d4301757887f5734a6f 1000000, fine_ff808081752b7d4301757887f5734a6f 3000000, fine_ff808081752b7d4301757887f5734a6f 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
