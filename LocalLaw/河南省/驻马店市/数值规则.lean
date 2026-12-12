import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文
第三十六条　违反本条例第三十一条第三款规定的，由新闻出版行政部门会同有关部门共同查处，没收违法所得，给予通报批评，并处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817e9b2546017ed3cbd92d4f0c := inBand 1000000 3000000
theorem rule_ff8081817e9b2546017ed3cbd92d4f0c (fen : Nat) :
    fine_ff8081817e9b2546017ed3cbd92d4f0c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817e9b2546017ed3cbd92d4f0c 999999, fine_ff8081817e9b2546017ed3cbd92d4f0c 1000000, fine_ff8081817e9b2546017ed3cbd92d4f0c 3000000, fine_ff8081817e9b2546017ed3cbd92d4f0c 3000001) =
    (false, true, true, false) := by decide

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文
第十六条　违反本条例第十四条第三项规定的，由农村生活垃圾治理主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由农村生活垃圾治理主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a08074c8210f9c := inBand 10000 100000
theorem rule_ff8081819ff54ab801a08074c8210f9c (fen : Nat) :
    fine_ff8081819ff54ab801a08074c8210f9c fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a08074c8210f9c 9999, fine_ff8081819ff54ab801a08074c8210f9c 10000, fine_ff8081819ff54ab801a08074c8210f9c 100000, fine_ff8081819ff54ab801a08074c8210f9c 100001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文
第二十三条　城市公共供水企业应当建立供水管线信息系统，将供水管线信息接入城市智慧管理平台，并将新建、改建、扩建、废弃的供水管线信息档案及时报送城市建设档案管理机构。
城市公共供水企业因办理管线选址及规划手续需要地下管线综合管理信息的，城市建设档案管理机构应当在七个工作日内无偿提供。
期限余量 · 「七个工作日内」
-/
def left_ff8081819ff54a6401a0807656e471cd := remaining .workday 7
theorem rule_ff8081819ff54a6401a0807656e471cd (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0807656e471cd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819ff54a6401a0807656e471cd .workday 6, left_ff8081819ff54a6401a0807656e471cd .workday 7, left_ff8081819ff54a6401a0807656e471cd .workday 8, left_ff8081819ff54a6401a0807656e471cd .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文
第三十四条　违反本条例第十一条第一款规定的，由交通运输主管部门责令恢复原状或者赔偿损失，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181857bc62f0185818deb3d0b76 := inBand 100000 500000
theorem rule_ff808181857bc62f0185818deb3d0b76 (fen : Nat) :
    fine_ff808181857bc62f0185818deb3d0b76 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181857bc62f0185818deb3d0b76 99999, fine_ff808181857bc62f0185818deb3d0b76 100000, fine_ff808181857bc62f0185818deb3d0b76 500000, fine_ff808181857bc62f0185818deb3d0b76 500001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第五十条　违反第二十条规定，占用城市道路两侧的公共区域从事经营性车辆维修、清洗的，责令改正；拒不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54ab801a0807543ea0fa5 := inBand 50000 200000
theorem rule_ff8081819ff54ab801a0807543ea0fa5 (fen : Nat) :
    fine_ff8081819ff54ab801a0807543ea0fa5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a0807543ea0fa5 49999, fine_ff8081819ff54ab801a0807543ea0fa5 50000, fine_ff8081819ff54ab801a0807543ea0fa5 200000, fine_ff8081819ff54ab801a0807543ea0fa5 200001) =
    (false, true, true, false) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文
第四十条　违反本条例第二十五条第一款规定，擅自移植、砍伐树木的，责令停止侵害，并处每株二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a08075b39871c9 := inBand 200000 2000000
theorem rule_ff8081819ff54a6401a08075b39871c9 (fen : Nat) :
    fine_ff8081819ff54a6401a08075b39871c9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08075b39871c9 199999, fine_ff8081819ff54a6401a08075b39871c9 200000, fine_ff8081819ff54a6401a08075b39871c9 2000000, fine_ff8081819ff54a6401a08075b39871c9 2000001) =
    (false, true, true, false) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文
第三十八条　违反本条例第二十二条规定，矿产资源开采和加工企业未按照规定采取抑尘措施的，由生态环境主管部门责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a080730f991c40 := inBand 5000000 10000000
theorem rule_ff8081819ff541ea01a080730f991c40 (fen : Nat) :
    fine_ff8081819ff541ea01a080730f991c40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a080730f991c40 4999999, fine_ff8081819ff541ea01a080730f991c40 5000000, fine_ff8081819ff541ea01a080730f991c40 10000000, fine_ff8081819ff541ea01a080730f991c40 10000001) =
    (false, true, true, false) := by decide

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文
第十四条　违反本规定第五条第一款第四项规定，物业服务企业未及时劝阻和制止占用消防车通道、电动车不当充电和其他妨碍居民住宅区消防安全行为，或者未及时履行报告义务，情节较轻的，由消防救援机构责令改正，予以警告；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818ba420dc018bb1af8eea4a2a := inBand 100000 500000
theorem rule_ff8081818ba420dc018bb1af8eea4a2a (fen : Nat) :
    fine_ff8081818ba420dc018bb1af8eea4a2a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818ba420dc018bb1af8eea4a2a 99999, fine_ff8081818ba420dc018bb1af8eea4a2a 100000, fine_ff8081818ba420dc018bb1af8eea4a2a 500000, fine_ff8081818ba420dc018bb1af8eea4a2a 500001) =
    (false, true, true, false) := by decide

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文
第三十一条　违反本条例规定，按照以下规定予以处罚：
（一）擅自采石、采矿、挖砂、取土的，由自然资源和规划主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，并处以违法所得百分之三十以上百分之五十以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款。
（二）新建、改建或者扩建宾馆、招待所、培训中心、疗养院、商品住宅以及与山体保护无关的其他建筑，或者新建风力发电项目的，由自然资源和规划主管部门责令停止建设，尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
（三）擅自新建、扩建公墓的，由民政部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
（四）毁林开垦的，由林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款；致使森林、林木受到毁坏的，依法赔偿损失。
（五）滥伐林木的，由林业主管部门责令补种滥伐株数五倍的树木，并处滥伐林木价值二倍以上五倍以下的罚款。
毁林开垦、滥伐林木，拒不补种树木或者补种不符合国家有关规定的，由林业主管部门代为补种，所需费用由违法者支付。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a080744f230f8e := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a080744f230f8e (fen : Nat) :
    fine_ff8081819ff54ab801a080744f230f8e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a080744f230f8e 4999999, fine_ff8081819ff54ab801a080744f230f8e 5000000, fine_ff8081819ff54ab801a080744f230f8e 10000000, fine_ff8081819ff54ab801a080744f230f8e 10000001) =
    (false, true, true, false) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第三十九条　违反本条例第二十四条规定的，由燃气主管部门或者其他负有监督管理职责的部门责令限期改正；逾期不改正的，对单位可以处一万元以上十万元以下罚款，对个人可以处一百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818190734f1d0190a4565d0a6f2a := inBand 1000000 10000000
theorem rule_ff80818190734f1d0190a4565d0a6f2a (fen : Nat) :
    fine_ff80818190734f1d0190a4565d0a6f2a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818190734f1d0190a4565d0a6f2a 999999, fine_ff80818190734f1d0190a4565d0a6f2a 1000000, fine_ff80818190734f1d0190a4565d0a6f2a 10000000, fine_ff80818190734f1d0190a4565d0a6f2a 10000001) =
    (false, true, true, false) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第十四条　电梯使用单位对电梯的使用安全负责，应当做好下列电梯安全管理工作：
（一）建立应急救援等安全管理制度和电梯安全技术档案，实行一梯一档；
（二）依法配备电梯安全管理人员，明确各自岗位职责，并在管理区域内公示；
（三）制定电梯事故应急预案并按照规定组织应急演练；
（四）每日开展一次电梯安全巡检，每周至少组织一次安全隐患排查，每月至少进行一次电梯安全日常管理和风险隐患排查治理情况总结，并形成日管控、周排查、月调度记录；
（五）发现电梯存在安全隐患时，立即进行处理，情况紧急时，可以决定停止使用电梯，并立即通知电梯维护保养单位予以消除；
（六）发生电梯事故的，采取必要应急措施，保护事故现场，立即通知维护保养单位组织排险救援，并及时报告事故所在地市场监督管理部门；
（七）按照规定办理电梯使用登记，电梯使用单位变更时，自变更之日起三日内向新的电梯使用单位移交电梯的全部安全技术档案；
（八）确保电梯应急救援通道畅通，电梯应急照明、紧急报警、通话、视频监控等装置有效运行；
（九）在电梯轿厢内、出入口的明显位置张贴安全注意事项、电梯安全相关的标志、标识；
（十）委托取得相应资质的单位实施维护保养，监督电梯维护保养单位定期对电梯进行维护保养，并对维护保养记录进行确认；
（十一）电梯需要停止使用的，切断电梯主电源并在显著位置设置停用标识，采取必要的安全防护措施，并公告停止使用的情况；
（十二）法律、法规以及安全技术规范规定的其他要求。
非电梯故障等安全原因，住宅电梯的使用单位不得停用电梯或者限制业主乘用电梯。
期限余量 · 「自变更之日起三日内」
-/
def left_ff8081819150415e019197f9039453df := remaining .day 3
theorem rule_ff8081819150415e019197f9039453df (used : Nat) :
    (∃ r : Int, left_ff8081819150415e019197f9039453df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819150415e019197f9039453df .day 2, left_ff8081819150415e019197f9039453df .day 3, left_ff8081819150415e019197f9039453df .day 4, left_ff8081819150415e019197f9039453df .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第三十条　违反本条例第十三条第二款规定的，由属地县级公安机关责令改正，处六万元以上十万元以下罚款。
罚款区间 · 「六万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a08073d8600f85 := inBand 6000000 10000000
theorem rule_ff8081819ff54ab801a08073d8600f85 (fen : Nat) :
    fine_ff8081819ff54ab801a08073d8600f85 fen = true ↔ 6000000 ≤ fen ∧ fen - 6000000 ≤ 4000000 :=
  offset_iff 6000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08073d8600f85 5999999, fine_ff8081819ff54ab801a08073d8600f85 6000000, fine_ff8081819ff54ab801a08073d8600f85 10000000, fine_ff8081819ff54ab801a08073d8600f85 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
