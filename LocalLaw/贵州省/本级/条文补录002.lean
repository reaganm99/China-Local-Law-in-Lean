import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十条　违反本条例第二十七条第二款规定的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b581e6e7ef0b_50 := inBand 20000 100000
theorem rule_b581e6e7ef0b_50 (fen : Nat) :
    check_b581e6e7ef0b_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b581e6e7ef0b_50 19999, check_b581e6e7ef0b_50 20000, check_b581e6e7ef0b_50 100000, check_b581e6e7ef0b_50 100001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十二条　违反本条例第三十二条规定的，由公安机关交通管理部门给予警告，处二百元以上二千元以下的罚款、暂扣机动车驾驶证等处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_b581e6e7ef0b_52 := inBand 20000 200000
theorem rule_b581e6e7ef0b_52 (fen : Nat) :
    check_b581e6e7ef0b_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b581e6e7ef0b_52 19999, check_b581e6e7ef0b_52 20000, check_b581e6e7ef0b_52 200000, check_b581e6e7ef0b_52 200001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十三条　违反本条例第三十四条第二款规定的，由公安机关交通管理部门给予警告，处二百元以上二千元以下的罚款、暂扣机动车驾驶证等处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_b581e6e7ef0b_53 := inBand 20000 200000
theorem rule_b581e6e7ef0b_53 (fen : Nat) :
    check_b581e6e7ef0b_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b581e6e7ef0b_53 19999, check_b581e6e7ef0b_53 20000, check_b581e6e7ef0b_53 200000, check_b581e6e7ef0b_53 200001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十四条　违反本条例第三十七条规定，未公示相关信息的，由城市管理行政执法部门责令改正，拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_b581e6e7ef0b_54 := inBand 500000 2000000
theorem rule_b581e6e7ef0b_54 (fen : Nat) :
    check_b581e6e7ef0b_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b581e6e7ef0b_54 499999, check_b581e6e7ef0b_54 500000, check_b581e6e7ef0b_54 2000000, check_b581e6e7ef0b_54 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十五条　违反本条例第三十八条第二款规定的，由城市管理行政执法部门责令改正，情节严重的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b581e6e7ef0b_55 := inBand 100000 1000000
theorem rule_b581e6e7ef0b_55 (fen : Nat) :
    check_b581e6e7ef0b_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b581e6e7ef0b_55 99999, check_b581e6e7ef0b_55 100000, check_b581e6e7ef0b_55 1000000, check_b581e6e7ef0b_55 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十六条　违反本条例第三十九条第一款规定，在噪声敏感建筑物集中区域进行夜间施工的，由城市管理行政执法部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b581e6e7ef0b_56 := inBand 1000000 5000000
theorem rule_b581e6e7ef0b_56 (fen : Nat) :
    check_b581e6e7ef0b_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b581e6e7ef0b_56 999999, check_b581e6e7ef0b_56 1000000, check_b581e6e7ef0b_56 5000000, check_b581e6e7ef0b_56 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第五十七条　违反本条例第四十条第二款规定，未合理布局生产设施、改进生产工艺、使用低噪声设备、采取有效防治措施，对周围环境造成影响的，由生态环境主管部门责令改正，处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_b581e6e7ef0b_57 := inBand 3000000 5000000
theorem rule_b581e6e7ef0b_57 (fen : Nat) :
    check_b581e6e7ef0b_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_b581e6e7ef0b_57 2999999, check_b581e6e7ef0b_57 3000000, check_b581e6e7ef0b_57 5000000, check_b581e6e7ef0b_57 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文
第五十五条　各级人民政府、生态环境主管部门或者其他负有固体废物污染防治监督管理职责的部门，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法作出许可或者办理批准文件的；
（二）发现违法行为或者接到对违法行为的举报后不予查处的；
（三）违法实施行政处罚的；
（四）不依法履行监督管理职责的其他行为。
任一情形 · 「各级人民政府、生态环境主管部门或者其他负有固体废物污染防治监督管理职责的部门，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_8be41f09ca4b_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8be41f09ca4b_55 (x1 x2 x3 x4 : Bool) :
    check_8be41f09ca4b_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8be41f09ca4b_55, and_assoc]
example : (check_8be41f09ca4b_55 false false false false, check_8be41f09ca4b_55 false false false true, check_8be41f09ca4b_55 true false false false) =
    (false, true, true) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文
第五十六条　违反本条例第二十九条第一款规定，未在指定的地点分类投放生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下的罚款。
违反本条例第二十九条第二款规定，在运输过程中随意倾倒、丢弃、堆放、抛撒、遗漏生活垃圾及滴漏渗滤液的，由县级以上人民政府环境卫生主管部门对个人责令改正，处一百元以上一千元以下的罚款；对单位责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_8be41f09ca4b_56 := inBand 5000000 50000000
theorem rule_8be41f09ca4b_56 (fen : Nat) :
    check_8be41f09ca4b_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8be41f09ca4b_56 4999999, check_8be41f09ca4b_56 5000000, check_8be41f09ca4b_56 50000000, check_8be41f09ca4b_56 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文
第五十七条　违反本条例第三十一条第一款规定，未按照国家和本省要求禁止、限制使用不可降解塑料袋等一次性塑料制品的，由商务、邮政等部门按照职责分工责令改正，对企业事业单位处一万元以上十万元以下的罚款，对其他生产经营者处五百元以上五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8be41f09ca4b_57 := inBand 1000000 10000000
theorem rule_8be41f09ca4b_57 (fen : Nat) :
    check_8be41f09ca4b_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8be41f09ca4b_57 999999, check_8be41f09ca4b_57 1000000, check_8be41f09ca4b_57 10000000, check_8be41f09ca4b_57 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文
第五十九条　违反本条例第三十四条第一款、第二款规定，未将厨余垃圾交由具备相应资质条件单位进行无害化处理，或者将厨余垃圾随意倾倒、堆放和排入雨水管道、污水排水管道、河道、公共厕所，或者混入其他生活垃圾收集设施的，由县级以上人民政府城市管理综合执法部门责令改正，没收违法所得，对单位并处十万元以上一百万元以下的罚款，对个人并处一百元以上五百元以下的罚款。
违反本条例第三十四条第三款规定，将厨余垃圾资源化产品作为食品销售或者用于食品生产的，由县级以上人民政府食品药品监督管理部门没收违法所得和违法经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，吊销许可证。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_8be41f09ca4b_59 := inBand 10000000 100000000
theorem rule_8be41f09ca4b_59 (fen : Nat) :
    check_8be41f09ca4b_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8be41f09ca4b_59 9999999, check_8be41f09ca4b_59 10000000, check_8be41f09ca4b_59 100000000, check_8be41f09ca4b_59 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文
第六十条　违反本条例第四十七条第一款规定，处置后的污泥不符合国家有关标准的，或者没有对产生的污泥以及处理处置后的污泥流向、用途、用量等进行跟踪、记录的，由县级以上人民政府城镇排水主管部门责令改正，给予警告；造成严重后果的，并处十万元以上二十万元以下的罚款；拒不改正的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_8be41f09ca4b_60 := inBand 10000000 20000000
theorem rule_8be41f09ca4b_60 (fen : Nat) :
    check_8be41f09ca4b_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8be41f09ca4b_60 9999999, check_8be41f09ca4b_60 10000000, check_8be41f09ca4b_60 20000000, check_8be41f09ca4b_60 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文
第三十四条　违反本条例第二十条第二项、第三项、第四项、第五项规定的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复原状;处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_d2f6205bd09d_34 := inBand 500000 5000000
theorem rule_d2f6205bd09d_34 (fen : Nat) :
    check_d2f6205bd09d_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d2f6205bd09d_34 499999, check_d2f6205bd09d_34 500000, check_d2f6205bd09d_34 5000000, check_d2f6205bd09d_34 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文
第三十五条　违反本条例第二十一条第一项、第二项、第三项规定的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复原状，可处以1000元以上1万元以下罚款。
违反本条例第二十一条第四项、第五项、第六项规定的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复原状，可处以5000元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_d2f6205bd09d_35 := inBand 100000 1000000
theorem rule_d2f6205bd09d_35 (fen : Nat) :
    check_d2f6205bd09d_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d2f6205bd09d_35 99999, check_d2f6205bd09d_35 100000, check_d2f6205bd09d_35 1000000, check_d2f6205bd09d_35 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文
第十二条　申报土地整治项目，应当符合下列条件：
（一）符合土地利用总体规划、土地整治专项规划和年度计划；
（二）符合生态建设、水土保持和环境保护的有关规定；
（三）规划新增耕地率应当符合土地整治有关规定；
（四）经项目涉及地的村民会议2/3以上成员或者2/3以上村民代表的同意。
全部条件 · 「申报土地整治项目，应当符合下列条件：」
-/
def check_02ae5f3ccc9d_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_02ae5f3ccc9d_12 (x1 x2 x3 x4 : Bool) :
    check_02ae5f3ccc9d_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_02ae5f3ccc9d_12, and_assoc]
example : (check_02ae5f3ccc9d_12 true true true true, check_02ae5f3ccc9d_12 true true true false, check_02ae5f3ccc9d_12 false true true true) =
    (true, false, false) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第三十一条　征收土地申请经依法批准后，县级以上人民政府应当在收到批准文件之日起十五个工作日内，在拟征收土地所在的乡镇和村、村民小组范围内发布征收土地公告，公告应当包括下列内容：
（一）征地批准机关、文号、时间、用途和征收范围；
（二）征地补偿安置方案；
（三）征收土地补偿费用以及被征地农民社会保障等费用的支付方式和期限；
（四）对征地行为不服的救济方式和申请期限；
（五）其他需要公告的内容。
征收土地公告时间不少于三十日，并采取拍照、录像、公证等方式留存记录。
工作日数余量 · 「十五个工作日内」
-/
def check_8fb18be3bb51_31 := remaining .workday 15
theorem rule_8fb18be3bb51_31 (used : Nat) :
    (∃ r : Int, check_8fb18be3bb51_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_8fb18be3bb51_31 .workday 14, check_8fb18be3bb51_31 .workday 15, check_8fb18be3bb51_31 .workday 16, check_8fb18be3bb51_31 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文
第三十一条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_351b49f9a7e9_31 := reached 20251201
theorem rule_351b49f9a7e9_31 (d : Nat) (h : check_351b49f9a7e9_31 d) (later : Nat) (le : d ≤ later) :
    check_351b49f9a7e9_31 later := reached_later h le
example : ¬ check_351b49f9a7e9_31 20251130 ∧ check_351b49f9a7e9_31 20251201 := by
  unfold check_351b49f9a7e9_31 reached
  decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文
第四十一条　报请批准的地方性法规，应当对其合法性进行审查，认为同宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规不抵触的，应当在列入常务委员会会议议程起四个月内予以批准。
报请批准的地方性法规有下列情形之一的，为抵触：
（一）超越立法权限；
（二）违反上位法规定；
（三）设定的行政处罚超出法律、行政法规规定给予行政处罚的行为、种类和幅度范围；
（四）其他违反法律、法规规定的。
任一情形 · 「报请批准的地方性法规有下列情形之一的，为抵触：」
-/
def check_3f94a88eb82f_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3f94a88eb82f_41 (x1 x2 x3 x4 : Bool) :
    check_3f94a88eb82f_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3f94a88eb82f_41, and_assoc]
example : (check_3f94a88eb82f_41 false false false false, check_3f94a88eb82f_41 false false false true, check_3f94a88eb82f_41 true false false false) =
    (false, true, true) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第八条　有下列情形之一的，应当由具有相应资质的机构进行地质环境影响评价，列入环境影响评价报告书：
（一）制定国土整治规划、城市（镇）规划、区域经济开发规划；
（二）开发矿产资源；
（三）在城镇规划区、工矿区集中开采地热、地下水资源；
（四）新建城镇、城镇新区和各类开发区选址；
（五）铁路、机场、公路、水库和干渠、发电站（场）等大型建设项目及配套设施。
任一情形 · 「有下列情形之一的，应当由具有相应资质的机构进行地质环境影响评价，列入环境影响评价报告书：」
-/
def check_fcf593e694bf_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fcf593e694bf_8 (x1 x2 x3 x4 x5 : Bool) :
    check_fcf593e694bf_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fcf593e694bf_8, and_assoc]
example : (check_fcf593e694bf_8 false false false false false, check_fcf593e694bf_8 false false false false true, check_fcf593e694bf_8 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十三条　古生物化石科研机构利用本省古生物化石进行科学研究的，除法律、法规另有规定外，应当在科研项目完成后30日内向省人民政府国土资源行政主管部门提交科研报告副本；与外国组织、个人合作，利用本省古生物化石进行科学研究的，应当签订项目合作协议，合作研究中采集的古生物化石归中方依法保存。
日数余量 · 「30日内」
-/
def check_fcf593e694bf_33 := remaining .day 30
theorem rule_fcf593e694bf_33 (used : Nat) :
    (∃ r : Int, check_fcf593e694bf_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fcf593e694bf_33 .day 29, check_fcf593e694bf_33 .day 30, check_fcf593e694bf_33 .day 31, check_fcf593e694bf_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十五条　单位或者个人在生产、建设等活动中发现疑似古生物化石的，应当保护现场，并及时报告当地县级人民政府国土资源行政主管部门。县级人民政府国土资源行政主管部门应当在接到报告之日起3日内，会同文化行政主管部门组织专家勘验，提出处理意见；对确属重要古生物化石的，应当采取保护措施，并将处理意见上报省人民政府国土资源行政主管部门和文化行政主管部门。
日数余量 · 「3日内」
-/
def check_fcf593e694bf_35 := remaining .day 3
theorem rule_fcf593e694bf_35 (used : Nat) :
    (∃ r : Int, check_fcf593e694bf_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_fcf593e694bf_35 .day 2, check_fcf593e694bf_35 .day 3, check_fcf593e694bf_35 .day 4, check_fcf593e694bf_35 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十六条　工商、海关等部门依法没收的古生物化石，应当造册登记，妥善保管，在结案后15日内无偿移交县级以上人民政府国土资源行政主管部门，县级以上人民政府国土资源行政主管部门应当移交给符合规定条件的国有收藏单位收藏。
日数余量 · 「15日内」
-/
def check_fcf593e694bf_36 := remaining .day 15
theorem rule_fcf593e694bf_36 (used : Nat) :
    (∃ r : Int, check_fcf593e694bf_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fcf593e694bf_36 .day 14, check_fcf593e694bf_36 .day 15, check_fcf593e694bf_36 .day 16, check_fcf593e694bf_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十七条　违反本条例第十一条规定，尚不构成犯罪的，由县级以上人民政府国土资源行政主管部门给予警告，责令限期改正；逾期不改正的，处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_fcf593e694bf_37 := inBand 100000 1000000
theorem rule_fcf593e694bf_37 (fen : Nat) :
    check_fcf593e694bf_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_fcf593e694bf_37 99999, check_fcf593e694bf_37 100000, check_fcf593e694bf_37 1000000, check_fcf593e694bf_37 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十八条　违反本条例规定，在地质灾害危险区内爆破、削坡、进行工程建设以及从事其他可能引发地质灾害活动的，由县级以上地方人民政府国土资源主管部门责令停止违法行为，对单位处以5万元以上20万元以下的罚款，对个人处以1万元以上5万元以下的罚款。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def check_fcf593e694bf_38 := inBand 5000000 20000000
theorem rule_fcf593e694bf_38 (fen : Nat) :
    check_fcf593e694bf_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_fcf593e694bf_38 4999999, check_fcf593e694bf_38 5000000, check_fcf593e694bf_38 20000000, check_fcf593e694bf_38 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十九条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由县级以上人民政府国土资源行政主管部门责令建设单位限期改正；逾期不改正的，责令停止生产、施工或者使用，并处以10万元以上50万元以下罚款：
（一）开发矿产资源或者在地质灾害易发区内进行工程建设，未在可行性研究阶段由具有地质灾害危险性评估资质的单位进行地质灾害危险性评估的；
（二）对经评估不适用于开发建设，未另行选址的；
（三）配套建设的地质灾害治理工程未验收或者验收不合格，主体工程即投入使用的。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_fcf593e694bf_39 := inBand 10000000 50000000
theorem rule_fcf593e694bf_39 (fen : Nat) :
    check_fcf593e694bf_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_fcf593e694bf_39 9999999, check_fcf593e694bf_39 10000000, check_fcf593e694bf_39 50000000, check_fcf593e694bf_39 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第四十条　违反本条例规定，有下列行为之一的，由县级以上人民政府国土资源行政主管部门按照下列规定予以处罚：
（一）违反本条例第十九条规定，不履行矿山地质环境治理和恢复义务，尚不构成犯罪的，责令限期改正；逾期不改正或者治理不符合要求的，启用该采矿权人缴存的保证金组织治理，可并处以3000元以上5万元以下罚款；情节严重的，依法吊销采矿许可证；
（二）违反本条例第二十一条、第三十条第四款、第三十一条第二款、第三十四条第一款规定，未报送备案的，责令限期改正；逾期不改正的，处以1000元以上5000元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府国土资源行政主管部门按照下列规定予以处罚：」
-/
def check_fcf593e694bf_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fcf593e694bf_40 (x1 x2 : Bool) :
    check_fcf593e694bf_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fcf593e694bf_40]
example : (check_fcf593e694bf_40 false false, check_fcf593e694bf_40 false true, check_fcf593e694bf_40 true false) =
    (false, true, true) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第四十一条　违反本条例地质遗迹保护规定，尚不构成犯罪的，由县级以上人民政府国土资源行政主管部门按照下列规定处罚：
（一）违反本条例第二十七条第一款规定的，责令停止违法行为；造成地质遗迹损坏的，处以5000元以上5万元以下罚款；
（二）违反本条例第二十九条、第三十条规定，擅自采掘古生物化石，或者不按照专家评审通过的方案进行采掘的，责令停止采掘，限期改正，没收采掘的古生物化石，并处以20万元以上50万元以下的罚款。未按照专家评审通过的方案进行采掘，情节严重的，撤销采掘决定；
（三）违反本条例第三十三条规定，不提交科研副本的，责令限期改正；逾期不改正的，处以1000元以上1万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_fcf593e694bf_41 := inBand 500000 5000000
theorem rule_fcf593e694bf_41 (fen : Nat) :
    check_fcf593e694bf_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_fcf593e694bf_41 499999, check_fcf593e694bf_41 500000, check_fcf593e694bf_41 5000000, check_fcf593e694bf_41 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第四十二条　违反本条例第三十二条规定，擅自买卖重要古生物化石的，由工商行政主管部门责令限期改正，没收违法所得，并处以5万元以上20万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_fcf593e694bf_42 := inBand 5000000 20000000
theorem rule_fcf593e694bf_42 (fen : Nat) :
    check_fcf593e694bf_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_fcf593e694bf_42 4999999, check_fcf593e694bf_42 5000000, check_fcf593e694bf_42 20000000, check_fcf593e694bf_42 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第十八条　城乡规划组织编制机关应当依法将城乡规划草案通过报刊、互联网等媒体或者在特定的公共场所予以公示，征求专家和公众的意见。公示时间不得少于三十日。
城乡规划组织编制机关应当在报送人大常委会或者乡镇人民代表大会审议、政府审批的材料中附具意见采纳情况及理由。
经批准的城乡规划应当在三十日内向社会公布。但法律、行政法规规定不得公开的内容除外。
日数余量 · 「三十日内」
-/
def check_92bb440979f4_18 := remaining .day 30
theorem rule_92bb440979f4_18 (used : Nat) :
    (∃ r : Int, check_92bb440979f4_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_92bb440979f4_18 .day 29, check_92bb440979f4_18 .day 30, check_92bb440979f4_18 .day 31, check_92bb440979f4_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第五十二条　违反本条例第四十一条规定，擅自改变规划许可房屋用途的，由县级以上人民政府城乡规划主管部门责令限期改正；逾期不改正的，自逾期之日起按照每日每平方米处以五元以上二十元以下罚款。
罚款区间 · 「五元以上二十元以下罚款」
-/
def check_92bb440979f4_52 := inBand 500 2000
theorem rule_92bb440979f4_52 (fen : Nat) :
    check_92bb440979f4_52 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 1500 :=
  offset_iff 500 2000 fen (by decide)
example : (check_92bb440979f4_52 499, check_92bb440979f4_52 500, check_92bb440979f4_52 2000, check_92bb440979f4_52 2001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第二十三条　客运管理机构应当按照招标条件对申请人进行审查，符合条件的，准予参加城市公共交通经营许可投标；不符合条件的，应当向申请人书面说明不得参加投标的理由。
客运管理机构应当按照《中华人民共和国招标投标法》及有关规定确定中标人，并自中标通知书发出之日起15日内与中标人签订城市公共交通经营许可协议。自经营许可协议签订之日起10日内，客运管理机构应当向中标人颁发城市公共交通经营许可证。
对城市公共交通经营者投入运营的车辆，客运管理机构经审核符合许可要求的，应当配发道路运输证。
日数余量 · 「自中标通知书发出之日起15日内」
-/
def check_92abd2f60118_23 := remaining .day 15
theorem rule_92abd2f60118_23 (used : Nat) :
    (∃ r : Int, check_92abd2f60118_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_92abd2f60118_23 .day 14, check_92abd2f60118_23 .day 15, check_92abd2f60118_23 .day 16, check_92abd2f60118_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第三十九条　城市公共交通经营者及从业人员应当遵守行业标准、恪守职业道德、文明礼貌服务，不得有下列行为：
（一）辱骂、殴打、敲诈勒索乘客；
（二）以欺行霸市、强拉强运等方式扰乱城市公共交通秩序；
（三）故意利用城市公共交通车辆堵塞交通；
（四）聚众滋事影响社会公共秩序。
禁止行为 · 「城市公共交通经营者及从业人员应当遵守行业标准、恪守职业道德、文明礼貌服务，不得有下列行为：」
-/
def check_92abd2f60118_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92abd2f60118_39 (x1 x2 x3 x4 : Bool) :
    check_92abd2f60118_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92abd2f60118_39, and_assoc]
example : (check_92abd2f60118_39 false false false false, check_92abd2f60118_39 false false false true, check_92abd2f60118_39 true false false false) =
    (false, true, true) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第四十三条　有下列情形之一，乘客可以拒绝支付车费：
（一）未按照规定标准收费的；
（二）未向乘客提供发票的；
（三）使用乘车卡乘坐公共汽车时，验卡设施发生故障的；
（四）出租汽车未按照规定使用计价器的；
（五）出租汽车运营途中终止服务的。
任一情形 · 「有下列情形之一，乘客可以拒绝支付车费：」
-/
def check_92abd2f60118_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_92abd2f60118_43 (x1 x2 x3 x4 x5 : Bool) :
    check_92abd2f60118_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_92abd2f60118_43, and_assoc]
example : (check_92abd2f60118_43 false false false false false, check_92abd2f60118_43 false false false false true, check_92abd2f60118_43 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十条　违反本条例第十一条第一款规定的，责令限期改正，对单位处以1000元以上5000元以下罚款，对个人处以500元以上1000元以下罚款。
违反本条例第十一条第三款、第四款规定的，责令限期改正，对单位处以500元以上3000元以下罚款，对个人处以50元以上300元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_92abd2f60118_50 := inBand 100000 500000
theorem rule_92abd2f60118_50 (fen : Nat) :
    check_92abd2f60118_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_92abd2f60118_50 99999, check_92abd2f60118_50 100000, check_92abd2f60118_50 500000, check_92abd2f60118_50 500001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十三条　有下列情形之一的，责令限期改正，处以1000元以上5000元以下罚款：
（一）违反本条例第二十九条第一款和第三款规定，城市公共交通经营者未按照国家或者省有关规定维护、检测车辆，或者投入未办结更新手续的车辆运营的；
（二）违反本条例第三十三条第一款规定，出租汽车客运经营者未与驾驶人签订承包合同或者驾驶人转包的；
（三）违反本条例第三十七条规定，出租汽车客运驾驶人异地载客的。
任一情形 · 「有下列情形之一的，责令限期改正，处以1000元以上5000元以下罚款：」
-/
def check_92abd2f60118_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_92abd2f60118_53 (x1 x2 x3 : Bool) :
    check_92abd2f60118_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_92abd2f60118_53, and_assoc]
example : (check_92abd2f60118_53 false false false, check_92abd2f60118_53 false false true, check_92abd2f60118_53 true false false) =
    (false, true, true) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十四条　违反本条例第三十一条第二款规定，城市公共交通经营者使用无从业资格证或者未按照规定办理注册手续的驾驶人驾驶城市公共交通车辆运营的，责令限期改正，处以1000元以上3000元以下罚款；发生死亡1人以上交通事故并负同等以上责任的，对公共汽车客运经营者处以2万元以上5万元以下罚款，对出租汽车客运经营者吊销该车的道路运输证。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_92abd2f60118_54 := inBand 100000 300000
theorem rule_92abd2f60118_54 (fen : Nat) :
    check_92abd2f60118_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_92abd2f60118_54 99999, check_92abd2f60118_54 100000, check_92abd2f60118_54 300000, check_92abd2f60118_54 300001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十五条　违反本条例第三十四条规定，违法转让客运经营权的，转让无效，处以5000元以上2万元以下罚款；情节严重的，可以吊销其经营许可。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_92abd2f60118_55 := inBand 500000 2000000
theorem rule_92abd2f60118_55 (fen : Nat) :
    check_92abd2f60118_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_92abd2f60118_55 499999, check_92abd2f60118_55 500000, check_92abd2f60118_55 2000000, check_92abd2f60118_55 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十六条　违反本条例第三十八条第一项至第五项规定的，对单位处以500元以上2000元以下罚款，对个人处以200元以上500元以下罚款；情节严重的，对单位处以3000元以上5000元以下罚款，对个人处以1000元以上2000元以下罚款。
违反本条例第三十八条第六项规定的，对单位处以2000元以上5000元以下罚款，对个人处以1000元以上2000元以下罚款；情节严重的，对单位处以1万元以上2万元以下罚款，对个人处以5000元以上1万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_92abd2f60118_56 := inBand 50000 200000
theorem rule_92abd2f60118_56 (fen : Nat) :
    check_92abd2f60118_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_92abd2f60118_56 49999, check_92abd2f60118_56 50000, check_92abd2f60118_56 200000, check_92abd2f60118_56 200001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十七条　违反本条例第三十九条规定的，处以1000元以上5000元以下罚款；情节严重的，吊销驾驶人从业资格证，对其所属的公共汽车客运经营者处以2万元以上5万元以下罚款，对其所属的出租汽车客运经营者吊销该车的道路运输证。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_92abd2f60118_57 := inBand 100000 500000
theorem rule_92abd2f60118_57 (fen : Nat) :
    check_92abd2f60118_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_92abd2f60118_57 99999, check_92abd2f60118_57 100000, check_92abd2f60118_57 500000, check_92abd2f60118_57 500001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十八条　违反本条例第四十条第一项、第三项、第四项、第五项和第四十一条第一项、第三项至第九项规定的，责令限期改正，处以200元以上500元以下罚款，情节严重的，暂扣从业资格证5至10日。
违反本条例四十条第六项和第四十一条第十项规定的，责令改正，处以50元以上200元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_92abd2f60118_58 := inBand 20000 50000
theorem rule_92abd2f60118_58 (fen : Nat) :
    check_92abd2f60118_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_92abd2f60118_58 19999, check_92abd2f60118_58 20000, check_92abd2f60118_58 50000, check_92abd2f60118_58 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第五十九条　城市公共交通车辆发生交通事故致他人伤亡后逃逸的，除按照道路交通安全法律、法规处罚外，吊销驾驶人的从业资格证，对其所属的公共汽车客运经营者处以2万元以上5万元以下罚款，对其所属的出租汽车客运经营者吊销该车的道路运输证。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_92abd2f60118_59 := inBand 2000000 5000000
theorem rule_92abd2f60118_59 (fen : Nat) :
    check_92abd2f60118_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_92abd2f60118_59 1999999, check_92abd2f60118_59 2000000, check_92abd2f60118_59 5000000, check_92abd2f60118_59 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第六十条　违反本条例规定，未取得城市公共交通经营许可从事城市公共交通经营活动的，可以暂扣车辆，没收违法所得，处以1万元以上5万元以下罚款；情节严重的，没收专门用于从事无照经营的车辆。
违反本条例规定，未取得公共交通经营许可在车辆上使用顶灯、计价器、服务标志等的，没收其使用的顶灯、计价器、服务标志等。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_92abd2f60118_60 := inBand 1000000 5000000
theorem rule_92abd2f60118_60 (fen : Nat) :
    check_92abd2f60118_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_92abd2f60118_60 999999, check_92abd2f60118_60 1000000, check_92abd2f60118_60 5000000, check_92abd2f60118_60 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第十六条　居民选举委员会应当对选民名单进行审核确认，并在选举日的二十日前公布，采取每户派代表选举方式的应当同时公布户的代表名单；采取居民代表选举方式的，经居民选举委员会审核后，应当同时公布新一届居民代表名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
选民名单、户的代表或者居民代表名单出现变动的，居民选举委员会应当及时公布。
日数余量 · 「自名单公布之日起五日内」
-/
def check_4b702b7d787b_16 := remaining .day 5
theorem rule_4b702b7d787b_16 (used : Nat) :
    (∃ r : Int, check_4b702b7d787b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4b702b7d787b_16 .day 4, check_4b702b7d787b_16 .day 5, check_4b702b7d787b_16 .day 6, check_4b702b7d787b_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第十九条　居民选举委员会确认提名有效并在县（市、区）和街道换届选举领导和工作机制指导下进行资格审查后，应当在选举日五日前公布正式候选人名单。
本人不愿意被列为候选人的，应当自名单公布之日起两日内向居民选举委员会书面说明。候选人名额不足时，按照原候选人提名结果依次递补，并经过资格审查后确认。候选人名单变化情况应当及时公布。
候选人一经确定，非经法定程序，任何组织或者个人不得擅自调整或者变更。
日数余量 · 「自名单公布之日起两日内」
-/
def check_4b702b7d787b_19 := remaining .day 2
theorem rule_4b702b7d787b_19 (used : Nat) :
    (∃ r : Int, check_4b702b7d787b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_4b702b7d787b_19 .day 1, check_4b702b7d787b_19 .day 2, check_4b702b7d787b_19 .day 3, check_4b702b7d787b_19 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第二十二条　采取全体有选举权的居民或者每户派代表选举方式的，选举期间外出不能参加投票的选民或者户的代表，可以书面委托本社区其他选民或者户的代表代为投票。每一选民或者户的代表接受的委托不得超过三人，候选人不得接受委托投票。受托人不得再委托他人。受托人应当对委托内容保密。
委托人或受托人应当自登记参加选举的居民名单公布之日起的七日内，到居民选举委员会办理委托登记。居民选举委员会应当五日内核实确认、公布委托人和受托人名单，并发放委托投票证。受托人在选举日凭委托投票证和委托人的参选证，领取选票并参加投票。
采取居民代表选举方式的，不实行委托投票。
日数余量 · 「七日内」
-/
def check_4b702b7d787b_22 := remaining .day 7
theorem rule_4b702b7d787b_22 (used : Nat) :
    (∃ r : Int, check_4b702b7d787b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4b702b7d787b_22 .day 6, check_4b702b7d787b_22 .day 7, check_4b702b7d787b_22 .day 8, check_4b702b7d787b_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第二十八条　当选人数不足应选名额的，不足的名额另行选举。另行选举的，第一次投票未当选的人员得票多的为候选人，候选人人数按照差额选举要求确定，候选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。经另行选举，当选人数已达五人及以上的，不足名额可暂缺。
另行选举不重新进行登记。另行选举可以在选举日当日举行，也可以在选举日后二十日内进行，具体时间由居民选举委员会确定。
日数余量 · 「二十日内」
-/
def check_4b702b7d787b_28 := remaining .day 20
theorem rule_4b702b7d787b_28 (used : Nat) :
    (∃ r : Int, check_4b702b7d787b_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4b702b7d787b_28 .day 19, check_4b702b7d787b_28 .day 20, check_4b702b7d787b_28 .day 21, check_4b702b7d787b_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第三十一条　居民委员会应当自新一届居民委员会产生之日起十日内完成工作移交，将印章、办公场所、办公用具、财务账目、固定资产、工作档案以及队伍建设、重要事项、重大项目、债权债务、风险问题等移交给新一届居民委员会。
工作移交由居民选举委员会主持，由街道办事处监督。
日数余量 · 「自新一届居民委员会产生之日起十日内」
-/
def check_4b702b7d787b_31 := remaining .day 10
theorem rule_4b702b7d787b_31 (used : Nat) :
    (∃ r : Int, check_4b702b7d787b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4b702b7d787b_31 .day 9, check_4b702b7d787b_31 .day 10, check_4b702b7d787b_31 .day 11, check_4b702b7d787b_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第三十二条　居务监督委员会应当在新一届居民委员会产生之日起三十日内，由居民会议或者居民代表会议在居民或者社区工作者中推选产生。居民委员会成员及其近亲属不得担任居务监督委员会成员。
居务监督委员会一般由三至五人组成，设主任一名，任期与居民委员会的任期相同。
日数余量 · 「三十日内」
-/
def check_4b702b7d787b_32 := remaining .day 30
theorem rule_4b702b7d787b_32 (used : Nat) :
    (∃ r : Int, check_4b702b7d787b_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4b702b7d787b_32 .day 29, check_4b702b7d787b_32 .day 30, check_4b702b7d787b_32 .day 31, check_4b702b7d787b_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第四十二条　本办法自2026年7月1日起施行。
施行日 · 「本办法自2026年7月1日起施行。」
-/
def check_4b702b7d787b_42 := reached 20260701
theorem rule_4b702b7d787b_42 (d : Nat) (h : check_4b702b7d787b_42 d) (later : Nat) (le : d ≤ later) :
    check_4b702b7d787b_42 later := reached_later h le
example : ¬ check_4b702b7d787b_42 20260630 ∧ check_4b702b7d787b_42 20260701 := by
  unfold check_4b702b7d787b_42 reached
  decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十条　城市主要道路两侧和景观区域内的建筑物、构筑物外部的装修、改建，应当符合国家和省的城市容貌标准。
城市主要道路两侧和景观区域内的建筑物、构筑物的顶部不得搭建房屋、堆放杂物，建筑物、构筑物临街的阳台和窗外不得堆放、吊挂有碍市容的物品。违反规定的，责令停止违法行为，限期清理或者拆除，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_6e072db017af_10 := inBand 10000 100000
theorem rule_6e072db017af_10 (fen : Nat) :
    check_6e072db017af_10 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6e072db017af_10 9999, check_6e072db017af_10 10000, check_6e072db017af_10 100000, check_6e072db017af_10 100001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十二条　在城市道路、广场以及其他公共场所设置的交通、通信、邮政、电力、消防、供水、燃气等各类设施应当符合国家和省的城市容貌标准，并保持整洁、完好。出现污损的，所有权人或者管理单位应当及时清洗、维修或者更换；不履行的，责令限期履行；逾期不履行的，可以处二百元以上二千元以下的罚款。
在城市道路、广场以及其他公共场所设置的架空管线应当符合省的城市容貌标准。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_6e072db017af_12 := inBand 20000 200000
theorem rule_6e072db017af_12 (fen : Nat) :
    check_6e072db017af_12 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_6e072db017af_12 19999, check_6e072db017af_12 20000, check_6e072db017af_12 200000, check_6e072db017af_12 200001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十三条　城市主要道路两侧和景观区域内的建筑物、构筑物和其他设施需设置景观灯光设施的，所有者、使用者或者管理者应当按照规定设置，并保持整洁、完好。
景观灯光设施的所有者、使用者或者管理者设置景观灯光设施不得以强光直射居民住宅；不得影响交通或者消防通道畅通。违反规定的，责令停止违法行为，限期清理或者拆除，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_6e072db017af_13 := inBand 20000 200000
theorem rule_6e072db017af_13 (fen : Nat) :
    check_6e072db017af_13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_6e072db017af_13 19999, check_6e072db017af_13 20000, check_6e072db017af_13 200000, check_6e072db017af_13 200001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十四条　户外广告以及非广告的霓虹灯、标牌、电子显示牌、实物照景、宣传栏等户外设施，应当按照统一规划设置，并符合国家和省的城市容貌标准。违反规定的，责令停止违法行为，限期清理或者拆除，处五百元以上五千元以下的罚款。
户外广告以及非广告的霓虹灯、标牌、电子显示牌、实物照景、宣传栏等户外设施存在安全隐患的，设置单位和个人应当及时进行整修或者拆除。不履行的，限期清理或者拆除，处五百元以上五千元以下的罚款。
户外设施的设置单位和个人，应当负责设施的日常维护，图案、文字、灯光显示不全或者污损的，应当及时修复。不履行的，责令限期履行，可以处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_6e072db017af_14 := inBand 5000 50000
theorem rule_6e072db017af_14 (fen : Nat) :
    check_6e072db017af_14 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6e072db017af_14 4999, check_6e072db017af_14 5000, check_6e072db017af_14 50000, check_6e072db017af_14 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十五条　单位和个人不得在建筑物、构筑物、树木和其他设施上悬挂、张贴、刻划、喷涂经营性招贴物和有碍市容的字、画。违反规定的，责令限期清除，可以处一百元以上一千元以下的罚款。
城市人民政府应当选择适当场所设置公共信息栏，供市民发布个人信息，并负责管理和保洁。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_6e072db017af_15 := inBand 10000 100000
theorem rule_6e072db017af_15 (fen : Nat) :
    check_6e072db017af_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6e072db017af_15 9999, check_6e072db017af_15 10000, check_6e072db017af_15 100000, check_6e072db017af_15 100001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十七条　城市公共绿地和树木应当保持整洁、美观、安全，管理养护单位应当及时清除垃圾杂物。不履行的，责令限期履行，可以处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_6e072db017af_17 := inBand 10000 100000
theorem rule_6e072db017af_17 (fen : Nat) :
    check_6e072db017af_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_6e072db017af_17 9999, check_6e072db017af_17 10000, check_6e072db017af_17 100000, check_6e072db017af_17 100001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十八条　临街营业性餐饮业、加工作坊和夜市摊位经营者不得使用燃煤炉具，不得污损临街墙面和城市道路以及其他公共设施，不得堵塞排污管、沟。违反规定的，责令限期改正，可以处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_6e072db017af_18 := inBand 5000 50000
theorem rule_6e072db017af_18 (fen : Nat) :
    check_6e072db017af_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6e072db017af_18 4999, check_6e072db017af_18 5000, check_6e072db017af_18 50000, check_6e072db017af_18 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第十九条　单位和个人不得擅自在城市道路两侧和公共场地堆放物料、搭建建筑物、构筑物或者其他设施。违反规定的，责令停止违法行为，限期清理或者拆除，处五百元以上五千元以下的罚款。
因建设等特殊需要，经依法批准，搭建临时建筑物、构筑物或者其他设施的，应当保持周围环境卫生整洁，违反规定的，责令限期改正，可以处二百元以上二千元以下的罚款；经依法批准搭建的临时建筑物、构筑物或者其他设施，期满后应当恢复原貌，违反规定的，责令限期改正，可以处临时建设工程造价一倍以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_6e072db017af_19 := inBand 50000 500000
theorem rule_6e072db017af_19 (fen : Nat) :
    check_6e072db017af_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6e072db017af_19 49999, check_6e072db017af_19 50000, check_6e072db017af_19 500000, check_6e072db017af_19 500001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第二十条　单位和个人不得擅自在人行天桥、地下通道或者占用城市道路以及其他公共场地设摊经营、兜售物品。违反规定的，责令限期改正，可以处二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_6e072db017af_20 := inBand 2000 20000
theorem rule_6e072db017af_20 (fen : Nat) :
    check_6e072db017af_20 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_6e072db017af_20 1999, check_6e072db017af_20 2000, check_6e072db017af_20 20000, check_6e072db017af_20 20001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第二十一条　城市道路两侧和景观区域内的建筑物、构筑物内的经营者，不得超越建筑物、构筑物门窗和外墙占道经营；不得占用城市道路和公共场地从事加工承揽或者冲洗、维修车辆。违反规定的，责令限期改正，可以处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_6e072db017af_21 := inBand 5000 50000
theorem rule_6e072db017af_21 (fen : Nat) :
    check_6e072db017af_21 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6e072db017af_21 4999, check_6e072db017af_21 5000, check_6e072db017af_21 50000, check_6e072db017af_21 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第二十六条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、烟头、纸屑等各类废弃物；
（二）在建筑物、构筑物或者车辆内向城市街道抛掷废弃物；
（三）向城市道路、河道、公共场地倾倒垃圾、粪便、污水等废弃物。
违反前款第一、二项规定的，责令立即清除，可以处十元以上一百元以下的罚款。违反第三项规定的，责令限期清除，逾期不清除的，由市容和环境卫生行政部门代为委托有关单位或者个人进行清除，清除费用由责任者承担，对个人处五十元以上五百元以下的罚款，对单位处五百元以上五千元以下的罚款。
罚款区间 · 「十元以上一百元以下的罚款」
-/
def check_6e072db017af_26 := inBand 1000 10000
theorem rule_6e072db017af_26 (fen : Nat) :
    check_6e072db017af_26 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (check_6e072db017af_26 999, check_6e072db017af_26 1000, check_6e072db017af_26 10000, check_6e072db017af_26 10001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第二十七条　禁止在城市公共场地放养犬类和其他畜禽。违反规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_6e072db017af_27 := inBand 5000 50000
theorem rule_6e072db017af_27 (fen : Nat) :
    check_6e072db017af_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6e072db017af_27 4999, check_6e072db017af_27 5000, check_6e072db017af_27 50000, check_6e072db017af_27 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第二十九条　禁止在城市道路搅拌砂浆或者将泥沙排入下水道。违反规定的，责令限期改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_6e072db017af_29 := inBand 50000 500000
theorem rule_6e072db017af_29 (fen : Nat) :
    check_6e072db017af_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6e072db017af_29 49999, check_6e072db017af_29 50000, check_6e072db017af_29 500000, check_6e072db017af_29 500001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第三十条　车辆清洗站（点）应当按照国家和省规定的标准设置，并保持周围环境整洁。
车辆清洗站（点）应当设置泥沙过滤设施，禁止将泥沙排入城市排污系统。违反规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_6e072db017af_30 := inBand 50000 500000
theorem rule_6e072db017af_30 (fen : Nat) :
    check_6e072db017af_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6e072db017af_30 49999, check_6e072db017af_30 50000, check_6e072db017af_30 500000, check_6e072db017af_30 500001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第三十一条　公厕产权人或者管理者应当负责公厕保洁工作，做到及时清掏、定期消毒。不履行的，予以警告，并可处一百元以上五百元以下的罚款。
贮（化）粪池应当及时疏通、清掏。粪便外溢时，城市市容和环境卫生行政部门应当及时组织有关单位清除、疏通。所需费用由责任者承担。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_6e072db017af_31 := inBand 10000 50000
theorem rule_6e072db017af_31 (fen : Nat) :
    check_6e072db017af_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6e072db017af_31 9999, check_6e072db017af_31 10000, check_6e072db017af_31 50000, check_6e072db017af_31 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第三十二条　单位和个人应当按照城市市容和环境卫生行政部门规定的时间、地点、方式，倾倒和清运生活垃圾。违反规定的，责令改正，拒不改正的，对个人处一百元以上一千元以下的罚款，对单位处五万元以上五十万元以下的罚款。
建筑垃圾、废旧家具、家电等废弃物，应当投放在指定的收集场所。违反规定的，对个人责令改正，处一百元以上一千元以下的罚款；对单位责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_6e072db017af_32 := inBand 5000000 50000000
theorem rule_6e072db017af_32 (fen : Nat) :
    check_6e072db017af_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6e072db017af_32 4999999, check_6e072db017af_32 5000000, check_6e072db017af_32 50000000, check_6e072db017af_32 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第三十四条　环境卫生作业单位和个人从事垃圾清扫、收集、运输服务，应当对生活垃圾做到日产日清，集中收运，将垃圾运往指定场所。违反规定的，责令改正，可以处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_6e072db017af_34 := inBand 20000 200000
theorem rule_6e072db017af_34 (fen : Nat) :
    check_6e072db017af_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_6e072db017af_34 19999, check_6e072db017af_34 20000, check_6e072db017af_34 200000, check_6e072db017af_34 200001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第三十五条　城市生活垃圾处理实行收费制度。单位和个人应当按照规定缴纳城市生活垃圾处理费；逾期不缴纳的，按照每日千分之一加收滞纳金，可以处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_6e072db017af_35 := inBand 5000 50000
theorem rule_6e072db017af_35 (fen : Nat) :
    check_6e072db017af_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6e072db017af_35 4999, check_6e072db017af_35 5000, check_6e072db017af_35 50000, check_6e072db017af_35 50001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第四十条　城市垃圾处理设施的建设和管理应当符合建设标准。不符合标准的，责令限期整改，可以处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_6e072db017af_40 := inBand 300000 3000000
theorem rule_6e072db017af_40 (fen : Nat) :
    check_6e072db017af_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_6e072db017af_40 299999, check_6e072db017af_40 300000, check_6e072db017af_40 3000000, check_6e072db017af_40 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第四十一条　环境卫生设施产权和管理单位应当做好城市环境卫生设施的维修、保养工作，保持其整洁、完好。违反规定的，责令限期整改；逾期不整改的，可以处二百元以上二千元以下的罚款，对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_6e072db017af_41 := inBand 20000 200000
theorem rule_6e072db017af_41 (fen : Nat) :
    check_6e072db017af_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_6e072db017af_41 19999, check_6e072db017af_41 20000, check_6e072db017af_41 200000, check_6e072db017af_41 200001) =
    (false, true, true, false) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第四十二条　禁止毁损城市环境卫生设施。未经依法批准，单位和个人不得将城市环境卫生设施擅自停用、占用、拆除、移动或者改变用途。单位擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，责令改正，没收违法所得，处十万元以上一百万元以下的罚款。单位和个人有违反规定的其他情形，责令其恢复原状；不能恢复原状的，应当补建或者按照市场评估价格赔偿，可以处市场评估价格三倍以上五倍以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_6e072db017af_42 := inBand 10000000 100000000
theorem rule_6e072db017af_42 (fen : Nat) :
    check_6e072db017af_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6e072db017af_42 9999999, check_6e072db017af_42 10000000, check_6e072db017af_42 100000000, check_6e072db017af_42 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第十一条　房地产开发企业申请核发《暂定资质证书》、核定资质等级的，应当向市、州人民政府房地产主管部门提出申请，市、州人民政府房地产主管部门应当自受理资质申请之日起20日内审查完毕，并将资质申请资料及审查意见报省人民政府住房和城乡建设行政主管部门审批。
日数余量 · 「自受理资质申请之日起20日内」
-/
def check_ccc6e08697fc_11 := remaining .day 20
theorem rule_ccc6e08697fc_11 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ccc6e08697fc_11 .day 19, check_ccc6e08697fc_11 .day 20, check_ccc6e08697fc_11 .day 21, check_ccc6e08697fc_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第十二条　省人民政府住房和城乡建设行政主管部门应当自收到市、州人民政府房地产主管部门报送的房地产开发企业资质申请资料及审查意见之日起20日内，对符合条件的企业核发资质证书；不符合条件的，不予核发，并书面告知理由。
日数余量 · 「自收到市、州人民政府房地产主管部门报送的房地产开发企业资质申请资料及审查意见之日起20日内」
-/
def check_ccc6e08697fc_12 := remaining .day 20
theorem rule_ccc6e08697fc_12 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ccc6e08697fc_12 .day 19, check_ccc6e08697fc_12 .day 20, check_ccc6e08697fc_12 .day 21, check_ccc6e08697fc_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第十四条　房地产开发企业分立、合并的，应当在办理工商变更登记后30日内，到省人民政府住房和城乡建设行政主管部门申请办理资质证书注销手续，重新申请核定资质等级。
日数余量 · 「30日内」
-/
def check_ccc6e08697fc_14 := remaining .day 30
theorem rule_ccc6e08697fc_14 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ccc6e08697fc_14 .day 29, check_ccc6e08697fc_14 .day 30, check_ccc6e08697fc_14 .day 31, check_ccc6e08697fc_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第十五条　房地产开发企业变更企业名称、法定代表人、住所、企业类型、注册资本的，应当在办理工商变更登记后30日内，持相关资料，到省住房和城乡建设行政主管部门办理相应资质变更手续。省人民政府住房和城乡建设行政主管部门应当自受理之日起5日内办理完毕。
日数余量 · 「30日内」
-/
def check_ccc6e08697fc_15 := remaining .day 30
theorem rule_ccc6e08697fc_15 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ccc6e08697fc_15 .day 29, check_ccc6e08697fc_15 .day 30, check_ccc6e08697fc_15 .day 31, check_ccc6e08697fc_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第二十四条　房地产主管部门应当自受理商品房预售申请之日起10日内作出审查决定。符合预售条件的，核发商品房预售许可证；不符合预售条件的，不予核发，并书面告知理由。
日数余量 · 「自受理商品房预售申请之日起10日内」
-/
def check_ccc6e08697fc_24 := remaining .day 10
theorem rule_ccc6e08697fc_24 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ccc6e08697fc_24 .day 9, check_ccc6e08697fc_24 .day 10, check_ccc6e08697fc_24 .day 11, check_ccc6e08697fc_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第二十八条　房地产开发企业应当自取得商品房预售许可证之日起10日内将批准预售的房屋同时公开销售，如实公布销售情况，不得分期分批销售或者变相分期分批销售。
日数余量 · 「自取得商品房预售许可证之日起10日内」
-/
def check_ccc6e08697fc_28 := remaining .day 10
theorem rule_ccc6e08697fc_28 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ccc6e08697fc_28 .day 9, check_ccc6e08697fc_28 .day 10, check_ccc6e08697fc_28 .day 11, check_ccc6e08697fc_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第二十九条　房地产开发企业和房地产经纪机构应当自商品房销售合同签订之日起3日内将销售合同报送房地产开发项目所在地房地产主管部门备案登记。
房地产主管部门应当推行电子政务，实行销售合同网上即时备案。
日数余量 · 「自商品房销售合同签订之日起3日内」
-/
def check_ccc6e08697fc_29 := remaining .day 3
theorem rule_ccc6e08697fc_29 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ccc6e08697fc_29 .day 2, check_ccc6e08697fc_29 .day 3, check_ccc6e08697fc_29 .day 4, check_ccc6e08697fc_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第三十七条　房地产开发企业不得擅自变更商品房的规划、设计。
规划、设计经依法批准变更的，房地产开发企业应当自变更之日起10日内，书面通知买受人，买受人有权解除合同，买受人权益因此受到损害的，房地产开发企业应当予以赔偿。
日数余量 · 「自变更之日起10日内」
-/
def check_ccc6e08697fc_37 := remaining .day 10
theorem rule_ccc6e08697fc_37 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ccc6e08697fc_37 .day 9, check_ccc6e08697fc_37 .day 10, check_ccc6e08697fc_37 .day 11, check_ccc6e08697fc_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第三十八条　商品房交付使用，应当符合下列条件：
（一）房地产开发项目经竣工验收合格，依法取得住房和城乡建设、城乡规划等有关主管部门出具的认可文件或者准许使用文件，并经房地产主管部门备案；
（二）房地产开发项目的公共服务设施和水、电、道路、绿化等市政公用基础设施具备国家规定的投入使用条件，已经明确产权、管理权，并且以书面形式明确管理责任；
（三）法律、法规规定的其他条件。
全部条件 · 「商品房交付使用，应当符合下列条件：」
-/
def check_ccc6e08697fc_38 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_ccc6e08697fc_38 (x1 x2 x3 : Bool) :
    check_ccc6e08697fc_38 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_ccc6e08697fc_38, and_assoc]
example : (check_ccc6e08697fc_38 true true true, check_ccc6e08697fc_38 true true false, check_ccc6e08697fc_38 false true true) =
    (true, false, false) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第四十四条　商品房预售后，房地产开发企业和买受人均可向房屋登记机构申请预购商品房预告登记。
房地产开发企业预售商品房的，应当自商品房竣工验收合格之日起90日内办理房屋所有权初始登记，并在初始登记后将登记事实及时书面告知买受人。
房地产开发企业、商品房买受人应当在商品房买卖合同约定的期限或者商品房交付使用之日起90日内办理房屋所有权转移登记手续。
日数余量 · 「自商品房竣工验收合格之日起90日内」
-/
def check_ccc6e08697fc_44 := remaining .day 90
theorem rule_ccc6e08697fc_44 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_ccc6e08697fc_44 .day 89, check_ccc6e08697fc_44 .day 90, check_ccc6e08697fc_44 .day 91, check_ccc6e08697fc_44 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第四十五条　房地产经纪，是指为委托人提供房地产信息和居间代理业务的经营活动。
设立房地产经纪机构，应当具备下列条件：
（一）有自己的名称和组织机构；
（二）有不少于15平方米的固定经营场所；
（三）有不少于3万元人民币的注册资本；
（四）有房地产经纪相应职业资格证书的从业人员不少于3人；
（五）法律、法规规定的其他条件。
全部条件 · 「设立房地产经纪机构，应当具备下列条件：」
-/
def check_ccc6e08697fc_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ccc6e08697fc_45 (x1 x2 x3 x4 x5 : Bool) :
    check_ccc6e08697fc_45 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ccc6e08697fc_45, and_assoc]
example : (check_ccc6e08697fc_45 true true true true true, check_ccc6e08697fc_45 true true true true false, check_ccc6e08697fc_45 false true true true true) =
    (true, false, false) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第四十六条　设立房地产经纪机构，应当依法向市场监督管理部门申请登记。
房地产经纪机构应当自领取营业执照之日起30日内，到房地产主管部门备案。房地产主管部门应当自受理之日起5日内，出具备案证明。
日数余量 · 「自领取营业执照之日起30日内」
-/
def check_ccc6e08697fc_46 := remaining .day 30
theorem rule_ccc6e08697fc_46 (used : Nat) :
    (∃ r : Int, check_ccc6e08697fc_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ccc6e08697fc_46 .day 29, check_ccc6e08697fc_46 .day 30, check_ccc6e08697fc_46 .day 31, check_ccc6e08697fc_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第五十三条　房地产经纪机构和房地产经纪人员不得有下列行为：
（一）发布虚假信息，或者向当事人虚构与委托事项有关的信息；
（二）隐瞒真实的房地产交易价格等信息，赚取差价；
（三）索取服务合同约定以外的酬金或者财物；
（四）以恶意降低服务报酬标准、诋毁其他房地产经纪人员或者房地产经纪机构声誉等不正当竞争手段承揽业务；
（五）通过房地产交易结算资金专用存款账户以外的方式代收代付交易资金；
（六）与他人串通，损害委托人、第三人利益或者公共利益；
（七）在代理房屋交易过程中，收取房屋交易押金、保证金、定金等，扣留委托人有效证件、房地产权属证书等；
（八）法律、法规禁止的其他行为。
禁止行为 · 「房地产经纪机构和房地产经纪人员不得有下列行为：」
-/
def check_ccc6e08697fc_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ccc6e08697fc_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ccc6e08697fc_53 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ccc6e08697fc_53, and_assoc]
example : (check_ccc6e08697fc_53 false false false false false false false false, check_ccc6e08697fc_53 false false false false false false false true, check_ccc6e08697fc_53 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第五十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府房地产主管部门责令限期改正；逾期不改的，给予警告，并处1万元以上3万元以下罚款：
（一）房地产开发企业违反第二十二条规定的；
（二）房地产开发企业和房地产经纪机构违反第二十七条第一款规定的；
（三）房地产开发企业和房地产经纪机构违反第二十九条第一款规定的；
（四）房地产开发企业和房地产经纪机构违反第三十二条第一、二款规定的；
（五）房地产开发企业不提供或者提供虚假的第四十条规定的资料的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_ccc6e08697fc_57 := inBand 1000000 3000000
theorem rule_ccc6e08697fc_57 (fen : Nat) :
    check_ccc6e08697fc_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ccc6e08697fc_57 999999, check_ccc6e08697fc_57 1000000, check_ccc6e08697fc_57 3000000, check_ccc6e08697fc_57 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第五十八条　违反本条例规定，有下列行为之一的，由县级以上人民政府房地产主管部门责令限期改正，处5万元以上10万元以下罚款：
（一）房地产开发企业和房地产经纪机构违反第二十八条规定的；
（二）房地产开发企业和房地产经纪机构违反第三十一条规定的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府房地产主管部门责令限期改正，处5万元以上10万元以下罚款：」
-/
def check_ccc6e08697fc_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ccc6e08697fc_58 (x1 x2 : Bool) :
    check_ccc6e08697fc_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ccc6e08697fc_58]
example : (check_ccc6e08697fc_58 false false, check_ccc6e08697fc_58 false true, check_ccc6e08697fc_58 true false) =
    (false, true, true) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第五十九条　房地产开发企业和房地产经纪机构违反本条例第三十三条第一款规定，没有销售所得的，由县级以上人民政府房地产主管部门处3万元以上8万元以下罚款；有销售所得的，处销售所得10%的罚款。
罚款区间 · 「3万元以上8万元以下罚款」
-/
def check_ccc6e08697fc_59 := inBand 3000000 8000000
theorem rule_ccc6e08697fc_59 (fen : Nat) :
    check_ccc6e08697fc_59 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 5000000 :=
  offset_iff 3000000 8000000 fen (by decide)
example : (check_ccc6e08697fc_59 2999999, check_ccc6e08697fc_59 3000000, check_ccc6e08697fc_59 8000000, check_ccc6e08697fc_59 8000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第六十条　房地产开发企业和房地产经纪机构违反本条例第三十六条规定的，由县级以上人民政府房地产主管部门处以警告，责令限期改正，并处2万元以上3万元以下罚款，给买受人造成损失的，依法承担赔偿责任。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_ccc6e08697fc_60 := inBand 2000000 3000000
theorem rule_ccc6e08697fc_60 (fen : Nat) :
    check_ccc6e08697fc_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_ccc6e08697fc_60 1999999, check_ccc6e08697fc_60 2000000, check_ccc6e08697fc_60 3000000, check_ccc6e08697fc_60 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第六十一条　房地产经纪人员违反本条例规定，有下列情形之一的，由县级以上房地产主管部门责令改正，处1万元以上3万元以下罚款：
（一）伪造、涂改、转让、转借房地产经纪人员证书的；
（二）以个人名义承接房地产经纪业务和收取费用的。
任一情形 · 「房地产经纪人员违反本条例规定，有下列情形之一的，由县级以上房地产主管部门责令改正，处1万元以上3万元以下罚款：」
-/
def check_ccc6e08697fc_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ccc6e08697fc_61 (x1 x2 : Bool) :
    check_ccc6e08697fc_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ccc6e08697fc_61]
example : (check_ccc6e08697fc_61 false false, check_ccc6e08697fc_61 false true, check_ccc6e08697fc_61 true false) =
    (false, true, true) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第六十二条　房地产经纪机构违反本条例规定，有下列行为之一的，由县级以上人民政府房地产主管部门按照下列规定予以处罚：
（一）违反第五十三条第二项规定的，处交易差价1倍以上2倍以下罚款；
（二）违反第五十三条第五、七项规定的，处1万元以上3万元以下罚款。
任一情形 · 「房地产经纪机构违反本条例规定，有下列行为之一的，由县级以上人民政府房地产主管部门按照下列规定予以处罚：」
-/
def check_ccc6e08697fc_62 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ccc6e08697fc_62 (x1 x2 : Bool) :
    check_ccc6e08697fc_62 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ccc6e08697fc_62]
example : (check_ccc6e08697fc_62 false false, check_ccc6e08697fc_62 false true, check_ccc6e08697fc_62 true false) =
    (false, true, true) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第十四条　从事燃气经营应当依法取得燃气经营许可证，并按照以下规定办理：
（一）从事管道燃气、压缩天然气加气母站、瓶装燃气充装和供应站（点）经营的，向县级以上人民政府燃气管理部门申办燃气经营许可证；
（二）从事燃气汽车加气站经营的，向县级以上人民政府管理燃气汽车加气站的部门申办燃气经营许可证。
燃气管理部门应当在受理申请之日起十日内完成审查工作，对符合条件的经营者颁发燃气经营许可证。
燃气经营许可证由省人民政府燃气主管部门印制。
日数余量 · 「十日内」
-/
def check_fd9490a6d090_14 := remaining .day 10
theorem rule_fd9490a6d090_14 (used : Nat) :
    (∃ r : Int, check_fd9490a6d090_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fd9490a6d090_14 .day 9, check_fd9490a6d090_14 .day 10, check_fd9490a6d090_14 .day 11, check_fd9490a6d090_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第二十八条　管道燃气用户不得擅自改装、迁移燃气设施，确需改装、迁移燃气计量表及表前燃气设施的，应当向管道燃气经营者提出申请。管道燃气经营者收到申请后应当及时到现场查验，并在三日内予以答复，对符合安全技术标准的，应当及时改装、迁移，按照政府定价向用户收取费用；对不予办理的，应当书面说明理由。
管道燃气用户需改装、迁移燃气计量表后燃气设施的，应当委托管道燃气经营者或者燃气燃烧器具安装维修企业实施。
日数余量 · 「三日内」
-/
def check_fd9490a6d090_28 := remaining .day 3
theorem rule_fd9490a6d090_28 (used : Nat) :
    (∃ r : Int, check_fd9490a6d090_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_fd9490a6d090_28 .day 2, check_fd9490a6d090_28 .day 3, check_fd9490a6d090_28 .day 4, check_fd9490a6d090_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第三十一条　燃气经营者应当通过书面或者电子信息等方式提醒燃气用户交纳燃气费，充分利用信息技术为燃气用户交纳燃气费提供便利。
管道燃气用户应当按照供用气合同的约定支付燃气费，逾期未支付的，管道燃气经营者可以催缴；自催缴之日起十五日内仍不支付的，在事先通知管道燃气用户且不损害其他燃气用户权益的情况下，管道燃气经营者可以按照国家规定的程序对管道燃气用户中止供气，并可以按照约定收取违约金，但约定的金额不得超过未支付燃气费。
管道燃气经营者因施工、检修等原因需要中断供气时，应当按照国家有关规定事先通知管道燃气用户；未事先通知管道燃气用户中断供气，造成管道燃气用户损失的，应当依法承担民事责任。
因欠费被中止供气的，管道燃气经营者应当在用户结清燃气费用，提出恢复用气要求后二十四小时内恢复供气。恢复供气前，应当书面通知用户。
日数余量 · 「自催缴之日起十五日内」
-/
def check_fd9490a6d090_31 := remaining .day 15
theorem rule_fd9490a6d090_31 (used : Nat) :
    (∃ r : Int, check_fd9490a6d090_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fd9490a6d090_31 .day 14, check_fd9490a6d090_31 .day 15, check_fd9490a6d090_31 .day 16, check_fd9490a6d090_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第四十一条　违反本条例第十五条第一款规定的，由县级以上人民政府燃气管理部门责令限期改正，处以三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_fd9490a6d090_41 := inBand 3000000 20000000
theorem rule_fd9490a6d090_41 (fen : Nat) :
    check_fd9490a6d090_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_fd9490a6d090_41 2999999, check_fd9490a6d090_41 3000000, check_fd9490a6d090_41 20000000, check_fd9490a6d090_41 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第四十二条　违反本条例第十七条第二款、第二十条规定的，由县级以上人民政府燃气管理部门责令限期改正，处以二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fd9490a6d090_42 := inBand 2000000 10000000
theorem rule_fd9490a6d090_42 (fen : Nat) :
    check_fd9490a6d090_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fd9490a6d090_42 1999999, check_fd9490a6d090_42 2000000, check_fd9490a6d090_42 10000000, check_fd9490a6d090_42 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第四十三条　违反本条例第十九条第一项、第三项至第十二项规定的，由县级以上人民政府燃气管理部门责令限期改正，处以一万元以上三万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
违反本条例第十九条第二项规定的，由县级以上人民政府燃气管理部门予以取缔，没收违法充装的气瓶，处以十万元以上五十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fd9490a6d090_43 := inBand 1000000 3000000
theorem rule_fd9490a6d090_43 (fen : Nat) :
    check_fd9490a6d090_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fd9490a6d090_43 999999, check_fd9490a6d090_43 1000000, check_fd9490a6d090_43 3000000, check_fd9490a6d090_43 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第四十六条　国家机关及其工作人员有下列情形之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定的条件、程序和期限实施行政许可的；
（二）发现违法行为或者接到对违法行为的举报后未依法查处的；
（三）未依法履行安全监督管理职责，导致发生重大安全事故的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员有下列情形之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_fd9490a6d090_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fd9490a6d090_46 (x1 x2 x3 x4 : Bool) :
    check_fd9490a6d090_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fd9490a6d090_46, and_assoc]
example : (check_fd9490a6d090_46 false false false false, check_fd9490a6d090_46 false false false true, check_fd9490a6d090_46 true false false false) =
    (false, true, true) := by decide

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文
第十三条　在基本农田保护区内的耕地上禁止下列行为：
（一）建房、建厂、建窑、建坟、采矿、采石、挖砂、取土、开挖鱼塘和发展林果业；
（二）未经国务院批准，将基本农田用于开发区建设；
（三）排放污染物、堆放固体废弃物；
（四）其他破坏基本农田的行为。
禁止行为 · 「在基本农田保护区内的耕地上禁止下列行为：」
-/
def check_a5f4787c5811_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a5f4787c5811_13 (x1 x2 x3 x4 : Bool) :
    check_a5f4787c5811_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a5f4787c5811_13, and_assoc]
example : (check_a5f4787c5811_13 false false false false, check_a5f4787c5811_13 false false false true, check_a5f4787c5811_13 true false false false) =
    (false, true, true) := by decide

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文
第二十四条　对保护基本农田有下列情形之一的单位和个人，由县级以上人民政府给予表彰或者奖励：
（一）复垦、整治土地，开发耕地资源，扩大耕地面积有显著成绩的；
（二）保护耕地、改良土壤、提高地力、改造中低产田土、防止水土流失等成绩显著的；
（三）检举揭发或者制止乱占耕地的行为，避免和防止耕地损失效果显著的。
任一情形 · 「对保护基本农田有下列情形之一的单位和个人，由县级以上人民政府给予表彰或者奖励：」
-/
def check_a5f4787c5811_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a5f4787c5811_24 (x1 x2 x3 : Bool) :
    check_a5f4787c5811_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a5f4787c5811_24, and_assoc]
example : (check_a5f4787c5811_24 false false false, check_a5f4787c5811_24 false false true, check_a5f4787c5811_24 true false false) =
    (false, true, true) := by decide

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文
第九十条　各级人民政府、扶贫开发等有关部门、其他有关国家机关、国有企业事业单位及其工作人员在扶贫开发工作中有下列情形之一的，按照国家和本省有关规定进行行政问责：
（一）
经批准列入脱贫计划，未在规定时限内实现脱贫或者未完成年度脱贫攻坚任务的；
（二） 未执行脱贫攻坚政策或者违反扶贫项目、资金管理相关规定的；
（三） 决策失误或者工作失职，造成严重后果的；
（四） 未建立与脱贫攻坚任务相适应的机构和资金保障机制的；
（五） 扶贫成效考核中问题严重的；
（六） 滥用职权、玩忽职守、徇私舞弊或者有其他不作为、乱作为情形的；
（七） 干扰、阻碍对扶贫工作的监督检查或者弄虚作假、隐瞒事实真相的；
（八） 其他不履行或者不正确履行扶贫工作职责的。
任一情形 · 「各级人民政府、扶贫开发等有关部门、其他有关国家机关、国有企业事业单位及其工作人员在扶贫开发工作中有下列情形之一的，按照国家和本省有关规定进行行政问责：」
-/
def check_fbfe4831ebdb_90 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fbfe4831ebdb_90 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fbfe4831ebdb_90 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fbfe4831ebdb_90, and_assoc]
example : (check_fbfe4831ebdb_90 false false false false false false false false, check_fbfe4831ebdb_90 false false false false false false false true, check_fbfe4831ebdb_90 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文
第五十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_825fbb2010b8_51 := reached 20260101
theorem rule_825fbb2010b8_51 (d : Nat) (h : check_825fbb2010b8_51 d) (later : Nat) (le : d ≤ later) :
    check_825fbb2010b8_51 later := reached_later h le
example : ¬ check_825fbb2010b8_51 20251231 ∧ check_825fbb2010b8_51 20260101 := by
  unfold check_825fbb2010b8_51 reached
  decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十条　违反本条例第十四条第一款、第十五条第一款、第二十四条、第二十七条第一款、第三十一条第二款的，由有关部门或者县级以上公安机关责令改正，给予警告；拒不改正或者导致危害大数据安全等后果的，处以1万元以上10万元以下罚款，对直接负责的主管人员处以5000元以上5万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_a29264758ec6_50 := inBand 1000000 10000000
theorem rule_a29264758ec6_50 (fen : Nat) :
    check_a29264758ec6_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a29264758ec6_50 999999, check_a29264758ec6_50 1000000, check_a29264758ec6_50 10000000, check_a29264758ec6_50 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十一条　违反本条例第十六条第一款、第二款规定，过度采集数据或者采集数据未经被采集人同意的，由有关部门或者县级以上公安机关责令改正，给予警告；拒不改正的，处以5000元以上5万元以下罚款，对直接负责的主管人员处以1000元以上1万元以下罚款；造成损失的，依法予以赔偿。
违反本条例第十六条第三款规定的，由有关部门或者县级以上公安机关责令改正，给予警告；拒不改正的，处以1万元以上10万元以下罚款，对直接负责的主管人员处以5000元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_a29264758ec6_51 := inBand 100000 1000000
theorem rule_a29264758ec6_51 (fen : Nat) :
    check_a29264758ec6_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a29264758ec6_51 99999, check_a29264758ec6_51 100000, check_a29264758ec6_51 1000000, check_a29264758ec6_51 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十二条　违反本条例第十七条规定的，由有关部门或者县级以上公安机关责令改正，给予警告；拒不改正，或者擅自向他人提供、查阅、复制、传播留存的数据且情节严重的，可处以5000元以上5万元以下罚款，对直接负责的主管人员处以1000元以上1万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_a29264758ec6_52 := inBand 500000 5000000
theorem rule_a29264758ec6_52 (fen : Nat) :
    check_a29264758ec6_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a29264758ec6_52 499999, check_a29264758ec6_52 500000, check_a29264758ec6_52 5000000, check_a29264758ec6_52 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十三条　违反本条例第十八条、第十九条、第二十条、第二十一条规定的，由有关部门或者县级以上公安机关责令改正，给予警告。
违反本条例第十八条第二款规定，拒不改正或者导致危害大数据安全等后果的，由有关部门或者县级以上公安机关处以10万元以上100万元以下罚款，对直接负责的主管人员处以1万元以上10万元以下罚款。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_a29264758ec6_53 := inBand 10000000 100000000
theorem rule_a29264758ec6_53 (fen : Nat) :
    check_a29264758ec6_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a29264758ec6_53 9999999, check_a29264758ec6_53 10000000, check_a29264758ec6_53 100000000, check_a29264758ec6_53 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十四条　违反本条例第二十二条规定的，由有关部门或者县级以上公安机关责令改正，给予警告，没收违法所得，可处以违法所得1倍以上5倍以下罚款；没有违法所得的，处以5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_a29264758ec6_54 := inBand 5000000 50000000
theorem rule_a29264758ec6_54 (fen : Nat) :
    check_a29264758ec6_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a29264758ec6_54 4999999, check_a29264758ec6_54 5000000, check_a29264758ec6_54 50000000, check_a29264758ec6_54 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十五条　违反本条例第二十三条规定，销毁数据未进行安全风险评估的，由有关部门或者县级以上公安机关责令改正，给予警告，可处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_a29264758ec6_55 := inBand 500000 5000000
theorem rule_a29264758ec6_55 (fen : Nat) :
    check_a29264758ec6_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a29264758ec6_55 499999, check_a29264758ec6_55 500000, check_a29264758ec6_55 5000000, check_a29264758ec6_55 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十七条　违反本条例第二十七条第二款、第二十九条规定的，由有关部门或者县级以上公安机关责令改正，给予警告，没收违法所得，并可处以违法所得1倍以上10倍以下罚款；没有违法所得的，处以100万元以下罚款，对直接负责的主管人员和其他直接责任人员处以1万元以上10万元以下罚款；情节严重的，责令暂停相关业务、停业整顿，或者吊销相关业务许可证、营业执照。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_a29264758ec6_57 := inBand 1000000 10000000
theorem rule_a29264758ec6_57 (fen : Nat) :
    check_a29264758ec6_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a29264758ec6_57 999999, check_a29264758ec6_57 1000000, check_a29264758ec6_57 10000000, check_a29264758ec6_57 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十八条　违反本条例第四十条规定的，由县级以上公安机关责令改正；拒不改正或者情节严重的，处以5万元以上50万元以下罚款，对直接负责的主管人员和其他直接责任人员，处以1万元以上10万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_a29264758ec6_58 := inBand 5000000 50000000
theorem rule_a29264758ec6_58 (fen : Nat) :
    check_a29264758ec6_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a29264758ec6_58 4999999, check_a29264758ec6_58 5000000, check_a29264758ec6_58 50000000, check_a29264758ec6_58 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第六十一条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_a29264758ec6_61 := reached 20191001
theorem rule_a29264758ec6_61 (d : Nat) (h : check_a29264758ec6_61 d) (later : Nat) (le : d ≤ later) :
    check_a29264758ec6_61 later := reached_later h le
example : ¬ check_a29264758ec6_61 20190930 ∧ check_a29264758ec6_61 20191001 := by
  unfold check_a29264758ec6_61 reached
  decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第六十五条　违反本条例第十九条第一款和第二十一条第一款规定的，由县级以上人民政府生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
违反本条例第十九条第二款规定的，由县级以上人民政府生态环境主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_af8aece8f9ad_65 := inBand 2000000 20000000
theorem rule_af8aece8f9ad_65 (fen : Nat) :
    check_af8aece8f9ad_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_af8aece8f9ad_65 1999999, check_af8aece8f9ad_65 2000000, check_af8aece8f9ad_65 20000000, check_af8aece8f9ad_65 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第六十六条　违反本条例第二十三条第一款规定的，由县级以上人民政府生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关依法处理。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_af8aece8f9ad_66 := inBand 20000000 100000000
theorem rule_af8aece8f9ad_66 (fen : Nat) :
    check_af8aece8f9ad_66 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_af8aece8f9ad_66 19999999, check_af8aece8f9ad_66 20000000, check_af8aece8f9ad_66 100000000, check_af8aece8f9ad_66 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第六十九条　违反本条例第四十七条第一款规定，机动车维修单位未按有关维修技术规范对在用机动车进行排气污染维修治理的，由道路运输管理机构责令改正，无偿返修，按每辆车处五百元以上一千元以下的罚款；情节严重的，取消其维修经营许可。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_af8aece8f9ad_69 := inBand 50000 100000
theorem rule_af8aece8f9ad_69 (fen : Nat) :
    check_af8aece8f9ad_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_af8aece8f9ad_69 49999, check_af8aece8f9ad_69 50000, check_af8aece8f9ad_69 100000, check_af8aece8f9ad_69 100001) =
    (false, true, true, false) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第七十条　违反本条例第五十五条规定有下列情形之一的，由住房城乡建设行政主管部门或者城管执法部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工单位未对施工现场内主要通道和物料堆放场所进行硬化，未对其他场所进行覆盖或者临时绿化，未对土石方、建筑垃圾采取覆盖或者固化措施；
（二）城市规划区内施工工地出口未设置冲洗车辆设施，车辆清洗处未设置配套的排水、泥浆沉淀设施；
（三）道路挖掘施工过程中，施工单位未及时覆盖破损路面，道路挖掘施工完成后未及时修复路面；
（四）建（构）筑物拆除时未设置封闭围挡、采用喷淋等抑制扬尘措施。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_af8aece8f9ad_70 := inBand 1000000 10000000
theorem rule_af8aece8f9ad_70 (fen : Nat) :
    check_af8aece8f9ad_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_af8aece8f9ad_70 999999, check_af8aece8f9ad_70 1000000, check_af8aece8f9ad_70 10000000, check_af8aece8f9ad_70 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文
第三十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_6a8eee119388_34 := reached 20250901
theorem rule_6a8eee119388_34 (d : Nat) (h : check_6a8eee119388_34 d) (later : Nat) (le : d ≤ later) :
    check_6a8eee119388_34 later := reached_later h le
example : ¬ check_6a8eee119388_34 20250831 ∧ check_6a8eee119388_34 20250901 := by
  unfold check_6a8eee119388_34 reached
  decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第二十三条　发生重大人身伤害事故的，由学校所在地县级以上人民政府组织教育、公安、应急及有关部门成立联合调查组开展事故调查，并在事故发生之日起45日内提出事故调查处理意见，情况特别复杂的可以顺延15日。法律、法规另有规定的，从其规定。涉及事故的单位或者个人应当如实提供情况。任何单位或者个人不得阻挠和干扰事故调查。
日数余量 · 「45日内」
-/
def check_df810be7c986_23 := remaining .day 45
theorem rule_df810be7c986_23 (used : Nat) :
    (∃ r : Int, check_df810be7c986_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_df810be7c986_23 .day 44, check_df810be7c986_23 .day 45, check_df810be7c986_23 .day 46, check_df810be7c986_23 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第二十九条　在学生人身伤害事故处理过程中，禁止下列行为：
（一）毁灭证据、破坏现场、隐瞒真相、阻扰事故调查处理的；
（二）寻衅滋事，侮辱、威胁、恐吓、故意伤害当事人、教职工、学生或者非法限制教职工、学生人身自由的；
（三）围堵学校或者进入学校聚众闹事的；
（四）侵占、破坏学校房屋、设施、设备的；
（五）携带易燃易爆危险物品和管制器具进入学校的；
（六）制造谣言、混淆视听等其他扰乱学校正常秩序的行为。
禁止行为 · 「在学生人身伤害事故处理过程中，禁止下列行为：」
-/
def check_df810be7c986_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_df810be7c986_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_df810be7c986_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_df810be7c986_29, and_assoc]
example : (check_df810be7c986_29 false false false false false false, check_df810be7c986_29 false false false false false true, check_df810be7c986_29 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第三十四条　有下列情形之一的，学生应当依法承担相应责任：
（一）违反法律法规、社会公共行为准则、学校规章制度和纪律，实施危害他人或者自身行为的；
（二）行为具有危险性或者违反学校规定擅自租住房屋，学校、教师已经告诫并要求纠正，学生不听劝阻、拒不改正的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，学生应当依法承担相应责任：」
-/
def check_df810be7c986_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_df810be7c986_34 (x1 x2 x3 : Bool) :
    check_df810be7c986_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_df810be7c986_34, and_assoc]
example : (check_df810be7c986_34 false false false, check_df810be7c986_34 false false true, check_df810be7c986_34 true false false) =
    (false, true, true) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第三十五条　有下列情形之一的，未成年学生父母或者其他监护人应当依法承担相应的责任：
（一）未尽到监护职责，导致未成年学生受到伤害或者伤害他人的；
（二）知道学生有特异体质，或者患有特定疾病，但未书面告知学校的；
（三）未成年学生的身体状况、行为、情绪等有异常情况，知道或者已被学校书面告知，但未履行相应监护职责的；
（四）有其他过错的。
任一情形 · 「有下列情形之一的，未成年学生父母或者其他监护人应当依法承担相应的责任：」
-/
def check_df810be7c986_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_df810be7c986_35 (x1 x2 x3 x4 : Bool) :
    check_df810be7c986_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_df810be7c986_35, and_assoc]
example : (check_df810be7c986_35 false false false false, check_df810be7c986_35 false false false true, check_df810be7c986_35 true false false false) =
    (false, true, true) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第四十条　学校未依法履行职责，对安全隐患未及时采取措施的，教育行政部门或者有关部门应当责令其限期改正；拒不改正的，或者有下列情形之一，尚不构成犯罪的，由教育行政部门或者其他有关部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）发生重大学生人身伤害事故的；
（二）发生学生人身伤害事故后未及时采取适当措施，造成严重后果的；
（三）瞒报、迟报或者漏报学生人身伤害事故的；
（四）妨碍学生人身伤害事故调查或者提供虚假情况的；
（五）拒绝或者不配合有关部门依法对学生人身安全进行监督管理的。
任一情形 · 「拒不改正的，或者有下列情形之一，尚不构成犯罪的，由教育行政部门或者其他有关部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_df810be7c986_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df810be7c986_40 (x1 x2 x3 x4 x5 : Bool) :
    check_df810be7c986_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df810be7c986_40, and_assoc]
example : (check_df810be7c986_40 false false false false false, check_df810be7c986_40 false false false false true, check_df810be7c986_40 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二十一条　对已经装置运行的技防系统，任何单位和个人不得有下列行为：
（一）毁坏技防系统的设备、设施；
（二）破坏、删除、修改技防系统的运行程序和记录；
（三）擅自改变技防系统的用途和范围；
（四）泄露技防系统的秘密；
（五）擅自使用技防系统的记录资料。
禁止行为 · 「对已经装置运行的技防系统，任何单位和个人不得有下列行为：」
-/
def check_5f40d56fd4fe_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5f40d56fd4fe_21 (x1 x2 x3 x4 x5 : Bool) :
    check_5f40d56fd4fe_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5f40d56fd4fe_21, and_assoc]
example : (check_5f40d56fd4fe_21 false false false false false, check_5f40d56fd4fe_21 false false false false true, check_5f40d56fd4fe_21 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二十二条　公安机关及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）指定技防产品的品牌、销售单位或者技防系统的设计、施工、维修单位的；
（二）滥用审批权限的；
（三）不履行或者不及时履行职责、发现违法行为不予查处的；
（四）利用职务上的便利收取他人财物或者获取其他利益的；
（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「公安机关及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_5f40d56fd4fe_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5f40d56fd4fe_22 (x1 x2 x3 x4 x5 : Bool) :
    check_5f40d56fd4fe_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5f40d56fd4fe_22, and_assoc]
example : (check_5f40d56fd4fe_22 false false false false false, check_5f40d56fd4fe_22 false false false false true, check_5f40d56fd4fe_22 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二十三条　违反本条例第十三条第一款规定，由县级以上公安机关依法给予警告，并责令限期改正；逾期不改正的，对单位处以1000元以上1万元以下罚款；造成严重后果的，对单位处以3万元以上5万元以下罚款，对单位直接负责的主管人员和其他直接责任人员处以1000元以上1万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_5f40d56fd4fe_23 := inBand 3000000 5000000
theorem rule_5f40d56fd4fe_23 (fen : Nat) :
    check_5f40d56fd4fe_23 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_5f40d56fd4fe_23 2999999, check_5f40d56fd4fe_23 3000000, check_5f40d56fd4fe_23 5000000, check_5f40d56fd4fe_23 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二十五条　违反本条例第十八条规定，除有关法律、法规另有规定外，由县级以上公安机关给予警告，责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处以1000元以上3万元以下罚款。
罚款区间 · 「1000元以上3万元以下罚款」
-/
def check_5f40d56fd4fe_25 := inBand 100000 3000000
theorem rule_5f40d56fd4fe_25 (fen : Nat) :
    check_5f40d56fd4fe_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_5f40d56fd4fe_25 99999, check_5f40d56fd4fe_25 100000, check_5f40d56fd4fe_25 3000000, check_5f40d56fd4fe_25 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二十六条　单位违反本条例第二十一条规定，尚不构成犯罪的，由县级以上公安机关依法给予警告，责令限期改正；逾期不改正的，处以5000元以上3万元以下罚款，并对直接负责的主管人员和其他直接责任人员处以1000元以上1万元以下罚款。
个人违反本条例第二十一条规定，尚不构成犯罪的，由县级以上公安机关给予警告，责令限期改正；逾期不改正的，处以1000元以上1万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_5f40d56fd4fe_26 := inBand 500000 3000000
theorem rule_5f40d56fd4fe_26 (fen : Nat) :
    check_5f40d56fd4fe_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5f40d56fd4fe_26 499999, check_5f40d56fd4fe_26 500000, check_5f40d56fd4fe_26 3000000, check_5f40d56fd4fe_26 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第四十三条　县级以上人民政府负有安全生产监督管理职责的部门应当建立重大事故隐患排查治理挂牌督办制度，明确责任单位和责任人对隐患整改治理进行跟踪督办。重大事故隐患的排查和整改治理情况应当定期向社会公布。
县级以上人民政府负有安全生产监督管理职责的部门在检查过程中发现生产安全事故隐患的，应当责令生产经营单位采取措施立即消除；不能立即消除的，应当责令限期消除，并督促落实。在隐患未消除之前，应当责成生产经营单位在生产经营场所的明显位置设置事故隐患警示标志，并采取必要的安全防护措施；在检查过程中发现存在的安全问题应当由其他有关部门进行处理的，应当在3日内书面告知其他有关部门并形成记录备查；其他有关部门收到告知书后，应当及时组织落实隐患整改,并将整改落实情况书面反馈原检查单位。
日数余量 · 「3日内」
-/
def check_440172a91365_43 := remaining .day 3
theorem rule_440172a91365_43 (used : Nat) :
    (∃ r : Int, check_440172a91365_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_440172a91365_43 .day 2, check_440172a91365_43 .day 3, check_440172a91365_43 .day 4, check_440172a91365_43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十二条　生产经营单位不具备本条例第十四条第二项、第四项、第八项、第九项、第十项规定的安全生产条件的，责令限期改正，处10万元以下罚款；逾期未改正的，责令停产停业整顿，并处10万元以上20万元以下罚款，对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下罚款。
生产经营单位未为从业人员提供符合国家标准、行业标准或者地方标准的劳动防护用品的，责令限期改正，处5万元以下罚款；逾期未改正的，责令停产停业整顿，处5万元以上20万元以下罚款，对其直接负责的主管人员和其他直接责任人员处1万元以上2万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_440172a91365_62 := inBand 10000000 20000000
theorem rule_440172a91365_62 (fen : Nat) :
    check_440172a91365_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_440172a91365_62 9999999, check_440172a91365_62 10000000, check_440172a91365_62 20000000, check_440172a91365_62 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十四条　生产经营单位对危险作业未按照本条例第二十条第一款规定实施现场安全管理的，责令限期改正，处10万元以下罚款；逾期未改正的，责令停产停业整顿，并处10万元以上20万元以下罚款，对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_440172a91365_64 := inBand 10000000 20000000
theorem rule_440172a91365_64 (fen : Nat) :
    check_440172a91365_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_440172a91365_64 9999999, check_440172a91365_64 10000000, check_440172a91365_64 20000000, check_440172a91365_64 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十五条　违反本条例第二十二条、第二十三条规定的，责令限期改正，处10万元以下罚款;逾期未改正的，责令停产停业整顿，并处10万元以上20万元以下罚款，对其主要负责人、直接负责的主管人员和其他直接责任人员处2万元以上5万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_440172a91365_65 := inBand 10000000 20000000
theorem rule_440172a91365_65 (fen : Nat) :
    check_440172a91365_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_440172a91365_65 9999999, check_440172a91365_65 10000000, check_440172a91365_65 20000000, check_440172a91365_65 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十六条　违反本条例第二十五条第一款第一项、第二项规定的，没收违法所得，并处违法所得1倍以上3倍以下罚款；没有违法所得的，处3万元以上10万元以下罚款；对直接负责的主管人员和其他直接责任人员处2万元以上5万元以下罚款。
违反本条例第二十五条第一款第三项规定的，责令停业整顿，并处3万元以上10万元以下罚款；给他人造成损害的，依法承担赔偿责任。
违反本条例第二十五条第一款第四项规定的，没收违法所得；违法所得在10万元以上的，并处违法所得2倍以上5倍以下罚款，没有违法所得或者违法所得不足10万元的，单处或者并处10万元以上20万元以下罚款；对其直接负责的主管人员和其他直接责任人员处5万元以上10万元以下罚款；给他人造成损害的，与生产经营单位承担连带赔偿责任；对有违法行为的机构及其直接责任人员，吊销其相应资质和资格，5年内不得从事安全评价、认证、检测、检验等工作；情节严重的，实行终身行业和职业禁入。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_440172a91365_66 := inBand 2000000 5000000
theorem rule_440172a91365_66 (fen : Nat) :
    check_440172a91365_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_440172a91365_66 1999999, check_440172a91365_66 2000000, check_440172a91365_66 5000000, check_440172a91365_66 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十七条　违反本条例第二十六条第三款规定的，责令限期改正，处5万元以上10万元以下罚款；逾期未改正的，处10万元以上20万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_440172a91365_67 := inBand 5000000 10000000
theorem rule_440172a91365_67 (fen : Nat) :
    check_440172a91365_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_440172a91365_67 4999999, check_440172a91365_67 5000000, check_440172a91365_67 10000000, check_440172a91365_67 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十八条　公众聚集的经营场所不符合本条例第二十七条规定的，责令限期改正，处1万元以上5万元以下罚款，对其直接负责的主管人员和其他直接责任人员处1万元以下罚款；逾期未改正的，责令停产停业整顿。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_440172a91365_68 := inBand 1000000 5000000
theorem rule_440172a91365_68 (fen : Nat) :
    check_440172a91365_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_440172a91365_68 999999, check_440172a91365_68 1000000, check_440172a91365_68 5000000, check_440172a91365_68 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第六十九条　物业服务企业未按照本条例第三十四条第一款规定履行安全管理职责的，责令限期改正，处1万元以下罚款；逾期未改正的，处1万元以上3万元以下罚款，对直接负责的主管人员和直接责任人员处2000元以上1万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_440172a91365_69 := inBand 1000000 3000000
theorem rule_440172a91365_69 (fen : Nat) :
    check_440172a91365_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_440172a91365_69 999999, check_440172a91365_69 1000000, check_440172a91365_69 3000000, check_440172a91365_69 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文
第四十三条　违反本条例第三十五条第一款规定的，由安顺屯堡所在地的县级人民政府文化(文物)行政部门责令限期改正，补办有关手续；情节严重的，处2000元以上2万元以下罚款。
违反本条例第三十五条第二款规定的，处1000元以上1万元以下罚款；情节严重的，处1万元以上10万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_f0a9db752601_43 := inBand 200000 2000000
theorem rule_f0a9db752601_43 (fen : Nat) :
    check_f0a9db752601_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f0a9db752601_43 199999, check_f0a9db752601_43 200000, check_f0a9db752601_43 2000000, check_f0a9db752601_43 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第十五条　省宗教团体申请开展培养宗教教职人员、学习时间在3个月以上的宗教教育培训，应当向省人民政府宗教事务部门提出申请。省人民政府宗教事务部门受理申请后，应当在20日内作出批准或者不予批准的决定。
其他宗教团体和寺观教堂申请开展培养宗教教职人员、学习时间在3个月以上的宗教教育培训，应当向市、州人民政府宗教事务部门提出申请。市、州人民政府宗教事务部门受理申请后，应当在20日内作出批准或者不予批准的决定。作出批准决定的，由批准机关在批准之日起10日内报省人民政府宗教事务部门备案。
宗教团体和寺观教堂申请开展培养宗教教职人员、学习时间在3个月以下的宗教教育培训，按照国家和省的有关规定办理。
日数余量 · 「10日内」
-/
def check_5ca8e990f689_15 := remaining .day 10
theorem rule_5ca8e990f689_15 (used : Nat) :
    (∃ r : Int, check_5ca8e990f689_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ca8e990f689_15 .day 9, check_5ca8e990f689_15 .day 10, check_5ca8e990f689_15 .day 11, check_5ca8e990f689_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第十六条　申请开展本条例第十五条规定的宗教教育培训，应当符合下列条件：
（一）有举办宗教教育培训的方案；
（二）有固定的能够满足教育培训要求的场地；
（三）有合格的授课教师；
（四）有必要的资金，资金来源渠道合法；
（五）有管理组织和负责人，有健全的管理制度。
全部条件 · 「申请开展本条例第十五条规定的宗教教育培训，应当符合下列条件：」
-/
def check_5ca8e990f689_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_5ca8e990f689_16 (x1 x2 x3 x4 x5 : Bool) :
    check_5ca8e990f689_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_5ca8e990f689_16, and_assoc]
example : (check_5ca8e990f689_16 true true true true true, check_5ca8e990f689_16 true true true true false, check_5ca8e990f689_16 false true true true true) =
    (true, false, false) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第十九条　经批准设立的宗教活动场所建设完工后，应当向所在地的县级人民政府宗教事务部门申请登记。县级人民政府宗教事务部门应当自收到申请之日起30日内对该宗教活动场所的管理组织、规章制度建设等情况进行审核，对符合条件的予以登记，发给《宗教活动场所登记证》。
宗教活动场所经登记并取得《宗教活动场所登记证》后，方可开展宗教活动。
宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县级人民政府宗教事务部门审查同意后，可以到民政部门办理法人登记。
日数余量 · 「自收到申请之日起30日内」
-/
def check_5ca8e990f689_19 := remaining .day 30
theorem rule_5ca8e990f689_19 (used : Nat) :
    (∃ r : Int, check_5ca8e990f689_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5ca8e990f689_19 .day 29, check_5ca8e990f689_19 .day 30, check_5ca8e990f689_19 .day 31, check_5ca8e990f689_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第二十四条　宗教团体、寺观教堂拟在寺观教堂内修建单体造像高度（含基座）或者长度超过10米，或者群体造像数量超过10尊的大型露天宗教造像的，应当由省宗教团体向省人民政府宗教事务部门提出申请。
省人民政府宗教事务部门应当自收到申请之日起30日内提出意见，报国务院宗教事务部门审批。省人民政府宗教事务部门提出审核意见前，应当征求拟建造像所在地的市、州以及县级人民政府的意见。
宗教团体、寺观教堂以外的组织以及个人不得修建大型露天宗教造像。
禁止在寺观教堂外修建大型露天宗教造像。
日数余量 · 「自收到申请之日起30日内」
-/
def check_5ca8e990f689_24 := remaining .day 30
theorem rule_5ca8e990f689_24 (used : Nat) :
    (∃ r : Int, check_5ca8e990f689_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5ca8e990f689_24 .day 29, check_5ca8e990f689_24 .day 30, check_5ca8e990f689_24 .day 31, check_5ca8e990f689_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第二十六条　申请在宗教活动场所内改建或者新建建筑物应当符合下列条件：
（一）确有改建或者新建建筑物的需要，并经该场所的管理组织集体研究同意；
（二）拟改建或者新建的建筑物符合该宗教的建筑规制，与该场所的环境相协调；
（三）符合国土空间规划和文物、风景名胜区、建设、消防、环保等方面的规定；
（四）有必要的建设资金，资金来源渠道合法。
全部条件 · 「申请在宗教活动场所内改建或者新建建筑物应当符合下列条件：」
-/
def check_5ca8e990f689_26 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_5ca8e990f689_26 (x1 x2 x3 x4 : Bool) :
    check_5ca8e990f689_26 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_5ca8e990f689_26, and_assoc]
example : (check_5ca8e990f689_26 true true true true, check_5ca8e990f689_26 true true true false, check_5ca8e990f689_26 false true true true) =
    (true, false, false) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第二十八条　申请临时活动地点，由信教公民代表向所在地的县级人民政府宗教事务部门提出申请。县级人民政府宗教事务部门应当征求所在地宗教团体和乡、镇人民政府意见，并自收到申请之日起20日内，作出批准或者不予批准的决定。20日内不能作出决定的，经县级人民政府宗教事务部门负责人批准，可以延长10日，并将延长时限的理由告知申请人。
县级人民政府宗教事务部门作出批准决定的，应当自作出决定之日起10日内书面通知申请人，同时抄送临时活动地点所在地乡、镇人民政府和宗教团体，并报市、州人民政府宗教事务部门；不予批准的，应当书面说明理由。
日数余量 · 「自收到申请之日起20日内」
-/
def check_5ca8e990f689_28 := remaining .day 20
theorem rule_5ca8e990f689_28 (used : Nat) :
    (∃ r : Int, check_5ca8e990f689_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5ca8e990f689_28 .day 19, check_5ca8e990f689_28 .day 20, check_5ca8e990f689_28 .day 21, check_5ca8e990f689_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第三十八条　举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，应当由主办的宗教团体、寺观教堂在拟举行日的30日前，向大型宗教活动举办地的市、州人民政府宗教事务部门提出申请。市、州人民政府宗教事务部门应当在征求本级人民政府公安机关意见后，自受理申请之日起15日内，作出批准或者不予批准的决定。作出批准决定的，由批准机关向省人民政府宗教事务部门备案。
主办的宗教团体、寺观教堂应当采取有效措施防止意外事故的发生，保证大型宗教活动安全、有序进行。大型宗教活动举办地的乡、镇人民政府和县级以上人民政府有关部门应当依据各自职责实施必要的管理和指导。
日数余量 · 「自受理申请之日起15日内」
-/
def check_5ca8e990f689_38 := remaining .day 15
theorem rule_5ca8e990f689_38 (used : Nat) :
    (∃ r : Int, check_5ca8e990f689_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5ca8e990f689_38 .day 14, check_5ca8e990f689_38 .day 15, check_5ca8e990f689_38 .day 16, check_5ca8e990f689_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第四十九条　宗教团体申请接受境外组织或者个人捐赠金额超过10万元人民币的，应当报相应的宗教事务部门审批。
宗教院校申请接受境外组织或者个人捐赠金额超过10万元人民币的，应当报省人民政府宗教事务部门审批。
宗教活动场所申请接受境外组织或者个人捐赠金额超过10万元人民币的，应当报县级人民政府宗教事务部门审批。
人民政府宗教事务部门应当自受理申请之日起20日内，作出批准或者不予批准的决定。
日数余量 · 「自受理申请之日起20日内」
-/
def check_5ca8e990f689_49 := remaining .day 20
theorem rule_5ca8e990f689_49 (used : Nat) :
    (∃ r : Int, check_5ca8e990f689_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5ca8e990f689_49 .day 19, check_5ca8e990f689_49 .day 20, check_5ca8e990f689_49 .day 21, check_5ca8e990f689_49 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第五十八条　擅自举办大型宗教活动的，由宗教事务部门会同有关部门责令停止活动，可以并处10万元以上30万元以下的罚款；有违法所得、非法财物的，没收违法所得和非法财物。其中，宗教团体、宗教活动场所擅自举办大型宗教活动的，登记管理机关还可以责令该宗教团体、宗教活动场所撤换直接负责的主管人员。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_5ca8e990f689_58 := inBand 10000000 30000000
theorem rule_5ca8e990f689_58 (fen : Nat) :
    check_5ca8e990f689_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_5ca8e990f689_58 9999999, check_5ca8e990f689_58 10000000, check_5ca8e990f689_58 30000000, check_5ca8e990f689_58 30000001) =
    (false, true, true, false) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第六十一条　县级以上人民政府宗教事务部门和其他有关部门及其工作人员有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不依法作出行政许可决定或者办理批准事项的；
（二）发现违法行为或者接到对违法行为的举报不予查处的；
（三）有滥用职权、玩忽职守、徇私舞弊、利用宗教谋取私利等行为的。
任一情形 · 「县级以上人民政府宗教事务部门和其他有关部门及其工作人员有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_5ca8e990f689_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5ca8e990f689_61 (x1 x2 x3 : Bool) :
    check_5ca8e990f689_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5ca8e990f689_61, and_assoc]
example : (check_5ca8e990f689_61 false false false, check_5ca8e990f689_61 false false true, check_5ca8e990f689_61 true false false) =
    (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文
第三十条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_c6be35123998_30 := reached 20260101
theorem rule_c6be35123998_30 (d : Nat) (h : check_c6be35123998_30 d) (later : Nat) (le : d ≤ later) :
    check_c6be35123998_30 later := reached_later h le
example : ¬ check_c6be35123998_30 20251231 ∧ check_c6be35123998_30 20260101 := by
  unfold check_c6be35123998_30 reached
  decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文
第二十八条　本办法自2026年7月1日起施行。
施行日 · 「本办法自2026年7月1日起施行。」
-/
def check_39e9a4982da2_28 := reached 20260701
theorem rule_39e9a4982da2_28 (d : Nat) (h : check_39e9a4982da2_28 d) (later : Nat) (le : d ≤ later) :
    check_39e9a4982da2_28 later := reached_later h le
example : ¬ check_39e9a4982da2_28 20260630 ∧ check_39e9a4982da2_28 20260701 := by
  unfold check_39e9a4982da2_28 reached
  decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文
第十六条　妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护，禁止下列行为：
（一）通过广播、电视、报刊等媒体传播贬低损害妇女人格尊严的内容；
（二）在广告宣传、商业经营等活动中贬低损害妇女人格尊严；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私权；
（四）侮辱、诽谤妇女；
（五）其他侵犯妇女人格权益的行为。
禁止行为 · 「妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护，禁止下列行为：」
-/
def check_8c87335f528a_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8c87335f528a_16 (x1 x2 x3 x4 x5 : Bool) :
    check_8c87335f528a_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8c87335f528a_16, and_assoc]
example : (check_8c87335f528a_16 false false false false false, check_8c87335f528a_16 false false false false true, check_8c87335f528a_16 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文
第四十九条　本办法自2024年5月15日起施行。
施行日 · 「本办法自2024年5月15日起施行。」
-/
def check_8c87335f528a_49 := reached 20240515
theorem rule_8c87335f528a_49 (d : Nat) (h : check_8c87335f528a_49 d) (later : Nat) (le : d ≤ later) :
    check_8c87335f528a_49 later := reached_later h le
example : ¬ check_8c87335f528a_49 20240514 ∧ check_8c87335f528a_49 20240515 := by
  unfold check_8c87335f528a_49 reached
  decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第三十一条　本办法自2026年7月1日起施行。
施行日 · 「本办法自2026年7月1日起施行。」
-/
def check_9c33de8baf07_31 := reached 20260701
theorem rule_9c33de8baf07_31 (d : Nat) (h : check_9c33de8baf07_31 d) (later : Nat) (le : d ≤ later) :
    check_9c33de8baf07_31 later := reached_later h le
example : ¬ check_9c33de8baf07_31 20260630 ∧ check_9c33de8baf07_31 20260701 := by
  unfold check_9c33de8baf07_31 reached
  decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文
第二十九条　县级以上人民政府水行政主管部门或者其他有关部门及其工作人员，违反本办法规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不按照规定对水工程建设项目进行审核或者审批的；
（二）不按照规定核发取水许可证的；
（三）不按照规定征收水资源费的；
（四）玩忽职守、滥用职权、徇私舞弊的；
（五）其他不履行职责的。
任一情形 · 「县级以上人民政府水行政主管部门或者其他有关部门及其工作人员，违反本办法规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_76fa98a93921_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_76fa98a93921_29 (x1 x2 x3 x4 x5 : Bool) :
    check_76fa98a93921_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_76fa98a93921_29, and_assoc]
example : (check_76fa98a93921_29 false false false false false, check_76fa98a93921_29 false false false false true, check_76fa98a93921_29 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文
第三十条　违反本办法第十三条第二款规定，在水功能区从事不符合水功能区划的工程建设以及养殖、旅游、水上运动、餐饮等活动的，由县级以上人民政府生态环境主管部门责令其限期改正；逾期不改的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_76fa98a93921_30 := inBand 500000 5000000
theorem rule_76fa98a93921_30 (fen : Nat) :
    check_76fa98a93921_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_76fa98a93921_30 499999, check_76fa98a93921_30 500000, check_76fa98a93921_30 5000000, check_76fa98a93921_30 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文
第三十一条　违反本办法第十五条第三款规定，在地下水禁止开采地区新建、改建、扩建取用地下水建设项目的，由县级以上人民政府水行政主管部门责令其停止违法行为，限期拆除，有违法所得的，没收违法所得，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_76fa98a93921_31 := inBand 2000000 10000000
theorem rule_76fa98a93921_31 (fen : Nat) :
    check_76fa98a93921_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_76fa98a93921_31 1999999, check_76fa98a93921_31 2000000, check_76fa98a93921_31 10000000, check_76fa98a93921_31 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文
第三十二条　违反本办法第二十三条规定，未在取水口安装经法定检验机构检定合格的取水计量器具的，由县级以上人民政府水行政主管部门给予警告，责令其限期改正；逾期不改的，处一千元以上二万元以下的罚款。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_76fa98a93921_32 := inBand 100000 2000000
theorem rule_76fa98a93921_32 (fen : Nat) :
    check_76fa98a93921_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_76fa98a93921_32 99999, check_76fa98a93921_32 100000, check_76fa98a93921_32 2000000, check_76fa98a93921_32 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文
第十一条　经营烟草制品零售业务的，应当依法向县级烟草专卖行政主管部门申请领取烟草专卖零售许可证。申请烟草专卖零售许可证，应当具备下列条件：
（一）有与经营烟草制品零售业务相适应的资金；
（二）有固定的经营场所；
（三）符合烟草制品零售点合理布局的要求；
（四）国务院烟草专卖行政主管部门规定的其他条件。
全部条件 · 「申请烟草专卖零售许可证，应当具备下列条件：」
-/
def check_ed63417f03ac_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ed63417f03ac_11 (x1 x2 x3 x4 : Bool) :
    check_ed63417f03ac_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ed63417f03ac_11, and_assoc]
example : (check_ed63417f03ac_11 true true true true, check_ed63417f03ac_11 true true true false, check_ed63417f03ac_11 false true true true) =
    (true, false, false) := by decide

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文
第十八条　烟草专卖品的运输实行准运证制度。跨县级以上行政区域运输烟草专卖品的，应当按照规定办理准运证；无准运证的，任何单位和个人不得运输。
有下列情形之一的，为无烟草专卖品准运证运输烟草专卖品：
（一）超过烟草专卖品准运证规定的数量和范围运输烟草专卖品的；
（二）使用过期、涂改、复印的烟草专卖品准运证的；
（三）无烟草专卖品准运证又无法提供在当地购买的有效证明的；
（四）无烟草专卖品准运证运输烟草专卖品的其他行为。
任一情形 · 「有下列情形之一的，为无烟草专卖品准运证运输烟草专卖品：」
-/
def check_ed63417f03ac_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ed63417f03ac_18 (x1 x2 x3 x4 : Bool) :
    check_ed63417f03ac_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ed63417f03ac_18, and_assoc]
example : (check_ed63417f03ac_18 false false false false, check_ed63417f03ac_18 false false false true, check_ed63417f03ac_18 true false false false) =
    (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文
第三十条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_ed63417f03ac_30 := reached 20260501
theorem rule_ed63417f03ac_30 (d : Nat) (h : check_ed63417f03ac_30 d) (later : Nat) (le : d ≤ later) :
    check_ed63417f03ac_30 later := reached_later h le
example : ¬ check_ed63417f03ac_30 20260430 ∧ check_ed63417f03ac_30 20260501 := by
  unfold check_ed63417f03ac_30 reached
  decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文
第十一条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_e270f298d61e_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e270f298d61e_11 (x1 x2 x3 x4 : Bool) :
    check_e270f298d61e_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e270f298d61e_11, and_assoc]
example : (check_e270f298d61e_11 false false false false, check_e270f298d61e_11 false false false true, check_e270f298d61e_11 true false false false) =
    (false, true, true) := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文
第十三条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知之日起3日内，向同级人民政府申请复议，人民政府应当在接到申请复议书之日起3日内作出决定。
复议决定书，应当同时送交原提出申请集会、游行、示威的负责人和作出决定的主管机关。
日数余量 · 「自接到决定通知之日起3日内」
-/
def check_e270f298d61e_13 := remaining .day 3
theorem rule_e270f298d61e_13 (used : Nat) :
    (∃ r : Int, check_e270f298d61e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e270f298d61e_13 .day 2, check_e270f298d61e_13 .day 3, check_e270f298d61e_13 .day 4, check_e270f298d61e_13 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文
第二十三条　举行集会、游行、示威，有下列情形之一的，公安机关依照治安管理处罚的有关规定予以处罚：
（一）未依法申请或者申请未获许可的；
（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行，不听制止的。
任一情形 · 「举行集会、游行、示威，有下列情形之一的，公安机关依照治安管理处罚的有关规定予以处罚：」
-/
def check_e270f298d61e_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e270f298d61e_23 (x1 x2 : Bool) :
    check_e270f298d61e_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e270f298d61e_23]
example : (check_e270f298d61e_23 false false, check_e270f298d61e_23 false true, check_e270f298d61e_23 true false) =
    (false, true, true) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文
第四十六条　违反本条例，有下列情形之一的，由县级以上人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工代表大会和其他形式依法行使民主权利；
（二）非法撤销、合并工会组织的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理；
（四）无正当理由拒绝进行平等协商的；
（五）拒不缴纳工会经费。
任一情形 · 「违反本条例，有下列情形之一的，由县级以上人民政府责令改正，依法处理：」
-/
def check_43176c0f8570_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43176c0f8570_46 (x1 x2 x3 x4 x5 : Bool) :
    check_43176c0f8570_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43176c0f8570_46, and_assoc]
example : (check_43176c0f8570_46 false false false false false, check_43176c0f8570_46 false false false false true, check_43176c0f8570_46 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文
第四十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_43176c0f8570_48 := reached 20260101
theorem rule_43176c0f8570_48 (d : Nat) (h : check_43176c0f8570_48 d) (later : Nat) (le : d ≤ later) :
    check_43176c0f8570_48 later := reached_later h le
example : ¬ check_43176c0f8570_48 20251231 ∧ check_43176c0f8570_48 20260101 := by
  unfold check_43176c0f8570_48 reached
  decide

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文
第十一条　社会保险行政部门收到工伤认定申请后，应当在15日内对申请人提交的材料进行审核，材料完整的，作出受理或者不予受理的决定；材料不完整的，应当以书面形式一次性告知申请人需要补正的全部材料。
工伤认定申请人提交的申请材料符合要求，属于社会保险行政部门管辖范围且在受理时限内的，社会保险行政部门应当受理。
社会保险行政部门决定受理的，应当出具工伤认定申请受理决定书；决定不予受理的，应当出具工伤认定申请不予受理决定书。
日数余量 · 「15日内」
-/
def check_7494040a8b7c_11 := remaining .day 15
theorem rule_7494040a8b7c_11 (used : Nat) :
    (∃ r : Int, check_7494040a8b7c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7494040a8b7c_11 .day 14, check_7494040a8b7c_11 .day 15, check_7494040a8b7c_11 .day 16, check_7494040a8b7c_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文
第十三条　社会保险行政部门受理工伤认定申请后，作出工伤认定决定需要以司法机关或者有关行政主管部门的结论为依据的，在司法机关或者有关行政主管部门尚未作出结论期间，作出工伤认定决定的时限中止，并书面通知申请人。中止情形消除后，经当事人申请，社会保险行政部门应当在3日内恢复工伤认定程序。
日数余量 · 「3日内」
-/
def check_7494040a8b7c_13 := remaining .day 3
theorem rule_7494040a8b7c_13 (used : Nat) :
    (∃ r : Int, check_7494040a8b7c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7494040a8b7c_13 .day 2, check_7494040a8b7c_13 .day 3, check_7494040a8b7c_13 .day 4, check_7494040a8b7c_13 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文
第十八条　职工因工作遭受事故伤害或者患职业病进行治疗，享受工伤医疗待遇。
职工治疗工伤应当在签订服务协议的医疗机构就医。情况紧急到就近医疗机构急救的，应当在急救医疗机构出具伤情稳定证明后5日内转往协议医疗机构就医。
日数余量 · 「5日内」
-/
def check_7494040a8b7c_18 := remaining .day 5
theorem rule_7494040a8b7c_18 (used : Nat) :
    (∃ r : Int, check_7494040a8b7c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7494040a8b7c_18 .day 4, check_7494040a8b7c_18 .day 5, check_7494040a8b7c_18 .day 6, check_7494040a8b7c_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文
第十九条　用人单位、工伤职工或者其近亲属向经办机构申请工伤待遇的，经办机构应当在收到申请之日起15日内，按照规定核定工伤保险待遇，并以书面形式通知用人单位、工伤职工或者其近亲属。
日数余量 · 「15日内」
-/
def check_7494040a8b7c_19 := remaining .day 15
theorem rule_7494040a8b7c_19 (used : Nat) :
    (∃ r : Int, check_7494040a8b7c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7494040a8b7c_19 .day 14, check_7494040a8b7c_19 .day 15, check_7494040a8b7c_19 .day 16, check_7494040a8b7c_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第十四条　申请特许经营的法人或者其他组织，应当具备下列条件：
（一）依法注册并具有相应的从业能力；
（二）良好的银行资信和财务状况及相应的偿债能力；
（三）相应的注册资本、经营资金、设备、设施；
（四）技术、经营负责人具有相应从业经历和业绩，关键岗位人员具有相应的从业能力；
（五）可行的经营方案；
（六）法律、法规规定的其他条件。
全部条件 · 「申请特许经营的法人或者其他组织，应当具备下列条件：」
-/
def check_68dfe638cb55_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_68dfe638cb55_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_68dfe638cb55_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_68dfe638cb55_14, and_assoc]
example : (check_68dfe638cb55_14 true true true true true true, check_68dfe638cb55_14 true true true true true false, check_68dfe638cb55_14 false true true true true true) =
    (true, false, false) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第十六条　特许经营权授权主体依照相关法律、法规的规定不能确定特许经营者的，可以采取符合国家规定的其他方式确定特许经营者，但是特许经营项目所涉及的土建工程及重要设备应当按照招标投标的法律、法规执行。特许经营权授权主体应当向社会公示特许经营项目和特许经营者的基本情况，公示20个工作日后，与特许经营者签订特许经营协议。所签订的特许经营协议应当在30个工作日内报上级主管部门和省建设行政主管部门备案。
工作日数余量 · 「30个工作日内」
-/
def check_68dfe638cb55_16 := remaining .workday 30
theorem rule_68dfe638cb55_16 (used : Nat) :
    (∃ r : Int, check_68dfe638cb55_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_68dfe638cb55_16 .workday 29, check_68dfe638cb55_16 .workday 30, check_68dfe638cb55_16 .workday 31, check_68dfe638cb55_16 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第二十六条　特许经营者在经营期间不得有下列行为：
（一）转借、出租、涂改、伪造特许经营许可证；
（二）转让、出租特许经营权或者以承包经营、挂靠等方式变相转让特许经营权；
（三）擅自将所经营的市政公用设施进行处置或者抵押；
（四）未经授权或者超越特许经营协议约定范围，从事特许经营；
（五）擅自调整市政公共产品、公共服务价格或者收费标准；
（六）擅自停业、歇业；
（七）不按照有关标准、规范从事特许经营活动；
（八）不履行普遍服务义务或者不履行养护、维修和更新义务，危及公共利益或者公共安全；
（九）其他违法或者违反特许经营协议的经营活动。
禁止行为 · 「特许经营者在经营期间不得有下列行为：」
-/
def check_68dfe638cb55_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_68dfe638cb55_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_68dfe638cb55_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_68dfe638cb55_26, and_assoc]
example : (check_68dfe638cb55_26 false false false false false false false false false, check_68dfe638cb55_26 false false false false false false false false true, check_68dfe638cb55_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第二十九条　有市政公用事业事权的人民政府应当对市政公用事业特许经营活动实施监督，可以组织专家和公众代表对特许经营者进行评议，接受单位、个人的投诉、举报。
有市政公用事业事权的人民政府及其市政公用事业主管部门在收到单位、个人的投诉、举报后，应当在10个工作日内处理完毕，并书面答复实名投诉者、举报者，情况复杂的，可以延长至30个工作日。
工作日数余量 · 「10个工作日内」
-/
def check_68dfe638cb55_29 := remaining .workday 10
theorem rule_68dfe638cb55_29 (used : Nat) :
    (∃ r : Int, check_68dfe638cb55_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_68dfe638cb55_29 .workday 9, check_68dfe638cb55_29 .workday 10, check_68dfe638cb55_29 .workday 11, check_68dfe638cb55_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文
第三十一条　违反本条例有下列行为之一的，由县级以上人民政府广播电视行政管理部门责令其停止违法行为，追究单位负责人员和直接责任人员的责任，视情节轻重分别处以警告、没收违法所得，并可处以1000元以上5000元以下罚款，直至暂扣或者依法吊销许可证件。
（一）未经批准设立广播电视台（站）的；
（二）广播电视工程未经验收或者验收不合格投入使用的；
（三）未经批准使用或者变更广播电视台（站）呼号、频率、台址、功率、天线高度、天线程式的；
（四）转让广播电台、电视台许可证，出租频率和播出时段的；
（五）广播电视台（站）随意停办的；
（六）广播电视发射台、转播台自行制作、播放节目的；
（七）侵占广播电视台（站）的频段、频率，干扰、影响广播电视信号的发射、传送的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_375899f30040_31 := inBand 100000 500000
theorem rule_375899f30040_31 (fen : Nat) :
    check_375899f30040_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_375899f30040_31 99999, check_375899f30040_31 100000, check_375899f30040_31 500000, check_375899f30040_31 500001) =
    (false, true, true, false) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第十六条　发包人不得有下列行为：
（一）迫使承包人以低于工程成本的价格竞标或者承包工程；
（二）肢解发包工程；
（三）擅自变更国家规定的建筑活动取费标准；
（四）任意压缩合理建设工期；
（五）不按国家规定和合同约定支付工程款；
（六）政府投资工程以垫资为条件发包；
（七）法律、法规禁止的其他行为。
禁止行为 · 「发包人不得有下列行为：」
-/
def check_314e16b7b217_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_314e16b7b217_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_314e16b7b217_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_314e16b7b217_16, and_assoc]
example : (check_314e16b7b217_16 false false false false false false false, check_314e16b7b217_16 false false false false false false true, check_314e16b7b217_16 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
