import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文
第二十四条　法规经市人民代表大会或者常务委员会通过后，法制工作委员会应当在通过后十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282c25ed6f38 := remaining .day 15
theorem rule_4028abcc612777930161282c25ed6f38 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282c25ed6f38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282c25ed6f38 .day 14, left_4028abcc612777930161282c25ed6f38 .day 15, left_4028abcc612777930161282c25ed6f38 .day 16, left_4028abcc612777930161282c25ed6f38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文
第十条　违反本条例第五条规定的，按照下列规定处罚：
（一）在中小学校、幼儿园、托育机构和其他未成年人集中活动场所吸烟的，由本条例第三条规定的市、县（区）人民政府有关部门责令改正，给予警告，可以并处二百元以上五百元以下罚款；
（二）在其他禁止吸烟场所吸烟的，由本条例第三条规定的市、县（区）人民政府有关部门责令改正，给予警告，可以并处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff80818190734f1d019081a55e002f8e := inBand 20000 50000
theorem rule_ff80818190734f1d019081a55e002f8e (fen : Nat) :
    fine_ff80818190734f1d019081a55e002f8e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818190734f1d019081a55e002f8e 19999, fine_ff80818190734f1d019081a55e002f8e 20000, fine_ff80818190734f1d019081a55e002f8e 50000, fine_ff80818190734f1d019081a55e002f8e 50001) =
    (false, true, true, false) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文
第三十四条　城市管理部门、公园管理单位应当自觉接受公众监督，及时受理投诉举报，并自受理之日起十五日内予以答复。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff8081819ff54ab801a08534b5fb2d4f := remaining .day 15
theorem rule_ff8081819ff54ab801a08534b5fb2d4f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a08534b5fb2d4f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a08534b5fb2d4f .day 14, left_ff8081819ff54ab801a08534b5fb2d4f .day 15, left_ff8081819ff54ab801a08534b5fb2d4f .day 16, left_ff8081819ff54ab801a08534b5fb2d4f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第三十四条　违反本条例第二十八条规定，农村垃圾处置设施、场所的运行管理单位未按照有关规定处置垃圾的，由县（区）人民政府确定的农村垃圾治理主管部门处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a0853433a41389 := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a0853433a41389 (fen : Nat) :
    fine_ff8081819ff54a6401a0853433a41389 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0853433a41389 2999999, fine_ff8081819ff54a6401a0853433a41389 3000000, fine_ff8081819ff54a6401a0853433a41389 10000000, fine_ff8081819ff54a6401a0853433a41389 10000001) =
    (false, true, true, false) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文
第二十五条　申请临时占用绿地应当提交下列材料：
（一）申请书；
（二）工程立项或者用地、规划等有效证明文件；
（三）绿地养护管理责任人的书面意见。
城镇绿化行政主管部门应当自受理之日起十五日内作出是否同意的决定。不予批准的，应当书面说明理由；予以批准的，在申请人签订绿地恢复承诺书后，发给临时占用绿地批准文件。
因抢险救灾确需临时占用绿地的，可以先行占用，抢险救灾后应当恢复原状。
期限余量 · 「自受理之日起十五日内」
-/
def left_2c90e5b96214c5010164cb1917e96f49 := remaining .day 15
theorem rule_2c90e5b96214c5010164cb1917e96f49 (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c5010164cb1917e96f49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96214c5010164cb1917e96f49 .day 14, left_2c90e5b96214c5010164cb1917e96f49 .day 15, left_2c90e5b96214c5010164cb1917e96f49 .day 16, left_2c90e5b96214c5010164cb1917e96f49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文
第三十五条　违反本条例第十条第一款规定，在主次干道临街建筑物的窗外、屋顶和外走廊长期堆放、悬挂物品，影响市容的，由城市管理行政执法部门责令纠正违法行为、采取补救措施，可以处警告，并可以处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff8081817dc2ae9c017dc62473430857 := inBand 2000 5000
theorem rule_ff8081817dc2ae9c017dc62473430857 (fen : Nat) :
    fine_ff8081817dc2ae9c017dc62473430857 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081817dc2ae9c017dc62473430857 1999, fine_ff8081817dc2ae9c017dc62473430857 2000, fine_ff8081817dc2ae9c017dc62473430857 5000, fine_ff8081817dc2ae9c017dc62473430857 5001) =
    (false, true, true, false) := by decide

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文
第十九条　不履行编制采石场修复方案义务的，按照以下规定处理：
（一）违反本条例第七条第二款规定，采矿权申请人未编制采石场修复方案，或者编制的采石场修复方案不符合要求的，由受理采矿权申请的国土资源行政主管部门责令限期改正；逾期不改正的，不予受理其采矿权申请。
（二）违反本条例第七条第三款规定，在建和生产的采石场，采矿权人逾期未编制采石场修复方案的，由颁发采矿许可证的国土资源行政主管部门处五万元以上十万元以下罚款。
（三）违反本条例第七条第三款规定，在建和生产的采石场扩大开采规模，未重新编制采石场修复方案或者编制的方案未经批准的，由颁发采矿许可证的国土资源行政主管部门责令采矿权人限期改正；逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161281f403860ae := inBand 2000000 5000000
theorem rule_4028abcc612777930161281f403860ae (fen : Nat) :
    fine_4028abcc612777930161281f403860ae fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281f403860ae 1999999, fine_4028abcc612777930161281f403860ae 2000000, fine_4028abcc612777930161281f403860ae 5000000, fine_4028abcc612777930161281f403860ae 5000001) =
    (false, true, true, false) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第三十九条　违反本条例第二十四条第五项规定，在集中式饮用水水源保护区内丢弃及掩埋动物尸体的，由动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，可以处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def fine_ff8081819ff54ab801a08534833f2d4e := inBand 50000 300000
theorem rule_ff8081819ff54ab801a08534833f2d4e (fen : Nat) :
    fine_ff8081819ff54ab801a08534833f2d4e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a08534833f2d4e 49999, fine_ff8081819ff54ab801a08534833f2d4e 50000, fine_ff8081819ff54ab801a08534833f2d4e 300000, fine_ff8081819ff54ab801a08534833f2d4e 300001) =
    (false, true, true, false) := by decide

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文
第十九条　违反本条例第十六条第二款第二项规定，占用高标准农田建窑、建坟或者擅自在高标准农田上建房、挖砂、采石、采矿、取土、堆放固体废弃物等，破坏种植条件的，或者因开发土地造成土地荒漠化、盐渍化的，由县（区）人民政府自然资源和规划部门责令限期改正或者治理，可以处耕地开垦费的五倍以上十倍以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十六条第二款第三项规定，占用高标准农田发展林果业和挖塘养鱼的，由县（区）人民政府自然资源和规划部门责令限期改正；逾期不改正的，按占用面积处耕地开垦费的二倍以上五倍以下罚款；破坏种植条件的，依照前款规定处罚。
违反本条例第十六条第二款第五项规定，侵占、损毁高标准农田的水利工程设施的，由县（区）人民政府水利部门责令停止违法行为，采取其他补救措施，处一万元以上五万元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818c24df58018c8a2abb06528c := inBand 1000000 5000000
theorem rule_ff8081818c24df58018c8a2abb06528c (fen : Nat) :
    fine_ff8081818c24df58018c8a2abb06528c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818c24df58018c8a2abb06528c 999999, fine_ff8081818c24df58018c8a2abb06528c 1000000, fine_ff8081818c24df58018c8a2abb06528c 5000000, fine_ff8081818c24df58018c8a2abb06528c 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
