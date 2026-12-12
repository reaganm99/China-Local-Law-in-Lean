import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第三十二条　违反本条例第十五条第一款规定，在生产、建设等活动中发现恐龙化石不报告的，由自然资源主管部门对建设工程实施单位处五千元以上一万元以下罚款；造成恐龙化石损毁的，依法承担相应的法律责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819014ec3f01905cdc1eb84d5d := inBand 500000 1000000
theorem rule_ff8081819014ec3f01905cdc1eb84d5d (fen : Nat) :
    fine_ff8081819014ec3f01905cdc1eb84d5d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819014ec3f01905cdc1eb84d5d 499999, fine_ff8081819014ec3f01905cdc1eb84d5d 500000, fine_ff8081819014ec3f01905cdc1eb84d5d 1000000, fine_ff8081819014ec3f01905cdc1eb84d5d 1000001) =
    (false, true, true, false) := by decide

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文
第二十九条　违反本条例第十六条规定，运输煤炭、垃圾、渣土、土方、砂石和灰浆等散装、流体物料的车辆，未配备卫星定位装置或者未按照规定的时间行驶的，由公安机关交通管理部门责令改正，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181a1cf000801a210679fd9369b := inBand 500000 2000000
theorem rule_ff808181a1cf000801a210679fd9369b (fen : Nat) :
    fine_ff808181a1cf000801a210679fd9369b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a1cf000801a210679fd9369b 499999, fine_ff808181a1cf000801a210679fd9369b 500000, fine_ff808181a1cf000801a210679fd9369b 2000000, fine_ff808181a1cf000801a210679fd9369b 2000001) =
    (false, true, true, false) := by decide

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文
第二十八条　违反本条例第十八条第二项规定，携带犬只外出，未由成年人用牵引带牵领或者装入笼内的，由城市管理综合执法主管部门责令改正，对单位处一千元以上二千元以下罚款，对个人处一百元以上二百元以下罚款；未即时清理犬只粪便等排泄物，污染市容环境卫生的，由城市管理综合执法主管部门责令改正，清除污物，处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff808181a1cf000801a2105ef73535bd := inBand 100000 200000
theorem rule_ff808181a1cf000801a2105ef73535bd (fen : Nat) :
    fine_ff808181a1cf000801a2105ef73535bd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff808181a1cf000801a2105ef73535bd 99999, fine_ff808181a1cf000801a2105ef73535bd 100000, fine_ff808181a1cf000801a2105ef73535bd 200000, fine_ff808181a1cf000801a2105ef73535bd 200001) =
    (false, true, true, false) := by decide

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文
第三十五条　违反本条例第十四条第二款规定，未经批准，擅自引进外来物种的，由有关主管部门根据职责分工，没收引进的外来物种，并处五万元以上二十五万元以下的罚款；未经批准，擅自释放或者丢弃外来物种的，由有关主管部门根据职责分工，责令限期捕回、找回释放或者丢弃的外来物种，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181a1cf000801a210638a63363d := inBand 2000000 5000000
theorem rule_ff808181a1cf000801a210638a63363d (fen : Nat) :
    fine_ff808181a1cf000801a210638a63363d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181a1cf000801a210638a63363d 1999999, fine_ff808181a1cf000801a210638a63363d 2000000, fine_ff808181a1cf000801a210638a63363d 5000000, fine_ff808181a1cf000801a210638a63363d 5000001) =
    (false, true, true, false) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第二十一条　县（区）人民政府应当自革命旧址保护名录公布之日起一年内组织文化、发展和改革、自然资源、住房和城乡建设、旅游、生态环境、退役军人事务和党史研究机构编制革命旧址保护利用专项规划，报市人民政府批准后公布实施，自批准之日起三十日内向社会公布。
革命旧址保护利用专项规划应当与国土空间规划、城乡规划、历史文化保护规划、生态环境保护规划、旅游产业发展规划相衔接。
编制革命旧址保护利用专项规划，应当经过专家委员会会议论证，并征求革命旧址所有权人、使用人和其他利害关系人及社会公众的意见。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff80808176f4de080176f675243a0325 := remaining .day 30
theorem rule_ff80808176f4de080176f675243a0325 (used : Nat) :
    (∃ r : Int, left_ff80808176f4de080176f675243a0325 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808176f4de080176f675243a0325 .day 29, left_ff80808176f4de080176f675243a0325 .day 30, left_ff80808176f4de080176f675243a0325 .day 31, left_ff80808176f4de080176f675243a0325 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
