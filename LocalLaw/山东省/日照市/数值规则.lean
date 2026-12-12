import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文
第五十三条　违反本条例第四十九条第三项规定，未经许可经营旅行社业务的，由文化和旅游主管部门或者综合行政执法部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818def544c018e074a65687e05 := inBand 1000000 10000000
theorem rule_ff8081818def544c018e074a65687e05 (fen : Nat) :
    fine_ff8081818def544c018e074a65687e05 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818def544c018e074a65687e05 999999, fine_ff8081818def544c018e074a65687e05 1000000, fine_ff8081818def544c018e074a65687e05 10000000, fine_ff8081818def544c018e074a65687e05 10000001) =
    (false, true, true, false) := by decide

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文
第三十六条　改变住宅小区配套体育设施用途的，由房地产行政主管部门责令限期改正，给予警告，对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817f3b9178017f71cc20bf1775 := inBand 100000 1000000
theorem rule_ff8081817f3b9178017f71cc20bf1775 (fen : Nat) :
    fine_ff8081817f3b9178017f71cc20bf1775 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817f3b9178017f71cc20bf1775 99999, fine_ff8081817f3b9178017f71cc20bf1775 100000, fine_ff8081817f3b9178017f71cc20bf1775 1000000, fine_ff8081817f3b9178017f71cc20bf1775 1000001) =
    (false, true, true, false) := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第四十五条　违反本条例规定，擅自举办展览、宣传、演出、影视剧拍摄、商业摄影等活动，或者未在指定范围和时间内进行，影响公园管理秩序的，由综合行政执法部门责令改正；拒不改正的，处一千元以上五千元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808177e757ac0177ec980cae0718 := inBand 100000 500000
theorem rule_ff80808177e757ac0177ec980cae0718 (fen : Nat) :
    fine_ff80808177e757ac0177ec980cae0718 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808177e757ac0177ec980cae0718 99999, fine_ff80808177e757ac0177ec980cae0718 100000, fine_ff80808177e757ac0177ec980cae0718 500000, fine_ff80808177e757ac0177ec980cae0718 500001) =
    (false, true, true, false) := by decide

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文
第四十条　擅自改变依法规划建设或者配置的养老服务设施使用性质的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817f245c9f017f24d0448e0a1b := inBand 5000000 10000000
theorem rule_ff8081817f245c9f017f24d0448e0a1b (fen : Nat) :
    fine_ff8081817f245c9f017f24d0448e0a1b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817f245c9f017f24d0448e0a1b 4999999, fine_ff8081817f245c9f017f24d0448e0a1b 5000000, fine_ff8081817f245c9f017f24d0448e0a1b 10000000, fine_ff8081817f245c9f017f24d0448e0a1b 10000001) =
    (false, true, true, false) := by decide

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文
第四十四条　违反本条例规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由住房城乡建设、城市管理、交通运输、水利等负有大气环境保护监督管理职责的部门，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0240e180d5fea := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a0240e180d5fea (fen : Nat) :
    fine_ff8081819ff54ab801a0240e180d5fea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0240e180d5fea 999999, fine_ff8081819ff54ab801a0240e180d5fea 1000000, fine_ff8081819ff54ab801a0240e180d5fea 10000000, fine_ff8081819ff54ab801a0240e180d5fea 10000001) =
    (false, true, true, false) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第三十二条　在城市道路两侧和公共场所擅自堆放、摆放、晾晒粮食、海产品、渔网及其他物品的，由综合行政执法部门责令停止违法行为，限期清理；逾期未清理的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_2c90e5bb681ce12801686000e86b12fc := inBand 50000 500000
theorem rule_2c90e5bb681ce12801686000e86b12fc (fen : Nat) :
    fine_2c90e5bb681ce12801686000e86b12fc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5bb681ce12801686000e86b12fc 49999, fine_2c90e5bb681ce12801686000e86b12fc 50000, fine_2c90e5bb681ce12801686000e86b12fc 500000, fine_2c90e5bb681ce12801686000e86b12fc 500001) =
    (false, true, true, false) := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文
第三十七条　人民法院、人民检察院、公安机关、海关和市场监督管理等部门依法追缴的涉案文物，应当登记造册，妥善保管，并在结案后三十日内无偿交还失主或者移交给同级文物行政部门。
期限余量 · 「三十日内」
-/
def left_ff808081752b7d43017587b03a2d530c := remaining .day 30
theorem rule_ff808081752b7d43017587b03a2d530c (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017587b03a2d530c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d43017587b03a2d530c .day 29, left_ff808081752b7d43017587b03a2d530c .day 30, left_ff808081752b7d43017587b03a2d530c .day 31, left_ff808081752b7d43017587b03a2d530c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文
第三十八条　违反本条例规定，茶叶生产经营者在种植管理中使用国家禁止使用的农业投入品或者其他有毒有害物质，尚不构成犯罪的，由农业农村主管部门或者综合行政执法部门责令停止生产经营、追回已经销售的茶叶鲜叶，对违法生产经营的茶叶鲜叶进行无害化处理或者予以监督销毁，没收违法所得，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的茶叶鲜叶货值金额不足一万元的，并处十万元以上十五万元以下的罚款，货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对农户，并处一千元以上一万元以下的罚款；情节严重的，有许可证的吊销许可证，并可以由公安机关对其直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181927f0e7b0193f79ff10a5e57 := inBand 100000 1000000
theorem rule_ff808181927f0e7b0193f79ff10a5e57 (fen : Nat) :
    fine_ff808181927f0e7b0193f79ff10a5e57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0193f79ff10a5e57 99999, fine_ff808181927f0e7b0193f79ff10a5e57 100000, fine_ff808181927f0e7b0193f79ff10a5e57 1000000, fine_ff808181927f0e7b0193f79ff10a5e57 1000001) =
    (false, true, true, false) := by decide

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文
第三十条　公共停车场和提供有偿服务的道路停车泊位经营者或者管理者，应当在投入使用后十日内通过全市统一的智慧停车管理平台提交相关材料。
公共停车场应当提供以下材料：
（一）停车场权属材料及基本信息；
（二）停车场规划设计图及交通组织方案；
（三）停车场安全管理制度和突发事件应急预案；
（四）停车场闸道技术参数、收费方案、计时计费设施清单。
提供有偿服务的道路停车泊位应当提供以下材料：
（一）经营者、管理者的基本信息；
（二）道路停车泊位的基本信息；
（三）道路停车泊位的平面示意图和彩色照片；
（四）有权进行经营的证明材料。
经营者或者管理者应当对所提交材料的真实性、合法性负责。
公共停车场和提供有偿服务的道路停车泊位变更经营者、管理者或者停业的，应当自变更、停业之日起十日内通过智慧停车管理平台变更相关信息。
期限余量 · 「自变更、停业之日起十日内」
-/
def left_ff8081818364da140183ea2a2ad416dd := remaining .day 10
theorem rule_ff8081818364da140183ea2a2ad416dd (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183ea2a2ad416dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364da140183ea2a2ad416dd .day 9, left_ff8081818364da140183ea2a2ad416dd .day 10, left_ff8081818364da140183ea2a2ad416dd .day 11, left_ff8081818364da140183ea2a2ad416dd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文
第五十三条　违反本条例第二十五条第一款规定，违法圈占沙滩，限制他人正常通行、亲近海洋活动的，由海洋发展部门责令改正；拒不改正的，对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a0240f72da6911 := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a0240f72da6911 (fen : Nat) :
    fine_ff8081819ff541ea01a0240f72da6911 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0240f72da6911 199999, fine_ff8081819ff541ea01a0240f72da6911 200000, fine_ff8081819ff541ea01a0240f72da6911 2000000, fine_ff8081819ff541ea01a0240f72da6911 2000001) =
    (false, true, true, false) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文
第三十五条　违反本条例第二十三条第一款、第二款规定的，由渔业行政主管部门责令改正，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款，并责令停产停业整顿。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081817f214a63017f24d298d11f62 := inBand 2000000 5000000
theorem rule_ff8081817f214a63017f24d298d11f62 (fen : Nat) :
    fine_ff8081817f214a63017f24d298d11f62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817f214a63017f24d298d11f62 1999999, fine_ff8081817f214a63017f24d298d11f62 2000000, fine_ff8081817f214a63017f24d298d11f62 5000000, fine_ff8081817f214a63017f24d298d11f62 5000001) =
    (false, true, true, false) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十三条　业主委员会应当自选举产生之日起三十日内，持业主大会决议、业主大会议事规则、管理规约、业主委员会委员名单和基本情况等资料，向物业所在地县（区）人民政府物业主管部门和乡镇人民政府、街道办事处备案。
前款规定的备案事项变更的，业主委员会应当自变更之日起三十日内书面报告备案单位，并在物业服务区域内显著位置公告。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff808181927f0e7b0193f7a4150b5e7c := remaining .day 30
theorem rule_ff808181927f0e7b0193f7a4150b5e7c (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193f7a4150b5e7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193f7a4150b5e7c .day 29, left_ff808181927f0e7b0193f7a4150b5e7c .day 30, left_ff808181927f0e7b0193f7a4150b5e7c .day 31, left_ff808181927f0e7b0193f7a4150b5e7c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文
第四十三条　生活垃圾收集、运输单位违反本条例第十六条规定，混装混运已分类生活垃圾的，由综合行政执法部门责令改正；情节严重的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a024103df7691a := inBand 5000000 50000000
theorem rule_ff8081819ff541ea01a024103df7691a (fen : Nat) :
    fine_ff8081819ff541ea01a024103df7691a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a024103df7691a 4999999, fine_ff8081819ff541ea01a024103df7691a 5000000, fine_ff8081819ff541ea01a024103df7691a 50000000, fine_ff8081819ff541ea01a024103df7691a 50000001) =
    (false, true, true, false) := by decide

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文
第三十九条　违反本条例第二十九条第三款、第三十条第二款规定，擅自在绿道驾驶机动车或者驾驶机动车驶入沙滩的，由公安机关交通管理部门责令驶离；处警告或者二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54ab801a02411ad7f6154 := inBand 2000 20000
theorem rule_ff8081819ff54ab801a02411ad7f6154 (fen : Nat) :
    fine_ff8081819ff54ab801a02411ad7f6154 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a02411ad7f6154 1999, fine_ff8081819ff54ab801a02411ad7f6154 2000, fine_ff8081819ff54ab801a02411ad7f6154 20000, fine_ff8081819ff54ab801a02411ad7f6154 20001) =
    (false, true, true, false) := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文
第三十三条　违反本条例规定，有下列行为之一的，由生态环境部门责令停止违法行为，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和水源保护无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54a6401a02412fd797f3f := inBand 10000000 50000000
theorem rule_ff8081819ff54a6401a02412fd797f3f (fen : Nat) :
    fine_ff8081819ff54a6401a02412fd797f3f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a02412fd797f3f 9999999, fine_ff8081819ff54a6401a02412fd797f3f 10000000, fine_ff8081819ff54a6401a02412fd797f3f 50000000, fine_ff8081819ff54a6401a02412fd797f3f 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
