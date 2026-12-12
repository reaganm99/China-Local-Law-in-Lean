import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第十八条　登记部门自收到养犬登记申请材料之日起十个工作日内完成审核。符合条件的，准予登记，发放犬牌、犬证、电子标识。不符合条件的，不予登记，并说明理由，告知申请人十日内将犬只依法自行处置或者送到犬只收容场所。
期限余量 · 「自收到养犬登记申请材料之日起十个工作日内」
-/
def left_ff80818179b2ae250179d60d9cfe2d41 := remaining .workday 10
theorem rule_ff80818179b2ae250179d60d9cfe2d41 (used : Nat) :
    (∃ r : Int, left_ff80818179b2ae250179d60d9cfe2d41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818179b2ae250179d60d9cfe2d41 .workday 9, left_ff80818179b2ae250179d60d9cfe2d41 .workday 10, left_ff80818179b2ae250179d60d9cfe2d41 .workday 11, left_ff80818179b2ae250179d60d9cfe2d41 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二十五条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。违反规定的，由市城市管理执法部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a03d0832c143fe := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a03d0832c143fe (fen : Nat) :
    fine_ff8081819ff541ea01a03d0832c143fe fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d0832c143fe 199999, fine_ff8081819ff541ea01a03d0832c143fe 200000, fine_ff8081819ff541ea01a03d0832c143fe 2000000, fine_ff8081819ff541ea01a03d0832c143fe 2000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第二十八条　业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会委员中推选业主委员会主任和副主任，并在推选完成之日起三日内，在物业服务管理区域内显著位置公示业主委员会主任、副主任和其他委员的名单。
业主委员会委员具有同等表决权，每届任期不超过五年，可以连选连任。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff80818190734f1d0190918f222706d6 := remaining .day 7
theorem rule_ff80818190734f1d0190918f222706d6 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190918f222706d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818190734f1d0190918f222706d6 .day 6, left_ff80818190734f1d0190918f222706d6 .day 7, left_ff80818190734f1d0190918f222706d6 .day 8, left_ff80818190734f1d0190918f222706d6 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文
第四十三条　违反本条例第三十八条规定，对不服从城市绿地管理单位管理的商业、服务摊点，由城管执法部门给予警告，可以并处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a03d0ad80d444c := inBand 100000 200000
theorem rule_ff8081819ff541ea01a03d0ad80d444c (fen : Nat) :
    fine_ff8081819ff541ea01a03d0ad80d444c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d0ad80d444c 99999, fine_ff8081819ff541ea01a03d0ad80d444c 100000, fine_ff8081819ff541ea01a03d0ad80d444c 200000, fine_ff8081819ff541ea01a03d0ad80d444c 200001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文
第十八条　违反本条例第十一条、第十二条、第十三条之规定的，由市文物行政主管部门给予警告、责令改正，采取其他补救措施，让违反者赔偿损失，并处以罚款，构成犯罪的，依法追究刑事责任。
（一）在岩画本体上刻划、涂绘、损坏尚不严重的或者擅自移动、损害黑山岩画保护标志、界桩、界碑及其他保护设施的，处二百元以下罚款；
（二）进行祭祀、殡葬等行为的，处一千元以上两千元以下罚款；情节严重的，处两千元以上五千元以下罚款；
（三）驾驶机动车辆进行越野、探险等行为的，处一千元以上五千元以下罚款；
（四）在岩画本体和所依附的崖壁上擅自脱模复制、拓印岩画或其他损害岩画本体及其依存环境、文化景观的，处两千元以上五千元以下罚款；
（五）进行取土、取石、开垦植被、改变水系等破坏地形地貌和生态环境行为的，处五千元以上一万元以下罚款；情节严重的，处一万元以上两万元以下罚款；
（六）撬砸、故意踩踏画面和在岩画本体所依附的崖壁上刻画新的图画、文字或符号的，处五千元以上两万元以下罚款；情节严重的，处两万元以上五万元以下罚款；
（七）擅自在黑山岩画保护范围内进行建设工程或者探矿、采矿、爆破、钻探、挖掘等作业的，责令改正，造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「一万元以上两万元以下罚款」
-/
def fine_ff80808171e9e1810171ee582e3209f9 := inBand 1000000 2000000
theorem rule_ff80808171e9e1810171ee582e3209f9 (fen : Nat) :
    fine_ff80808171e9e1810171ee582e3209f9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff80808171e9e1810171ee582e3209f9 999999, fine_ff80808171e9e1810171ee582e3209f9 1000000, fine_ff80808171e9e1810171ee582e3209f9 2000000, fine_ff80808171e9e1810171ee582e3209f9 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
