import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文
第二十六条　享受市、县（市、区）财政支持的金华两头乌保种单位，擅自以转让、遗弃、销毁等方式处理受保护的金华两头乌遗传资源，造成遗传资源损失的，由农业农村主管部门责令改正，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181968021090196c884ce4a70b0 := inBand 10000000 50000000
theorem rule_ff808181968021090196c884ce4a70b0 (fen : Nat) :
    fine_ff808181968021090196c884ce4a70b0 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181968021090196c884ce4a70b0 9999999, fine_ff808181968021090196c884ce4a70b0 10000000, fine_ff808181968021090196c884ce4a70b0 50000000, fine_ff808181968021090196c884ce4a70b0 50000001) =
    (false, true, true, false) := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第二十三条　违反本条例第十二条第一款规定，建设活动结束后，建设单位未及时清理场地、恢复原貌或者原有功能的，由金华双龙风景名胜区管理机构责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817fd9834101802736d1a171ce := inBand 200000 1000000
theorem rule_ff8081817fd9834101802736d1a171ce (fen : Nat) :
    fine_ff8081817fd9834101802736d1a171ce fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817fd9834101802736d1a171ce 199999, fine_ff8081817fd9834101802736d1a171ce 200000, fine_ff8081817fd9834101802736d1a171ce 1000000, fine_ff8081817fd9834101802736d1a171ce 1000001) =
    (false, true, true, false) := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第十五条　传统村落保护发展规划经批准后，乡（镇）人民政府、街道办事处应当自批准之日起三十日内向社会公布。
经批准的传统村落保护发展规划，不得擅自修改。有下列情形之一，确需修改的，应当按照原审批程序报送审批：
（一）因自然灾害或者重大事故等原因，致使保护发展规划的内容需要作出修改的；
（二）因国家、省重大建设工程确需修改的；
（三）确需修改的其他情形。
期限余量 · 「自批准之日起三十日内」
-/
def left_2c90e5bb6a291f86016b9c0cce6e2889 := remaining .day 30
theorem rule_2c90e5bb6a291f86016b9c0cce6e2889 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016b9c0cce6e2889 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb6a291f86016b9c0cce6e2889 .day 29, left_2c90e5bb6a291f86016b9c0cce6e2889 .day 30, left_2c90e5bb6a291f86016b9c0cce6e2889 .day 31, left_2c90e5bb6a291f86016b9c0cce6e2889 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文
第二十三条　农村生活垃圾收集、运输、处理经营者违反本条例规定，未建立农村生活垃圾管理台账或者台账信息记录不真实、不完整的，或者未在作业车辆上标示明显分类标识的，由环境卫生主管部门责令限期改正；逾期未改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081819ff54ab801a06b4189ca3421 := inBand 50000 300000
theorem rule_ff8081819ff54ab801a06b4189ca3421 (fen : Nat) :
    fine_ff8081819ff54ab801a06b4189ca3421 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a06b4189ca3421 49999, fine_ff8081819ff54ab801a06b4189ca3421 50000, fine_ff8081819ff54ab801a06b4189ca3421 300000, fine_ff8081819ff54ab801a06b4189ca3421 300001) =
    (false, true, true, false) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文
第五十一条　市人民代表大会常务委员会应当自地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会。
期限余量 · 「自地方性法规公布之日起十五日内」
-/
def left_4028abcc612777930161280f93f45001 := remaining .day 15
theorem rule_4028abcc612777930161280f93f45001 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280f93f45001 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280f93f45001 .day 14, left_4028abcc612777930161280f93f45001 .day 15, left_4028abcc612777930161280f93f45001 .day 16, left_4028abcc612777930161280f93f45001 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文
第十五条　单位和个人不得擅自在道路两侧和公共场地堆放物品。
违反前款规定的，责令限期改正，可以处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff8080816fbc57c101709e4e28072dda := inBand 20000 200000
theorem rule_ff8080816fbc57c101709e4e28072dda (fen : Nat) :
    fine_ff8080816fbc57c101709e4e28072dda fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8080816fbc57c101709e4e28072dda 19999, fine_ff8080816fbc57c101709e4e28072dda 20000, fine_ff8080816fbc57c101709e4e28072dda 200000, fine_ff8080816fbc57c101709e4e28072dda 200001) =
    (false, true, true, false) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文
第二十条　绿化工程竣工后，建设单位组织竣工验收时，应当告知城市绿化行政主管部门，城市绿化行政主管部门应当参加。
绿化工程经验收合格的，建设单位应当自验收合格之日起十五日内，将绿化工程的竣工验收资料报送城市绿化行政主管部门。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff8081817d7e7116017d8ef8cf412432 := remaining .day 15
theorem rule_ff8081817d7e7116017d8ef8cf412432 (used : Nat) :
    (∃ r : Int, left_ff8081817d7e7116017d8ef8cf412432 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817d7e7116017d8ef8cf412432 .day 14, left_ff8081817d7e7116017d8ef8cf412432 .day 15, left_ff8081817d7e7116017d8ef8cf412432 .day 16, left_ff8081817d7e7116017d8ef8cf412432 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文
第二十条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。禁止将油烟直接排入下水道。
排放油烟的餐饮服务业经营者应当至少每季度对油烟净化设施进行一次清洗维护并记录。记录保存期限不少于一年。
违反本条第一款规定的，由综合行政执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a06b41623c4318 := inBand 500000 5000000
theorem rule_ff8081819ff541ea01a06b41623c4318 (fen : Nat) :
    fine_ff8081819ff541ea01a06b41623c4318 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b41623c4318 499999, fine_ff8081819ff541ea01a06b41623c4318 500000, fine_ff8081819ff541ea01a06b41623c4318 5000000, fine_ff8081819ff541ea01a06b41623c4318 5000001) =
    (false, true, true, false) := by decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文
第三十九条　违反本条例第三十三条规定，居家养老服务机构及其从业人员侵害老年人合法权益的，由民政部门予以警告；情节严重的，对居家养老服务机构处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181844230ec018533ce30911c7d := inBand 300000 3000000
theorem rule_ff808181844230ec018533ce30911c7d (fen : Nat) :
    fine_ff808181844230ec018533ce30911c7d fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181844230ec018533ce30911c7d 299999, fine_ff808181844230ec018533ce30911c7d 300000, fine_ff808181844230ec018533ce30911c7d 3000000, fine_ff808181844230ec018533ce30911c7d 3000001) =
    (false, true, true, false) := by decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文
第三十四条　违反本条例第十一条第九项规定，非机动车未在规定地点有序停放的，由公安机关交通管理部门或者综合行政执法部门按照各自职责责令改正，处警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def fine_ff80808175265dd401752a662c5903dc := inBand 500 5000
theorem rule_ff80808175265dd401752a662c5903dc (fen : Nat) :
    fine_ff80808175265dd401752a662c5903dc fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (fine_ff80808175265dd401752a662c5903dc 499, fine_ff80808175265dd401752a662c5903dc 500, fine_ff80808175265dd401752a662c5903dc 5000, fine_ff80808175265dd401752a662c5903dc 5001) =
    (false, true, true, false) := by decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文
第三十四条　违反本条例第十二条规定，排污口未按规定设立标志牌的，由生态环境主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a06b41cbec432a := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a06b41cbec432a (fen : Nat) :
    fine_ff8081819ff541ea01a06b41cbec432a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b41cbec432a 199999, fine_ff8081819ff541ea01a06b41cbec432a 200000, fine_ff8081819ff541ea01a06b41cbec432a 1000000, fine_ff8081819ff541ea01a06b41cbec432a 1000001) =
    (false, true, true, false) := by decide

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文
第二十二条　违反本条例第十六条第四款规定，运营维护责任单位因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能，未按照原标准恢复的，由负责该设施监管的住房城乡建设、交通运输、水利等主管部门按照职责责令限期恢复或者采取其他补救措施；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818c24da9e018cfc71ab9238d1 := inBand 500000 5000000
theorem rule_ff8081818c24da9e018cfc71ab9238d1 (fen : Nat) :
    fine_ff8081818c24da9e018cfc71ab9238d1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818c24da9e018cfc71ab9238d1 499999, fine_ff8081818c24da9e018cfc71ab9238d1 500000, fine_ff8081818c24da9e018cfc71ab9238d1 5000000, fine_ff8081818c24da9e018cfc71ab9238d1 5000001) =
    (false, true, true, false) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第十四条　业主委员会由五至十一人的单数委员组成，设主任一名，副主任若干名，每届任期为三至五年。
业主委员会可以设立候补委员，其中候补委员所占比例不得超过委员会总人数的三分之一，其选举产生规则、任职资格和职务终止规则与业主委员会委员相同。业主委员会委员出现空缺时，由候补委员按照得票多少依次递补。
业主委员会应当自选举产生之日起三十日内，向所在地县级物业主管部门备案。业主委员会备案的内容发生变更的，应当重新备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081819dba0be4019dce1ec9e4390f := remaining .day 30
theorem rule_ff8081819dba0be4019dce1ec9e4390f (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dce1ec9e4390f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819dba0be4019dce1ec9e4390f .day 29, left_ff8081819dba0be4019dce1ec9e4390f .day 30, left_ff8081819dba0be4019dce1ec9e4390f .day 31, left_ff8081819dba0be4019dce1ec9e4390f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第二十六条　违反本条例第十一条规定，未配置或者安装电梯安全运行管理智能化装置或者视频监控的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128299dbe6c79 := inBand 500000 3000000
theorem rule_4028abcc61277793016128299dbe6c79 (fen : Nat) :
    fine_4028abcc61277793016128299dbe6c79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128299dbe6c79 499999, fine_4028abcc61277793016128299dbe6c79 500000, fine_4028abcc61277793016128299dbe6c79 3000000, fine_4028abcc61277793016128299dbe6c79 3000001) =
    (false, true, true, false) := by decide

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文
第十三条　违反本规定第九条规定存放烟花爆竹的，由公安机关没收违法存放的烟花爆竹，可以并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8080816e885374016e91fd63e872f3 := inBand 10000 50000
theorem rule_ff8080816e885374016e91fd63e872f3 (fen : Nat) :
    fine_ff8080816e885374016e91fd63e872f3 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080816e885374016e91fd63e872f3 9999, fine_ff8080816e885374016e91fd63e872f3 10000, fine_ff8080816e885374016e91fd63e872f3 50000, fine_ff8080816e885374016e91fd63e872f3 50001) =
    (false, true, true, false) := by decide

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文
第十一条　违反本规定，有下列情形之一的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款：
（一）出租人未按照第四条第二项规定设立租赁信息牌或者公示信息与实际情况不相符；
（二）承租人未按照第五条第一项规定公示信息或者公示信息与实际情况不相符；
（三）出租人未按照第八条规定设置逃生警报装置。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f127601931a9b0d690acb := inBand 100000 500000
theorem rule_ff808181927f127601931a9b0d690acb (fen : Nat) :
    fine_ff808181927f127601931a9b0d690acb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f127601931a9b0d690acb 99999, fine_ff808181927f127601931a9b0d690acb 100000, fine_ff808181927f127601931a9b0d690acb 500000, fine_ff808181927f127601931a9b0d690acb 500001) =
    (false, true, true, false) := by decide

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文
第二十六条　违反本条例规定，在不可移动红色资源保护范围内进行工程建设或者爆破、钻探、挖掘等作业损害红色资源的，由文化和旅游主管部门责令恢复原状，对单位处三千元以上三万元以下罚款，对个人处三百元以上三千元以下罚款；造成严重后果的，对单位处三万元以上三十万元以下罚款，对个人处三千元以上三万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_ff80818188c8b06b01894407afff10bf := inBand 3000000 30000000
theorem rule_ff80818188c8b06b01894407afff10bf (fen : Nat) :
    fine_ff80818188c8b06b01894407afff10bf fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff80818188c8b06b01894407afff10bf 2999999, fine_ff80818188c8b06b01894407afff10bf 3000000, fine_ff80818188c8b06b01894407afff10bf 30000000, fine_ff80818188c8b06b01894407afff10bf 30000001) =
    (false, true, true, false) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第二十一条　市交通运输主管部门、轨道交通运营单位应当公开投诉、建议受理方式，方便乘客投诉、建议。
轨道交通运营单位应当自受理乘客投诉之日起七个工作日内作出答复。乘客对答复有异议的，可以向市交通运输主管部门申诉。市交通运输主管部门应当自受理乘客申诉之日起十个工作日内将调查情况、处理结果告知投诉人。
期限余量 · 「自受理乘客投诉之日起七个工作日内」
-/
def left_ff8081817b9fa3e0017bbe07f29756a0 := remaining .workday 7
theorem rule_ff8081817b9fa3e0017bbe07f29756a0 (used : Nat) :
    (∃ r : Int, left_ff8081817b9fa3e0017bbe07f29756a0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817b9fa3e0017bbe07f29756a0 .workday 6, left_ff8081817b9fa3e0017bbe07f29756a0 .workday 7, left_ff8081817b9fa3e0017bbe07f29756a0 .workday 8, left_ff8081817b9fa3e0017bbe07f29756a0 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
