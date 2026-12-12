import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文
第三十二条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由桥西区人民政府有关部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处20万元以上50万元以下的罚款，对个人并处10万元以上20万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def fine_ff8081818b287dfc018b45d45e040bbf := inBand 10000000 20000000
theorem rule_ff8081818b287dfc018b45d45e040bbf (fen : Nat) :
    fine_ff8081818b287dfc018b45d45e040bbf fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081818b287dfc018b45d45e040bbf 9999999, fine_ff8081818b287dfc018b45d45e040bbf 10000000, fine_ff8081818b287dfc018b45d45e040bbf 20000000, fine_ff8081818b287dfc018b45d45e040bbf 20000001) =
    (false, true, true, false) := by decide

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文
第十七条　违反本条例第十一条、第十二条规定在禁止吸烟的区域吸烟的，责令改正并处五十元以上一百元以下罚款;拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_2c90e5b96c128b4c016daa8b993530e7 := inBand 10000 20000
theorem rule_2c90e5b96c128b4c016daa8b993530e7 (fen : Nat) :
    fine_2c90e5b96c128b4c016daa8b993530e7 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_2c90e5b96c128b4c016daa8b993530e7 9999, fine_2c90e5b96c128b4c016daa8b993530e7 10000, fine_2c90e5b96c128b4c016daa8b993530e7 20000, fine_2c90e5b96c128b4c016daa8b993530e7 20001) =
    (false, true, true, false) := by decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第二十六条　凿井施工单位承建未取得取水批准文件的凿井工程的，以及未按照取水许可审批文件批准的取水地点、凿井深度、开采层段和有关技术规范组织施工的，由市、县级人民政府水行政执法部门责令停止违法行为，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c1016fc2466ea50b6f := inBand 5000000 10000000
theorem rule_ff8080816fbc57c1016fc2466ea50b6f (fen : Nat) :
    fine_ff8080816fbc57c1016fc2466ea50b6f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fc2466ea50b6f 4999999, fine_ff8080816fbc57c1016fc2466ea50b6f 5000000, fine_ff8080816fbc57c1016fc2466ea50b6f 10000000, fine_ff8080816fbc57c1016fc2466ea50b6f 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第四十三条　违反本条例第三十二条规定的，责令改正；拒不改正的，处以二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80808175265dd40175ceefa0ad7ad0 := inBand 2000 5000
theorem rule_ff80808175265dd40175ceefa0ad7ad0 (fen : Nat) :
    fine_ff80808175265dd40175ceefa0ad7ad0 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80808175265dd40175ceefa0ad7ad0 1999, fine_ff80808175265dd40175ceefa0ad7ad0 2000, fine_ff80808175265dd40175ceefa0ad7ad0 5000, fine_ff80808175265dd40175ceefa0ad7ad0 5001) =
    (false, true, true, false) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府城市管理综合行政执法部门给予警告或者责令停止违法行为、限期改正、赔偿损失，并处罚款：
（一）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重的，处二百元以上五百元以下的罚款；
（二）践踏绿地，损伤树木花草，在绿地内堆放杂物、焚烧物品、排放污水的，处三百元以上五百元以下的罚款；
（三）在绿地内取土、挖石、填埋，种植蔬菜等农作物、饲养家禽家畜，损毁绿化设施的，处五百元以上一千元以下的罚款；
（四)在绿地内倾倒有毒有害物质的，处一千元以上三千元以下的罚款；
（五）擅自采挖树木的，处采挖树木价值一倍以上三倍以下的罚款；
（六）因损害绿化行为，造成树木死亡的，处树木基准价值五倍以上十倍以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_2c90e5b9688824190168974d6f8b013e := inBand 100000 300000
theorem rule_2c90e5b9688824190168974d6f8b013e (fen : Nat) :
    fine_2c90e5b9688824190168974d6f8b013e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5b9688824190168974d6f8b013e 99999, fine_2c90e5b9688824190168974d6f8b013e 100000, fine_2c90e5b9688824190168974d6f8b013e 300000, fine_2c90e5b9688824190168974d6f8b013e 300001) =
    (false, true, true, false) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第四十二条　违反本条例规定，在建筑物的公共门厅、疏散通道、楼梯间、安全出口、人员密集场所以及居家、宿舍、办公楼等非集中充电的室内场所停放电动自行车或者为电动自行车充电，危害消防公共安全的，由消防救援机构责令改正；拒不改正的，对经营性单位处二千元以上一万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818199e72c4f019a049a998d60d4 := inBand 200000 1000000
theorem rule_ff80818199e72c4f019a049a998d60d4 (fen : Nat) :
    fine_ff80818199e72c4f019a049a998d60d4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818199e72c4f019a049a998d60d4 199999, fine_ff80818199e72c4f019a049a998d60d4 200000, fine_ff80818199e72c4f019a049a998d60d4 1000000, fine_ff80818199e72c4f019a049a998d60d4 1000001) =
    (false, true, true, false) := by decide

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文
第十五条　违反本条例规定，临时占用湿地期满后未进行生态修复的，由怀来县人民政府有关湿地保护管理部门按照未进行生态修复的湿地面积，处每平方米一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def fine_ff80808171e9e181017249ab5b08635e := inBand 10000 30000
theorem rule_ff80808171e9e181017249ab5b08635e (fen : Nat) :
    fine_ff80808171e9e181017249ab5b08635e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (fine_ff80808171e9e181017249ab5b08635e 9999, fine_ff80808171e9e181017249ab5b08635e 10000, fine_ff80808171e9e181017249ab5b08635e 30000, fine_ff80808171e9e181017249ab5b08635e 30001) =
    (false, true, true, false) := by decide

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文
第二十六条　违反本条例规定，从建筑物、构筑物内向城市公共管理空间抛掷物品的，由城市管理部门或者县级以上人民政府确定的其他行政主管部门责令改正，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181844232f70185764156465d6a := inBand 5000 20000
theorem rule_ff808181844232f70185764156465d6a (fen : Nat) :
    fine_ff808181844232f70185764156465d6a fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181844232f70185764156465d6a 4999, fine_ff808181844232f70185764156465d6a 5000, fine_ff808181844232f70185764156465d6a 20000, fine_ff808181844232f70185764156465d6a 20001) =
    (false, true, true, false) := by decide

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文
第十九条　违反本条例第十二条规定，设计单位未按照有关无障碍设施设计的规范、标准设计无障碍设施的，责令改正，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016daa8eb5933104 := inBand 10000000 30000000
theorem rule_2c90e5b96c128b4c016daa8eb5933104 (fen : Nat) :
    fine_2c90e5b96c128b4c016daa8eb5933104 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016daa8eb5933104 9999999, fine_2c90e5b96c128b4c016daa8eb5933104 10000000, fine_2c90e5b96c128b4c016daa8eb5933104 30000000, fine_2c90e5b96c128b4c016daa8eb5933104 30000001) =
    (false, true, true, false) := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文
第十九条　备案事项发生变更时，停车场的经营者应当自变更之日起十日内向原备案部门进行报备。
停车场停止经营的，应当提前向社会公告。
期限余量 · 「自变更之日起十日内」
-/
def left_ff80818182fddda5018316a962d0345a := remaining .day 10
theorem rule_ff80818182fddda5018316a962d0345a (used : Nat) :
    (∃ r : Int, left_ff80818182fddda5018316a962d0345a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818182fddda5018316a962d0345a .day 9, left_ff80818182fddda5018316a962d0345a .day 10, left_ff80818182fddda5018316a962d0345a .day 11, left_ff80818182fddda5018316a962d0345a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文
第四十三条　违反本条例第二十六条第二款规定，工程建设方案未经审查同意开工建设的，由水行政主管部门责令停止违法行为，依法办理相关手续；工程设施建设严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位承担；影响行洪但尚可采取补救措施的，责令限期采取补救措施，可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80808175265dd401764b3f5d48612f := inBand 1000000 10000000
theorem rule_ff80808175265dd401764b3f5d48612f (fen : Nat) :
    fine_ff80808175265dd401764b3f5d48612f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808175265dd401764b3f5d48612f 999999, fine_ff80808175265dd401764b3f5d48612f 1000000, fine_ff80808175265dd401764b3f5d48612f 10000000, fine_ff80808175265dd401764b3f5d48612f 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十九条　违反本条例第二十一条规定的，由公安部门责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808174681d4a01746b6ca0a40ba3 := inBand 1000000 5000000
theorem rule_ff80808174681d4a01746b6ca0a40ba3 (fen : Nat) :
    fine_ff80808174681d4a01746b6ca0a40ba3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808174681d4a01746b6ca0a40ba3 999999, fine_ff80808174681d4a01746b6ca0a40ba3 1000000, fine_ff80808174681d4a01746b6ca0a40ba3 5000000, fine_ff80808174681d4a01746b6ca0a40ba3 5000001) =
    (false, true, true, false) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第二十七条　业主大会筹备组应当自成立之日起九十日内，在物业所在地街道办事处（乡镇人民政府）的指导下，组织召开首次业主大会会议。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff8081817a388fca017a6118f7632ce4 := remaining .day 90
theorem rule_ff8081817a388fca017a6118f7632ce4 (used : Nat) :
    (∃ r : Int, left_ff8081817a388fca017a6118f7632ce4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817a388fca017a6118f7632ce4 .day 89, left_ff8081817a388fca017a6118f7632ce4 .day 90, left_ff8081817a388fca017a6118f7632ce4 .day 91, left_ff8081817a388fca017a6118f7632ce4 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文
第十六条　违反本条例第十一条规定，由县级以上人民政府农牧、林业主管部门或者其委托的农牧、林业工作机构按照下列规定处理：
(一）在禁牧范围内放牧的，责令其停止违法行为。拒不改正的，可按每只（头）牲畜处以三十元以上九十元以下罚款；致使植被受到破坏的，责令限期恢复植被，造成损失的，依法承担赔偿责任。致使林木受到毁坏的，依法赔偿损失;补种毁坏株数一倍以上三倍以下的树木。拒不补种树木或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门组织代为补种，所需费用由违法者承担。
(二）擅自移动或者毁坏禁牧的标志、界桩、围栏等设施的，责令其限期恢复原状;逾期不恢复原状的，应承担赔偿责任，并可处二百元以上五百元以下罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十元以上九十元以下罚款」
-/
def fine_2c90e5bb6200722a01624b23587634c6 := inBand 3000 9000
theorem rule_2c90e5bb6200722a01624b23587634c6 (fen : Nat) :
    fine_2c90e5bb6200722a01624b23587634c6 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 6000 :=
  offset_iff 3000 9000 fen (by decide)
example : (fine_2c90e5bb6200722a01624b23587634c6 2999, fine_2c90e5bb6200722a01624b23587634c6 3000, fine_2c90e5bb6200722a01624b23587634c6 9000, fine_2c90e5bb6200722a01624b23587634c6 9001) =
    (false, true, true, false) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文
第十八条　尚未纳入保护名录但具有保护价值的对象，经市、蔚县人民政府同意后，可以确定为预先保护对象，并自确定之日起七个工作日内由相关部门向所有权人、使用人发出预先保护通知，告知其应当采取的保护措施。
自预先保护通知送达之日起满一年，预先保护对象未纳入保护名录的，预先保护自行失效。
在预先保护期内，任何单位和个人不得损坏、擅自迁移、拆除预先保护对象。
期限余量 · 「自确定之日起七个工作日内」
-/
def left_ff808181971b86bf019761d79be679e0 := remaining .workday 7
theorem rule_ff808181971b86bf019761d79be679e0 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf019761d79be679e0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181971b86bf019761d79be679e0 .workday 6, left_ff808181971b86bf019761d79be679e0 .workday 7, left_ff808181971b86bf019761d79be679e0 .workday 8, left_ff808181971b86bf019761d79be679e0 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
