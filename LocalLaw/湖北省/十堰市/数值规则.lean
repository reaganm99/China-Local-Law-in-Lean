import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文
第三十四条　擅自移动、损毁山体保护标志的，由市城市管理执法部门责令限期恢复原状，赔偿损失，并处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e36087c7166 := inBand 500000 2000000
theorem rule_ff8081819ff541ea01a08e36087c7166 (fen : Nat) :
    fine_ff8081819ff541ea01a08e36087c7166 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e36087c7166 499999, fine_ff8081819ff541ea01a08e36087c7166 500000, fine_ff8081819ff541ea01a08e36087c7166 2000000, fine_ff8081819ff541ea01a08e36087c7166 2000001) =
    (false, true, true, false) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文
第五十五条　市人民代表大会及其常务委员会制定的地方性法规应当自公布之日起十五日内由常务委员会报省人民代表大会常务委员会备案。
期限余量 · 「自公布之日起十五日内」
-/
def left_4028abcc612777930161280a76044bc3 := remaining .day 15
theorem rule_4028abcc612777930161280a76044bc3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280a76044bc3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280a76044bc3 .day 14, left_4028abcc612777930161280a76044bc3 .day 15, left_4028abcc612777930161280a76044bc3 .day 16, left_4028abcc612777930161280a76044bc3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第三十五条　违反本条例第二十条规定，擅自倾倒、堆放、丢弃、遗撒、填埋食用菌生产废弃物的，由生态环境主管部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a08e35181d6591 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a08e35181d6591 (fen : Nat) :
    fine_ff8081819ff54ab801a08e35181d6591 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e35181d6591 99999, fine_ff8081819ff54ab801a08e35181d6591 100000, fine_ff8081819ff54ab801a08e35181d6591 500000, fine_ff8081819ff54ab801a08e35181d6591 500001) =
    (false, true, true, false) := by decide

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文
第二十六条　在生产、建设等活动中发现恐龙地质遗迹不报告的，由自然资源主管部门对建设工程实施单位处五千元以上一万元以下罚款。
盗挖恐龙化石的，由自然资源主管部门责令停止违法行为，没收发掘的恐龙化石，并处二十万元以上三十万元以下罚款；情节严重的，并处三十万元以上五十万元以下罚款。
个人非法买卖恐龙化石的，由市场监督管理主管部门依法没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
盗挖、哄抢、非法买卖恐龙化石或者造成恐龙地质遗迹损毁，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十万元以上五十万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e34a72a7131 := inBand 30000000 50000000
theorem rule_ff8081819ff541ea01a08e34a72a7131 (fen : Nat) :
    fine_ff8081819ff541ea01a08e34a72a7131 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e34a72a7131 29999999, fine_ff8081819ff541ea01a08e34a72a7131 30000000, fine_ff8081819ff541ea01a08e34a72a7131 50000000, fine_ff8081819ff541ea01a08e34a72a7131 50000001) =
    (false, true, true, false) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第三十九条　违反本条例，在公共信息栏等指定位置以外的区域涂写、刻画、张贴、悬挂小广告的，由城市管理执法主管部门责令设置人予以清除，给予警告，可以并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a08e3452a84e65 := inBand 10000 20000
theorem rule_ff8081819ff54a6401a08e3452a84e65 (fen : Nat) :
    fine_ff8081819ff54a6401a08e3452a84e65 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e3452a84e65 9999, fine_ff8081819ff54a6401a08e3452a84e65 10000, fine_ff8081819ff54a6401a08e3452a84e65 20000, fine_ff8081819ff54a6401a08e3452a84e65 20001) =
    (false, true, true, false) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第三十八条　违反本条例第二十条规定，预拌混凝土和预拌砂浆等建筑材料生产企业在厂区内未采取有效措施防治扬尘污染的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e35d49d7158 := inBand 2000000 20000000
theorem rule_ff8081819ff541ea01a08e35d49d7158 (fen : Nat) :
    fine_ff8081819ff541ea01a08e35d49d7158 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e35d49d7158 1999999, fine_ff8081819ff541ea01a08e35d49d7158 2000000, fine_ff8081819ff541ea01a08e35d49d7158 20000000, fine_ff8081819ff541ea01a08e35d49d7158 20000001) =
    (false, true, true, false) := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第四十六条　违反本条例第十条第一项规定，随地吐痰、便溺的，由城市管理执法主管部门责令违法行为人予以清理或者清除，可以并处警告、二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a08e359b2e65a7 := inBand 2000 20000
theorem rule_ff8081819ff54ab801a08e359b2e65a7 (fen : Nat) :
    fine_ff8081819ff54ab801a08e359b2e65a7 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e359b2e65a7 1999, fine_ff8081819ff54ab801a08e359b2e65a7 2000, fine_ff8081819ff54ab801a08e359b2e65a7 20000, fine_ff8081819ff54ab801a08e359b2e65a7 20001) =
    (false, true, true, false) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文
第二十四条　违反本条例第十五条的规定，由古建筑群所在地文物行政部门责令限期拆除；造成严重后果、尚不构成犯罪的，并处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_4028abcc612777930161282ccc156ff3 := inBand 5000000 50000000
theorem rule_4028abcc612777930161282ccc156ff3 (fen : Nat) :
    fine_4028abcc612777930161282ccc156ff3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_4028abcc612777930161282ccc156ff3 4999999, fine_4028abcc612777930161282ccc156ff3 5000000, fine_4028abcc612777930161282ccc156ff3 50000000, fine_4028abcc612777930161282ccc156ff3 50000001) =
    (false, true, true, false) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第四十七条　违反本条例规定，燃气经营者未按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志的，或者未定期进行巡查、检测、维修和维护的，或者未采取措施及时消除燃气安全事故隐患的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f127601941beabbde7f70 := inBand 1000000 10000000
theorem rule_ff808181927f127601941beabbde7f70 (fen : Nat) :
    fine_ff808181927f127601941beabbde7f70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f127601941beabbde7f70 999999, fine_ff808181927f127601941beabbde7f70 1000000, fine_ff808181927f127601941beabbde7f70 10000000, fine_ff808181927f127601941beabbde7f70 10000001) =
    (false, true, true, false) := by decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文
第五十九条　违反本条例，在市、县（市、区）人民政府划定的禁止区域和时段内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理执法主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e3563a24e8c := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a08e3563a24e8c (fen : Nat) :
    fine_ff8081819ff54a6401a08e3563a24e8c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e3563a24e8c 499999, fine_ff8081819ff54a6401a08e3563a24e8c 500000, fine_ff8081819ff54a6401a08e3563a24e8c 2000000, fine_ff8081819ff54a6401a08e3563a24e8c 2000001) =
    (false, true, true, false) := by decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文
第二十二条　违反本条例第十二条第二项规定，为非法开采绿松石资源提供加工、运输、仓储等协助行为的，或者为非法开采绿松石资源及其协助行为提供土地、经营场所、设施、工具、水电等条件的，由相关主管部门依法责令停止违法行为，没收违法所得，并处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e34e2cb4e74 := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a08e34e2cb4e74 (fen : Nat) :
    fine_ff8081819ff54a6401a08e34e2cb4e74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e34e2cb4e74 499999, fine_ff8081819ff54a6401a08e34e2cb4e74 500000, fine_ff8081819ff54a6401a08e34e2cb4e74 2000000, fine_ff8081819ff54a6401a08e34e2cb4e74 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
