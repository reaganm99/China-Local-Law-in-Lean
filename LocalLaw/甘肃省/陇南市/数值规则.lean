import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文
第十八条　严格管理区内的犬只，自取得狂犬病等免疫证之日起十五日内，养犬人应当携带犬只到所在地的城市管理部门采集犬只信息，申请办理养犬登记。
城市管理部门应当对符合条件的予以登记，当日核发犬牌、养犬登记证；对不符合条件的，不予登记并书面说明理由，同时告知养犬人于十五日内将犬只自行处理或者送至犬只收容留检场所。
期限余量 · 「自取得狂犬病等免疫证之日起十五日内」
-/
def left_ff808181842c261c0184648202a1162d := remaining .day 15
theorem rule_ff808181842c261c0184648202a1162d (used : Nat) :
    (∃ r : Int, left_ff808181842c261c0184648202a1162d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c261c0184648202a1162d .day 14, left_ff808181842c261c0184648202a1162d .day 15, left_ff808181842c261c0184648202a1162d .day 16, left_ff808181842c261c0184648202a1162d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文
第三十四条　违反本条例第十六条、第二十三条第一项规定，尚不构成犯罪的，由县级以上人民政府文物主管部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff80818187c29b140187ee96cb2f7a1a := inBand 5000000 50000000
theorem rule_ff80818187c29b140187ee96cb2f7a1a (fen : Nat) :
    fine_ff80818187c29b140187ee96cb2f7a1a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818187c29b140187ee96cb2f7a1a 4999999, fine_ff80818187c29b140187ee96cb2f7a1a 5000000, fine_ff80818187c29b140187ee96cb2f7a1a 50000000, fine_ff80818187c29b140187ee96cb2f7a1a 50000001) =
    (false, true, true, false) := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文
第三十八条　违反本条例第二十一条规定，超出门（窗）摆放商品、堆放物料、摆摊设点或者从事加工、制作、修理、洗车等经营行为，由市、县（区）城乡环境卫生综合治理主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819ff54ab801a065a2612b0ff2 := inBand 20000 100000
theorem rule_ff8081819ff54ab801a065a2612b0ff2 (fen : Nat) :
    fine_ff8081819ff54ab801a065a2612b0ff2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a065a2612b0ff2 19999, fine_ff8081819ff54ab801a065a2612b0ff2 20000, fine_ff8081819ff54ab801a065a2612b0ff2 100000, fine_ff8081819ff54ab801a065a2612b0ff2 100001) =
    (false, true, true, false) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第二十三条　经营性停车场的经营者，应当自依法办理注册登记之日起十五日内向辖区内的住建部门备案。
停车场经营者变更登记事项或者注销的，应当按规定办理相关变更、注销登记，并自变更、注销登记之日起十五日内向原备案部门办理备案。
期限余量 · 「自依法办理注册登记之日起十五日内」
-/
def left_ff8081818bd27b26018bd622d7971698 := remaining .day 15
theorem rule_ff8081818bd27b26018bd622d7971698 (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bd622d7971698 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818bd27b26018bd622d7971698 .day 14, left_ff8081818bd27b26018bd622d7971698 .day 15, left_ff8081818bd27b26018bd622d7971698 .day 16, left_ff8081818bd27b26018bd622d7971698 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
