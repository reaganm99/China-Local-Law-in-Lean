import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第十四条　公安机关应当自收到养犬登记申请材料之日起七个工作日内完成审核。符合条件的，予以登记，核发养犬登记证、犬牌；不符合条件的，不予登记并书面说明理由。
期限余量 · 「自收到养犬登记申请材料之日起七个工作日内」
-/
def left_ff80808177e75f880179076241695f6a := remaining .workday 7
theorem rule_ff80808177e75f880179076241695f6a (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880179076241695f6a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808177e75f880179076241695f6a .workday 6, left_ff80808177e75f880179076241695f6a .workday 7, left_ff80808177e75f880179076241695f6a .workday 8, left_ff80808177e75f880179076241695f6a .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文
第四十一条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由生活垃圾管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以下的罚款。
违反本条例规定，随意倾倒、抛撒、焚烧或者堆放生活垃圾的，由生活垃圾管理部门责令改正，对单位处五万元以上五十万元以下的罚款，没收违法所得；个人有该项行为的，责令改正，处一百元以上五百元以下的罚款，没收违法所得。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819014ec3f019034aed7e81463 := inBand 10000 50000
theorem rule_ff8081819014ec3f019034aed7e81463 (fen : Nat) :
    fine_ff8081819014ec3f019034aed7e81463 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819014ec3f019034aed7e81463 9999, fine_ff8081819014ec3f019034aed7e81463 10000, fine_ff8081819014ec3f019034aed7e81463 50000, fine_ff8081819014ec3f019034aed7e81463 50001) =
    (false, true, true, false) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文
第四十五条　违反本条例第十八条第二款第一项规定的，由县（市、区）人民政府交通运输主管部门或者乡镇人民政府责令停止违法行为，限期改正；造成公路路面损坏、污染或者影响公路畅通的，可以处5千元以下的罚款；
违反本条例第十八条第二款第二项规定的，由县（市、区）人民政府交通运输主管部门或者乡镇人民政府责令改正，处2万元以上10万元以下的罚款；
违反本条例第十八条第二款第三项规定，可能危及公路安全的，由县（市、区）人民政府交通运输主管部门或者乡镇人民政府责令改正，可以处3万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff808181844232f701857635f62c5d00 := inBand 2000000 10000000
theorem rule_ff808181844232f701857635f62c5d00 (fen : Nat) :
    fine_ff808181844232f701857635f62c5d00 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181844232f701857635f62c5d00 1999999, fine_ff808181844232f701857635f62c5d00 2000000, fine_ff808181844232f701857635f62c5d00 10000000, fine_ff808181844232f701857635f62c5d00 10000001) =
    (false, true, true, false) := by decide

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文
第二十二条　违反本规定第十六条规定，拒不执行停产或者限产、停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由负有相应生态环境保护监督管理职责的部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080817282cc93017291df63e609b2 := inBand 1000000 10000000
theorem rule_ff8080817282cc93017291df63e609b2 (fen : Nat) :
    fine_ff8080817282cc93017291df63e609b2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080817282cc93017291df63e609b2 999999, fine_ff8080817282cc93017291df63e609b2 1000000, fine_ff8080817282cc93017291df63e609b2 10000000, fine_ff8080817282cc93017291df63e609b2 10000001) =
    (false, true, true, false) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第三十一条　违反本条例规定，森林、林木、林地的经营单位或者个人未履行森林防火责任的，由县级以上地方人民政府林业主管部门责令改正，对个人处五百元以上五千元以下的罚款，对单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817a388fca017a600912d026cb := inBand 1000000 5000000
theorem rule_ff8081817a388fca017a600912d026cb (fen : Nat) :
    fine_ff8081817a388fca017a600912d026cb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817a388fca017a600912d026cb 999999, fine_ff8081817a388fca017a600912d026cb 1000000, fine_ff8081817a388fca017a600912d026cb 5000000, fine_ff8081817a388fca017a600912d026cb 5000001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第三十六条　违反本条例第二十条规定的，责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_2c90e5b9688824190168a730225108a6 := inBand 5000 20000
theorem rule_2c90e5b9688824190168a730225108a6 (fen : Nat) :
    fine_2c90e5b9688824190168a730225108a6 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5b9688824190168a730225108a6 4999, fine_2c90e5b9688824190168a730225108a6 5000, fine_2c90e5b9688824190168a730225108a6 20000, fine_2c90e5b9688824190168a730225108a6 20001) =
    (false, true, true, false) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第二十二条　用户对快递服务质量不满意的，可以向经营快递业务的企业投诉，经营快递业务的企业应当自接到投诉之日起七日内予以处理并将处理结果告知用户。
用户对投诉处理结果不满意或者投诉没有得到及时处理的，可以向邮政管理部门申诉，邮政管理部门应当自接到申诉之日起三十日内作出答复。经营快递业务的企业应当配合邮政管理部门处理申诉，并自接到邮政管理部门转告的申诉事项之日起十日内反馈结果。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff80818198411ad9019863372bd82c0f := remaining .day 7
theorem rule_ff80818198411ad9019863372bd82c0f (used : Nat) :
    (∃ r : Int, left_ff80818198411ad9019863372bd82c0f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818198411ad9019863372bd82c0f .day 6, left_ff80818198411ad9019863372bd82c0f .day 7, left_ff80818198411ad9019863372bd82c0f .day 8, left_ff80818198411ad9019863372bd82c0f .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文
第十七条　配套建设教育设施的建设单位应当在建设工程竣工验收备案之日起九十日内，按照协议约定要求和配套建设教育设施监管要求，将教育设施及其建设档案资料移交教育行政部门，并协助办理不动产登记手续。
期限余量 · 「九十日内」
-/
def left_ff808181927f0e7b019642c6191b6b16 := remaining .day 90
theorem rule_ff808181927f0e7b019642c6191b6b16 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019642c6191b6b16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181927f0e7b019642c6191b6b16 .day 89, left_ff808181927f0e7b019642c6191b6b16 .day 90, left_ff808181927f0e7b019642c6191b6b16 .day 91, left_ff808181927f0e7b019642c6191b6b16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第三十二条　在禁止吸烟场所吸烟的，由卫生行政主管部门责令改正，并处五十元以上一百元以下罚款；拒不改正的，处二百元罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_2c90e5b96c128b4c016daa6f02a03073 := inBand 5000 10000
theorem rule_2c90e5b96c128b4c016daa6f02a03073 (fen : Nat) :
    fine_2c90e5b96c128b4c016daa6f02a03073 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_2c90e5b96c128b4c016daa6f02a03073 4999, fine_2c90e5b96c128b4c016daa6f02a03073 5000, fine_2c90e5b96c128b4c016daa6f02a03073 10000, fine_2c90e5b96c128b4c016daa6f02a03073 10001) =
    (false, true, true, false) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文
第五十三条　违反本条例第四十四条第三款规定，急救网络医院对急救站（点）及其院前医疗急救救治医疗行为，采取个人承包或者变相承包方式运营的，由卫生健康行政主管部门责令对院前医疗急救业务停业整顿，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081752b7d4301756e26f62e3fa9 := inBand 1000000 5000000
theorem rule_ff808081752b7d4301756e26f62e3fa9 (fen : Nat) :
    fine_ff808081752b7d4301756e26f62e3fa9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d4301756e26f62e3fa9 999999, fine_ff808081752b7d4301756e26f62e3fa9 1000000, fine_ff808081752b7d4301756e26f62e3fa9 5000000, fine_ff808081752b7d4301756e26f62e3fa9 5000001) =
    (false, true, true, false) := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第十八条　产生餐厨废弃物的单位和个人违反本条例规定的，由市、县（市、区）人民政府市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处按照下列规定予以处罚：
（一）未将餐厨废弃物单独投放于专用收集容器内的，责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处一百元以下罚款；
（二）未将餐厨废弃物交由具备相应资质条件的单位进行无害化处理的，责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款，对个人处二百元以上五百元以下罚款；
（三）将餐厨废弃物随意倾倒、抛撒、堆放或者焚烧的，责令改正，没收违法所得，对单位处五万元以上五十万元以下罚款；对个人处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818e750bc6018ee63d81a23c67 := inBand 10000 50000
theorem rule_ff8081818e750bc6018ee63d81a23c67 (fen : Nat) :
    fine_ff8081818e750bc6018ee63d81a23c67 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818e750bc6018ee63d81a23c67 9999, fine_ff8081818e750bc6018ee63d81a23c67 10000, fine_ff8081818e750bc6018ee63d81a23c67 50000, fine_ff8081818e750bc6018ee63d81a23c67 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
