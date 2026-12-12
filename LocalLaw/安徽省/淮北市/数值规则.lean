import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文
第二十八条　法规经市人民代表大会或者常务委员会通过后，法制工作委员会应当在通过之日起十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_2c90e5ba6a291d8f016a66d131970663 := remaining .day 15
theorem rule_2c90e5ba6a291d8f016a66d131970663 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a66d131970663 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba6a291d8f016a66d131970663 .day 14, left_2c90e5ba6a291d8f016a66d131970663 .day 15, left_2c90e5ba6a291d8f016a66d131970663 .day 16, left_2c90e5ba6a291d8f016a66d131970663 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第十一条　业主大会会议可以通过电子投票表决系统或者书面等方式，对有关事项进行表决。业主大会会议不得就未公示议题进行表决。
业主大会会议的决定应当自作出之日起三日内向全体业主公示，公示时间不少于三十日，并告知物业所在地居（村）民委员会。
业主大会会议未能形成相关决议决定或者业主就表决结果存在重大意见分歧的，业主委员会应当及时向街道办事处、镇人民政府报告。
期限余量 · 「自作出之日起三日内」
-/
def left_ff80818199e72d6e0199f0e5da6a2688 := remaining .day 3
theorem rule_ff80818199e72d6e0199f0e5da6a2688 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e0199f0e5da6a2688 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818199e72d6e0199f0e5da6a2688 .day 2, left_ff80818199e72d6e0199f0e5da6a2688 .day 3, left_ff80818199e72d6e0199f0e5da6a2688 .day 4, left_ff80818199e72d6e0199f0e5da6a2688 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第二十九条　按照国家规定需由有关部门批准或者核准的建设项目，以划拨方式取得国有土地使用权的，建设单位在报送有关部门批准、核准前，应当持相关文件向城乡规划主管部门申请核发选址意见书。对符合规划要求的，城乡规划主管部门应当自收到申请之日起三十日内核发选址意见书；不符合城乡规划的，不予核发选址意见书，书面告知申请人，并说明理由。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc61277793016127d65be3155b := remaining .day 30
theorem rule_4028abcc61277793016127d65be3155b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d65be3155b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d65be3155b .day 29, left_4028abcc61277793016127d65be3155b .day 30, left_4028abcc61277793016127d65be3155b .day 31, left_4028abcc61277793016127d65be3155b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第十五条　排水设施竣工后，建设单位应当依法组织竣工验收。验收合格的排水设施，建设单位应按照规定办理移交手续；未经验收或者验收不合格的，不得投入使用。
排水设施自竣工验收合格之日起十五日内，建设单位应当将竣工资料报城镇排水主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081818c24df58018c8a2315315200 := remaining .day 15
theorem rule_ff8081818c24df58018c8a2315315200 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c8a2315315200 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24df58018c8a2315315200 .day 14, left_ff8081818c24df58018c8a2315315200 .day 15, left_ff8081818c24df58018c8a2315315200 .day 16, left_ff8081818c24df58018c8a2315315200 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文
第二十六条　违反本条例第十条第一项规定，未经原设计单位或者具有相应资质等级的设计单位提出设计方案,擅自实施涉及建筑主体、承重结构变动的装修工程的，由城市管理（行政执法）部门责令改正，对建设单位处五十万元以上一百万元以下罚款。
违反本条例第十条第二项规定，在装修过程中，擅自变动房屋建筑主体和承重结构的，由城市管理（行政执法）部门责令改正，对装修人处五万元以上十万元以下罚款。
违反本条例第十条第六项规定，在建筑物底层开挖拓展使用空间的，由城市管理（行政执法）部门依照规划有关法律法规规定处理。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081817dc2b0a3017dc61f7e67077c := inBand 5000000 10000000
theorem rule_ff8081817dc2b0a3017dc61f7e67077c (fen : Nat) :
    fine_ff8081817dc2b0a3017dc61f7e67077c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817dc2b0a3017dc61f7e67077c 4999999, fine_ff8081817dc2b0a3017dc61f7e67077c 5000000, fine_ff8081817dc2b0a3017dc61f7e67077c 10000000, fine_ff8081817dc2b0a3017dc61f7e67077c 10000001) =
    (false, true, true, false) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第十八条　经批准设置的大型户外广告设施，申请人应当自收到批准决定之日起六十日内设置。逾期不设置的，视为自行放弃设置权。
期限余量 · 「自收到批准决定之日起六十日内」
-/
def left_ff80808175265dd401754a3595541a98 := remaining .day 60
theorem rule_ff80808175265dd401754a3595541a98 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401754a3595541a98 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808175265dd401754a3595541a98 .day 59, left_ff80808175265dd401754a3595541a98 .day 60, left_ff80808175265dd401754a3595541a98 .day 61, left_ff80808175265dd401754a3595541a98 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文
第三十二条　违反本条例第十条第十一项规定，在城市建（构）筑物、其他设施以及树木上涂写、刻画或者未经批准悬挂、张贴宣传品的，由城市管理部门除责令纠正违法行为、采取补救措施外，可以给予警告，并可处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54a6401a085012e84107d := inBand 10000 50000
theorem rule_ff8081819ff54a6401a085012e84107d (fen : Nat) :
    fine_ff8081819ff54a6401a085012e84107d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a085012e84107d 9999, fine_ff8081819ff54a6401a085012e84107d 10000, fine_ff8081819ff54a6401a085012e84107d 50000, fine_ff8081819ff54a6401a085012e84107d 50001) =
    (false, true, true, false) := by decide

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文
第十四条　违反本条例第五条第三款规定，物业服务企业、宾馆、酒店等单位对服务区域或者责任范围内违法燃放烟花爆竹的行为不劝阻或者劝阻无效后不举报的，由公安机关处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff808081752b7d430176b7f5618d4ad4 := inBand 100000 200000
theorem rule_ff808081752b7d430176b7f5618d4ad4 (fen : Nat) :
    fine_ff808081752b7d430176b7f5618d4ad4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff808081752b7d430176b7f5618d4ad4 99999, fine_ff808081752b7d430176b7f5618d4ad4 100000, fine_ff808081752b7d430176b7f5618d4ad4 200000, fine_ff808081752b7d430176b7f5618d4ad4 200001) =
    (false, true, true, false) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第四十一条　违反本条例第二十二条规定，采矿权人未按照规定进行绿化建设的，由市、县国土资源行政主管部门责令限期改正，逾期不改正的，处以十万元以上五十万元以下罚款；造成严重后果的，吊销采矿许可证。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_4028abcc61277793016128221e6763fe := inBand 10000000 50000000
theorem rule_4028abcc61277793016128221e6763fe (fen : Nat) :
    fine_4028abcc61277793016128221e6763fe fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc61277793016128221e6763fe 9999999, fine_4028abcc61277793016128221e6763fe 10000000, fine_4028abcc61277793016128221e6763fe 50000000, fine_4028abcc61277793016128221e6763fe 50000001) =
    (false, true, true, false) := by decide

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文
第十条　电动自行车、残疾人机动轮椅车所有人应当自购车之日起二十日内到公安机关交通管理部门申请登记。
本条例施行之前购买的电动自行车、残疾人机动轮椅车未经登记的，应当在本条例施行之日起六个月内向公安机关交通管理部门申请登记。
期限余量 · 「自行车、残疾人机动轮椅车所有人应当自购车之日起二十日内」
-/
def left_ff8081817b5e8b6b017b60f4248d00f9 := remaining .day 20
theorem rule_ff8081817b5e8b6b017b60f4248d00f9 (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8b6b017b60f4248d00f9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817b5e8b6b017b60f4248d00f9 .day 19, left_ff8081817b5e8b6b017b60f4248d00f9 .day 20, left_ff8081817b5e8b6b017b60f4248d00f9 .day 21, left_ff8081817b5e8b6b017b60f4248d00f9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
