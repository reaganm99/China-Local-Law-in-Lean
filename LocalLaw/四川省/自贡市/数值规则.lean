import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第四十八条　违反本条例第二十六条第二款规定，擅自设置、移动、拆除、涂改、遮挡或者损毁历史建筑、工业遗产保护标志的，由住房城乡建设、工业和信息化行政主管部门责令限期改正、恢复原状，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818188c8b06b01890b9f3fec6bc6 := inBand 20000 100000
theorem rule_ff80818188c8b06b01890b9f3fec6bc6 (fen : Nat) :
    fine_ff80818188c8b06b01890b9f3fec6bc6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818188c8b06b01890b9f3fec6bc6 19999, fine_ff80818188c8b06b01890b9f3fec6bc6 20000, fine_ff80818188c8b06b01890b9f3fec6bc6 100000, fine_ff80818188c8b06b01890b9f3fec6bc6 100001) =
    (false, true, true, false) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文
第三十五条　违反本条例规定，有下列情形之一的，由文化行政主管部门责令限期改正；对不属于不可移动文物、历史建筑的井盐历史文化资源造成严重后果的，处一万元以上五万元以下的罚款：
（一）擅自迁移、拆除井盐历史文化资源的；
（二）擅自在井盐历史文化资源保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（三）擅自修缮井盐历史文化资源，明显改变原状的；
（四）擅自在原址重建已全部毁坏的井盐历史文化资源，造成井盐历史文化资源破坏的；
（五）施工单位未取得文物保护工程资质证书，擅自从事井盐历史文化资源修缮、迁移、重建的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5ba65c68cf70167eec960434d9c := inBand 1000000 5000000
theorem rule_2c90e5ba65c68cf70167eec960434d9c (fen : Nat) :
    fine_2c90e5ba65c68cf70167eec960434d9c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167eec960434d9c 999999, fine_2c90e5ba65c68cf70167eec960434d9c 1000000, fine_2c90e5ba65c68cf70167eec960434d9c 5000000, fine_2c90e5ba65c68cf70167eec960434d9c 5000001) =
    (false, true, true, false) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第二十九条　建筑起重机械、整体提升脚手架、模板等自升式架设设施使用前，使用单位应当按照规定进行验收，并自验收合格之日起三十日内，向住房城乡建设主管部门登记。登记标志应当置于该设备的显著位置。
塔式起重机和施工升降机应当安装使用安全监控系统，并实行数字化管理。
期限余量 · 「自验收合格之日起三十日内」
-/
def left_ff808181a1440cda01a1538d190a35fc := remaining .day 30
theorem rule_ff808181a1440cda01a1538d190a35fc (used : Nat) :
    (∃ r : Int, left_ff808181a1440cda01a1538d190a35fc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181a1440cda01a1538d190a35fc .day 29, left_ff808181a1440cda01a1538d190a35fc .day 30, left_ff808181a1440cda01a1538d190a35fc .day 31, left_ff808181a1440cda01a1538d190a35fc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文
第二十七条　违反本条例第十八条规定，侵占、破坏列入保护名录的遗址、遗迹、建（构）筑物、实物、资料等彩灯文化资源的，由市、县级人民政府文化主管部门责令改正，给予警告，可并处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818191d60d410191df0a98fc2379 := inBand 2000000 10000000
theorem rule_ff80818191d60d410191df0a98fc2379 (fen : Nat) :
    fine_ff80818191d60d410191df0a98fc2379 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818191d60d410191df0a98fc2379 1999999, fine_ff80818191d60d410191df0a98fc2379 2000000, fine_ff80818191d60d410191df0a98fc2379 10000000, fine_ff80818191d60d410191df0a98fc2379 10000001) =
    (false, true, true, false) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第三十条　违反本条例第十八条第三项规定，收藏违法获得或者不能证明合法来源的重点保护恐龙化石的，由市、县级人民政府自然资源主管部门依法没收有关恐龙化石，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081819014ec3f019043359bbe49b0 := inBand 300000 3000000
theorem rule_ff8081819014ec3f019043359bbe49b0 (fen : Nat) :
    fine_ff8081819014ec3f019043359bbe49b0 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819014ec3f019043359bbe49b0 299999, fine_ff8081819014ec3f019043359bbe49b0 300000, fine_ff8081819014ec3f019043359bbe49b0 3000000, fine_ff8081819014ec3f019043359bbe49b0 3000001) =
    (false, true, true, false) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第二十二条　设置或者变更招牌的，设置人应当自设置或者变更之日起十五日内向设置地县级人民政府城市管理和综合执法主管部门备案，并提交下列材料：
（一）设置备案表；
（二）设置效果图或者实景图；
（三）设置载体所有权或者使用权证明材料。
期限余量 · 「自设置或者变更之日起十五日内」
-/
def left_ff808181a1440bbc01a1538d82db34c8 := remaining .day 15
theorem rule_ff808181a1440bbc01a1538d82db34c8 (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a1538d82db34c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181a1440bbc01a1538d82db34c8 .day 14, left_ff808181a1440bbc01a1538d82db34c8 .day 15, left_ff808181a1440bbc01a1538d82db34c8 .day 16, left_ff808181a1440bbc01a1538d82db34c8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文
第三十六条　有下列情形之一的，由有关部门予以处罚：
（一）携带犬只出户，未使用牵引绳的，乘坐电梯、出入人员密集场所犬只未戴嘴套或者未将犬只装入犬笼犬袋、怀抱的，由公安机关给予警告；拒不改正的，处二百元以上五百元以下罚款；
（二）携带犬只出户未清除粪便的，由城市管理主管部门责令清除；拒不清除的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808181a1440bbc01a1538ce23934c1 := inBand 20000 50000
theorem rule_ff808181a1440bbc01a1538ce23934c1 (fen : Nat) :
    fine_ff808181a1440bbc01a1538ce23934c1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181a1440bbc01a1538ce23934c1 19999, fine_ff808181a1440bbc01a1538ce23934c1 20000, fine_ff808181a1440bbc01a1538ce23934c1 50000, fine_ff808181a1440bbc01a1538ce23934c1 50001) =
    (false, true, true, false) := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第十八条　机动车公共停车场在投入使用后二十个工作日内，经营管理者应当到城市管理和综合执法主管部门备案，并提供营业执照、场地合法使用材料、停车场平面示意图、相关设施清单等材料。
备案事项发生变化的，经营管理者应当自变更之日起二十个工作日内向城市管理和综合执法主管部门进行变更备案。停止停车服务的，经营管理者应当提前二十个工作日书面报告城市管理和综合执法主管部门，并同步向社会公示，拆除停车场标志标识。
期限余量 · 「自变更之日起二十个工作日内」
-/
def left_ff8081819e48b3aa019ed9d6903f5220 := remaining .workday 20
theorem rule_ff8081819e48b3aa019ed9d6903f5220 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019ed9d6903f5220 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819e48b3aa019ed9d6903f5220 .workday 19, left_ff8081819e48b3aa019ed9d6903f5220 .workday 20, left_ff8081819e48b3aa019ed9d6903f5220 .workday 21, left_ff8081819e48b3aa019ed9d6903f5220 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第二十一条　经专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主联名，可以向业主委员会、监事委员会提出罢免业主委员会、监事委员会部分成员的书面建议，业主委员会、监事委员会应当自收到罢免建议之日起三十日内提请业主大会表决。业主委员会、监事委员会未按时提请业主大会表决的，提出罢免建议的业主可以请求街道办事处、乡镇人民政府责令限期召开业主大会会议；逾期未召开的，由街道办事处、乡镇人民政府组织召开。
业主可以依照前款规定，向街道办事处、乡镇人民政府提出罢免业主委员会、监事委员会全体成员的书面建议，街道办事处、乡镇人民政府应当组织召开业主大会会议进行表决。
前款罢免通过后，街道办事处、乡镇人民政府应当按照本条例规定组织、指导成立新一届业主委员会、监事委员会。
业主委员会、监事委员会届内终止或者被罢免的，应当在终止之日起七日内向街道办事处、乡镇人民政府移交由其保管的文件资料及财物。
期限余量 · 「自收到罢免建议之日起三十日内」
-/
def left_ff808181927f0e7b0192b3293c66760a := remaining .day 30
theorem rule_ff808181927f0e7b0192b3293c66760a (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192b3293c66760a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0192b3293c66760a .day 29, left_ff808181927f0e7b0192b3293c66760a .day 30, left_ff808181927f0e7b0192b3293c66760a .day 31, left_ff808181927f0e7b0192b3293c66760a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文
第十九条　违反本条例第十二条规定，散养户未配备相应的养殖废弃物收集、贮存等设施或者设施未正常运行的，由生态环境主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff808181a1440cda01a1538d54a43603 := inBand 20000 100000
theorem rule_ff808181a1440cda01a1538d54a43603 (fen : Nat) :
    fine_ff808181a1440cda01a1538d54a43603 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181a1440cda01a1538d54a43603 19999, fine_ff808181a1440cda01a1538d54a43603 20000, fine_ff808181a1440cda01a1538d54a43603 100000, fine_ff808181a1440cda01a1538d54a43603 100001) =
    (false, true, true, false) := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第三十二条　违反本条例规定，侵占、损坏或者擅自改变集中式饮用水水源地的保护与治理工程设施的，由市、区县人民政府生态环境主管部门或者其他有关部门责令停止违法行为，恢复原状；情节严重的处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff808181a1440bbc01a1538c30b634b9 := inBand 200000 2000000
theorem rule_ff808181a1440bbc01a1538c30b634b9 (fen : Nat) :
    fine_ff808181a1440bbc01a1538c30b634b9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1538c30b634b9 199999, fine_ff808181a1440bbc01a1538c30b634b9 200000, fine_ff808181a1440bbc01a1538c30b634b9 2000000, fine_ff808181a1440bbc01a1538c30b634b9 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
