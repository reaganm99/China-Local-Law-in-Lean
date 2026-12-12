import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文
第二十三条　违反本条例第十八条第五项规定，在禁烧区域露天焚烧秸秆、落叶等产生烟尘污染物质的，由县级以上人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081817e008eb5017e052671d50cf1 := inBand 50000 200000
theorem rule_ff8081817e008eb5017e052671d50cf1 (fen : Nat) :
    fine_ff8081817e008eb5017e052671d50cf1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817e008eb5017e052671d50cf1 49999, fine_ff8081817e008eb5017e052671d50cf1 50000, fine_ff8081817e008eb5017e052671d50cf1 200000, fine_ff8081817e008eb5017e052671d50cf1 200001) =
    (false, true, true, false) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第二十九条　常务委员会表决通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人大常务委员会批准。
期限余量 · 「自通过之日起十五日内」
-/
def left_4028abcc61277793016127e241e62131 := remaining .day 15
theorem rule_4028abcc61277793016127e241e62131 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e241e62131 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127e241e62131 .day 14, left_4028abcc61277793016127e241e62131 .day 15, left_4028abcc61277793016127e241e62131 .day 16, left_4028abcc61277793016127e241e62131 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第十条　养犬人应当自首次领取狂犬病免疫证明之日起三十日内到城市管理行政执法部门指定的地点办理养犬登记。
期限余量 · 「自首次领取狂犬病免疫证明之日起三十日内」
-/
def left_ff80808171e9e18101727936ba7d7792 := remaining .day 30
theorem rule_ff80808171e9e18101727936ba7d7792 (used : Nat) :
    (∃ r : Int, left_ff80808171e9e18101727936ba7d7792 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808171e9e18101727936ba7d7792 .day 29, left_ff80808171e9e18101727936ba7d7792 .day 30, left_ff80808171e9e18101727936ba7d7792 .day 31, left_ff80808171e9e18101727936ba7d7792 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文
第九条　建设单位或者个人在建设工程开工前，应当委托具有相应资质的测绘单位进行定位、放线。定位、放线后，建设单位或者个人应当持书面申请及定位、放线测量报告等相关材料向市自然资源部门申请验线。地下管线工程应当在覆土前申请验线。市自然资源部门应当自接到书面申请之日起五日内现场核验放线情况。
期限余量 · 「自然资源部门应当自接到书面申请之日起五日内」
-/
def left_ff808081777d0c940177cdb0a0514fad := remaining .day 5
theorem rule_ff808081777d0c940177cdb0a0514fad (used : Nat) :
    (∃ r : Int, left_ff808081777d0c940177cdb0a0514fad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808081777d0c940177cdb0a0514fad .day 4, left_ff808081777d0c940177cdb0a0514fad .day 5, left_ff808081777d0c940177cdb0a0514fad .day 6, left_ff808081777d0c940177cdb0a0514fad .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第三十一条　违反本条例第二十四条第五项规定，阻碍热经营企业对供热设施进行维护、抢修、更新改造的，由城市管理行政执法部门予以警告，责令改正；拒不改正的，对个人处三百元以上二千元以下罚款，对单位处三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def fine_ff808181844230ec0184a387a6f32fdf := inBand 300000 500000
theorem rule_ff808181844230ec0184a387a6f32fdf (fen : Nat) :
    fine_ff808181844230ec0184a387a6f32fdf fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff808181844230ec0184a387a6f32fdf 299999, fine_ff808181844230ec0184a387a6f32fdf 300000, fine_ff808181844230ec0184a387a6f32fdf 500000, fine_ff808181844230ec0184a387a6f32fdf 500001) =
    (false, true, true, false) := by decide

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文
第十一条　单位、个人应当及时清除管理范围内的积雪，并就近堆放至区环境卫生主管部门指定的地点。
禁止任何单位和个人向城市绿化带、树穴、垃圾收集设施内倾倒积雪。违反本规定，由区环境卫生主管部门责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80808176f4df37017739699ac95a92 := inBand 10000 50000
theorem rule_ff80808176f4df37017739699ac95a92 (fen : Nat) :
    fine_ff80808176f4df37017739699ac95a92 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80808176f4df37017739699ac95a92 9999, fine_ff80808176f4df37017739699ac95a92 10000, fine_ff80808176f4df37017739699ac95a92 50000, fine_ff80808176f4df37017739699ac95a92 50001) =
    (false, true, true, false) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第三十条　违反本条例第二十二条规定，使用未经检疫或者检疫不合格的异地苗木进行城市绿化的，由城市绿化行政主管部门责令限期改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_2c90e5ba681ce0d401684b439bf50a6f := inBand 50000 500000
theorem rule_2c90e5ba681ce0d401684b439bf50a6f (fen : Nat) :
    fine_2c90e5ba681ce0d401684b439bf50a6f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5ba681ce0d401684b439bf50a6f 49999, fine_2c90e5ba681ce0d401684b439bf50a6f 50000, fine_2c90e5ba681ce0d401684b439bf50a6f 500000, fine_2c90e5ba681ce0d401684b439bf50a6f 500001) =
    (false, true, true, false) := by decide

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文
第七条　违反本规定第六条规定，以刻画、喷涂、胶贴等难以清除的方式发布小广告的，由城市管理行政执法部门责令清除，对行为人处一千元以上五千元以下罚款；对组织者处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0931019410a6ba7748ec := inBand 1000000 5000000
theorem rule_ff808181927f0931019410a6ba7748ec (fen : Nat) :
    fine_ff808181927f0931019410a6ba7748ec fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0931019410a6ba7748ec 999999, fine_ff808181927f0931019410a6ba7748ec 1000000, fine_ff808181927f0931019410a6ba7748ec 5000000, fine_ff808181927f0931019410a6ba7748ec 5000001) =
    (false, true, true, false) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文
第二十一条　违反本条例第十一条第二款规定，在居民住宅小区业主共有的和公园、广场、步行街等公共场所的道路、场地上挖掘未遵守相关施工规定的，由区城市管理行政执法部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080817703add201773960a97a43da := inBand 100000 1000000
theorem rule_ff8080817703add201773960a97a43da (fen : Nat) :
    fine_ff8080817703add201773960a97a43da fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080817703add201773960a97a43da 99999, fine_ff8080817703add201773960a97a43da 100000, fine_ff8080817703add201773960a97a43da 1000000, fine_ff8080817703add201773960a97a43da 1000001) =
    (false, true, true, false) := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十九条　违反本条例第六条第二项、第七条第二项、第八条规定，新建、改建、扩建相关建设项目的，由市、县生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181a1440cda01a1853f48ad2e97 := inBand 10000000 50000000
theorem rule_ff808181a1440cda01a1853f48ad2e97 (fen : Nat) :
    fine_ff808181a1440cda01a1853f48ad2e97 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181a1440cda01a1853f48ad2e97 9999999, fine_ff808181a1440cda01a1853f48ad2e97 10000000, fine_ff808181a1440cda01a1853f48ad2e97 50000000, fine_ff808181a1440cda01a1853f48ad2e97 50000001) =
    (false, true, true, false) := by decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第二十四条　违反本条例第十五条规定，临时停车场擅自停止使用或者改作他用的，由城市管理行政执法部门责令限期改正；逾期未改正的，处一千元以上一万元以下罚款，并注销审批手续。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081736bb19d017452809cf0105d := inBand 100000 1000000
theorem rule_ff808081736bb19d017452809cf0105d (fen : Nat) :
    fine_ff808081736bb19d017452809cf0105d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081736bb19d017452809cf0105d 99999, fine_ff808081736bb19d017452809cf0105d 100000, fine_ff808081736bb19d017452809cf0105d 1000000, fine_ff808081736bb19d017452809cf0105d 1000001) =
    (false, true, true, false) := by decide

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文
第十七条　违反本条例第十条规定的，由水行政主管部门按照下列规定予以处罚：
（一）违反第一至四项规定之一的，责令其纠正违法行为，恢复原状或者采取其他补救措施，并视情节和危害程度，可以处一万元以上五万元以下罚款。对可能导致生态环境污染的行为，由相关行政主管部门依据生态环境保护的法律法规进行处罚；
（二）违反第五项规定的，责令其纠正违法行为，恢复原状，采取补救措施，没收违法所得，赔偿损失，可以处一万元以上五万元以下罚款；
（三）违反第六项规定的，责令其纠正违法行为，恢复原状，可以处一千元以上五千元以下罚款；
（四）违反第七项规定的，责令其纠正违法行为，恢复原状，可以处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181a1440cda01a175e7d2b25595 := inBand 100000 500000
theorem rule_ff808181a1440cda01a175e7d2b25595 (fen : Nat) :
    fine_ff808181a1440cda01a175e7d2b25595 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a1440cda01a175e7d2b25595 99999, fine_ff808181a1440cda01a175e7d2b25595 100000, fine_ff808181a1440cda01a175e7d2b25595 500000, fine_ff808181a1440cda01a175e7d2b25595 500001) =
    (false, true, true, false) := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第三十八条　违反本条例第三十条规定，人员聚集场所和易孳生病媒生物场所未设置病媒生物预防控制设施的，由卫生健康主管部门责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff80818187c29b50018828eb748f2159 := inBand 100000 300000
theorem rule_ff80818187c29b50018828eb748f2159 (fen : Nat) :
    fine_ff80818187c29b50018828eb748f2159 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff80818187c29b50018828eb748f2159 99999, fine_ff80818187c29b50018828eb748f2159 100000, fine_ff80818187c29b50018828eb748f2159 300000, fine_ff80818187c29b50018828eb748f2159 300001) =
    (false, true, true, false) := by decide

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文
第十三条　违反本条例第九条第二款规定，在禁养区内新建、扩建畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报市人民政府责令拆除或者关闭。在饮用水水源保护区新建、扩建畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081818c24df58018c8a18b1b4515c := inBand 3000000 10000000
theorem rule_ff8081818c24df58018c8a18b1b4515c (fen : Nat) :
    fine_ff8081818c24df58018c8a18b1b4515c fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818c24df58018c8a18b1b4515c 2999999, fine_ff8081818c24df58018c8a18b1b4515c 3000000, fine_ff8081818c24df58018c8a18b1b4515c 10000000, fine_ff8081818c24df58018c8a18b1b4515c 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
