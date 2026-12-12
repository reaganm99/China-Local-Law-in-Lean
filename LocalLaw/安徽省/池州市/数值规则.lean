import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文
第二十一条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报送省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127d9cd2d18b4 := remaining .day 15
theorem rule_4028abcc61277793016127d9cd2d18b4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d9cd2d18b4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d9cd2d18b4 .day 14, left_4028abcc61277793016127d9cd2d18b4 .day 15, left_4028abcc61277793016127d9cd2d18b4 .day 16, left_4028abcc61277793016127d9cd2d18b4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文
第六条　市和县、区人民政府应当持续优化企业开办和注销办理流程。企业开办实行市场主体登记、公章刻制、银行开户、涉税业务办理、社保登记、住房公积金缴存登记等集成办理，涉及事项一网填报、合并申请、一次办理。除依法需要实质审查、前置许可外，开办企业手续齐全的，应当在一个工作日内办结。推行企业注销网上一体化服务和证照并销改革。
推进市场主体证照事项一网通办、一照准营、一码共享，按照国家规定探索实行商事登记确认制和市场准营承诺即入制，推行一照多址改革，持续深化证照分离改革。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f093101941b2db21e6987 := remaining .workday 1
theorem rule_ff808181927f093101941b2db21e6987 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101941b2db21e6987 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f093101941b2db21e6987 .workday 0, left_ff808181927f093101941b2db21e6987 .workday 1, left_ff808181927f093101941b2db21e6987 .workday 2, left_ff808181927f093101941b2db21e6987 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第十二条　符合首次业主大会会议召开条件，但是未及时召开的，建设单位、前期物业服务企业或者业主可以向街道办事处或者乡镇人民政府书面申请召开首次业主大会会议。街道办事处或者乡镇人民政府应当自接到申请之日起四十五日内，组织成立业主大会会议筹备组，筹备召开首次业主大会会议。
老旧小区成立首次业主大会所需的信息资料，由街道办事处或者乡镇人民政府负责查询，有关部门应当依法予以配合。
期限余量 · 「自接到申请之日起四十五日内」
-/
def left_ff80818187c296200187efe61fe474ff := remaining .day 45
theorem rule_ff80818187c296200187efe61fe474ff (used : Nat) :
    (∃ r : Int, left_ff80818187c296200187efe61fe474ff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_ff80818187c296200187efe61fe474ff .day 44, left_ff80818187c296200187efe61fe474ff .day 45, left_ff80818187c296200187efe61fe474ff .day 46, left_ff80818187c296200187efe61fe474ff .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第二十四条　违反本条例第十六条第一款第六项规定，发生住宅电梯困人故障，维护保养单位未在规定时间内抵达现场实施救援的，由市场监督管理部门责令改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff80818199e72d6e0199f0f6f2832823 := inBand 2000000 5000000
theorem rule_ff80818199e72d6e0199f0f6f2832823 (fen : Nat) :
    fine_ff80818199e72d6e0199f0f6f2832823 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff80818199e72d6e0199f0f6f2832823 1999999, fine_ff80818199e72d6e0199f0f6f2832823 2000000, fine_ff80818199e72d6e0199f0f6f2832823 5000000, fine_ff80818199e72d6e0199f0f6f2832823 5000001) =
    (false, true, true, false) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第二十八条　任何单位和个人发现走失、遗弃的犬只的，可以将犬只送至犬只收留场所或者告知城市管理行政执法部门进行处理。
犬只收留场所收到能够查证养犬人的犬只，应当自收到之日起五日内通知养犬人领回。养犬人应当自接到通知之日起十五日内领回并承担相关费用；逾期不认领的，按照无主犬只处理。
无主犬只经检疫合格的，可以由符合条件的养犬人领养。
期限余量 · 「自接到通知之日起十五日内」
-/
def left_ff808181842c261c01844fc3af1f70c1 := remaining .day 15
theorem rule_ff808181842c261c01844fc3af1f70c1 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01844fc3af1f70c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c261c01844fc3af1f70c1 .day 14, left_ff808181842c261c01844fc3af1f70c1 .day 15, left_ff808181842c261c01844fc3af1f70c1 .day 16, left_ff808181842c261c01844fc3af1f70c1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文
第二十二条　违反本条例第十六条第一款规定，供水单位供水水质不符合国家规定标准的，由水行政主管部门责令改正，处二万元以上十万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181927f093101941b28f80e6957 := inBand 2000000 10000000
theorem rule_ff808181927f093101941b28f80e6957 (fen : Nat) :
    fine_ff808181927f093101941b28f80e6957 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181927f093101941b28f80e6957 1999999, fine_ff808181927f093101941b28f80e6957 2000000, fine_ff808181927f093101941b28f80e6957 10000000, fine_ff808181927f093101941b28f80e6957 10000001) =
    (false, true, true, false) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文
第二十七条　农村村民住房建设施工前，乡镇人民政府应当组织定位放线。乡镇人民政府自收到申请之日起十个工作日内，组织现场定位放线。农村村民住房应当在定位放线的范围内进行建设。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff8081818073c85f01807489439e12cf := remaining .workday 10
theorem rule_ff8081818073c85f01807489439e12cf (used : Nat) :
    (∃ r : Int, left_ff8081818073c85f01807489439e12cf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818073c85f01807489439e12cf .workday 9, left_ff8081818073c85f01807489439e12cf .workday 10, left_ff8081818073c85f01807489439e12cf .workday 11, left_ff8081818073c85f01807489439e12cf .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第六十条　违反本条例第三十一条规定，单位未经批准擅自停业、歇业的，由城市管理行政主管部门责令改正，没收违法所得，并处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff54ab801a08a4807b04f19 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a08a4807b04f19 (fen : Nat) :
    fine_ff8081819ff54ab801a08a4807b04f19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a4807b04f19 9999999, fine_ff8081819ff54ab801a08a4807b04f19 10000000, fine_ff8081819ff54ab801a08a4807b04f19 100000000, fine_ff8081819ff54ab801a08a4807b04f19 100000001) =
    (false, true, true, false) := by decide

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文
第二十九条　违反本条例第十条第五项规定，未经批准在街道两侧或者公共场地堆放物料、摆摊设点、出店经营的，由城市管理行政主管部门责令改正，并可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808081752b7d4301754a406d0b1b3a := inBand 10000 50000
theorem rule_ff808081752b7d4301754a406d0b1b3a (fen : Nat) :
    fine_ff808081752b7d4301754a406d0b1b3a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081752b7d4301754a406d0b1b3a 9999, fine_ff808081752b7d4301754a406d0b1b3a 10000, fine_ff808081752b7d4301754a406d0b1b3a 50000, fine_ff808081752b7d4301754a406d0b1b3a 50001) =
    (false, true, true, false) := by decide

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文
第十五条　违反本办法第九条第二款规定，旅游经营者、旅游者未依法在指定的地点分类投放旅游垃圾的，由城市管理行政主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
违反本办法第九条第三款规定，旅游经营者擅自抛撒、倾倒、堆放、焚烧、填埋旅游垃圾的，由城市管理、生态环境等部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上五十万元以下罚款；情节严重的，责令限制生产、停产整治。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54a6401a08a4864d837f4 := inBand 5000000 50000000
theorem rule_ff8081819ff54a6401a08a4864d837f4 (fen : Nat) :
    fine_ff8081819ff54a6401a08a4864d837f4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08a4864d837f4 4999999, fine_ff8081819ff54a6401a08a4864d837f4 5000000, fine_ff8081819ff54a6401a08a4864d837f4 50000000, fine_ff8081819ff54a6401a08a4864d837f4 50000001) =
    (false, true, true, false) := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文
第二十条　违反本条例第十三条规定，公路、铁路、水运、邮政、民航和其他从事运输的单位或者个人无《植物检疫证书》或者货证不符运递松科植物及其制品的，由林检机构责令改正，可以处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181844232f701844fbfb59a3710 := inBand 100000 500000
theorem rule_ff808181844232f701844fbfb59a3710 (fen : Nat) :
    fine_ff808181844232f701844fbfb59a3710 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181844232f701844fbfb59a3710 99999, fine_ff808181844232f701844fbfb59a3710 100000, fine_ff808181844232f701844fbfb59a3710 500000, fine_ff808181844232f701844fbfb59a3710 500001) =
    (false, true, true, false) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第三十七条　违反本条例第二十八条第一款规定，采砂船舶、设备、工具在禁采区滞留的，由水行政主管部门责令改正，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff808181915044450191b1a7b8a7521b := inBand 3000000 5000000
theorem rule_ff808181915044450191b1a7b8a7521b (fen : Nat) :
    fine_ff808181915044450191b1a7b8a7521b fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808181915044450191b1a7b8a7521b 2999999, fine_ff808181915044450191b1a7b8a7521b 3000000, fine_ff808181915044450191b1a7b8a7521b 5000000, fine_ff808181915044450191b1a7b8a7521b 5000001) =
    (false, true, true, false) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文
第三十条　违反本条例第二十一条规定，建设单位未在建设工程项目验收合格后三个月内向城市建设档案行政主管部门报送项目档案资料的，由城市管理行政主管部门责令限期改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816f3cbb3c016f410b993d135a := inBand 1000000 10000000
theorem rule_ff8080816f3cbb3c016f410b993d135a (fen : Nat) :
    fine_ff8080816f3cbb3c016f410b993d135a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816f3cbb3c016f410b993d135a 999999, fine_ff8080816f3cbb3c016f410b993d135a 1000000, fine_ff8080816f3cbb3c016f410b993d135a 10000000, fine_ff8080816f3cbb3c016f410b993d135a 10000001) =
    (false, true, true, false) := by decide

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文
第十九条　违反本条例第十四条第二款规定，物业服务企业以及提供婚庆、宴席、殡仪等服务的经营者，对经营管理区域内违法燃放烟花爆竹的行为，不劝阻或者劝阻无效不举报的，公安机关可以对其处一千元以上两千元以下罚款。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def fine_2c90e5b965c6ae130166f626f41b1369 := inBand 100000 200000
theorem rule_2c90e5b965c6ae130166f626f41b1369 (fen : Nat) :
    fine_2c90e5b965c6ae130166f626f41b1369 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_2c90e5b965c6ae130166f626f41b1369 99999, fine_2c90e5b965c6ae130166f626f41b1369 100000, fine_2c90e5b965c6ae130166f626f41b1369 200000, fine_2c90e5b965c6ae130166f626f41b1369 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
