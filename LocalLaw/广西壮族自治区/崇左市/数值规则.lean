import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文
第十四条　从事建筑垃圾运输经营活动的企业和个人，应当向建设工程所在地的市容环境卫生行政主管部门申请建筑垃圾运输许可。
申请建筑垃圾运输许可，应当符合下列条件：
（一）依法取得道路运输经营资格；
（二）运输车辆配备全密闭运输机械装置或者密闭苫盖装置，安装行驶记录仪、装卸记录仪及卫星定位等电子装置；
（三）法律、法规、规章规定的其他条件。
市容环境卫生行政主管部门应当自受理申请之日起五个工作日内作出决定。符合条件的，准予许可，并发放建筑垃圾运输标识；不符合条件的，不予许可，并向申请人书面说明理由。
期限余量 · 「自受理申请之日起五个工作日内」
-/
def left_ff8080816f8ed853016f8f37eb8e00c0 := remaining .workday 5
theorem rule_ff8080816f8ed853016f8f37eb8e00c0 (used : Nat) :
    (∃ r : Int, left_ff8080816f8ed853016f8f37eb8e00c0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816f8ed853016f8f37eb8e00c0 .workday 4, left_ff8080816f8ed853016f8f37eb8e00c0 .workday 5, left_ff8080816f8ed853016f8f37eb8e00c0 .workday 6, left_ff8080816f8ed853016f8f37eb8e00c0 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文
第三十二条　违反本条例第十六条第一项规定，采石、采矿、取土，擅自凿山开路等破坏景观和地形地貌的，由县级以上人民政府国土资源主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，同时可以并处二千元以上十万元以下的罚款；对违法开采矿产资源的采矿设备，责令限期拆除。
罚款区间 · 「二千元以上十万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd016653485ad1036c := inBand 200000 10000000
theorem rule_2c90e5bb65c68cfd016653485ad1036c (fen : Nat) :
    fine_2c90e5bb65c68cfd016653485ad1036c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 9800000 :=
  offset_iff 200000 10000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd016653485ad1036c 199999, fine_2c90e5bb65c68cfd016653485ad1036c 200000, fine_2c90e5bb65c68cfd016653485ad1036c 10000000, fine_2c90e5bb65c68cfd016653485ad1036c 10000001) =
    (false, true, true, false) := by decide

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文
第十八条　违反本条例第八条、第九条、第十条、第十三条规定，在禁止燃放烟花爆竹的区域、场所、时段燃放烟花爆竹的，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止违法行为，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80818179b2b3250179ca27af710e6f := inBand 10000 50000
theorem rule_ff80818179b2b3250179ca27af710e6f (fen : Nat) :
    fine_ff80818179b2b3250179ca27af710e6f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80818179b2b3250179ca27af710e6f 9999, fine_ff80818179b2b3250179ca27af710e6f 10000, fine_ff80818179b2b3250179ca27af710e6f 50000, fine_ff80818179b2b3250179ca27af710e6f 50001) =
    (false, true, true, false) := by decide

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文
第二十六条　违反本条例第十九条规定，在白头叶猴栖息地范围内的坡积裙开荒垦植的，由自然保护区管理机构或者县级以上林业主管部门没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对坡积裙造成破坏的，可以处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817e00906b017e08ed90221d46 := inBand 100000 1000000
theorem rule_ff8081817e00906b017e08ed90221d46 (fen : Nat) :
    fine_ff8081817e00906b017e08ed90221d46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817e00906b017e08ed90221d46 99999, fine_ff8081817e00906b017e08ed90221d46 100000, fine_ff8081817e00906b017e08ed90221d46 1000000, fine_ff8081817e00906b017e08ed90221d46 1000001) =
    (false, true, true, false) := by decide

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文
第十条　违反本规定第四条第二款、第六条第一项、第三项规定的，由市、县级城市管理综合执法部门按照以下规定予以处罚：
（一）
在县级人民政府划定的区域、时段外从事露天烧烤经营活动或者为露天烧烤经营活动提供场地的，责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款；
（二）未安装合格的油烟排放净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治；
（三）未铺设防油污渗漏地垫的，责令改正，通报批评，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff80818181d821ec018210797e991cf3 := inBand 20000 100000
theorem rule_ff80818181d821ec018210797e991cf3 (fen : Nat) :
    fine_ff80818181d821ec018210797e991cf3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818181d821ec018210797e991cf3 19999, fine_ff80818181d821ec018210797e991cf3 20000, fine_ff80818181d821ec018210797e991cf3 100000, fine_ff80818181d821ec018210797e991cf3 100001) =
    (false, true, true, false) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文
第二十三条　违反本条例第十八条第三项规定，新建、改建、扩建坟墓的，由民政部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80808176f4df370176f9e688340681 := inBand 500000 2000000
theorem rule_ff80808176f4df370176f9e688340681 (fen : Nat) :
    fine_ff80808176f4df370176f9e688340681 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808176f4df370176f9e688340681 499999, fine_ff80808176f4df370176f9e688340681 500000, fine_ff80808176f4df370176f9e688340681 2000000, fine_ff80808176f4df370176f9e688340681 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
