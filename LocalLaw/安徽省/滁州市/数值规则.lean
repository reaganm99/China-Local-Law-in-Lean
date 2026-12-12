import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文
第二十四条　违反本条例第十二条第二项和第三项规定，刻划、涂污或者损坏文物尚不严重的，擅自移动、拆除、损毁保护标志和界桩等文物保护设施的，由公安机关或者文物行政部门责令改正，并给予警告，可以并处五十元以上两百元以下罚款。
罚款区间 · 「五十元以上两百元以下罚款」
-/
def fine_ff8081817b5e8676017b60f91d730101 := inBand 5000 20000
theorem rule_ff8081817b5e8676017b60f91d730101 (fen : Nat) :
    fine_ff8081817b5e8676017b60f91d730101 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817b5e8676017b60f91d730101 4999, fine_ff8081817b5e8676017b60f91d730101 5000, fine_ff8081817b5e8676017b60f91d730101 20000, fine_ff8081817b5e8676017b60f91d730101 20001) =
    (false, true, true, false) := by decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文
第二十四条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报送省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127e421a52326 := remaining .day 15
theorem rule_4028abcc61277793016127e421a52326 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e421a52326 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127e421a52326 .day 14, left_4028abcc61277793016127e421a52326 .day 15, left_4028abcc61277793016127e421a52326 .day 16, left_4028abcc61277793016127e421a52326 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文
第十三条　实行企业开办登记、公章刻制、涉税业务办理、银行开户、社保登记、住房公积金缴存登记等一网填报、合并申请、一次办理。除依法需要实质审查、前置许可外，开办企业手续齐全的应当在一个工作日内办结。
实施企业住所（经营场所）登记申报承诺制改革和“一照多址”改革，推行住所（经营场所）在线核验，推进企业法律文书送达地址先行确认及责任承诺制。
期限余量 · 「一个工作日内」
-/
def left_ff8081817dc2b0a3017dc62941790842 := remaining .workday 1
theorem rule_ff8081817dc2b0a3017dc62941790842 (used : Nat) :
    (∃ r : Int, left_ff8081817dc2b0a3017dc62941790842 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081817dc2b0a3017dc62941790842 .workday 0, left_ff8081817dc2b0a3017dc62941790842 .workday 1, left_ff8081817dc2b0a3017dc62941790842 .workday 2, left_ff8081817dc2b0a3017dc62941790842 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第三十八条　违反本条例第二十七条规定，擅自砍伐树木的，由城市绿化行政主管部门责令停止侵害，按照规定补植树木或者采取其他补救措施，可以并处每棵树二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016cdb00ddba4eda := inBand 200000 1000000
theorem rule_2c90e5ba6a291d8f016cdb00ddba4eda (fen : Nat) :
    fine_2c90e5ba6a291d8f016cdb00ddba4eda fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016cdb00ddba4eda 199999, fine_2c90e5ba6a291d8f016cdb00ddba4eda 200000, fine_2c90e5ba6a291d8f016cdb00ddba4eda 1000000, fine_2c90e5ba6a291d8f016cdb00ddba4eda 1000001) =
    (false, true, true, false) := by decide

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文
第二十七条　违反本条例第十一条第二款规定的，由设置地理界标、警示标志和防护隔离设施的部门责令停止违法行为，限期恢复原状；情节严重的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127eaf7552a81 := inBand 200000 1000000
theorem rule_4028abcc61277793016127eaf7552a81 (fen : Nat) :
    fine_4028abcc61277793016127eaf7552a81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127eaf7552a81 199999, fine_4028abcc61277793016127eaf7552a81 200000, fine_4028abcc61277793016127eaf7552a81 1000000, fine_4028abcc61277793016127eaf7552a81 1000001) =
    (false, true, true, false) := by decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文
第三十四条　违反本条例第二十条规定，未采取扬尘污染防治措施的，由县级以上人民政府环境保护主管部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167e316ae3c4590 := inBand 200000 1000000
theorem rule_2c90e5ba65c68cf70167e316ae3c4590 (fen : Nat) :
    fine_2c90e5ba65c68cf70167e316ae3c4590 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167e316ae3c4590 199999, fine_2c90e5ba65c68cf70167e316ae3c4590 200000, fine_2c90e5ba65c68cf70167e316ae3c4590 1000000, fine_2c90e5ba65c68cf70167e316ae3c4590 1000001) =
    (false, true, true, false) := by decide

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文
第二十八条　违反本条例第十条第二项规定，在室内公共场所和其他有禁烟标志的场所吸烟的，由卫生健康行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816fbc57c1016fcb1e1dc21a32 := inBand 5000 20000
theorem rule_ff8080816fbc57c1016fcb1e1dc21a32 (fen : Nat) :
    fine_ff8080816fbc57c1016fcb1e1dc21a32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcb1e1dc21a32 4999, fine_ff8080816fbc57c1016fcb1e1dc21a32 5000, fine_ff8080816fbc57c1016fcb1e1dc21a32 20000, fine_ff8080816fbc57c1016fcb1e1dc21a32 20001) =
    (false, true, true, false) := by decide

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文
第十八条　从事物业服务、婚丧喜庆服务以及宾馆、酒店等的经营者违反本条例第十五条规定， 对违法燃放烟花爆竹的行为不劝阻或者劝阻无效不报告的，由公安机关处一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def fine_ff80808175265dd40176cc4955c84473 := inBand 100000 200000
theorem rule_ff80808175265dd40176cc4955c84473 (fen : Nat) :
    fine_ff80808175265dd40176cc4955c84473 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff80808175265dd40176cc4955c84473 99999, fine_ff80808175265dd40176cc4955c84473 100000, fine_ff80808175265dd40176cc4955c84473 200000, fine_ff80808175265dd40176cc4955c84473 200001) =
    (false, true, true, false) := by decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文
第三十五条　违反本条例第二十七条第一款、第二款规定，由风景名胜区管理机构责令改正；拒不改正的，给予警告或者二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_2c90e5b96214c5010164cf25506c6f65 := inBand 20000 100000
theorem rule_2c90e5b96214c5010164cf25506c6f65 (fen : Nat) :
    fine_2c90e5b96214c5010164cf25506c6f65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_2c90e5b96214c5010164cf25506c6f65 19999, fine_2c90e5b96214c5010164cf25506c6f65 20000, fine_2c90e5b96214c5010164cf25506c6f65 100000, fine_2c90e5b96214c5010164cf25506c6f65 100001) =
    (false, true, true, false) := by decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文
第十九条　违反本条例第八条规定，餐厨垃圾产生者和收运、处置单位未建立台账或者对台账弄虚作假的，由市、县（市、区）人民政府城市管理部门责令限期改正；逾期不改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a08a169b8f58f4 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a08a169b8f58f4 (fen : Nat) :
    fine_ff8081819ff541ea01a08a169b8f58f4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a169b8f58f4 99999, fine_ff8081819ff541ea01a08a169b8f58f4 100000, fine_ff8081819ff541ea01a08a169b8f58f4 500000, fine_ff8081819ff541ea01a08a169b8f58f4 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
