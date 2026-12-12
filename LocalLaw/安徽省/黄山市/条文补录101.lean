import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文
第十七条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_22728c35aecf_17 := moreThanHalf
theorem rule_22728c35aecf_17 (total yes : Nat) :
    check_22728c35aecf_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_22728c35aecf_17 6 3, check_22728c35aecf_17 6 4, check_22728c35aecf_17 5 3, check_22728c35aecf_17 5 6, check_22728c35aecf_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文
第二十条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_22728c35aecf_20 := moreThanHalf
theorem rule_22728c35aecf_20 (total yes : Nat) :
    check_22728c35aecf_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_22728c35aecf_20 6 3, check_22728c35aecf_20 6 4, check_22728c35aecf_20 5 3, check_22728c35aecf_20 5 6, check_22728c35aecf_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文
第三十一条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_22728c35aecf_31 := moreThanHalf
theorem rule_22728c35aecf_31 (total yes : Nat) :
    check_22728c35aecf_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_22728c35aecf_31 6 3, check_22728c35aecf_31 6 4, check_22728c35aecf_31 5 3, check_22728c35aecf_31 5 6, check_22728c35aecf_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第三十一条　违反本条例第十四条、第十五条规定，个人养犬超过限养数量或者违法饲养烈性犬的，由城市管理部门责令改正；拒不改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_1697c28ebab5_31 := ceilingMet 50000
theorem rule_1697c28ebab5_31 (actual : Nat) : check_1697c28ebab5_31 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_1697c28ebab5_31 49999, check_1697c28ebab5_31 50000, check_1697c28ebab5_31 50001) = (true, true, false) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第三十二条　违反本条例第十四条第三款规定，从事犬类经营性养殖活动的，由公安部门予以取缔，没收违法所得，并处违法所得三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_1697c28ebab5_32 := scaledBand 3 5
theorem rule_1697c28ebab5_32 (base paid : Nat) :
    check_1697c28ebab5_32 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_1697c28ebab5_32 101 302, check_1697c28ebab5_32 101 303, check_1697c28ebab5_32 101 505, check_1697c28ebab5_32 101 506, check_1697c28ebab5_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文
第二十四条　违反本条例第十二条规定，餐饮经营者设置最低消费额，或者以包间费、开瓶费等方式变相设置最低消费额的，由市场监督管理部门责令改正，有违法所得的，可以处以违法所得一倍以上三倍以下罚款；没有违法所得的，可以处以五千元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_68630ddc37b0_24 := scaledBand 1 3
theorem rule_68630ddc37b0_24 (base paid : Nat) :
    check_68630ddc37b0_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_68630ddc37b0_24 101 100, check_68630ddc37b0_24 101 101, check_68630ddc37b0_24 101 303, check_68630ddc37b0_24 101 304, check_68630ddc37b0_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文
第二十一条　民宿经营应当符合以下治安管理、公共卫生、食品安全、环境保护等基本要求：
（一）安装公安部门认证的治安管理软件或者治安管理信息系统，配备必要的防盗、视频监控等安全技术防范设施，视频监控资料保存期限不少于三十日并保证不被删改、传播或者非法使用；
（二）民宿应当加强卫生管理，保持环境卫生整洁，公共用品用具要一客一换一消毒，一次性用品用具要一客一换；直接为顾客服务的人员应当持有效健康证明；
（三）民宿兼营食品销售和餐饮服务的，应当遵守食品安全相关法律、法规、规章以及食品安全相关标准的规定，规范经营，保证食品安全，并做到厉行节约、反对浪费；
（四）民宿的污水应当排入集中污水处理设施，无集中污水处理设施的，按照规定配套建设符合标准的污水收集处理设施；提供餐饮服务的，应当配套油烟净化处理设施，油烟排放符合饮食业相关标准。
数量下限 · 「不少于三十日」
-/
def check_2b9aee0fd7bf_21 := floorMet 30
theorem rule_2b9aee0fd7bf_21 (actual : Nat) : check_2b9aee0fd7bf_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2b9aee0fd7bf_21 29, check_2b9aee0fd7bf_21 30, check_2b9aee0fd7bf_21 31) = (false, true, true) := by decide

end LocalLaw.Supplement
