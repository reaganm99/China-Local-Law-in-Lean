import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文
第十四条　自建供水设施因特殊情况确需与公共供水设施连接的，建设单位或者设施所有权人应当向供水企业提出连接申请，供水企业应当自收到申请之日起十个工作日内作出书面答复。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_4028abcc61277793016127e0a92b1f88 := remaining .workday 10
theorem rule_4028abcc61277793016127e0a92b1f88 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e0a92b1f88 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127e0a92b1f88 .workday 9, left_4028abcc61277793016127e0a92b1f88 .workday 10, left_4028abcc61277793016127e0a92b1f88 .workday 11, left_4028abcc61277793016127e0a92b1f88 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文
第二十四条　公共停车场、专用停车场、临时停车场的经营者或者管理者应当在取得营业执照后二十个工作日内向市公安机关交通管理部门办理备案手续。办理停车场备案手续应当提交停车场经营者或者管理者的营业执照、经营地址、平面示意图和方位图以及停车位类型、数量等资料。
停车场经营者或者管理者可以通过停车信息综合服务平台办理备案，报送资料规范、齐全的，市公安机关交通管理部门应当出具备案证明；报送资料不规范、不齐全的，应当一次性告知需要补正的材料。
本条例施行前已投入使用的停车场，其经营者或者管理者应当在本条例施行之日起三个月内办理备案。
停车场备案信息发生变更的，停车场经营者或者管理者应当自信息变更之日起三十日内变更备案信息。
期限余量 · 「自信息变更之日起三十日内」
-/
def left_ff808081736bb19d01741ee8f55d6fdb := remaining .day 30
theorem rule_ff808081736bb19d01741ee8f55d6fdb (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01741ee8f55d6fdb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d01741ee8f55d6fdb .day 29, left_ff808081736bb19d01741ee8f55d6fdb .day 30, left_ff808081736bb19d01741ee8f55d6fdb .day 31, left_ff808081736bb19d01741ee8f55d6fdb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文
第二十六条　违反本条例第十条第二款规定，未按照危险废物贮存污染控制标准的要求包装工业危险废物的，由生态环境主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181a1cf04ce01a20b802c406cfa := inBand 1000000 3000000
theorem rule_ff808181a1cf04ce01a20b802c406cfa (fen : Nat) :
    fine_ff808181a1cf04ce01a20b802c406cfa fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20b802c406cfa 999999, fine_ff808181a1cf04ce01a20b802c406cfa 1000000, fine_ff808181a1cf04ce01a20b802c406cfa 3000000, fine_ff808181a1cf04ce01a20b802c406cfa 3000001) =
    (false, true, true, false) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文
第三十五条　违反本条例第十八条第二款的规定，未及时清理因栽培、整修或者其他作业留下的渣土、枝叶的，由城市管理和综合执法部门责令改正，可以处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff808081736ba7420174105ca1605c88 := inBand 10000 100000
theorem rule_ff808081736ba7420174105ca1605c88 (fen : Nat) :
    fine_ff808081736ba7420174105ca1605c88 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808081736ba7420174105ca1605c88 9999, fine_ff808081736ba7420174105ca1605c88 10000, fine_ff808081736ba7420174105ca1605c88 100000, fine_ff808081736ba7420174105ca1605c88 100001) =
    (false, true, true, false) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文
第三十七条　违反本条例第二十二条第四款的规定，建设单位未进行公共排水管道内窥检测或者检测不合格组织验收的，由建设工程主管部门按照职责责令限期改正；逾期未改正的，由市排水主管部门处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff808181a1cf04ce01a20b83bbe26d4f := inBand 5000000 20000000
theorem rule_ff808181a1cf04ce01a20b83bbe26d4f (fen : Nat) :
    fine_ff808181a1cf04ce01a20b83bbe26d4f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20b83bbe26d4f 4999999, fine_ff808181a1cf04ce01a20b83bbe26d4f 5000000, fine_ff808181a1cf04ce01a20b83bbe26d4f 20000000, fine_ff808181a1cf04ce01a20b83bbe26d4f 20000001) =
    (false, true, true, false) := by decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文
第四十四条　违反本条例第十八条第二款规定，畜禽养殖场、规模化养殖户、屠宰场未采取有效措施造成水环境污染的，由市生态环境主管部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a1cf065401a20b892c716968 := inBand 1000000 5000000
theorem rule_ff808181a1cf065401a20b892c716968 (fen : Nat) :
    fine_ff808181a1cf065401a20b892c716968 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b892c716968 999999, fine_ff808181a1cf065401a20b892c716968 1000000, fine_ff808181a1cf065401a20b892c716968 5000000, fine_ff808181a1cf065401a20b892c716968 5000001) =
    (false, true, true, false) := by decide

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文
第十六条　电力设施保护区内的城镇绿化树、公路行道树的管理单位应当对林木定期修剪，保证林木的自然生长高度与架空电力线路等电力设施之间的距离符合安全要求。
供电设施产权人发现城镇绿化树、公路行道树与架空电力线路等电力设施之间的距离不符合安全规定的，应当及时通知管理单位修剪。管理单位自收到通知之日起三日内应当修剪；逾期不修剪的，供电设施产权人可以依法予以修剪或者砍伐，并不予补偿。
期限余量 · 「自收到通知之日起三日内」
-/
def left_4028abcc612777930161282a78a06d63 := remaining .day 3
theorem rule_4028abcc612777930161282a78a06d63 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282a78a06d63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161282a78a06d63 .day 2, left_4028abcc612777930161282a78a06d63 .day 3, left_4028abcc612777930161282a78a06d63 .day 4, left_4028abcc612777930161282a78a06d63 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
