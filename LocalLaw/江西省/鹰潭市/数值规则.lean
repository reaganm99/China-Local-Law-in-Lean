import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文
第十七条　市、区（市）人民政府应当健全优化营商环境投诉、举报处理机制，建立快速处理渠道。受理投诉、举报的部门，应当在一个工作日内交由有关部门办理。承办投诉、举报的部门，应当在五个工作日内将办理情况向投诉、举报人反馈；情况复杂、处理难度大的，应当在十个工作日内反馈。
期限余量 · 「一个工作日内」
-/
def left_ff8081818d6d9371018d7310636510b3 := remaining .workday 1
theorem rule_ff8081818d6d9371018d7310636510b3 (used : Nat) :
    (∃ r : Int, left_ff8081818d6d9371018d7310636510b3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818d6d9371018d7310636510b3 .workday 0, left_ff8081818d6d9371018d7310636510b3 .workday 1, left_ff8081818d6d9371018d7310636510b3 .workday 2, left_ff8081818d6d9371018d7310636510b3 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文
第三十六条　违反本条例规定，在信江饮用水水源保护区、准保护区破坏草坪的，由水行政主管部门责令恢复原状，按照破坏的面积，处每平方米十元以上二十元以下的罚款。
罚款区间 · 「十元以上二十元以下的罚款」
-/
def fine_2c90e5ba688825240168a71fb06c0806 := inBand 1000 2000
theorem rule_2c90e5ba688825240168a71fb06c0806 (fen : Nat) :
    fine_2c90e5ba688825240168a71fb06c0806 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (fine_2c90e5ba688825240168a71fb06c0806 999, fine_2c90e5ba688825240168a71fb06c0806 1000, fine_2c90e5ba688825240168a71fb06c0806 2000, fine_2c90e5ba688825240168a71fb06c0806 2001) =
    (false, true, true, false) := by decide

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文
第二十条　违反本办法规定，运输建筑土方、工程渣土、建筑垃圾的车辆，未采用遮盖、密闭等措施防止产生扬尘及物料遗撒的，由城市管理主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081817b5e8b6b017b62cd5f250baa := inBand 200000 2000000
theorem rule_ff8081817b5e8b6b017b62cd5f250baa (fen : Nat) :
    fine_ff8081817b5e8b6b017b62cd5f250baa fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817b5e8b6b017b62cd5f250baa 199999, fine_ff8081817b5e8b6b017b62cd5f250baa 200000, fine_ff8081817b5e8b6b017b62cd5f250baa 2000000, fine_ff8081817b5e8b6b017b62cd5f250baa 2000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文
第十六条　违反本条例规定，在禁止销售烟花爆竹的区域或者地点内销售烟花爆竹的，由应急管理部门责令停止销售，处二万元以上十万元以下的罚款，并没收非法销售的物品及违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081817f420ac8017f42abe7431358 := inBand 2000000 10000000
theorem rule_ff8081817f420ac8017f42abe7431358 (fen : Nat) :
    fine_ff8081817f420ac8017f42abe7431358 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817f420ac8017f42abe7431358 1999999, fine_ff8081817f420ac8017f42abe7431358 2000000, fine_ff8081817f420ac8017f42abe7431358 10000000, fine_ff8081817f420ac8017f42abe7431358 10000001) =
    (false, true, true, false) := by decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文
第十八条　违反本办法第七条第一款规定，向耕地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成耕地污染的清淤底泥、尾矿、矿渣等的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，并可以将案件移送公安机关，对直接负责的主管人员和其他直接责任人员处五日以上十五日以下的拘留；有违法所得的，没收违法所得。
罚款区间 · 「五十万元以上二百万元以下的罚款」
-/
def fine_ff808181983198da01985ab043e67a7e := inBand 50000000 200000000
theorem rule_ff808181983198da01985ab043e67a7e (fen : Nat) :
    fine_ff808181983198da01985ab043e67a7e fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (fine_ff808181983198da01985ab043e67a7e 49999999, fine_ff808181983198da01985ab043e67a7e 50000000, fine_ff808181983198da01985ab043e67a7e 200000000, fine_ff808181983198da01985ab043e67a7e 200000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
