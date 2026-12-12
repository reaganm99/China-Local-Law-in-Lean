import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文
第十六条　传统村落保护发展规划经批准后，县级人民政府应当自批准之日起三十日内向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081819ff54ab801a08e78233e6d6e := remaining .day 30
theorem rule_ff8081819ff54ab801a08e78233e6d6e (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a08e78233e6d6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a08e78233e6d6e .day 29, left_ff8081819ff54ab801a08e78233e6d6e .day 30, left_ff8081819ff54ab801a08e78233e6d6e .day 31, left_ff8081819ff54ab801a08e78233e6d6e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文
第十六条　建设单位应当依照有关法律、法规的规定，通过招投标方式选聘物业服务人，签订前期物业服务合同。
物业服务人应当自前期物业服务合同签订之日起十五日内，将前期物业服务合同报送物业所在地的县、区人民政府物业管理主管部门和街道办事处、乡镇人民政府备案。
期限余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def left_ff80818198a7ecd40198f35f15fd08f8 := remaining .day 15
theorem rule_ff80818198a7ecd40198f35f15fd08f8 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198f35f15fd08f8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818198a7ecd40198f35f15fd08f8 .day 14, left_ff80818198a7ecd40198f35f15fd08f8 .day 15, left_ff80818198a7ecd40198f35f15fd08f8 .day 16, left_ff80818198a7ecd40198f35f15fd08f8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文
第三十三条　生产经营单位违反本条例第十四条第一款、第十六条规定的，由市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款，有违法所得的，并处没收违法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818ba42296018bb1b798e4534c := inBand 1000000 5000000
theorem rule_ff8081818ba42296018bb1b798e4534c (fen : Nat) :
    fine_ff8081818ba42296018bb1b798e4534c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818ba42296018bb1b798e4534c 999999, fine_ff8081818ba42296018bb1b798e4534c 1000000, fine_ff8081818ba42296018bb1b798e4534c 5000000, fine_ff8081818ba42296018bb1b798e4534c 5000001) =
    (false, true, true, false) := by decide

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文
第二十四条　停车场向社会提供停车收费服务的，经营者应当自领取营业执照之日起十五日内，向城市管理部门备案。
期限余量 · 「自领取营业执照之日起十五日内」
-/
def left_ff8081817fd9859b018050562b181968 := remaining .day 15
theorem rule_ff8081817fd9859b018050562b181968 (used : Nat) :
    (∃ r : Int, left_ff8081817fd9859b018050562b181968 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817fd9859b018050562b181968 .day 14, left_ff8081817fd9859b018050562b181968 .day 15, left_ff8081817fd9859b018050562b181968 .day 16, left_ff8081817fd9859b018050562b181968 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文
第四十一条　违反本条例第二十条规定的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a08e76ee536d60 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a08e76ee536d60 (fen : Nat) :
    fine_ff8081819ff54ab801a08e76ee536d60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e76ee536d60 199999, fine_ff8081819ff54ab801a08e76ee536d60 200000, fine_ff8081819ff54ab801a08e76ee536d60 2000000, fine_ff8081819ff54ab801a08e76ee536d60 2000001) =
    (false, true, true, false) := by decide

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文
第三十条　违反本条例第十六条第二款规定，建设单位未按照规定报送相关资料的，由排水主管部门责令限期改正；逾期未改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081818364d90301838353ab32599f := inBand 300000 3000000
theorem rule_ff8081818364d90301838353ab32599f (fen : Nat) :
    fine_ff8081818364d90301838353ab32599f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818364d90301838353ab32599f 299999, fine_ff8081818364d90301838353ab32599f 300000, fine_ff8081818364d90301838353ab32599f 3000000, fine_ff8081818364d90301838353ab32599f 3000001) =
    (false, true, true, false) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文
第三十四条　违反本条例第二十五条规定，擅自占用城市绿地的，由城市绿化行政主管部门责令恢复原状，处一万元以上三万元以下罚款；临时占用城市绿地期满未恢复原状的，由城市绿化行政主管部门责令限期恢复，逾期不恢复的，处每平方米一百元以上三百元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819150458d01919ba0f8ab30e9 := inBand 1000000 3000000
theorem rule_ff8081819150458d01919ba0f8ab30e9 (fen : Nat) :
    fine_ff8081819150458d01919ba0f8ab30e9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819150458d01919ba0f8ab30e9 999999, fine_ff8081819150458d01919ba0f8ab30e9 1000000, fine_ff8081819150458d01919ba0f8ab30e9 3000000, fine_ff8081819150458d01919ba0f8ab30e9 3000001) =
    (false, true, true, false) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文
第二十二条　违反本条例第十三条第二款规定，未按照整改通知书要求进行整改的，由公安机关交通管理部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_2c90e5b967fb05d301680bf7698b003b := inBand 500000 5000000
theorem rule_2c90e5b967fb05d301680bf7698b003b (fen : Nat) :
    fine_2c90e5b967fb05d301680bf7698b003b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5b967fb05d301680bf7698b003b 499999, fine_2c90e5b967fb05d301680bf7698b003b 500000, fine_2c90e5b967fb05d301680bf7698b003b 5000000, fine_2c90e5b967fb05d301680bf7698b003b 5000001) =
    (false, true, true, false) := by decide

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文
第三十四条　违反本条例第二十条第一款规定，未按照国家规定安装油气回收装置或者不正常使用的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
违反本条例第二十条第二款规定，无证（照）或者证照不齐建设经营加油站（点）的，由市、县（区）人民政府商务部门会同公安、住房城乡建设等部门依法取缔并拆除。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e75d2b556a3 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a08e75d2b556a3 (fen : Nat) :
    fine_ff8081819ff54a6401a08e75d2b556a3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e75d2b556a3 1999999, fine_ff8081819ff54a6401a08e75d2b556a3 2000000, fine_ff8081819ff54a6401a08e75d2b556a3 20000000, fine_ff8081819ff54a6401a08e75d2b556a3 20000001) =
    (false, true, true, false) := by decide

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文
第三十七条　实施政务服务好差评制度。好差评制度覆盖全部政务服务事项、全部评价对象、全部服务渠道。评价结果应当公开。
市、县、区政务服务部门应当建立差评调查核实、督促整改和反馈机制。对实名差评事项，政务服务部门应当在一个工作日内回访核实。对于情况清楚、诉求合理的事项，立即整改；对于情况复杂、一时难以解决的事项，限期整改。整改情况及时向申请人反馈。
政务服务管理部门应当对实名差评整改情况进行跟踪回访、监督检查。
期限余量 · 「一个工作日内」
-/
def left_ff808181857bbb76018594d384dd2c9a := remaining .workday 1
theorem rule_ff808181857bbb76018594d384dd2c9a (used : Nat) :
    (∃ r : Int, left_ff808181857bbb76018594d384dd2c9a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181857bbb76018594d384dd2c9a .workday 0, left_ff808181857bbb76018594d384dd2c9a .workday 1, left_ff808181857bbb76018594d384dd2c9a .workday 2, left_ff808181857bbb76018594d384dd2c9a .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文
第三十五条　违反本条例第九条第四项规定，在禁止吸烟的场所吸烟的，由卫生健康主管部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a08e77a80a6d66 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a08e77a80a6d66 (fen : Nat) :
    fine_ff8081819ff54ab801a08e77a80a6d66 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e77a80a6d66 4999, fine_ff8081819ff54ab801a08e77a80a6d66 5000, fine_ff8081819ff54ab801a08e77a80a6d66 20000, fine_ff8081819ff54ab801a08e77a80a6d66 20001) =
    (false, true, true, false) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文
第十九条　市、县（区）人民政府水行政主管部门应当自受理采砂申请之日起二十日内作出是否准予许可的决定。
对符合条件的，应当作出准予许可的决定，向申请人颁发河道采砂许可证；对不符合条件的，作出不予许可的决定并说明理由，书面告知申请人。
期限余量 · 「自受理采砂申请之日起二十日内」
-/
def left_ff8080816f8ed853016fa38c63f62635 := remaining .day 20
theorem rule_ff8080816f8ed853016fa38c63f62635 (used : Nat) :
    (∃ r : Int, left_ff8080816f8ed853016fa38c63f62635 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816f8ed853016fa38c63f62635 .day 19, left_ff8080816f8ed853016fa38c63f62635 .day 20, left_ff8080816f8ed853016fa38c63f62635 .day 21, left_ff8080816f8ed853016fa38c63f62635 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文
第三十六条　违反本条例第十八条规定的，由市、县（区）人民政府文化文物旅游主管部门给予警告，责令改正，可以并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081817bf35433017bf6ddf9c304b9 := inBand 50000 500000
theorem rule_ff8081817bf35433017bf6ddf9c304b9 (fen : Nat) :
    fine_ff8081817bf35433017bf6ddf9c304b9 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817bf35433017bf6ddf9c304b9 49999, fine_ff8081817bf35433017bf6ddf9c304b9 50000, fine_ff8081817bf35433017bf6ddf9c304b9 500000, fine_ff8081817bf35433017bf6ddf9c304b9 500001) =
    (false, true, true, false) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文
第三十三条　违反本条例第十五条第三项规定，放养畜禽的，由生态环境主管部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54a6401a08e767e1756a9 := inBand 10000 50000
theorem rule_ff8081819ff54a6401a08e767e1756a9 (fen : Nat) :
    fine_ff8081819ff54a6401a08e767e1756a9 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e767e1756a9 9999, fine_ff8081819ff54a6401a08e767e1756a9 10000, fine_ff8081819ff54a6401a08e767e1756a9 50000, fine_ff8081819ff54a6401a08e767e1756a9 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
