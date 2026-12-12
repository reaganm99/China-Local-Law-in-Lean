import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文
第十六条　饲养犬只实行登记制度。
养犬人应当自取得犬只免疫证明之日起二十日内，到所在地区（县）公安机关办理养犬登记。
期限余量 · 「自取得犬只免疫证明之日起二十日内」
-/
def left_ff8080816fbc57c1016fc63f6041117f := remaining .day 20
theorem rule_ff8080816fbc57c1016fc63f6041117f (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fc63f6041117f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816fbc57c1016fc63f6041117f .day 19, left_ff8080816fbc57c1016fc63f6041117f .day 20, left_ff8080816fbc57c1016fc63f6041117f .day 21, left_ff8080816fbc57c1016fc63f6041117f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文
第四十五条　常务委员会通过的地方性法规，自通过之日起三十日内报请自治区人民代表大会常务委员会审查批准，经批准后由常务委员会发布公告予以公布。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff808181971b89730197cef50f9f411c := remaining .day 30
theorem rule_ff808181971b89730197cef50f9f411c (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197cef50f9f411c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b89730197cef50f9f411c .day 29, left_ff808181971b89730197cef50f9f411c .day 30, left_ff808181971b89730197cef50f9f411c .day 31, left_ff808181971b89730197cef50f9f411c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文
第八条　任何单位和个人发现文物存在安全隐患的，应当及时向文物所在地的文旅行政部门报告，文旅行政部门接到报告后，应当派人在二十四小时内到达现场，并在七日内提出处理意见。
文旅行政部门发现文物存在安全隐患的，应当及时采取保护措施。
期限余量 · 「七日内」
-/
def left_ff80818198a7ecd401994bb4eb451b82 := remaining .day 7
theorem rule_ff80818198a7ecd401994bb4eb451b82 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd401994bb4eb451b82 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818198a7ecd401994bb4eb451b82 .day 6, left_ff80818198a7ecd401994bb4eb451b82 .day 7, left_ff80818198a7ecd401994bb4eb451b82 .day 8, left_ff80818198a7ecd401994bb4eb451b82 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文
第三十七条　违反本条例第三十二条第二款规定的，由住房和城乡建设主管部门责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081817dfa1089017e008706931a3f := inBand 500000 1000000
theorem rule_ff8081817dfa1089017e008706931a3f (fen : Nat) :
    fine_ff8081817dfa1089017e008706931a3f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081817dfa1089017e008706931a3f 499999, fine_ff8081817dfa1089017e008706931a3f 500000, fine_ff8081817dfa1089017e008706931a3f 1000000, fine_ff8081817dfa1089017e008706931a3f 1000001) =
    (false, true, true, false) := by decide

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文
第十八条　违反本条例第十四条规定的，由市、区（县）生态环境主管部门处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181927f12760194023124f51fcd := inBand 100000 1000000
theorem rule_ff808181927f12760194023124f51fcd (fen : Nat) :
    fine_ff808181927f12760194023124f51fcd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f12760194023124f51fcd 99999, fine_ff808181927f12760194023124f51fcd 100000, fine_ff808181927f12760194023124f51fcd 1000000, fine_ff808181927f12760194023124f51fcd 1000001) =
    (false, true, true, false) := by decide

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文
第二十四条　违反本条例规定，在公共绿地随意采摘花木、踩踏草坪或者损毁绿化设施的，由城市绿化行政部门责令停止侵害，可以处五十元以上二百元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808175265dd40175966b484b6027 := inBand 5000 20000
theorem rule_ff80808175265dd40175966b484b6027 (fen : Nat) :
    fine_ff80808175265dd40175966b484b6027 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808175265dd40175966b484b6027 4999, fine_ff80808175265dd40175966b484b6027 5000, fine_ff80808175265dd40175966b484b6027 20000, fine_ff80808175265dd40175966b484b6027 20001) =
    (false, true, true, false) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文
第四十一条　违反本条例第三十一条规定的，由水行政部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款。情节严重的，吊销取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c1016fcc63b68d20c6 := inBand 2000000 10000000
theorem rule_ff8080816fbc57c1016fcc63b68d20c6 (fen : Nat) :
    fine_ff8080816fbc57c1016fcc63b68d20c6 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcc63b68d20c6 1999999, fine_ff8080816fbc57c1016fcc63b68d20c6 2000000, fine_ff8080816fbc57c1016fcc63b68d20c6 10000000, fine_ff8080816fbc57c1016fcc63b68d20c6 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
