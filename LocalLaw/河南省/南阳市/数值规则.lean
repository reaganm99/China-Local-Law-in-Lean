import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第三十八条　违反本条例第三十条规定，建设单位未在建设项目施工现场和房屋销售现场，公示配建中小学校、幼儿园的办学性质、规模和标准、计划开工和计划竣工日期等信息的，由市、县（市、区）城市综合执法部门责令限期改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808081752b7d43017670e094c004fa := inBand 500000 2000000
theorem rule_ff808081752b7d43017670e094c004fa (fen : Nat) :
    fine_ff808081752b7d43017670e094c004fa fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808081752b7d43017670e094c004fa 499999, fine_ff808081752b7d43017670e094c004fa 500000, fine_ff808081752b7d43017670e094c004fa 2000000, fine_ff808081752b7d43017670e094c004fa 2000001) =
    (false, true, true, false) := by decide

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文
第二十九条　工程建设项目按照规定需要由多个部门验收的，市、县(市）、区人民政府应当确定牵头部门，组织自然资源和规划、住房城乡建设、人防等部门制定综合验收方案，一次性集中验收、出具验收意见；符合验收备案条件的，自受理之日起七个工作日内出具竣工验收备案文件。法律、法规另有规定的，从其规定。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff8081818364d9030183836ac8f859d9 := remaining .workday 7
theorem rule_ff8081818364d9030183836ac8f859d9 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030183836ac8f859d9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818364d9030183836ac8f859d9 .workday 6, left_ff8081818364d9030183836ac8f859d9 .workday 7, left_ff8081818364d9030183836ac8f859d9 .workday 8, left_ff8081818364d9030183836ac8f859d9 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第十七条　公共停车场经营者应当自领取营业执照之日起十五日内向公安机关备案。
办理备案应当提供营业执照、经营地址及停车位类型、数量、停车场的平面示意图和方位图等资料。经营者对其提供资料的真实性、完整性负责。
备案资料齐全且符合法定形式的，公安机关应当予以备案；备案资料不齐全或者不符合法定形式的，应当一次性告知需要补正的资料。
备案事项发生变更的，经营者应当自变更之日起十五日内向公安机关变更备案信息。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff8081818c00e12e018c13b5fd8f3185 := remaining .day 15
theorem rule_ff8081818c00e12e018c13b5fd8f3185 (used : Nat) :
    (∃ r : Int, left_ff8081818c00e12e018c13b5fd8f3185 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c00e12e018c13b5fd8f3185 .day 14, left_ff8081818c00e12e018c13b5fd8f3185 .day 15, left_ff8081818c00e12e018c13b5fd8f3185 .day 16, left_ff8081818c00e12e018c13b5fd8f3185 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文
第四十五条　违反本条例第二十八条第一款规定的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff8081819ff54ab801a0808f4e121198 := inBand 5000 10000
theorem rule_ff8081819ff54ab801a0808f4e121198 (fen : Nat) :
    fine_ff8081819ff54ab801a0808f4e121198 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff8081819ff54ab801a0808f4e121198 4999, fine_ff8081819ff54ab801a0808f4e121198 5000, fine_ff8081819ff54ab801a0808f4e121198 10000, fine_ff8081819ff54ab801a0808f4e121198 10001) =
    (false, true, true, false) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第三十条　城市管理综合执法部门查处案件需要违法违规行为认定、城市规划核实、专业技术鉴定、资质资格和专业技术核准、质量安全监督检查等专业认定意见，属于相关行政主管部门职责范围事项的，相关行政主管部门应当自收到函件之日起十五日内出具专业认定意见并附相关依据；不能按时提供的，应当书面说明理由并明确答复期限；不属于本部门行政管理职责范围事项的，相关行政主管部门应当自收到函件之日起三日内书面函告城市管理综合执法部门。
期限余量 · 「自收到函件之日起三日内」
-/
def left_ff8081818180a22501818e991f3d6638 := remaining .day 3
theorem rule_ff8081818180a22501818e991f3d6638 (used : Nat) :
    (∃ r : Int, left_ff8081818180a22501818e991f3d6638 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081818180a22501818e991f3d6638 .day 2, left_ff8081818180a22501818e991f3d6638 .day 3, left_ff8081818180a22501818e991f3d6638 .day 4, left_ff8081818180a22501818e991f3d6638 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第三十三条　违反本条例第十六条第二款、第二十四条第三款、第二十六条第三款规定，未按照规定进行公示的，由城市管理综合执法部门责令限期改正；逾期不改正的，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a0808fb2f311a0 := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a0808fb2f311a0 (fen : Nat) :
    fine_ff8081819ff54ab801a0808fb2f311a0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0808fb2f311a0 199999, fine_ff8081819ff54ab801a0808fb2f311a0 200000, fine_ff8081819ff54ab801a0808fb2f311a0 1000000, fine_ff8081819ff54ab801a0808fb2f311a0 1000001) =
    (false, true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第四十三条　违反本条例第三十三条规定的，由城市管理综合执法部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a0808ede5a1e52 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a0808ede5a1e52 (fen : Nat) :
    fine_ff8081819ff541ea01a0808ede5a1e52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a0808ede5a1e52 99999, fine_ff8081819ff541ea01a0808ede5a1e52 100000, fine_ff8081819ff541ea01a0808ede5a1e52 500000, fine_ff8081819ff541ea01a0808ede5a1e52 500001) =
    (false, true, true, false) := by decide

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文
第二十一条　违反本规定第十四条规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff80818198a7eafa0198f35c00d564c0 := inBand 500000 3000000
theorem rule_ff80818198a7eafa0198f35c00d564c0 (fen : Nat) :
    fine_ff80818198a7eafa0198f35c00d564c0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818198a7eafa0198f35c00d564c0 499999, fine_ff80818198a7eafa0198f35c00d564c0 500000, fine_ff80818198a7eafa0198f35c00d564c0 3000000, fine_ff80818198a7eafa0198f35c00d564c0 3000001) =
    (false, true, true, false) := by decide

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文
第三十九条　违反本条例第三十三条第二项规定的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处一百元以上五百元以下罚款。
违反本条例第三十三条第三项规定的，由消防救援机构或者公安机关责令改正；拒不改正的，处以二百元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081817d55643e017d73bea9cd78cc := inBand 10000 50000
theorem rule_ff8081817d55643e017d73bea9cd78cc (fen : Nat) :
    fine_ff8081817d55643e017d73bea9cd78cc fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817d55643e017d73bea9cd78cc 9999, fine_ff8081817d55643e017d73bea9cd78cc 10000, fine_ff8081817d55643e017d73bea9cd78cc 50000, fine_ff8081817d55643e017d73bea9cd78cc 50001) =
    (false, true, true, false) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文
第十二条　不可移动文物的保护管理责任人应当按照下列规定确定：
（一）不可移动文物为国有的，使用人为保护管理责任人；
（二）不可移动文物为非国有的，所有人为保护管理责任人；
（三）没有使用人的国有不可移动文物和所有人不明确的非国有不可移动文物，由所在地县（市、区）人民政府确定保护管理责任人。
国有不可移动文物的保护管理责任人应当与市、县（市、区）文物行政主管部门签订文物保护责任书。保护管理责任人变更的，应当自变更之日起三十日内书面报告文物行政主管部门，并重新签订保护责任书。
期限余量 · 「自变更之日起三十日内」
-/
def left_2c90e5b96c128b4c016dd82fdc6449a2 := remaining .day 30
theorem rule_2c90e5b96c128b4c016dd82fdc6449a2 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016dd82fdc6449a2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016dd82fdc6449a2 .day 29, left_2c90e5b96c128b4c016dd82fdc6449a2 .day 30, left_2c90e5b96c128b4c016dd82fdc6449a2 .day 31, left_2c90e5b96c128b4c016dd82fdc6449a2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文
第三十三条　违反本条例第十五条第一项规定的，由市、县（市）、区水行政主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第十五条第二项、第三项规定的，由市、县（市）、区水行政主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819150458d0191c68eee311dce := inBand 1000000 5000000
theorem rule_ff8081819150458d0191c68eee311dce (fen : Nat) :
    fine_ff8081819150458d0191c68eee311dce fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819150458d0191c68eee311dce 999999, fine_ff8081819150458d0191c68eee311dce 1000000, fine_ff8081819150458d0191c68eee311dce 5000000, fine_ff8081819150458d0191c68eee311dce 5000001) =
    (false, true, true, false) := by decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文
第三十八条　违规使用肥料、农药等农业投入品的，由县级以上人民政府农业农村、林业主管部门责令改正；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a0808e3170118d := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a0808e3170118d (fen : Nat) :
    fine_ff8081819ff54ab801a0808e3170118d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0808e3170118d 199999, fine_ff8081819ff54ab801a0808e3170118d 200000, fine_ff8081819ff54ab801a0808e3170118d 2000000, fine_ff8081819ff54ab801a0808e3170118d 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
