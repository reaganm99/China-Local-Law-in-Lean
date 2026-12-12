import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文
第十五条　新建、改建、扩建体育设施的，体育设施管理者应当在竣工验收后三十日内向体育主管部门备案。
期限余量 · 「三十日内」
-/
def left_ff80808177e75f880178017bab1d1de8 := remaining .day 30
theorem rule_ff80808177e75f880178017bab1d1de8 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178017bab1d1de8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f880178017bab1d1de8 .day 29, left_ff80808177e75f880178017bab1d1de8 .day 30, left_ff80808177e75f880178017bab1d1de8 .day 31, left_ff80808177e75f880178017bab1d1de8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文
第二十五条　违反本办法规定，建房人未经批准或者违反规划自建房屋，严重影响村庄、乡镇规划的，由乡（镇）人民政府责令停止建设，限期拆除或者没收违法建筑物、构筑物和其它设施；影响村庄、乡镇规划，尚可采取改正措施的，由乡（镇）人民政府责令限期改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff80808177e75f880177fc75dcc61763 := inBand 50000 100000
theorem rule_ff80808177e75f880177fc75dcc61763 (fen : Nat) :
    fine_ff80808177e75f880177fc75dcc61763 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80808177e75f880177fc75dcc61763 49999, fine_ff80808177e75f880177fc75dcc61763 50000, fine_ff80808177e75f880177fc75dcc61763 100000, fine_ff80808177e75f880177fc75dcc61763 100001) =
    (false, true, true, false) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第九条　实行犬只狂犬病强制免疫制度。
养犬人应当在犬只出生四个月内或者免疫有效期届满前，携带犬只进行狂犬病疫苗接种，并取得犬只狂犬病免疫证明。其他养犬人自取得犬只之日起十五日内接种。
农业农村部门应当向社会公布狂犬病免疫接种点。犬只狂犬病免疫证由农业农村部门监制。
期限余量 · 「自取得犬只之日起十五日内」
-/
def left_ff8081819e48b493019e80ee91fb1f2d := remaining .day 15
theorem rule_ff8081819e48b493019e80ee91fb1f2d (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019e80ee91fb1f2d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819e48b493019e80ee91fb1f2d .day 14, left_ff8081819e48b493019e80ee91fb1f2d .day 15, left_ff8081819e48b493019e80ee91fb1f2d .day 16, left_ff8081819e48b493019e80ee91fb1f2d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第二十九条　处置建筑垃圾的消纳场所运营单位、资源化利用特许经营单位，应当向市人民政府城市管理主管部门提出申请，获得城市建筑垃圾处置核准后，方可处置。
市人民政府城市管理主管部门应当自受理单位申请之日起二十个工作日内进行审核。符合条件的，予以核准；不符合条件的，不予核准并书面告知理由。
期限余量 · 「自受理单位申请之日起二十个工作日内」
-/
def left_ff808181a0bc9b0a01a1239c4ac024cf := remaining .workday 20
theorem rule_ff808181a0bc9b0a01a1239c4ac024cf (used : Nat) :
    (∃ r : Int, left_ff808181a0bc9b0a01a1239c4ac024cf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181a0bc9b0a01a1239c4ac024cf .workday 19, left_ff808181a0bc9b0a01a1239c4ac024cf .workday 20, left_ff808181a0bc9b0a01a1239c4ac024cf .workday 21, left_ff808181a0bc9b0a01a1239c4ac024cf .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第七十二条　违反本条例规定，拒不执行停止工地土石方作业和建筑物拆除施工等重污染天气应急措施的，由城市管理主管部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a1239d3975292d := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a1239d3975292d (fen : Nat) :
    fine_ff8081819ff54ab801a1239d3975292d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a1239d3975292d 999999, fine_ff8081819ff54ab801a1239d3975292d 1000000, fine_ff8081819ff54ab801a1239d3975292d 10000000, fine_ff8081819ff54ab801a1239d3975292d 10000001) =
    (false, true, true, false) := by decide

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文
第二十条　违反本规定，运输建筑土方、渣土、垃圾、砂石、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由县级以上人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a1239dc4002932 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a1239dc4002932 (fen : Nat) :
    fine_ff8081819ff54ab801a1239dc4002932 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a1239dc4002932 199999, fine_ff8081819ff54ab801a1239dc4002932 200000, fine_ff8081819ff54ab801a1239dc4002932 2000000, fine_ff8081819ff54ab801a1239dc4002932 2000001) =
    (false, true, true, false) := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文
第四十六条　违反本条例规定，在公共场所及禁烟区域吸烟的，由城市管理行政执法部门责令改正，可以并处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8081819c46f9bb019cb6a8b7ae1a77 := inBand 5000 50000
theorem rule_ff8081819c46f9bb019cb6a8b7ae1a77 (fen : Nat) :
    fine_ff8081819c46f9bb019cb6a8b7ae1a77 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081819c46f9bb019cb6a8b7ae1a77 4999, fine_ff8081819c46f9bb019cb6a8b7ae1a77 5000, fine_ff8081819c46f9bb019cb6a8b7ae1a77 50000, fine_ff8081819c46f9bb019cb6a8b7ae1a77 50001) =
    (false, true, true, false) := by decide

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文
第十八条　旅游资源开发者在办理立项、建设许可前，应当编制旅游资源保护开发方案。取得立项和建设许可后，旅游资源开发者应当在三十日内将开发方案、建设许可报送旅游资源所在地旅游主管部门备案。
保护开发方案应当包括旅游资源开发过程中的保护措施以及建成后旅游景区（点）的旅游资源保护措施。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161282f4d1d72c4 := remaining .day 30
theorem rule_4028abcc612777930161282f4d1d72c4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f4d1d72c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282f4d1d72c4 .day 29, left_4028abcc612777930161282f4d1d72c4 .day 30, left_4028abcc612777930161282f4d1d72c4 .day 31, left_4028abcc612777930161282f4d1d72c4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文
第二十八条　违反本规定，在禁煤区内未按照规定停止燃用煤炭的，由生态环境主管部门没收燃煤设施并组织拆除，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a123a0301c2951 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a123a0301c2951 (fen : Nat) :
    fine_ff8081819ff54ab801a123a0301c2951 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a123a0301c2951 1999999, fine_ff8081819ff54ab801a123a0301c2951 2000000, fine_ff8081819ff54ab801a123a0301c2951 20000000, fine_ff8081819ff54ab801a123a0301c2951 20000001) =
    (false, true, true, false) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第二十条　电动自行车号牌丢失或者损毁的，电动自行车所有人应当在自丢失或者损毁之日起五日内，向原注册登记部门申请补领或者换领。
期限余量 · 「自行车所有人应当在自丢失或者损毁之日起五日内」
-/
def left_ff8081817d0ea263017d12223054077f := remaining .day 5
theorem rule_ff8081817d0ea263017d12223054077f (used : Nat) :
    (∃ r : Int, left_ff8081817d0ea263017d12223054077f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817d0ea263017d12223054077f .day 4, left_ff8081817d0ea263017d12223054077f .day 5, left_ff8081817d0ea263017d12223054077f .day 6, left_ff8081817d0ea263017d12223054077f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文
第十三条　违反本规定，在禁止燃放烟花爆竹的区域和地点燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款。
违反本规定，在重污染天气预警期间燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_4028abcc612777930161282d0f1b703e := inBand 10000 20000
theorem rule_4028abcc612777930161282d0f1b703e (fen : Nat) :
    fine_4028abcc612777930161282d0f1b703e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_4028abcc612777930161282d0f1b703e 9999, fine_4028abcc612777930161282d0f1b703e 10000, fine_4028abcc612777930161282d0f1b703e 20000, fine_4028abcc612777930161282d0f1b703e 20001) =
    (false, true, true, false) := by decide

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文
第二十九条　违反本条例规定，在旧址、遗址、故居、旧居等红色文化资源上刻划、涂抹，或者擅自设置、移动、刻划、涂抹、损毁、拆除红色文化保护标志的，由公安机关给予警告，可以并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff80818186024df301860adbb58631d8 := inBand 10000 20000
theorem rule_ff80818186024df301860adbb58631d8 (fen : Nat) :
    fine_ff80818186024df301860adbb58631d8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80818186024df301860adbb58631d8 9999, fine_ff80818186024df301860adbb58631d8 10000, fine_ff80818186024df301860adbb58631d8 20000, fine_ff80818186024df301860adbb58631d8 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
