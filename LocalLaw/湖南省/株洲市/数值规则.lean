import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第四十三条　市人民政府制定的规章，应当自公布之日起三十日内，报送常务委员会备案。报送备案的文件包括规章文本、说明和备案报告。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f1276019448f28279024b := remaining .day 30
theorem rule_ff808181927f1276019448f28279024b (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019448f28279024b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019448f28279024b .day 29, left_ff808181927f1276019448f28279024b .day 30, left_ff808181927f1276019448f28279024b .day 31, left_ff808181927f1276019448f28279024b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文
第十七条　违反本条例第十五条第七项规定，妨碍公共安全视频图像信息系统正常使用的，由公安机关责令限期改正；逾期不改正的，对个人处警告或者五百元以下罚款，对单位处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081818c24e05b018cfc99da3426f1 := inBand 300000 1000000
theorem rule_ff8081818c24e05b018cfc99da3426f1 (fen : Nat) :
    fine_ff8081818c24e05b018cfc99da3426f1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081818c24e05b018cfc99da3426f1 299999, fine_ff8081818c24e05b018cfc99da3426f1 300000, fine_ff8081818c24e05b018cfc99da3426f1 1000000, fine_ff8081818c24e05b018cfc99da3426f1 1000001) =
    (false, true, true, false) := by decide

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文
第二十二条　违反本条例第二十一条第一项、第二项规定的，乡（镇）人民政府应当对其批评教育、责令改正；造成损失的，应当依法赔偿。拒不改正的，乡（镇）人民政府可以处五百元以上二千元以下罚款。
违反本条例第二十一条第三项、第四项、第五项、第六项、第七项规定，依照法律法规的规定处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181a1440cda01a18aa775c2512b := inBand 50000 200000
theorem rule_ff808181a1440cda01a18aa775c2512b (fen : Nat) :
    fine_ff808181a1440cda01a18aa775c2512b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a1440cda01a18aa775c2512b 49999, fine_ff808181a1440cda01a18aa775c2512b 50000, fine_ff808181a1440cda01a18aa775c2512b 200000, fine_ff808181a1440cda01a18aa775c2512b 200001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第七十二条　违反第三十七条第二款规定的，由城市管理部门责令改正；拒不改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808181a1440cda01a18aa3246850f7 := inBand 10000 50000
theorem rule_ff808181a1440cda01a18aa3246850f7 (fen : Nat) :
    fine_ff808181a1440cda01a18aa3246850f7 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a1440cda01a18aa3246850f7 9999, fine_ff808181a1440cda01a18aa3246850f7 10000, fine_ff808181a1440cda01a18aa3246850f7 50000, fine_ff808181a1440cda01a18aa3246850f7 50001) =
    (false, true, true, false) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文
第三十七条　违反本条例第二十五条规定，未经批准擅自迁移、拆除不可移动物质工业遗产的，由文物行政主管部门处五万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def fine_ff808181a1440cda01a18aa6795f5118 := inBand 5000000 30000000
theorem rule_ff808181a1440cda01a18aa6795f5118 (fen : Nat) :
    fine_ff808181a1440cda01a18aa6795f5118 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (fine_ff808181a1440cda01a18aa6795f5118 4999999, fine_ff808181a1440cda01a18aa6795f5118 5000000, fine_ff808181a1440cda01a18aa6795f5118 30000000, fine_ff808181a1440cda01a18aa6795f5118 30000001) =
    (false, true, true, false) := by decide

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
原文
第二十五条　烟花爆竹生产企业违反本条例第九条规定，未按规定应用烟花爆竹流向管理信息系统的，由应急管理部门责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081817bca2118017bced60e370d0b := inBand 500000 3000000
theorem rule_ff8081817bca2118017bced60e370d0b (fen : Nat) :
    fine_ff8081817bca2118017bced60e370d0b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817bca2118017bced60e370d0b 499999, fine_ff8081817bca2118017bced60e370d0b 500000, fine_ff8081817bca2118017bced60e370d0b 3000000, fine_ff8081817bca2118017bced60e370d0b 3000001) =
    (false, true, true, false) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文
第二十四条　违反本条例规定，畜禽养殖户在禁止养殖区域从事畜禽养殖活动的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五千元以上三万元以下的罚款，并报有批准权的人民政府责令拆除或者关闭畜禽养殖场所。畜禽养殖户在饮用水水源一级保护区内从事畜禽养殖活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭畜禽养殖场所。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181a144173201a18aa8127a0c17 := inBand 2000000 10000000
theorem rule_ff808181a144173201a18aa8127a0c17 (fen : Nat) :
    fine_ff808181a144173201a18aa8127a0c17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a144173201a18aa8127a0c17 1999999, fine_ff808181a144173201a18aa8127a0c17 2000000, fine_ff808181a144173201a18aa8127a0c17 10000000, fine_ff808181a144173201a18aa8127a0c17 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
