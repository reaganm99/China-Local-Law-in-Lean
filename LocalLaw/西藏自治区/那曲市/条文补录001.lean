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

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文
第五十九条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送自治区人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_ad4a4313dbf9_59 := remaining .day 15
theorem rule_ad4a4313dbf9_59 (used : Nat) :
    (∃ r : Int, check_ad4a4313dbf9_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ad4a4313dbf9_59 .day 14, check_ad4a4313dbf9_59 .day 15, check_ad4a4313dbf9_59 .day 16, check_ad4a4313dbf9_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文
第七十三条　市人民政府、市监察委员会、市中级人民法院、市人民检察院和各县（区）人民代表大会及其常务委员会制定的规范性文件，应当在公布后的三十日内按照有关规定报市人民代表大会常务委员会备案。
市人民代表大会专门委员会、常务委员会工作机构可以对报备的规范性文件进行主动审查，并可以根据需要，对报备的规范性文件进行专项审查。
日数余量 · 「三十日内」
-/
def check_ad4a4313dbf9_73 := remaining .day 30
theorem rule_ad4a4313dbf9_73 (used : Nat) :
    (∃ r : Int, check_ad4a4313dbf9_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ad4a4313dbf9_73 .day 29, check_ad4a4313dbf9_73 .day 30, check_ad4a4313dbf9_73 .day 31, check_ad4a4313dbf9_73 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第三十九条　任何单位和个人应当维护城市环境卫生，不得有下列行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖、包装袋（盒）等废弃物；
（二）随意倾倒污水、粪便等；
（三）随意倾倒、抛撒或者堆放城市生活垃圾；
（四）向城市河流、湖泊等公共水域内排放污水、倾倒垃圾及废弃物；
（五）随意丢弃动物尸体；
（六）焚烧生活垃圾或者其他废弃物；
（七）其他可能影响市容环境卫生的行为。
禁止行为 · 「任何单位和个人应当维护城市环境卫生，不得有下列行为：」
-/
def check_758078a36296_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_758078a36296_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_758078a36296_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_758078a36296_39, and_assoc]
example : (check_758078a36296_39 false false false false false false false, check_758078a36296_39 false false false false false false true, check_758078a36296_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第四十九条　市、县（区）人民政府市容和环境卫生主管部门应当加强对市容和环境卫生的日常监督管理，提高监督管理水平，并主动接受社会监督。
市容和环境卫生主管部门应当向社会公布举报电话、电子邮箱或者微信、微博等公众举报平台，并及时调查处理举报事项。对不属于本部门职责范围内的，应当及时移送有关部门处理。调查处理情况应当在五个工作日内向举报人答复。
工作日数余量 · 「五个工作日内」
-/
def check_758078a36296_49 := remaining .workday 5
theorem rule_758078a36296_49 (used : Nat) :
    (∃ r : Int, check_758078a36296_49 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_758078a36296_49 .workday 4, check_758078a36296_49 .workday 5, check_758078a36296_49 .workday 6, check_758078a36296_49 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第五十三条　违反本条例第二十条、第二十三条规定，擅自在街道两侧和公共场地范围内堆放物料、搭建建（构）筑物或者其他设施的，或者未经市容和环境卫生主管部门同意，擅自设置大型户外广告影响市容的，由市容和环境卫生主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_758078a36296_53 := inBand 50000 100000
theorem rule_758078a36296_53 (fen : Nat) :
    check_758078a36296_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_758078a36296_53 49999, check_758078a36296_53 50000, check_758078a36296_53 100000, check_758078a36296_53 100001) =
    (false, true, true, false) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第五十七条　违反本条例第四十一条规定，宠物饲养者未及时清除宠物在公共场所产生的粪便的，由市容和环境卫生主管部门责令改正；拒不改正的，给予警告，可以并处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_758078a36296_57 := inBand 2000 20000
theorem rule_758078a36296_57 (fen : Nat) :
    check_758078a36296_57 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_758078a36296_57 1999, check_758078a36296_57 2000, check_758078a36296_57 20000, check_758078a36296_57 20001) =
    (false, true, true, false) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第六十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_758078a36296_62 := reached 20240501
theorem rule_758078a36296_62 (d : Nat) (h : check_758078a36296_62 d) (later : Nat) (le : d ≤ later) :
    check_758078a36296_62 later := reached_later h le
example : ¬ check_758078a36296_62 20240430 ∧ check_758078a36296_62 20240501 := by
  unfold check_758078a36296_62 reached
  decide

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文
第三十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_5972f075a288_38 := reached 20250501
theorem rule_5972f075a288_38 (d : Nat) (h : check_5972f075a288_38 d) (later : Nat) (le : d ≤ later) :
    check_5972f075a288_38 later := reached_later h le
example : ¬ check_5972f075a288_38 20250430 ∧ check_5972f075a288_38 20250501 := by
  unfold check_5972f075a288_38 reached
  decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文
第十八条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
（二）倾倒、堆放、贮存工业固体废物、生活垃圾、建筑垃圾、危险废物等可能污染水体的废弃物；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_fad54f77c27e_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fad54f77c27e_18 (x1 x2 x3 : Bool) :
    check_fad54f77c27e_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fad54f77c27e_18, and_assoc]
example : (check_fad54f77c27e_18 false false false, check_fad54f77c27e_18 false false true, check_fad54f77c27e_18 true false false) =
    (false, true, true) := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文
第三十三条　违反本条例规定，涂改、损毁、擅自移动饮用水水源保护区和保护范围的地理界标、警示标志、隔离设施、监控设施的，由生态环境主管部门责令恢复原状，对单位处二万元以上五万元以下罚款，对个人处二千元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_fad54f77c27e_33 := inBand 2000000 5000000
theorem rule_fad54f77c27e_33 (fen : Nat) :
    check_fad54f77c27e_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fad54f77c27e_33 1999999, check_fad54f77c27e_33 2000000, check_fad54f77c27e_33 5000000, check_fad54f77c27e_33 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
