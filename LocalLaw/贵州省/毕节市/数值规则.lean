import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文
第二十九条　违反本条例规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由县级以上人民政府农业农村主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54a6401a069fffee402f2 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a069fffee402f2 (fen : Nat) :
    fine_ff8081819ff54a6401a069fffee402f2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a069fffee402f2 49999, fine_ff8081819ff54a6401a069fffee402f2 50000, fine_ff8081819ff54a6401a069fffee402f2 200000, fine_ff8081819ff54a6401a069fffee402f2 200001) =
    (false, true, true, false) := by decide

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文
第二十四条　违反本条例规定，未经同意或者批准临时占用公共体育场地设施的，由县级以上地方人民政府体育行政部门会同有关部门责令限期改正；逾期未改正的，对公共体育场地设施管理单位处十万元以上五十万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808181927f0e7b0193bf44313c16ec := inBand 10000000 50000000
theorem rule_ff808181927f0e7b0193bf44313c16ec (fen : Nat) :
    fine_ff808181927f0e7b0193bf44313c16ec fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181927f0e7b0193bf44313c16ec 9999999, fine_ff808181927f0e7b0193bf44313c16ec 10000000, fine_ff808181927f0e7b0193bf44313c16ec 50000000, fine_ff808181927f0e7b0193bf44313c16ec 50000001) =
    (false, true, true, false) := by decide

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文
第二十三条　热用户违反本条例第二十一条规定，由供热行政主管部门给予警告，责令限期改正；逾期不改正的，对住宅热用户处以200元以上1000元以下罚款，对非住宅热用户处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff8081818626704f01862ec170802045 := inBand 200000 1000000
theorem rule_ff8081818626704f01862ec170802045 (fen : Nat) :
    fine_ff8081818626704f01862ec170802045 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818626704f01862ec170802045 199999, fine_ff8081818626704f01862ec170802045 200000, fine_ff8081818626704f01862ec170802045 1000000, fine_ff8081818626704f01862ec170802045 1000001) =
    (false, true, true, false) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第三十条　乡村建设规划许可应当明确建设地块位置、用地范围、建筑使用性质、建筑面积、建筑高度、建筑风格、外观形象等内容。
乡、村寨规划区内村（居）民住宅的乡村建设规划许可证可以委托镇、乡人民政府核发。
委托镇、乡人民政府核发乡村建设规划许可证的，村（居）民申请住宅建设应当按照以下程序办理:
（一）村（居）民持户口证明文件、建房申请等材料向村（居）民委员会提出申请，由村（居）民委员会在10日内组织审查并形成书面意见报镇、乡人民政府审核；
（二）镇、乡人民政府应当自受理申请之日起20日内组织规划建设等有关部门实地踏勘，提出审核意见；
（三）镇、乡人民政府应当自受理申请之日起30日内，对符合法定条件及标准的，办理乡村建设规划许可证，并报县级人民政府管理城乡规划工作的部门备案;对不符合法定条件及标准的，不予办理并书面说明理由。
期限余量 · 「自受理申请之日起20日内」
-/
def left_2c90e5b96c128b4c016d39038bf92686 := remaining .day 20
theorem rule_2c90e5b96c128b4c016d39038bf92686 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016d39038bf92686 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b96c128b4c016d39038bf92686 .day 19, left_2c90e5b96c128b4c016d39038bf92686 .day 20, left_2c90e5b96c128b4c016d39038bf92686 .day 21, left_2c90e5b96c128b4c016d39038bf92686 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第三十三条　违反本条例第二十条第二款规定的，责令限期改正，逾期不改正的，处每日每株二十元以上五十元以下的罚款，但罚款数额最高不得超过树木价值的三倍。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def fine_ff8081819ff54a6401a069fde60702cb := inBand 2000 5000
theorem rule_ff8081819ff54a6401a069fde60702cb (fen : Nat) :
    fine_ff8081819ff54a6401a069fde60702cb fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081819ff54a6401a069fde60702cb 1999, fine_ff8081819ff54a6401a069fde60702cb 2000, fine_ff8081819ff54a6401a069fde60702cb 5000, fine_ff8081819ff54a6401a069fde60702cb 5001) =
    (false, true, true, false) := by decide

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文
第三十九条　违反本条例第二十条第一项、第二项规定的，由城市管理行政执法部门责令改正、采取补救措施，可以处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54a6401a069ff634902e2 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a069ff634902e2 (fen : Nat) :
    fine_ff8081819ff54a6401a069ff634902e2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a069ff634902e2 4999, fine_ff8081819ff54a6401a069ff634902e2 5000, fine_ff8081819ff54a6401a069ff634902e2 20000, fine_ff8081819ff54a6401a069ff634902e2 20001) =
    (false, true, true, false) := by decide

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文
第十八条　建设单位应当自建设工程竣工验收合格之日起15日内，将建设工程竣工验收报告和其他相关文件报送竣工验收备案机关备案。
建设单位应当在竣工验收合格后3个月内，将海绵城市建设工程档案资料报送城市建设档案管理机构保存。档案资料缺失或者不符合要求的，应当在规定期限内补充。
期限余量 · 「自建设工程竣工验收合格之日起15日内」
-/
def left_ff8081818ba42296018ba7a708e10c74 := remaining .day 15
theorem rule_ff8081818ba42296018ba7a708e10c74 (used : Nat) :
    (∃ r : Int, left_ff8081818ba42296018ba7a708e10c74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818ba42296018ba7a708e10c74 .day 14, left_ff8081818ba42296018ba7a708e10c74 .day 15, left_ff8081818ba42296018ba7a708e10c74 .day 16, left_ff8081818ba42296018ba7a708e10c74 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二十六条　业主共同决定依法选聘物业服务人，提倡通过公开、公平、公正的市场竞争机制选聘物业服务人；一个物业管理区域应当选聘一个物业服务人提供物业服务。
业主共同决定自行管理物业管理区域的，应当按照有关法律、法规规定依法制定和表决自行管理方案，并在自行管理方案通过之日起三十日内报物业所在地县级人民政府住房城乡建设主管部门、街道办事处或者乡镇人民政府备案。
期限余量 · 「自行管理方案通过之日起三十日内」
-/
def left_ff808181927f09310193bf3d7e226dd3 := remaining .day 30
theorem rule_ff808181927f09310193bf3d7e226dd3 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193bf3d7e226dd3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310193bf3d7e226dd3 .day 29, left_ff808181927f09310193bf3d7e226dd3 .day 30, left_ff808181927f09310193bf3d7e226dd3 .day 31, left_ff808181927f09310193bf3d7e226dd3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文
第三十八条　违反本条例规定，在风景名胜区内建设畜禽、水产养殖场所的，由管委会责令限期搬迁，逾期未搬迁的责令关闭；敞养、放养畜禽的，由管委会责令停止违法行为，并按照每只（头）处二十元以上五十元以下的罚款。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def fine_ff8081819ff541ea01a069fbd1c4371c := inBand 2000 5000
theorem rule_ff8081819ff541ea01a069fbd1c4371c (fen : Nat) :
    fine_ff8081819ff541ea01a069fbd1c4371c fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081819ff541ea01a069fbd1c4371c 1999, fine_ff8081819ff541ea01a069fbd1c4371c 2000, fine_ff8081819ff541ea01a069fbd1c4371c 5000, fine_ff8081819ff541ea01a069fbd1c4371c 5001) =
    (false, true, true, false) := by decide

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文
第三十六条　违反本条例第十六条规定，擅自设置、移动、涂改或者损毁保护标志的，由综合行政执法部门责令限期改正，逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54ab801a069fd55042830 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a069fd55042830 (fen : Nat) :
    fine_ff8081819ff54ab801a069fd55042830 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a069fd55042830 999999, fine_ff8081819ff54ab801a069fd55042830 1000000, fine_ff8081819ff54ab801a069fd55042830 5000000, fine_ff8081819ff54ab801a069fd55042830 5000001) =
    (false, true, true, false) := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第二十四条　急救网络医疗机构有下列情形之一的，由卫生健康主管部门予以警告，并处以1万元以上3万元以下罚款：
（一）接到调度指令后，未按照规定在3分钟内派出急救车辆和院前医疗急救人员执行急救任务的；
（二）在患者送达后，未按照规定迅速完成与院前医疗急救人员交接工作，留滞院前急救车辆和车载医疗设备、器械的；
（三）未按照规定对患者进行规范化救治，拒绝、推诿或者拖延救治患者的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081818a1cb546018a9284c21f5b96 := inBand 1000000 3000000
theorem rule_ff8081818a1cb546018a9284c21f5b96 (fen : Nat) :
    fine_ff8081818a1cb546018a9284c21f5b96 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818a1cb546018a9284c21f5b96 999999, fine_ff8081818a1cb546018a9284c21f5b96 1000000, fine_ff8081818a1cb546018a9284c21f5b96 3000000, fine_ff8081818a1cb546018a9284c21f5b96 3000001) =
    (false, true, true, false) := by decide

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文
第三十一条　违反本条例规定，由县级以上人民政府相关行政主管部门按照下列规定处罚：
（一）违反第二十四条第一项规定的，擅自采挖、损毁多星韭的，由林业行政主管部门予以警告，责令停止违法行为，有违法所得的，没收违法所得；情节严重的，处每株十元以上一百元以下的罚款；擅自移植、运输多星韭的，有违法所得的，没收违法所得，并处每株五十元以上五百元以下的罚款；
（二）违反第二十四条第四项规定的，由自然资源和规划行政主管部门没收所采挖、销售、购买的石景和违法所得，并处五万元以上十五万元以下的罚款；
（三）违反第二十四条第六项规定的，由林业行政主管部门责令停止违法行为、恢复原状或者采取补救措施，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a06a009e673751 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a06a009e673751 (fen : Nat) :
    fine_ff8081819ff541ea01a06a009e673751 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a06a009e673751 99999, fine_ff8081819ff541ea01a06a009e673751 100000, fine_ff8081819ff541ea01a06a009e673751 500000, fine_ff8081819ff541ea01a06a009e673751 500001) =
    (false, true, true, false) := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第十九条　违反本条例第七条规定，擅自从事餐厨垃圾经营性收运、处置活动的，由县级以上人民政府环境卫生主管部门责令停止违法行为，并处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06a0164a0287c := inBand 500000 3000000
theorem rule_ff8081819ff54ab801a06a0164a0287c (fen : Nat) :
    fine_ff8081819ff54ab801a06a0164a0287c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06a0164a0287c 499999, fine_ff8081819ff54ab801a06a0164a0287c 500000, fine_ff8081819ff54ab801a06a0164a0287c 3000000, fine_ff8081819ff54ab801a06a0164a0287c 3000001) =
    (false, true, true, false) := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第五十条　因采矿或者工程建设行为造成饮用水水源枯竭、水位下降的，由水行政主管部门责令停止违法行为，可以处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a069fab36627f3 := inBand 10000000 50000000
theorem rule_ff8081819ff54ab801a069fab36627f3 (fen : Nat) :
    fine_ff8081819ff54ab801a069fab36627f3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a069fab36627f3 9999999, fine_ff8081819ff54ab801a069fab36627f3 10000000, fine_ff8081819ff54ab801a069fab36627f3 50000000, fine_ff8081819ff54ab801a069fab36627f3 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
