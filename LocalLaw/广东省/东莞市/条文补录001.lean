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

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文
第六十一条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_1b25e04c884f_61 := reached 20240301
theorem rule_1b25e04c884f_61 (d : Nat) (h : check_1b25e04c884f_61 d) (later : Nat) (le : d ≤ later) :
    check_1b25e04c884f_61 later := reached_later h le
example : ¬ check_1b25e04c884f_61 20240229 ∧ check_1b25e04c884f_61 20240301 := by
  unfold check_1b25e04c884f_61 reached
  decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第十二条　养犬登记机构自收齐养犬登记资料之日起十个工作日内，为犬只编制全市唯一序列号，免费植入犬只电子身份标识，并发放智能犬牌。
禁止伪造、变造或者买卖犬只电子身份标识和智能犬牌，禁止买卖或者使用伪造、变造的犬只电子身份标识和智能犬牌。
工作日数余量 · 「自收齐养犬登记资料之日起十个工作日内」
-/
def check_f7977615917f_12 := remaining .workday 10
theorem rule_f7977615917f_12 (used : Nat) :
    (∃ r : Int, check_f7977615917f_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f7977615917f_12 .workday 9, check_f7977615917f_12 .workday 10, check_f7977615917f_12 .workday 11, check_f7977615917f_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第十三条　有下列情形之一的，养犬人应当在变更之日起三十日内，更新登记信息：
（一）将犬只出售或者赠与他人，养犬人发生变更的；
（二）养犬人放弃饲养犬只，送犬只收治场所收治的；
（三）养犬人的住所地址、联系方式等信息发生变更的。
任一情形 · 「有下列情形之一的，养犬人应当在变更之日起三十日内，更新登记信息：」
-/
def check_f7977615917f_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f7977615917f_13 (x1 x2 x3 : Bool) :
    check_f7977615917f_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f7977615917f_13, and_assoc]
example : (check_f7977615917f_13 false false false, check_f7977615917f_13 false false true, check_f7977615917f_13 true false false) =
    (false, true, true) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第十九条　对收治的犬只，自收治之日起七日内能查明养犬人的，公安机关应当立即通知养犬人认领。
无法查明或者逾期无人认领的，按照以下方式处理：
（一）疑似或者确认患有狂犬病的，犬只收治场所应当立即通报农业农村部门依法处置；对未患有狂犬病的，应当注射狂犬病疫苗。
（二）对于弃养犬只和无主犬只，经农业农村部门或者受委托的动物诊疗机构诊断合格的，可以由符合本条例第十条规定条件的个人或单位领养。
日数余量 · 「自收治之日起七日内」
-/
def check_f7977615917f_19 := remaining .day 7
theorem rule_f7977615917f_19 (used : Nat) :
    (∃ r : Int, check_f7977615917f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f7977615917f_19 .day 6, check_f7977615917f_19 .day 7, check_f7977615917f_19 .day 8, check_f7977615917f_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第三十二条　任何单位和个人对违法养犬行为，有权进行劝阻，可以通过12345政府服务热线或者向相关主管部门进行举报、投诉，并有权了解处理结果。
相关部门应当向社会公布受理举报电话、信箱、电子邮箱和移动终端应用软件等，及时处理举报、投诉。对不属于本部门管辖的违法养犬行为，应当在五个工作日内移送有管辖权的部门，并告知举报人、投诉人。有管辖权的部门不得推诿。
有关养犬行政管理部门应当在受理举报、投诉或者接受移交之日起十五个工作日内，将处理结果告知举报人、投诉人。
工作日数余量 · 「十五个工作日内」
-/
def check_f7977615917f_32 := remaining .workday 15
theorem rule_f7977615917f_32 (used : Nat) :
    (∃ r : Int, check_f7977615917f_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f7977615917f_32 .workday 14, check_f7977615917f_32 .workday 15, check_f7977615917f_32 .workday 16, check_f7977615917f_32 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第三十四条　违反本条例第十条第三款，饲养危险犬的单位和个人，由公安机关处以每只犬二千元以上五千元以下罚款，并没收犬只。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_f7977615917f_34 := inBand 200000 500000
theorem rule_f7977615917f_34 (fen : Nat) :
    check_f7977615917f_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f7977615917f_34 199999, check_f7977615917f_34 200000, check_f7977615917f_34 500000, check_f7977615917f_34 500001) =
    (false, true, true, false) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第三十五条　违反本条例第十一条第一款，未按规定办理养犬登记建档的，由公安机关责令限期改正；逾期不改正的，对单位处以每只犬五千元以上一万元以下罚款，对个人处以每只犬一千元以上二千元以下罚款。
违反本条例第十二条第二款，伪造、变造或者买卖犬只电子身份标识和智能犬牌，买卖或者使用伪造、变造的犬只电子身份标识和智能犬牌的，按照《中华人民共和国治安管理处罚法》的有关规定处罚。
违反本条例第十三条、第十四条，未按规定办理养犬登记变更、注销的，由公安机关责令限期改正；逾期不改正的，对单位处以每只犬一千元以上五千元以下罚款，对个人处以每只犬二百元以上一千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f7977615917f_35 := inBand 500000 1000000
theorem rule_f7977615917f_35 (fen : Nat) :
    check_f7977615917f_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f7977615917f_35 499999, check_f7977615917f_35 500000, check_f7977615917f_35 1000000, check_f7977615917f_35 1000001) =
    (false, true, true, false) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第三十七条　违反本条例第二十条，未按照规定进行无害化处理或者随意弃置犬只尸体的，由农业农村部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_f7977615917f_37 := inBand 300000 3000000
theorem rule_f7977615917f_37 (fen : Nat) :
    check_f7977615917f_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_f7977615917f_37 299999, check_f7977615917f_37 300000, check_f7977615917f_37 3000000, check_f7977615917f_37 3000001) =
    (false, true, true, false) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第三十八条　违反本条例第二十三条第二款，遗弃或者虐待犬只的，由公安机关责令改正；拒不改正或者造成严重社会影响的，对单位处以五千元以上一万元以下罚款，对个人处以二千元以上五千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f7977615917f_38 := inBand 500000 1000000
theorem rule_f7977615917f_38 (fen : Nat) :
    check_f7977615917f_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f7977615917f_38 499999, check_f7977615917f_38 500000, check_f7977615917f_38 1000000, check_f7977615917f_38 1000001) =
    (false, true, true, false) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第四十条　违反本条例第二十五条第二款第八项，携犬外出未立即清除犬只的粪便等排泄物，影响城市公共场所市容和环境卫生的，由城市管理综合执法部门责令改正，清除污物，对携犬人处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f7977615917f_40 := inBand 5000 20000
theorem rule_f7977615917f_40 (fen : Nat) :
    check_f7977615917f_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f7977615917f_40 4999, check_f7977615917f_40 5000, check_f7977615917f_40 20000, check_f7977615917f_40 20001) =
    (false, true, true, false) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第四十一条　违反本条例第三十条第一款，未按规定将伤人的犬只送受委托的动物诊疗机构、犬只收治场所等社会机构进行连续医学观察十日的，由公安机关责令改正；拒不改正的，由公安机关将伤人犬只送受委托的动物诊疗机构进行医学观察，对单位处以二千元以上五千元以下罚款，对个人处以五百元以上二千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_f7977615917f_41 := inBand 200000 500000
theorem rule_f7977615917f_41 (fen : Nat) :
    check_f7977615917f_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f7977615917f_41 199999, check_f7977615917f_41 200000, check_f7977615917f_41 500000, check_f7977615917f_41 500001) =
    (false, true, true, false) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第十六条　出租人应当在首次签订房屋租赁合同或者首个承租人入住出租屋后三个工作日内，到出租屋所在地公安派出所、社区警务室或者通过公安机关提供的人口信息自助申报系统等网络系统签订治安与消防安全责任保证书。
出租人与承租人应当以书面形式明确双方的消防安全责任。未书面明确约定的，出租人对公用的疏散通道、安全出口、建筑消防设施等进行统一管理，承租人对承租的建筑物或者场所的消防安全负责。
工作日数余量 · 「三个工作日内」
-/
def check_571dfc43995f_16 := remaining .workday 3
theorem rule_571dfc43995f_16 (used : Nat) :
    (∃ r : Int, check_571dfc43995f_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_571dfc43995f_16 .workday 2, check_571dfc43995f_16 .workday 3, check_571dfc43995f_16 .workday 4, check_571dfc43995f_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第十七条　出租屋所在地公安机关应当在出租人签订治安与消防安全责任保证书之日起三个工作日内，向出租人发放出租屋信息技术识别标识并张贴在出租屋的显眼位置，作为出租屋地址和租住情况的有效证明。
发放出租屋信息技术识别标识不得收取费用。
工作日数余量 · 「三个工作日内」
-/
def check_571dfc43995f_17 := remaining .workday 3
theorem rule_571dfc43995f_17 (used : Nat) :
    (∃ r : Int, check_571dfc43995f_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_571dfc43995f_17 .workday 2, check_571dfc43995f_17 .workday 3, check_571dfc43995f_17 .workday 4, check_571dfc43995f_17 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第二十八条　有关单位、机构、组织及其工作人员违反本条例规定，有下列情形之一的，对有关责任人员依法给予处理：
（一）未建立完善出租屋信息报送途径，并保持畅通的；
（二）发放出租屋信息技术识别标识擅自收费的；
（三）泄露或者向他人非法提供从出租屋治安与消防安全管理工作中获取的个人信息的；
（四）未按照本条例规定的职责落实监管和巡查责任，做好出租屋治安与消防安全管理工作的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有关单位、机构、组织及其工作人员违反本条例规定，有下列情形之一的，对有关责任人员依法给予处理：」
-/
def check_571dfc43995f_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_571dfc43995f_28 (x1 x2 x3 x4 x5 : Bool) :
    check_571dfc43995f_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_571dfc43995f_28, and_assoc]
example : (check_571dfc43995f_28 false false false false false, check_571dfc43995f_28 false false false false true, check_571dfc43995f_28 true false false false false) =
    (false, true, true) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第二十九条　违反本条例第十三条第一款和第十四条规定，未按规定报送承租人或者共同居住人信息的，责令限期改正；逾期未改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_571dfc43995f_29 := inBand 20000 50000
theorem rule_571dfc43995f_29 (fen : Nat) :
    check_571dfc43995f_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_571dfc43995f_29 19999, check_571dfc43995f_29 20000, check_571dfc43995f_29 50000, check_571dfc43995f_29 50001) =
    (false, true, true, false) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第三十二条　违反本条例第十八条第七项规定，未按照消防安全技术标准配置出租屋的消防设施、器材或者消防安全标志，或者出租屋的消防设施、器材或者消防安全标志未保持完好有效，出租人为个人的，由消防救援机构责令改正，处警告或者二千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_571dfc43995f_32 := inBand 500000 2000000
theorem rule_571dfc43995f_32 (fen : Nat) :
    check_571dfc43995f_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_571dfc43995f_32 499999, check_571dfc43995f_32 500000, check_571dfc43995f_32 2000000, check_571dfc43995f_32 2000001) =
    (false, true, true, false) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第三十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_571dfc43995f_36 := reached 20240101
theorem rule_571dfc43995f_36 (d : Nat) (h : check_571dfc43995f_36 d) (later : Nat) (le : d ≤ later) :
    check_571dfc43995f_36 later := reached_later h le
example : ¬ check_571dfc43995f_36 20231231 ∧ check_571dfc43995f_36 20240101 := by
  unfold check_571dfc43995f_36 reached
  decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文
第六十四条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内按照法规备案要求将常务委员会发布的公告、法规文本及其说明的纸质文本和电子文本报送省人民代表大会常务委员会；地方性法规被修改的，应当同时报送新的法规文本。
日数余量 · 「十五日内」
-/
def check_77da23ff9927_64 := remaining .day 15
theorem rule_77da23ff9927_64 (used : Nat) :
    (∃ r : Int, check_77da23ff9927_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_77da23ff9927_64 .day 14, check_77da23ff9927_64 .day 15, check_77da23ff9927_64 .day 16, check_77da23ff9927_64 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文
第七十一条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_77da23ff9927_71 := remaining .day 15
theorem rule_77da23ff9927_71 (used : Nat) :
    (∃ r : Int, check_77da23ff9927_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_77da23ff9927_71 .day 14, check_77da23ff9927_71 .day 15, check_77da23ff9927_71 .day 16, check_77da23ff9927_71 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文
第三十七条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_6f9e7ad19338_37 := reached 20250601
theorem rule_6f9e7ad19338_37 (d : Nat) (h : check_6f9e7ad19338_37 d) (later : Nat) (le : d ≤ later) :
    check_6f9e7ad19338_37 later := reached_later h le
example : ¬ check_6f9e7ad19338_37 20250531 ∧ check_6f9e7ad19338_37 20250601 := by
  unfold check_6f9e7ad19338_37 reached
  decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第二十三条　查封、扣押措施已被解除的，城市管理综合执法部门应当立即通知当事人领回工具和其他物品。无法通知的，应当在政务网站和公告栏公告。通知或者公告领回的期限届满，当事人未领回的，应当及时发布招领公告，当事人应当在发布招领公告之日起六十日内领回。因逾期未领回所造成的损失，由当事人承担。
日数余量 · 「六十日内」
-/
def check_ddb2befdfc25_23 := remaining .day 60
theorem rule_ddb2befdfc25_23 (used : Nat) :
    (∃ r : Int, check_ddb2befdfc25_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ddb2befdfc25_23 .day 59, check_ddb2befdfc25_23 .day 60, check_ddb2befdfc25_23 .day 61, check_ddb2befdfc25_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第三十条　城市管理综合执法部门在调查取证过程中，需要相关部门提供资料、进行专业检测或者认定的，应当出具协助通知书。
相关部门应当自收到协助函件之日起七个工作日内出具书面意见。案情复杂需要延期的，应当以书面形式向城市管理综合执法部门说明理由并明确答复期限。相关部门出具书面意见前需要城市管理综合执法部门补充资料的，应当在收到协助函件之日起两个工作日内告知，补充资料所用时间不计入答复期限。
城市管理综合执法部门依法行使职权时，当事人拒绝配合取证、拒绝履行行政决定等，严重影响行政管理秩序的，城市管理综合执法部门可以将有关情况告知相关行政管理部门，相关行政管理部门应当依法采取措施督促当事人履行义务。
工作日数余量 · 「自收到协助函件之日起七个工作日内」
-/
def check_ddb2befdfc25_30 := remaining .workday 7
theorem rule_ddb2befdfc25_30 (used : Nat) :
    (∃ r : Int, check_ddb2befdfc25_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_ddb2befdfc25_30 .workday 6, check_ddb2befdfc25_30 .workday 7, check_ddb2befdfc25_30 .workday 8, check_ddb2befdfc25_30 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第三十三条　城市管理综合执法部门和相关部门应当建立案件移送机制。城市管理综合执法部门在执法中发现应当由相关部门处理的违法行为的，应当及时移送相关部门处理。相关部门在执法活动中发现应当由城市管理综合执法部门处理的违法行为的，应当及时移送城市管理综合执法部门处理。城市管理综合执法部门和相关部门意见不一致的，报请市人民政府决定。
城市管理综合执法部门或者相关部门对执法过程中发现需要移送的案件，应当自发现违法行为之日起五个工作日内移送。移送案件时应当出具涉嫌违法案件移送函。移送案件涉及的非法物品等相关物品应当一并移送。
城市管理综合执法部门或者相关部门对接受的移送案件，应当及时登记、核实处理，并在作出行政处理决定之日起七个工作日内，将处理结果通报移送部门。
工作日数余量 · 「自发现违法行为之日起五个工作日内」
-/
def check_ddb2befdfc25_33 := remaining .workday 5
theorem rule_ddb2befdfc25_33 (used : Nat) :
    (∃ r : Int, check_ddb2befdfc25_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ddb2befdfc25_33 .workday 4, check_ddb2befdfc25_33 .workday 5, check_ddb2befdfc25_33 .workday 6, check_ddb2befdfc25_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第四十一条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_ddb2befdfc25_41 := reached 20191001
theorem rule_ddb2befdfc25_41 (d : Nat) (h : check_ddb2befdfc25_41 d) (later : Nat) (le : d ≤ later) :
    check_ddb2befdfc25_41 later := reached_later h le
example : ¬ check_ddb2befdfc25_41 20190930 ∧ check_ddb2befdfc25_41 20191001 := by
  unfold check_ddb2befdfc25_41 reached
  decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文
第四十一条　违反本条例第十三条第一款规定，市容和环境卫生责任区的责任人不按照要求履行责任的，由市城市管理综合执法部门责令限期改正；逾期不改正的，处予警告，可以对单位处五百元以上五千元以下罚款，对个人处五十元以上一百元以下罚款。但是，因不可抗力、第三人之行为或者自身原因导致的除外。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_fa0e74f8f417_41 := inBand 50000 500000
theorem rule_fa0e74f8f417_41 (fen : Nat) :
    check_fa0e74f8f417_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_fa0e74f8f417_41 49999, check_fa0e74f8f417_41 50000, check_fa0e74f8f417_41 500000, check_fa0e74f8f417_41 500001) =
    (false, true, true, false) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文
第四十二条　违反本条例有关市容管理规定的，由市城市管理综合执法部门按照下列规定予以处罚：
（一）违反第十六条第二款规定，在主次干道两侧和临街建筑物的顶部、阳台及窗外吊挂、晾晒和摆放影响城市容貌的物品的，责令限期改正、采取补救措施，可以处警告或者五十元以上二百元以下罚款；
（二）违反第十九条第一款规定，所有权人或者管理者对出现破损、锈蚀、脱落、移位的市政公用设施、市容环境卫生设施等公共设施和城市雕塑、街景艺术品和其他景观设施未及时修复、更新或者清理的，责令限期修复、更新或者清理，逾期未修复、更新或者清理的，可以处警告或者五百元以上二千元以下罚款；
（三）违反第十九条第二款规定，利用公共设施、景观设施或者管线吊挂、晾晒和摆放影响城市容貌的物品的，责令改正、采取补救措施，可以处警告或者五十元以上二百元以下罚款；
（四）违反第二十四条第一款规定，擅自在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，或者擅自张挂、张贴、设置横幅、标语等宣传品的，责令改正、采取补救措施，可以处警告或者五百元以上五千元以下罚款；
（五）违反第二十五条规定，擅自在道路两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施，或者经批准临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施，到期后未及时清理、拆除的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以处二千元以上二万元以下罚款；构成违法建设的，依照《中华人民共和国城乡规划法》等相关法律、法规的规定处理；
（六）违反第二十六条第一款规定，擅自占用城市道路、人行天桥、人行地下通道以及其他公共场地设摊经营、兜售物品，影响市容的，责令改正，可以处警告或者五十元以上二百元以下罚款；
（七）违反第二十七条第一款规定，临街店铺擅自超出门窗和外墙占用户外场地进行摆卖、堆放、展示、作业等活动的，责令改正，可以处警告或者二百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_fa0e74f8f417_42 := inBand 50000 200000
theorem rule_fa0e74f8f417_42 (fen : Nat) :
    check_fa0e74f8f417_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_fa0e74f8f417_42 49999, check_fa0e74f8f417_42 50000, check_fa0e74f8f417_42 200000, check_fa0e74f8f417_42 200001) =
    (false, true, true, false) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文
第四十三条　违反本条例有关环境卫生管理规定的，由市城市管理综合执法部门按照下列规定予以处罚：
（一）违反第二十九条第二款规定，从事车辆清洗、修理以及废旧物品收购、废弃物接纳作业未采取有效措施导致污水外流或者废弃物向外散落，影响环境卫生的，责令改正，处五百元以上二千元以下罚款；
（二）违反第三十二条第一款规定，动物饲养人或者管理者对动物在公共场所产生的粪便等排泄物未即时清理的，责令改正，清除污物，处五十元以上二百元以下罚款；
（三）违反第三十七条第二款规定，随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖以及各种食品包装物等废弃物的，责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_fa0e74f8f417_43 := inBand 50000 200000
theorem rule_fa0e74f8f417_43 (fen : Nat) :
    check_fa0e74f8f417_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_fa0e74f8f417_43 49999, check_fa0e74f8f417_43 50000, check_fa0e74f8f417_43 200000, check_fa0e74f8f417_43 200001) =
    (false, true, true, false) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文
第四十四条　违反本条例第三十九条第二款规定，损坏环境卫生设施的，由市城市管理综合执法部门责令限期改正，可以处重建（置）价二倍以上十倍以下罚款；未经批准擅自拆除、迁移环境卫生设施，或者未按批准的方案拆除、迁移环境卫生设施的，由市城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；擅自拆除的环境卫生设施为生活垃圾处理设施的，依照《中华人民共和国生态环境法典》的有关规定处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fa0e74f8f417_44 := inBand 1000000 10000000
theorem rule_fa0e74f8f417_44 (fen : Nat) :
    check_fa0e74f8f417_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fa0e74f8f417_44 999999, check_fa0e74f8f417_44 1000000, check_fa0e74f8f417_44 10000000, check_fa0e74f8f417_44 10000001) =
    (false, true, true, false) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第七条　有下列情形之一的，应当向市城市管理综合执法部门申请变更建筑垃圾处置证：
（一）建筑垃圾处理方案发生变更的；
（二）建筑垃圾运输合同主体发生变更的；
（三）道路运输经营许可证、车辆行驶证登记事项发生变更的；
（四）建筑垃圾消纳场、综合利用场所的土地用途、场地平面图发生变更的；
（五）对废弃混凝土、金属、木材等回收利用的方案发生变更的；
（六）法律、法规规定的其他情形。
符合条件的，市城市管理综合执法部门应当在受理申请之日起十个工作日内依法办理变更手续。
工作日数余量 · 「十个工作日内」
-/
def check_cc5fd54fd3b5_7 := remaining .workday 10
theorem rule_cc5fd54fd3b5_7 (used : Nat) :
    (∃ r : Int, check_cc5fd54fd3b5_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_cc5fd54fd3b5_7 .workday 9, check_cc5fd54fd3b5_7 .workday 10, check_cc5fd54fd3b5_7 .workday 11, check_cc5fd54fd3b5_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十二条　违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）未按照要求核发建筑垃圾处置许可；
（二）未履行监督检查职责或者对违法处理建筑垃圾行为查处不力，造成严重后果；
（三）违反规定收取建筑垃圾处理费用；
（四）其他滥用职权、玩忽职守、徇私舞弊等违法行为。
任一情形 · 「违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_cc5fd54fd3b5_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc5fd54fd3b5_32 (x1 x2 x3 x4 : Bool) :
    check_cc5fd54fd3b5_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc5fd54fd3b5_32, and_assoc]
example : (check_cc5fd54fd3b5_32 false false false false, check_cc5fd54fd3b5_32 false false false true, check_cc5fd54fd3b5_32 true false false false) =
    (false, true, true) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十三条　违反本条例第七条第一款规定，未向市城市管理综合执法部门申请变更建筑垃圾处置证的，由市城市管理综合执法部门责令改正，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_cc5fd54fd3b5_33 := inBand 200000 1000000
theorem rule_cc5fd54fd3b5_33 (fen : Nat) :
    check_cc5fd54fd3b5_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cc5fd54fd3b5_33 199999, check_cc5fd54fd3b5_33 200000, check_cc5fd54fd3b5_33 1000000, check_cc5fd54fd3b5_33 1000001) =
    (false, true, true, false) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十四条　违反本条例第十三条第四项规定，装修垃圾产生单位和个人未将装修垃圾定点投放至装修垃圾投放点、移动式收集箱的，由市城市管理综合执法部门依照《中华人民共和国生态环境法典》的有关规定予以处罚；将装修垃圾交由未经依法核准的建筑垃圾运输单位清运的，由市城市管理综合执法部门责令改正，给予警告，可以对单位处以一千元以上五千元以下罚款，对个人处以二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cc5fd54fd3b5_34 := inBand 100000 500000
theorem rule_cc5fd54fd3b5_34 (fen : Nat) :
    check_cc5fd54fd3b5_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cc5fd54fd3b5_34 99999, check_cc5fd54fd3b5_34 100000, check_cc5fd54fd3b5_34 500000, check_cc5fd54fd3b5_34 500001) =
    (false, true, true, false) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十五条　违反本条例第十七条第一款规定，建筑垃圾运输单位有下列行为之一的，由市城市管理综合执法部门给予处理：
（一）运输车辆未配备行驶记录仪、卫星定位等电子装置，或者已经配备但未保持正常使用的，责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款；
（二）未将建筑垃圾运输至合法的消纳场、综合利用场所的，责令改正，处以五千元以上五万元以下罚款。
违反本条例第十七条第二款规定，单位和个人擅自从事建筑垃圾运输经营活动的，由市城市管理综合执法部门责令限期改正，处以五千元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_cc5fd54fd3b5_35 := inBand 200000 1000000
theorem rule_cc5fd54fd3b5_35 (fen : Nat) :
    check_cc5fd54fd3b5_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cc5fd54fd3b5_35 199999, check_cc5fd54fd3b5_35 200000, check_cc5fd54fd3b5_35 1000000, check_cc5fd54fd3b5_35 1000001) =
    (false, true, true, false) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十六条　违反本条例第十八条规定，建筑垃圾水运中转码头和其他装卸点的经营单位有下列行为之一的，由市城市管理综合执法部门责令改正，处以二千元以上二万元以下罚款：
（一）未配备洗车槽、车辆冲洗设备、沉淀池、道路硬化设施或者除尘、防污设施；
（二）未安装监控车辆出场冲洗效果及车辆号牌的视频设备；
（三）已安装监控车辆出场冲洗效果及车辆号牌的视频设备但未接入本市建筑垃圾信息管理平台；
（四）接收未经依法核准的建筑垃圾运输车辆转运的建筑垃圾。
任一情形 · 「违反本条例第十八条规定，建筑垃圾水运中转码头和其他装卸点的经营单位有下列行为之一的，由市城市管理综合执法部门责令改正，处以二千元以上二万元以下罚款：」
-/
def check_cc5fd54fd3b5_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc5fd54fd3b5_36 (x1 x2 x3 x4 : Bool) :
    check_cc5fd54fd3b5_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc5fd54fd3b5_36, and_assoc]
example : (check_cc5fd54fd3b5_36 false false false false, check_cc5fd54fd3b5_36 false false false true, check_cc5fd54fd3b5_36 true false false false) =
    (false, true, true) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十七条　违反本条例第二十三条第一款规定，建筑垃圾消纳场、综合利用场所等运营单位有下列行为之一的，由市城市管理综合执法部门责令改正，处以罚款：
（一）未按照有关技术规范分类处置建筑垃圾的，处以二千元以上二万元以下罚款；
（二）未按照有关技术规范设置硬质密闭围挡，或者未配备相关设施清洁运输车辆，或者未硬化进出路口、场内道路，或者未采用清洗除尘装置和覆盖措施的，处以二千元以上二万元以下罚款；
（三）未在出入口安装监控车辆出场冲洗效果及车辆号牌的视频设备，或者已经安装视频设备但未接入本市建筑垃圾信息管理平台的，处以二千元以上二万元以下罚款；
（四）无正当理由拒绝处置建筑垃圾的，处以五千元以上一万元以下罚款；
（五）超过设计容量继续处置建筑垃圾的，处以一万元以上十万元以下罚款。
任一情形 · 「违反本条例第二十三条第一款规定，建筑垃圾消纳场、综合利用场所等运营单位有下列行为之一的，由市城市管理综合执法部门责令改正，处以罚款：」
-/
def check_cc5fd54fd3b5_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cc5fd54fd3b5_37 (x1 x2 x3 x4 x5 : Bool) :
    check_cc5fd54fd3b5_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cc5fd54fd3b5_37, and_assoc]
example : (check_cc5fd54fd3b5_37 false false false false false, check_cc5fd54fd3b5_37 false false false false true, check_cc5fd54fd3b5_37 true false false false false) =
    (false, true, true) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十八条　违反本条例第二十六条第二款规定，工程项目建设单位和施工单位、装饰装修施工单位、运输单位、消纳场运营单位、综合利用场所运营单位未按照市城市管理综合执法部门制定的具体办法使用电子联单的，由市城市管理综合执法部门责令改正，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_cc5fd54fd3b5_38 := inBand 200000 2000000
theorem rule_cc5fd54fd3b5_38 (fen : Nat) :
    check_cc5fd54fd3b5_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_cc5fd54fd3b5_38 199999, check_cc5fd54fd3b5_38 200000, check_cc5fd54fd3b5_38 2000000, check_cc5fd54fd3b5_38 2000001) =
    (false, true, true, false) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第三十九条　违反本条例第二十七条规定，擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾的，由市城市管理综合执法部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的建筑垃圾的，由市城市管理综合执法部门责令改正，处一百元以上一千元以下的罚款。
造成严重后果的，由市城市管理综合执法部门依法移交公安机关依照《中华人民共和国生态环境法典》的有关规定对法定代表人、主要负责人、直接负责的主管人员和其他责任人员予以处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_cc5fd54fd3b5_39 := inBand 10000000 100000000
theorem rule_cc5fd54fd3b5_39 (fen : Nat) :
    check_cc5fd54fd3b5_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_cc5fd54fd3b5_39 9999999, check_cc5fd54fd3b5_39 10000000, check_cc5fd54fd3b5_39 100000000, check_cc5fd54fd3b5_39 100000001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第十六条　城市管理综合执法部门自受理大型户外广告设施设置许可申请之日起，对符合申请条件的，应当在十二个工作日内予以许可，并进行公示；对申请材料不齐或者不符合法定形式的，应当在收到材料之日起五个工作日内一次性书面告知申请人需要补正的材料。在规定时间内申请人未补充材料的，视为撤回申请；申请人仍需设置户外广告设施的，应当重新申请。因其他原因不予许可的，应当书面告知理由。
利用新型设施发布户外广告，采用虚拟成像技术、计算机高新技术等发布全息投影广告、互动广告，且没有相应技术规范要求的，城市管理综合执法部门应当在十五个工作日内组织相关专家进行技术论证。经论证，符合安全和城市容貌要求的，应当予以许可；组织论证时间，不计入许可时限。
工作日数余量 · 「十二个工作日内」
-/
def check_4e484efeb2e1_16 := remaining .workday 12
theorem rule_4e484efeb2e1_16 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 12 :=
  remaining_iff .workday 12 used
example : (check_4e484efeb2e1_16 .workday 11, check_4e484efeb2e1_16 .workday 12, check_4e484efeb2e1_16 .workday 13, check_4e484efeb2e1_16 .day 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第十七条　大型户外广告设施设置许可期限为五年。
利用公共资源载体设置大型户外广告设施的，设置人应当自取得设置许可之日起九十日内，按照批准的地点、位置、形式、规格设置大型户外广告设施。
许可期届满后需要延续，属于使用公共载体的，应当按照本条例第十四条的规定重新组织招投标、拍卖；属于使用非公共载体的，应当在设置期满三十日前，向原审批部门办理延续手续，并提供户外广告设施安全检测报告。
大型户外广告设施设置期限届满后未申请延续，或者申请延续未获批准的，设置人应当在设置期限届满之日起七日内将大型户外广告设施拆除。
日数余量 · 「自取得设置许可之日起九十日内」
-/
def check_4e484efeb2e1_17 := remaining .day 90
theorem rule_4e484efeb2e1_17 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_4e484efeb2e1_17 .day 89, check_4e484efeb2e1_17 .day 90, check_4e484efeb2e1_17 .day 91, check_4e484efeb2e1_17 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十一条　设置非大型户外广告设施应当符合户外广告设置规划的要求，并在非大型户外广告设施竣工之日起十日内，将设施具体位置、设置效果图以及设施设置人相关信息等资料报城市管理综合执法部门备案。
日数余量 · 「十日内」
-/
def check_4e484efeb2e1_21 := remaining .day 10
theorem rule_4e484efeb2e1_21 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4e484efeb2e1_21 .day 9, check_4e484efeb2e1_21 .day 10, check_4e484efeb2e1_21 .day 11, check_4e484efeb2e1_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十二条　因举办大型文化、旅游、体育、公益、庆典活动或者商品交易会、展销会等临时性活动需要临时设置大型户外广告设施的，设置人应当提前五个工作日，按照本条例第十五条规定提交材料。城市管理综合执法部门应当自收到临时大型户外广告设施设置申请后三个工作日内作出决定。
临时大型户外广告设施的设置期限应当与临时性活动期限一致，设置期限最长不得超过三个月，但经批准的全市性重大活动除外。设置人应当在设置期满之日起五日内将临时大型户外广告设施拆除。
设置临时非大型户外广告设施的，设置人应当在设施设置后当日内向城市管理综合执法部门备案，设置当日为法定节假日的，可顺延至节假日后首个工作日提交。临时非大型户外广告设施设置的期限不得超过十日。设置人应当在设置期满之日起二日内将户外广告设施拆除，恢复原状。
工作日数余量 · 「三个工作日内」
-/
def check_4e484efeb2e1_22 := remaining .workday 3
theorem rule_4e484efeb2e1_22 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4e484efeb2e1_22 .workday 2, check_4e484efeb2e1_22 .workday 3, check_4e484efeb2e1_22 .workday 4, check_4e484efeb2e1_22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十三条　因公益推广、自身商业宣传需要，在城市建筑物、工地围墙（挡）上，或利用附着于城市道路的公交候车亭、电话亭、公共自行车亭和书报刊亭、灯杆等公共设施，张挂、张贴宣传品的，应当将申请表、设施载体权属证明材料报城市管理综合执法部门提出申请。城市管理综合执法部门应当自收到申请之日起五个工作日内作出决定。
设置人应当按照批准的范围、地点、数量、规格、内容和期限设置，并保持整洁美观、字迹清晰，无破损、残缺。设置期满之日起二日内，设置人应当将宣传品设施拆除，恢复原状。
利用工地围墙（挡）临时张挂、张贴宣传品设置的期限最长不超过一年；其他张挂、张贴宣传品（公益广告除外）的设置期限最长不超过十五日。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_4e484efeb2e1_23 := remaining .workday 5
theorem rule_4e484efeb2e1_23 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4e484efeb2e1_23 .workday 4, check_4e484efeb2e1_23 .workday 5, check_4e484efeb2e1_23 .workday 6, check_4e484efeb2e1_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十六条　设置人应当在设置招牌之日起十日内向城市管理综合执法部门提交下列材料进行备案：
（一）备案表；
（二）经营（办公）用房的权属证明；
（三）招牌的用字、制作规格、式样、材料和设置位置等说明文件。
日数余量 · 「十日内」
-/
def check_4e484efeb2e1_26 := remaining .day 10
theorem rule_4e484efeb2e1_26 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4e484efeb2e1_26 .day 9, check_4e484efeb2e1_26 .day 10, check_4e484efeb2e1_26 .day 11, check_4e484efeb2e1_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十八条　设置人因搬迁、变更、歇业、解散、被注销等原因需要拆除招牌的，应当自前述情形发生之日起十日内拆除招牌。
设置人未按照前款规定及时拆除的，招牌所在建（构）筑物、设施的所有权人或者管理人可以自行拆除。
日数余量 · 「自前述情形发生之日起十日内」
-/
def check_4e484efeb2e1_28 := remaining .day 10
theorem rule_4e484efeb2e1_28 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4e484efeb2e1_28 .day 9, check_4e484efeb2e1_28 .day 10, check_4e484efeb2e1_28 .day 11, check_4e484efeb2e1_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第三十一条　大型户外广告设施自设置之日起一年内，设置人应当每年按照相关规定进行安全检测；首次安全检测后，检测报告中载明安全使用期限超出一年的，可按其载明期限确定下次检测时间。设置人应当在完成安全检测之日起七日内向审批部门提交安全检测报告，安全检测不合格，设置人应当立即整修或者拆除。其他户外广告设施和招牌，由设置人自行进行安全检查，并对检查结果负责。
既有屋顶（楼顶）户外广告设施和招牌应当按照规划逐步改造或拆除，存续期间设置人应当按照前款规定进行安全检测。
日数余量 · 「七日内」
-/
def check_4e484efeb2e1_31 := remaining .day 7
theorem rule_4e484efeb2e1_31 (used : Nat) :
    (∃ r : Int, check_4e484efeb2e1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4e484efeb2e1_31 .day 6, check_4e484efeb2e1_31 .day 7, check_4e484efeb2e1_31 .day 8, check_4e484efeb2e1_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第三十七条　违反本条例第十一条第一款规定，设置户外广告设施不符合户外广告规划要求的，由城市管理综合执法部门责令停止违法行为，限期拆除，可以处一千元以上五千元以下罚款。
违反本条例第十一条第一款规定，自公路两侧边沟外缘起算，国道五十米、省道三十米、县道二十米、乡道十米范围内设置地面广告标牌设施不符合户外广告规划要求的，由交通运输部门责令停止违法行为，限期拆除，可以处一千元以上五千元以下罚款；情节严重的，可以处五千元以上二万元以下罚款；逾期不拆除的，由交通运输部门依法拆除，有关费用由设置人承担。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4e484efeb2e1_37 := inBand 500000 2000000
theorem rule_4e484efeb2e1_37 (fen : Nat) :
    check_4e484efeb2e1_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4e484efeb2e1_37 499999, check_4e484efeb2e1_37 500000, check_4e484efeb2e1_37 2000000, check_4e484efeb2e1_37 2000001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第三十八条　违反本条例第十三条、第二十二条第一款规定，未经同意擅自设置大型户外广告设施，影响市容的，由城市管理综合执法部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4e484efeb2e1_38 := inBand 500000 5000000
theorem rule_4e484efeb2e1_38 (fen : Nat) :
    check_4e484efeb2e1_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4e484efeb2e1_38 499999, check_4e484efeb2e1_38 500000, check_4e484efeb2e1_38 5000000, check_4e484efeb2e1_38 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第三十九条　违反本条例第十八条第二项规定，在禁止时段开启使用以LED大型电子显示屏等光电形式设置户外广告设施的，由城市管理综合执法部门责令限期改正，逾期未改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_4e484efeb2e1_39 := inBand 200000 500000
theorem rule_4e484efeb2e1_39 (fen : Nat) :
    check_4e484efeb2e1_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_4e484efeb2e1_39 199999, check_4e484efeb2e1_39 200000, check_4e484efeb2e1_39 500000, check_4e484efeb2e1_39 500001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十条　违反本条例第二十三条规定，未经批准张挂、张贴宣传品的，由城市管理综合执法部门责令纠正违法行为、采取补救措施外，可以并处警告或者五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4e484efeb2e1_40 := inBand 50000 500000
theorem rule_4e484efeb2e1_40 (fen : Nat) :
    check_4e484efeb2e1_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4e484efeb2e1_40 49999, check_4e484efeb2e1_40 50000, check_4e484efeb2e1_40 500000, check_4e484efeb2e1_40 500001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十一条　违反本条例第二十四条第一款规定，涂改、出租、出借、倒卖户外广告设施设置许可证，或者以其他形式非法转让户外广告设施设置许可证的，由城市管理综合执法部门责令改正，并处以一万元以上五万元以下的罚款；情节严重的，吊销户外广告设施设置许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4e484efeb2e1_41 := inBand 1000000 5000000
theorem rule_4e484efeb2e1_41 (fen : Nat) :
    check_4e484efeb2e1_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4e484efeb2e1_41 999999, check_4e484efeb2e1_41 1000000, check_4e484efeb2e1_41 5000000, check_4e484efeb2e1_41 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十二条　违反本条例第二十五条规定，设置招牌不符合设置规定的，由城市管理综合执法部门责令设置人限期改正；逾期未改正的，处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4e484efeb2e1_42 := inBand 50000 500000
theorem rule_4e484efeb2e1_42 (fen : Nat) :
    check_4e484efeb2e1_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4e484efeb2e1_42 49999, check_4e484efeb2e1_42 50000, check_4e484efeb2e1_42 500000, check_4e484efeb2e1_42 500001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十三条　设置人违反本条例第三十条第一款规定，未立即拆除存在严重安全隐患的户外广告设施或者招牌的，城市管理综合执法部门应当责令拆除；设置人逾期不拆除，经催告仍不拆除，其后果已经或者将危害交通安全需要拆除的，城市管理综合执法部门可以依照《中华人民共和国行政强制法》第五十条规定代为拆除，或者委托无利害关系的第三人代为拆除，并处以五百元以上三万元以下罚款。
符合《中华人民共和国行政强制法》第五十二条规定代履行情形的，城市管理综合执法部门可以决定立即实施代履行。
委托第三人代为拆除的，所需费用按照成本合理确定并由设置人承担。
罚款区间 · 「五百元以上三万元以下罚款」
-/
def check_4e484efeb2e1_43 := inBand 50000 3000000
theorem rule_4e484efeb2e1_43 (fen : Nat) :
    check_4e484efeb2e1_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (check_4e484efeb2e1_43 49999, check_4e484efeb2e1_43 50000, check_4e484efeb2e1_43 3000000, check_4e484efeb2e1_43 3000001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十四条　违反本条例第三十一条第一款规定，设置人未按照要求进行安全检测的，由城市管理综合执法部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。未按要求提交安全检测报告的，由城市管理综合执法部门责令限期改正；逾期未改正的，处以五千元罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4e484efeb2e1_44 := inBand 1000000 5000000
theorem rule_4e484efeb2e1_44 (fen : Nat) :
    check_4e484efeb2e1_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4e484efeb2e1_44 999999, check_4e484efeb2e1_44 1000000, check_4e484efeb2e1_44 5000000, check_4e484efeb2e1_44 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第四十五条　违反本条例第三十二条第二款规定，户外广告设施和招牌出现画面污损或者不完整、严重褪色、字体残缺、照明设施损坏等影响市容市貌情形的，由城市管理综合执法部门责令设置人限期维修、更新；逾期不维修、更新的，处以二千元以上五千元以下罚款。
违反本条例第三十二条第三款规定，设置人未准确标明户外广告设施设置许可证的文号、日常维护联系人或者联系方式的，由城市管理综合执法部门责令限期改正；逾期不改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_4e484efeb2e1_45 := inBand 200000 500000
theorem rule_4e484efeb2e1_45 (fen : Nat) :
    check_4e484efeb2e1_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_4e484efeb2e1_45 199999, check_4e484efeb2e1_45 200000, check_4e484efeb2e1_45 500000, check_4e484efeb2e1_45 500001) =
    (false, true, true, false) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第五十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4e484efeb2e1_53 := reached 20220101
theorem rule_4e484efeb2e1_53 (d : Nat) (h : check_4e484efeb2e1_53 d) (later : Nat) (le : d ≤ later) :
    check_4e484efeb2e1_53 later := reached_later h le
example : ¬ check_4e484efeb2e1_53 20211231 ∧ check_4e484efeb2e1_53 20220101 := by
  unfold check_4e484efeb2e1_53 reached
  decide

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文
第二十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_f323c20a92b8_29 := reached 20260501
theorem rule_f323c20a92b8_29 (d : Nat) (h : check_f323c20a92b8_29 d) (later : Nat) (le : d ≤ later) :
    check_f323c20a92b8_29 later := reached_later h le
example : ¬ check_f323c20a92b8_29 20260430 ∧ check_f323c20a92b8_29 20260501 := by
  unfold check_f323c20a92b8_29 reached
  decide

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文
第四十七条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_c6ed0a405891_47 := reached 20230501
theorem rule_c6ed0a405891_47 (d : Nat) (h : check_c6ed0a405891_47 d) (later : Nat) (le : d ≤ later) :
    check_c6ed0a405891_47 later := reached_later h le
example : ¬ check_c6ed0a405891_47 20230430 ∧ check_c6ed0a405891_47 20230501 := by
  unfold check_c6ed0a405891_47 reached
  decide

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文
第二十九条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_5b537ffb3585_29 := reached 20220801
theorem rule_5b537ffb3585_29 (d : Nat) (h : check_5b537ffb3585_29 d) (later : Nat) (le : d ≤ later) :
    check_5b537ffb3585_29 later := reached_later h le
example : ¬ check_5b537ffb3585_29 20220731 ∧ check_5b537ffb3585_29 20220801 := by
  unfold check_5b537ffb3585_29 reached
  decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文
第三十条　违反本条例第十六条规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由市水行政主管部门责令停止违法行为，没收违法所得，对个人处一千元以上一万元以下的罚款，对单位处二万元以上二十万元以下的罚款。
前款所处没收违法所得，对个人处一千元以上一万元以下的罚款，对单位处二万元以上二十万元以下的罚款依照以下违法情节予以处罚：
（一）取土、挖砂、采石等活动在二百立方米以下的，没收违法所得，对个人处一千元以上三千元以下的罚款，对单位处二万元以上五万元以下的罚款；
（二）取土、挖砂、采石等活动在二百立方米以上五百立方米以下的，没收违法所得，对个人处三千元以上五千元以下的罚款，对单位处五万元以上十万元以下的罚款；
（三）取土、挖砂、采石等活动在五百立方米以上二千立方米以下的，没收违法所得，对个人处五千元以上八千元以下的罚款，对单位处十万元以上十五万元以下的罚款；
（四）取土、挖砂、采石等活动在二千立方米以上的，没收违法所得，对个人处八千元以上一万元以下的罚款，对单位处十五万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_de37a1221e66_30 := inBand 100000 300000
theorem rule_de37a1221e66_30 (fen : Nat) :
    check_de37a1221e66_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_de37a1221e66_30 99999, check_de37a1221e66_30 100000, check_de37a1221e66_30 300000, check_de37a1221e66_30 300001) =
    (false, true, true, false) := by decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文
第三十一条　违反本条例第十八条、第十九条规定，有下列行为之一的，由市水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分：
（一）依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）水土保持方案经批准后，生产建设项目地点、规模或者水土保持措施发生重大变化，生产建设单位未补充、修改水土保持方案或者补充、修改水土保持方案未经市水行政主管部门批准的。
前款所处五万元以上五十万元以下的罚款，依照以下违法情节予以处罚：
（一）生产建设项目占地面积一公顷以上二公顷以下的，处五万元以上十五万元以下的罚款；
（二）生产建设项目占地面积二公顷以上五公顷以下的，处十五万元以上二十五万元以下的罚款；
（三）生产建设项目占地面积五公顷以上十公顷以下的，处二十五万元以上三十五万元以下的罚款；
（四）生产建设项目占地面积十公顷以上的，处三十五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_de37a1221e66_31 := inBand 5000000 15000000
theorem rule_de37a1221e66_31 (fen : Nat) :
    check_de37a1221e66_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_de37a1221e66_31 4999999, check_de37a1221e66_31 5000000, check_de37a1221e66_31 15000000, check_de37a1221e66_31 15000001) =
    (false, true, true, false) := by decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文
第三十四条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_de37a1221e66_34 := reached 20200701
theorem rule_de37a1221e66_34 (d : Nat) (h : check_de37a1221e66_34 d) (later : Nat) (le : d ≤ later) :
    check_de37a1221e66_34 later := reached_later h le
example : ¬ check_de37a1221e66_34 20200630 ∧ check_de37a1221e66_34 20200701 := by
  unfold check_de37a1221e66_34 reached
  decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第十二条　符合法定条件的，业主可以按规定向镇人民政府（街道办事处）提出成立业主大会的书面要求。经核实符合业主大会成立条件的，镇人民政府（街道办事处）应当在三十日内指导、协助推荐产生业主大会筹备组。筹备组成员人数为七人至十五人，由镇人民政府（街道办事处）房屋管理和公共服务部门、村（居）民委员会、小区党组织等代表，建设单位以及业主代表组成，其中业主代表应当不少于百分之六十，具体人数由镇人民政府（街道办事处）确定。建设单位经通知未派员参加的，不影响筹备组成立。
筹备组业主代表由十名以上业主联名或者村（社区）党组织、村（居）民委员会推荐。推荐的业主代表人数多于规定人数时，由镇人民政府（街道办事处）确定代表人选。筹备组组长由镇人民政府（街道办事处）代表担任。筹备组成员名单应当自成立之日起七日内在物业管理区域的显著位置公告。
镇人民政府（街道办事处）应当自筹备组成立之日起十日内通知建设单位或者物业服务人向筹备组报送业主清册、物业建筑的基本资料等物业管理相关资料。其中，业主清册内容应当包含业主名称、物业位置和建筑面积。建设单位或者物业服务人应当自收到通知后十日内报送资料。
任何单位和个人不得将业主资料用于与物业管理无关的活动。
日数余量 · 「三十日内」
-/
def check_0c0536d35958_12 := remaining .day 30
theorem rule_0c0536d35958_12 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c0536d35958_12 .day 29, check_0c0536d35958_12 .day 30, check_0c0536d35958_12 .day 31, check_0c0536d35958_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第十四条　首次业主大会会议应当对管理规约、业主大会议事规则进行表决，并选举业主委员会。
业主大会会议分为定期会议和临时会议。业主大会定期会议应当按照业主大会议事规则的规定召开。
有下列情形之一的，业主委员会应当在三十日内组织召开业主大会临时会议：
（一）占业主总人数百分之二十以上或者占小区总票权面积百分之二十以上业主提议的；
（二）业主委员会决定召开的；
（三）涉及重大公共利益，镇人民政府（街道办事处）提议召开的；
（四）业主大会议事规则规定的其他情形。
业主委员会未按规定组织召开业主大会临时会议的，业主可以向镇人民政府（街道办事处）提出协助要求，镇人民政府（街道办事处）应当协调业主委员会限期组织召开，并通告全体业主。
日数余量 · 「三十日内」
-/
def check_0c0536d35958_14 := remaining .day 30
theorem rule_0c0536d35958_14 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c0536d35958_14 .day 29, check_0c0536d35958_14 .day 30, check_0c0536d35958_14 .day 31, check_0c0536d35958_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第十五条　有下列情形之一的，镇人民政府（街道办事处）应当协调村（居）民委员会及时组织召开业主大会临时会议：
（一）业主委员会经协调仍不按要求召开业主大会临时会议的；
（二）镇人民政府（街道办事处）根据本条例第三十一条规定提议终止业主委员会全体委员职务的。
任一情形 · 「有下列情形之一的，镇人民政府（街道办事处）应当协调村（居）民委员会及时组织召开业主大会临时会议：」
-/
def check_0c0536d35958_15 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0c0536d35958_15 (x1 x2 : Bool) :
    check_0c0536d35958_15 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0c0536d35958_15]
example : (check_0c0536d35958_15 false false, check_0c0536d35958_15 false true, check_0c0536d35958_15 true false) =
    (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第二十五条　业主委员会应当在物业管理区域显著位置及市物业信息系统向全体业主公布下列情况和资料，接受全体业主监督：
（一）管理规约、业主大会议事规则；
（二）物业服务合同；
（三）业主委员会委员和专职工作人员姓名、职务、联系方式等；
（四）业主委员会委员以及专职工作人员履职情况；
（五）业主委员会委员、候补委员缴纳住宅专项维修资金情况；
（六）由业主委员会管理的共有收益、住宅专项维修资金的收支明细；
（七）业主大会、业主委员会工作经费支出情况；
（八）业主大会、业主委员会印章使用登记情况；
（九）业主大会和业主委员会决定；
（十）业主委员会审计结果；
（十一）其他法律、法规规定以及管理规约、业主大会议事规则约定应当向业主公开的情况和资料。
前款第一项至第三项应当长期公布。前款第四项、五项应当每半年公布一次，第六项至第八项应当每季度公布一次，第九项、十项应当自产生之日起三日内公布，公示时间应当不少于十五日。上述情况和资料有变更的，业主委员会应当自变更之日起七日内重新公布。
业主委员会未按照前两款的规定公布的，业主可以要求业主委员会公布；业主委员会拒不公布的，业主可以向镇人民政府（街道办事处）书面提出协助要求，镇人民政府（街道办事处）应当督促业主委员会七日内予以公布，并通告全体业主。
日数余量 · 「自产生之日起三日内」
-/
def check_0c0536d35958_25 := remaining .day 3
theorem rule_0c0536d35958_25 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0c0536d35958_25 .day 2, check_0c0536d35958_25 .day 3, check_0c0536d35958_25 .day 4, check_0c0536d35958_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第二十六条　业主委员会会议由主任召集和主持；主任因故不能履行职责，可以由副主任召集和主持。出现法定或者业主大会议事规则约定必须召开业主委员会会议的情形，且业主委员会主任、副主任无正当理由不召集业主委员会会议的，经其他业主委员会委员申请，镇人民政府（街道办事处）可以指定业主委员会其他委员召集和主持业主委员会会议。
业主委员会会议应当在召开七日前，在物业管理区域显著位置公告会议的内容和议程，并书面告知村（居）民委员会，听取业主、村（居）民委员会意见和建议。村（居）民委员会可以派代表参加。
业主委员会会议应当有过半数委员出席，所作决定应当经全体委员过半数成员签字同意。业主委员会应当自决定作出之日起三日内将会议情况以及决定事项在物业管理区域内公示并书面告知村（居）民委员会。业主委员会会议应当书面记录会议情况并经参会委员签名确认后妥善保存，保存期限不得少于五年。
业主委员会委员不得委托他人参加业主委员会会议。
日数余量 · 「自决定作出之日起三日内」
-/
def check_0c0536d35958_26 := remaining .day 3
theorem rule_0c0536d35958_26 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0c0536d35958_26 .day 2, check_0c0536d35958_26 .day 3, check_0c0536d35958_26 .day 4, check_0c0536d35958_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第二十七条　业主委员会委员和专职工作人员不得有下列行为：
（一）妨碍业主大会行使职权或者拒不执行业主大会决定；
（二）挪用、侵占除住宅专项维修资金以外的业主共有财产；
（三）索取、非法收受建设单位、物业服务人或者其他利害关系人提供的利益、报酬，或者利用职务之便要求物业服务人长期减免物业费、停车费等相关费用；
（四）伪造或者指使他人伪造业主的选票、表决票、书面委托书或者业主签名，冒充业主或者指使他人冒充业主进行电子投票；
（五）伪造、篡改、隐匿、毁弃或者拒绝、拖延提供物业管理有关的文件、资料，妨碍业主委员会换届交接工作，或者未按照本条例规定刻制、使用、移交印章；
（六）违反业主大会议事规则或者未经业主大会授权擅自与物业服务人签订、修改物业服务合同；
（七）损害业主共同利益或者未正当履行其职责的其他行为。
禁止行为 · 「业主委员会委员和专职工作人员不得有下列行为：」
-/
def check_0c0536d35958_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0c0536d35958_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0c0536d35958_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0c0536d35958_27, and_assoc]
example : (check_0c0536d35958_27 false false false false false false false, check_0c0536d35958_27 false false false false false false true, check_0c0536d35958_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第二十九条　业主委员会委员、候补委员有下列情形之一时，其委员职务、候补委员资格自行终止：
（一）因物业转让、灭失等原因不再是业主的；
（二）因疾病等原因丧失履行职责能力的；
（三）本人以书面形式向业主大会或者业主委员会提出辞职的；
（四）任职期间被依法追究刑事责任的；
（五）任职期间在本住宅小区因违反物业管理法律法规规定受到行政处罚的；
（六）业主委员会解散的；
（七）法律、法规规定以及管理规约、业主大会议事规则约定的其他情形。
任一情形 · 「业主委员会委员、候补委员有下列情形之一时，其委员职务、候补委员资格自行终止：」
-/
def check_0c0536d35958_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0c0536d35958_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0c0536d35958_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0c0536d35958_29, and_assoc]
example : (check_0c0536d35958_29 false false false false false false false, check_0c0536d35958_29 false false false false false false true, check_0c0536d35958_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第三十条　业主委员会应当及时将业主委员会委员职务终止和候补委员递补的情况在物业管理区域显著位置公告，并办理变更登记备案手续。职务终止的业主委员会委员应当自公告之日起三日内将其保管的属于业主大会、业主委员会所有资料、印章等物品交回业主委员会。拒不移交的，由镇人民政府（街道办事处）责令限期改正。
业主委员会委员缺员，全体候补委员递补后仍未达到法定最低人数要求或者未超过业主大会议事规则约定的业主委员会总人数二分之一的，业主委员会应当组织召开业主大会会议补选，经过补选仍未达到法定最低人数要求或者未超过业主大会议事规则约定的业主委员会总人数二分之一的，业主委员会自动解散。
日数余量 · 「自公告之日起三日内」
-/
def check_0c0536d35958_30 := remaining .day 3
theorem rule_0c0536d35958_30 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0c0536d35958_30 .day 2, check_0c0536d35958_30 .day 3, check_0c0536d35958_30 .day 4, check_0c0536d35958_30 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第三十二条　业主委员会应当在换届改选小组成立之日起三个工作日内，把属于业主大会、业主委员会的财物清册、印章交由换届改选小组保管。业主委员会任期届满尚未产生新一届业主委员会的，业主委员会应当将有关财物、文件资料、印章等物业管理物品交由村（居）民委员会保管。
拒不执行前款规定的，换届改选小组、村（居）民委员会应当请求镇人民政府（街道办事处）督促移交；经督促仍拒不移交任意占用的，公安机关应当依法予以处理。
工作日数余量 · 「三个工作日内」
-/
def check_0c0536d35958_32 := remaining .workday 3
theorem rule_0c0536d35958_32 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0c0536d35958_32 .workday 2, check_0c0536d35958_32 .workday 3, check_0c0536d35958_32 .workday 4, check_0c0536d35958_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第三十四条　有下列情形之一的，占物业管理区域业主总人数百分之十以上的业主可以联名向镇人民政府（街道办事处）提出书面要求，由镇人民政府（街道办事处）组织成立物业管理委员会：
（一）具备成立业主大会条件，经筹备组组织仍不能产生业主委员会的；
（二）因业主委员会换届或者自动解散等原因需要产生新一届业主委员会，但不能产生的。
物业管理委员会负责组织业主依法决定有关共有和共同管理权利的重大事项；推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。物业管理委员会自新一届业主委员会备案完成之日起停止履行职责，并应当在十日内与业主委员会办理移交手续后解散。两年内，未选举产生业主委员会的，物业管理委员会解散。
日数余量 · 「十日内」
-/
def check_0c0536d35958_34 := remaining .day 10
theorem rule_0c0536d35958_34 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0c0536d35958_34 .day 9, check_0c0536d35958_34 .day 10, check_0c0536d35958_34 .day 11, check_0c0536d35958_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第三十八条　建设单位应当按照有关规定选聘物业服务人，签订前期物业服务合同，并在销售物业时进行公示。物业服务人应当于合同签订之日起十五日内将前期物业服务合同报镇人民政府（街道办事处）备案。
日数余量 · 「十五日内」
-/
def check_0c0536d35958_38 := remaining .day 15
theorem rule_0c0536d35958_38 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c0536d35958_38 .day 14, check_0c0536d35958_38 .day 15, check_0c0536d35958_38 .day 16, check_0c0536d35958_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第四十条　以业主共同表决方式选聘物业服务人的，业主委员会、物业管理委员会或者村（居）民委员会应当根据业主共同决定的选聘条件发布选聘公告，并将符合选聘条件的物业服务人提交业主共同表决；未能选出的，按照得票从高到低的顺序筛选出过半数物业服务人再次提交业主共同表决。
物业服务人应当在签订物业服务合同之日起十五日内，将物业服务合同报镇人民政府（街道办事处）备案。
物业服务项目实行项目负责人责任制。物业服务人确定或者更换项目负责人的，应当在确定或者更换之日起七日内书面告知业主委员会和镇人民政府（街道办事处）。
物业服务收费遵循合理、公开、质价相符的原则，实行市场调节价，但按照国家和省有关规定实行政府指导价的除外。市物业管理行业协会应当在市住房城乡建设部门的指导下，发布物业服务成本参考明细和价格监测信息，作为业主和物业服务人调节物业费的参考。
日数余量 · 「十五日内」
-/
def check_0c0536d35958_40 := remaining .day 15
theorem rule_0c0536d35958_40 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c0536d35958_40 .day 14, check_0c0536d35958_40 .day 15, check_0c0536d35958_40 .day 16, check_0c0536d35958_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第四十三条　物业服务人应当在物业管理区域内显著位置和市物业信息系统公开下列信息：
（一）物业服务人营业执照，项目负责人基本情况、联系方式和物业服务投诉电话；
（二）物业服务合同；
（三）电梯、消防、配电房等具有专业技术要求的设施设备日常维修保养单位的名称、资质、联系方式、维修养护方案和应急处置方案等；
（四）上一年度物业服务合同履行情况；
（五）上一年度公共水电费用分摊情况、住宅专项维修资金使用情况；
（六）上一年度建筑区划内规划用于停放汽车的车位、车库的使用情况；
（七）上一季度业主共有部分的经营和收益情况；
（八）其他应当公开的信息。
前款第一项至第三项应当长期公开，其余项公开时间应当不得少于十五日。上述信息有变更的，物业服务人应当自信息变更之日起七日内重新公开。
业主对公开内容有异议的，物业服务人应当自收到异议之日起十日内予以书面答复。
日数余量 · 「自信息变更之日起七日内」
-/
def check_0c0536d35958_43 := remaining .day 7
theorem rule_0c0536d35958_43 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0c0536d35958_43 .day 6, check_0c0536d35958_43 .day 7, check_0c0536d35958_43 .day 8, check_0c0536d35958_43 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第四十五条　物业服务合同终止并选聘产生新物业服务人的，原物业服务人应当在合同终止之日起十五日内退出物业管理区域，同时向业主委员会或者物业管理委员会移交资料和财物，并配合新物业服务人做好交接工作。
原物业服务人拒不退出物业管理区域或者拒不移交物业服务相关资料和财物的，业主委员会、物业管理委员会、村（居）民委员会或者新物业服务人可以请求镇人民政府（街道办事处）督促退出或者移交；经督促仍拒不退出致使新物业服务人不能正常进行工作，或者拒不移交任意占用的，公安机关应当依法予以处理。
日数余量 · 「十五日内」
-/
def check_0c0536d35958_45 := remaining .day 15
theorem rule_0c0536d35958_45 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c0536d35958_45 .day 14, check_0c0536d35958_45 .day 15, check_0c0536d35958_45 .day 16, check_0c0536d35958_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第五十五条　共有收益管理单位应当建立健全共有收益财务管理制度，依法设置会计帐簿，进行会计核算，并妥善保管共有收益的会计凭证、会计帐簿、财务会计报告等会计资料。
共有收益管理单位应当于每季度结束之日起十五日内，在物业管理区域的显著位置及市物业信息系统将共有收益账户的收支情况公告十五日以上。业主、业主委员会、物业管理委员会对共有收益收支情况提出异议的，共有收益管理单位应当自收到异议之日起七日内书面答复。
业主委员会、物业管理委员会可以聘请专业机构对共有收益的收支情况进行审计，并将审计结果向全体业主公布，共有收益管理单位应当依法配合。审计费用从共有收益中列支。
任何单位和个人不得伪造、变造、隐匿、故意销毁共有收益的会计资料。
日数余量 · 「十五日内」
-/
def check_0c0536d35958_55 := remaining .day 15
theorem rule_0c0536d35958_55 (used : Nat) :
    (∃ r : Int, check_0c0536d35958_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c0536d35958_55 .day 14, check_0c0536d35958_55 .day 15, check_0c0536d35958_55 .day 16, check_0c0536d35958_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第六十条　建设单位有下列情形之一的，由市住房城乡建设部门按照下列规定予以处罚：
（一）违反本条例第三十七条第二款规定，未在新建物业出售前将本条例第三十七条第一款规定的事项在销售现场显著位置公示，或者未在商品房买卖合同中明示的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；
（二）违反本条例第三十九条第一款规定，未按照规定查验新建物业共有部分的，责令限期改正；逾期不改正的，对建设单位予以通报批评，并处五万元以上十万元以下罚款；
（三）违反本条例第四十八条第一款规定，未在出售物业前制定车位、车库租售方案并公示，或者以只售不租为由拒绝出租车位、车库的，责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
任一情形 · 「建设单位有下列情形之一的，由市住房城乡建设部门按照下列规定予以处罚：」
-/
def check_0c0536d35958_60 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0c0536d35958_60 (x1 x2 x3 : Bool) :
    check_0c0536d35958_60 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0c0536d35958_60, and_assoc]
example : (check_0c0536d35958_60 false false false, check_0c0536d35958_60 false false true, check_0c0536d35958_60 true false false) =
    (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第六十一条　物业服务人有下列情形之一的，由市住房城乡建设部门按照下列规定予以处罚：
（一）违反本条例第四十三条第一款和第二款规定，未在物业管理区域内显著位置和市物业信息系统公开、及时更新信息的，给予警告，并责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；
（二）违反本条例第四十五条第一款规定，未按照规定退出物业管理区域或者移交资料和财物的，责令限期改正；逾期不改正的，对拒不退出物业管理区域的，处五万元以上十五万元以下罚款；对拒绝移交物业服务相关资料和财物，或者拒绝办理交接的，予以通报，处一万元以上十万元以下罚款。
任一情形 · 「物业服务人有下列情形之一的，由市住房城乡建设部门按照下列规定予以处罚：」
-/
def check_0c0536d35958_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0c0536d35958_61 (x1 x2 : Bool) :
    check_0c0536d35958_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0c0536d35958_61]
example : (check_0c0536d35958_61 false false, check_0c0536d35958_61 false true, check_0c0536d35958_61 true false) =
    (false, true, true) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第六十二条　业主委员会有下列情形之一的，由镇人民政府（街道办事处）按照下列规定予以处罚：
（一）违反本条例第二十四条第一款的规定，未履行相关职责的，责令限期改正，逾期仍不改正的，予以通报批评；
（二）违反本条例第二十五条第一款和第二款的规定，未按要求公布相关信息的，予以通报批评。
业主委员会委员或者专职工作人员违反本条例第二十七条规定的，由市住房城乡建设部门给予警告，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0c0536d35958_62 := inBand 1000000 3000000
theorem rule_0c0536d35958_62 (fen : Nat) :
    check_0c0536d35958_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0c0536d35958_62 999999, check_0c0536d35958_62 1000000, check_0c0536d35958_62 3000000, check_0c0536d35958_62 3000001) =
    (false, true, true, false) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第六十四条　违反本条例第五十三条、第五十五条第二款和第三款规定，共有收益管理单位未开设共有收益账户，未公开共有收益收支情况，或者未依法配合审计的，由市住房城乡建设部门给予警告，责令限期改正；逾期不改正的，处十五万元以上三十万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「十五万元以上三十万元以下罚款」
-/
def check_0c0536d35958_64 := inBand 15000000 30000000
theorem rule_0c0536d35958_64 (fen : Nat) :
    check_0c0536d35958_64 fen = true ↔ 15000000 ≤ fen ∧ fen - 15000000 ≤ 15000000 :=
  offset_iff 15000000 30000000 fen (by decide)
example : (check_0c0536d35958_64 14999999, check_0c0536d35958_64 15000000, check_0c0536d35958_64 30000000, check_0c0536d35958_64 30000001) =
    (false, true, true, false) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第六十五条　违反本条例第五十四条第二款规定，单位挪用、侵占共有收益的，由市住房城乡建设部门责令退还，给予警告，并处挪用、侵占数额二倍以下罚款；个人挪用、侵占共有收益的，由市住房城乡建设部门给予警告，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。有违法所得的，没收违法所得；给业主造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0c0536d35958_65 := inBand 1000000 3000000
theorem rule_0c0536d35958_65 (fen : Nat) :
    check_0c0536d35958_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0c0536d35958_65 999999, check_0c0536d35958_65 1000000, check_0c0536d35958_65 3000000, check_0c0536d35958_65 3000001) =
    (false, true, true, false) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第六十八条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_0c0536d35958_68 := reached 20240601
theorem rule_0c0536d35958_68 (d : Nat) (h : check_0c0536d35958_68 d) (later : Nat) (le : d ≤ later) :
    check_0c0536d35958_68 later := reached_later h le
example : ¬ check_0c0536d35958_68 20240531 ∧ check_0c0536d35958_68 20240601 := by
  unfold check_0c0536d35958_68 reached
  decide

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文
第六十条　市人民政府、镇人民政府（街道办事处、园区管理委员会）、市生态环境主管部门和其他有关部门违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）未按生态保护红线的管控要求进行管理的；
（二）发现跨镇（街道、园区）河涌交界断面、重要河涌断面水质异常未处理的；
（三）未按规定采取措施对黑臭水体进行整治，导致水质污染或者水环境功能退化的；
（四）未按规定做好城乡建筑垃圾治理工作的；
（五）未按规定采取措施控制或者削减本行政区域的重点污染物排放控制总量的；
（六）发生突发环境事件，迟报、谎报、瞒报、漏报的；
（七）未按规定向市人民代表大会常务委员会、镇人民代表大会（街道人大工作委员会）报告生态文明建设情况的；
（八）篡改、伪造或者指使篡改、伪造生态文明建设相关统计和监测数据的；
（九）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市人民政府、镇人民政府（街道办事处、园区管理委员会）、市生态环境主管部门和其他有关部门违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_01c1ef5b7e52_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_01c1ef5b7e52_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_01c1ef5b7e52_60 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_01c1ef5b7e52_60, and_assoc]
example : (check_01c1ef5b7e52_60 false false false false false false false false false, check_01c1ef5b7e52_60 false false false false false false false false true, check_01c1ef5b7e52_60 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文
第六十一条　违反本条例第二十七条第二款的规定，在禁止燃用高污染燃料区域内销售高污染燃料的，由市市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
违反本条例第二十七条第二款的规定，在禁止燃用高污染燃料区域内新建、扩建燃用高污染燃料的设施，或者未按规定停止燃用高污染燃料的，由市生态环境主管部门没收燃用高污染燃料的设施并组织拆除，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_01c1ef5b7e52_61 := inBand 2000000 20000000
theorem rule_01c1ef5b7e52_61 (fen : Nat) :
    check_01c1ef5b7e52_61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_01c1ef5b7e52_61 1999999, check_01c1ef5b7e52_61 2000000, check_01c1ef5b7e52_61 20000000, check_01c1ef5b7e52_61 20000001) =
    (false, true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二十条　公安机关交通管理部门办理电动自行车登记时，应当查验车辆和相关资料。车辆符合现行国家标准、材料符合要求的，应当在受理申请之日起三个工作日内予以登记并发放电动自行车行驶证、号牌；材料不齐全或者不符合要求的，应当一次性告知需要补正的全部内容；车辆不符合现行国家标准的，不予登记，并书面告知不予登记的理由。
公安机关交通管理部门在办理电动自行车登记时，应当通过播放宣传片、发放宣传资料等方式，增强电动自行车所有人的交通安全意识。
工作日数余量 · 「三个工作日内」
-/
def check_005da758baf8_20 := remaining .workday 3
theorem rule_005da758baf8_20 (used : Nat) :
    (∃ r : Int, check_005da758baf8_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_005da758baf8_20 .workday 2, check_005da758baf8_20 .workday 3, check_005da758baf8_20 .workday 4, check_005da758baf8_20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二十二条　已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在十日内向公安机关交通管理部门申请变更登记：
（一）改变车身颜色的；
（二）更换电动机的；
（三）车辆所有权变更的；
（四）所有人姓名或者名称、联系方式变更的。
任一情形 · 「已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在十日内向公安机关交通管理部门申请变更登记：」
-/
def check_005da758baf8_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_005da758baf8_22 (x1 x2 x3 x4 : Bool) :
    check_005da758baf8_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_005da758baf8_22, and_assoc]
example : (check_005da758baf8_22 false false false false, check_005da758baf8_22 false false false true, check_005da758baf8_22 true false false false) =
    (false, true, true) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二十三条　电动自行车行驶证、号牌灭失、丢失、损毁的，电动自行车所有人应当在三十日内持本人身份证明和车辆向公安机关交通管理部门申请补领或者换领。
补领或者换领手续办理完毕前，电动自行车不得上道路行驶。
日数余量 · 「三十日内」
-/
def check_005da758baf8_23 := remaining .day 30
theorem rule_005da758baf8_23 (used : Nat) :
    (∃ r : Int, check_005da758baf8_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_005da758baf8_23 .day 29, check_005da758baf8_23 .day 30, check_005da758baf8_23 .day 31, check_005da758baf8_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第二十四条　已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在十日内向公安机关交通管理部门申请注销登记：
（一）车辆灭失或者报废的；
（二）因质量问题退货的。
任一情形 · 「已经登记上牌的电动自行车有下列情形之一的，电动自行车所有人应当在十日内向公安机关交通管理部门申请注销登记：」
-/
def check_005da758baf8_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_005da758baf8_24 (x1 x2 : Bool) :
    check_005da758baf8_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_005da758baf8_24]
example : (check_005da758baf8_24 false false, check_005da758baf8_24 false true, check_005da758baf8_24 true false) =
    (false, true, true) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第三十条　驾驶电动自行车，不得有下列行为：
（一）不按交通信号指示通行、逆向行驶或者超速行驶；
（二）醉酒或者服用国家管制的精神药品或者麻醉药品后驾驶；
（三）手离车把、手中持物或者在车把上悬挂影响行车安全的物品；
（四）扶身并行、互相追逐、曲折竞驶或者驾驶表演；
（五）牵引、攀扶车辆或者被其他车辆牵引；
（六）牵引动物或者不使用容器搭载动物；
（七）载客营运；
（八）驶入高速公路、城市快速路及其他禁止通行的区域、道路；
（九）违反限制通行、禁止通行或者交通管制规定；
（十）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_005da758baf8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_005da758baf8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_005da758baf8_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_005da758baf8_30, and_assoc]
example : (check_005da758baf8_30 false false false false false false false false false false, check_005da758baf8_30 false false false false false false false false false true, check_005da758baf8_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第四十二条　违反本条例第十四条规定，销售拼装、非法改装和加装的电动自行车的，由市场监督管理部门处销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；构成犯罪的，依法追究刑事责任。
违反本条例第二十七条第二款规定，驾驶拼装、非法改装和加装的电动自行车上道路行驶的，由公安机关交通管理部门责令拆除拼装、非法改装和加装的装置，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_005da758baf8_42 := inBand 20000 100000
theorem rule_005da758baf8_42 (fen : Nat) :
    check_005da758baf8_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_005da758baf8_42 19999, check_005da758baf8_42 20000, check_005da758baf8_42 100000, check_005da758baf8_42 100001) =
    (false, true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第四十四条　违反本条例第二十七条第二款规定，使用伪造、变造行驶证、号牌或者冒用他人行驶证、号牌的，由公安机关交通管理部门收缴伪造、变造、冒用的行驶证、号牌，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_005da758baf8_44 := inBand 20000 50000
theorem rule_005da758baf8_44 (fen : Nat) :
    check_005da758baf8_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_005da758baf8_44 19999, check_005da758baf8_44 20000, check_005da758baf8_44 50000, check_005da758baf8_44 50001) =
    (false, true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第四十五条　违反本条例第十八条、第二十四条、第二十八条、第二十九条、第三十条相关登记及道路通行规定的，由公安机关交通管理部门处警告或者二十元罚款；但有下列行为之一的，由公安机关交通管理部门责令改正，处警告或者五十元罚款：
（一）违反本条例第十七条规定，驾驶未经登记的电动自行车上道路行驶的；
（二）违反本条例第二十二条规定，未办理电动自行车变更登记的；
（三）违反本条例第二十七条第一款规定，未按规定悬挂号牌或者号牌有遮挡、污损的；
（四）违反本条例第二十八条规定，驾驶人未按规定佩戴安全头盔、违规载人的；
（五）违反本条例第二十九条规定，横过机动车道时未下车推行，行经人行横道遇行人正在通过时未让行人优先通行或者在划分机动车道、非机动车道和人行道的道路上未按照规定车道行驶的；
（六）违反本条例第三十条规定，逆向行驶或者超速行驶的；
（七）违反本条例第三十条规定，醉酒或者服用国家管制的精神药品或者麻醉药品后驾驶的；
（八）违反本条例第三十条规定载客营运的；
（九）违反本条例第三十条规定驶入高速公路的。
任一情形 · 「但有下列行为之一的，由公安机关交通管理部门责令改正，处警告或者五十元罚款：」
-/
def check_005da758baf8_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_005da758baf8_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_005da758baf8_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_005da758baf8_45, and_assoc]
example : (check_005da758baf8_45 false false false false false false false false false, check_005da758baf8_45 false false false false false false false false true, check_005da758baf8_45 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第四十七条　违反本条例第三十五条第二款、第三十七条第二项、第三十八条第二款第一项规定，占用楼梯间、疏散通道、安全出口或者占用消防车通道、消防登高操作场地，妨碍消防车通行、消防登高车作业的，由公安机关责令改正；或者由消防救援机构责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者二百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_005da758baf8_47 := inBand 500000 5000000
theorem rule_005da758baf8_47 (fen : Nat) :
    check_005da758baf8_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_005da758baf8_47 499999, check_005da758baf8_47 500000, check_005da758baf8_47 5000000, check_005da758baf8_47 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第四十八条　违反本条例第三十九条第一款第一项的规定，物业服务人对电动自行车在楼梯间、疏散通道、安全出口、消防车通道、消防登高操作场地等区域停放、充电行为不予制止，懈怠履行电动自行车监督管理义务的，由公安机关责令改正；或者由消防救援机构责令改正，物业服务人为单位的，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；物业服务人为个人的，处警告或者五百元以下罚款。
违反本条例第三十九条第一款第二项和第三项的规定，物业服务人对违反用电安全要求私拉电线、插座给电动自行车充电或者在电动自行车集中充电场所存放易燃易爆物品的行为不予制止，懈怠履行电动自行车监督管理义务，尚未造成严重后果的，由公安机关、消防救援机构责令限期改正，逾期不改正的，对其直接负责的主管人员和其他责任人员给予警告处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_005da758baf8_48 := inBand 500000 2000000
theorem rule_005da758baf8_48 (fen : Nat) :
    check_005da758baf8_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_005da758baf8_48 499999, check_005da758baf8_48 500000, check_005da758baf8_48 2000000, check_005da758baf8_48 2000001) =
    (false, true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第五十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_005da758baf8_52 := reached 20220101
theorem rule_005da758baf8_52 (d : Nat) (h : check_005da758baf8_52 d) (later : Nat) (le : d ≤ later) :
    check_005da758baf8_52 later := reached_later h le
example : ¬ check_005da758baf8_52 20211231 ∧ check_005da758baf8_52 20220101 := by
  unfold check_005da758baf8_52 reached
  decide

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文
第二十条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_5f2ea196e95c_20 := reached 20260101
theorem rule_5f2ea196e95c_20 (d : Nat) (h : check_5f2ea196e95c_20 d) (later : Nat) (le : d ≤ later) :
    check_5f2ea196e95c_20 later := reached_later h le
example : ¬ check_5f2ea196e95c_20 20251231 ∧ check_5f2ea196e95c_20 20260101 := by
  unfold check_5f2ea196e95c_20 reached
  decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第二十六条　违反本条例第九条第四项的规定，零散工业废水产生单位未如实在零散工业废水管理系统记录生产性日用水量，以及零散工业废水的种类、日产生量、储存量、转移量和转移时间等数据的，由生态环境部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5075cc15ef91_26 := inBand 500000 2000000
theorem rule_5075cc15ef91_26 (fen : Nat) :
    check_5075cc15ef91_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5075cc15ef91_26 499999, check_5075cc15ef91_26 500000, check_5075cc15ef91_26 2000000, check_5075cc15ef91_26 2000001) =
    (false, true, true, false) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第二十八条　违反本条例第十一条的规定，零散工业废水产生单位将危险废物与零散工业废水混合收集储存的，由生态环境部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十一条的规定，零散工业废水产生单位委托零散工业废水处理单位将危险废物与零散工业废水混合转移处理的，由生态环境部门责令改正，没收违法所得，并处二十万元以上二百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5075cc15ef91_28 := inBand 5000000 20000000
theorem rule_5075cc15ef91_28 (fen : Nat) :
    check_5075cc15ef91_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5075cc15ef91_28 4999999, check_5075cc15ef91_28 5000000, check_5075cc15ef91_28 20000000, check_5075cc15ef91_28 20000001) =
    (false, true, true, false) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第二十九条　违反本条例第十二条的规定，依法应当纳入环境影响评价管理的零散工业废水产生单位未安装工业用水水表、储存量计量设备、视频监控设备等设备，或者未与生态环境部门监控设备联网，或者未对相关设备进行检查维护，保证其正常运行的，由生态环境部门责令限期改正，逾期不改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_5075cc15ef91_29 := inBand 2000000 5000000
theorem rule_5075cc15ef91_29 (fen : Nat) :
    check_5075cc15ef91_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_5075cc15ef91_29 1999999, check_5075cc15ef91_29 2000000, check_5075cc15ef91_29 5000000, check_5075cc15ef91_29 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第三十一条　违反本条例第十七条第一款的规定，零散工业废水处理单位未如实在零散工业废水管理系统记录零散工业废水产生单位的转移量，零散工业废水收集量、运输量、处理量、剩余储存量、达标排放量以及每日的水质检测结果的，由生态环境部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5075cc15ef91_31 := inBand 500000 2000000
theorem rule_5075cc15ef91_31 (fen : Nat) :
    check_5075cc15ef91_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5075cc15ef91_31 499999, check_5075cc15ef91_31 500000, check_5075cc15ef91_31 2000000, check_5075cc15ef91_31 2000001) =
    (false, true, true, false) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第三十二条　违反本条例第二十二条第一款的规定，零散工业废水处理单位接受零散工业废水产生单位的委托，将危险废物与零散工业废水混合转移处理的，由生态环境部门责令改正，没收违法所得，并处一百万元以上五百万元以下的罚款，报经有批准权的人民政府批准，责令停业、关闭；对法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员，处十万元以上一百万元以下的罚款。
违反本条例第二十二条第一款的规定，零散工业废水处理单位在转移运输途中倾倒或者喷洒零散工业废水的，由生态环境部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「一百万元以上五百万元以下的罚款」
-/
def check_5075cc15ef91_32 := inBand 100000000 500000000
theorem rule_5075cc15ef91_32 (fen : Nat) :
    check_5075cc15ef91_32 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 400000000 :=
  offset_iff 100000000 500000000 fen (by decide)
example : (check_5075cc15ef91_32 99999999, check_5075cc15ef91_32 100000000, check_5075cc15ef91_32 500000000, check_5075cc15ef91_32 500000001) =
    (false, true, true, false) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第三十三条　违反本条例第二十三条的规定，零散工业废水处理单位有下列行为之一的，由生态环境部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治：
（一）未在零散工业废水处置设施内安装零散工业废水处理量计量设备，未在零散工业废水处理达标排放口安装排放水量计量设备、水质测量设备和视频监控设备等水污染物排放自动监测设备的；
（二）未与生态环境部门的监控设备联网的；
（三）未定期对相关设施进行检查维护，保证设施正常运行的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_5075cc15ef91_33 := inBand 2000000 20000000
theorem rule_5075cc15ef91_33 (fen : Nat) :
    check_5075cc15ef91_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5075cc15ef91_33 1999999, check_5075cc15ef91_33 2000000, check_5075cc15ef91_33 20000000, check_5075cc15ef91_33 20000001) =
    (false, true, true, false) := by decide

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文
第三十六条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_3dc571c50201_36 := reached 20241201
theorem rule_3dc571c50201_36 (d : Nat) (h : check_3dc571c50201_36 d) (later : Nat) (le : d ≤ later) :
    check_3dc571c50201_36 later := reached_later h le
example : ¬ check_3dc571c50201_36 20241130 ∧ check_3dc571c50201_36 20241201 := by
  unfold check_3dc571c50201_36 reached
  decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文
第四十二条　违反本条例第十六条规定，未能确保供水设施安全可靠运行，导致供水水质不符合国家规定标准的，由市水务部门责令改正，处二万元以上二十万元以下罚款；情节严重的，报经市人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_9e981f3d65a4_42 := inBand 2000000 20000000
theorem rule_9e981f3d65a4_42 (fen : Nat) :
    check_9e981f3d65a4_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9e981f3d65a4_42 1999999, check_9e981f3d65a4_42 2000000, check_9e981f3d65a4_42 20000000, check_9e981f3d65a4_42 20000001) =
    (false, true, true, false) := by decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文
第四十四条　违反本条例第二十四条第二款规定，运载规定以外的有毒有害物质的车辆经过饮用水源保护区，未配备防溢、防渗、防漏、防散落设备的，由市生态环境部门责令停止违法行为，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_9e981f3d65a4_44 := inBand 2000000 5000000
theorem rule_9e981f3d65a4_44 (fen : Nat) :
    check_9e981f3d65a4_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_9e981f3d65a4_44 1999999, check_9e981f3d65a4_44 2000000, check_9e981f3d65a4_44 5000000, check_9e981f3d65a4_44 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文
第四十五条　违反本条例第三十九条规定，未按照规定安装水污染物排放自动监测设备，未按照规定与生态环境部门的监控设备联网，或者未保证监测设备正常运行的，由市生态环境部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_9e981f3d65a4_45 := inBand 2000000 20000000
theorem rule_9e981f3d65a4_45 (fen : Nat) :
    check_9e981f3d65a4_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9e981f3d65a4_45 1999999, check_9e981f3d65a4_45 2000000, check_9e981f3d65a4_45 20000000, check_9e981f3d65a4_45 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
