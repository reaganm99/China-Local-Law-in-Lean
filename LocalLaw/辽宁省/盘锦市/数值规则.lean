import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第三十八条　从事生活垃圾经营性清扫、收集、运输、处置的企业，应当依法取得城市生活垃圾经营性清扫、收集、运输、处置服务许可证。
违反前款规定的，责令停止违法行为，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80818179b2b3250179c64e97140a3b := inBand 1000000 3000000
theorem rule_ff80818179b2b3250179c64e97140a3b (fen : Nat) :
    fine_ff80818179b2b3250179c64e97140a3b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818179b2b3250179c64e97140a3b 999999, fine_ff80818179b2b3250179c64e97140a3b 1000000, fine_ff80818179b2b3250179c64e97140a3b 3000000, fine_ff80818179b2b3250179c64e97140a3b 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文
第十二条　建设单位应当遵守下列规定：
（一）自绿化工程竣工验收合格之日起十五个工作日内，将相关资料报送住房和城乡建设行政主管部门备案；
（二）自备案之日起十五个工作日内，在建设项目所在地显著位置设置绿地平面图并标明绿地面积；
（三）自绿化工程竣工验收合格之日起，按照《城市建设档案管理规定》的档案移交时间将绿化工程建设档案移交城建档案管理机构。
期限余量 · 「自备案之日起十五个工作日内」
-/
def left_ff80818179b2b3250179c5d7ae9e09d5 := remaining .workday 15
theorem rule_ff80818179b2b3250179c5d7ae9e09d5 (used : Nat) :
    (∃ r : Int, left_ff80818179b2b3250179c5d7ae9e09d5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818179b2b3250179c5d7ae9e09d5 .workday 14, left_ff80818179b2b3250179c5d7ae9e09d5 .workday 15, left_ff80818179b2b3250179c5d7ae9e09d5 .workday 16, left_ff80818179b2b3250179c5d7ae9e09d5 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第四十九条　违反本条例第三十五条规定，未采取密闭或者其他措施防止物料遗撒的，由市城市管理行政执法部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80818187c296200187cb629e0e245e := inBand 200000 2000000
theorem rule_ff80818187c296200187cb629e0e245e (fen : Nat) :
    fine_ff80818187c296200187cb629e0e245e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818187c296200187cb629e0e245e 199999, fine_ff80818187c296200187cb629e0e245e 200000, fine_ff80818187c296200187cb629e0e245e 2000000, fine_ff80818187c296200187cb629e0e245e 2000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第十一条　工程质量检测单位应当按照法律法规和工程建设标准，在规定范围内开展检测活动，并对检测数据和检测报告的真实性、准确性负责。
发现检测结果不合格的，工程质量检测单位应当自出具检测报告之日起2个工作日内，报告工程所在地住房和城乡建设或者有关行业主管部门。
任何单位和个人不得明示或者暗示工程质量检测单位出具虚假检测报告，不得篡改或者伪造检测报告。
期限余量 · 「自出具检测报告之日起2个工作日内」
-/
def left_ff80818179b2b3250179c5c6e22309af := remaining .workday 2
theorem rule_ff80818179b2b3250179c5c6e22309af (used : Nat) :
    (∃ r : Int, left_ff80818179b2b3250179c5c6e22309af .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80818179b2b3250179c5c6e22309af .workday 1, left_ff80818179b2b3250179c5c6e22309af .workday 2, left_ff80818179b2b3250179c5c6e22309af .workday 3, left_ff80818179b2b3250179c5c6e22309af .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文
第三十四条　违反本条例第十一条第七项规定，由城市管理执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def fine_ff80808171ba0ccc0171c9d4923f0efa := inBand 50000 2000000
theorem rule_ff80808171ba0ccc0171c9d4923f0efa (fen : Nat) :
    fine_ff80808171ba0ccc0171c9d4923f0efa fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_ff80808171ba0ccc0171c9d4923f0efa 49999, fine_ff80808171ba0ccc0171c9d4923f0efa 50000, fine_ff80808171ba0ccc0171c9d4923f0efa 2000000, fine_ff80808171ba0ccc0171c9d4923f0efa 2000001) =
    (false, true, true, false) := by decide

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文
第十四条　经营性停车场的经营者应当依法办理营业执照、税务登记等相关手续，并在取得相关证照之日起十个工作日内向城市管理行政执法部门备案。
经营性停车场变更登记事项或者注销登记的，经营者应当自变更登记事项或者注销登记之日起十个工作日内向城市管理行政执法部门备案。
期限余量 · 「自变更登记事项或者注销登记之日起十个工作日内」
-/
def left_ff808181927f12760193519d64605d85 := remaining .workday 10
theorem rule_ff808181927f12760193519d64605d85 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193519d64605d85 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f12760193519d64605d85 .workday 9, left_ff808181927f12760193519d64605d85 .workday 10, left_ff808181927f12760193519d64605d85 .workday 11, left_ff808181927f12760193519d64605d85 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第十二条　公益性公墓应当在市、县（区）民政部门指定的地域和范围内开展服务，不得跨地域和超范围从事营销墓位等营利性活动。
违反前款规定，由民政部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817a7ad2e7017a7ea0bd900515 := inBand 1000000 3000000
theorem rule_ff8081817a7ad2e7017a7ea0bd900515 (fen : Nat) :
    fine_ff8081817a7ad2e7017a7ea0bd900515 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817a7ad2e7017a7ea0bd900515 999999, fine_ff8081817a7ad2e7017a7ea0bd900515 1000000, fine_ff8081817a7ad2e7017a7ea0bd900515 3000000, fine_ff8081817a7ad2e7017a7ea0bd900515 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第三十条　违反本条例第二十五条、第二十六条第一款规定，擅自占用、征收湿地或者改变湿地用途的，由林业行政主管部门会同有关部门责令停止违法行为，限期恢复，并处一万元以上五万元以下的罚款；逾期未恢复的，处以非法占用或者改变用途湿地每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161282874916b41 := inBand 1000000 5000000
theorem rule_4028abcc612777930161282874916b41 (fen : Nat) :
    fine_4028abcc612777930161282874916b41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282874916b41 999999, fine_4028abcc612777930161282874916b41 1000000, fine_4028abcc612777930161282874916b41 5000000, fine_4028abcc612777930161282874916b41 5000001) =
    (false, true, true, false) := by decide

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文
第十一条　在禁止燃放烟花爆竹的时间、地点，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818a1cb546018a3c4f1f647b19 := inBand 10000 50000
theorem rule_ff8081818a1cb546018a3c4f1f647b19 (fen : Nat) :
    fine_ff8081818a1cb546018a3c4f1f647b19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818a1cb546018a3c4f1f647b19 9999, fine_ff8081818a1cb546018a3c4f1f647b19 10000, fine_ff8081818a1cb546018a3c4f1f647b19 50000, fine_ff8081818a1cb546018a3c4f1f647b19 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第十四条　物业管理委员会自成立之日起三十日内应当将成立情况书面告知物业所在地区（县）住房和城乡建设行政主管部门。
期限余量 · 「自成立之日起三十日内」
-/
def left_2c90e5bb6a291f86016a62efbcda05cc := remaining .day 30
theorem rule_2c90e5bb6a291f86016a62efbcda05cc (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016a62efbcda05cc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb6a291f86016a62efbcda05cc .day 29, left_2c90e5bb6a291f86016a62efbcda05cc .day 30, left_2c90e5bb6a291f86016a62efbcda05cc .day 31, left_2c90e5bb6a291f86016a62efbcda05cc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十六条　违反本条例第十四条规定的，责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818179c0e42e0179c595daee053f := inBand 100000 1000000
theorem rule_ff80818179c0e42e0179c595daee053f (fen : Nat) :
    fine_ff80818179c0e42e0179c595daee053f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818179c0e42e0179c595daee053f 99999, fine_ff80818179c0e42e0179c595daee053f 100000, fine_ff80818179c0e42e0179c595daee053f 1000000, fine_ff80818179c0e42e0179c595daee053f 1000001) =
    (false, true, true, false) := by decide

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文
第十三条　用水户因建设施工等需要临时用水的，应当向节约用水主管部门或者城市节约用水管理部门书面提出临时用水计划。节约用水主管部门或者城市节约用水管理部门应当自收到临时用水计划之日起五个工作日内予以书面答复。
临时用水户应当及时办理临时用水手续，按照规定安装符合要求的用水计量设施、缴纳水费。
期限余量 · 「自收到临时用水计划之日起五个工作日内」
-/
def left_ff80818179b2ae250179c63487f70a37 := remaining .workday 5
theorem rule_ff80818179b2ae250179c63487f70a37 (used : Nat) :
    (∃ r : Int, left_ff80818179b2ae250179c63487f70a37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818179b2ae250179c63487f70a37 .workday 4, left_ff80818179b2ae250179c63487f70a37 .workday 5, left_ff80818179b2ae250179c63487f70a37 .workday 6, left_ff80818179b2ae250179c63487f70a37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
