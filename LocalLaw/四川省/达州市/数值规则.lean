import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文
第七条　市、县级人民政府应当建立健全营商环境投诉维权机制，任何单位和个人可以通过“12345”政务服务便民热线、政务服务平台等，对营商环境方面的问题进行投诉举报，有关部门应当在五个工作日内进行答复，保障市场主体诉求得到及时回应和处置。
期限余量 · 「五个工作日内」
-/
def left_ff8081818c24df58018ca55c8dbb55ce := remaining .workday 5
theorem rule_ff8081818c24df58018ca55c8dbb55ce (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ca55c8dbb55ce .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24df58018ca55c8dbb55ce .workday 4, left_ff8081818c24df58018ca55c8dbb55ce .workday 5, left_ff8081818c24df58018ca55c8dbb55ce .workday 6, left_ff8081818c24df58018ca55c8dbb55ce .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文
第二十条　传统村落保护与利用规划经批准后，组织编制机关应当自批准之日起三十日内向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff808181927f0e7b019406303f82210f := remaining .day 30
theorem rule_ff808181927f0e7b019406303f82210f (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019406303f82210f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b019406303f82210f .day 29, left_ff808181927f0e7b019406303f82210f .day 30, left_ff808181927f0e7b019406303f82210f .day 31, left_ff808181927f0e7b019406303f82210f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文
第三十条　违反本条例第十六条规定，依法设立的农贸市场，擅自终止经营或者改变用途的，由市场监督管理部门责令市场开办者限期改正，并没收违法所得；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818a1cb709018a268d98172fc7 := inBand 2000000 10000000
theorem rule_ff8081818a1cb709018a268d98172fc7 (fen : Nat) :
    fine_ff8081818a1cb709018a268d98172fc7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818a1cb709018a268d98172fc7 1999999, fine_ff8081818a1cb709018a268d98172fc7 2000000, fine_ff8081818a1cb709018a268d98172fc7 10000000, fine_ff8081818a1cb709018a268d98172fc7 10000001) =
    (false, true, true, false) := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文
第二十六条　公共停车场经营者应当自停车场投入使用之日起十五日内，持下列资料向停车场主管部门备案：
（一）营业执照；
（二）场所合法使用资料；
（三）停车场平面示意图；
（四）停车泊位类型、数量，设施设备清单；
（五）停车场管理制度；
（六）接入智慧停车公共服务系统情况说明；
（七）法律、法规规定的其他资料。
报送资料规范齐全的，停车场主管部门应当向停车场经营者出具备案证明。
备案事项发生变更的，停车场经营者应当自变更之日起二十日内向原备案机关变更备案信息。
公共停车场停止经营服务的，停车场经营者应当提前三十日书面告知原备案机关，同步向社会公示，并拆除停车场标志、标识。
期限余量 · 「自停车场投入使用之日起十五日内」
-/
def left_ff808181927f09310192b31b1043097d := remaining .day 15
theorem rule_ff808181927f09310192b31b1043097d (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192b31b1043097d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f09310192b31b1043097d .day 14, left_ff808181927f09310192b31b1043097d .day 15, left_ff808181927f09310192b31b1043097d .day 16, left_ff808181927f09310192b31b1043097d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文
第四十四条　运营企业违反本条例规定，将没有道路运输证的车辆投入运营的，由市或者县级道路运输管理机构责令改正，并处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161282dc2e37112 := inBand 300000 1000000
theorem rule_4028abcc612777930161282dc2e37112 (fen : Nat) :
    fine_4028abcc612777930161282dc2e37112 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc612777930161282dc2e37112 299999, fine_4028abcc612777930161282dc2e37112 300000, fine_4028abcc612777930161282dc2e37112 1000000, fine_4028abcc612777930161282dc2e37112 1000001) =
    (false, true, true, false) := by decide

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文
第二十三条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由市或者县级人民政府文物主管部门责令改正；造成严重后果的，按下列规定予以处罚：
（一）违反本条例第十四条第一项规定，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（二）违反第十四条第二项规定的，处一千元以下罚款；情节严重的，处五千元以上五万元以下罚款；
（三）违反第十四条第三项、第四项规定的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a0477a942f367a := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a0477a942f367a (fen : Nat) :
    fine_ff8081819ff54a6401a0477a942f367a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0477a942f367a 999999, fine_ff8081819ff54a6401a0477a942f367a 1000000, fine_ff8081819ff54a6401a0477a942f367a 5000000, fine_ff8081819ff54a6401a0477a942f367a 5000001) =
    (false, true, true, false) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文
第六十条　违反本条例第四十二条第二款规定的，由市容环境卫生主管部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a0477ac4f03681 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a0477ac4f03681 (fen : Nat) :
    fine_ff8081819ff54a6401a0477ac4f03681 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0477ac4f03681 49999, fine_ff8081819ff54a6401a0477ac4f03681 50000, fine_ff8081819ff54a6401a0477ac4f03681 200000, fine_ff8081819ff54a6401a0477ac4f03681 200001) =
    (false, true, true, false) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文
第四十条　建设单位违反本条例第三十三条第二款规定，未按要求公示的，由县级人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff808181927f09310194063e3f851e46 := inBand 3000000 5000000
theorem rule_ff808181927f09310194063e3f851e46 (fen : Nat) :
    fine_ff808181927f09310194063e3f851e46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808181927f09310194063e3f851e46 2999999, fine_ff808181927f09310194063e3f851e46 3000000, fine_ff808181927f09310194063e3f851e46 5000000, fine_ff808181927f09310194063e3f851e46 5000001) =
    (false, true, true, false) := by decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文
第三十一条　违反本条例规定，有下列行为之一的，由有关主管部门按照各自职责责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款：
（一）擅自改建、扩建、迁移、拆除不可移动红色文化遗存的；
（二）擅自修缮、修复红色文化遗存，明显改变原状的；
（三）擅自在保护范围内进行工程建设或者爆破、钻探、挖掘等作业的；
（四）在保护范围内进行采矿、采石、开荒、挖砂、砍伐、取土等破坏地形地貌活动的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817d5567ce017d755912b61d08 := inBand 5000000 50000000
theorem rule_ff8081817d5567ce017d755912b61d08 (fen : Nat) :
    fine_ff8081817d5567ce017d755912b61d08 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817d5567ce017d755912b61d08 4999999, fine_ff8081817d5567ce017d755912b61d08 5000000, fine_ff8081817d5567ce017d755912b61d08 50000000, fine_ff8081817d5567ce017d755912b61d08 50000001) =
    (false, true, true, false) := by decide

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文
第二十九条　违反本条例第十一条第六项规定，野炊、焚烧祭祀用品等野外用火的，责令停止违法行为，限期恢复原状，并视其情节轻重处五十元以上两百元以下的罚款。
罚款区间 · 「五十元以上两百元以下的罚款」
-/
def fine_ff8081819ff54ab801a0477a55db7705 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a0477a55db7705 (fen : Nat) :
    fine_ff8081819ff54ab801a0477a55db7705 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a0477a55db7705 4999, fine_ff8081819ff54ab801a0477a55db7705 5000, fine_ff8081819ff54ab801a0477a55db7705 20000, fine_ff8081819ff54ab801a0477a55db7705 20001) =
    (false, true, true, false) := by decide

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文
第二十七条　违反本条例第十六条第一款规定未办理营业执照违法收购野生药用植物的，由市、县（市、区）人民政府市场监督管理主管部门依照相关法律、行政法规的规定予以处罚。法律、行政法规对无照经营的处罚没有明确规定的，由市、县（市、区）人民政府市场监督管理主管部门责令停止违法行为，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818199e72aa4019a24773e3d7603 := inBand 100000 500000
theorem rule_ff80818199e72aa4019a24773e3d7603 (fen : Nat) :
    fine_ff80818199e72aa4019a24773e3d7603 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818199e72aa4019a24773e3d7603 99999, fine_ff80818199e72aa4019a24773e3d7603 100000, fine_ff80818199e72aa4019a24773e3d7603 500000, fine_ff80818199e72aa4019a24773e3d7603 500001) =
    (false, true, true, false) := by decide

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文
第三十九条　违反本条例第二十条第二项规定的，由所在地生态环境主管部门会同有关部门责令停止违法行为，依法没收违法所得并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0477a0f237704 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a0477a0f237704 (fen : Nat) :
    fine_ff8081819ff54ab801a0477a0f237704 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0477a0f237704 1999999, fine_ff8081819ff54ab801a0477a0f237704 2000000, fine_ff8081819ff54ab801a0477a0f237704 10000000, fine_ff8081819ff54ab801a0477a0f237704 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
