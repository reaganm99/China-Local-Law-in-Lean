import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文
第五十一条　制定、修改、废止设区的市法规的，应当自通过之日起十五日内报请广东省人民代表大会常务委员会批准。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff80818191d60d4101921ca5b588656e := remaining .day 15
theorem rule_ff80818191d60d4101921ca5b588656e (used : Nat) :
    (∃ r : Int, left_ff80818191d60d4101921ca5b588656e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191d60d4101921ca5b588656e .day 14, left_ff80818191d60d4101921ca5b588656e .day 15, left_ff80818191d60d4101921ca5b588656e .day 16, left_ff80818191d60d4101921ca5b588656e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第三十四条　市场开办者违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚：
（一）未经登记注册擅自开办市场，或者隐瞒真实情况、提供虚假证明取得登记注册，或者不按规定办理变更登记、注销登记、年度检验手续的，依照国家有关法律、法规的规定处罚；
（二）违反本条例第十五条第（一）、（二）、（六）规定，不履行义务的，责令改正，并可视其情节轻重，处以五千元以上二万元以下的罚款；
（三）违反本条例第十六条规定，擅自扩大市场场界，或者改变市场功能，或者对在市场场界周边摆摊设点进行交易的经营者收取费用的，责令改正，并可处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612857845016d6 := inBand 100000 1000000
theorem rule_4028abcc6127779301612857845016d6 (fen : Nat) :
    fine_4028abcc6127779301612857845016d6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612857845016d6 99999, fine_4028abcc6127779301612857845016d6 100000, fine_4028abcc6127779301612857845016d6 1000000, fine_4028abcc6127779301612857845016d6 1000001) =
    (false, true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第四十三条　地下管线迁移、变更或者废弃的，管线产权、管理单位应当将迁移、变更、废弃部分的地下管线工程档案修改、补充到本单位的地下管线专业图上，并自管线迁移、变更、废弃之日起三十日内，将修改后的专业图及有关档案向市城市建设档案管理机构移交。
期限余量 · 「自管线迁移、变更、废弃之日起三十日内」
-/
def left_4028abcc61277793016127e7c6a426f9 := remaining .day 30
theorem rule_4028abcc61277793016127e7c6a426f9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e7c6a426f9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e7c6a426f9 .day 29, left_4028abcc61277793016127e7c6a426f9 .day 30, left_4028abcc61277793016127e7c6a426f9 .day 31, left_4028abcc61277793016127e7c6a426f9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第十五条　公安机关应当自受理安全许可申请之日起七个工作日内，对申请人提交的材料进行审查，并对大型活动场所、设施进行现场核查，作出许可或者不予许可的决定，并书面通知申请人；不予许可的，应当书面说明理由。七个工作日不能作出决定的，经本机关负责人批准，可以延长十个工作日，并将延长期限的理由书面告知申请人。公安机关作出安全许可决定的，应当通报安全生产监督部门。
承办者申请在相同地点举行相同内容的多场次大型活动的，公安机关可以采取一次许可的方式。
期限余量 · 「自受理安全许可申请之日起七个工作日内」
-/
def left_4028abcc61277793016127e314752215 := remaining .workday 7
theorem rule_4028abcc61277793016127e314752215 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e314752215 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016127e314752215 .workday 6, left_4028abcc61277793016127e314752215 .workday 7, left_4028abcc61277793016127e314752215 .workday 8, left_4028abcc61277793016127e314752215 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文
第十八条　律师为被逮捕的犯罪嫌疑人、被告人书面申请取保候审，有决定权的机关应当在接到申请书后七日内作出是否同意的答复，不同意取保候审的，应当书面告知申请人并说明理由。
期限余量 · 「七日内」
-/
def left_4028abcc61277793016127e30c1f220c := remaining .day 7
theorem rule_4028abcc61277793016127e30c1f220c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e30c1f220c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127e30c1f220c .day 6, left_4028abcc61277793016127e30c1f220c .day 7, left_4028abcc61277793016127e30c1f220c .day 8, left_4028abcc61277793016127e30c1f220c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十二条　变更登记申请经审查符合规定的，登记机构应当自受理申请之日起十五日内核准登记。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_ff808081736bb19d0173f165a49245e5 := remaining .day 15
theorem rule_ff808081736bb19d0173f165a49245e5 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173f165a49245e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736bb19d0173f165a49245e5 .day 14, left_ff808081736bb19d0173f165a49245e5 .day 15, left_ff808081736bb19d0173f165a49245e5 .day 16, left_ff808081736bb19d0173f165a49245e5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文
第三十条　违反本条例规定，非法印制、伪造、买卖政府非税收入票据的，由财政部门会同相关部门收缴并销毁违法票据、没收作案工具和违法所得，并处以违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足五千元的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127e311932211 := inBand 500000 1000000
theorem rule_4028abcc61277793016127e311932211 (fen : Nat) :
    fine_4028abcc61277793016127e311932211 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127e311932211 499999, fine_4028abcc61277793016127e311932211 500000, fine_4028abcc61277793016127e311932211 1000000, fine_4028abcc61277793016127e311932211 1000001) =
    (false, true, true, false) := by decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文
第三十条　本条例实施前合法设立和经营的服务项目，不符合本条例第七条、第八条和第十条规定的，可以自行搬迁；继续在原经营地址经营的，污染物排放必须符合环境法律、法规的规定；不符合规定的，由生态环境主管部门责令限期改正，逾期未完成改正任务的，由生态环境主管部门提请同级人民政府责令其停业、关闭。同级人民政府应当自受理生态环境主管部门的申请之日起七个工作日内作出责令其停业、关闭的决定。
期限余量 · 「自受理生态环境主管部门的申请之日起七个工作日内」
-/
def left_ff808081736ba74201740a96264e51aa := remaining .workday 7
theorem rule_ff808081736ba74201740a96264e51aa (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201740a96264e51aa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081736ba74201740a96264e51aa .workday 6, left_ff808081736ba74201740a96264e51aa .workday 7, left_ff808081736ba74201740a96264e51aa .workday 8, left_ff808081736ba74201740a96264e51aa .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文
第二十九条　档案、文件按照下列期限移交：
（一）列入市、区文件中心收集范围的文件，于次年6月30日前移交；公开性文件自形成之日起三十日内移交市、区文件中心；
（二）列入市、区档案馆收集范围的档案，自形成之日起满十年向市、区档案馆移交；
（三）列入市城建档案馆收集范围的档案，按照国家和省规定的期限向城建档案馆移交；
（四）重点建设项目形成的档案应当及时收集、整理，并于项目竣工验收后三个月内向同级档案馆移交；
（五）重大活动形成的档案，组织机构应当及时收集、整理，并于活动结束后三个月内向同级档案馆移交；临时机构组织的，应当于活动结束后及时向同级档案馆移交。
期限余量 · 「自形成之日起三十日内」
-/
def left_4028abcc61277793016127e0b7ab1f91 := remaining .day 30
theorem rule_4028abcc61277793016127e0b7ab1f91 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e0b7ab1f91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e0b7ab1f91 .day 29, left_4028abcc61277793016127e0b7ab1f91 .day 30, left_4028abcc61277793016127e0b7ab1f91 .day 31, left_4028abcc61277793016127e0b7ab1f91 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第四十六条　违反本条例第二十条的规定，乡镇自用船舶不遵守航行规定的，由海事机构责令乡镇自用船舶所有人整改，并可以对船舶所有人处以五百元以上两千元以下的罚款。
罚款区间 · 「五百元以上两千元以下的罚款」
-/
def fine_4028abcc61277793016127e3287a2229 := inBand 50000 200000
theorem rule_4028abcc61277793016127e3287a2229 (fen : Nat) :
    fine_4028abcc61277793016127e3287a2229 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016127e3287a2229 49999, fine_4028abcc61277793016127e3287a2229 50000, fine_4028abcc61277793016127e3287a2229 200000, fine_4028abcc61277793016127e3287a2229 200001) =
    (false, true, true, false) := by decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文
第三十六条　违反本条例规定，未经港口主管部门批准使用港口岸线进行建设的，由港口主管部门责令限期拆除，并处以三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161284d27950bea := inBand 3000000 5000000
theorem rule_4028abcc612777930161284d27950bea (fen : Nat) :
    fine_4028abcc612777930161284d27950bea fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161284d27950bea 2999999, fine_4028abcc612777930161284d27950bea 3000000, fine_4028abcc612777930161284d27950bea 5000000, fine_4028abcc612777930161284d27950bea 5000001) =
    (false, true, true, false) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文
第四十九条　违反本条例第二十六条第（一）项规定的，由主管部门责令停止作业，予以警告，并处以二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec005c25768a4 := inBand 2000000 10000000
theorem rule_ff8080816eb1afb8016ec005c25768a4 (fen : Nat) :
    fine_ff8080816eb1afb8016ec005c25768a4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec005c25768a4 1999999, fine_ff8080816eb1afb8016ec005c25768a4 2000000, fine_ff8080816eb1afb8016ec005c25768a4 10000000, fine_ff8080816eb1afb8016ec005c25768a4 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
