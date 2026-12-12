import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文
第三十四条　市人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起三十日内由常务委员会报请省人民代表大会常务委员会批准，未经批准，不得施行。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff80808175265dd40176a798df40268c := remaining .day 30
theorem rule_ff80808175265dd40176a798df40268c (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176a798df40268c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd40176a798df40268c .day 29, left_ff80808175265dd40176a798df40268c .day 30, left_ff80808175265dd40176a798df40268c .day 31, left_ff80808175265dd40176a798df40268c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文
第二十七条　违反本条例第十六条第一款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由娄底市人民政府生态环境部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第十六条第二款规定，使用不符合国家规定的燃煤锅炉的，由娄底市人民政府生态环境部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819aedd494019b4a6e681a20bc := inBand 2000000 20000000
theorem rule_ff8081819aedd494019b4a6e681a20bc (fen : Nat) :
    fine_ff8081819aedd494019b4a6e681a20bc fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819aedd494019b4a6e681a20bc 1999999, fine_ff8081819aedd494019b4a6e681a20bc 2000000, fine_ff8081819aedd494019b4a6e681a20bc 20000000, fine_ff8081819aedd494019b4a6e681a20bc 20000001) =
    (false, true, true, false) := by decide

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文
第十二条　家禽应当圈养，不得放养。
畜禽散养设施应当合理选址，不得在水源保护区、河湖管理范围、村内主要道路两侧等区域搭建栏舍。
畜禽散养较多的单位或者个人应当配套建设粪污贮存处理设施，不得直接排放粪污。配套建设畜禽粪污贮存处理设施的畜禽散养数量标准由市人民政府根据实际情况制定。
违反第三款规定，未配套建设畜禽粪污贮存处理设施，直接排放畜禽粪污，破坏环境卫生的，由市人民政府生态环境主管部门或者其派出机构责令限期改正，逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181a1cf000801a1f316b5653f54 := inBand 500000 2000000
theorem rule_ff808181a1cf000801a1f316b5653f54 (fen : Nat) :
    fine_ff808181a1cf000801a1f316b5653f54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a1cf000801a1f316b5653f54 499999, fine_ff808181a1cf000801a1f316b5653f54 500000, fine_ff808181a1cf000801a1f316b5653f54 2000000, fine_ff808181a1cf000801a1f316b5653f54 2000001) =
    (false, true, true, false) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文
第十九条　申请人取得住房建设批准文件后，应当申请定位放线。乡（镇）人民政府应当自收到申请之日起五个工作日内，会同村民委员会到现场免费定位放线。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff808181a1cf000801a1f3173e5b3f55 := remaining .workday 5
theorem rule_ff808181a1cf000801a1f3173e5b3f55 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf000801a1f3173e5b3f55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181a1cf000801a1f3173e5b3f55 .workday 4, left_ff808181a1cf000801a1f3173e5b3f55 .workday 5, left_ff808181a1cf000801a1f3173e5b3f55 .workday 6, left_ff808181a1cf000801a1f3173e5b3f55 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文
第八条　森林公园总体规划的编制、修改应当以新化县国土空间总体规划和生态环境保护规划为依据，与旅游发展等专项规划相衔接。
森林公园专项规划和详细规划应当符合总体规划要求。
森林公园毗邻的乡（镇）规划和村庄规划应当与森林公园总体规划相协调。编制或者修改森林公园毗邻的乡（镇）规划和村庄规划时，有关部门应当书面征求森林公园管理机构意见；森林公园管理机构应当自收到征求意见函之日起五个工作日内予以书面答复。
森林公园总体规划、专项规划和详细规划应当向社会公布，未经法定程序不得修改或者变更。
期限余量 · 「自收到征求意见函之日起五个工作日内」
-/
def left_ff808181a1cf000801a1f31509ea3f3b := remaining .workday 5
theorem rule_ff808181a1cf000801a1f31509ea3f3b (used : Nat) :
    (∃ r : Int, left_ff808181a1cf000801a1f31509ea3f3b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181a1cf000801a1f31509ea3f3b .workday 4, left_ff808181a1cf000801a1f31509ea3f3b .workday 5, left_ff808181a1cf000801a1f31509ea3f3b .workday 6, left_ff808181a1cf000801a1f31509ea3f3b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文
第四十一条　违反本条例第二十六条第七项规定的，在孙水河流域水域上经营餐饮业的，由市人民政府生态环境主管部门或者其有关派出机构责令停业；拒不停业的，由孙水河流域县级以上人民政府组织生态环境、水行政等主管部门没收专门用于经营餐饮业的设施、工具等财物，可以并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181a1cf04ce01a1f317931e19a3 := inBand 2000000 10000000
theorem rule_ff808181a1cf04ce01a1f317931e19a3 (fen : Nat) :
    fine_ff808181a1cf04ce01a1f317931e19a3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a1f317931e19a3 1999999, fine_ff808181a1cf04ce01a1f317931e19a3 2000000, fine_ff808181a1cf04ce01a1f317931e19a3 10000000, fine_ff808181a1cf04ce01a1f317931e19a3 10000001) =
    (false, true, true, false) := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文
第二十八条　违反本条例第二十二条第二款规定，互联网租赁车辆经营企业向社会投放共享交通工具未履行车辆停放管理职责，影响市容环境的，由城市管理行政执法部门责令限期清理，可以处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8081817d283644017d30e26dab161f := inBand 200000 500000
theorem rule_ff8081817d283644017d30e26dab161f (fen : Nat) :
    fine_ff8081817d283644017d30e26dab161f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081817d283644017d30e26dab161f 199999, fine_ff8081817d283644017d30e26dab161f 200000, fine_ff8081817d283644017d30e26dab161f 500000, fine_ff8081817d283644017d30e26dab161f 500001) =
    (false, true, true, false) := by decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第十一条　符合相关规定条件的收费道路临时停车泊位经营者，应当遵守下列规定：
（一）在显著位置标明收费主体名称、收费依据、收费标准、准停车型、计费时段、监督投诉电话等内容；
（二）按照公示标准收费，并出具合法有效的收费凭证；
（三）法律法规关于停车设施管理的其他规定。
违反第一款规定的，由城市管理部门和公安机关交通管理部门按照职责权限，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款，其中违反价格管理规定的，由市场监管部门依照价格有关法律法规规定处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff80818188c8adb801890100ebb72178 := inBand 50000 100000
theorem rule_ff80818188c8adb801890100ebb72178 (fen : Nat) :
    fine_ff80818188c8adb801890100ebb72178 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818188c8adb801890100ebb72178 49999, fine_ff80818188c8adb801890100ebb72178 50000, fine_ff80818188c8adb801890100ebb72178 100000, fine_ff80818188c8adb801890100ebb72178 100001) =
    (false, true, true, false) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第三十八条　违反本条例第十七条规定，在湄江风景名胜区核心景区内新建、扩建居民住宅的，由湄江风景名胜区管理机构责令停止建设，限期自行拆除；新建、扩建宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护和管理无关的其他建筑物、构筑物的，由湄江风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1cf000801a1f31648dc3f48 := inBand 50000000 100000000
theorem rule_ff808181a1cf000801a1f31648dc3f48 (fen : Nat) :
    fine_ff808181a1cf000801a1f31648dc3f48 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff808181a1cf000801a1f31648dc3f48 49999999, fine_ff808181a1cf000801a1f31648dc3f48 50000000, fine_ff808181a1cf000801a1f31648dc3f48 100000000, fine_ff808181a1cf000801a1f31648dc3f48 100000001) =
    (false, true, true, false) := by decide

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文
第八条　违反本规定私自连接电线为电动汽车充电的，由消防救援机构予以警告，责令改正；拒不改正的，对经营性单位处二千元以上一万元以下罚款，对非经营性单位处五百元以上一千元以下罚款；对个人处一百元以上五百元以下罚款。
物业服务企业或者其他管理人无正当理由阻挠或者妨碍充电设施建设的，由城市管理部门予以警告，责令改正；拒不改正的，处二千元以上一万元以下罚款。
物业服务企业或者其他管理人对违反消防法律法规为电动汽车充电的行为未及时劝阻、制止或者报告的，由消防救援机构予以警告，责令改正，可以处二千元以上一万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181971b897301972026f44a1762 := inBand 10000 50000
theorem rule_ff808181971b897301972026f44a1762 (fen : Nat) :
    fine_ff808181971b897301972026f44a1762 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181971b897301972026f44a1762 9999, fine_ff808181971b897301972026f44a1762 10000, fine_ff808181971b897301972026f44a1762 50000, fine_ff808181971b897301972026f44a1762 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
