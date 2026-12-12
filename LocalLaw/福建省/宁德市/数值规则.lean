import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文
第三十三条　违反本条例第十四条第一款规定，违法使用泡沫制品、塑料瓶以及其他不符合海洋环境保护要求材料建造海水养殖设施的，由负有海洋生态环境保护监督管理职责的部门依法责令限期改正和采取补救措施，有违法所得的，没收其违法所得；情节严重的，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a19baa3cce0cbf := inBand 1000000 10000000
theorem rule_ff808181a1440bbc01a19baa3cce0cbf (fen : Nat) :
    fine_ff808181a1440bbc01a19baa3cce0cbf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1440bbc01a19baa3cce0cbf 999999, fine_ff808181a1440bbc01a19baa3cce0cbf 1000000, fine_ff808181a1440bbc01a19baa3cce0cbf 10000000, fine_ff808181a1440bbc01a19baa3cce0cbf 10000001) =
    (false, true, true, false) := by decide

/- 《宁德市公筷公勺使用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a
原文
第五条　餐饮服务提供者未按规定提供公筷公勺的，由市场监督管理部门责令改正；拒不改正的，对个体工商户处五十元罚款，对其他餐饮服务提供者处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181927f09310192b89eaf2d3b8a := inBand 10000 50000
theorem rule_ff808181927f09310192b89eaf2d3b8a (fen : Nat) :
    fine_ff808181927f09310192b89eaf2d3b8a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181927f09310192b89eaf2d3b8a 9999, fine_ff808181927f09310192b89eaf2d3b8a 10000, fine_ff808181927f09310192b89eaf2d3b8a 50000, fine_ff808181927f09310192b89eaf2d3b8a 50001) =
    (false, true, true, false) := by decide

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文
第三十四条　停车场经营者或者管理者有下列情形之一的，由公安机关交通管理部门责令限期改正；逾期不改正的，按照下列规定处罚：
（一）违反本条例第十九条第一款、第二款规定，未按照规定备案的，处以一千元以上五千元以下罚款；
（二）违反本条例第二十条第一项、第二项规定，未履行相应职责的，处以一千元以上三千元以下的罚款；
（三）违反本条例第二十条第八项规定，未按照规定统一采集停车数据、未实时向停车信息系统传输准确停车数据的，处以五千元的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_2c90e5ba6200715a0164350c1766752a := inBand 100000 300000
theorem rule_2c90e5ba6200715a0164350c1766752a (fen : Nat) :
    fine_2c90e5ba6200715a0164350c1766752a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5ba6200715a0164350c1766752a 99999, fine_2c90e5ba6200715a0164350c1766752a 100000, fine_2c90e5ba6200715a0164350c1766752a 300000, fine_2c90e5ba6200715a0164350c1766752a 300001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十四条　违反本条例第十三条规定，影响门店美观、整洁的，由城市管理主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80808175265dd40175727c2be640a9 := inBand 50000 200000
theorem rule_ff80808175265dd40175727c2be640a9 (fen : Nat) :
    fine_ff80808175265dd40175727c2be640a9 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80808175265dd40175727c2be640a9 49999, fine_ff80808175265dd40175727c2be640a9 50000, fine_ff80808175265dd40175727c2be640a9 200000, fine_ff80808175265dd40175727c2be640a9 200001) =
    (false, true, true, false) := by decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文
第二十六条　违反本条例第十四条第二款规定，擅自将规划预留的幼儿园建设用地挪作他用的，由市、县人民政府自然资源主管部门责令交还土地，并处非法占用土地每平方米十元以上三十元以下罚款。
违反本条例第十四条第二款规定，擅自将已建成幼儿园改作他用的，由市、县（区）人民政府城市管理主管部门责令限期恢复原状；逾期不改正的，由市、县（区）人民政府城市管理主管部门处以幼儿园建筑面积每平方米五十元以上一百元以下罚款并依法强制执行恢复原状。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_2c90e5b96a292396016b40a4f92f1da5 := inBand 5000 10000
theorem rule_2c90e5b96a292396016b40a4f92f1da5 (fen : Nat) :
    fine_2c90e5b96a292396016b40a4f92f1da5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_2c90e5b96a292396016b40a4f92f1da5 4999, fine_2c90e5b96a292396016b40a4f92f1da5 5000, fine_2c90e5b96a292396016b40a4f92f1da5 10000, fine_2c90e5b96a292396016b40a4f92f1da5 10001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二十条　设置非大型户外广告的，设置人应当在设置后五个工作日内向县（市、区）城市管理主管部门备案，并提交以下材料:
（一）备案信息表；
（二）营业执照或者其他证明主体资格的有效文件；
（三）设置位置、形式、材料、尺寸、现场彩色照片等说明文件；
（四）设置的场地或者场所等载体的所有权或使用权证明文件；
（五）安全措施承诺书。
备案信息发生变更的，设置人应当自变更之日起五个工作日内办理备案变更手续。
期限余量 · 「自变更之日起五个工作日内」
-/
def left_ff8081817d283474017d3714717a4029 := remaining .workday 5
theorem rule_ff8081817d283474017d3714717a4029 (used : Nat) :
    (∃ r : Int, left_ff8081817d283474017d3714717a4029 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817d283474017d3714717a4029 .workday 4, left_ff8081817d283474017d3714717a4029 .workday 5, left_ff8081817d283474017d3714717a4029 .workday 6, left_ff8081817d283474017d3714717a4029 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文
第二十五条　违反本条例第二十三条规定的，按照下列规定予以处罚：
（一）违反第一项规定，在木拱廊桥上吸烟、焚烧祭祀品或者在保护范围内燃放烟花爆竹的，由公安机关责令停止违法行为，处一百元以上五百元以下罚款；
（二）违反第二项规定，擅自拆除木拱廊桥及其附属物的，由文化和旅游主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款；
（三）违反第三项规定，在木拱廊桥上安装、敷设与保护无关的设备、管线的，由文化和旅游主管部门责令停止违法行为，限期拆除或者恢复原状，并对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；
（四）违反第四项规定，损毁或者擅自移动、拆除木拱廊桥保护标志、界桩界标的，由文化和旅游主管部门责令限期恢复原状，给予警告；逾期不恢复原状的，对单位处一千元以上五千元以下的罚款，对个人处五百元以上一千元以下的罚款；
（五）违反第五项规定，在木拱廊桥及其附属物上实施刻划、涂污或者任意张贴广告等行为的，由公安机关处警告或者二百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081818c24df58018c67e536546b84 := inBand 100000 500000
theorem rule_ff8081818c24df58018c67e536546b84 (fen : Nat) :
    fine_ff8081818c24df58018c67e536546b84 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818c24df58018c67e536546b84 99999, fine_ff8081818c24df58018c67e536546b84 100000, fine_ff8081818c24df58018c67e536546b84 500000, fine_ff8081818c24df58018c67e536546b84 500001) =
    (false, true, true, false) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第二十四条　违反本条例第九条规定，从事拼装、加装、改装电动自行车经营性活动的，由市场监督管理部门处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818182ee3a4d0182f35df80c141d := inBand 200000 1000000
theorem rule_ff80818182ee3a4d0182f35df80c141d (fen : Nat) :
    fine_ff80818182ee3a4d0182f35df80c141d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818182ee3a4d0182f35df80c141d 199999, fine_ff80818182ee3a4d0182f35df80c141d 200000, fine_ff80818182ee3a4d0182f35df80c141d 1000000, fine_ff80818182ee3a4d0182f35df80c141d 1000001) =
    (false, true, true, false) := by decide

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文
第二十七条　违反本条例第十六条第一项规定的，由公安机关责令限期改正，逾期不改正的，处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff80818198a7ecd40198e062f9fd29c4 := inBand 500000 3000000
theorem rule_ff80818198a7ecd40198e062f9fd29c4 (fen : Nat) :
    fine_ff80818198a7ecd40198e062f9fd29c4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818198a7ecd40198e062f9fd29c4 499999, fine_ff80818198a7ecd40198e062f9fd29c4 500000, fine_ff80818198a7ecd40198e062f9fd29c4 3000000, fine_ff80818198a7ecd40198e062f9fd29c4 3000001) =
    (false, true, true, false) := by decide

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文
第三十四条　违反本条例第十五条第一款规定，流域内水电站不执行最小生态下泄流量的，由县级以上人民政府生态环境主管部门责令限期改正，逾期未改正的，对总装机容量在五万千瓦以下的水电站处五万元以上二十万元以下罚款，对总装机容量在五万千瓦以上的水电站处二十万元罚款。拒不改正的，按照原处罚数额实施按日连续处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff808181a144173201a19ba8cf7a4f0c := inBand 5000000 20000000
theorem rule_ff808181a144173201a19ba8cf7a4f0c (fen : Nat) :
    fine_ff808181a144173201a19ba8cf7a4f0c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181a144173201a19ba8cf7a4f0c 4999999, fine_ff808181a144173201a19ba8cf7a4f0c 5000000, fine_ff808181a144173201a19ba8cf7a4f0c 20000000, fine_ff808181a144173201a19ba8cf7a4f0c 20000001) =
    (false, true, true, false) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文
第二十六条　违反本条例第十四条第六项规定，在饮用水水源保护区建设畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a19bab34a30cc4 := inBand 10000000 50000000
theorem rule_ff808181a1440bbc01a19bab34a30cc4 (fen : Nat) :
    fine_ff808181a1440bbc01a19bab34a30cc4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181a1440bbc01a19bab34a30cc4 9999999, fine_ff808181a1440bbc01a19bab34a30cc4 10000000, fine_ff808181a1440bbc01a19bab34a30cc4 50000000, fine_ff808181a1440bbc01a19bab34a30cc4 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
