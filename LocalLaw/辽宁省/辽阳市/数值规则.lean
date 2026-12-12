import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文
第三十二条　违反本条例第十四条第一项规定，在文物和文物保护单位标志上刻划、涂画、张贴，尚不严重的，由市、县（市）区公安机关或者文物所在单位给予警告，可以并处一百元以上二百元以下罚款。
违反本条例第十四条其他规定的，按照相关法律、法规予以处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_2c90e5ba6a291d8f016dd92fcdd67e8d := inBand 10000 20000
theorem rule_2c90e5ba6a291d8f016dd92fcdd67e8d (fen : Nat) :
    fine_2c90e5ba6a291d8f016dd92fcdd67e8d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016dd92fcdd67e8d 9999, fine_2c90e5ba6a291d8f016dd92fcdd67e8d 10000, fine_2c90e5ba6a291d8f016dd92fcdd67e8d 20000, fine_2c90e5ba6a291d8f016dd92fcdd67e8d 20001) =
    (false, true, true, false) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第三十二条　违反本条例第二十二条规定，擅自设置、移动、涂改或者损毁历史文化名镇、历史文化名村、历史文化街区保护标志的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817e00906b017e2ee08b297b5e := inBand 1000000 5000000
theorem rule_ff8081817e00906b017e2ee08b297b5e (fen : Nat) :
    fine_ff8081817e00906b017e2ee08b297b5e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e00906b017e2ee08b297b5e 999999, fine_ff8081817e00906b017e2ee08b297b5e 1000000, fine_ff8081817e00906b017e2ee08b297b5e 5000000, fine_ff8081817e00906b017e2ee08b297b5e 5000001) =
    (false, true, true, false) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第四十条　因建设基础设施、公共服务设施、公共安全设施或者防灾减灾应急需要搭建的辅助性建筑物、构筑物及依据有关规定建设临时工程的，建设单位（个人）应当申请办理临时建设用地规划许可证、临时建设工程规划许可证、乡村建设规划许可证。
城乡规划主管部门受理申请后，对符合规定的，应当自受理申请之日起二十个工作日内核发临时规划许可证；对不符合规定的，不予核发，告知申请人并书面说明理由。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_4028abcc6127779301612813c47b545c := remaining .workday 20
theorem rule_4028abcc6127779301612813c47b545c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612813c47b545c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc6127779301612813c47b545c .workday 19, left_4028abcc6127779301612813c47b545c .workday 20, left_4028abcc6127779301612813c47b545c .workday 21, left_4028abcc6127779301612813c47b545c .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十七条　任何单位和个人不得擅自在道路和公共场地借助护栏、电线杆等悬挂物品。
违反前款规定的，责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_2c90e5bb6200722a0164834192b80214 := inBand 10000 100000
theorem rule_2c90e5bb6200722a0164834192b80214 (fen : Nat) :
    fine_2c90e5bb6200722a0164834192b80214 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_2c90e5bb6200722a0164834192b80214 9999, fine_2c90e5bb6200722a0164834192b80214 10000, fine_2c90e5bb6200722a0164834192b80214 100000, fine_2c90e5bb6200722a0164834192b80214 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文
第二十九条　违反本条例规定，有下列行为之一的，由生态环境部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在一级水源保护区内建设畜禽养殖场、养殖小区的；
（二）在一、二级水源保护区及准保护区内新设采矿权和商业性探矿权的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff8081818ba42296018ba84de4a71056 := inBand 10000000 50000000
theorem rule_ff8081818ba42296018ba84de4a71056 (fen : Nat) :
    fine_ff8081818ba42296018ba84de4a71056 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081818ba42296018ba84de4a71056 9999999, fine_ff8081818ba42296018ba84de4a71056 10000000, fine_ff8081818ba42296018ba84de4a71056 50000000, fine_ff8081818ba42296018ba84de4a71056 50000001) =
    (false, true, true, false) := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文
第三十八条　违反本条例第十四条规定，任何单位擅自关闭、闲置、或者拆除生活垃圾处理设施、场所的，由住房和城乡建设部门责令改正，处十万元以上一百万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081817e008c43017e2ee579a778fc := inBand 10000000 100000000
theorem rule_ff8081817e008c43017e2ee579a778fc (fen : Nat) :
    fine_ff8081817e008c43017e2ee579a778fc fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081817e008c43017e2ee579a778fc 9999999, fine_ff8081817e008c43017e2ee579a778fc 10000000, fine_ff8081817e008c43017e2ee579a778fc 100000000, fine_ff8081817e008c43017e2ee579a778fc 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
