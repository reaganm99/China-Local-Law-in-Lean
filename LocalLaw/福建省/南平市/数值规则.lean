import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文
第二十四条　停车场向社会开放提供经营性停车服务的，经营者应当依法办理经营许可手续，在取得商事主体资格之日起十五日内，向所在地的县级城市管理行政主管部门备案登记。办理备案登记需提供营业执照、经营地址以及停车位类型、数量、停车场的平面示意图和方位图。
备案内容发生变更的，停车场经营者应当自变更之日起三十日内向原备案机关备案，及时相应调整或者拆除停车场标志牌。
停车场停止使用的，停车场经营者应当在停止使用的三十日前向社会公告。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff808081752b7d430175727862a64398 := remaining .day 30
theorem rule_ff808081752b7d430175727862a64398 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430175727862a64398 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d430175727862a64398 .day 29, left_ff808081752b7d430175727862a64398 .day 30, left_ff808081752b7d430175727862a64398 .day 31, left_ff808081752b7d430175727862a64398 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文
第十九条　违反本办法第十四条第一项至第五项、第七项规定，由城市园林绿化行政主管部门责令停止违法行为、采取补救措施、赔偿损失，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181a1440cda01a19b6754640a76 := inBand 10000 50000
theorem rule_ff808181a1440cda01a19b6754640a76 (fen : Nat) :
    fine_ff808181a1440cda01a19b6754640a76 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a1440cda01a19b6754640a76 9999, fine_ff808181a1440cda01a19b6754640a76 10000, fine_ff808181a1440cda01a19b6754640a76 50000, fine_ff808181a1440cda01a19b6754640a76 50001) =
    (false, true, true, false) := by decide

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文
第三十三条　违反本办法规定，城市防洪排涝工程设施运营维护单位在汛期不服从防汛指挥机构防汛调度的，由水行政主管部门和城市排水主管部门依据职责责令限期改正；拒不改正的，处一万元以上五万元以下的罚款；造成严重后果的，依法承担相应的赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818c24df58018c67ded1146b69 := inBand 1000000 5000000
theorem rule_ff8081818c24df58018c67ded1146b69 (fen : Nat) :
    fine_ff8081818c24df58018c67ded1146b69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818c24df58018c67ded1146b69 999999, fine_ff8081818c24df58018c67ded1146b69 1000000, fine_ff8081818c24df58018c67ded1146b69 5000000, fine_ff8081818c24df58018c67ded1146b69 5000001) =
    (false, true, true, false) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文
第三十六条　违反本办法第十一条第一款规定，予以警告，责令限期改正；逾期未改正的，对个人处一百元以上五百元以下罚款，对单位处五百元以上二千元以下罚款；责任人是国家机关、社会团体、企事业单位的，可以建议其上级主管部门对直接责任人及其主管人员给予处分。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181a1440bbc01a19b65652a0b38 := inBand 10000 50000
theorem rule_ff808181a1440bbc01a19b65652a0b38 (fen : Nat) :
    fine_ff808181a1440bbc01a19b65652a0b38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a1440bbc01a19b65652a0b38 9999, fine_ff808181a1440bbc01a19b65652a0b38 10000, fine_ff808181a1440bbc01a19b65652a0b38 50000, fine_ff808181a1440bbc01a19b65652a0b38 50001) =
    (false, true, true, false) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文
第十四条　尚未纳入保护名录，建瓯市人民政府初步确认具有保护价值的，可以确定为预先保护对象，并自确定之日起七个工作日内向所有权人、使用权人发出预先保护通知，告知其应当采取的保护措施。
自预先保护通知送达之日起满一年，预先保护对象未纳入保护名录的，预先保护自行失效。
预先保护期间，任何单位和个人不得破坏预先保护对象。因预先保护对有关单位或者个人的合法权益造成损失的，建瓯市人民政府应当依法给予补偿。
期限余量 · 「自确定之日起七个工作日内」
-/
def left_ff80818199e72c4f019a05fd8aa774d0 := remaining .workday 7
theorem rule_ff80818199e72c4f019a05fd8aa774d0 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a05fd8aa774d0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818199e72c4f019a05fd8aa774d0 .workday 6, left_ff80818199e72c4f019a05fd8aa774d0 .workday 7, left_ff80818199e72c4f019a05fd8aa774d0 .workday 8, left_ff80818199e72c4f019a05fd8aa774d0 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文
第十八条　因举办文化、旅游、体育、展览或者节日庆典等活动，需要设置临时性大型户外广告设施的，设置人应当在活动举办的七日前向所在地的城市管理行政主管部门提出申请。申请时应当向城市管理行政主管部门提交以下材料：
（一）申请表；
（二）营业执照或者其他证明主体资格合法的文件；
（三）临时性户外广告设置形式、期限和范围的书面说明；
（四）活动需经有关部门批准的，应当提供批准文件；
（五）安全承诺书。
城市管理行政主管部门应当对申请人提供的材料进行审查。材料齐全、符合许可条件的，城市管理行政主管部门应当自申请办理的三个工作日内作出准予行政许可的决定。
临时性大型户外广告设施设置登记有效期不得超过三十日。许可期满的，设置人应当自期满之日起二日内拆除，并将载体恢复原状。
期限余量 · 「自期满之日起二日内」
-/
def left_ff80808177e75f880178fd3c8d6a4da1 := remaining .day 2
theorem rule_ff80808177e75f880178fd3c8d6a4da1 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fd3c8d6a4da1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff80808177e75f880178fd3c8d6a4da1 .day 1, left_ff80808177e75f880178fd3c8d6a4da1 .day 2, left_ff80808177e75f880178fd3c8d6a4da1 .day 3, left_ff80808177e75f880178fd3c8d6a4da1 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文
第四十二条　携带犬只外出时，未按规定为犬只拴系束犬链（绳），为烈性犬、大型犬佩戴嘴套，或者未及时清理犬只粪便的，由市、县（市、区）人民政府确定的行政主管部门责令改正，拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817fd9862501804631136936a2 := inBand 5000 20000
theorem rule_ff8081817fd9862501804631136936a2 (fen : Nat) :
    fine_ff8081817fd9862501804631136936a2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817fd9862501804631136936a2 4999, fine_ff8081817fd9862501804631136936a2 5000, fine_ff8081817fd9862501804631136936a2 20000, fine_ff8081817fd9862501804631136936a2 20001) =
    (false, true, true, false) := by decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文
第十三条　市级文化文物主管部门应当根据朱子文化遗存普查认定情况，编制本市朱子文化遗存保护名录，报市级人民政府批准。市级人民政府应当自批准之日起十五日内将保护名录向社会公布。
保护名录应当明确朱子文化遗存的名称、类型、详细地点、保护级别、保护范围、责任单位、保护管理部门等事项。
期限余量 · 「自批准之日起十五日内」
-/
def left_4028abcc61277793016128290a956bdc := remaining .day 15
theorem rule_4028abcc61277793016128290a956bdc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128290a956bdc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128290a956bdc .day 14, left_4028abcc61277793016128290a956bdc .day 15, left_4028abcc61277793016128290a956bdc .day 16, left_4028abcc61277793016128290a956bdc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文
第十八条　违反本规定第十一条规定，擅自移动、损毁、掩盖标识牌的，由自然资源行政主管部门责令停止违法行为，恢复原状；造成损失的，依法赔偿损失，并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0167c583698f30c7 := inBand 50000 200000
theorem rule_2c90e5bb65c68cfd0167c583698f30c7 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167c583698f30c7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167c583698f30c7 49999, fine_2c90e5bb65c68cfd0167c583698f30c7 50000, fine_2c90e5bb65c68cfd0167c583698f30c7 200000, fine_2c90e5bb65c68cfd0167c583698f30c7 200001) =
    (false, true, true, false) := by decide

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文
第三十二条　违反本条例第十二条第四款规定的，由所在地的县级文物行政主管部门给予警告，责令恢复原状或者采取其他补救措施，可以并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8080816eea6bee016f0e85f19c674c := inBand 50000 200000
theorem rule_ff8080816eea6bee016f0e85f19c674c (fen : Nat) :
    fine_ff8080816eea6bee016f0e85f19c674c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816eea6bee016f0e85f19c674c 49999, fine_ff8080816eea6bee016f0e85f19c674c 50000, fine_ff8080816eea6bee016f0e85f19c674c 200000, fine_ff8080816eea6bee016f0e85f19c674c 200001) =
    (false, true, true, false) := by decide

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文
第三十三条　违反本办法规定，在饮用水水源一级保护区内从事网箱养殖或者组织旅游、游泳、垂钓等可能污染水体的活动，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内进行游泳、垂钓、便溺、洗涤污物等可能污染水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181a1440cda01a19b6693c00a73 := inBand 2000000 10000000
theorem rule_ff808181a1440cda01a19b6693c00a73 (fen : Nat) :
    fine_ff808181a1440cda01a19b6693c00a73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a1440cda01a19b6693c00a73 1999999, fine_ff808181a1440cda01a19b6693c00a73 2000000, fine_ff808181a1440cda01a19b6693c00a73 10000000, fine_ff808181a1440cda01a19b6693c00a73 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
