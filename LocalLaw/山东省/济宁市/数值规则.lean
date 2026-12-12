import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文
第十一条　犬只应当接受狂犬病免疫接种。在以下时限内，养犬人应当将犬只送至农业农村部门公布的犬只免疫网点接受狂犬病免疫接种：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
犬只免疫接种费用由养犬人承担。盲人饲养的导盲犬和肢体重度残疾人饲养的辅助犬只，免交免疫接种费用。
重点管理区的犬只在免疫接种时植入电子标识。
鼓励养犬人对饲养的犬只实施绝育措施。
期限余量 · 「自养犬人取得犬只之日起十五日内」
-/
def left_2c90e5b96a292396016bac59e0f62ab9 := remaining .day 15
theorem rule_2c90e5b96a292396016bac59e0f62ab9 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016bac59e0f62ab9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96a292396016bac59e0f62ab9 .day 14, left_2c90e5b96a292396016bac59e0f62ab9 .day 15, left_2c90e5b96a292396016bac59e0f62ab9 .day 16, left_2c90e5b96a292396016bac59e0f62ab9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文
第三十六条　禁止在村庄内公共区域随意倾倒厕所粪污。
违反前款规定的，由县（市、区）人民政府确定的监督管理部门责令限期改正；逾期不改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081817f20f69f017f24c82ee73ebb := inBand 10000 50000
theorem rule_ff8081817f20f69f017f24c82ee73ebb (fen : Nat) :
    fine_ff8081817f20f69f017f24c82ee73ebb fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817f20f69f017f24c82ee73ebb 9999, fine_ff8081817f20f69f017f24c82ee73ebb 10000, fine_ff8081817f20f69f017f24c82ee73ebb 50000, fine_ff8081817f20f69f017f24c82ee73ebb 50001) =
    (false, true, true, false) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文
第五十六条　公布地方性法规的常务委员会公告应当载明地方性法规的制定机关、通过日期、批准机关、批准日期、施行日期。
地方性法规应当自批准之日起十日内，与常务委员会公告一并在全市范围内发行的报纸、市人民代表大会网站上全文刊登，并及时在《济宁市人民代表大会常务委员会公报》上全文刊登。
在《济宁市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
期限余量 · 「自批准之日起十日内」
-/
def left_4028abcc61277793016127c641090710 := remaining .day 10
theorem rule_4028abcc61277793016127c641090710 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c641090710 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127c641090710 .day 9, left_4028abcc61277793016127c641090710 .day 10, left_4028abcc61277793016127c641090710 .day 11, left_4028abcc61277793016127c641090710 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文
第四十四条　违反本条例第三十一条第一款规定，责令限期退还、恢复原状，并可按照所占绿地面积处以每平方米二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff80818189b5c3300189fc8cdc17272c := inBand 20000 50000
theorem rule_ff80818189b5c3300189fc8cdc17272c (fen : Nat) :
    fine_ff80818189b5c3300189fc8cdc17272c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818189b5c3300189fc8cdc17272c 19999, fine_ff80818189b5c3300189fc8cdc17272c 20000, fine_ff80818189b5c3300189fc8cdc17272c 50000, fine_ff80818189b5c3300189fc8cdc17272c 50001) =
    (false, true, true, false) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文
第四十七条　从事城市生活垃圾经营性清扫、收集、运输、处理的企业，应当经行政审批服务部门批准。
违反前款规定的，责令改正，给予警告，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817d4c44ae017d54a889df1836 := inBand 1000000 3000000
theorem rule_ff8081817d4c44ae017d54a889df1836 (fen : Nat) :
    fine_ff8081817d4c44ae017d54a889df1836 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817d4c44ae017d54a889df1836 999999, fine_ff8081817d4c44ae017d54a889df1836 1000000, fine_ff8081817d4c44ae017d54a889df1836 3000000, fine_ff8081817d4c44ae017d54a889df1836 3000001) =
    (false, true, true, false) := by decide

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文
第二十九条　违反本条例规定，在当地人民政府禁止的区域和时段露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门责令改正，没收烧烤工具和违法所得，并对单位处二千元以上二万元以下的罚款，对个人处五百元以上一千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a023e44c2c5f36 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a023e44c2c5f36 (fen : Nat) :
    fine_ff8081819ff54ab801a023e44c2c5f36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a023e44c2c5f36 199999, fine_ff8081819ff54ab801a023e44c2c5f36 200000, fine_ff8081819ff54ab801a023e44c2c5f36 2000000, fine_ff8081819ff54ab801a023e44c2c5f36 2000001) =
    (false, true, true, false) := by decide

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文
第九条　为网约车经营者与乘客提供信息中介、交易撮合服务的网约车聚合平台，应当对接入的网约车平台公司进行审核，未在当地取得经营许可的不得接入。
违反前款规定，网约车聚合平台接入未在当地取得经营许可的网约车平台公司的，由交通运输主管部门责令停止违法行为，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818191504445019153dd66c40480 := inBand 1000000 3000000
theorem rule_ff80818191504445019153dd66c40480 (fen : Nat) :
    fine_ff80818191504445019153dd66c40480 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818191504445019153dd66c40480 999999, fine_ff80818191504445019153dd66c40480 1000000, fine_ff80818191504445019153dd66c40480 3000000, fine_ff80818191504445019153dd66c40480 3000001) =
    (false, true, true, false) := by decide

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文
第九条　公民应当自觉践行公共环境文明行为规范，遵守下列规定：
（一）不随地吐痰、便溺，不乱扔垃圾，不乱倒污水；
（二）不在室内公共场所、公共交通工具和其他禁止吸烟的场所吸烟；
（三）爱护公共设施设备，不躺卧公共座椅，不损坏树木花草和绿化设施；
（四）不在建筑物、构筑物的外墙、楼道、电梯，公共设施、路面、线杆、树木或者道路两侧、过街天桥、公园、广场等公共场所乱涂写、乱刻画，或者未经批准张挂、张贴、散发宣传品等；
（五）临街建筑物产权人和经营者应当遵守城镇容貌和环境卫生责任区管理规定，保持建筑物及其周边容貌、环境卫生整洁；
（六）集贸市场、便民网点和流动摊位商户保持摊位及周边清洁；
（七）其他公共环境卫生管理规定和文明行为规范。
违反前款第（二）项规定的，由经营管理单位予以劝阻、制止；不听劝阻、制止的，由卫生健康主管部门处二十元以下罚款。经营管理单位对违反前款第（二）项规定的行为不予劝阻、制止的，由卫生健康主管部门对经营管理单位处五百元以上三千元以下罚款。违反前款其他规定的，依据有关法律、法规处罚。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_2c90e5b96c128b4c016cd75ab47c1996 := inBand 50000 300000
theorem rule_2c90e5b96c128b4c016cd75ab47c1996 (fen : Nat) :
    fine_2c90e5b96c128b4c016cd75ab47c1996 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cd75ab47c1996 49999, fine_2c90e5b96c128b4c016cd75ab47c1996 50000, fine_2c90e5b96c128b4c016cd75ab47c1996 300000, fine_2c90e5b96c128b4c016cd75ab47c1996 300001) =
    (false, true, true, false) := by decide

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文
第六十九条　违反本条例规定，通信、互联网、广播电视等业务经营者与项目建设单位、物业服务企业、业主委员会等签订影响公平竞争的排他性协议，或者以其他方式实施不正当竞争行为的，由市工商行政管理部门责令停止违法行为，可以根据情节处以五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_4028abcc6127779301612814ea82558d := inBand 5000000 20000000
theorem rule_4028abcc6127779301612814ea82558d (fen : Nat) :
    fine_4028abcc6127779301612814ea82558d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_4028abcc6127779301612814ea82558d 4999999, fine_4028abcc6127779301612814ea82558d 5000000, fine_4028abcc6127779301612814ea82558d 20000000, fine_4028abcc6127779301612814ea82558d 20000001) =
    (false, true, true, false) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文
第六十九条　违反本条例规定，餐饮业经营者未设置隔油设施或者其他油污废水处理设施的，由生态环境主管部门、城市管理部门或者其他负有监督管理职责的部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54ab801a023e561335f3a := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a023e561335f3a (fen : Nat) :
    fine_ff8081819ff54ab801a023e561335f3a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a023e561335f3a 99999, fine_ff8081819ff54ab801a023e561335f3a 100000, fine_ff8081819ff54ab801a023e561335f3a 1000000, fine_ff8081819ff54ab801a023e561335f3a 1000001) =
    (false, true, true, false) := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文
第二十六条　市、县（市、区）人民政府自然资源主管部门应当建立投诉举报受理机制。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理情况告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。接受移交的部门对管理职权有异议的，不得再次移交，由本级人民政府指定管理。
期限余量 · 「十个工作日内」
-/
def left_ff8081819aedd63e019b35777f6709e2 := remaining .workday 10
theorem rule_ff8081819aedd63e019b35777f6709e2 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b35777f6709e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819aedd63e019b35777f6709e2 .workday 9, left_ff8081819aedd63e019b35777f6709e2 .workday 10, left_ff8081819aedd63e019b35777f6709e2 .workday 11, left_ff8081819aedd63e019b35777f6709e2 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文
第十五条　在禁止燃放烟花爆竹区域内，从事庆典、婚庆、殡仪等服务的单位或者个人，不得为燃放烟花爆竹提供相关服务。
违反前款规定的，由公安部门责令改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808081736ba7420174422bdb0b00d9 := inBand 100000 500000
theorem rule_ff808081736ba7420174422bdb0b00d9 (fen : Nat) :
    fine_ff808081736ba7420174422bdb0b00d9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081736ba7420174422bdb0b00d9 99999, fine_ff808081736ba7420174422bdb0b00d9 100000, fine_ff808081736ba7420174422bdb0b00d9 500000, fine_ff808081736ba7420174422bdb0b00d9 500001) =
    (false, true, true, false) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文
第十九条　首次业主大会会议应当通过管理规约、业主大会议事规则，选举产生业主委员会。业主委员会产生之日起，筹备组自行解散。
未在规定期限内召开首次业主大会会议的，筹备组自行解散。自筹备组解散之日起三十日内，按照本条例的规定重新组建筹备组。
期限余量 · 「自筹备组解散之日起三十日内」
-/
def left_ff8081818def527b018e073de3aa5210 := remaining .day 30
theorem rule_ff8081818def527b018e073de3aa5210 (used : Nat) :
    (∃ r : Int, left_ff8081818def527b018e073de3aa5210 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818def527b018e073de3aa5210 .day 29, left_ff8081818def527b018e073de3aa5210 .day 30, left_ff8081818def527b018e073de3aa5210 .day 31, left_ff8081818def527b018e073de3aa5210 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文
第三十六条　违反本条例第十五条第一款规定，携带电动车或者其蓄电池进入乘客电梯的，由消防救援机构责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181862ee02d0186352346721eec := inBand 20000 100000
theorem rule_ff808181862ee02d0186352346721eec (fen : Nat) :
    fine_ff808181862ee02d0186352346721eec fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181862ee02d0186352346721eec 19999, fine_ff808181862ee02d0186352346721eec 20000, fine_ff808181862ee02d0186352346721eec 100000, fine_ff808181862ee02d0186352346721eec 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
