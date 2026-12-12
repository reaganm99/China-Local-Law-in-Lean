import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第四十六条　违反本条例规定，在公共设施、道路及墙体上擅自张贴和喷涂广告的，由乡（镇）人民政府或者街道办事处责令清除，处一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818e750883018f04e51596281f := inBand 10000 50000
theorem rule_ff8081818e750883018f04e51596281f (fen : Nat) :
    fine_ff8081818e750883018f04e51596281f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818e750883018f04e51596281f 9999, fine_ff8081818e750883018f04e51596281f 10000, fine_ff8081818e750883018f04e51596281f 50000, fine_ff8081818e750883018f04e51596281f 50001) =
    (false, true, true, false) := by decide

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文
第二十一条　电动自行车经公安机关交通管理部门登记后方可上道路行驶。电动自行车所有人自购车之日起30日内，可以持有效购车发票临时上道路行驶。
电动自行车驾驶人和乘坐人员应当遵守有关交通法律法规和规章。
支持电动自行车带保险销售，鼓励电动自行车所有人购买保险产品。
期限余量 · 「自行车所有人自购车之日起30日内」
-/
def left_ff8081819cf9f396019d89b8f13252ed := remaining .day 30
theorem rule_ff8081819cf9f396019d89b8f13252ed (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019d89b8f13252ed .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f396019d89b8f13252ed .day 29, left_ff8081819cf9f396019d89b8f13252ed .day 30, left_ff8081819cf9f396019d89b8f13252ed .day 31, left_ff8081819cf9f396019d89b8f13252ed .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文
第二十一条　违反本条例第十一条第一项规定，农贸市场开办者未按照规定建立场内经营者档案并及时更新的，由市场监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181927f127601966a8145511b78 := inBand 500000 3000000
theorem rule_ff808181927f127601966a8145511b78 (fen : Nat) :
    fine_ff808181927f127601966a8145511b78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f127601966a8145511b78 499999, fine_ff808181927f127601966a8145511b78 500000, fine_ff808181927f127601966a8145511b78 3000000, fine_ff808181927f127601966a8145511b78 3000001) =
    (false, true, true, false) := by decide

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文
第十九条　违反本条例规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818e750bc6018f04dcb07d55dc := inBand 100000 1000000
theorem rule_ff8081818e750bc6018f04dcb07d55dc (fen : Nat) :
    fine_ff8081818e750bc6018f04dcb07d55dc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818e750bc6018f04dcb07d55dc 99999, fine_ff8081818e750bc6018f04dcb07d55dc 100000, fine_ff8081818e750bc6018f04dcb07d55dc 1000000, fine_ff8081818e750bc6018f04dcb07d55dc 1000001) =
    (false, true, true, false) := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十三条　城市管理行政执法部门自收到养犬登记申请之日起一个工作日内，对符合养犬条件的，应当予以登记，核发养犬登记证、智能犬只识别牌；不符合养犬条件的，不予登记，并告知申请人于十五日内将犬只自行处置或者送至犬只收容留检场所。
期限余量 · 「自收到养犬登记申请之日起一个工作日内」
-/
def left_ff808181927f0e7b01966a84616c652a := remaining .workday 1
theorem rule_ff808181927f0e7b01966a84616c652a (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01966a84616c652a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f0e7b01966a84616c652a .workday 0, left_ff808181927f0e7b01966a84616c652a .workday 1, left_ff808181927f0e7b01966a84616c652a .workday 2, left_ff808181927f0e7b01966a84616c652a .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文
第二十七条　违反本条例规定，在城址保护范围内垦荒、规模化养殖、开垦水田、深耕等活动，由市人民政府文物主管部门责令改正，处五百元以上五千元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081817e9b236f017e9e8967d207c9 := inBand 50000 500000
theorem rule_ff8081817e9b236f017e9e8967d207c9 (fen : Nat) :
    fine_ff8081817e9b236f017e9e8967d207c9 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817e9b236f017e9e8967d207c9 49999, fine_ff8081817e9b236f017e9e8967d207c9 50000, fine_ff8081817e9b236f017e9e8967d207c9 500000, fine_ff8081817e9b236f017e9e8967d207c9 500001) =
    (false, true, true, false) := by decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文
第二十一条　违反本条例第十七条第七项规定，在城市公园内非指定区域烧烤、营火、捕捞的，由城市管理行政执法部门责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff8081819b697249019b6e1c753721ed := inBand 5000 10000
theorem rule_ff8081819b697249019b6e1c753721ed (fen : Nat) :
    fine_ff8081819b697249019b6e1c753721ed fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff8081819b697249019b6e1c753721ed 4999, fine_ff8081819b697249019b6e1c753721ed 5000, fine_ff8081819b697249019b6e1c753721ed 10000, fine_ff8081819b697249019b6e1c753721ed 10001) =
    (false, true, true, false) := by decide

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文
第三十二条　有关执法部门解除先行登记保存或查封、扣押，应当立即通知当事人认领。当事人逾期不认领或当事人无法查明的，应当在公共媒体发布认领公告。当事人应当在公告发布之日起六十日内领回，逾期不领回的，由有关执法部门依法处理。
期限余量 · 「六十日内」
-/
def left_ff8081817e9b2546017e9e7ff0b8068f := remaining .day 60
theorem rule_ff8081817e9b2546017e9e7ff0b8068f (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017e9e7ff0b8068f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817e9b2546017e9e7ff0b8068f .day 59, left_ff8081817e9b2546017e9e7ff0b8068f .day 60, left_ff8081817e9b2546017e9e7ff0b8068f .day 61, left_ff8081817e9b2546017e9e7ff0b8068f .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第三十四条　违反本条例第二十六条规定，使用未经检疫或者检疫不合格的苗木进行城市绿化的，由城市绿化行政主管部门责令限期改正，处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181a1440cda01a175def2ee5505 := inBand 50000 500000
theorem rule_ff808181a1440cda01a175def2ee5505 (fen : Nat) :
    fine_ff808181a1440cda01a175def2ee5505 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181a1440cda01a175def2ee5505 49999, fine_ff808181a1440cda01a175def2ee5505 50000, fine_ff808181a1440cda01a175def2ee5505 500000, fine_ff808181a1440cda01a175def2ee5505 500001) =
    (false, true, true, false) := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第二十二条　禁止在市区内焚烧祭祀品，抛撒冥纸、冥币。
违反前款规定的，由市容和环境卫生主管部门责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181a1440bbc01a175dd22b4527b := inBand 10000 50000
theorem rule_ff808181a1440bbc01a175dd22b4527b (fen : Nat) :
    fine_ff808181a1440bbc01a175dd22b4527b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a1440bbc01a175dd22b4527b 9999, fine_ff808181a1440bbc01a175dd22b4527b 10000, fine_ff808181a1440bbc01a175dd22b4527b 50000, fine_ff808181a1440bbc01a175dd22b4527b 50001) =
    (false, true, true, false) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第三十四条　对违反本条例第十一条第(一)、(二)、(三)项规定的，由市政设施行政主管部门责令改正，并可视其情节，处100元以上1000元以下罚款。造成损失的，应当依法承担赔偿责任。
罚款区间 · 「100元以上1000元以下罚款」
-/
def fine_2c90e5b96c128b4c016c6b1c48d4059b := inBand 10000 100000
theorem rule_2c90e5b96c128b4c016c6b1c48d4059b (fen : Nat) :
    fine_2c90e5b96c128b4c016c6b1c48d4059b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c6b1c48d4059b 9999, fine_2c90e5b96c128b4c016c6b1c48d4059b 10000, fine_2c90e5b96c128b4c016c6b1c48d4059b 100000, fine_2c90e5b96c128b4c016c6b1c48d4059b 100001) =
    (false, true, true, false) := by decide

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文
第十三条　责任人侵占公共停车泊位的，由城市管理主管部门责令其停止占用、排除妨碍，并可处50元以上100元以下罚款。
责任人设置地桩、地锁等障碍物破坏人行道的，由城市管理主管部门责令排除妨碍、恢复原状，并可处500元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff8081818a1cb546018a2bd4105c3bce := inBand 50000 100000
theorem rule_ff8081818a1cb546018a2bd4105c3bce (fen : Nat) :
    fine_ff8081818a1cb546018a2bd4105c3bce fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818a1cb546018a2bd4105c3bce 49999, fine_ff8081818a1cb546018a2bd4105c3bce 50000, fine_ff8081818a1cb546018a2bd4105c3bce 100000, fine_ff8081818a1cb546018a2bd4105c3bce 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
